;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; B2_EffectMemoEngine: Direct-Style Incremental Memo/DICE Engine on :std/control
;;; with Salsa 3.0 Durability Tiers, Backdating, and Evictable Watch-Mode Values
;;;
;;; Beyond OCaml Dune (Challenger Innovations):
;;;   1. Direct-Style Algebraic Effects on :std/control (zero CPS monad coloring!):
;;;        * VfsObserve & MemoImpure: Koka ICFP '21 tail-resumptive zero-capture path
;;;        * MemoNeed: OCaml-5 atomic one-shot EffectContinuation suspend on miss/in-flight
;;;          with Gambit C-runtime one-shot stack rewind on same-thread cache hit
;;;   2. Salsa 3.0 Durability Tiers (LOW/MEDIUM/HIGH) + Backdating:
;;;        * When only LOW workspace files change, HIGH-durability stdlib & locked-package
;;;          subtrees verify in O(1) integer comparison (zero edge traversal, zero stat!)
;;;   3. Shallow Value Eviction (defeating Dune watch-mode multi-GB RAM growth):
;;;        * Separates heavy `value` payloads from tiny `value-digest` + `trace` metadata;
;;;          `(memo-evict-values! engine ...)` frees stale LOW-durability payloads while
;;;          preserving full Early-Cutoff digests and transparent re-materialization!
;;;   4. Exact-Once Atomic Waiter Claim, Single-Flight Dedup, Dual-Path Dynamic Cycle
;;;      Detection (SRFI-226 continuation marks + cross-VP wait-edges), & Nursery Cancel Drain.

(import (only-in :gerbil/compiler/base available-build-cores)
        :std/control
        :std/error
        :std/misc/ports
        :std/sync/atomic
        :std/sync/channel
        :std/sync/completion
        :std/sync/nursery
        ./vfs)
(export
  ;; Effects & direct-style rule helpers
  MemoNeed
  VfsObserve
  MemoImpure
  memo-need
  memo-observe-path
  memo-read-bytes
  memo-mark-impure!

  ;; Errors
  MemoCycleError MemoCycleError? make-memo-cycle-error memo-cycle-error-path
  MemoCancelledError MemoCancelledError? make-memo-cancelled-error

  ;; Engine & evaluation API
  MemoEngine MemoEngine?
  make-memo-engine
  memo-engine-vfs
  memo-engine-advance-epoch!
  memo-eval
  memo-eval-batch
  memo-evict-values!
  memo-entry-stats
  memo-engine-live-waiter-count)

;;;----------------------------------------------------------------------------
;;; Algebraic Effects & Errors

(define-effect MemoNeed)
(define-effect VfsObserve)
(define-effect MemoImpure)

(def (memo-need key)
  (perform MemoNeed key))

(def (memo-observe-path path)
  (perform VfsObserve path))

(def (memo-read-bytes path)
  (let ((obs (perform VfsObserve path)))
    (if (eq? (VfsObservation-kind obs) 'file)
      (values (read-file-u8vector (VfsObservation-path obs)) obs)
      (values #f obs))))

(def (memo-mark-impure!)
  (perform MemoImpure))

(deferror-class (MemoCycleError Error) () memo-cycle-error?)

(def (make-memo-cycle-error cycle-path)
  (MemoCycleError
   (string-append "memo dependency cycle detected: " (object->string cycle-path))
   where: 'memo-need
   irritants: (list cycle-path)))

(def (memo-cycle-error-path (e :- MemoCycleError))
  (let ((irr (Error-irritants e)))
    (if (pair? irr) (car irr) '())))

(deferror-class (MemoCancelledError Error) () memo-cancelled-error?)

(def (make-memo-cancelled-error epoch)
  (MemoCancelledError
   (string-append "memo epoch cancelled: " (number->string epoch))
   where: 'memo-eval
   irritants: (list epoch)))

;;;----------------------------------------------------------------------------
;;; Engine Data Structures

(defstruct MemoWaiter
  (ek               ; EffectContinuation
   claimed          ; atomic-fxbox: 0=PENDING, 1=CLAIMED
   caller-key       ; parent key (or #f for root)
   caller-on-err    ; (lambda (exn) ...) installed fresh on the resuming carrier VP!
   caller-rec-box   ; parent boolean box: #t while recording rule trace, #f during verify
   caller-trace-box ; parent mutable trace box (or #f)
   caller-dur-box   ; parent mutable min-durability box (or #f)
   dep-key          ; awaited dependency key
   epoch)           ; epoch fixnum
  final: #t)

(defstruct MemoEntry
  (key
   state             ; 'absent | 'computing | 'clean | 'failed | 'cancelled
   verified-epoch    ; last epoch verified clean (or early-cutoff / durability-skip clean)
   changed-at        ; backdated epoch when value-digest last actually changed!
   min-durability    ; minimum Durability Tier across all transitive dependencies
   value             ; cached rule result (may be #f when value-present? is #f after eviction)
   value-present?    ; boolean: #t if `value` is resident in memory, #f if shallow-evicted
   value-digest      ; semantic digest for Early Cutoff (always retained across eviction!)
   trace             ; list of (vfs . (path . VfsObservation)) or (memo . (dep-key . dep-digest))
   impure?           ; #t => fail-closed non-cacheable across epochs
   waiters           ; list of MemoWaiter
   error             ; exception when state == 'failed
   recompute-count   ; fixnum
   cutoff-count      ; fixnum (trace-verified early cutoff)
   durability-skips) ; fixnum (O(1) Salsa durability fast-path skips!)
  final: #t)

(defstruct MemoEngine
  (vfs              ; SnapshotVFS
   resolver         ; (lambda (key) ...) -> rule result (direct-style Scheme)
   digest-fn        ; (lambda (val) ...) -> semantic digest
   mx               ; named owned mutex protecting entries & wait-edges
   entries          ; hash table: key -> MemoEntry
   wait-edges       ; hash table: caller-key -> dep-key
   on-suspend       ; optional (lambda () ...) hook for B4_SMPResourceBroker
   on-resume)       ; optional (lambda () ...) hook for B4_SMPResourceBroker
  final: #t)

(defstruct MemoSession
  (engine           ; MemoEngine
   epoch            ; fixnum
   ready-ch         ; :std/sync/channel carrying ready carrier thunks
   pending-tasks    ; atomic-fxbox tracking active/queued tasks
   cancelled?       ; atomic-fxbox (0=active, 1=cancelled)
   results          ; hash table: root-key -> value
   first-error      ; first uncaught error (protected by engine.mx)
   done-comp)       ; :std/sync/completion posted once pending-tasks == 0
  final: #t)

(def %memo-stack-mark (make-continuation-mark-key 'std/make/memo/stack))

(def (make-memo-engine (vfs :- SnapshotVFS)
                       resolver
                       digest-fn: (digest-fn identity)
                       on-suspend: (on-suspend #f)
                       on-resume: (on-resume #f))
  (MemoEngine
   vfs
   resolver
   digest-fn
   (make-mutex 'std/make/memo)
   (make-hash-table)
   (make-hash-table)
   on-suspend
   on-resume))

(def (memo-engine-vfs (engine :- MemoEngine))
  (MemoEngine-vfs engine))

(def (memo-engine-advance-epoch! (engine :- MemoEngine)
                                 (dirty-paths #f)
                                 max-tier: (max-tier #f))
  (vfs-advance-epoch! (MemoEngine-vfs engine) dirty-paths max-tier: max-tier))

(def (memo-get-or-create-entry! (engine :- MemoEngine) key)
  ;; Caller MUST hold (MemoEngine-mx engine).
  (let ((tbl (MemoEngine-entries engine)))
    (or (hash-get tbl key)
        (let ((e (MemoEntry key 'absent 0 0 +vfs-durability-high+
                            #f #f #f '() #f '() #f 0 0 0)))
          (hash-put! tbl key e)
          e))))

;; Detect whether adding edge `caller -> dep` creates a cycle in wait-edges.
;; Caller MUST hold (MemoEngine-mx engine).
(def (memo-find-wait-cycle (engine :- MemoEngine) caller-key dep-key)
  (if (equal? caller-key dep-key)
    (list caller-key dep-key)
    (let ((edges (MemoEngine-wait-edges engine)))
      (let loop ((cur dep-key) (path (list dep-key caller-key)) (seen (list dep-key)))
        (let ((next (hash-get edges cur)))
          (cond
           ((not next) #f)
           ((equal? next caller-key) (reverse (cons caller-key path)))
           ((member next seen) #f)
           (else (loop next (cons next path) (cons next seen)))))))))

;;;----------------------------------------------------------------------------
;;; Shallow Value Eviction (Defeating Dune Watch-Mode Memory Bloat)

;; Evict heavy resident `value` payloads from idle entries whose durability <= max-durability
;; and whose verified-epoch is older than `(current-epoch - min-age)`, while keeping
;; `value-digest`, `changed-at`, and `trace` intact for O(1) Early Cutoff!
;; Returns the number of evicted payloads.
(def (memo-evict-values! (engine :- MemoEngine)
                         min-age: (min-age 0)
                         max-durability: (max-durability +vfs-durability-low+))
  (let ((cur-epoch (vfs-epoch (MemoEngine-vfs engine)))
        (evicted 0))
    (with-lock (MemoEngine-mx engine)
      (lambda ()
        (hash-for-each
         (lambda (_k e)
           (when (and (eq? (MemoEntry-state e) 'clean)
                      (MemoEntry-value-present? e)
                      (fx<= (MemoEntry-min-durability e) max-durability)
                      (fx>= (fx- cur-epoch (MemoEntry-verified-epoch e)) min-age))
             (set! (MemoEntry-value e) #f)
             (set! (MemoEntry-value-present? e) #f)
             (set! evicted (fx+ evicted 1))))
         (MemoEngine-entries engine))))
    evicted))

;;;----------------------------------------------------------------------------
;;; Session Task Queue & Cancellation Drain (Model 34)

(def (session-enqueue! (sess :- MemoSession) thunk)
  (atomic-fxbox-fetch-add! (MemoSession-pending-tasks sess) 1 (memory-order acquire-release))
  (channel-put (MemoSession-ready-ch sess) thunk))

(def (session-task-done! (sess :- MemoSession))
  (let ((prev (atomic-fxbox-fetch-sub! (MemoSession-pending-tasks sess) 1 (memory-order acquire-release))))
    (when (fx= prev 1)
      (channel-close (MemoSession-ready-ch sess))
      (completion-post! (MemoSession-done-comp sess) #t))))

(def (session-cancelled? (sess :- MemoSession))
  (fx= (atomic-fxbox-ref (MemoSession-cancelled? sess) (memory-order acquire)) 1))

(def (waiter-try-claim! (w :- MemoWaiter))
  (fx= (atomic-fxbox-compare-and-swap! (MemoWaiter-claimed w) 0 1 (memory-order acquire-release)) 0))

(def (session-cancel! (sess :- MemoSession) (err #f))
  (let* ((engine (MemoSession-engine sess))
         (epoch (MemoSession-epoch sess))
         (cancel-exn (or err (make-memo-cancelled-error epoch)))
         (to-cancel '()))
    (atomic-fxbox-set! (MemoSession-cancelled? sess) 1 (memory-order release))
    (with-lock (MemoEngine-mx engine)
      (lambda ()
        (when (and err (not (MemoSession-first-error sess)))
          (set! (MemoSession-first-error sess) err))
        (hash-for-each
         (lambda (_k entry)
           (let ((ws (MemoEntry-waiters entry)))
             (when (pair? ws)
               (let loop ((rest ws) (keep '()))
                 (if (null? rest)
                   (set! (MemoEntry-waiters entry) (reverse keep))
                   (let ((w (car rest)))
                     (if (fx= (MemoWaiter-epoch w) epoch)
                       (begin
                         (when (MemoWaiter-caller-key w)
                           (hash-remove! (MemoEngine-wait-edges engine)
                                         (MemoWaiter-caller-key w)))
                         (when (waiter-try-claim! w)
                           (set! to-cancel (cons w to-cancel)))
                         (loop (cdr rest) keep))
                       (loop (cdr rest) (cons w keep)))))))))
         (MemoEngine-entries engine))))
    (for-each
     (lambda (w)
       (session-enqueue!
        sess
        (lambda ()
          (let ((on-res (MemoEngine-on-resume engine))
                (on-err (MemoWaiter-caller-on-err w)))
            (when on-res (on-res))
            (with-catch
             on-err
             (lambda ()
               (resume-with-exception (MemoWaiter-ek w) cancel-exn)))))))
     to-cancel)))

(def (memo-wake-waiters! (sess :- MemoSession) waiters ok? val-or-err dep-digest dep-dur)
  (let* ((engine (MemoSession-engine sess))
         (epoch (MemoSession-epoch sess))
         (cancelled (session-cancelled? sess)))
    (for-each
     (lambda (w)
       (when (waiter-try-claim! w)
         (let ((on-err (MemoWaiter-caller-on-err w)))
           (if (or cancelled (not ok?))
             (let ((exn (if cancelled (make-memo-cancelled-error epoch) val-or-err)))
               (session-enqueue!
                sess
                (lambda ()
                  (let ((on-res (MemoEngine-on-resume engine)))
                    (when on-res (on-res)))
                  (with-catch
                   on-err
                   (lambda ()
                     (resume-with-exception (MemoWaiter-ek w) exn))))))
             (begin
               (let ((rbox (MemoWaiter-caller-rec-box w))
                     (tbox (MemoWaiter-caller-trace-box w))
                     (dbox (MemoWaiter-caller-dur-box w)))
                 (when (and rbox (unbox rbox))
                   (when tbox
                     (set-box! tbox
                               (cons (cons 'memo (cons (MemoWaiter-dep-key w) dep-digest))
                                     (unbox tbox))))
                   (when dbox
                     (set-box! dbox (fxmin (unbox dbox) dep-dur)))))
               (session-enqueue!
                sess
                (lambda ()
                  (let ((on-res (MemoEngine-on-resume engine)))
                    (when on-res (on-res)))
                  (with-catch
                   on-err
                   (lambda ()
                     (resume-with-thunk (MemoWaiter-ek w) (lambda () val-or-err)))))))))))
     waiters)))

;;;----------------------------------------------------------------------------
;;; Direct-Style Effect Handler & Verifying-Trace + Durability Execution

(def (memo-run-with-effects (sess :- MemoSession)
                            caller-key
                            caller-on-err
                            caller-stack
                            rec-box
                            trace-box
                            dur-box
                            impure-box
                            thunk)
  (let* ((engine (MemoSession-engine sess))
         (vfs (MemoEngine-vfs engine))
         (epoch (MemoSession-epoch sess)))
    (with-continuation-mark %memo-stack-mark caller-stack
      (with-handler
        (;; Koka ICFP '21 Tail-Resumptive Fast Path: zero stack capture!
         (tail: (VfsObserve path)
           (let ((obs (vfs-observe vfs path)))
             (when (and rec-box (unbox rec-box))
               (when trace-box
                 (set-box! trace-box (cons (cons 'vfs (cons path obs)) (unbox trace-box))))
               (when dur-box
                 (set-box! dur-box (fxmin (unbox dur-box) (VfsObservation-durability obs)))))
             obs))
         ;; Koka ICFP '21 Tail-Resumptive Fast Path: mark action impure (fail-closed)
         (tail: (MemoImpure)
           (when (and rec-box (unbox rec-box))
             (when impure-box
               (set-box! impure-box #t))
             (when dur-box
               (set-box! dur-box +vfs-durability-low+)))
           #!void)
         ;; OCaml-5 Atomic One-Shot Suspend Handler for dynamic MemoNeed(dep-key)
         ((MemoNeed ek dep-key)
          (cond
           ((session-cancelled? sess)
            (resume-with-exception ek (make-memo-cancelled-error epoch)))
           ((member dep-key caller-stack)
            (let ((cyc (reverse (cons dep-key caller-stack))))
              (resume-with-exception ek (make-memo-cycle-error cyc))))
           (else
            (let ((action #f)
                  (payload #f)
                  (dep-digest #f)
                  (dep-dur +vfs-durability-high+)
                  (spawn-entry #f))
              (with-lock (MemoEngine-mx engine)
                (lambda ()
                  (let ((dep (memo-get-or-create-entry! engine dep-key)))
                    (cond
                     ((session-cancelled? sess)
                      (set! action 'cancel))
                     ((and (eq? (MemoEntry-state dep) 'clean)
                           (fx= (MemoEntry-verified-epoch dep) epoch)
                           (MemoEntry-value-present? dep))
                      (set! action 'hit)
                      (set! payload (MemoEntry-value dep))
                      (set! dep-digest (MemoEntry-value-digest dep))
                      (set! dep-dur (MemoEntry-min-durability dep)))
                     ((and (eq? (MemoEntry-state dep) 'clean)
                           (not (MemoEntry-impure? dep))
                           (MemoEntry-value-present? dep)
                           (fx> (MemoEntry-verified-epoch dep) 0)
                           (fx<= (vfs-durability-last-changed vfs (MemoEntry-min-durability dep))
                                 (MemoEntry-verified-epoch dep)))
                      (set! (MemoEntry-verified-epoch dep) epoch)
                      (set! (MemoEntry-durability-skips dep)
                            (fx+ (MemoEntry-durability-skips dep) 1))
                      (set! action 'hit)
                      (set! payload (MemoEntry-value dep))
                      (set! dep-digest (MemoEntry-value-digest dep))
                      (set! dep-dur (MemoEntry-min-durability dep)))
                     ((and (eq? (MemoEntry-state dep) 'failed)
                           (fx= (MemoEntry-verified-epoch dep) epoch))
                      (set! action 'fail)
                      (set! payload (MemoEntry-error dep)))
                     (else
                      (let ((cyc (and caller-key (memo-find-wait-cycle engine caller-key dep-key))))
                        (if cyc
                          (begin
                            (set! action 'cycle)
                            (set! payload (make-memo-cycle-error cyc)))
                          (let ((w (MemoWaiter ek
                                               (make-atomic-fxbox 0)
                                               caller-key
                                               caller-on-err
                                               rec-box
                                               trace-box
                                               dur-box
                                               dep-key
                                               epoch)))
                            (set! (MemoEntry-waiters dep) (cons w (MemoEntry-waiters dep)))
                            (when caller-key
                              (hash-put! (MemoEngine-wait-edges engine) caller-key dep-key))
                            (unless (eq? (MemoEntry-state dep) 'computing)
                              (set! (MemoEntry-state dep) 'computing)
                              (set! spawn-entry dep))
                            (set! action 'suspend)))))))))
              (case action
                ((hit)
                 (when (and rec-box (unbox rec-box))
                   (when trace-box
                     (set-box! trace-box
                               (cons (cons 'memo (cons dep-key dep-digest)) (unbox trace-box))))
                   (when dur-box
                     (set-box! dur-box (fxmin (unbox dur-box) dep-dur))))
                 (resume ek payload))
                ((fail)
                 (resume-with-exception ek payload))
                ((cycle)
                 (resume-with-exception ek payload))
                ((cancel)
                 (resume-with-exception ek (make-memo-cancelled-error epoch)))
                ((suspend)
                 (let ((on-susp (MemoEngine-on-suspend engine)))
                   (when on-susp (on-susp)))
                 (when spawn-entry
                   (let ((child-stack (cons dep-key caller-stack)))
                     (session-enqueue!
                      sess
                      (lambda ()
                        (memo-execute-entry! sess spawn-entry child-stack)))))
                 #!void)))))))
        (thunk)))))

(def (memo-verify-trace-unchanged? (engine :- MemoEngine) prev-trace)
  (let ((vfs (MemoEngine-vfs engine)))
    (let loop ((items prev-trace))
      (if (null? items)
        #t
        (let* ((item (car items))
               (tag (car item))
               (rest (cdr item)))
          (cond
           ((eq? tag 'vfs)
            (let* ((path (car rest))
                   (old-obs (cdr rest))
                   (new-obs (vfs-observe vfs path)))
              (if (vfs-observation-equal? old-obs new-obs)
                (loop (cdr items))
                #f)))
           ((eq? tag 'memo)
            (let* ((dep-key (car rest))
                   (old-digest (cdr rest)))
              (memo-need dep-key)
              (let ((new-digest
                     (with-lock (MemoEngine-mx engine)
                       (lambda ()
                         (MemoEntry-value-digest (hash-get (MemoEngine-entries engine) dep-key))))))
                (if (equal? old-digest new-digest)
                  (loop (cdr items))
                  #f))))
           (else #f)))))))

(def (memo-finish-entry! (sess :- MemoSession)
                         (entry :- MemoEntry)
                         ok?
                         val-or-err
                         new-digest
                         new-trace
                         new-dur
                         new-impure?
                         cutoff?)
  (let* ((engine (MemoSession-engine sess))
         (epoch (MemoSession-epoch sess))
         (key (MemoEntry-key entry))
         (waiters '())
         (effective-digest #f)
         (effective-dur +vfs-durability-low+))
    (with-lock (MemoEngine-mx engine)
      (lambda ()
        (hash-remove! (MemoEngine-wait-edges engine) key)
        (let ((ws (MemoEntry-waiters entry)))
          (set! (MemoEntry-waiters entry) '())
          (set! waiters ws)
          (for-each
           (lambda (w)
             (when (MemoWaiter-caller-key w)
               (hash-remove! (MemoEngine-wait-edges engine) (MemoWaiter-caller-key w))))
           ws))
        (cond
         ((session-cancelled? sess)
          (set! (MemoEntry-state entry) 'cancelled))
         (ok?
          (set! (MemoEntry-state entry) 'clean)
          (set! (MemoEntry-verified-epoch entry) epoch)
          (set! (MemoEntry-error entry) #f)
          (if cutoff?
            (begin
              (set! (MemoEntry-cutoff-count entry) (fx+ (MemoEntry-cutoff-count entry) 1))
              (set! effective-digest (MemoEntry-value-digest entry))
              (set! effective-dur (MemoEntry-min-durability entry)))
            (let ((same-digest? (and (fx> (MemoEntry-changed-at entry) 0)
                                     (equal? (MemoEntry-value-digest entry) new-digest))))
              (unless same-digest?
                (set! (MemoEntry-changed-at entry) epoch))
              (set! (MemoEntry-value entry) val-or-err)
              (set! (MemoEntry-value-present? entry) #t)
              (set! (MemoEntry-value-digest entry) new-digest)
              (set! (MemoEntry-trace entry) new-trace)
              (set! (MemoEntry-min-durability entry) new-dur)
              (set! (MemoEntry-impure? entry) new-impure?)
              (set! (MemoEntry-recompute-count entry) (fx+ (MemoEntry-recompute-count entry) 1))
              (set! effective-digest new-digest)
              (set! effective-dur new-dur))))
         (else
          (set! (MemoEntry-state entry) 'failed)
          (set! (MemoEntry-verified-epoch entry) epoch)
          (set! (MemoEntry-error entry) val-or-err)))))
    (memo-wake-waiters! sess waiters ok? val-or-err effective-digest effective-dur)))

;; Execute a single-flight entry completely INSIDE the delimited effect prompt so that
;; suspension returns #!void to the carrier VP and memo-finish-entry! fires EXACTLY ONCE
;; on completion or error (even across multi-VP one-shot continuation migrations!).
(def (memo-execute-entry! (sess :- MemoSession) (entry :- MemoEntry) stack)
  (let* ((engine (MemoSession-engine sess))
         (key (MemoEntry-key entry))
         (on-err (lambda (exn)
                   (memo-finish-entry! sess entry #f exn #f '() +vfs-durability-low+ #f #f)))
         (prev-info
          (with-lock (MemoEngine-mx engine)
            (lambda ()
              (vector (and (fx> (MemoEntry-verified-epoch entry) 0)
                           (MemoEntry-value-present? entry)
                           (not (MemoEntry-impure? entry))
                           (not (MemoEntry-error entry)))
                      (MemoEntry-trace entry)))))
         (can-cutoff? (vector-ref prev-info 0))
         (prev-trace (vector-ref prev-info 1))
         (rbox (box #f))
         (tbox (box '()))
         (dbox (box +vfs-durability-high+))
         (ibox (box #f)))
    ;; Install with-catch on the CURRENT carrier VP OUTSIDE memo-run-with-effects so
    ;; zero capturing-thread with-catch continuations ever migrate across SMP threads!
    (with-catch
     on-err
     (lambda ()
       (memo-run-with-effects
        sess key on-err stack rbox tbox dbox ibox
        (lambda ()
          (if (and can-cutoff? (memo-verify-trace-unchanged? engine prev-trace))
            (let ((cached-val
                   (with-lock (MemoEngine-mx engine)
                     (lambda () (MemoEntry-value entry)))))
              (memo-finish-entry! sess entry #t cached-val #f prev-trace
                                  +vfs-durability-high+ #f #t))
            (begin
              (set-box! rbox #t)
              (set-box! tbox '())
              (set-box! dbox +vfs-durability-high+)
              (set-box! ibox #f)
              (let* ((val ((MemoEngine-resolver engine) key))
                     (dig ((MemoEngine-digest-fn engine) val))
                     (imp? (unbox ibox))
                     (dur (if imp? +vfs-durability-low+ (unbox dbox))))
                (memo-finish-entry! sess entry #t val dig (reverse (unbox tbox)) dur imp? #f))))))))))

;;;----------------------------------------------------------------------------
;;; Public Evaluation Entry Points (Structured :std/sync/nursery SMP Carrier Pool)

(def (memo-carrier-loop (sess :- MemoSession))
  (let loop ()
    (let ((thunk (channel-get (MemoSession-ready-ch sess))))
      (unless (eof-object? thunk)
        ;; Avoid dynamic-wind (unwind-protect) around one-shot continuation graft/resume!
        (with-catch
         (lambda (exn)
           (session-task-done! sess)
           (raise exn))
         (lambda ()
           (thunk)
           (session-task-done! sess)))
        (loop)))))

(def (memo-eval-batch (engine :- MemoEngine) keys)
  (if (null? keys)
    '()
    (let* ((epoch (vfs-epoch (MemoEngine-vfs engine)))
           (n-workers (max 1 (available-build-cores)))
           (sess (MemoSession
                  engine
                  epoch
                  (make-channel)
                  (make-atomic-fxbox 0)
                  (make-atomic-fxbox 0)
                  (make-hash-table)
                  #f
                  (make-completion 'std/make/memo/done)))
           (root-on-err (lambda (exn) (session-cancel! sess exn))))
      (for-each
       (lambda (root-key)
         (session-enqueue!
          sess
          (lambda ()
            (with-catch
             root-on-err
             (lambda ()
               (memo-run-with-effects
                sess #f root-on-err '() #f #f #f #f
                (lambda ()
                  (let ((val (memo-need root-key)))
                    (with-lock (MemoEngine-mx engine)
                      (lambda ()
                        (hash-put! (MemoSession-results sess) root-key val)))))))))))
       keys)
      (with-nursery
       (lambda (n)
         (let spawn-loop ((i 0))
           (when (fx< i n-workers)
             (nursery-spawn/name n 'memo-carrier
               (lambda () (memo-carrier-loop sess)))
             (spawn-loop (fx+ i 1))))
         (completion-wait! (MemoSession-done-comp sess)))
       name: 'std/make/memo)
      (let ((err (with-lock (MemoEngine-mx engine)
                   (lambda () (MemoSession-first-error sess)))))
        (when err (raise err))
        (let ((res-tbl (MemoSession-results sess)))
          (map (lambda (k) (hash-get res-tbl k)) keys))))))

(def (memo-eval (engine :- MemoEngine) key)
  (car (memo-eval-batch engine (list key))))

(def (memo-entry-stats (engine :- MemoEngine) key)
  (with-lock (MemoEngine-mx engine)
    (lambda ()
      (let ((e (hash-get (MemoEngine-entries engine) key)))
        (if e
          (list state: (MemoEntry-state e)
                verified-epoch: (MemoEntry-verified-epoch e)
                changed-at: (MemoEntry-changed-at e)
                min-durability: (MemoEntry-min-durability e)
                value-present?: (MemoEntry-value-present? e)
                recompute-count: (MemoEntry-recompute-count e)
                cutoff-count: (MemoEntry-cutoff-count e)
                durability-skips: (MemoEntry-durability-skips e)
                impure?: (MemoEntry-impure? e)
                waiters: (length (MemoEntry-waiters e)))
          #f)))))

(def (memo-engine-live-waiter-count (engine :- MemoEngine))
  (with-lock (MemoEngine-mx engine)
    (lambda ()
      (let ((total 0))
        (hash-for-each
         (lambda (_k e)
           (set! total (fx+ total (length (MemoEntry-waiters e)))))
         (MemoEngine-entries engine))
        total))))

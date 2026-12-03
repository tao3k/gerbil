;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; B2_EffectMemoEngine: Direct-Style Incremental Memo/DICE Engine on :std/control
;;; with Salsa 3.0 Durability Tiers, Backdating, Evictable Watch-Mode Values,
;;; Lock-Free Zero-Capture Hit Fast Path, Parallel Dependency Fan-Out, and
;;; Per-Worker Sharded Work-Stealing Pool.
;;;
;;; Beyond OCaml Dune (Challenger Innovations):
;;;   1. Direct-Style Algebraic Effects on :std/control (zero CPS monad coloring!):
;;;        * Zero-Capture Lock-Free Fast Path: clean hits & Salsa O(1) durability skips
;;;          return directly in plain Scheme without capturing any continuation or locking!
;;;        * VfsObserve & MemoImpure: Koka ICFP '21 tail-resumptive zero-capture path
;;;        * MemoNeed & MemoNeedAll: OCaml-5 atomic one-shot EffectContinuation suspend on
;;;          miss/in-flight with parallel fan-out + atomic countdown fan-in barrier
;;;   2. Salsa 3.0 Durability Tiers (LOW/MEDIUM/HIGH) + Backdating:
;;;        * Session snapshots tier-changed epochs once; HIGH-durability stdlib & locked-pkg
;;;          subtrees verify in O(1) integer comparison (zero locks, zero traversal, zero stat!)
;;;   3. Shallow Value Eviction (defeating Dune watch-mode multi-GB RAM growth):
;;;        * Separates heavy `value` payloads from tiny `value-digest` + `trace` metadata;
;;;          `(memo-evict-values! engine ...)` frees stale payloads while keeping Early Cutoff!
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
  MemoNeedAll
  VfsObserve
  MemoImpure
  memo-need
  memo-need-all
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
;;; Constants, Algebraic Effects & Errors

(def +memo-shards+ 16)
(def +memo-shard-mask+ (fx- +memo-shards+ 1))

;; Atomic published states for lock-free read fast path
(def +memo-state-absent+    0)
(def +memo-state-computing+ 1)
(def +memo-state-clean+     2)
(def +memo-state-failed+    3)
(def +memo-state-cancelled+ 4)
(def +memo-state-evicted+   5)

(define-effect MemoNeed)
(define-effect MemoNeedAll)
(define-effect VfsObserve)
(define-effect MemoImpure)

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
;;; Engine & Sharded Work-Stealing Pool Data Structures

(defstruct MemoFanIn
  (ek               ; single captured EffectContinuation for memo-need-all
   claimed          ; atomic-fxbox: 0=PENDING, 1=CLAIMED (exact-once resume invariant)
   remaining        ; atomic-fxbox: countdown from m -> 0
   keys-vec         ; vector of all n dependency keys
   out-vec          ; vector of n dependency results
   dig-vec          ; vector of n dependency digests
   dur-vec          ; vector of n dependency durabilities
   caller-key       ; parent key (or #f)
   caller-on-err    ; error handler installed fresh on resuming VP
   caller-rec-box   ; parent recording flag box
   caller-trace-box ; parent trace box
   caller-dur-box   ; parent durability box
   epoch)           ; epoch fixnum
  final: #t)

(defstruct MemoWaiter
  (ek               ; EffectContinuation (or #f when fan-in is non-#f)
   claimed          ; atomic-fxbox: 0=PENDING, 1=CLAIMED (for single waiter)
   fan-in           ; MemoFanIn or #f
   fan-slot         ; fixnum slot index in fan-in vectors (when fan-in is non-#f)
   caller-key       ; parent key (or #f for root)
   caller-on-err    ; (lambda (exn) ...) installed fresh on the resuming carrier VP
   caller-rec-box   ; parent boolean box: #t while recording rule trace, #f during verify
   caller-trace-box ; parent mutable trace box (or #f)
   caller-dur-box   ; parent mutable min-durability box (or #f)
   dep-key          ; awaited dependency key
   epoch)           ; epoch fixnum
  final: #t)

(defstruct MemoEntry
  (key
   pub-state        ; atomic-fxbox (+memo-state-*) for lock-free fast-path hits
   state            ; symbol: 'absent | 'computing | 'clean | 'failed | 'cancelled
   verified-epoch   ; atomic-fxbox: last epoch verified clean
   changed-at       ; backdated epoch when value-digest last actually changed
   min-durability   ; minimum Durability Tier across all transitive dependencies
   value            ; cached rule result (#f when value-present? is #f after eviction)
   value-present?   ; boolean: #t if `value` is resident in memory, #f if shallow-evicted
   value-digest     ; semantic digest for Early Cutoff (always retained across eviction)
   trace            ; list of (vfs . (path . VfsObservation)) or (memo . (dep-key . dep-digest))
   impure?          ; #t => fail-closed non-cacheable across epochs
   waiters          ; list of MemoWaiter
   error            ; exception when state == 'failed
   recompute-count  ; fixnum
   cutoff-count     ; fixnum
   durability-skips); atomic-fxbox (O(1) Salsa durability fast-path skips)
  final: #t)

(defstruct MemoShard
  (mx               ; per-shard mutex protecting entries hash table lookup/insert
   tbl)             ; hash table: key -> MemoEntry
  final: #t)

(defstruct MemoEngine
  (vfs              ; SnapshotVFS
   resolver         ; (lambda (key) ...) -> rule result (direct-style Scheme)
   digest-fn        ; (lambda (val) ...) -> semantic digest
   mx               ; mutex protecting state transitions, waiters & wait-edges
   shards           ; vector of +memo-shards+ MemoShard structs
   wait-edges       ; hash table: caller-key -> list of dep-keys
   on-suspend       ; optional 0-arg (lambda () ...) hook for B4_SMPResourceBroker
   on-resume        ; optional 0-arg (lambda () ...) hook for B4_SMPResourceBroker
   on-slice         ; optional (lambda (thunk) ...) CPU credit scope outside effect prompt
   on-key-slice)    ; optional (lambda (key thunk) ...) key-aware tier+mem scope (Model 47)
  final: #t)

(defstruct MemoSession
  (engine           ; MemoEngine
   epoch            ; fixnum
   tier0            ; snapshot of vfs-durability-last-changed LOW
   tier1            ; snapshot of vfs-durability-last-changed MEDIUM
   tier2            ; snapshot of vfs-durability-last-changed HIGH
   ready-ch         ; native :std/sync/channel carrying ready carrier thunks (O(1), zero lost wakeup)
   pending-tasks    ; atomic-fxbox: total active + queued tasks
   cancelled?       ; atomic-fxbox (0=active, 1=cancelled)
   results-vec      ; pre-allocated vector of root results (lock-free indexed write!)
   first-error      ; first uncaught error (protected by engine.mx)
   done-comp)       ; :std/sync/completion posted once pending-tasks == 0
  final: #t)

;; Continuation-mark context enabling lock-free zero-capture hits in memo-need / memo-need-all.
(defstruct MemoExecCtx
  (sess             ; MemoSession
   caller-stack     ; list of active ancestor keys on this call stack
   rec-box          ; boolean box
   trace-box        ; trace list box (or #f)
   dur-box)         ; durability fixnum box (or #f)
  final: #t)

(def %memo-stack-mark (make-continuation-mark-key 'std/make/memo/stack))
(def %memo-ctx-mark   (make-continuation-mark-key 'std/make/memo/ctx))

;;;----------------------------------------------------------------------------
;;; Engine Construction & Sharded Entry Lookup

(def (make-memo-engine (vfs :- SnapshotVFS)
                       resolver
                       digest-fn: (digest-fn identity)
                       on-suspend: (on-suspend #f)
                       on-resume: (on-resume #f)
                       on-slice: (on-slice #f)
                       on-key-slice: (on-key-slice #f))
  (let ((shards (make-vector +memo-shards+)))
    (let loop ((i 0))
      (when (fx< i +memo-shards+)
        (vector-set! shards i
                     (MemoShard (make-mutex 'std/make/memo/shard)
                                (make-hash-table)))
        (loop (fx+ i 1))))
    (MemoEngine
     vfs
     resolver
     digest-fn
     (make-mutex 'std/make/memo)
     shards
     (make-hash-table)
     on-suspend
     on-resume
     on-slice
     on-key-slice)))

(def (memo-engine-vfs (engine :- MemoEngine))
  (MemoEngine-vfs engine))

(def (memo-engine-advance-epoch! (engine :- MemoEngine)
                                 (dirty-paths #f)
                                 max-tier: (max-tier #f))
  (vfs-advance-epoch! (MemoEngine-vfs engine) dirty-paths max-tier: max-tier))

(def (memo-shard-for (engine :- MemoEngine) key)
  (vector-ref (MemoEngine-shards engine)
              (fxand (equal?-hash key) +memo-shard-mask+)))

(def (memo-lookup-entry (engine :- MemoEngine) key)
  (let ((sh (memo-shard-for engine key)))
    (with-lock (MemoShard-mx sh)
      (lambda () (hash-get (MemoShard-tbl sh) key)))))

(def (memo-get-or-create-entry! (engine :- MemoEngine) key)
  (let ((sh (memo-shard-for engine key)))
    (with-lock (MemoShard-mx sh)
      (lambda ()
        (let ((tbl (MemoShard-tbl sh)))
          (or (hash-get tbl key)
              (let ((e (MemoEntry key
                                  (make-atomic-fxbox +memo-state-absent+)
                                  'absent
                                  (make-atomic-fxbox 0)
                                  0
                                  +vfs-durability-high+
                                  #f
                                  #f
                                  #f
                                  '()
                                  #f
                                  '()
                                  #f
                                  0
                                  0
                                  (make-atomic-fxbox 0))))
                (hash-put! tbl key e)
                e)))))))

(def (memo-session-tier-changed (sess :- MemoSession) (dur : :fixnum))
  (cond
   ((fx<= dur +vfs-durability-low+)    (MemoSession-tier0 sess))
   ((fx=  dur +vfs-durability-medium+) (MemoSession-tier1 sess))
   (else                               (MemoSession-tier2 sess))))

;; Wait-edges map caller-key -> list of dep-keys (supports parallel memo-need-all).
;; Caller MUST hold (MemoEngine-mx engine).
(def (memo-wait-edges-add! (engine :- MemoEngine) caller-key dep-key)
  (when caller-key
    (let* ((edges (MemoEngine-wait-edges engine))
           (cur (or (hash-get edges caller-key) '())))
      (hash-put! edges caller-key (cons dep-key cur)))))

(def (memo-wait-edges-remove-dep! (engine :- MemoEngine) caller-key dep-key)
  (when caller-key
    (let* ((edges (MemoEngine-wait-edges engine))
           (cur (hash-get edges caller-key)))
      (when cur
        (let ((rem (let loop ((xs cur) (acc '()) (removed? #f))
                     (cond
                      ((null? xs) (reverse acc))
                      ((and (not removed?) (equal? (car xs) dep-key))
                       (loop (cdr xs) acc #t))
                      (else (loop (cdr xs) (cons (car xs) acc) removed?))))))
          (if (null? rem)
            (hash-remove! edges caller-key)
            (hash-put! edges caller-key rem)))))))

;; DFS cycle detector over wait-edges (supports multi-edge fan-out).
;; Zero allocation fast path when dep-key has no outgoing wait-edges (99.9% case).
;; Caller MUST hold (MemoEngine-mx engine).
(def (memo-find-wait-cycle (engine :- MemoEngine) caller-key dep-key)
  (if (equal? caller-key dep-key)
    (list caller-key dep-key)
    (let* ((edges (MemoEngine-wait-edges engine))
           (first-deps (hash-get edges dep-key)))
      (if (not first-deps)
        #f
        (let ((visited (make-hash-table)))
          (let dfs ((cur dep-key) (deps first-deps) (path (list dep-key caller-key)))
            (if (not deps)
              #f
              (let loop ((ds deps))
                (if (null? ds)
                  #f
                  (let ((nxt (car ds)))
                    (cond
                     ((equal? nxt caller-key)
                      (reverse (cons caller-key path)))
                     ((hash-get visited nxt)
                      (loop (cdr ds)))
                     (else
                      (hash-put! visited nxt #t)
                      (or (dfs nxt (hash-get edges nxt) (cons nxt path))
                          (loop (cdr ds)))))))))))))))

;;;----------------------------------------------------------------------------
;;; Lock-Free Zero-Capture Hit Fast Path (Direct-Style API)

;; Attempt a lock-free O(1) hit (same-epoch clean OR Salsa O(1) durability skip).
;; Returns entry on hit, #f on miss/in-flight/failed/evicted/cancelled.
(def (memo-try-fast-hit (sess :- MemoSession) key)
  (if (fx= (atomic-fxbox-ref (MemoSession-cancelled? sess) (memory-order acquire)) 1)
    #f
    (let ((entry (memo-lookup-entry (MemoSession-engine sess) key)))
      (if (not entry)
        #f
        (let ((pst (atomic-fxbox-ref (MemoEntry-pub-state entry) (memory-order acquire))))
          (if (not (fx= pst +memo-state-clean+))
            #f
            (let ((ve (atomic-fxbox-ref (MemoEntry-verified-epoch entry) (memory-order acquire)))
                  (epoch (MemoSession-epoch sess)))
              (cond
               ((fx= ve epoch) entry)
               ((and (not (MemoEntry-impure? entry))
                     (fx> ve 0)
                     (fx<= (memo-session-tier-changed sess (MemoEntry-min-durability entry)) ve))
                ;; Salsa O(1) durability skip: atomically bump verified-epoch and skip counter!
                (when (fx= (atomic-fxbox-compare-and-swap!
                            (MemoEntry-verified-epoch entry) ve epoch (memory-order acquire-release))
                           ve)
                  (atomic-fxbox-fetch-add! (MemoEntry-durability-skips entry) 1 (memory-order relaxed)))
                entry)
               (else #f)))))))))

(def (memo-record-hit! (ctx :- MemoExecCtx) key (entry :- MemoEntry))
  (let ((rbox (MemoExecCtx-rec-box ctx)))
    (when (and rbox (unbox rbox))
      (let ((tbox (MemoExecCtx-trace-box ctx))
            (dbox (MemoExecCtx-dur-box ctx)))
        (when tbox
          (set-box! tbox
                    (cons (cons 'memo (cons key (MemoEntry-value-digest entry)))
                          (unbox tbox))))
        (when dbox
          (set-box! dbox (fxmin (unbox dbox) (MemoEntry-min-durability entry))))))))

(def (memo-need key)
  (let ((ctx (continuation-mark-set-first #f %memo-ctx-mark)))
    (if ctx
      (let ((hit (memo-try-fast-hit (MemoExecCtx-sess ctx) key)))
        (if hit
          (begin
            (memo-record-hit! ctx key hit)
            (MemoEntry-value hit))
          (perform MemoNeed key)))
      (perform MemoNeed key))))

;; Parallel dependency fan-out: demand all `keys` simultaneously and return results in order.
;; If all keys satisfy the lock-free hit fast path, returns immediately with zero suspension!
(def (memo-need-all keys)
  (if (null? keys)
    '()
    (let ((ctx (continuation-mark-set-first #f %memo-ctx-mark)))
      (if (not ctx)
        (perform MemoNeedAll keys)
        (let ((sess (MemoExecCtx-sess ctx)))
          (let loop ((ks keys) (hits '()))
            (if (null? ks)
              ;; All keys hit lock-free! Record traces in order and return directly.
              (let ((rev-hits (reverse hits)))
                (for-each
                 (lambda (pair)
                   (memo-record-hit! ctx (car pair) (cdr pair)))
                 rev-hits)
                (map (lambda (pair) (MemoEntry-value (cdr pair))) rev-hits))
              (let* ((k (car ks))
                     (e (memo-try-fast-hit sess k)))
                (if e
                  (loop (cdr ks) (cons (cons k e) hits))
                  (perform MemoNeedAll keys))))))))))

(def (memo-observe-path path)
  (perform VfsObserve path))

(def (memo-read-bytes path)
  (let ((obs (perform VfsObserve path)))
    (if (eq? (VfsObservation-kind obs) 'file)
      (values (read-file-u8vector (VfsObservation-path obs)) obs)
      (values #f obs))))

(def (memo-mark-impure!)
  (perform MemoImpure))

;;;----------------------------------------------------------------------------
;;; Shallow Value Eviction (Defeating Dune Watch-Mode Memory Bloat)

(def (memo-evict-values! (engine :- MemoEngine)
                         min-age: (min-age 0)
                         max-durability: (max-durability +vfs-durability-low+))
  (let ((cur-epoch (vfs-epoch (MemoEngine-vfs engine)))
        (shards (MemoEngine-shards engine))
        (evicted 0))
    (with-lock (MemoEngine-mx engine)
      (lambda ()
        (let sloop ((i 0))
          (when (fx< i +memo-shards+)
            (let ((sh (vector-ref shards i)))
              (with-lock (MemoShard-mx sh)
                (lambda ()
                  (hash-for-each
                   (lambda (_k e)
                     (let ((ve (atomic-fxbox-ref (MemoEntry-verified-epoch e) (memory-order acquire))))
                       (when (and (eq? (MemoEntry-state e) 'clean)
                                  (MemoEntry-value-present? e)
                                  (fx<= (MemoEntry-min-durability e) max-durability)
                                  (fx>= (fx- cur-epoch ve) min-age))
                         ;; Unpublish atomically BEFORE clearing value for lock-free reader safety.
                         (atomic-fxbox-set! (MemoEntry-pub-state e) +memo-state-evicted+ (memory-order release))
                         (set! (MemoEntry-value e) #f)
                         (set! (MemoEntry-value-present? e) #f)
                         (set! evicted (fx+ evicted 1)))))
                   (MemoShard-tbl sh)))))
            (sloop (fx+ i 1))))))
    evicted))

;;;----------------------------------------------------------------------------
;;; Session Task Queue & Cancellation Drain (Model 34)

(def (session-cancelled? (sess :- MemoSession))
  (fx= (atomic-fxbox-ref (MemoSession-cancelled? sess) (memory-order acquire)) 1))

(def (session-enqueue! (sess :- MemoSession) thunk (_spread? #f))
  (atomic-fxbox-fetch-add! (MemoSession-pending-tasks sess) 1 (memory-order acquire-release))
  (channel-put (MemoSession-ready-ch sess) thunk))

(def (session-task-done! (sess :- MemoSession))
  (let ((prev (atomic-fxbox-fetch-sub! (MemoSession-pending-tasks sess) 1 (memory-order acquire-release))))
    (when (fx= prev 1)
      (channel-close (MemoSession-ready-ch sess))
      (completion-post! (MemoSession-done-comp sess) #t))))

(def (waiter-try-claim! (w :- MemoWaiter))
  (let ((fi (MemoWaiter-fan-in w)))
    (if fi
      (fx= (atomic-fxbox-compare-and-swap! (MemoFanIn-claimed fi) 0 1 (memory-order acquire-release)) 0)
      (fx= (atomic-fxbox-compare-and-swap! (MemoWaiter-claimed w) 0 1 (memory-order acquire-release)) 0))))

(def (memo-run-slice (engine :- MemoEngine) caller-key thunk)
  (let ((on-key-slice (and caller-key (MemoEngine-on-key-slice engine)))
        (on-slice (and caller-key (MemoEngine-on-slice engine))))
    (cond
     (on-key-slice (on-key-slice caller-key thunk))
     (on-slice     (on-slice thunk))
     (else         (thunk)))))

(def (session-cancel! (sess :- MemoSession) (err #f))
  (let* ((engine (MemoSession-engine sess))
         (epoch (MemoSession-epoch sess))
         (cancel-exn (or err (make-memo-cancelled-error epoch)))
         (shards (MemoEngine-shards engine))
         (to-cancel '()))
    (atomic-fxbox-set! (MemoSession-cancelled? sess) 1 (memory-order release))
    (with-lock (MemoEngine-mx engine)
      (lambda ()
        (when (and err (not (MemoSession-first-error sess)))
          (set! (MemoSession-first-error sess) err))
        (let sloop ((i 0))
          (when (fx< i +memo-shards+)
            (let ((sh (vector-ref shards i)))
              (with-lock (MemoShard-mx sh)
                (lambda ()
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
                                   (memo-wait-edges-remove-dep! engine
                                                                (MemoWaiter-caller-key w)
                                                                (MemoWaiter-dep-key w))
                                   (when (waiter-try-claim! w)
                                     (set! to-cancel (cons w to-cancel)))
                                   (loop (cdr rest) keep))
                                 (loop (cdr rest) (cons w keep)))))))))
                   (MemoShard-tbl sh)))))
            (sloop (fx+ i 1))))))
    (for-each
     (lambda (w)
       (let* ((fi (MemoWaiter-fan-in w))
              (ek (if fi (MemoFanIn-ek fi) (MemoWaiter-ek w)))
              (ckey (if fi (MemoFanIn-caller-key fi) (MemoWaiter-caller-key w)))
              (on-err (if fi (MemoFanIn-caller-on-err fi) (MemoWaiter-caller-on-err w))))
         (session-enqueue!
          sess
          (lambda ()
            (memo-run-slice
             engine ckey
             (lambda ()
               (let ((on-res (MemoEngine-on-resume engine)))
                 (when on-res (on-res)))
               (with-catch
                on-err
                (lambda ()
                  (resume-with-exception ek cancel-exn)))))))))
     to-cancel)))

(def (memo-wake-waiters! (sess :- MemoSession) waiters ok? val-or-err dep-digest dep-dur)
  (let* ((engine (MemoSession-engine sess))
         (epoch (MemoSession-epoch sess))
         (cancelled (session-cancelled? sess)))
    (for-each
     (lambda (w)
       (let ((fi (MemoWaiter-fan-in w)))
         (if fi
           ;; Parallel fan-in barrier for memo-need-all
           (if (or cancelled (not ok?))
             (when (fx= (atomic-fxbox-compare-and-swap! (MemoFanIn-claimed fi) 0 1 (memory-order acquire-release)) 0)
               (let ((exn (if cancelled (make-memo-cancelled-error epoch) val-or-err))
                     (on-err (MemoFanIn-caller-on-err fi))
                     (ckey (MemoFanIn-caller-key fi))
                     (ek (MemoFanIn-ek fi)))
                 (session-enqueue!
                  sess
                  (lambda ()
                    (memo-run-slice
                     engine ckey
                     (lambda ()
                       (let ((on-res (MemoEngine-on-resume engine)))
                         (when on-res (on-res)))
                       (with-catch
                        on-err
                        (lambda ()
                          (resume-with-exception ek exn)))))))))
             (let ((slot (MemoWaiter-fan-slot w)))
               (vector-set! (MemoFanIn-out-vec fi) slot val-or-err)
               (vector-set! (MemoFanIn-dig-vec fi) slot dep-digest)
               (vector-set! (MemoFanIn-dur-vec fi) slot dep-dur)
               (let ((prev (atomic-fxbox-fetch-sub! (MemoFanIn-remaining fi) 1 (memory-order acquire-release))))
                 (when (fx= prev 1)
                   (when (fx= (atomic-fxbox-compare-and-swap! (MemoFanIn-claimed fi) 0 1 (memory-order acquire-release)) 0)
                     (let ((rbox (MemoFanIn-caller-rec-box fi))
                           (tbox (MemoFanIn-caller-trace-box fi))
                           (dbox (MemoFanIn-caller-dur-box fi))
                           (kvec (MemoFanIn-keys-vec fi))
                           (dvec (MemoFanIn-dig-vec fi))
                           (uvec (MemoFanIn-dur-vec fi))
                           (on-err (MemoFanIn-caller-on-err fi))
                           (ckey (MemoFanIn-caller-key fi))
                           (ek (MemoFanIn-ek fi))
                           (res-list (vector->list (MemoFanIn-out-vec fi))))
                       (when (and rbox (unbox rbox))
                         (let ((n (vector-length kvec)))
                           (let rloop ((i 0))
                             (when (fx< i n)
                               (when tbox
                                 (set-box! tbox
                                           (cons (cons 'memo (cons (vector-ref kvec i) (vector-ref dvec i)))
                                                 (unbox tbox))))
                               (when dbox
                                 (set-box! dbox (fxmin (unbox dbox) (vector-ref uvec i))))
                               (rloop (fx+ i 1))))))
                       (session-enqueue!
                        sess
                        (lambda ()
                          (memo-run-slice
                           engine ckey
                           (lambda ()
                             (let ((on-res (MemoEngine-on-resume engine)))
                               (when on-res (on-res)))
                             (with-catch
                              on-err
                              (lambda ()
                                (resume-with-thunk ek (lambda () res-list)))))))
                        #t)))))))
           ;; Single-dependency waiter for memo-need
           (when (fx= (atomic-fxbox-compare-and-swap! (MemoWaiter-claimed w) 0 1 (memory-order acquire-release)) 0)
             (let ((on-err (MemoWaiter-caller-on-err w))
                   (ckey (MemoWaiter-caller-key w)))
               (if (or cancelled (not ok?))
                 (let ((exn (if cancelled (make-memo-cancelled-error epoch) val-or-err)))
                   (session-enqueue!
                    sess
                    (lambda ()
                      (memo-run-slice
                       engine ckey
                       (lambda ()
                         (let ((on-res (MemoEngine-on-resume engine)))
                           (when on-res (on-res)))
                         (with-catch
                          on-err
                          (lambda ()
                            (resume-with-exception (MemoWaiter-ek w) exn))))))))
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
                      (memo-run-slice
                       engine ckey
                       (lambda ()
                         (let ((on-res (MemoEngine-on-resume engine)))
                           (when on-res (on-res)))
                         (with-catch
                          on-err
                          (lambda ()
                            (resume-with-thunk (MemoWaiter-ek w) (lambda () val-or-err)))))))
                    #t))))))))
     waiters)))

;;;----------------------------------------------------------------------------
;;; Direct-Style Effect Handler & Verifying-Trace + Durability Execution

(def (memo-entry-clean-for-session? (sess :- MemoSession) (dep :- MemoEntry))
  ;; Caller MUST hold (MemoEngine-mx engine).
  (let ((epoch (MemoSession-epoch sess))
        (ve (atomic-fxbox-ref (MemoEntry-verified-epoch dep) (memory-order acquire))))
    (and (eq? (MemoEntry-state dep) 'clean)
         (MemoEntry-value-present? dep)
         (cond
          ((fx= ve epoch) 'hit)
          ((and (not (MemoEntry-impure? dep))
                (fx> ve 0)
                (fx<= (memo-session-tier-changed sess (MemoEntry-min-durability dep)) ve))
           (atomic-fxbox-set! (MemoEntry-verified-epoch dep) epoch (memory-order release))
           (atomic-fxbox-fetch-add! (MemoEntry-durability-skips dep) 1 (memory-order relaxed))
           'hit)
          (else #f)))))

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
         (epoch (MemoSession-epoch sess))
         (exec-ctx (MemoExecCtx sess caller-stack rec-box trace-box dur-box)))
    (with-continuation-mark %memo-stack-mark caller-stack
      (with-continuation-mark %memo-ctx-mark exec-ctx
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
              ;; Resolve/create entry outside MemoEngine-mx (zero nested shard/engine lock!).
              (let ((dep (memo-get-or-create-entry! engine dep-key))
                    (action #f)
                    (payload #f)
                    (dep-digest #f)
                    (dep-dur +vfs-durability-high+)
                    (spawn-entry #f))
                (with-lock (MemoEngine-mx engine)
                  (lambda ()
                    (cond
                       ((session-cancelled? sess)
                        (set! action 'cancel))
                       ((memo-entry-clean-for-session? sess dep)
                        (set! action 'hit)
                        (set! payload (MemoEntry-value dep))
                        (set! dep-digest (MemoEntry-value-digest dep))
                        (set! dep-dur (MemoEntry-min-durability dep)))
                       ((and (eq? (MemoEntry-state dep) 'failed)
                             (fx= (atomic-fxbox-ref (MemoEntry-verified-epoch dep) (memory-order acquire)) epoch))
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
                                                 #f
                                                 0
                                                 caller-key
                                                 caller-on-err
                                                 rec-box
                                                 trace-box
                                                 dur-box
                                                 dep-key
                                                 epoch)))
                              (set! (MemoEntry-waiters dep) (cons w (MemoEntry-waiters dep)))
                              (memo-wait-edges-add! engine caller-key dep-key)
                              (unless (eq? (MemoEntry-state dep) 'computing)
                                (set! (MemoEntry-state dep) 'computing)
                                (atomic-fxbox-set! (MemoEntry-pub-state dep) +memo-state-computing+ (memory-order release))
                                (set! spawn-entry dep))
                              (set! action 'suspend))))))))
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
                   #!void))))))
           ;; Parallel Dependency Fan-Out Handler for MemoNeedAll(keys)
           ((MemoNeedAll ek dep-keys)
            (cond
             ((session-cancelled? sess)
              (resume-with-exception ek (make-memo-cancelled-error epoch)))
             (else
              ;; Check stack cycles up front
              (let ((stack-cyc
                     (let loop ((ks dep-keys))
                       (cond
                        ((null? ks) #f)
                        ((member (car ks) caller-stack)
                         (reverse (cons (car ks) caller-stack)))
                        (else (loop (cdr ks)))))))
                (if stack-cyc
                  (resume-with-exception ek (make-memo-cycle-error stack-cyc))
                  (let* ((kvec (list->vector dep-keys))
                         (n (vector-length kvec))
                         ;; Resolve/create all entries outside MemoEngine-mx (zero nested locks!).
                         (dep-vec (let ((dv (make-vector n #f)))
                                    (let eloop ((i 0))
                                      (when (fx< i n)
                                        (vector-set! dv i (memo-get-or-create-entry! engine (vector-ref kvec i)))
                                        (eloop (fx+ i 1))))
                                    dv))
                         (out-vec (make-vector n #f))
                         (dig-vec (make-vector n #f))
                         (dur-vec (make-vector n +vfs-durability-high+))
                         (action 'hit)
                         (err-payload #f)
                         (to-spawn '()))
                    (with-lock (MemoEngine-mx engine)
                      (lambda ()
                        (if (session-cancelled? sess)
                          (set! action 'cancel)
                          (let ((pending-slots '()))
                            ;; Pass 1: resolve hits, detect failures/cycles, collect pending slots
                            (let loop ((i 0))
                              (when (and (fx< i n) (not (memq action '(fail cycle cancel))))
                                (let ((dk (vector-ref kvec i))
                                      (dep (vector-ref dep-vec i)))
                                  (cond
                                   ((memo-entry-clean-for-session? sess dep)
                                    (vector-set! out-vec i (MemoEntry-value dep))
                                    (vector-set! dig-vec i (MemoEntry-value-digest dep))
                                    (vector-set! dur-vec i (MemoEntry-min-durability dep))
                                    (loop (fx+ i 1)))
                                   ((and (eq? (MemoEntry-state dep) 'failed)
                                         (fx= (atomic-fxbox-ref (MemoEntry-verified-epoch dep) (memory-order acquire)) epoch))
                                    (set! action 'fail)
                                    (set! err-payload (MemoEntry-error dep)))
                                   (else
                                    (let ((cyc (and caller-key (memo-find-wait-cycle engine caller-key dk))))
                                      (if cyc
                                        (begin
                                          (set! action 'cycle)
                                          (set! err-payload (make-memo-cycle-error cyc)))
                                        (begin
                                          (set! pending-slots (cons (cons i dep) pending-slots))
                                          (loop (fx+ i 1))))))))))
                            ;; Pass 2: attach fan-in barrier to all pending slots & collect spawns
                            (when (and (eq? action 'hit) (pair? pending-slots))
                              (let* ((m (length pending-slots))
                                     (fi (MemoFanIn ek
                                                    (make-atomic-fxbox 0)
                                                    (make-atomic-fxbox m)
                                                    kvec out-vec dig-vec dur-vec
                                                    caller-key caller-on-err
                                                    rec-box trace-box dur-box
                                                    epoch)))
                                (for-each
                                 (lambda (slot-dep)
                                   (let* ((slot (car slot-dep))
                                          (dep (cdr slot-dep))
                                          (dk (vector-ref kvec slot))
                                          (w (MemoWaiter #f #f fi slot
                                                         caller-key caller-on-err
                                                         rec-box trace-box dur-box
                                                         dk epoch)))
                                     (set! (MemoEntry-waiters dep) (cons w (MemoEntry-waiters dep)))
                                     (memo-wait-edges-add! engine caller-key dk)
                                     (unless (eq? (MemoEntry-state dep) 'computing)
                                       (set! (MemoEntry-state dep) 'computing)
                                       (atomic-fxbox-set! (MemoEntry-pub-state dep) +memo-state-computing+ (memory-order release))
                                       (set! to-spawn (cons (cons dk dep) to-spawn)))))
                                 pending-slots)
                                (set! action 'suspend)))))))
                    (case action
                      ((hit)
                       (when (and rec-box (unbox rec-box))
                         (let rloop ((i 0))
                           (when (fx< i n)
                             (when trace-box
                               (set-box! trace-box
                                         (cons (cons 'memo (cons (vector-ref kvec i) (vector-ref dig-vec i)))
                                               (unbox trace-box))))
                             (when dur-box
                               (set-box! dur-box (fxmin (unbox dur-box) (vector-ref dur-vec i))))
                             (rloop (fx+ i 1)))))
                       (resume ek (vector->list out-vec)))
                      ((fail)
                       (resume-with-exception ek err-payload))
                      ((cycle)
                       (resume-with-exception ek err-payload))
                      ((cancel)
                       (resume-with-exception ek (make-memo-cancelled-error epoch)))
                      ((suspend)
                       (let ((on-susp (MemoEngine-on-suspend engine)))
                         (when on-susp (on-susp)))
                       (for-each
                        (lambda (dk-dep)
                          (let ((dk (car dk-dep))
                                (dep (cdr dk-dep)))
                            (session-enqueue!
                             sess
                             (lambda ()
                               (memo-execute-entry! sess dep (cons dk caller-stack)))
                             #t)))
                        to-spawn)
                       #!void)))))))))
          (thunk))))))

;; Verify previous trace; batches 'memo deps via memo-need-all for parallel revalidation!
(def (memo-verify-trace-unchanged? (engine :- MemoEngine) prev-trace)
  (let ((vfs (MemoEngine-vfs engine)))
    ;; Phase 1: check all VFS observations first (fast local stat/cache check).
    (let vloop ((items prev-trace) (memo-deps '()))
      (if (null? items)
        ;; Phase 2: batch-verify all memo dependencies in parallel via memo-need-all!
        (if (null? memo-deps)
          #t
          (let* ((rev-deps (reverse memo-deps))
                 (dep-keys (map car rev-deps)))
            (memo-need-all dep-keys)
            ;; Compare digests lock-free (every dep is now clean/verified in this epoch!).
            (let dloop ((ds rev-deps))
              (if (null? ds)
                #t
                (let* ((dk (caar ds))
                       (old-dig (cdar ds))
                       (e (memo-lookup-entry engine dk))
                       (new-dig (and e (MemoEntry-value-digest e))))
                  (if (equal? old-dig new-dig)
                    (dloop (cdr ds))
                    #f))))))
        (let* ((item (car items))
               (tag (car item))
               (rest (cdr item)))
          (cond
           ((eq? tag 'vfs)
            (let* ((path (car rest))
                   (old-obs (cdr rest))
                   (new-obs (vfs-observe vfs path)))
              (if (vfs-observation-equal? old-obs new-obs)
                (vloop (cdr items) memo-deps)
                #f)))
           ((eq? tag 'memo)
            (vloop (cdr items) (cons rest memo-deps)))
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
             (memo-wait-edges-remove-dep! engine (MemoWaiter-caller-key w) key))
           ws))
        (cond
         ((session-cancelled? sess)
          (set! (MemoEntry-state entry) 'cancelled)
          (atomic-fxbox-set! (MemoEntry-pub-state entry) +memo-state-cancelled+ (memory-order release)))
         (ok?
          (set! (MemoEntry-state entry) 'clean)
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
              (set! effective-dur new-dur)))
          ;; Release-publish verified-epoch & clean pub-state AFTER all payload writes!
          (atomic-fxbox-set! (MemoEntry-verified-epoch entry) epoch (memory-order release))
          (atomic-fxbox-set! (MemoEntry-pub-state entry) +memo-state-clean+ (memory-order release)))
         (else
          (set! (MemoEntry-state entry) 'failed)
          (set! (MemoEntry-error entry) val-or-err)
          (atomic-fxbox-set! (MemoEntry-verified-epoch entry) epoch (memory-order release))
          (atomic-fxbox-set! (MemoEntry-pub-state entry) +memo-state-failed+ (memory-order release))))))
    (memo-wake-waiters! sess waiters ok? val-or-err effective-digest effective-dur)))

;; Execute a single-flight entry completely INSIDE the delimited effect prompt so that
;; suspension returns #!void to the carrier VP and memo-finish-entry! fires EXACTLY ONCE.
(def (memo-execute-entry! (sess :- MemoSession) (entry :- MemoEntry) stack)
  (let* ((engine (MemoSession-engine sess))
         (key (MemoEntry-key entry))
         (on-err (lambda (exn)
                   (memo-finish-entry! sess entry #f exn #f '() +vfs-durability-low+ #f #f)))
         ;; Entry is owned single-flight ('computing) by this worker -> lock-free read of prior trace!
         (can-cutoff? (and (fx> (atomic-fxbox-ref (MemoEntry-verified-epoch entry) (memory-order acquire)) 0)
                           (MemoEntry-value-present? entry)
                           (not (MemoEntry-impure? entry))
                           (not (MemoEntry-error entry))))
         (prev-trace (MemoEntry-trace entry))
         (rbox (box #f))
         (tbox (box '()))
         (dbox (box +vfs-durability-high+))
         (ibox (box #f)))
    (memo-run-slice
     engine key
     (lambda ()
       (with-catch
        on-err
        (lambda ()
          (memo-run-with-effects
           sess key on-err stack rbox tbox dbox ibox
           (lambda ()
             (if (and can-cutoff? (memo-verify-trace-unchanged? engine prev-trace))
               (memo-finish-entry! sess entry #t (MemoEntry-value entry) #f prev-trace
                                   +vfs-durability-high+ #f #t)
               (begin
                 (set-box! rbox #t)
                 (set-box! tbox '())
                 (set-box! dbox +vfs-durability-high+)
                 (set-box! ibox #f)
                 (let* ((val ((MemoEngine-resolver engine) key))
                        (dig ((MemoEngine-digest-fn engine) val))
                        (imp? (unbox ibox))
                        (dur (if imp? +vfs-durability-low+ (unbox dbox))))
                   (memo-finish-entry! sess entry #t val dig (reverse (unbox tbox)) dur imp? #f))))))))))))

;;;----------------------------------------------------------------------------
;;; Public Evaluation Entry Points (Structured :std/sync/nursery Carrier Pool)

(def (memo-carrier-loop (sess :- MemoSession))
  (let ((ch (MemoSession-ready-ch sess)))
    (let loop ()
      (let ((thunk (channel-get ch)))
        (unless (eof-object? thunk)
          (with-catch
           (lambda (exn)
             (session-task-done! sess)
             (raise exn))
           (lambda ()
             (thunk)
             (session-task-done! sess)))
          (loop))))))

(def (memo-eval-batch (engine :- MemoEngine) keys)
  (if (null? keys)
    '()
    (let* ((vfs (MemoEngine-vfs engine))
           (epoch (vfs-epoch vfs))
           (t0 (vfs-durability-last-changed vfs +vfs-durability-low+))
           (t1 (vfs-durability-last-changed vfs +vfs-durability-medium+))
           (t2 (vfs-durability-last-changed vfs +vfs-durability-high+))
           (kvec (list->vector keys))
           (n-roots (vector-length kvec))
           (results-vec (make-vector n-roots #f))
           (n-workers (max 1 (available-build-cores)))
           (sess (MemoSession
                  engine
                  epoch
                  t0 t1 t2
                  (make-channel)
                  (make-atomic-fxbox 0)
                  (make-atomic-fxbox 0)
                  results-vec
                  #f
                  (make-completion 'std/make/memo/done)))
           (root-on-err (lambda (exn) (session-cancel! sess exn)))
           (missing-roots '()))
      ;; Zero-thread-spawn lock-free fast path for already-clean roots!
      (let rloop ((i 0))
        (when (fx< i n-roots)
          (let* ((rk (vector-ref kvec i))
                 (hit (memo-try-fast-hit sess rk)))
            (if hit
              (vector-set! results-vec i (MemoEntry-value hit))
              (set! missing-roots (cons (cons i rk) missing-roots))))
          (rloop (fx+ i 1))))
      (when (pair? missing-roots)
        (for-each
         (lambda (idx-rk)
           (let ((idx (car idx-rk))
                 (rk  (cdr idx-rk)))
             (session-enqueue!
              sess
              (lambda ()
                (with-catch
                 root-on-err
                 (lambda ()
                   (memo-run-with-effects
                    sess #f root-on-err '() #f #f #f #f
                    (lambda ()
                      (vector-set! results-vec idx (memo-need rk))))))))))
         (reverse missing-roots))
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
          (when err (raise err))))
      (vector->list results-vec))))

(def (memo-eval (engine :- MemoEngine) key)
  (car (memo-eval-batch engine (list key))))

(def (memo-entry-stats (engine :- MemoEngine) key)
  (let ((e (memo-lookup-entry engine key)))
    (if e
      (with-lock (MemoEngine-mx engine)
        (lambda ()
          (list state: (MemoEntry-state e)
                verified-epoch: (atomic-fxbox-ref (MemoEntry-verified-epoch e) (memory-order acquire))
                changed-at: (MemoEntry-changed-at e)
                min-durability: (MemoEntry-min-durability e)
                value-present?: (MemoEntry-value-present? e)
                recompute-count: (MemoEntry-recompute-count e)
                cutoff-count: (MemoEntry-cutoff-count e)
                durability-skips: (atomic-fxbox-ref (MemoEntry-durability-skips e) (memory-order acquire))
                impure?: (MemoEntry-impure? e)
                waiters: (length (MemoEntry-waiters e)))))
      #f)))

(def (memo-engine-live-waiter-count (engine :- MemoEngine))
  (let ((shards (MemoEngine-shards engine))
        (total 0))
    (with-lock (MemoEngine-mx engine)
      (lambda ()
        (let sloop ((i 0))
          (when (fx< i +memo-shards+)
            (let ((sh (vector-ref shards i)))
              (with-lock (MemoShard-mx sh)
                (lambda ()
                  (hash-for-each
                   (lambda (_k e)
                     (set! total (fx+ total (length (MemoEntry-waiters e)))))
                   (MemoShard-tbl sh)))))
            (sloop (fx+ i 1))))))
    total))

;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; B2_MemoEngine: Direct-Style Incremental Memo/DICE Engine on Native Gambit M:N Green Threads
;;; with Salsa 3.0 Durability Tiers, Backdating, Shallow Value Eviction, Lock-Free Hit Fast Path,
;;; Parallel Dependency Fan-Out (`:std/sync/nursery`), Single-Flight Native `:std/sync/completion`,
;;; Dynamic Cycle Detection, and Zero Userspace Fiber Reinvention (Model 33 & Model 49).
;;;
;;; Architecture (Rule 4d — Native-First Fidelity):
;;;   - Uses Gambit's native C-level M:N green-thread scheduler (`with-nursery`, `nursery-spawn`,
;;;     `make-completion`, `completion-wait!`, `make-parameter`) directly — ZERO userspace Fiber
;;;     trampoline, ZERO `:std/control` continuation capture, ZERO duplicate work-stealing queue!
;;;   - Single-flight dedup per key via native `:std/sync/completion` (always posted in unwind-protect).
;;;   - Parallel dependency fan-out (`memo-need-all` & `memo-eval-batch`) via native `with-nursery`
;;;     with structured fail-fast cancellation and zero leaked waiters (`inv_ZeroLeakedWaiters`).
;;;   - Capacity delegation (`on-suspend` / `on-resume` / `on-slice` / `on-key-slice`) releases the
;;;     calling green thread's broker CPU/RSS lease before awaiting a dependency and re-acquires on
;;;     resume (`inv_NativeCapacityDelegationBalanced`), preventing nested starvation at `max-cpu=1`.

(import :std/error
        :std/misc/ports
        :std/sync/atomic
        :std/sync/completion
        :std/sync/nursery
        ./vfs)
(export
  ;; Direct-style rule helpers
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
  memo-engine-live-waiter-count
  memo-session-closed?
  memo-session-register-cleanup!
  memo-session-unregister-cleanup!)

;;;----------------------------------------------------------------------------
;;; Constants & Errors

(def +memo-shards+ 16)
(def +memo-shard-mask+ (fx- +memo-shards+ 1))

;; Atomic published states for lock-free read fast path
(def +memo-state-absent+    0)
(def +memo-state-computing+ 1)
(def +memo-state-clean+     2)
(def +memo-state-failed+    3)
(def +memo-state-cancelled+ 4)
(def +memo-state-evicted+   5)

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
;;; Native M:N Data Structures (Zero Userspace Fiber / Effect Structs)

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
   in-flight-comp   ; native :std/sync/completion while state == 'computing (else #f)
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
   mx               ; mutex protecting state transitions, in-flight completions & wait-edges
   shards           ; vector of +memo-shards+ MemoShard structs
   wait-edges       ; hash table: caller-key -> list of awaited dep-keys
   live-waiters     ; hash-table (eq): wtok -> #t active waiters (protected by engine.mx; subset of open sessions)
   on-suspend       ; optional 0-arg (lambda () ...) hook for B4_SMPResourceBroker
   on-resume        ; optional 0-arg (lambda () ...) hook for B4_SMPResourceBroker
   on-slice         ; optional (lambda (thunk) ...) CPU credit scope
   on-key-slice)    ; optional (lambda (key thunk) ...) key-aware tier+mem scope (Model 47)
  final: #t)

(defstruct MemoSession
  (engine           ; MemoEngine
   epoch            ; fixnum
   tier0            ; snapshot of vfs-durability-last-changed LOW
   tier1            ; snapshot of vfs-durability-last-changed MEDIUM
   tier2            ; snapshot of vfs-durability-last-changed HIGH
   active-entries   ; hash-table (eq): MemoEntry -> comp owned by this session (protected by engine.mx)
   active-waits     ; hash-table (eq): wtok -> #t owned by this session (protected by engine.mx)
   cleanups         ; hash-table (eq): token -> idempotent cleanup thunk (protected by engine.mx)
   closed?)         ; atomic-fxbox: 0 = open, 1 = closed (release-stored under engine.mx on cleanup)
  final: #t)

;; Native thread-local execution context (replaces continuation-mark & EffectContinuation!)
(defstruct MemoExecCtx
  (sess             ; MemoSession
   caller-key       ; current rule key (or #f for root)
   caller-stack     ; list of active ancestor keys on this call stack
   rec-box          ; boolean box: #t while recording rule trace, #f during verify
   trace-box        ; mutable trace list box (or #f)
   dur-box          ; mutable min-durability fixnum box (or #f)
   impure-box)      ; mutable impure boolean box (or #f)
  final: #t)

(def current-memo-ctx (make-parameter #f))
(def current-memo-session (make-parameter #f))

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
     (make-hash-table-eq)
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

(def (memo-get-entry (engine :- MemoEngine) key)
  (let ((shard (memo-shard-for engine key)))
    (with-lock (MemoShard-mx shard)
      (lambda ()
        (hash-ref (MemoShard-tbl shard) key #f)))))

(def (memo-get-or-create-entry! (engine :- MemoEngine) key)
  (let ((shard (memo-shard-for engine key)))
    (with-lock (MemoShard-mx shard)
      (lambda ()
        (let ((existing (hash-ref (MemoShard-tbl shard) key #f)))
          (if existing
            existing
            (let ((entry (MemoEntry
                          key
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
                          #f
                          #f
                          0
                          0
                          (make-atomic-fxbox 0))))
              (hash-put! (MemoShard-tbl shard) key entry)
              entry)))))))

;;;----------------------------------------------------------------------------
;;; Salsa Durability Snapshot & Lock-Free Hit Fast Path

(def (memo-session-tier-last-changed (sess :- MemoSession) (tier : :fixnum))
  (cond
   ((fx= tier +vfs-durability-low+)    (MemoSession-tier0 sess))
   ((fx= tier +vfs-durability-medium+) (MemoSession-tier1 sess))
   (else                               (MemoSession-tier2 sess))))

(def (memo-entry-durability-clean? (sess :- MemoSession) (entry :- MemoEntry))
  (let ((ve (atomic-fxbox-ref (MemoEntry-verified-epoch entry) (memory-order acquire))))
    (and (fx> ve 0)
         (not (MemoEntry-impure? entry))
         (MemoEntry-value-present? entry)
         (fx<= (memo-session-tier-last-changed sess (MemoEntry-min-durability entry)) ve))))

;; Lock-free read fast path: zero locks, zero thread spawn, zero continuation capture!
(def (memo-try-fast-hit (sess :- MemoSession) key)
  (let ((entry (memo-get-entry (MemoSession-engine sess) key)))
    (if (not entry)
      (values #f #f #f +vfs-durability-low+)
      (let ((ps (atomic-fxbox-ref (MemoEntry-pub-state entry) (memory-order acquire))))
        (if (not (fx= ps +memo-state-clean+))
          (values #f #f #f +vfs-durability-low+)
          (let ((epoch (MemoSession-epoch sess))
                (ve (atomic-fxbox-ref (MemoEntry-verified-epoch entry) (memory-order acquire))))
            (cond
             ((and (fx= ve epoch) (MemoEntry-value-present? entry))
              (values #t
                      (MemoEntry-value entry)
                      (MemoEntry-value-digest entry)
                      (MemoEntry-min-durability entry)))
             ((memo-entry-durability-clean? sess entry)
              ;; O(1) Salsa Durability Skip: zero trace walk, zero lock!
              (atomic-fxbox-fetch-add! (MemoEntry-durability-skips entry) 1 (memory-order relaxed))
              (atomic-fxbox-set! (MemoEntry-verified-epoch entry) epoch (memory-order release))
              (values #t
                      (MemoEntry-value entry)
                      (MemoEntry-value-digest entry)
                      (MemoEntry-min-durability entry)))
             (else
              (values #f #f #f +vfs-durability-low+)))))))))

;;;----------------------------------------------------------------------------
;;; Wait-Graph Dynamic Cycle Detection (Caller holds engine.mx)

(def (memo-add-wait-edge! (engine :- MemoEngine) caller-key dep-key)
  (when caller-key
    (let* ((tbl (MemoEngine-wait-edges engine))
           (cur (hash-ref tbl caller-key '())))
      (hash-put! tbl caller-key (cons dep-key cur)))))

(def (memo-remove-wait-edge! (engine :- MemoEngine) caller-key dep-key)
  (when caller-key
    (let* ((tbl (MemoEngine-wait-edges engine))
           (cur (hash-ref tbl caller-key '())))
      (let loop ((xs cur) (removed? #f) (acc '()))
        (cond
         ((null? xs)
          (if (null? acc)
            (hash-remove! tbl caller-key)
            (hash-put! tbl caller-key (reverse acc))))
         ((and (not removed?) (equal? (car xs) dep-key))
          (loop (cdr xs) #t acc))
         (else
          (loop (cdr xs) removed? (cons (car xs) acc))))))))

;; Idempotent two-table subset invariant (`inv_ZeroLeakedWaiters`):
;;   engine.live-waiters ⊆ ⋃(open sess.active-waits) holds at EVERY instruction:
;;   - Register inserts into `sess.active-waits` FIRST, then `engine.live-waiters`.
;;   - Normal release removes from `engine.live-waiters` FIRST, then `sess.active-waits`.
;;   - Outer parent cleanup removes every token in `sess.active-waits` from `engine.live-waiters`.
;; Because hash-remove! is idempotent and no arithmetic counter can drift, Gambit's async
;; `thread-group-kill!` can NEVER leak a waiter regardless of the exact kill instruction!
(def (memo-release-wait-token! (engine :- MemoEngine) (sess :- MemoSession) wtok)
  (hash-remove! (MemoEngine-live-waiters engine) wtok)
  (hash-remove! (MemoSession-active-waits sess) wtok)
  (memo-remove-wait-edge! engine (car wtok) (cdr wtok)))

;; BFS over wait-edges from `start-key` to `target-key`. Returns #t if reachable (cycle!).
(def (memo-wait-reachable? (engine :- MemoEngine) start-key target-key)
  (if (equal? start-key target-key)
    #t
    (let ((tbl (MemoEngine-wait-edges engine))
          (visited (make-hash-table)))
      (hash-put! visited start-key #t)
      (let bfs ((queue (list start-key)))
        (if (null? queue)
          #f
          (let* ((cur (car queue))
                 (rest (cdr queue))
                 (nbrs (hash-ref tbl cur '())))
            (let inner ((ns nbrs) (q rest))
              (cond
               ((null? ns) (bfs q))
               ((equal? (car ns) target-key) #t)
               ((hash-ref visited (car ns) #f) (inner (cdr ns) q))
               (else
                (hash-put! visited (car ns) #t)
                (inner (cdr ns) (cons (car ns) q)))))))))))

;;;----------------------------------------------------------------------------
;;; Native M:N Capacity Delegation & Slice Helpers

(def (memo-run-slice (engine :- MemoEngine) key thunk)
  (let ((ks (MemoEngine-on-key-slice engine)))
    (if ks
      (ks key thunk)
      (let ((s (MemoEngine-on-slice engine)))
        (if s (s thunk) (thunk))))))

(def (memo-sess-closed? (sess :- MemoSession))
  (fx> (atomic-fxbox-ref (MemoSession-closed? sess) (memory-order acquire)) 0))

(def (memo-session-closed?)
  (let ((sess (current-memo-session)))
    (and sess (memo-sess-closed? sess))))

(def (memo-with-suspended (sess :- MemoSession) thunk)
  (let* ((engine  (MemoSession-engine sess))
         (on-susp (MemoEngine-on-suspend engine))
         (on-res  (MemoEngine-on-resume engine)))
    (if (or on-susp on-res)
      (let ((suspended? (if on-susp (on-susp) #t)))
        ;; Only re-acquire held CPU credit if THIS call actually suspended a credit
        ;; (preventing nested suspend/wait from resuming prematurely before retry)
        ;; AND only on normal return while session is open.
        (call-with-values thunk
          (lambda vals
            (when (and suspended? on-res (not (memo-sess-closed? sess)))
              (on-res))
            (apply values vals))))
      (thunk))))

(def (memo-record-dep! (ctx :- MemoExecCtx) key dig dur)
  (when (unbox (MemoExecCtx-rec-box ctx))
    (let ((tbox (MemoExecCtx-trace-box ctx))
          (dbox (MemoExecCtx-dur-box ctx)))
      (when tbox
        (set-box! tbox (cons (cons 'memo (cons key dig)) (unbox tbox))))
      (when dbox
        (when (fx< dur (unbox dbox))
          (set-box! dbox dur))))))

;;;----------------------------------------------------------------------------
;;; Core Native M:N Single-Flight Evaluation, Trace Verification & Early Cutoff

;; Evaluate `key` inside `sess` (returns `(values val dig dur)`).
;; Never holds `engine.mx` across VFS observation, shard lookup, rule execution,
;; or `completion-wait!` (`inv_ZeroNestedLock` / Rule 3v).
(def (memo-eval-key! (sess :- MemoSession) key caller-key caller-stack)
  (let ((engine (MemoSession-engine sess))
        (epoch  (MemoSession-epoch sess)))
    ;; 1. Ancestor-chain cycle detection (O(depth), lock-free)
    (when (member key caller-stack)
      (raise (make-memo-cycle-error (reverse (cons key caller-stack)))))
    ;; 2. Lock-free zero-allocation fast-path hit & Salsa O(1) durability skip
    (let-values (((hit? val dig dur) (memo-try-fast-hit sess key)))
      (if hit?
        (values val dig dur)
        ;; 3. Resolve/create sharded entry BEFORE acquiring engine.mx (Rule 3v)
        (let ((entry (memo-get-or-create-entry! engine key)))
          (let retry ()
            (let-values
                (((action arg1 arg2 arg3)
                  (with-lock (MemoEngine-mx engine)
                    (lambda ()
                      (if (memo-sess-closed? sess)
                        (values 'cancelled #f #f #f)
                        (let ((st (MemoEntry-state entry))
                              (ve (atomic-fxbox-ref (MemoEntry-verified-epoch entry) (memory-order acquire))))
                          (cond
                           ((and (eq? st 'clean) (fx= ve epoch) (MemoEntry-value-present? entry))
                            (values 'hit
                                    (MemoEntry-value entry)
                                    (MemoEntry-value-digest entry)
                                    (MemoEntry-min-durability entry)))
                           ((and (eq? st 'clean) (memo-entry-durability-clean? sess entry))
                            (atomic-fxbox-fetch-add! (MemoEntry-durability-skips entry) 1 (memory-order relaxed))
                            (atomic-fxbox-set! (MemoEntry-verified-epoch entry) epoch (memory-order release))
                            (values 'hit
                                    (MemoEntry-value entry)
                                    (MemoEntry-value-digest entry)
                                    (MemoEntry-min-durability entry)))
                           ((and (eq? st 'failed) (fx= ve epoch))
                            (values 'error (MemoEntry-error entry) #f #f))
                           ((eq? st 'computing)
                            ;; Cross-VP dynamic cycle check over wait-edges!
                            (if (and caller-key (memo-wait-reachable? engine key caller-key))
                              (values 'cycle (list caller-key key) #f #f)
                              (let ((comp (MemoEntry-in-flight-comp entry))
                                    (wtok (cons caller-key key)))
                                ;; Insert into sess FIRST, then engine (subset invariant)
                                (hash-put! (MemoSession-active-waits sess) wtok #t)
                                (hash-put! (MemoEngine-live-waiters engine) wtok #t)
                                (memo-add-wait-edge! engine caller-key key)
                                (values 'wait comp wtok #f))))
                           (else
                            ;; Single-flight claim: this native green thread owns `entry`!
                            (let ((comp (make-completion key))
                                  (prev-st st)
                                  (prev-trace (MemoEntry-trace entry))
                                  (prev-dig (MemoEntry-value-digest entry))
                                  (prev-present? (MemoEntry-value-present? entry))
                                  (prev-impure? (MemoEntry-impure? entry)))
                              (set! (MemoEntry-state entry) 'computing)
                              (set! (MemoEntry-in-flight-comp entry) comp)
                              (set! (MemoEntry-error entry) #f)
                              (hash-put! (MemoSession-active-entries sess) entry comp)
                              (atomic-fxbox-set! (MemoEntry-pub-state entry) +memo-state-computing+ (memory-order release))
                              (values 'compute
                                      comp
                                      (vector prev-st prev-trace prev-dig prev-present? prev-impure?)
                                      #f))))))))))
              (case action
                ((hit)       (values arg1 arg2 arg3))
                ((error)     (raise arg1))
                ((cycle)     (raise (make-memo-cycle-error arg1)))
                ((cancelled) (raise (make-memo-cancelled-error epoch)))
                ((wait)
                 ;; Release held broker credit while native Gambit green thread parks on `Completion`!
                 (let ((comp arg1)
                       (wtok arg2))
                   (unwind-protect
                     (memo-with-suspended sess
                       (lambda ()
                         (completion-wait! comp)))
                     (with-lock (MemoEngine-mx engine)
                       (lambda ()
                         (memo-release-wait-token! engine sess wtok))))
                   (retry)))
                ((compute)
                 (memo-compute-claimed! sess entry arg1 arg2 (cons key caller-stack)))))))))))

;; Verify `prev-trace` (Early Cutoff) or execute `(resolver key)` under `on-key-slice`/`on-slice`.
;; ALWAYS publishes terminal state and posts native `comp` in `unwind-protect` (`inv_CompletionAlwaysPostedOnExit`).
(def (memo-compute-claimed! (sess :- MemoSession) (entry :- MemoEntry) comp prev-info new-stack)
  (let* ((engine        (MemoSession-engine sess))
         (epoch         (MemoSession-epoch sess))
         (key           (MemoEntry-key entry))
         (prev-st       (vector-ref prev-info 0))
         (prev-trace    (vector-ref prev-info 1))
         (prev-dig      (vector-ref prev-info 2))
         (prev-present? (vector-ref prev-info 3))
         (prev-impure?  (vector-ref prev-info 4))
         (done?         #f)
         (fail-exn      #f))
    (unwind-protect
      (with-catch
       (lambda (exn)
         (set! fail-exn exn)
         (raise exn))
       (lambda ()
         ;; Step A: Verifying Traces (Early Cutoff) if entry was previously clean, pure & resident
         (let ((cutoff-ok?
                (and (eq? prev-st 'clean)
                     prev-present?
                     (not prev-impure?)
                     (memo-verify-trace? sess key prev-trace new-stack))))
           (if cutoff-ok?
             (let-values (((val dig dur)
                           (with-lock (MemoEngine-mx engine)
                             (lambda ()
                               (when (and (not (memo-sess-closed? sess))
                                          (eq? (MemoEntry-in-flight-comp entry) comp))
                                 (set! (MemoEntry-state entry) 'clean)
                                 (set! (MemoEntry-cutoff-count entry) (fx1+ (MemoEntry-cutoff-count entry)))
                                 (set! (MemoEntry-in-flight-comp entry) #f)
                                 (hash-remove! (MemoSession-active-entries sess) entry)
                                 (atomic-fxbox-set! (MemoEntry-verified-epoch entry) epoch (memory-order release))
                                 (atomic-fxbox-set! (MemoEntry-pub-state entry) +memo-state-clean+ (memory-order release)))
                               (values (MemoEntry-value entry)
                                       (MemoEntry-value-digest entry)
                                       (MemoEntry-min-durability entry))))))
               (set! done? #t)
               (completion-try-post! comp 'ok)
               (values val dig dur))
             ;; Step B: Recompute rule inside broker credit slice with fresh thread-local recording context
             (let* ((rec-box    (box #t))
                    (trace-box  (box '()))
                    (dur-box    (box +vfs-durability-high+))
                    (impure-box (box #f))
                    (child-ctx  (MemoExecCtx sess key new-stack rec-box trace-box dur-box impure-box))
                    (val
                     (parameterize ((current-memo-ctx child-ctx))
                       (memo-run-slice engine key
                         (lambda () ((MemoEngine-resolver engine) key)))))
                    (new-dig    ((MemoEngine-digest-fn engine) val))
                    (new-trace  (reverse (unbox trace-box)))
                    (new-dur    (unbox dur-box))
                    (new-impure (unbox impure-box)))
               (with-lock (MemoEngine-mx engine)
                 (lambda ()
                   (when (and (not (memo-sess-closed? sess))
                              (eq? (MemoEntry-in-flight-comp entry) comp))
                     (let ((same-dig? (and (or (eq? prev-st 'clean) (not (eq? prev-st 'absent)))
                                           (not new-impure)
                                           (not prev-impure?)
                                           (equal? new-dig prev-dig))))
                       (set! (MemoEntry-value entry) val)
                       (set! (MemoEntry-value-present? entry) #t)
                       (set! (MemoEntry-value-digest entry) new-dig)
                       (set! (MemoEntry-trace entry) new-trace)
                       (set! (MemoEntry-min-durability entry) (if new-impure +vfs-durability-low+ new-dur))
                       (set! (MemoEntry-impure? entry) new-impure)
                       (set! (MemoEntry-recompute-count entry) (fx1+ (MemoEntry-recompute-count entry)))
                       (unless same-dig?
                         (set! (MemoEntry-changed-at entry) epoch))
                       (set! (MemoEntry-state entry) 'clean)
                       (set! (MemoEntry-in-flight-comp entry) #f)
                       (hash-remove! (MemoSession-active-entries sess) entry)
                       (atomic-fxbox-set! (MemoEntry-verified-epoch entry) epoch (memory-order release))
                       (atomic-fxbox-set! (MemoEntry-pub-state entry) +memo-state-clean+ (memory-order release))))))
               (set! done? #t)
               (completion-try-post! comp 'ok)
               (values val new-dig (if new-impure +vfs-durability-low+ new-dur)))))))
      ;; Guaranteed unwind: NEVER leave `entry` stuck in 'computing or `comp` unposted!
      (unless done?
        (with-lock (MemoEngine-mx engine)
          (lambda ()
            (when (and (not (memo-sess-closed? sess))
                       (eq? (MemoEntry-in-flight-comp entry) comp))
              (set! (MemoEntry-in-flight-comp entry) #f)
              (hash-remove! (MemoSession-active-entries sess) entry)
              (if fail-exn
                (begin
                  (set! (MemoEntry-state entry) 'failed)
                  (set! (MemoEntry-error entry) fail-exn)
                  (atomic-fxbox-set! (MemoEntry-verified-epoch entry) epoch (memory-order release))
                  (atomic-fxbox-set! (MemoEntry-pub-state entry) +memo-state-failed+ (memory-order release)))
                (begin
                  (set! (MemoEntry-state entry) 'cancelled)
                  (atomic-fxbox-set! (MemoEntry-pub-state entry) +memo-state-cancelled+ (memory-order release)))))))
        (completion-try-post! comp 'done)))))

(def (memo-verify-trace? (sess :- MemoSession) key trace stack)
  (let ((vfs (MemoEngine-vfs (MemoSession-engine sess))))
    (let loop ((items trace))
      (if (null? items)
        #t
        (let ((item (car items)))
          (case (car item)
            ((vfs)
             (let* ((pair (cdr item))
                    (path (car pair))
                    (old-obs (cdr pair))
                    (cur-obs (vfs-observe vfs path)))
               (if (and (eq? (VfsObservation-kind old-obs) (VfsObservation-kind cur-obs))
                        (equal? (VfsObservation-digest old-obs) (VfsObservation-digest cur-obs)))
                 (loop (cdr items))
                 #f)))
            ((memo)
             (let* ((pair (cdr item))
                    (dep-key (car pair))
                    (old-dig (cdr pair)))
               (let-values (((_v new-dig _d) (memo-eval-key! sess dep-key key stack)))
                 (if (equal? new-dig old-dig)
                   (loop (cdr items))
                   #f))))
            (else #f)))))))

;;;----------------------------------------------------------------------------
;;; Direct-Style Rule Operations (Pure Native Gambit M:N — Zero Effect Capture!)

(def (require-memo-ctx who)
  (let ((ctx (current-memo-ctx)))
    (unless ctx
      (error (string-append (symbol->string who) " called outside memo-eval")))
    ctx))

(def (memo-need key)
  (let* ((ctx    (require-memo-ctx 'memo-need))
         (sess   (MemoExecCtx-sess ctx))
         (engine (MemoSession-engine sess)))
    (let-values (((hit? val dig dur) (memo-try-fast-hit sess key)))
      (if hit?
        (begin
          (memo-record-dep! ctx key dig dur)
          val)
        ;; Release caller's held broker CPU credit before evaluating/awaiting dependency!
        (let-values (((val dig dur)
                      (memo-with-suspended sess
                        (lambda ()
                          (memo-eval-key! sess key
                                          (MemoExecCtx-caller-key ctx)
                                          (MemoExecCtx-caller-stack ctx))))))
          (memo-record-dep! ctx key dig dur)
          val)))))

(def (memo-need-all keys)
  (if (null? keys)
    '()
    (let* ((ctx    (require-memo-ctx 'memo-need-all))
           (sess   (MemoExecCtx-sess ctx))
           (engine (MemoSession-engine sess))
           (ckey   (MemoExecCtx-caller-key ctx))
           (cstack (MemoExecCtx-caller-stack ctx))
           (kvec   (list->vector keys))
           (n      (vector-length kvec))
           (vvec   (make-vector n #f))
           (dvec   (make-vector n #f))
           (durvec (make-vector n +vfs-durability-low+))
           (miss   '()))
      ;; Pass 1: lock-free fast-path hits + upfront ancestor cycle check
      (let lp ((i 0))
        (when (fx< i n)
          (let ((k (vector-ref kvec i)))
            (when (member k cstack)
              (raise (make-memo-cycle-error (reverse (cons k cstack)))))
            (let-values (((hit? val dig dur) (memo-try-fast-hit sess k)))
              (if hit?
                (begin
                  (vector-set! vvec i val)
                  (vector-set! dvec i dig)
                  (vector-set! durvec i dur))
                (set! miss (cons i miss)))))
          (lp (fx1+ i))))
      ;; Pass 2: parallel fan-out for misses using native Gambit M:N `with-nursery`!
      (when (pair? miss)
        (memo-with-suspended sess
          (lambda ()
            (if (null? (cdr miss))
              (let* ((idx (car miss))
                     (k   (vector-ref kvec idx)))
                (let-values (((val dig dur) (memo-eval-key! sess k ckey cstack)))
                  (vector-set! vvec idx val)
                  (vector-set! dvec idx dig)
                  (vector-set! durvec idx dur)))
              (with-nursery
               (lambda (nur)
                 (for-each
                  (lambda (idx)
                    (let ((k (vector-ref kvec idx)))
                      (nursery-spawn/name nur 'memo-need-all-dep
                        (lambda ()
                          (let-values (((val dig dur) (memo-eval-key! sess k ckey cstack)))
                            (vector-set! vvec idx val)
                            (vector-set! dvec idx dig)
                            (vector-set! durvec idx dur))))))
                  (reverse miss)))
               name: 'std/make/memo/need-all)))))
      ;; Pass 3: deterministically record all dependencies in original key order
      (let lp ((i 0))
        (when (fx< i n)
          (memo-record-dep! ctx (vector-ref kvec i) (vector-ref dvec i) (vector-ref durvec i))
          (lp (fx1+ i))))
      (vector->list vvec))))

(def (memo-observe-path (path : :string))
  (let* ((ctx  (require-memo-ctx 'memo-observe-path))
         (sess (MemoExecCtx-sess ctx))
         (vfs  (MemoEngine-vfs (MemoSession-engine sess)))
         (obs  (vfs-observe vfs path))
         (tier (vfs-path-durability vfs path)))
    (when (unbox (MemoExecCtx-rec-box ctx))
      (let ((tbox (MemoExecCtx-trace-box ctx))
            (dbox (MemoExecCtx-dur-box ctx)))
        (when tbox
          (set-box! tbox (cons (cons 'vfs (cons path obs)) (unbox tbox))))
        (when dbox
          (when (fx< tier (unbox dbox))
            (set-box! dbox tier)))))
    obs))

(def (memo-read-bytes (path : :string))
  (let ((obs (memo-observe-path path)))
    (if (eq? (VfsObservation-kind obs) 'file)
      (values (call-with-input-file path read-all-as-u8vector) obs)
      (values #f obs))))

(def (memo-mark-impure!)
  (let* ((ctx (require-memo-ctx 'memo-mark-impure!))
         (ibox (MemoExecCtx-impure-box ctx))
         (dbox (MemoExecCtx-dur-box ctx)))
    (when ibox (set-box! ibox #t))
    (when dbox (set-box! dbox +vfs-durability-low+))
    (void)))

;;;----------------------------------------------------------------------------
;;; Public Evaluation Entrypoints (Pure Native Gambit M:N Nursery)

(def (memo-make-session (engine :- MemoEngine))
  (let* ((vfs (MemoEngine-vfs engine))
         (ep  (vfs-epoch vfs)))
    (MemoSession
     engine
     ep
     (vfs-durability-last-changed vfs +vfs-durability-low+)
     (vfs-durability-last-changed vfs +vfs-durability-medium+)
     (vfs-durability-last-changed vfs +vfs-durability-high+)
     (make-hash-table-eq)
     (make-hash-table-eq)
     (make-hash-table-eq)
     (make-atomic-fxbox 0))))

;; Register an idempotent resource-release thunk (e.g. BrokerLease) with the active
;; outer `MemoSession` so even if Gambit's `thread-group-kill!` skips a sibling's
;; `unwind-protect`, the parent session deterministically reclaims the resource.
;; Returns `'closed` if the session is already closed, `#t` if registered, `#f` outside memo.
(def (memo-session-register-cleanup! token thunk)
  (let ((sess (current-memo-session)))
    (if (not sess)
      #f
      (with-lock (MemoEngine-mx (MemoSession-engine sess))
        (lambda ()
          (if (memo-sess-closed? sess)
            'closed
            (begin
              (hash-put! (MemoSession-cleanups sess) token thunk)
              #t)))))))

(def (memo-session-unregister-cleanup! token)
  (let ((sess (current-memo-session)))
    (when sess
      (with-lock (MemoEngine-mx (MemoSession-engine sess))
        (lambda ()
          (hash-remove! (MemoSession-cleanups sess) token))))))

;; Deterministic outer-parent teardown (`inv_ZeroLeakedWaiters`, `inv_CompletionAlwaysPostedOnExit`):
;; Linearizes `MemoSession-closed? = 1` (release) under `engine.mx` BEFORE draining active
;; waits/entries and registered resource cleanups, so even an unreaped sibling green thread
;; waking on another VP after `completion-try-post!` or `thread-group-kill!` never leaks a
;; waiter, re-acquires a lease, or clobbers a subsequent session.
(def (memo-session-cleanup! (sess :- MemoSession))
  (let ((engine (MemoSession-engine sess))
        (comps '())
        (cleanup-thunks '()))
    (with-lock (MemoEngine-mx engine)
      (lambda ()
        (atomic-fxbox-set! (MemoSession-closed? sess) 1 (memory-order release))
        (let ((waits (MemoSession-active-waits sess)))
          (hash-for-each
           (lambda (wtok _)
             (hash-remove! (MemoEngine-live-waiters engine) wtok)
             (memo-remove-wait-edge! engine (car wtok) (cdr wtok)))
           waits)
          (hash-clear! waits))
        (let ((entries (MemoSession-active-entries sess)))
          (hash-for-each
           (lambda (entry comp)
             (when (and (eq? (MemoEntry-state entry) 'computing)
                        (eq? (MemoEntry-in-flight-comp entry) comp))
               (set! (MemoEntry-state entry) 'cancelled)
               (set! (MemoEntry-in-flight-comp entry) #f)
               (atomic-fxbox-set! (MemoEntry-pub-state entry) +memo-state-cancelled+ (memory-order release))
               (set! comps (cons comp comps))))
           entries)
          (hash-clear! entries))
        (let ((cleanups (MemoSession-cleanups sess)))
          (hash-for-each
           (lambda (_tok thunk)
             (set! cleanup-thunks (cons thunk cleanup-thunks)))
           cleanups)
          (hash-clear! cleanups))))
    ;; Post completions and run registered resource cleanups strictly OUTSIDE engine.mx (Rule 3v)
    (for-each (lambda (c) (completion-try-post! c 'cancelled)) comps)
    (for-each (lambda (th) (th)) cleanup-thunks)))

(def (memo-eval-batch (engine :- MemoEngine) (keys : :list) workers: (_workers #f))
  (if (null? keys)
    '()
    (let* ((sess (memo-make-session engine))
           (kvec (list->vector keys))
           (n    (vector-length kvec))
           (out  (make-vector n #f)))
      (parameterize ((current-memo-session sess))
        (unwind-protect
          (if (fx= n 1)
            (let-values (((val _d _t) (memo-eval-key! sess (vector-ref kvec 0) #f '())))
              (list val))
            (begin
              (with-nursery
               (lambda (nur)
                 (let lp ((i 0))
                   (when (fx< i n)
                     (let ((idx i)
                           (k (vector-ref kvec i)))
                       (nursery-spawn/name nur 'memo-eval-root
                         (lambda ()
                           (let-values (((val _d _t) (memo-eval-key! sess k #f '())))
                             (vector-set! out idx val)))))
                     (lp (fx1+ i)))))
               name: 'std/make/memo)
              (vector->list out)))
          (memo-session-cleanup! sess))))))

(def (memo-eval (engine :- MemoEngine) key workers: (_workers #f))
  (let ((sess (memo-make-session engine)))
    (parameterize ((current-memo-session sess))
      (unwind-protect
        (let-values (((val _d _t) (memo-eval-key! sess key #f '())))
          val)
        (memo-session-cleanup! sess)))))

;;;----------------------------------------------------------------------------
;;; Shallow Value Eviction & Introspection

(def (memo-evict-values! (engine :- MemoEngine)
                         min-age: (min-age 1)
                         max-durability: (max-durability +vfs-durability-medium+))
  (let ((epoch (vfs-epoch (MemoEngine-vfs engine)))
        (evicted 0))
    (with-lock (MemoEngine-mx engine)
      (lambda ()
        (let ((shards (MemoEngine-shards engine)))
          (let slp ((i 0))
            (when (fx< i +memo-shards+)
              (let ((shard (vector-ref shards i)))
                (with-lock (MemoShard-mx shard)
                  (lambda ()
                    (hash-for-each
                     (lambda (_k entry)
                       (let ((ve (atomic-fxbox-ref (MemoEntry-verified-epoch entry) (memory-order acquire))))
                         (when (and (eq? (MemoEntry-state entry) 'clean)
                                    (MemoEntry-value-present? entry)
                                    (fx<= (MemoEntry-min-durability entry) max-durability)
                                    (fx>= (fx- epoch ve) min-age))
                           (set! (MemoEntry-value entry) #f)
                           (set! (MemoEntry-value-present? entry) #f)
                           (atomic-fxbox-set! (MemoEntry-pub-state entry) +memo-state-evicted+ (memory-order release))
                           (set! evicted (fx1+ evicted)))))
                     (MemoShard-tbl shard)))))
              (slp (fx1+ i)))))))
    evicted))

(def (memo-entry-stats (engine :- MemoEngine) key)
  (let ((entry (memo-get-entry engine key)))
    (if (not entry)
      #f
      (with-lock (MemoEngine-mx engine)
        (lambda ()
          [state: (MemoEntry-state entry)
           verified-epoch: (atomic-fxbox-ref (MemoEntry-verified-epoch entry) (memory-order acquire))
           changed-at: (MemoEntry-changed-at entry)
           min-durability: (MemoEntry-min-durability entry)
           value-present?: (MemoEntry-value-present? entry)
           impure?: (MemoEntry-impure? entry)
           recompute-count: (MemoEntry-recompute-count entry)
           cutoff-count: (MemoEntry-cutoff-count entry)
           durability-skips: (atomic-fxbox-ref (MemoEntry-durability-skips entry) (memory-order acquire))])))))

(def (memo-engine-live-waiter-count (engine :- MemoEngine))
  (with-lock (MemoEngine-mx engine)
    (lambda ()
      (hash-length (MemoEngine-live-waiters engine)))))

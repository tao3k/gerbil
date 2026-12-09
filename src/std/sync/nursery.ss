;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Structured Concurrency & Data-Parallel Fork-Join on Unified N:M Gambit Threads
;;;
;;; Unifies structured nurseries (`with-nursery`) and lock-free dynamic chunk-stealing
;;; data-parallel combinators (`parallel-for`, `parallel-for-each`, `parallel-map`,
;;; `parallel-reduce`) directly on standard Gambit threads + `thread-group`:
;;;   - Zero function coloring: nursery tasks are ordinary Gambit threads and seamlessly
;;;     call `:std/net`, `:std/actor`, `:std/sync/channel`, `:std/sync/completion`,
;;;     `:std/control`, and blocking FFI/IO.
;;;   - Deterministic teardown: first uncaught error or explicit `nursery-cancel!` cancels
;;;     and reaps every sibling thread in `Nursery-tgroup` with zero orphaned threads.
;;;   - Lock-free dynamic chunk stealing across all SMP cores (`parallel-*`) with
;;;     caller participation as worker 0 and structured cancellation on error.

(import :std/error
        :gerbil/runtime/thread
        :gerbil/runtime/util
        ./atomic
        ./mutex-guard
        ./threads)
(export
  ;; Structured Thread Nursery
  Nursery
  Nursery-tgroup
  nursery?
  with-nursery
  nursery-spawn
  nursery-spawn/name
  nursery-cancel!
  nursery-cancelled?

  ;; Lock-Free Dynamic Work-Stealing Parallel Combinators
  parallel-for
  parallel-for-each
  parallel-map
  parallel-reduce)

;;;============================================================================
;;; 0. Low-Level Gambit SMP Primitives (Owned Mutex Guard + Thread-Group Detach)

(cond-expand
 (gerbil-smp
  (extern namespace: #f
    macro-lock-tgroup!
    macro-unlock-tgroup!
    macro-tgroup-tgroups
    macro-tgroups-tgroups-deq-next-set!
    macro-tgroups-tgroups-deq-prev-set!
    macro-tgroup-tgroups-deq-next
    macro-tgroup-tgroups-deq-prev
    macro-tgroup-tgroups-deq-next-set!
    macro-tgroup-tgroups-deq-prev-set!)))

;; Unlink a finished/empty child thread-group from its parent's tgroups deque so
;; repeated with-nursery / parallel-* calls never leak dead thread-groups.
;; Type-safe in both compiled C and interpreted gxi: updates the `#<thread-groups>`
;; sentinel via `macro-tgroups-tgroups-deq-*-set!` and sibling `#<thread-group>`
;; nodes via `macro-tgroup-tgroups-deq-*-set!`, with zero allocations or polls.
(def (%tgroup-detach-from-parent! (tgroup :- :thread-group) parent)
  (cond-expand
   (gerbil-smp
    (when (and parent (##not (##eq? tgroup parent)))
      (let ()
        (declare (not interrupts-enabled) (not safe))
        (macro-lock-tgroup! parent)
        (let ((deq (macro-tgroup-tgroups parent))
              (nxt (macro-tgroup-tgroups-deq-next tgroup))
              (prv (macro-tgroup-tgroups-deq-prev tgroup)))
          (when (and nxt prv)
            (if (##eq? prv deq)
              (macro-tgroups-tgroups-deq-next-set! deq nxt)
              (macro-tgroup-tgroups-deq-next-set! prv nxt))
            (if (##eq? nxt deq)
              (macro-tgroups-tgroups-deq-prev-set! deq prv)
              (macro-tgroup-tgroups-deq-prev-set! nxt prv))
            (macro-tgroup-tgroups-deq-next-set! tgroup #f)
            (macro-tgroup-tgroups-deq-prev-set! tgroup #f)))
        (macro-unlock-tgroup! parent))))
   (else (void))))

;;;============================================================================
;;; 1. Structured Thread Nursery (Zero Orphaned Threads + First-Error Teardown)

;; Inline atomic slots on Nursery (zero eager mutex/condvar allocation):
;;   slot 1 = tgroup    (:thread-group)
;;   slot 2 = active    (count of live tasks + 1 for parent scope; SeqCst CAS)
;;   slot 3 = cancelled (0 = live, 1 = cancelled/faulted; SeqCst)
;;   slot 4 = sync      (#f until parent parks; CAS-installed to `(mx . cv)`)
;;   slot 5 = waiters   (0 = parent not parking, 1 = parent entering/parked; SeqCst)
;;   slot 6 = err-state (0 = none, 1 = claiming, 2 = published; CAS latch)
;;   slot 7 = first-err (written with interrupts disabled before err-state = 2)
;;   slot 8 = spawning  (packed closed-bit #x1000000 | in-flight spawn count; SeqCst CAS)
(def %NURSERY-CLOSED-BIT #x1000000)
(def %NURSERY-SPAWN-MASK #xffffff)

(defstruct Nursery
  ((tgroup    :- :thread-group)
   (active    :- :fixnum)
   (cancelled :- :fixnum)
   sync
   (waiters   :- :fixnum)
   (err-state :- :fixnum)
   first-err
   (spawning  :- :fixnum))
  final: #t)

(defalias nursery? Nursery?)

(def (%nursery-ensure-sync! (n :- Nursery))
  (let ((s (struct-atomic-ref Nursery n sync acquire)))
    (if s
      s
      (let* ((cand (cons (make-mutex 'nursery) (make-condition-variable 'nursery)))
             (prev (struct-atomic-cas! Nursery n sync #f cand acquire-release)))
        (if prev prev cand)))))

(def (%nursery-wake! (n :- Nursery))
  (declare (not interrupts-enabled))
  (let ((sync (struct-atomic-ref Nursery n sync acquire)))
    (when sync
      (let ((mx (##car sync))
            (cv (##cdr sync)))
        (with-internal-mutex-uninterruptible! mx
          (%mx-unlock! mx)
          (%cv-broadcast! cv))))))

(def (%nursery-park-step! (n :- Nursery) mx cv)
  (with-internal-mutex-cancellable! mx
    (if (or (##fx> (:- (struct-atomic-ref Nursery n cancelled sequentially-consistent) :fixnum) 0)
            (##fx> (:- (struct-atomic-ref Nursery n err-state sequentially-consistent) :fixnum) 0)
            (##fx<= (:- (struct-atomic-ref Nursery n active sequentially-consistent) :fixnum) 0))
      (begin
        (%mx-unlock! mx)
        #t)
      (begin
        (%cv-wait! mx cv)
        #f))))

(def (%nursery-active-add! (n :- Nursery) (delta :- :fixnum))
  => :fixnum
  (declare (not interrupts-enabled))
  (let loop ()
    (let ((cur (:- (struct-atomic-ref Nursery n active sequentially-consistent) :fixnum)))
      (if (##fx= (:- (struct-atomic-cas! Nursery n active cur (##fx+ cur delta) sequentially-consistent) :fixnum) cur)
        cur
        (begin
          (__cpu-relax!)
          (loop))))))

(def (nursery-cancelled? (n : Nursery))
  => :boolean
  (fx> (:- (struct-atomic-ref Nursery n cancelled acquire) :fixnum) 0))

(def (%nursery-record-error! (n :- Nursery) exc)
  (declare (not interrupts-enabled))
  (when (##fx= (:- (struct-atomic-cas! Nursery n err-state 0 1 acquire-release) :fixnum) 0)
    (set! n.first-err exc)
    (struct-atomic-set! Nursery n err-state 2 sequentially-consistent))
  (struct-atomic-set! Nursery n cancelled 1 sequentially-consistent)
  (when (##fx> (:- (struct-atomic-ref Nursery n waiters sequentially-consistent) :fixnum) 0)
    (%nursery-wake! n)))

(def (nursery-cancel! (n : Nursery))
  => :void
  (let ()
    (declare (not interrupts-enabled))
    (struct-atomic-set! Nursery n cancelled 1 sequentially-consistent)
    (when (##fx> (:- (struct-atomic-ref Nursery n waiters sequentially-consistent) :fixnum) 0)
      (%nursery-wake! n)))
  (void))

(def (%nursery-active-inc-into! (n :- Nursery) (done-box :- :vector))
  (declare (not safe) (not interrupts-enabled))
  (let loop ()
    (let ((cur (:- (struct-atomic-ref Nursery n active sequentially-consistent) :fixnum)))
      (if (##fx= (:- (struct-atomic-cas! Nursery n active cur (##fx+ cur 1) sequentially-consistent) :fixnum) cur)
        (__atomic-fx-store! done-box 0 0 (__memory-order-code release))
        (begin
          (__cpu-relax!)
          (loop))))))

(def (%nursery-child-done! (n :- Nursery))
  (declare (not interrupts-enabled))
  (let ((prev (%nursery-active-add! n -1)))
    (when (and (##fx= prev 1)
               (##fx> (:- (struct-atomic-ref Nursery n waiters sequentially-consistent) :fixnum) 0))
      (%nursery-wake! n))))

;; Atomic exactly-once completion token: done-box[0] transitions 1 (not added) ->
;; 0 (active incremented) -> 2 (decremented once), eliminating both spawn-failure
;; active leaks and double-decrement on async interrupt during child exit.
(def (%nursery-child-done-once! (n :- Nursery) (done-box :- :vector))
  (declare (not interrupts-enabled))
  (when (##fx= (:- (__atomic-fx-cas! done-box 0 0 2 (__memory-order-code acquire-release)) :fixnum) 0)
    (%nursery-child-done! n)))

(def (%nursery-spawn-enter! (n :- Nursery) (entered-box :- :vector))
  (declare (not safe) (not interrupts-enabled))
  (let loop ()
    (let ((cur (:- (struct-atomic-ref Nursery n spawning sequentially-consistent) :fixnum)))
      (if (and (##fx= (##fxand cur %NURSERY-CLOSED-BIT) 0)
               (##fx< (##fxand cur %NURSERY-SPAWN-MASK) %NURSERY-SPAWN-MASK))
        (if (##fx= (:- (struct-atomic-cas! Nursery n spawning cur (##fx+ cur 1) sequentially-consistent) :fixnum) cur)
          (begin
            (##vector-set! entered-box 0 #t)
            #t)
          (begin
            (__cpu-relax!)
            (loop)))
        #f))))

(def (%nursery-spawn-leave! (n :- Nursery) (entered-box :- :vector))
  (declare (not safe) (not interrupts-enabled))
  (when (##vector-ref entered-box 0)
    (##vector-set! entered-box 0 #f)
    (let loop ()
      (let ((cur (:- (struct-atomic-ref Nursery n spawning sequentially-consistent) :fixnum)))
        (unless (##fx= (:- (struct-atomic-cas! Nursery n spawning cur (##fx- cur 1) sequentially-consistent) :fixnum) cur)
          (__cpu-relax!)
          (loop))))))

(def (%nursery-close-and-drain-spawns! (n :- Nursery))
  ;; Set %NURSERY-CLOSED-BIT atomically so no new spawns can enter after teardown begins.
  (let close-loop ()
    (let ((cur (:- (struct-atomic-ref Nursery n spawning sequentially-consistent) :fixnum)))
      (when (fx= (fxand cur %NURSERY-CLOSED-BIT) 0)
        (unless (fx= (:- (struct-atomic-cas! Nursery n spawning cur (fxior cur %NURSERY-CLOSED-BIT) sequentially-consistent) :fixnum) cur)
          (__cpu-relax!)
          (close-loop)))))
  ;; Drain any in-flight spawns before killing the thread-group (zero-orphan guarantee).
  (let drain ((k 0))
    (let ((cur (:- (struct-atomic-ref Nursery n spawning acquire) :fixnum)))
      (unless (fx= (fxand cur %NURSERY-SPAWN-MASK) 0)
        (if (fx< k 64)
          (__cpu-relax!)
          (thread-yield!))
        (drain (fx+ k 1))))))

(def (nursery-spawn/name (n : Nursery) name (f : :procedure) . args)
  => :thread
  (let ((done-box (##vector 1))
        (entered-box (##vector #f))
        (started? #f))
    (:- (with-unwind-protect
         (lambda ()
           (unless (%nursery-spawn-enter! n entered-box)
             (raise-context-error nursery-spawn/name "Nursery is closed" n))
           (with-catch
            (lambda (e)
              (declare (not interrupts-enabled))
              (unless started?
                (%nursery-child-done-once! n done-box))
              (raise e))
            (lambda ()
              ;; Zero ___POLL between spawn-actor returning and (set! started? #t).
              (let ()
                (declare (not interrupts-enabled))
                (%nursery-active-inc-into! n done-box)
                (let ((thr
                       (spawn-actor
                        (lambda ()
                          (with-unwind-protect
                           (lambda ()
                             (with-catch
                              (lambda (e) (%nursery-record-error! n e))
                              (lambda () (if (null? args) (f) (apply f args)))))
                           (lambda ()
                             (declare (not interrupts-enabled))
                             (%nursery-child-done-once! n done-box))))
                        '()
                        name
                        n.tgroup)))
                  (set! started? #t)
                  thr)))))
         (lambda ()
           (declare (not interrupts-enabled))
           (%nursery-spawn-leave! n entered-box)))
        :thread)))

(def (nursery-spawn (n : Nursery) (f : :procedure) . args)
  => :thread
  (if (null? args)
    (nursery-spawn/name n 'nursery-task f)
    (:- (apply nursery-spawn/name n 'nursery-task f args) :thread)))

(def (with-nursery (proc : :procedure) name: (name : :t := 'nursery))
  (let ((parent-tg (current-thread-group))
        (tgroup #f)
        (n #f)
        (parent-res #f))
    ;; Allocate tgroup inside unwind-protect and nest drain/kill guards so an async
    ;; interrupt during creation or drain yield can never orphan children or leak tgroup (Model 66).
    (unwind-protect
      (begin
        (let ()
          (declare (not interrupts-enabled))
          (let ((tg (make-thread-group name parent-tg)))
            (set! tgroup tg)
            (set! n (Nursery tg 1 0 #f 0 0 #f 0))))
        (using (nr n :- Nursery)
          (with-catch
           (lambda (e) (%nursery-record-error! nr e))
           (lambda () (set! parent-res (proc nr))))
          ;; Release parent scope token
          (%nursery-active-add! nr -1)
          ;; Brief SMP-gated spin catches empty / fast-completing nurseries with zero mutex allocation
          (let spin ((k (if (fx> (##current-vm-processor-count) 1) 32 0)))
            (cond
             ((or (fx> (:- (struct-atomic-ref Nursery nr cancelled sequentially-consistent) :fixnum) 0)
                  (fx> (:- (struct-atomic-ref Nursery nr err-state sequentially-consistent) :fixnum) 0)
                  (fx<= (:- (struct-atomic-ref Nursery nr active sequentially-consistent) :fixnum) 0))
              (void))
             ((fx> k 0)
              (__cpu-relax!)
              (spin (fx- k 1)))
             (else
              ;; Lazy (mx . cv) published BEFORE waiters = 1 (SeqCst Dekker)
              (let* ((sync (%nursery-ensure-sync! nr))
                     (mx (##car sync))
                     (cv (##cdr sync)))
                (struct-atomic-set! Nursery nr waiters 1 sequentially-consistent)
                (let wait-loop ()
                  (unless (%nursery-park-step! nr mx cv)
                    (wait-loop)))
                (struct-atomic-set! Nursery nr waiters 0 release)))))))
      (when tgroup
        (unwind-protect
          (unwind-protect
            (when n (%nursery-close-and-drain-spawns! (:- n Nursery)))
            (thread-group-kill! tgroup))
          (%tgroup-detach-from-parent! tgroup parent-tg))))
    (using (nr n :- Nursery)
      ;; Wait if a faulting child is mid-claim (interrupts disabled -> nanoseconds)
      (let spin-err ()
        (when (fx= (:- (struct-atomic-ref Nursery nr err-state acquire) :fixnum) 1)
          (__cpu-relax!)
          (spin-err)))
      (if (fx= (:- (struct-atomic-ref Nursery nr err-state acquire) :fixnum) 2)
        (raise (&Nursery-first-err nr))
        parent-res))))

;;;============================================================================
;;; 2. Lock-Free Dynamic Chunk-Stealing Parallel Combinators on Native Threads

(def (%resolve-workers workers)
  => :fixnum
  (let ((w (if (and (fixnum? workers) (fx> workers 0))
             workers
             (##current-vm-processor-count))))
    (if (and (fixnum? w) (fx> w 0)) (:- w :fixnum) 1)))

(def (%choose-chunk (len :- :fixnum) (nworkers :- :fixnum))
  => :fixnum
  ;; Target ~8 chunks per worker for dynamic load balancing across P/E cores,
  ;; capped at 64 items per atomic fetch-add to keep contention near zero.
  (let ((c (fxquotient len (fx* nworkers 8))))
    (cond
     ((fx<= c 1) 1)
     ((fx> c 64) 64)
     (else c))))

;; Shared lazy-sync helpers for parallel-for / parallel-reduce completion barrier.
;; ctrl layout (80 words, 128B isolated):
;;   ctrl[0]  = next chunk cursor (parallel-for)
;;   ctrl[16] = cancelled flag (0/1, SeqCst)
;;   ctrl[32] = err-state (0=none, 1=claiming, 2=published)
;;   ctrl[48] = remaining helpers count (nw - 1 -> 0, SeqCst FAA)
;;   ctrl[64] = waiter flag (0=not parked, 1=parking/parked, SeqCst)
(def (%pfor-ensure-sync! (sync-box :- :vector))
  (let ((s (__atomic-slot-load sync-box 0 (__memory-order-code acquire))))
    (if s
      s
      (let* ((cand (cons (make-mutex 'parallel-for) (make-condition-variable 'parallel-for)))
             (prev (__atomic-slot-cas! sync-box 0 #f cand (__memory-order-code acquire-release))))
        (if prev prev cand)))))

(def (%pfor-wake! (sync-box :- :vector))
  (declare (not interrupts-enabled))
  (let ((sync (__atomic-slot-load sync-box 0 (__memory-order-code acquire))))
    (when sync
      (let ((mx (##car sync))
            (cv (##cdr sync)))
        (with-internal-mutex-uninterruptible! mx
          (%mx-unlock! mx)
          (%cv-broadcast! cv))))))

(def (%pfor-park-step! (ctrl :- :vector) mx cv)
  (with-internal-mutex-cancellable! mx
    (if (or (##fx> (:- (__atomic-fx-load ctrl 16 (__memory-order-code sequentially-consistent)) :fixnum) 0)
            (##fx<= (:- (__atomic-fx-load ctrl 48 (__memory-order-code sequentially-consistent)) :fixnum) 0))
      (begin
        (%mx-unlock! mx)
        #t)
      (begin
        (%cv-wait! mx cv)
        #f))))

(def (%pfor-wait-helpers! (ctrl :- :vector) (sync-box :- :vector))
  ;; Brief SMP-gated spin avoids mutex/condvar allocation on balanced parallel loops
  (let spin ((k (if (fx> (##current-vm-processor-count) 1) 128 0)))
    (cond
     ((or (fx> (:- (__atomic-fx-load ctrl 16 (__memory-order-code sequentially-consistent)) :fixnum) 0)
          (fx<= (:- (__atomic-fx-load ctrl 48 (__memory-order-code sequentially-consistent)) :fixnum) 0))
      (void))
     ((fx> k 0)
      (__cpu-relax!)
      (spin (fx- k 1)))
     (else
      (let* ((sync (%pfor-ensure-sync! sync-box))
             (mx (##car sync))
             (cv (##cdr sync)))
        (__atomic-fx-store! ctrl 64 1 (__memory-order-code sequentially-consistent))
        (let wait-loop ()
          (unless (%pfor-park-step! ctrl mx cv)
            (wait-loop)))
        (__atomic-fx-store! ctrl 64 0 (__memory-order-code release)))))))

(def (%pfor-record-error! (ctrl :- :vector) (err-box :- :vector) (sync-box :- :vector) exc)
  (declare (not interrupts-enabled))
  (when (##fx= (:- (__atomic-fx-cas! ctrl 32 0 1 (__memory-order-code acquire-release)) :fixnum) 0)
    (##vector-set! err-box 0 exc)
    (__atomic-fx-store! ctrl 32 2 (__memory-order-code sequentially-consistent)))
  (__atomic-fx-store! ctrl 16 1 (__memory-order-code sequentially-consistent))
  (when (##fx> (:- (__atomic-fx-load ctrl 64 (__memory-order-code sequentially-consistent)) :fixnum) 0)
    (%pfor-wake! sync-box)))

(def (%pfor-helper-done! (ctrl :- :vector) (sync-box :- :vector))
  (declare (not interrupts-enabled))
  (when (and (##fx= (:- (__atomic-fx-fetch-sub! ctrl 48 1 (__memory-order-code sequentially-consistent)) :fixnum) 1)
             (##fx> (:- (__atomic-fx-load ctrl 64 (__memory-order-code sequentially-consistent)) :fixnum) 0))
    (%pfor-wake! sync-box)))

(def (%pfor-check-error! (ctrl :- :vector) (err-box :- :vector))
  (let spin-err ()
    (when (fx= (:- (__atomic-fx-load ctrl 32 (__memory-order-code acquire)) :fixnum) 1)
      (__cpu-relax!)
      (spin-err)))
  (when (fx= (:- (__atomic-fx-load ctrl 32 (__memory-order-code acquire)) :fixnum) 2)
    (raise (##vector-ref err-box 0))))

;; Lock-free dynamic chunk-stealing range loop [start, end).
;; Caller executes as worker 0 alongside (min(workers, len) - 1) helper threads.
;; First error cancels all workers, reaps helpers cleanly, and re-raises.
(def (parallel-for (start : :fixnum)
                   (end   : :fixnum)
                   (f     : :procedure)
                   workers: (workers : :t := (##current-vm-processor-count)))
  => :void
  (let ((len (fx- end start)))
    (cond
     ((fx<= len 0) (void))
     ((or (fx= len 1) (fx<= (%resolve-workers workers) 1))
      (let loop ((i start))
        (when (fx< i end)
          (f i)
          (loop (fx+ i 1))))
      (void))
     (else
      (let* ((nw (min (%resolve-workers workers) len))
             (chunk (%choose-chunk len nw))
             (ctrl (make-vector 80 0))
             (err-box (vector #f))
             (sync-box (vector #f))
             (parent-tg (current-thread-group))
             (tgroup #f)
             (waited? #f)
             (run-worker
              (lambda ()
                (with-catch
                 (lambda (e)
                   (%pfor-record-error! ctrl err-box sync-box e))
                 (lambda ()
                   (let grab ()
                     (when (fx= (:- (__atomic-fx-load ctrl 16 (__memory-order-code acquire)) :fixnum) 0)
                       (let ((lo (:- (__atomic-fx-fetch-add! ctrl 0 chunk (__memory-order-code relaxed)) :fixnum)))
                         (when (fx< lo len)
                           (let ((hi (min len (fx+ lo chunk))))
                             (let inner ((i lo))
                               (when (and (fx< i hi)
                                          (fx= (:- (__atomic-fx-load ctrl 16 (__memory-order-code relaxed)) :fixnum) 0))
                                 (f (fx+ start i))
                                 (inner (fx+ i 1)))))
                           (grab)))))))))
             (helper-thunk
              (lambda ()
                (with-unwind-protect
                 run-worker
                 (lambda ()
                   (declare (not interrupts-enabled))
                   (%pfor-helper-done! ctrl sync-box))))))
        (##vector-set! ctrl 48 (fx- nw 1))
        (unwind-protect
          (begin
            (let ()
              (declare (not interrupts-enabled))
              (set! tgroup (make-thread-group 'parallel-for parent-tg)))
            (let spawn-loop ((w 1))
              (when (fx< w nw)
                (spawn-thread helper-thunk 'parallel-worker tgroup)
                (spawn-loop (fx+ w 1))))
            ;; Caller participates as worker 0
            (run-worker)
            (%pfor-wait-helpers! ctrl sync-box)
            (set! waited? #t))
          (when tgroup
            (unwind-protect
              (when (or (not waited?)
                        (fx> (:- (__atomic-fx-load ctrl 16 (__memory-order-code sequentially-consistent)) :fixnum) 0))
                (thread-group-kill! tgroup))
              (%tgroup-detach-from-parent! tgroup parent-tg))))
        (%pfor-check-error! ctrl err-box)
        (void))))))

(def (parallel-for-each (f : :procedure)
                        (lst : :list)
                        workers: (workers : :t := (##current-vm-processor-count)))
  => :void
  (let* ((items (list->vector lst))
         (len (vector-length items)))
    (parallel-for 0 len
                  (lambda (i) (f (##vector-ref items i)))
                  workers: workers)
    (void)))

(def (parallel-map (f : :procedure)
                   (lst : :list)
                   workers: (workers : :t := (##current-vm-processor-count)))
  => :list
  (let* ((items (list->vector lst))
         (len (vector-length items)))
    (if (fx= len 0)
      '()
      (let ((out (make-vector len #f)))
        (parallel-for 0 len
                      (lambda (i)
                        (vector-set! out i (f (##vector-ref items i))))
                      workers: workers)
        (:- (vector->list out) :list)))))

;; Deterministic lock-free parallel reduction over `lst`:
;; partitions work into `nw` contiguous blocks (order-preserving for associative `combine`),
;; executes blocks across native threads with caller as worker 0, and folds results in order.
(def (parallel-reduce (f       : :procedure)
                      init
                      (combine : :procedure)
                      (lst     : :list)
                      workers: (workers : :t := (##current-vm-processor-count)))
  (let* ((items (list->vector lst))
         (len (vector-length items)))
    (cond
     ((fx= len 0) init)
     ((or (fx= len 1) (fx<= (%resolve-workers workers) 1))
      (let loop ((i 0) (acc init))
        (if (fx< i len)
          (loop (fx+ i 1) (combine acc (f (##vector-ref items i))))
          acc)))
     (else
      (let* ((nw (min (%resolve-workers workers) len))
             (partials (make-vector nw #f))
             (has-val (make-vector nw #f))
             (ctrl (make-vector 80 0))
             (err-box (vector #f))
             (sync-box (vector #f))
             (parent-tg (current-thread-group))
             (tgroup #f)
             (waited? #f)
             (run-slice
              (lambda (wid)
                (let ((lo (fxquotient (fx* wid len) nw))
                      (hi (fxquotient (fx* (fx+ wid 1) len) nw)))
                  (when (fx< lo hi)
                    (with-catch
                     (lambda (e)
                       (%pfor-record-error! ctrl err-box sync-box e))
                     (lambda ()
                       (let loop ((i (fx+ lo 1))
                                  (acc (f (##vector-ref items lo))))
                         (if (and (fx< i hi)
                                  (fx= (:- (__atomic-fx-load ctrl 16 (__memory-order-code relaxed)) :fixnum) 0))
                           (loop (fx+ i 1) (combine acc (f (##vector-ref items i))))
                           (begin
                             (vector-set! partials wid acc)
                             (vector-set! has-val wid #t)))))))))))
        (##vector-set! ctrl 48 (fx- nw 1))
        (unwind-protect
          (begin
            (let ()
              (declare (not interrupts-enabled))
              (set! tgroup (make-thread-group 'parallel-reduce parent-tg)))
            (let spawn-loop ((w 1))
              (when (fx< w nw)
                (let ((wid w))
                  (spawn-thread
                   (lambda ()
                     (with-unwind-protect
                      (lambda () (run-slice wid))
                      (lambda ()
                        (declare (not interrupts-enabled))
                        (%pfor-helper-done! ctrl sync-box))))
                   'parallel-reduce
                   tgroup)
                  (spawn-loop (fx+ w 1)))))
            (run-slice 0)
            (%pfor-wait-helpers! ctrl sync-box)
            (set! waited? #t))
          (when tgroup
            (unwind-protect
              (when (or (not waited?)
                        (fx> (:- (__atomic-fx-load ctrl 16 (__memory-order-code sequentially-consistent)) :fixnum) 0))
                (thread-group-kill! tgroup))
              (%tgroup-detach-from-parent! tgroup parent-tg))))
        (%pfor-check-error! ctrl err-box)
        (let fold ((w 0) (acc init))
          (if (fx< w nw)
            (if (##vector-ref has-val w)
              (fold (fx+ w 1) (combine acc (##vector-ref partials w)))
              (fold (fx+ w 1) acc))
            acc)))))))

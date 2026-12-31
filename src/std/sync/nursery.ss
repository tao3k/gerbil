;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Structured Concurrency & Data-Parallel Fork-Join on Unified N:M Gambit Threads
;;;
;;; Unifies structured nurseries (`with-nursery`) and lock-free dynamic
;;; chunk-stealing data-parallel combinators (`parallel-for`, `parallel-for-each`,
;;; `parallel-map`, `parallel-reduce`) directly on native Gambit threads +
;;; `thread-group` + SRFI-230 `:std/sync/atomic`:
;;;   - Zero function coloring: nursery tasks are ordinary Gambit threads and
;;;     seamlessly call `:std/net`, `:std/actor`, `:std/sync/channel`,
;;;     `:std/sync/completion`, `:std/control`, and blocking FFI/IO.
;;;   - Deterministic teardown: first uncaught error or explicit `nursery-cancel!`
;;;     cancels and reaps every sibling thread in `Nursery-tgroup` with zero
;;;     orphaned threads and zero leaked child thread-groups.
;;;   - Lock-free dynamic chunk stealing across SMP cores (`parallel-*`) with
;;;     caller participation as worker 0 and structured cancellation on error.

(import :std/error
        :gerbil/runtime/thread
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
;;; 1. Structured Thread Nursery (Zero Orphaned Threads + First-Error Teardown)

(def %NURSERY-CLOSED-BIT #x1000000)
(def %NURSERY-SPAWN-MASK #xffffff)

(defstruct Nursery
  ((tgroup    :- :thread-group)
   (active    :- AtomicFxBox)
   (cancelled :- AtomicFxBox)
   (sync      :- AtomicBox)
   (waiters   :- AtomicFxBox)
   (err-state :- AtomicFxBox)
   (first-err :- AtomicBox)
   (spawning  :- AtomicFxBox))
  final: #t)

(defalias nursery? Nursery?)

(def (%make-nursery (tgroup :- :thread-group))
  => Nursery
  (Nursery tgroup
           (make-padded-atomic-fxbox 1)
           (make-padded-atomic-fxbox 0)
           (make-atomic-box #f)
           (make-atomic-fxbox 0)
           (make-atomic-fxbox 0)
           (make-atomic-box #f)
           (make-atomic-fxbox 0)))

(def (%nursery-ensure-sync! (n :- Nursery))
  (let ((s (atomic-box-ref n.sync 'acquire)))
    (if s
      s
      (let* ((cand (cons (make-mutex 'nursery) (make-condition-variable 'nursery)))
             (prev (atomic-box-compare-and-swap! n.sync #f cand 'acquire-release)))
        (if prev prev cand)))))

(def (%nursery-wake! (n :- Nursery))
  (when (fx> (atomic-fxbox-ref n.waiters 'sequentially-consistent) 0)
    (let ((s (atomic-box-ref n.sync 'acquire)))
      (when s
        (let ((mx (car s))
              (cv (cdr s)))
          (with-deferred-mutex mx
            (%cv-broadcast! cv)))))))

(def (%nursery-record-error! (n :- Nursery) e)
  (when (fx= (atomic-fxbox-compare-and-swap! n.err-state 0 1 'acquire-release) 0)
    (atomic-box-set! n.first-err e 'release)
    (atomic-fxbox-set! n.err-state 2 'sequentially-consistent))
  (nursery-cancel! n))

(def (%nursery-child-done! (n :- Nursery))
  (let ((prev (atomic-fxbox-/fetch! n.active 1 'sequentially-consistent)))
    (when (fx<= prev 1)
      (%nursery-wake! n))))

(def (nursery-cancelled? (n : Nursery))
  => :boolean
  (not (fx= (atomic-fxbox-ref n.cancelled 'acquire) 0)))

(def (nursery-cancel! (n : Nursery))
  => :void
  (let ((prev (atomic-fxbox-swap! n.cancelled 1 'sequentially-consistent)))
    (when (fx= prev 0)
      (%nursery-wake! n)))
  (void))

(def (%nursery-spawn-impl (n : Nursery) name (f : :procedure) args)
  => (:- :thread)
  (let ((spawning n.spawning))
    ;; Reserve in-flight spawn slot while checking closed bit.
    (let loop ((cur (atomic-fxbox-ref spawning 'acquire)))
      (when (not (fx= (fxand cur %NURSERY-CLOSED-BIT) 0))
        (raise-context-error nursery-spawn "nursery is closed" n))
      (let ((prev (atomic-fxbox-compare-and-swap!
                   spawning cur (fx+ cur 1) 'acquire-release)))
        (unless (fx= prev cur)
          (atomic-pause!)
          (loop prev))))
    (let ((counted? #f))
      (unwind-protect
        (begin
          (when (nursery-cancelled? n)
            (raise-context-error nursery-spawn "nursery is cancelled" n))
          (atomic-fxbox+/fetch! n.active 1 'sequentially-consistent)
          (set! counted? #t)
          (let* ((thunk (if (null? args) f (cut apply f args)))
                 (thr
                  (spawn-thread
                   (lambda ()
                     (unwind-protect
                       (with-catch
                         (lambda (e)
                           (%nursery-record-error! n e))
                         thunk)
                       (%nursery-child-done! n)))
                   name
                   n.tgroup)))
            (set! counted? #f)
            thr))
        (begin
          (when counted?
            (%nursery-child-done! n))
          (atomic-fxbox-/fetch! spawning 1 'sequentially-consistent))))))

(def (nursery-spawn (n : Nursery) (f : :procedure) . args)
  => :thread
  (%nursery-spawn-impl n 'nursery-task f args))

(def (nursery-spawn/name (n : Nursery) name (f : :procedure) . args)
  => :thread
  (%nursery-spawn-impl n name f args))

(def (%nursery-waiter-reg! (wbox :- AtomicFxBox) (reg-box :- :vector))
  => :void
  (declare (not interrupts-enabled))
  (atomic-fxbox+/fetch! wbox 1 'sequentially-consistent)
  (##vector-set! reg-box 0 #t)
  (void))

(def (%nursery-waiter-unreg! (wbox :- AtomicFxBox) (reg-box :- :vector))
  => :void
  (declare (not interrupts-enabled))
  (when (##vector-ref reg-box 0)
    (##vector-set! reg-box 0 #f)
    (atomic-fxbox-/fetch! wbox 1 'relaxed))
  (void))

(def (%nursery-close-and-wait! (n :- Nursery))
  ;; 1. Mark spawning closed so no new tasks can enter, then drain in-flight spawns.
  (atomic-fxbox-ior/fetch! n.spawning %NURSERY-CLOSED-BIT 'sequentially-consistent)
  (let drain-spawns ()
    (unless (fx= (fxand (atomic-fxbox-ref n.spawning 'acquire) %NURSERY-SPAWN-MASK) 0)
      (atomic-pause!)
      (drain-spawns)))
  ;; 2. Release parent's own active token (initial active = 1).
  (let ((prev (atomic-fxbox-/fetch! n.active 1 'sequentially-consistent)))
    ;; If already cancelled, terminate sibling threads immediately.
    (when (nursery-cancelled? n)
      (thread-group-kill! n.tgroup))
    ;; 3. Wait until active drops to 0 or cancellation arrives.
    (when (fx> prev 1)
      (let* ((s (%nursery-ensure-sync! n))
             (mx (car s))
             (cv (cdr s))
             (reg-box (##vector #f)))
        (%with-idempotent-cleanup
          (lambda ()
            (with-owned-mutex-wait mx
              (%nursery-waiter-reg! n.waiters reg-box)
              (let loop ()
                ;; SeqCst Dekker re-check paired with n.waiters SeqCst registration.
                (cond
                 ((fx<= (atomic-fxbox-ref n.active 'sequentially-consistent) 0)
                  (void))
                 ((not (fx= (atomic-fxbox-ref n.cancelled 'sequentially-consistent) 0))
                  (void))
                 (else
                  (%cv-wait-relock! mx cv)
                  (loop))))))
          (lambda ()
            (%nursery-waiter-unreg! n.waiters reg-box)))))
    ;; 4. If cancelled (by error or user), deterministically reap all children.
    (when (or (nursery-cancelled? n)
              (fx> (atomic-fxbox-ref n.active 'acquire) 0))
      (thread-group-kill! n.tgroup))))

(def {R} (with-nursery (proc : (Fn (Nursery) R)) name: (name : :t := 'nursery))
  => (:- R)
  (let* ((parent-tg (current-thread-group))
         (tg (make-thread-group name parent-tg))
         (body-ok? #f)
         (body-val (void))
         (body-err #f)
         (has-body-err? #f))
    (using (n (%make-nursery tg) :- Nursery)
      (unwind-protect
        (begin
          (with-catch
            (lambda (e)
              (set! has-body-err? #t)
              (set! body-err e)
              (nursery-cancel! n))
            (lambda ()
              (set! body-val (proc n))
              (set! body-ok? #t)))
          (%nursery-close-and-wait! n))
        (begin
          (when (or (not body-ok?)
                    (nursery-cancelled? n)
                    (fx> (atomic-fxbox-ref n.active 'acquire) 0))
            (nursery-cancel! n)
            (thread-group-kill! tg))
          (%tgroup-detach-from-parent! tg parent-tg)))
      (cond
       (has-body-err? (raise body-err))
       ((fx= (atomic-fxbox-ref n.err-state 'acquire) 2)
        (raise (atomic-box-ref n.first-err 'acquire)))
       (else body-val)))))

;;;============================================================================
;;; 2. Lock-Free Dynamic Chunk-Stealing Data-Parallel Combinators

(def (%resolve-workers workers)
  => :fixnum
  (let ((w (:- (if (and (fixnum? workers) (fx>= workers 1))
                 workers
                 (cond-expand
                   (gerbil-smp (max 1 (##current-vm-processor-count)))
                   (else 1)))
               :fixnum)))
    (if (fx< w 1) 1 w)))

(defstruct %PForCtrl
  ((cursor    :- AtomicFxBox)
   (err-state :- AtomicFxBox)
   (remaining :- AtomicFxBox)
   (waiters   :- AtomicFxBox)
   (first-err :- AtomicBox)
   (sync      :- AtomicBox))
  final: #t)

(def (%make-pfor-ctrl (start :- :fixnum) (helpers :- :fixnum))
  => %PForCtrl
  (%PForCtrl (make-padded-atomic-fxbox start)
             (make-padded-atomic-fxbox 0)
             (make-padded-atomic-fxbox helpers)
             (make-atomic-fxbox 0)
             (make-atomic-box #f)
             (make-atomic-box #f)))

(def (%pfor-ensure-sync! (c :- %PForCtrl))
  (let ((s (atomic-box-ref c.sync 'acquire)))
    (if s
      s
      (let* ((cand (cons (make-mutex 'parallel-for) (make-condition-variable 'parallel-for)))
             (prev (atomic-box-compare-and-swap! c.sync #f cand 'acquire-release)))
        (if prev prev cand)))))

(def (%pfor-wake! (c :- %PForCtrl))
  (when (fx> (atomic-fxbox-ref c.waiters 'sequentially-consistent) 0)
    (let ((s (atomic-box-ref c.sync 'acquire)))
      (when s
        (let ((mx (car s))
              (cv (cdr s)))
          (with-deferred-mutex mx
            (%cv-broadcast! cv)))))))

(def (%pfor-record-error! (c :- %PForCtrl) e)
  (when (fx= (atomic-fxbox-compare-and-swap! c.err-state 0 1 'acquire-release) 0)
    (atomic-box-set! c.first-err e 'release)
    (atomic-fxbox-set! c.err-state 2 'sequentially-consistent)
    (%pfor-wake! c)))

(def (%pfor-helper-done! (c :- %PForCtrl))
  (let ((prev (atomic-fxbox-/fetch! c.remaining 1 'sequentially-consistent)))
    (when (fx<= prev 1)
      (%pfor-wake! c))))

(def (%pfor-wait-helpers! (c :- %PForCtrl))
  (unless (fx<= (atomic-fxbox-ref c.remaining 'acquire) 0)
    (let* ((s (%pfor-ensure-sync! c))
           (mx (car s))
           (cv (cdr s)))
      (atomic-fxbox+/fetch! c.waiters 1 'sequentially-consistent)
      (unwind-protect
        (with-owned-mutex-wait mx
          (let loop ()
            (when (and (fx> (atomic-fxbox-ref c.remaining 'acquire) 0)
                       (fx= (atomic-fxbox-ref c.err-state 'acquire) 0))
              (%cv-wait-relock! mx cv)
              (loop))))
        (atomic-fxbox-/fetch! c.waiters 1 'relaxed)))))

(def (%pfor-check-error! (c :- %PForCtrl))
  (when (not (fx= (atomic-fxbox-ref c.err-state 'acquire) 0))
    ;; Spin briefly if another worker is mid-publication (state == 1).
    (let spin ()
      (unless (fx= (atomic-fxbox-ref c.err-state 'acquire) 2)
        (atomic-pause!)
        (spin)))
    (raise (atomic-box-ref c.first-err 'acquire))))

(def (parallel-for (start : :fixnum)
                   (end   : :fixnum)
                   (f     : (Fn (:fixnum) :t))
                   workers: (workers : :t := (cond-expand
                                               (gerbil-smp (##current-vm-processor-count))
                                               (else 1)))
                   chunk: (chunk : :t := #f))
  => :void
  (let ((total (fx- end start)))
    (cond
     ((fx<= total 0) (void))
     ((or (fx= total 1) (fx<= (%resolve-workers workers) 1))
      (let loop ((i start))
        (when (fx< i end)
          (f i)
          (loop (fx+ i 1))))
      (void))
     (else
      (let* ((nw (min (%resolve-workers workers) total))
             (step (if (and (fixnum? chunk) (fx>= chunk 1))
                     chunk
                     (max 1 (fxquotient total (fx* nw 4)))))
             (parent-tg (current-thread-group))
             (tg (make-thread-group 'parallel-for parent-tg))
             (waited? #f))
        (using (ctrl (%make-pfor-ctrl start (fx- nw 1)) :- %PForCtrl)
          (let ((run-worker
                 (lambda ()
                   (with-catch
                     (lambda (e) (%pfor-record-error! ctrl e))
                     (lambda ()
                       (let chunk-loop ()
                         (when (fx= (atomic-fxbox-ref ctrl.err-state 'relaxed) 0)
                           (let ((lo (atomic-fxbox+/fetch! ctrl.cursor step 'relaxed)))
                             (when (fx< lo end)
                               (let ((hi (min end (fx+ lo step))))
                                 (let inner ((i lo))
                                   (when (and (fx< i hi)
                                              (fx= (atomic-fxbox-ref ctrl.err-state 'relaxed) 0))
                                     (f i)
                                     (inner (fx+ i 1))))
                                 (chunk-loop)))))))))))
            (unwind-protect
              (begin
                (let spawn-loop ((w 1))
                  (when (fx< w nw)
                    (spawn-thread
                     (lambda ()
                       (unwind-protect
                         (run-worker)
                         (%pfor-helper-done! ctrl)))
                     'parallel-for
                     tg)
                    (spawn-loop (fx+ w 1))))
                (run-worker)
                (%pfor-wait-helpers! ctrl)
                (set! waited? #t))
              (unwind-protect
                (when (or (not waited?)
                          (not (fx= (atomic-fxbox-ref ctrl.err-state 'acquire) 0))
                          (fx> (atomic-fxbox-ref ctrl.remaining 'acquire) 0))
                  (thread-group-kill! tg))
                (%tgroup-detach-from-parent! tg parent-tg)))
            (%pfor-check-error! ctrl)
            (void))))))))

(def {T} (parallel-for-each (f : (Fn (T) :t))
                            (lst : (List T))
                            workers: (workers : :t := (cond-expand
                                                        (gerbil-smp (##current-vm-processor-count))
                                                        (else 1))))
  => :void
  (let* ((items (list->vector lst))
         (len (vector-length items)))
    (parallel-for 0 len
                  (lambda (i) (f (##vector-ref items i)))
                  workers: workers)
    (void)))

(def {T R} (parallel-map (f : (Fn (T) R))
                         (lst : (List T))
                         workers: (workers : :t := (cond-expand
                                                     (gerbil-smp (##current-vm-processor-count))
                                                     (else 1))))
  => (:- (List R))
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

(def {T R} (parallel-reduce (f       : (Fn (T) R))
                            (init    : R)
                            (combine : (Fn (R R) R))
                            (lst     : (List T))
                            workers: (workers : :t := (cond-expand
                                                        (gerbil-smp (##current-vm-processor-count))
                                                        (else 1))))
  => (:- R)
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
             (parent-tg (current-thread-group))
             (tg (make-thread-group 'parallel-reduce parent-tg))
             (waited? #f))
        (using (ctrl (%make-pfor-ctrl 0 (fx- nw 1)) :- %PForCtrl)
          (let ((run-slice
                 (lambda (wid)
                   (let ((lo (fxquotient (fx* wid len) nw))
                         (hi (fxquotient (fx* (fx+ wid 1) len) nw)))
                     (when (fx< lo hi)
                       (with-catch
                         (lambda (e) (%pfor-record-error! ctrl e))
                         (lambda ()
                           (let loop ((i (fx+ lo 1))
                                      (acc (f (##vector-ref items lo))))
                             (if (and (fx< i hi)
                                      (fx= (atomic-fxbox-ref ctrl.err-state 'relaxed) 0))
                               (loop (fx+ i 1) (combine acc (f (##vector-ref items i))))
                               (begin
                                 (vector-set! partials wid acc)
                                 (vector-set! has-val wid #t)))))))))))
            (unwind-protect
              (begin
                (let spawn-loop ((w 1))
                  (when (fx< w nw)
                    (let ((wid w))
                      (spawn-thread
                       (lambda ()
                         (unwind-protect
                           (run-slice wid)
                           (%pfor-helper-done! ctrl)))
                       'parallel-reduce
                       tg)
                      (spawn-loop (fx+ w 1)))))
                (run-slice 0)
                (%pfor-wait-helpers! ctrl)
                (set! waited? #t))
              (unwind-protect
                (when (or (not waited?)
                          (not (fx= (atomic-fxbox-ref ctrl.err-state 'acquire) 0))
                          (fx> (atomic-fxbox-ref ctrl.remaining 'acquire) 0))
                  (thread-group-kill! tg))
                (%tgroup-detach-from-parent! tg parent-tg)))
            (%pfor-check-error! ctrl)
            (let fold ((w 0) (acc init))
              (if (fx< w nw)
                (if (##vector-ref has-val w)
                  (fold (fx+ w 1) (combine acc (##vector-ref partials w)))
                  (fold (fx+ w 1) acc))
                acc)))))))))

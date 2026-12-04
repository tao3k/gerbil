;;; -*- Gerbil -*-
;;; © fare
;;; :std/sync/wg test
(import :std/test
        :std/error
        :std/iter
        ./atomic
        ./wg)
(export wg-test)

(def wg-test
  (test-suite "test :std/sync/wg"
    (test-case "nil wg: add runs thunk directly, wait is no-op"
      (def ran #f)
      (wg-add! #f (lambda () (set! ran #t)))
      (check ran => #t)
      (check (wg-wait! #f) => (void)))

    (test-case "basic: tasks complete before wg-wait! returns"
      (def mx (make-mutex))
      (def results [])
      (def wg (make-wg 2))
      (for (i (in-range 10))
        (wg-add! wg (lambda ()
                      (mutex-lock! mx)
                      (set! results (cons i results))
                      (mutex-unlock! mx))))
      (wg-wait! wg)
      (check (length results) => 10))

    (test-case "single worker: tasks run sequentially"
      (def order [])
      (def wg (make-wg 1))
      (for (i (in-range 5))
        (let (j i)
          (wg-add! wg (lambda () (set! order (cons j order))))))
      (wg-wait! wg)
      ;; single worker → FIFO order; reverse because we consed
      (check (reverse order) => '(0 1 2 3 4)))

    (test-case "wg-wait! propagates worker exception"
      (def wg (make-wg 2))
      (wg-add! wg (lambda () (with-catch ##thread-end-with-uncaught-exception!
                                         (cut error "boom" 42))))
      (check-exception (wg-wait! wg)
                       (lambda (e) (and (Error? e) (equal? (error-message e) "boom")))))

    (test-case "many workers, many tasks: all complete"
      (def count 0)
      (def mx (make-mutex))
      (def wg (make-wg 4))
      (for (_ (in-range 100))
        (wg-add! wg (lambda ()
                      (mutex-lock! mx)
                      (set! count (fx+ count 1))
                      (mutex-unlock! mx))))
      (wg-wait! wg)
      (check count => 100))

    (test-case "SMP stress: multi-producer burst + idle park/wake cycles"
      (def acc (make-atomic-fxbox 0))
      (def wg (make-wg 8))
      ;; Phase 1: 4 concurrent producers submitting 2000 tasks each
      (def producers
        (map (lambda (_)
               (spawn (lambda ()
                        (for (_ (in-range 2000))
                          (wg-add! wg (lambda ()
                                        (atomic-fxbox-fetch-add! acc 1 (memory-order relaxed))))))))
             (iota 4)))
      (for-each thread-join! producers)
      ;; Phase 2: let all workers park on condvar, then wake via trickled tasks
      (thread-sleep! 0.02)
      (for (_ (in-range 20))
        (wg-add! wg (lambda ()
                      (atomic-fxbox-fetch-add! acc 1 (memory-order relaxed))))
        (thread-sleep! 0.002))
      (wg-wait! wg)
      (check (atomic-fxbox-ref acc (memory-order acquire)) => 8020))

    (test-case "SMP liveness: post-idle cascade wakeup activates all W/W workers across repeated waves"
      (def w (max 2 (##current-vm-processor-count)))
      (def (count-distinct vec)
        (let ((len (vector-length vec)))
          (let loop ((i 0) (seen '()))
            (if (fx>= i len)
              (length seen)
              (let ((x (vector-ref vec i)))
                (loop (fx+ i 1)
                      (if (or (not x) (memq x seen)) seen (cons x seen))))))))
      (def wg (make-wg w))
      (def wave-counts (make-vector 5 0))
      ;; 5 consecutive idle->burst waves: sleep 25ms so ALL W workers park on wg.cv,
      ;; then submit W barrier-synchronized tasks and verify ALL W/W distinct workers run!
      (for (round (in-range 5))
        (thread-sleep! 0.025)
        (let ((seen (make-vector w #f))
              (arrived (make-atomic-fxbox 0))
              (done (make-atomic-fxbox 0))
              (t0 (##current-time-point)))
          (for (i (in-range w))
            (let ((idx i))
              (wg-add! wg
                       (lambda ()
                         (vector-set! seen idx (current-thread))
                         (atomic-fxbox-fetch-add! arrived 1 (memory-order acquire-release))
                         (let wait ()
                           (when (and (fx< (atomic-fxbox-ref arrived (memory-order acquire)) w)
                                      (< (- (##current-time-point) t0) 2.0))
                             (thread-yield!)
                             (wait)))
                         (atomic-fxbox-fetch-add! done 1 (memory-order acquire-release))))))
          (let join-wave ()
            (when (and (fx< (atomic-fxbox-ref done (memory-order acquire)) w)
                       (< (- (##current-time-point) t0) 3.0))
              (thread-yield!)
              (join-wave)))
          (check (atomic-fxbox-ref done (memory-order acquire)) => w)
          (vector-set! wave-counts round (count-distinct seen))))
      (wg-wait! wg)
      (check (vector->list wave-counts) => (make-list 5 w)))

    (test-case "SMP conservation: 12,000 multi-segment tasks exact-once execution across all host cores"
      (def w (max 4 (##current-vm-processor-count)))
      (def total 12000)
      (def seen (make-vector total 0))
      (def wg (make-wg w))
      (def nprod (max 2 (quotient w 2)))
      (def per (quotient total nprod))
      (def prods
        (map (lambda (pid)
               (spawn
                (lambda ()
                  (let ((base (fx* pid per)))
                    (for (i (in-range per))
                      (let ((idx (fx+ base i)))
                        (wg-add! wg
                                 (lambda ()
                                   (let inc ()
                                     (let ((old (vector-atomic-ref seen idx (memory-order acquire))))
                                       (unless (eq? (vector-atomic-cas! seen idx old (fx+ old 1) (memory-order acquire-release)) old)
                                         (inc))))))))))))
             (iota nprod)))
      (for-each thread-join! prods)
      (wg-wait! wg)
      (let ((bad 0))
        (for (i (in-range (fx* nprod per)))
          (unless (fx= (vector-atomic-ref seen i (memory-order acquire)) 1)
            (set! bad (fx+ bad 1))))
        (check bad => 0)))

    (test-case "Property: dynamic oversubscribed multi-wave park/wake burst conservation"
      ;; Dynamic sizing from active VM processors (`-:pN`), falling back to official
      ;; `GERBIL_BUILD_CORES` on a single-VP VM, with a 4-core CI floor and 2x oversubscription.
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (pcount (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nprod (fx* pcount 2))
             (per-wave 120)
             (waves 4)
             (total (fx* nprod (fx* per-wave waves)))
             (seen (make-vector total 0))
             (wg (make-wg pcount)))
        (for (w (in-range waves))
          (when (fx> w 0) (thread-sleep! 0.01))
          (let ((prods
                 (for/collect (pid (in-range nprod))
                   (let ((base (fx+ (fx* w (fx* nprod per-wave)) (fx* pid per-wave))))
                     (spawn (lambda ()
                              (for (i (in-range per-wave))
                                (let ((idx (fx+ base i)))
                                  (wg-add! wg
                                           (lambda ()
                                             (let inc ()
                                               (let ((old (vector-atomic-ref seen idx (memory-order acquire))))
                                                 (unless (eq? (vector-atomic-cas! seen idx old (fx+ old 1) (memory-order acquire-release)) old)
                                                   (inc))))))))))))))
            (for-each thread-join! prods)))
        (wg-wait! wg)
        (let ((bad 0))
          (for (i (in-range total))
            (unless (fx= (vector-atomic-ref seen i (memory-order acquire)) 1)
              (set! bad (fx+ bad 1))))
          (check bad => 0))))

    (test-case "SMP async worker abort relays wakeup to sleeping peers (Model 28)"
      (parameterize ((dump-stack-trace? #f))
        (let* ((w (max 4 (##current-vm-processor-count)))
               (kill-n (fxquotient w 2))
               (wg (make-wg w))
               (workers (make-vector w #f))
               (arrived (make-atomic-fxbox 0))
               (probe-done (make-atomic-fxbox 0))
               (wave1-done (make-atomic-fxbox 0))
               (wave2-done (make-atomic-fxbox 0))
               (wave1-total 60)
               (wave2-total 400))
          ;; Discover all W worker threads via public wg-add! API (zero internal struct coupling)
          (let ((t0 (##current-time-point)))
            (for (i (in-range w))
              (let ((idx i))
                (wg-add! wg
                         (lambda ()
                           (vector-set! workers idx (current-thread))
                           (atomic-fxbox-fetch-add! arrived 1 (memory-order acquire-release))
                           (let wait ()
                             (when (and (fx< (atomic-fxbox-ref arrived (memory-order acquire)) w)
                                        (< (- (##current-time-point) t0) 2.0))
                               (thread-yield!)
                               (wait)))
                           (atomic-fxbox-fetch-add! probe-done 1 (memory-order acquire-release))))))
            (let join-probe ()
              (when (and (fx< (atomic-fxbox-ref probe-done (memory-order acquire)) w)
                         (< (- (##current-time-point) t0) 3.0))
                (thread-yield!)
                (join-probe))))
          (check (atomic-fxbox-ref probe-done (memory-order acquire)) => w)
          ;; Let all workers park on wg.cv first so sleepers > 0
          (thread-sleep! 0.015)
          ;; Wave 1: submit tasks while firing async ##thread-intr! aborts at half the
          ;; workers (exercising %wg-abort-clear-sleeper! & %wg-spin-leave-and-relay!).
          (for (i (in-range wave1-total))
            (when (fx< i kill-n)
              (let ((thr (vector-ref workers i)))
                (when thr
                  (with-catch void
                    (lambda ()
                      (##thread-intr! thr #t (lambda () (raise 'wg-async-abort))))))))
            (wg-add! wg (lambda ()
                          (atomic-fxbox-fetch-add! wave1-done 1 (memory-order acquire-release)))))
          ;; Join aborted workers to prove they exited cleanly without stranding locks/bits
          (for (i (in-range kill-n))
            (let ((thr (vector-ref workers i)))
              (when thr
                (with-catch void (lambda () (thread-join! thr 5.0))))))
          ;; Wait for wave 1 remaining tasks (at most kill-n in-flight thunks may have been aborted)
          (let ((deadline (+ (##current-time-point) 5.0))
                (min-w1 (fx- wave1-total kill-n)))
            (let wait1 ()
              (when (and (fx< (atomic-fxbox-ref wave1-done (memory-order acquire)) min-w1)
                         (< (##current-time-point) deadline))
                (thread-yield!)
                (wait1))))
          (check (fx>= (atomic-fxbox-ref wave1-done (memory-order acquire)) (fx- wave1-total kill-n)) => #t)
          ;; Wave 2: let surviving workers park again, then submit 400 fresh tasks and
          ;; prove ALL 400/400 execute (zero leaked %WG-WAKING-BIT or spinning bits!).
          (thread-sleep! 0.015)
          (for (_ (in-range wave2-total))
            (wg-add! wg (lambda ()
                          (atomic-fxbox-fetch-add! wave2-done 1 (memory-order acquire-release)))))
          (let ((deadline (+ (##current-time-point) 5.0)))
            (let wait2 ()
              (when (and (fx< (atomic-fxbox-ref wave2-done (memory-order acquire)) wave2-total)
                         (< (##current-time-point) deadline))
                (thread-yield!)
                (wait2))))
          (check (atomic-fxbox-ref wave2-done (memory-order acquire)) => wave2-total)
          ;; Cleanly close and drain surviving workers
          (with-catch void (lambda () (wg-wait! wg))))))

    (test-case "M21: WG cores bounds, multi-worker failure joins all workers, and close drain"
      (check-exception (make-wg 0) ContractViolation?)
      (check-exception (make-wg 4096) ContractViolation?)
      ;; Multi-worker failure: wg-wait! must join ALL workers before re-raising first error
      (let* ((wg (make-wg 4))
             (slow-done (make-atomic-fxbox 0)))
        (wg-add! wg (lambda () (error "worker-boom")))
        (wg-add! wg (lambda ()
                      (thread-sleep! 0.03)
                      (atomic-fxbox-set! slow-done 1 (memory-order release))))
        (check-exception (wg-wait! wg) Error?)
        ;; All sibling workers must already have completed and been joined!
        (check (atomic-fxbox-ref slow-done (memory-order acquire)) => 1))
      ;; Repeated tiny burst + immediate close must never drop items on rc==2 exit path
      (for (_ (in-range 40))
        (let* ((wg (make-wg 4))
               (cnt (make-atomic-fxbox 0)))
          (for (_ (in-range 20))
            (wg-add! wg (lambda () (atomic-fxbox-fetch-add! cnt 1 (memory-order acquire-release)))))
          (wg-wait! wg)
          (check (atomic-fxbox-ref cnt (memory-order acquire)) => 20)))
      ;; M24 (Model 44): concurrent wg-add! vs wg-wait! linearizability (zero dropped accepted tasks)
      (for (_ (in-range 60))
        (let* ((wg (make-wg 4))
               (accepted (make-atomic-fxbox 0))
               (executed (make-atomic-fxbox 0))
               (producers
                (for/collect (_ (in-range 4))
                  (spawn
                   (lambda ()
                     (let lp ((i 0))
                       (when (fx< i 80)
                         (let ((ok?
                                (with-catch
                                  (lambda (e) (if (Closed? e) #f (raise e)))
                                  (lambda ()
                                    (wg-add! wg (lambda ()
                                                  (atomic-fxbox-fetch-add! executed 1 (memory-order acquire-release))))
                                    #t))))
                           (when ok?
                             (atomic-fxbox-fetch-add! accepted 1 (memory-order acquire-release))
                             (lp (fx+ i 1)))))))))))
          (thread-yield!)
          (wg-wait! wg)
          (for-each thread-join! producers)
          (check (atomic-fxbox-ref executed (memory-order acquire))
                 => (atomic-fxbox-ref accepted (memory-order acquire))))))))

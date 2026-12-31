;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; :std/sync/semaphore test

(import :std/test
        :std/error
        :std/iter
        :std/sync/atomic
        :std/sync/threads
        ./semaphore)
(export semaphore-test)

(def semaphore-test
  (test-suite "test :std/sync/semaphore"
    (test-case "try-acquire, release, and count"
      (def s (make-semaphore 2))
      (check (semaphore? s) => #t)
      (check (semaphore-count s) => 2)
      (check (semaphore-try-acquire! s) => #t)
      (check (semaphore-try-acquire! s) => #t)
      (check (semaphore-try-acquire! s) => #f)
      (check (semaphore-count s) => 0)
      (semaphore-release! s)
      (check (semaphore-count s) => 1)
      (check (semaphore-acquire! s 0.05) => #t)
      (check (semaphore-acquire! s 0.05) => #f)
      (semaphore-release! s 3)
      (check (semaphore-count s) => 3))

    (test-case "with-semaphore releases on normal return and exception"
      (def s (make-semaphore 1))
      (check (with-semaphore s (lambda () 42)) => 42)
      (check (semaphore-count s) => 1)
      (check-exception
       (with-semaphore s (lambda () (error "boom")))
       Error?)
      (check (semaphore-count s) => 1))

    (test-case "bounded concurrency limit under multi-core contention"
      (def limit 3)
      (def s (make-semaphore limit))
      (def in-flight (make-atomic-fxbox 0))
      (def max-seen (make-atomic-fxbox 0))
      (def completed (make-atomic-fxbox 0))
      (def workers
        (for/collect (_ (in-range 12))
          (spawn-thread
           (lambda ()
             (for (_ (in-range 200))
               (with-semaphore s
                 (lambda ()
                   (let ((cur (fx+ (atomic-fxbox+/fetch! in-flight 1 'acquire-release) 1)))
                     (let loop ((m (atomic-fxbox-ref max-seen 'relaxed)))
                       (when (fx> cur m)
                         (let ((prev (atomic-fxbox-compare-and-swap! max-seen m cur 'relaxed)))
                           (unless (fx= prev m)
                             (loop prev))))))
                   (atomic-pause!)
                   (atomic-fxbox-/fetch! in-flight 1 'release)
                   (atomic-fxbox+/fetch! completed 1 'relaxed))))))))
      (for-each thread-join!/error workers)
      (check (atomic-fxbox-ref in-flight 'acquire) => 0)
      (check (<= (atomic-fxbox-ref max-seen 'acquire) limit) => #t)
      (check (atomic-fxbox-ref completed 'acquire) => 2400)
      (check (semaphore-count s) => limit))

    (test-case "cancelling a parked waiter cascades 1-permit wakeup without leak"
      (let ((cancel-err [sem-cancel:]))
        (let lp ((i 0))
          (when (fx< i 100)
            (using (s (make-semaphore 0) :- Semaphore)
              (let ((w1 (spawn-thread
                         (lambda ()
                           (with-semaphore s (lambda () 'w1)))))
                    (w2 (spawn-thread
                         (lambda ()
                           (with-semaphore s (lambda () 'w2))))))
                ;; Wait deterministically until both waiters are registered in s.waiters.
                (let wait-reg ()
                  (when (fx< (atomic-fxbox-ref s.waiters 'sequentially-consistent) 2)
                    (thread-yield!)
                    (wait-reg)))
                (let ((canceller
                       (spawn-thread
                        (lambda ()
                          (with-catch void
                            (lambda ()
                              (thread-interrupt! w1 (lambda () (raise cancel-err)))))))))
                  (semaphore-release! s 1)
                  (with-catch void (lambda () (thread-join! canceller 2)))
                  (with-catch void (lambda () (thread-join! w1 2)))
                  (check (thread-join! w2 2 'timeout) => 'w2)
                  (check (semaphore-count s) => 1)
                  (check (atomic-fxbox-ref s.waiters 'sequentially-consistent) => 0))))
            (lp (fx+ i 1))))))))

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
      (check (semaphore-count s) => limit))))

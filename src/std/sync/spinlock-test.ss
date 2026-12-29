;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; :std/sync/spinlock test

(import :std/test
        :std/error
        :std/iter
        :std/sync/threads
        ./spinlock)
(export spinlock-test)

(def spinlock-test
  (test-suite "test :std/sync/spinlock"
    (test-case "mutual exclusion and exception unwind safety under multi-core contention"
      (def lk (SpinLock))
      (def counter 0)
      (check (SpinLock? lk) => #t)
      (check-exception
       (with-spin-lock lk (lambda () (error "spin-boom")))
       Error?)
      (check (do-with-spin-lock lk 42) => 42)
      (def workers
        (for/collect (_ (in-range 8))
          (spawn-thread
           (lambda ()
             (for (_ (in-range 2000))
               (do-with-spin-lock lk
                 (set! counter (fx+ counter 1))))))))
      (for-each thread-join!/error workers)
      (check counter => 16000))))

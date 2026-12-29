;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; :std/sync/nursery test

(import :std/test
        :std/error
        :std/iter
        :std/sync/atomic
        :std/sync/threads
        ./nursery)
(export nursery-test)

(def nursery-test
  (test-suite "test :std/sync/nursery"
    (test-case "with-nursery waits for all spawned tasks and detaches child tgroup"
      (def parent-tg (current-thread-group))
      (def before-groups (length (thread-group->thread-group-list parent-tg)))
      (def sum (make-atomic-fxbox 0))
      (def result
        (with-nursery
          (lambda (n)
            (check (nursery? n) => #t)
            (for (i (in-range 1 101))
              (nursery-spawn n (lambda () (atomic-fxbox+/fetch! sum i 'relaxed))))
            'ok)))
      (check result => 'ok)
      (check (atomic-fxbox-ref sum 'acquire) => 5050)
      (check (length (thread-group->thread-group-list parent-tg)) => before-groups))

    (test-case "with-nursery cancels siblings on first worker error and propagates it"
      (def sibling-finished (make-atomic-fxbox 0))
      (check-exception
       (with-nursery
         (lambda (n)
           (nursery-spawn/name n 'long-sibling
             (lambda ()
               (thread-sleep! 10)
               (atomic-fxbox+/fetch! sibling-finished 1 'relaxed)))
           (nursery-spawn/name n 'failing-sibling
             (lambda ()
               (thread-sleep! 0.02)
               (error "nursery-worker-boom")))))
       (lambda (e) (and (Error? e)
                        (equal? (error-message e) "nursery-worker-boom"))))
      (check (atomic-fxbox-ref sibling-finished 'acquire) => 0))

    (test-case "parallel-for, parallel-map, and parallel-reduce across SMP cores"
      (def n 2000)
      (def vec (make-vector n 0))
      (parallel-for 0 n (lambda (i) (vector-set! vec i (fx* i i))) workers: 4)
      (let ((ok? #t))
        (for (i (in-range n))
          (unless (fx= (vector-ref vec i) (fx* i i))
            (set! ok? #f)))
        (check ok? => #t))

      (def xs (iota 500 1))
      (def mapped (parallel-map (lambda (x) (fx* x 3)) xs workers: 4))
      (check mapped => (map (lambda (x) (fx* x 3)) xs))

      (def reduced (parallel-reduce identity 0 + xs workers: 4))
      (check reduced => 125250))

    (test-case "parallel-for propagates worker error and detaches tgroup"
      (def parent-tg (current-thread-group))
      (def before-groups (length (thread-group->thread-group-list parent-tg)))
      (check-exception
       (parallel-for 0 1000
                     (lambda (i)
                       (when (fx= i 333)
                         (error "parallel-for-boom")))
                     workers: 4)
       (lambda (e) (and (Error? e)
                        (equal? (error-message e) "parallel-for-boom"))))
      (check (length (thread-group->thread-group-list parent-tg)) => before-groups))))

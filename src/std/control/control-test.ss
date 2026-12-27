;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Tests for :std/control (Native SRFI-226 Prompts, Marks, One-Shot call/1cc,
;;; Algebraic Effects, Generators, and SMP + Generational GC stress).

(import :std/test
        :std/error
        :std/sync/atomic
        :std/control)
(export control-test)

(define-effect Ask)
(define-effect Emit)
(define-effect Flip)
(define-effect Fail)
(define-effect Inc)

(def control-test
  (test-suite "test :std/control (Native SRFI-226)"
    (test-case "delimited prompts, abort, and reset/shift"
      (let ((tag (make-continuation-prompt-tag 't)))
        (check (continuation-prompt-tag? tag) => #t)
        (check (continuation-prompt-available? tag) => #f)
        (check
         (call-with-continuation-prompt
          (lambda ()
            (check (continuation-prompt-available? tag) => #t)
            (+ 10 (abort-current-continuation tag (lambda () 42))))
          tag)
         => 42))
      (check (reset (+ 1 (shift k (k (k 10))))) => 12)
      (let ((p (make-continuation-prompt-tag 'p)))
        (check (reset-at p (+ 2 (shift-at p k (k 5)))) => 7)))

    (test-case "continuation barriers and unwind-protect"
      (let ((tag (make-continuation-prompt-tag 'b))
            (cleaned #f)
            (captured #f))
        (check
         (call-with-continuation-prompt
          (lambda ()
            (unwind-protect
             (begin
               (check (continuation-prompt-available? tag) => #t)
               99)
             (set! cleaned #t)))
          tag)
         => 99)
        (check cleaned => #t)
        ;; Invoking a non-composable continuation across a barrier raises &continuation violation
        (call-with-continuation-prompt
         (lambda ()
           (call-with-non-composable-continuation
            (lambda (k) (set! captured k))
            tag)
           (when captured
             (let ((k captured))
               (set! captured #f)
               (check-exception
                (call-with-continuation-barrier (lambda () (k 'escape)))
                continuation-violation?))))
         tag)))

    (test-case "lock-free atomic one-shot call/1cc, consume, and promote"
      (check (call/1cc (lambda (k) (+ 1 (k 77)))) => 77)
      (let ((saved #f)
            (tag (make-continuation-prompt-tag 'oneshot)))
        (check
         (call-with-continuation-prompt
          (lambda ()
            (+ 1 (call-with-one-shot-composable-continuation
                  (lambda (k)
                    (set! saved k)
                    (check (one-shot-continuation? k) => #t)
                    (check (one-shot-composable-continuation? k) => #t)
                    (check (one-shot-continuation-consumed? k) => #f)
                    (k 40))
                  tag)))
          tag)
         => 42)
        (check (one-shot-continuation-consumed? saved) => #t)
        (check-exception (saved 1) consumed-continuation-error?))
      ;; Promotion to multi-shot
      (let ((tag (make-continuation-prompt-tag 'promote)))
        (check
         (call-with-continuation-prompt
          (lambda ()
            (* 2 (call-with-one-shot-composable-continuation
                  (lambda (k)
                    (promote-one-shot-continuation! k)
                    (check (one-shot-continuation-promoted? k) => #t)
                    (+ (k 3) (k 5)))
                  tag)))
          tag)
         => 32)))

    (test-case "O(1) tail-preserving continuation marks"
      (let ((k1 (make-continuation-mark-key 'k1))
            (k2 (make-continuation-mark-key 'k2)))
        (check (continuation-mark-key? k1) => #t)
        ;; Nested non-tail frames accumulate
        (check
         (with-continuation-mark k1 'outer
           (let ((inner
                  (with-continuation-mark k1 'inner
                    (continuation-mark-set->list (current-continuation-marks) k1))))
             inner))
         => '(inner outer))
        ;; Tail-recursive replacement keeps O(1) depth
        (let ()
          (def (tail-loop n)
            (if (fx= n 0)
              (continuation-mark-set->list (current-continuation-marks) k1)
              (with-continuation-mark k1 n
                (tail-loop (fx- n 1)))))
          (check (tail-loop 200) => '(1)))
        ;; Tail-position immediate continuation mark & multi-key marks
        (check
         (with-continuation-marks ((k1 'a) (k2 'b))
           (call-with-immediate-continuation-mark k1 (lambda (v) v) #f))
         => 'a)
        (check
         (with-continuation-marks ((k1 'a) (k2 'b))
           (list (continuation-mark-set-first (current-continuation-marks) k1)
                 (continuation-mark-set-first (current-continuation-marks) k2)))
         => '(a b))))

    (test-case "algebraic effects: tail fast path, suspend/resume, multishot, exception"
      ;; Tail fast path (zero capture)
      (check
       (with-handler
         ((tail: (Ask) 21))
         (+ (perform Ask) (perform Ask)))
       => 42)
      ;; Suspend + deep resume + return transform
      (check
       (with-handler
         ((suspend: (Emit x k)
            (cons x (resume k (void))))
          (return: (v)
            (list v)))
         (perform Emit 'a)
         (perform Emit 'b)
         'done)
       => '(a b done))
      ;; Multishot nondeterminism
      (check
       (with-handler
         ((suspend: (Flip k)
            (append (resume-multishot k #t)
                    (resume-multishot k #f)))
          (return: (v)
            (list v)))
         (let ((a (perform Flip))
               (b (perform Flip)))
           (cons a b)))
       => '((#t . #t) (#t . #f) (#f . #t) (#f . #f)))
      ;; resume-with-exception
      (check
       (with-handler
         ((suspend: (Fail msg k)
            (resume-with-exception k (Error msg))))
         (with-catch
          (lambda (e) 'caught)
          (lambda () (perform Fail "boom"))))
       => 'caught))

    (test-case "direct-style generators with send values and completion"
      (let ((g (make-generator
                (lambda ()
                  (let* ((x (yield 1))
                         (y (yield (+ x 10))))
                    (yield (+ y 100)))))))
        (check (g) => 1)
        (check (g 5) => 15)
        (check (g 7) => 107)
        (check (g) => #!eof)
        (check (g) => #!eof)))

    (test-case "SMP 8-thread concurrent SRFI-226 prompts, marks, effects & generators under GC"
      (let* ((n-threads 8)
             (iters 100)
             (threads
              (let lp ((i 0) (acc '()))
                (if (fx= i n-threads)
                  acc
                  (lp (fx1+ i)
                      (cons
                       (spawn
                        (lambda ()
                          (let ((mk (make-continuation-mark-key 'thr)))
                            (let lp2 ((j 0) (sum 0))
                              (if (fx= j iters)
                                sum
                                (let* ((v1 (reset
                                             (with-continuation-mark mk (+ i j)
                                               (let ((cur (continuation-mark-set-first
                                                           (current-continuation-marks) mk)))
                                                 (+ 1 (shift k (k cur)))))))
                                       (g (make-generator
                                           (lambda ()
                                             (yield i)
                                             (yield j))))
                                       (v2 (+ (g) (g)))
                                       (_ (when (fxzero? (fxand j 31))
                                            (let ((tmp (make-vector 256 j)))
                                              (##gc)
                                              (vector-length tmp)))))
                                  (unless (fx= v1 (+ i j 1))
                                    (error "SMP SRFI-226 mismatch" v1 i j))
                                  (unless (fx= v2 (+ i j))
                                    (error "SMP generator mismatch" v2 i j))
                                  (lp2 (fx1+ j) (fx+ sum v1))))))))
                       acc))))))
        (let ((results (map thread-join! threads)))
          (check (length results) => n-threads))))

    (test-case "concurrent effects, marks, and generators aggregated via SRFI-230 atomics"
      (let* ((num-threads 8)
             (iters-per-thread 64)
             (total-sum (make-padded-atomic-fxbox 0))
             (completed (make-padded-atomic-fxbox 0))
             (stack (make-atomic-box '()))
             (ready (make-atomic-fxbox 0))
             (go (make-atomic-fxbox 0))
             (tag (make-continuation-prompt-tag 'control-atomic-integ))
             (mkey 'control-atomic-mark))
        (def (treiber-push! val)
          (let lp ()
            (let* ((head (atomic-box-ref stack))
                   (node (cons val head)))
              (unless (eq? head (atomic-box-compare-and-swap! stack head node))
                (lp)))))
        (def (worker tid)
          (atomic-fxbox-fetch-add! ready 1)
          (let wait ()
            (when (fx= (atomic-fxbox-ref go) 0)
              (thread-yield!)
              (wait)))
          (let ((local-acc 0))
            (let lp ((i 0))
              (when (fx< i iters-per-thread)
                (let* ((noise (make-vector 32 (fx+ tid i)))
                       (eff-val
                        (with-continuation-mark mkey (vector-ref noise 0)
                          (with-handler
                            ((suspend: (Inc x k)
                               (let (m (continuation-mark-set-first
                                        (current-continuation-marks) mkey))
                                 (resume k (fx+ x (if m 1 0))))))
                            (let ((a (perform Inc i))
                                  (b (perform Inc tid)))
                              (fx+ a b)))))
                       (gen-sum
                        (let ((g (make-generator
                                  (lambda ()
                                    (yield eff-val)
                                    (yield 1)))))
                          (let ((v1 (g)) (v2 (g)))
                            (fx+ v1 v2))))
                       (prompt-val
                        (call-with-continuation-prompt
                          (lambda ()
                            (call/1cc
                              (lambda (k)
                                (k (fx+ gen-sum 0)))
                              tag))
                          tag)))
                  (set! local-acc (fx+ local-acc prompt-val))
                  (when (fx= (fxmodulo i 16) 0)
                    (treiber-push! (cons tid i)))
                  (lp (fx1+ i)))))
            (atomic-fxbox-fetch-add! total-sum local-acc)
            (atomic-fxbox-fetch-add! completed 1)))
        (let ((threads
               (let lp ((tid 0) (acc '()))
                 (if (fx= tid num-threads)
                   (reverse acc)
                   (lp (fx1+ tid)
                       (cons (spawn/name `(control-worker ,tid) worker tid) acc))))))
          (let wait-ready ()
            (unless (fx= (atomic-fxbox-ref ready) num-threads)
              (thread-yield!)
              (wait-ready)))
          (atomic-fxbox-set! go 1)
          (for-each thread-join! threads)
          (let ((expected
                 (let lp-t ((tid 0) (sum 0))
                   (if (fx= tid num-threads)
                     sum
                     (lp-t (fx1+ tid)
                           (let lp-i ((i 0) (s sum))
                             (if (fx= i iters-per-thread)
                               s
                               (lp-i (fx1+ i) (fx+ s (fx+ tid i 3))))))))))
            (check (atomic-fxbox-ref completed) => num-threads)
            (check (atomic-fxbox-ref total-sum) => expected)
            (check (length (atomic-box-ref stack)) => (fx* num-threads (fxquotient iters-per-thread 16)))))))))

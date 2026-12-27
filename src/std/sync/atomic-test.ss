;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Tests for :std/sync/atomic (SRFI-230 backed by Gambit native ##atomic-*).

(import :std/test
        :std/error
        :std/sync/atomic)
(export atomic-test)

(def atomic-test
  (test-suite "test :std/sync/atomic (SRFI-230)"
    (test-case "memory-order syntax and predicate"
      (check (memory-order relaxed) => 'relaxed)
      (check (memory-order acquire) => 'acquire)
      (check (memory-order release) => 'release)
      (check (memory-order acquire-release) => 'acquire-release)
      (check (memory-order sequentially-consistent) => 'sequentially-consistent)
      (check (memory-order? (memory-order relaxed)) => #t)
      (check (memory-order? (memory-order acquire)) => #t)
      (check (memory-order? (memory-order release)) => #t)
      (check (memory-order? (memory-order acquire-release)) => #t)
      (check (memory-order? (memory-order sequentially-consistent)) => #t)
      (check (memory-order? 'bogus) => #f)
      (check (memory-order? 42) => #f)
      (check-exception (atomic-fence 'invalid) contract-violation-error?))

    (test-case "disjoint types and padded subtypes"
      (let ((f (make-atomic-flag))
            (pf (make-padded-atomic-flag))
            (b (make-atomic-box 'x))
            (pb (make-padded-atomic-box 'x))
            (fx (make-atomic-fxbox 0))
            (pfx (make-padded-atomic-fxbox 0))
            (p (make-atomic-pair 'a 'b))
            (pp (make-padded-atomic-pair 'a 'b)))
        (check (atomic-flag? f) => #t)
        (check (atomic-flag? pf) => #t)
        (check (atomic-flag? b) => #f)
        (check (atomic-box? b) => #t)
        (check (atomic-box? pb) => #t)
        (check (atomic-box? fx) => #f)
        (check (atomic-fxbox? fx) => #t)
        (check (atomic-fxbox? pfx) => #t)
        (check (atomic-fxbox? p) => #f)
        (check (atomic-pair? p) => #t)
        (check (atomic-pair? pp) => #t)
        (check (atomic-pair? f) => #f)))

    (test-case "atomic-flag operations"
      (for-each
       (lambda (f)
         (check (atomic-flag-test-and-set! f) => #f)
         (check (atomic-flag-test-and-set! f (memory-order acquire)) => #t)
         (atomic-flag-clear! f (memory-order release))
         (check (atomic-flag-test-and-set! f (memory-order acquire-release)) => #f)
         (atomic-flag-clear! f (memory-order relaxed)))
       (list (make-atomic-flag) (make-padded-atomic-flag))))

    (test-case "atomic-box operations"
      (for-each
       (lambda (b)
         (check (atomic-box-ref b) => 'init)
         (atomic-box-set! b 'v1 (memory-order release))
         (check (atomic-box-ref b (memory-order acquire)) => 'v1)
         (check (atomic-box-swap! b 'v2) => 'v1)
         (check (atomic-box-ref b) => 'v2)
         (check (atomic-box-compare-and-swap! b 'wrong 'v3) => 'v2)
         (check (atomic-box-ref b) => 'v2)
         (check (atomic-box-compare-and-swap! b 'v2 'v3 (memory-order acquire-release)) => 'v2)
         (check (atomic-box-ref b) => 'v3))
       (list (make-atomic-box 'init) (make-padded-atomic-box 'init))))

    (test-case "atomic-fxbox arithmetic and bitwise operations"
      (for-each
       (lambda (fb)
         (check (atomic-fxbox-ref fb) => 10)
         (atomic-fxbox-set! fb 20 (memory-order release))
         (check (atomic-fxbox-ref fb (memory-order acquire)) => 20)
         (check (atomic-fxbox-swap! fb 5) => 20)
         (check (atomic-fxbox-compare-and-swap! fb 99 100) => 5)
         (check (atomic-fxbox-compare-and-swap! fb 5 12) => 5)
         (check (atomic-fxbox+/fetch! fb 8) => 12)
         (check (atomic-fxbox-ref fb) => 20)
         (check (atomic-fxbox-/fetch! fb 5) => 20)
         (check (atomic-fxbox-ref fb) => 15)
         (check (atomic-fxbox-and/fetch! fb #b1010) => 15)
         (check (atomic-fxbox-ref fb) => #b1010)
         (check (atomic-fxbox-ior/fetch! fb #b0101) => #b1010)
         (check (atomic-fxbox-ref fb) => #b1111)
         (check (atomic-fxbox-xor/fetch! fb #b0011) => #b1111)
         (check (atomic-fxbox-ref fb) => #b1100)
         ;; Gerbil convenience aliases
         (check (atomic-fxbox-fetch-add! fb 1) => #b1100)
         (check (atomic-fxbox-fetch-sub! fb 1) => #b1101)
         (check (atomic-fxbox-ref fb) => #b1100))
       (list (make-atomic-fxbox 10) (make-padded-atomic-fxbox 10))))

    (test-case "atomic-pair operations"
      (for-each
       (lambda (ap)
         (let-values (((a b) (atomic-pair-ref ap)))
           (check a => 'a0)
           (check b => 'b0))
         (atomic-pair-set! ap 'a1 'b1 (memory-order release))
         (let-values (((a b) (atomic-pair-swap! ap 'a2 'b2 (memory-order relaxed))))
           (check a => 'a1)
           (check b => 'b1))
         (let-values (((a b) (atomic-pair-compare-and-swap! ap 'wrong 'b2 'a3 'b3)))
           (check a => 'a2)
           (check b => 'b2))
         (let-values (((a b) (atomic-pair-compare-and-swap! ap 'a2 'b2 'a3 'b3)))
           (check a => 'a2)
           (check b => 'b2))
         (let-values (((a b) (atomic-pair-ref ap (memory-order acquire))))
           (check a => 'a3)
           (check b => 'b3)))
       (list (make-atomic-pair 'a0 'b0) (make-padded-atomic-pair 'a0 'b0))))

    (test-case "SMP 8-thread concurrent atomic-fxbox+/fetch! and -/fetch! exact sum"
      (let* ((fb (make-padded-atomic-fxbox 0))
             (n-threads 8)
             (iters 5000)
             (threads
              (let lp ((i 0) (acc '()))
                (if (fx= i n-threads)
                  acc
                  (lp (fx1+ i)
                      (cons
                       (spawn
                        (lambda ()
                          (let lp2 ((j 0))
                            (when (fx< j iters)
                              (atomic-fxbox+/fetch! fb 3 (memory-order relaxed))
                              (atomic-fxbox-/fetch! fb 1 (memory-order relaxed))
                              (lp2 (fx1+ j))))))
                       acc))))))
        (for-each thread-join! threads)
        (check (atomic-fxbox-ref fb) => (fx* n-threads iters 2))))

    (test-case "SMP 8-thread lock-free Treiber stack on atomic-box under Generational GC"
      (let* ((head (make-padded-atomic-box '()))
             (n-threads 8)
             (n-items 1000)
             (push!
              (lambda (v)
                (let lp ()
                  (let* ((old (atomic-box-ref head (memory-order acquire)))
                         (node (cons v old)))
                    (unless (eq? (atomic-box-compare-and-swap!
                                  head old node (memory-order acquire-release))
                                 old)
                      (lp))))))
             (threads
              (let lp ((i 0) (acc '()))
                (if (fx= i n-threads)
                  acc
                  (lp (fx1+ i)
                      (cons
                       (spawn
                        (lambda ()
                          (let lp2 ((j 0))
                            (when (fx< j n-items)
                              ;; Allocate young vectors to exercise Generational Immix GC + SATB barrier
                              (let ((payload (vector i j (make-vector 8 j))))
                                (push! payload))
                              (when (fxzero? (fxand j 255))
                                (##gc))
                              (lp2 (fx1+ j))))))
                       acc))))))
        (for-each thread-join! threads)
        (let ((lst (atomic-box-ref head)))
          (check (length lst) => (fx* n-threads n-items)))))

    (test-case "SMP 8-thread atomic-pair zero-tearing CAS stress"
      (let* ((ap (make-padded-atomic-pair 0 0))
             (n-threads 8)
             (iters 1500)
             (threads
              (let lp ((i 0) (acc '()))
                (if (fx= i n-threads)
                  acc
                  (lp (fx1+ i)
                      (cons
                       (spawn
                        (lambda ()
                          (let lp2 ((j 0))
                            (when (fx< j iters)
                              (let retry ()
                                (let-values (((a b) (atomic-pair-ref ap (memory-order acquire))))
                                  (unless (fx= a b)
                                    (error "atomic-pair torn read" a b))
                                  (let ((nxt (fx1+ a)))
                                    (let-values (((oa ob)
                                                  (atomic-pair-compare-and-swap!
                                                   ap a b nxt nxt (memory-order acquire-release))))
                                      (unless (and (fx= oa a) (fx= ob b))
                                        (retry))))))
                              (lp2 (fx1+ j))))))
                       acc))))))
        (for-each thread-join! threads)
        (let-values (((a b) (atomic-pair-ref ap)))
          (check a => (fx* n-threads iters))
          (check b => (fx* n-threads iters)))))

    (test-case "SMP atomic-flag spinlock and acquire-release fence visibility"
      (let* ((flag (make-padded-atomic-flag))
             (data (make-vector 2 0))
             (n-threads 6)
             (iters 1000)
             (threads
              (let lp ((i 0) (acc '()))
                (if (fx= i n-threads)
                  acc
                  (lp (fx1+ i)
                      (cons
                       (spawn
                        (lambda ()
                          (let lp2 ((j 0))
                            (when (fx< j iters)
                              (let spin ()
                                (when (atomic-flag-test-and-set! flag (memory-order acquire))
                                  (##thread-yield!)
                                  (spin)))
                              (let ((v0 (vector-ref data 0))
                                    (v1 (vector-ref data 1)))
                                (unless (fx= v0 v1)
                                  (error "spinlock mutual exclusion violated" v0 v1))
                                (vector-set! data 0 (fx1+ v0))
                                (atomic-fence (memory-order release))
                                (vector-set! data 1 (fx1+ v1)))
                              (atomic-flag-clear! flag (memory-order release))
                              (lp2 (fx1+ j))))))
                       acc))))))
        (for-each thread-join! threads)
        (check (vector-ref data 0) => (fx* n-threads iters))
        (check (vector-ref data 1) => (fx* n-threads iters))))))

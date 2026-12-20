(import :std/test :std/number/flonum)
(export flonum-test)

(def flonum-test
  (test-suite "std/number/flonum"
    (test-case "Bounded recurrences count completed steps"
      (def (count limit start)
        (fl-loop limit ((x start) (y 1.))
          ((sum (+ x y)) (twice (* 2. sum)))
          (until (>= twice 16.))
          (values y sum)))
      (check (count 0 0.) => 0)
      (check (count 10 7.) => 0)
      (check (count 3 0.) => 3)
      (check (count 10 0.) => 4)
      (check-exception (count -1 0.) contract-violation-error?)
      (check-exception (count 2. 0.) contract-violation-error?)
      (check-exception (count 2 0) contract-violation-error?))

    (test-case "State updates are simultaneous and the bound is evaluated once"
      (let (calls 0)
        (check (fl-loop (begin (set! calls (1+ calls)) 10)
                  ((x 0.) (y 1.)) ()
                  (until (> x y))
                  (values y x))
               => 1)
        (check calls => 1)))

    (test-case "Butterfly with aliased input and output"
      (let* ((v (f64vector 3. 4. 1. 2.))
             (out v)
             (scale 2.))
        (fl! ((a (f64vector-ref v 0))
              (b (f64vector-ref v 1))
              (c (* scale (f64vector-ref v 2)))
              (d (/ (f64vector-ref v 3) scale)))
          (f64vector-set! out 0 (+ a c))
          (f64vector-set! out 1 (+ b d))
          (f64vector-set! out 2 (- a c))
          (f64vector-set! out 3 (- b d)))
        (check v => '#f64(5. 5. 1. 3.))))

    (test-case "Local shadowing, signed zero and ordered stores"
      (let ((x 2.) (v (make-f64vector 3)))
        (fl! ((x (+ x 1.)) (x (* x x)))
          (f64vector-set! v 0 x)
          (f64vector-set! v 1 (- (f64vector-ref v 0)))
          (f64vector-set! v 2 (- 0.)))
        (check v => '#f64(9. -9. -0.))
        (check x => 2.)))

    (test-case "Bad inputs fail before the first store"
      (let (v (f64vector 1.))
        (def (write-pair! i x)
          (fl! ()
            (f64vector-set! v 0 2.)
            (f64vector-set! v i x)))
        (check-exception (write-pair! 1 4.) contract-violation-error?)
        (check-exception (write-pair! -1 4.) contract-violation-error?)
        (check-exception (write-pair! 0 4) contract-violation-error?)
        (check-exception (write-pair! 0. 4.) contract-violation-error?)
        (check v => '#f64(1.))))))

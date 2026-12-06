(export extensible-test)

(import
  :std/iter
  :std/sync/barrier
  :std/test
  ./extensible)

(def extensible-test
  (test-suite "test suite for std/vector/extensible"
    (test-case "ExtensibleVector"
      (def e (list->ExtensibleVector '(a b c d)))
      (check (ExtensibleVector? e) => #t)
      (check (ExtensibleVector-ref e 0) => 'a)
      (check (ExtensibleVector-push! e 'x 'z #f) => #f)
      (check (ExtensibleVector-push! e 'x 'z) => 4)
      (check (ExtensibleVector-ref e 1) => 'b)
      (check (ExtensibleVector-ref e 2) => 'c)
      (check (ExtensibleVector-ref e 3) => 'd)
      (check (ExtensibleVector-ref e 4) => 'x)
      (check (ExtensibleVector-extend! e 10 'z) => (void))
      (check (ExtensibleVector-set! e 7 'y) => (void))
      (check (ExtensibleVector->vector e) => #(a b c d x))
      (check (ExtensibleVector-fill-pointer-set! e 9) => 9)
      (check (ExtensibleVector->vector e) => #(a b c d x z z y z)))
    (test-case "ExtensibleU8Vector"
      (def e (string->ExtensibleU8Vector "abcd"))
      (check (ExtensibleU8Vector? e) => #t)
      (check (ExtensibleU8Vector-ref e 0) => 97)
      (check (ExtensibleU8Vector-push! e 120 0 #f) => #f)
      (check (ExtensibleU8Vector-push! e 120) => 4)
      (check (ExtensibleU8Vector-ref e 1) => 98)
      (check (ExtensibleU8Vector-ref e 2) => 99)
      (check (ExtensibleU8Vector-ref e 3) => 100)
      (check (ExtensibleU8Vector-ref e 4) => 120)
      (check (ExtensibleU8Vector->u8vector e) => #u8(97 98 99 100 120)))
    (test-case "ExtensibleBitVector"
      (def e (bits->ExtensibleBitVector #xAC 11))
      (check (ExtensibleBitVector? e) => #t)
      (check (map (cut ExtensibleBitVector-ref e <>) (iota 11)) => [0 0 1 1 0 1 0 1 0 0 0])
      (check (map (cut ExtensibleBitVector-set? e <>) (iota 11)) => [#f #f #t #t #f #t #f #t #f #f #f])
      (check (ExtensibleBitVector-push! e 1) => 11)
      (check (ExtensibleBitVector-push! e 0) => 12)
      (check (ExtensibleBitVector-push! e 1) => 13)
      (check (ExtensibleBitVector-push! e 0) => 14)
      (check (ExtensibleBitVector-push! e 0) => 15)
      (check (ExtensibleBitVector-push! e 0 0 #f) => #f)
      (check (ExtensibleBitVector-push! e 0) => 16)
      (check (ExtensibleBitVector-push! e 1) => 17)
      (check (ExtensibleBitVector-push! e 0) => 18)
      (check (ExtensibleBitVector-push! e 1) => 19)
      (check (ExtensibleBitVector-push! e 0) => 20)
      (check (ExtensibleBitVector-push! e 0) => 21)
      (check (ExtensibleBitVector-push! e 1) => 22)
      (check (ExtensibleBitVector-fill-pointer-set! e 22) => 22)
      (check (ExtensibleBitVector->bits e) => 665772))
    (test-case "out-of-bounds fill-pointer rejected in constructors"
      (check-exception (make-ExtensibleVector (make-vector 2) 3) true)
      (check-exception (make-ExtensibleU8Vector (make-u8vector 2) 3) true)
      (check-exception (make-ExtensibleBitVector (make-u8vector 1) 9) true))
    (test-case "ExtensibleBitVector->u8vector returns tight immutable copy"
      (def e (bits->ExtensibleBitVector #xAC 11))
      (def snap (ExtensibleBitVector->u8vector e))
      (check (u8vector-length snap) => 2)
      (check snap => #u8(#xAC #x00))
      (ExtensibleBitVector-set! e 0 1)
      (check snap => #u8(#xAC #x00)))
    (test-case "memoize-recursive-sequence wait-free CoW handles #f, errors, and 12-thread stress"
      (def fail-once? #t)
      (def seq
        (memoize-recursive-sequence
          (lambda (n)
            (when (and (fx= n 3) fail-once?)
              (set! fail-once? #f)
              (error "transient computation failure"))
            (if (fxzero? (fxand n 1)) #f (fx* n n)))
          init: '(#f 1)))
      (check (seq 0) => #f)
      (check (seq 1) => 1)
      (check-exception (seq 4) true)
      ;; Exception on index 3 must leave no stale #!void hole.
      (check (seq 3) => 9)
      (check (seq 4) => #f)
      (let* ((cache (list->ExtensibleVector '(0 1)))
             (fib #f)
             (nthreads 12)
             (bar (make-barrier (fx1+ nthreads))))
        (set! fib
          (memoize-recursive-sequence
            (lambda (n) (fxmodulo (fx+ (fib (fx- n 1)) (fib (fx- n 2))) 1000000007))
            cache: cache))
        (let ((workers
               (for/collect (tid (in-range nthreads))
                 (spawn
                   (lambda ()
                     (barrier-post! bar)
                     (barrier-wait! bar)
                     (for (k (in-range 120))
                       (let ((idx (fxmodulo (fx+ (fx* k 3) tid) 150)))
                         (check (fixnum? (fib idx)) => #t)))
                     (check (fib 10) => 55)
                     (check (fib 30) => 832040)
                     'ok)))))
          (barrier-post! bar)
          (barrier-wait! bar)
          (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) workers))
        (check (fx>= (ExtensibleVector-fill-pointer cache) 150) => #t)))))

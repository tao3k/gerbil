;;; -*- Gerbil -*-
;;; © vyzo
;;; binary serde texts
(import :std/test
        :std/error
        :std/io
        ./interface
        ./scan
        ./serialize
        ./deserialize
        ./marshal
        ./unmarshal
        ./serde-test-support)
(export binary-serde-test)

(defsyntax-case check-marshal-unmarshal (?)
  ((_ obj)
   (syntax/loc stx
     (check (unmarshal (marshal obj)) => obj)))
  ((_ obj ? pred)
   (syntax/loc stx
     (check (unmarshal (marshal obj)) ? pred))))

(def binary-serde-test
  (test-suite "binary serde"
    (test-case "numbers"
      (check-marshal-unmarshal 1234)
      (check-marshal-unmarshal 12345678901234567890)
      (check-marshal-unmarshal -1234)
      (check-marshal-unmarshal -12345678901234567890)
      (check-marshal-unmarshal 3.333)
      (check-marshal-unmarshal -3.333)
      (check-marshal-unmarshal 1/3)
      (check-marshal-unmarshal -1/3)
      (check-marshal-unmarshal 1+3i)
      (check-marshal-unmarshal 1-3i)
      (check-marshal-unmarshal +i)
      (check-marshal-unmarshal -i)
      (check-marshal-unmarshal +inf.0)
      (check-marshal-unmarshal -inf.0)
      (check-marshal-unmarshal +nan.0 ? nan?))
    (test-case "symbolic"
      (check-marshal-unmarshal 'foo)
      (check-marshal-unmarshal foo:))
    (test-case "strings"
      (check-marshal-unmarshal "the quick brown fox jumped over the fence"))
    (test-case "lists"
      (check-marshal-unmarshal [])
      (check-marshal-unmarshal '(1 . 2))
      (check-marshal-unmarshal '(1 2 3))
      (check-marshal-unmarshal '(1 2 3 . 4))
      (check-marshal-unmarshal (iota 1000)))
    (test-case "dotted lists inside other objects"
      (check-marshal-unmarshal '((1 . 2) 3))
      (check-marshal-unmarshal '#((1 . 2) 3))
      (check-marshal-unmarshal '((a . 1) (b . "two") (c 3 . 4))))
    (test-case "shared tails"
      (for-each
        (lambda (tail)
          (for-each
            (lambda (obj)
              (let (copy (unmarshal (marshal obj)))
                (check copy => obj)
                (check (eq? (cdr (vector-ref copy 0)) (vector-ref copy 1)) => #t)))
            [(vector (cons 1 tail) tail) (vector (cons 1 tail) tail (cons 2 tail))]))
        [(list 2 3) (cons 2 3) (vector 2 3) (string #\a #\b)]))
    (test-case "the number of bytes"
      (for-each
        (lambda (obj)
          (let* ((writer (open-buffered-writer #f))
                 (wrote (BufferedWriter-serialize writer obj (marshal-context))))
            (check wrote => (u8vector-length (get-memory-output-u8vector writer)))))
        (let (shared (list 1 2 3))
          [[] '(1) '(1 . 2) (iota 10) '((1 2) (3 (4 5)) . 6)
           [shared shared] (cons shared shared)
           (vector) (vector 1) (vector 1 2 3) (vector shared '(4 5) shared)
           (u8vector) (u8vector 1) (u8vector 1 2 3) "abc"])))
    (test-case "sharing uses identity, including in DAG mode"
      (let* ((x (list 1))
             (y (list 1))
             (data (vector x x y)))
        (for-each
         (lambda (dag?)
           (let (v (unmarshal (marshal data (marshal-context dag: dag?))
                               (unmarshal-environment dag: dag?)))
             (check (eq? (vector-ref v 0) (vector-ref v 1)) => #t)
             (check (eq? (vector-ref v 0) (vector-ref v 2)) => #f)))
         [#t #f])))
    (test-case "without compression only cycles need anchors"
      (let ((ctx (marshal-context))
            (x (list 1))
            (cycle (vector #f)))
        (set! (ScanContext-compress? (WriteContext-scan ctx)) #f)
        (vector-set! cycle 0 cycle)
        (let* ((v (unmarshal (marshal (vector x x cycle) ctx)))
               (y (vector-ref v 2)))
          (check (eq? (vector-ref v 0) (vector-ref v 1)) => #f)
          (check (eq? (vector-ref y 0) y) => #t))))
    (test-case "cyclic lists"
      (let (x [1 . #f])
        (check-marshal-unmarshal x)
	(set-cdr! x x)
        (check-marshal-unmarshal x)
	(set-cdr! x [2 . x])
        (check-marshal-unmarshal x)
	(set-cdr! x [x . x])
        (check-marshal-unmarshal x))
      (let ((x [1 . #f])
	    (y [#f . #f]))
	(set-cdr! x x)
	(set-cdr! y y)
	(set-car! y x)
	(check-marshal-unmarshal x)))
    (test-case "vectors"
      (check-marshal-unmarshal '#(1 2 3))
      (let (x (vector 1 2 3))
        (vector-set! x 0 x)
        (check-marshal-unmarshal x))
      (check-marshal-unmarshal (values 1 2 3))
      (check-marshal-unmarshal '#u8(1 2 3))
      (check-marshal-unmarshal '#s8(1 2 3))
      (check-marshal-unmarshal '#u16(1 2 3))
      (check-marshal-unmarshal '#s16(1 2 3))
      (check-marshal-unmarshal '#u32(1 2 3))
      (check-marshal-unmarshal '#s32(1 2 3))
      (check-marshal-unmarshal '#u64(1 2 3))
      (check-marshal-unmarshal '#s64(1 2 3))
      (check-marshal-unmarshal '#f32(1. 2. 3.))
      (check-marshal-unmarshal '#f64(1. 2. 3.)))
    (test-case "objects"
      (let ()
	(def b (B x: 2))
	(def a (A b: b))
	(let (obj (unmarshal (marshal a)))
	  (check obj ? A?)
	  (check (A-b obj) ? B?)
	  (check (B-x (A-b obj)) => 2))))
    (test-case "cyclic objects"
      (let ()
	(def c (A b: #f))
	(set! (A-b c) c)
	(let (obj (unmarshal (marshal c)))
	  (check obj ? A?)
	  (check (A-b obj) => obj))))
    (test-case "interfaces"
      (def x (C (A b: 1)))
      (let (obj (unmarshal (marshal x)))
	(check obj ? C?)
	(check (C-foo! obj) => 1)))
    (test-case "hashes"
      (let (obj (unmarshal (marshal (hash (a 1) (b 2)))))
	(check obj ? HashTable?)
	(check (hash-length obj) => 2)
	(check (hash-ref obj 'a) => 1)
	(check (hash-ref obj 'b) => 2)))
    (test-case "table interfaces and storage classes"
      (def (check-table ht key)
        (hash-put! ht key 42)
        (let (copy (unmarshal (marshal ht)))
          (check (eq? (class-of copy) (class-of ht)) => #t)
          (check (eq? (class-of (&interface-instance-object copy))
                      (class-of (&interface-instance-object ht))) => #t)
          (check (hash-ref copy key) => 42)))
      (check-table (make-hash-table-eq) 'x)
      (check-table (make-hash-table-eq seed: 1) 'x)
      (check-table (make-hash-table-eqv) 1)
      (check-table (make-hash-table-immediate) 1)
      (check-table (make-hash-table-string) "x")
      (check-table (make-hash-table-symbolic) 'x)
      (check-table (make-hash-table test: string=? hash: string-hash) "x")
      (check-table (:> Counts (make-hash-table-string)) "x")
      (check-table (:> Counts (make-hash-table)) "x"))
    (test-case "named tables resolve references before checking values"
      (let (ht (make-hash-table-string))
        (hash-put! ht "self" ht)
        (let (copy (unmarshal (marshal ht)))
          (check (eq? (hash-ref copy "self") copy) => #t)))
      ;; A raw cast can assert an invalid contract. Decoding must verify it.
      (check-exception (unmarshal (marshal (Counts (hash ("x" "bad")))))
                       ContractViolation?)
      (check-exception (unmarshal (marshal (Counts (hash (1 42)))))
                       ContractViolation?))
    (test-case "named tables obey class filters"
      (let (ht (:> Counts (make-hash-table-string)))
        (check-exception
         (marshal ht (marshal-context allow-class: (lambda (k) (not (eq? k Counts::t)))))
         ContractViolation?)
        (check-exception
         (unmarshal (marshal ht)
                    (unmarshal-environment
                     allow-class: (lambda (name)
                                    (not (equal? name (symbol->string (class-type-id Counts::t)))))))
         ContractViolation?)))
    (test-case "dag"
      (let ()
	(def c (A b: #f))
	(set! (A-b c) c)
        (check-exception (marshal c (marshal-context dag: #t))
                         ContractViolation?)
        (let (b (marshal c))
          (check-exception (unmarshal b (unmarshal-environment dag: #t))
                           ContractViolation?))))))

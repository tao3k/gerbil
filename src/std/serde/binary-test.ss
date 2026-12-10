;;; -*- Gerbil -*-
;;; © vyzo
;;; binary serde texts
(import :std/test
        :std/error
	./interface
        ./serialize
	./deserialize
        ./marshal
        ./unmarshal
        ./util
        ./scan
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
      (check-marshal-unmarshal '(1 2 3 . 4)))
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
    (test-case "dag"
      (let ()
	(def c (A b: #f))
	(set! (A-b c) c)
        (check-exception (marshal c (marshal-context dag: #t))
                         ContractViolation?)
        (let (b (marshal c))
          (check-exception (unmarshal b (unmarshal-environment dag: #t))
                           ContractViolation?))))
    (test-case "M20 UTF-8 strings/symbols/keywords, bulk u8vector, typed hashes, bignums, and bounds"
      ;; Non-ASCII UTF-8 strings, symbols, keywords, and multi-value streams
      (let ((payload (list "café \u4e2d\u6587 😀 résumé"
                           (string->symbol "λ-\u4e2d\u6587")
                           (string->keyword "ключ-😀")
                           "trailing-ascii")))
        (check-marshal-unmarshal payload))
      ;; Bulk u8vector roundtrip (empty, small, large 8KB) + truncated u8vector raises PrematureEndOfInput
      (check-marshal-unmarshal '#u8())
      (let ((big (make-u8vector 8192)))
        (let lp ((i 0))
          (when (fx< i 8192)
            (u8vector-set! big i (fxand (fx* i 31) #xff))
            (lp (fx+ i 1))))
        (check-marshal-unmarshal big))
      (check-exception (unmarshal (subu8vector (marshal (make-u8vector 16 1)) 0 5)) PrematureEndOfInput?)
      ;; >64-bit bignums respect UnmarshalEnv.max-integer-bits
      (check-marshal-unmarshal (expt 2 200))
      (check-marshal-unmarshal (- (expt 2 200)))
      ;; All hash table variants deserialize cleanly (including repeated same-class hashes!)
      (for-each
       (lambda (ht)
         (let ((res (unmarshal (marshal (list ht ht)))))
           (check (length res) => 2)
           (check (hash-length (car res)) => (hash-length ht))))
       (list (hash-eq (a 1) (b 2))
             (hash-eqv (1 'x) (2 'y))
             (let ((h (make-hash-table-eq))) (hash-put! h 'k "v") h)
             (let ((h (make-hash-table-string))) (hash-put! h "café" 42) h)
             (let ((h (make-hash-table-symbolic))) (hash-put! h 'sym 99) h)
             (let ((h (make-hash-table-immediate))) (hash-put! h 7 'ok) h)))
      ;; Zero denominator ratnum rejected, max-depth & max-elements enforced on lists
      (check-exception (unmarshal (u8vector 59 16 1 16 0)) ParseError?)
      (let ((long-list (make-list 32 1)))
        (check-exception
         (unmarshal (marshal long-list) (unmarshal-environment max-element: 10))
         ContractViolation?))
      (let ((deep (let lp ((n 40) (acc 0)) (if (fx= n 0) acc (lp (fx- n 1) (box acc))))))
        (check-exception
         (unmarshal (marshal deep) (unmarshal-environment max-depth: 16))
         ContractViolation?))
      ;; M21: load-class on unbound interned symbol string must raise ContractViolation (never C SIGSEGV)
      (check-exception (load-class "gerbil-m21-nonexistent-global-class-id") ContractViolation?)
      ;; M26: preserve specialized hash table types, chained/cyclic anchors, incremental vector cap
      (let* ((sh (make-hash-table-string))
             (_ (hash-put! sh "k" 7))
             (rt-sh (unmarshal (marshal sh)))
             (symh (make-hash-table-symbolic))
             (_ (hash-put! symh 's 9))
             (rt-symh (unmarshal (marshal symh)))
             (immh (make-hash-table-immediate))
             (_ (hash-put! immh 3 'v))
             (rt-immh (unmarshal (marshal immh))))
        (check (##type-id (class-of (&interface-instance-object rt-sh))) => 'string-hash-table::t)
        (check (##type-id (class-of (&interface-instance-object rt-symh))) => 'symbol-hash-table::t)
        (check (##type-id (class-of (&interface-instance-object rt-immh))) => 'immediate-hash-table::t))
      ;; Chained anchor cycle: #0=#1=#0# must raise ContractViolation without leaking Anchor
      (check-exception (unmarshal (u8vector 0 0 0 1 1 0)) ContractViolation?)
      ;; Chained anchor with cyclic container: #0=#1=#(#0#) resolves both anchors to the vector
      (let ((v (unmarshal (u8vector 0 0 0 1 40 1 1 0))))
        (check (vector? v) => #t)
        (check (eq? (vector-ref v 0) v) => #t))
      ;; u64vector & f64vector large (>64) incremental growth roundtrip
      (let ((u64 (make-u64vector 200))
            (f64 (make-f64vector 200)))
        (let lp ((i 0))
          (when (fx< i 200)
            (u64vector-set! u64 i (* i 1000000007))
            (f64vector-set! f64 i (+ i 0.25))
            (lp (fx+ i 1))))
        (check-marshal-unmarshal u64)
        (check-marshal-unmarshal f64))
      ;; M21: scan-object! on long shared list completes linearly via O(1) active cycle table
      (let* ((leaf (cons 'a 'b))
             (xs (make-list 10000 leaf))
             (ctx (ScanContext #t #t #f)))
        (scan-object! xs ctx)
        (check (fx>= (hash-length (ScanContext-scanned ctx)) 10001) => #t))
      ;; M24: 65-element list byte-count (no 2^N overflow), improper list tail, shared tail, load-class guard
      (let ((long-list (iota 80)))
        (check (unmarshal (marshal long-list)) => long-list))
      (let ((nested-improper (list (cons 1 (cons 2 3)) 'after)))
        (check (unmarshal (marshal nested-improper)) => nested-improper))
      (let* ((shared-tail (list 10 20 30))
             (pair-lists (list (cons 1 shared-tail) (cons 2 shared-tail)))
             (rt (unmarshal (marshal pair-lists))))
        (check rt => '((1 10 20 30) (2 10 20 30)))
        (check (eq? (cdar rt) (cdadr rt)) => #t))
      (check-exception (load-class "../../evil#foo::t") ContractViolation?)
      (check-exception (load-class "/abs/path#foo::t") ContractViolation?)
      (check-exception (load-class "bad\x00;mod#foo::t") ContractViolation?))))

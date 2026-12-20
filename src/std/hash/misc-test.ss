;;; -*- Gerbil -*-
;;; © fare
;;; :std/hash/misc test

(import ./misc
        :std/test)

(export hash-test)

(definstance Counts (Table :string :fixnum))
(definstance Totals (Table :string :fixnum))
(definstance Names (Table :fixnum :string))

(def (unexpected-miss)
  (error "unexpected table miss"))

(def hash-test
  (test-suite "test :std/hash/misc"
    (test-case "table equality requires the same concrete class"
      (def counts (:> Counts (make-hash-table-string)))
      (def totals (:> Totals (make-hash-table-string)))
      (def names (:> Names (make-hash-table)))
      (check (hash=? counts totals) => #f)
      (hash-put! counts "a" 1)
      (hash-put! totals "a" 1)
      (hash-put! names 1 "a")
      (check (hash=? counts names) => #f)
      (check (hash=? names counts) => #f)
      (check (hash=? counts totals) => #f)
      (check (equal-hash? (hash ("a" 1)) counts) => #f)
      (check (hash=? counts (hash-copy counts)) => #t))

    (test-case "lookups and updates preserve named table contracts"
      (def h (:> Counts (make-hash-table-string)))
      (check (hash-ref/else h "a" (lambda () 'absent)) => 'absent)
      (check (hash-empty? h) => #t)
      (check (hash-ensure-ref h "a" (lambda () 3)) => 3)
      (check (let-hash h .$a) => 3)
      (check (hash-ensure-modify! h "a" unexpected-miss 1+) => 4)
      (check-exception (hash-ensure-ref h "b" (lambda () 'wrong)) contract-violation-error?)
      (check-exception (hash-ensure-modify! h "a" unexpected-miss number->string) contract-violation-error?)
      (check (hash->list h) => '(("a" . 4)))
      (check (values->list (hash-ensure-removed! h "a")) => '(4 #t)))

    (test-case "subsets and merges preserve the source instance"
      (def h (:> Counts (make-hash-table-string)))
      (hash-put! h "a" 1)
      (hash-put! h "b" 2)
      (def (keep k v) (odd? v))
      (def dest (:> Counts (make-hash-table-string)))
      (check (Counts? (hash-filter h keep)) => #t)
      (check (Counts? (hash-remove h keep)) => #t)
      (check (Counts? (hash-remove-value h 2)) => #t)
      (check (Counts? (hash-restrict-keys h '("a"))) => #t)
      (check (hash-filter h keep dest) => dest :: eq?)
      (check (hash->list dest) => '(("a" . 1)))
      (hash-put! dest "a" 3)
      (def merged (hash-merge/override h dest))
      (check (Counts? merged) => #t)
      (check (hash-ref merged "a") => 3)
      (check (hash-ref h "a") => 1))

    (test-case "locked traversal writes to an independently locked destination"
      (def h (:> Counts (make-hash-table-string lock: (make-mutex))))
      (hash-put! h "a" 1)
      (def copy (:> Counts (make-hash-table-string lock: (make-mutex))))
      (check (hash-filter h (lambda (k v) #t) copy) => copy :: eq?)
      (check (Counts? copy) => #t)
      (check (hash=? h copy) => #t)
      (hash-put! copy "a" 2)
      (check (hash-ref (hash-merge/override h copy) "a") => 2)
      (check (hash-ref h "a") => 1))

    (test-case "type-changing operations select a general or explicit destination"
      (def h (:> Counts (make-hash-table-string)))
      (def names (:> Names (make-hash-table)))
      (hash-put! h "a" 1)
      (def inverted (invert-hash h))
      (check (HashTable? inverted) => #t)
      (check (hash-ref inverted 1) => "a")
      (check (invert-hash h to: names) => names :: eq?)
      (check (hash-ref names 1) => "a")
      (check (hash-ref (invert-hash/fold h) 1) => '("a"))
      (check (hash-ref (hash-value-map h number->string) "a") => "1")
      (check (hash-key-value-map (lambda (k v) (cons (1+ v) k)) h names) => names :: eq?)
      (check (hash-ref names 2) => "a")
      (def incremented (:> Counts (make-hash-table-string)))
      (check (hash-value-map h 1+ to: incremented) => incremented :: eq?)
      (check (hash-ref incremented "a") => 2)
      (check-exception ((car [hash-value-map]) h number->string to: h)
                       contract-violation-error?))

    (test-case "vector inversion groups indices by the projected key"
      (def counts (:> Counts (make-hash-table-string)))
      (check (invert-hash<-vector/fold #(1 2 1 1) key: number->string
                                      nil: 0 cons: + to: counts)
             => counts :: eq?)
      (check (hash->list/sort counts string<?) => '(("1" . 5) ("2" . 1))))

    (test-case "hash-empty?"
      (check (hash-empty? (hash (1 "a") (2 "b") (3 "c"))) => #f)
      (check (hash-empty? (hash (a 1))) => #f)
      (check (hash-empty? (hash)) => #t))
    (test-case "hash->list/sort"
      (check (hash->list/sort (hash (3 "c") (1 "a") (5 "e") (4 "d") (2 "b")) <)
             => '((1 . "a") (2 . "b") (3 . "c") (4 . "d") (5 . "e"))))
    (test-case "hash-ref/else"
      (def h (hash (a 1) (b 2)))
      (check (hash-ref/else h 'a unexpected-miss) => 1)
      (check (hash-ref/else h 'b unexpected-miss) => 2)
      (check (hash-ref/else h 'c (lambda () 3)) => 3)
      (check (hash-ref/else h 'c (lambda () 5)) => 5))
    (test-case "hash-ensure-ref"
      (def h (hash (a 1) (b 2)))
      (check (hash-ensure-ref h 'a unexpected-miss) => 1)
      (check (hash-ensure-ref h 'b unexpected-miss) => 2)
      (check (hash-ensure-ref h 'c (lambda () 3)) => 3)
      (check (hash-ensure-ref h 'c (lambda () 5)) => 3))
    (test-case "invert-hash"
      (def h (hash ("a" 1) ("b" 2) ("c" 3)))
      (check (hash->list/sort (invert-hash h) <)
             => '((1 . "a") (2 . "b") (3 . "c")))
      (check (invert-hash (hash (4 "d") (33 "c")) to: h) => h :: equal-hash?)
      (check (hash->list/sort h string<?)
             => '(("a" . 1) ("b" . 2) ("c" . 33) ("d" . 4))))
    (test-case "invert-hash/fold"
      (def h (hash (1 "a") (2 "b") (3 "c") (4 "a") (5 "d") (6 "b") (7 "a")))
      (check (hash->list/sort (invert-hash/fold h cons: + nil: 0) string<?)
             => '(("a" . 12) ("b" . 8) ("c" . 3) ("d" . 5))))
    (test-case "invert-hash<-vector"
      (def h (hash ("a" 1) ("b" 2) ("c" 3)))
      (check (hash->list/sort (invert-hash<-vector #("h" "e" "l" "l" "o")) string<?)
             => '(("e" . 1) ("h" . 0) ("l" . 3) ("o" . 4))))
    (test-case "invert-hash<-vector/fold"
      (check (hash->list/sort
              (invert-hash<-vector/fold #("h" "e" "l" "l" "o") cons: + nil: 0)
              string<?)
             => '(("e" . 1) ("h" . 0) ("l" . 5) ("o" . 4))))
    (test-case "hash-restrict-keys"
      (def h (hash ("a" 1) ("b" 2) ("c" 3) ("d" 4) ("e" 5)))
      (check (hash-restrict-keys h '()) => (hash) :: equal-hash?)
      (check (hash-restrict-keys h '("a" "c" "e")) => (hash ("a" 1) ("c" 3) ("e" 5)) :: equal-hash?)
      (check (hash-restrict-keys h '("a" "b" "c" "d" "e")) => h :: equal-hash?))
    (test-case "hash-value-map"
      (def h (hash ("a" 1) ("b" 2) ("c" 3) ("d" 4) ("e" 5)))
      (check (hash-value-map h (lambda (x) (* x 2)))
             => (hash ("a" 2) ("b" 4) ("c" 6) ("d" 8) ("e" 10)) :: equal-hash?))
    (test-case "hash-key-value-map"
      (def h (hash ("a" 1) ("b" 2) ("c" 3) ("d" 4) ("e" 5) ("f" 6)))
      (check (hash-key-value-map (lambda (k v) (and (even? v) (cons (/ v 2) (string-append k k)))) h)
             => (hash (1 "bb") (2 "dd") (3 "ff")) :: equal-hash?))
    (test-case "hash-filter"
      (def h (hash ("a" 1) ("b" 2) ("c" 3) ("d" 4) ("e" 5)))
      (check (hash-filter h (lambda (k v) (odd? v)))
             => (hash ("a" 1) ("c" 3) ("e" 5)) :: equal-hash?))
    (test-case "hash-remove"
      (def h (hash ("a" 1) ("b" 2) ("c" 3) ("d" 4) ("e" 5)))
      (check (hash-remove h (lambda (k v) (odd? v)))
             => (hash ("b" 2) ("d" 4)) :: equal-hash?))
    (test-case "hash-remove-value"
      (def h (hash ("a" 1) ("b" 2) ("c" 3) ("d" 4) ("e" 5)))
      (check (hash-remove-value h 3)
             => (hash ("a" 1) ("b" 2) ("d" 4) ("e" 5)) :: equal-hash?))
    (test-case "hash-ensure-removed!"
      (def h (hash ("a" 1) ("b" 2) ("c" 3) ("d" 4) ("e" 5)))
      (check (values->list (hash-ensure-removed! h "d")) => '(4 #t))
      (check (values->list (hash-ensure-removed! h "e")) => '(5 #t))
      (check (values->list (hash-ensure-removed! h "e")) => '(#f #f))
      (check (values->list (hash-ensure-removed! h "f")) => '(#f #f))
      (check h => (hash ("a" 1) ("b" 2) ("c" 3)) :: equal-hash?))
    (test-case "hash-merge/override"
      (check (hash-merge/override
              (hash (1 11) (2 12) (3 13) (4 14) (5 15) (6 16) (7 17))
              (hash (0 20) (2 22) (4 24) (6 26) (8 28))
              (hash (3 33) (6 36) (9 39)))
             => (hash (0 20) (1 11) (2 22) (3 33) (4 24) (5 15) (6 36) (7 17) (8 28) (9 39))
             :: equal-hash?))
    (test-case "hash-merge/override!"
      (def h (hash (1 11) (2 12) (3 13) (4 14) (5 15) (6 16) (7 17)))
      (check (hash-merge/override!
              h
              (hash (0 20) (2 22) (4 24) (6 26) (8 28))
              (hash (3 33) (6 36) (9 39)))
             => h :: equal-hash?)
      (check h => (hash (0 20) (1 11) (2 22) (3 33) (4 24) (5 15) (6 36) (7 17) (8 28) (9 39))
             :: equal-hash?))
    (test-case "hash-get-set!, hash-ref-set!"
      (def h (hash (1 11) (2 12) (3 13)))
      (check (hash-get h 2) => 12)
      (hash-get-set! h 2 22)
      (check (hash-get h 2) => 22)
      (hash-ref-set! h 2 32)
      (check (hash-get h 2) => 32)
      (hash-ref-set! h 2 5 42)
      (check (hash-get h 2) => 42)
      (hash-get-set! h 2 "b")
      (check (hash-get h 2) => "b")
      (set! (hash-get h 2) "B")
      (check (hash-get h 2) => "B")
      (hash-ref-set! h "a" 1)
      (check (hash-get h "a") => 1)
      (set! (hash-ref h "b") 2)
      (check (hash-get h "b") => 2)
      (defrules post-increment! () ((p x) (p x 1)) ((_ x y ...) (begin0 x (set! x (+ x y ...)))))
      (check (post-increment! (hash-ref h "a") 10) => 1)
      (check (post-increment! (hash-ref h "a" 0)) => 11)
      (check (post-increment! (hash-ref h "c" 0)) => 0)
      (check (post-increment! (hash-ref h "c" 0)) => 1))))

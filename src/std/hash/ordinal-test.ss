;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Unit tests for `:std/hash/ordinal` (Model 74: compact_scc_ordinal_merkle_graph.qnt)

(import :std/error
        :std/test
        :std/hash/ordinal)

(export ordinal-test)

(def ordinal-test
  (test-suite "std/hash/ordinal: flat u32vector OrdinalIndex and PatchedIndex"

    (test-case "OrdinalIndex bijection, compact storage, duplicate rejection, and non-symbol fallback"
      (let* ((empty (make-ordinal-index '()))
             (syms (let lp ((i 0) (acc '()))
                     (if (fx= i 500)
                       (reverse acc)
                       (lp (fx1+ i) (cons (string->symbol (string-append "k-" (number->string i))) acc)))))
             (idx (make-ordinal-index syms)))
        (check (ordinal-index-size empty) => 0)
        (check (ordinal-index-ref empty 'missing 'nope) => 'nope)
        (check (ordinal-index-size idx) => 500)
        (check (ordinal-index-compact? idx) => #t)
        (let lp ((i 0) (rest syms))
          (unless (null? rest)
            (let ((k (car rest)))
              (check (ordinal-index-ref idx k) => i)
              (check (ordinal-index-key-at idx i) => k))
            (lp (fx1+ i) (cdr rest))))
        (check (ordinal-index-ref idx 'not-present #f) => #f)
        (check (ordinal-index-ref idx "non-symbol-query" 'miss) => 'miss)
        ;; Duplicate keys must fail closed
        (check-exception (make-ordinal-index '(a b a)) ContractViolation?)
        ;; Non-symbol keys fall back cleanly while preserving exact bijection
        (let ((sidx (make-ordinal-index '("alpha" "beta" "gamma"))))
          (check (ordinal-index-compact? sidx) => #f)
          (check (ordinal-index-ref sidx "alpha") => 0)
          (check (ordinal-index-ref sidx "beta") => 1)
          (check (ordinal-index-ref sidx "gamma") => 2)
          (check (ordinal-index-ref sidx "delta" -1) => -1)
          (check-exception (make-ordinal-index '("x" "y" "x")) ContractViolation?))))

    (test-case "PatchedIndex persistent fork isolates mutations and retirements from immutable base"
      (let* ((base (make-ordinal-index '(a b c d)))
             (p0 (make-patched-index base))
             (p1 (patched-index-fork p0))
             (p2 (patched-index-fork p1)))
        (check (patched-index-ref p0 'a) => 0)
        (check (patched-index-ref p0 'd) => 3)
        (check (patched-index-overridden? p0 'a) => #f)
        ;; Mutate p1 -> p0 and p2 remain unaffected
        (patched-index-set! p1 'b 99)
        (patched-index-set! p1 'e 42)
        (patched-index-retire! p1 'c)
        (check (patched-index-ref p1 'b) => 99)
        (check (patched-index-ref p1 'e) => 42)
        (check (patched-index-ref p1 'c 'gone) => 'gone)
        (check (patched-index-overridden? p1 'b) => #t)
        (check (patched-index-overridden? p1 'c) => #t)
        ;; Cold base & sibling fork p2 stay pristine
        (check (ordinal-index-ref base 'b) => 1)
        (check (ordinal-index-ref base 'c) => 2)
        (check (patched-index-ref p0 'b) => 1)
        (check (patched-index-ref p0 'c) => 2)
        (check (patched-index-ref p0 'e 'absent) => 'absent)
        (check (patched-index-ref p2 'b) => 1)
        (check (patched-index-ref p2 'c) => 2)
        ;; Forking an already-edited p1 inherits edits and isolates further changes
        (let ((p3 (patched-index-fork p1)))
          (patched-index-set! p3 'b 777)
          (check (patched-index-ref p3 'b) => 777)
          (check (patched-index-ref p3 'c 'gone) => 'gone)
          (check (patched-index-ref p1 'b) => 99))))))

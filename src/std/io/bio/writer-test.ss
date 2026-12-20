;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Buffered writer growth tests
(import :std/iter
        :std/test
        ../interface
        ./api)
(export writer-test)

(def (check-utf8-growth (input : :string)
                        (chars? : :boolean))
  => :void
  ;; Supply the buffer directly so initial capacity is exactly four bytes.
  (let* ((writer (open-buffered-writer (make-u8vector 4)))
         (expected (string->utf8 input)))
    (if chars?
      (for (char (string->list input))
        (check (BufferedWriter-write-char-utf8 writer char) =>
               (u8vector-length (string->utf8 (string char)))))
      (check (BufferedWriter-write-string-utf8 writer input) =>
             (u8vector-length expected)))
    (check (get-memory-output-u8vector writer) => expected)
    (void)))

(def (check-integer-growth (write!   : :procedure)
                           (expected : :u8vector))
  => :void
  ;; Exercise exact fits and a drain at every byte of the integer encoding.
  (for (prefix-length (in-range 9))
    (let* ((writer (open-buffered-writer (make-u8vector 8)))
           (prefix (make-u8vector prefix-length 42)))
      (BufferedWriter-write writer prefix)
      (check (write! writer) => (u8vector-length expected))
      (check (get-memory-output-u8vector writer) =>
             (u8vector-append prefix expected)))))

(def writer-test
  (test-suite "buffered writer growth"
    (test-case "fixed-width integers preserve prefixes across buffer growth"
      (check-integer-growth (cut BufferedWriter-write-u16 <> #x1234)
                            #u8(18 52))
      (check-integer-growth (cut BufferedWriter-write-u64 <> #x0123456789abcdef)
                            #u8(1 35 69 103 137 171 205 239)))

    (test-case "variable-width integers preserve partial encodings across growth"
      (check-integer-growth (cut BufferedWriter-write-varuint <> 128)
                            #u8(128 1))
      (check-integer-growth (cut BufferedWriter-write-varuint <> 16384)
                            #u8(128 128 1))
      (check-integer-growth (cut BufferedWriter-write-varuint <> #xffffffffffffffff)
                            #u8(255 255 255 255 255 255 255 255 255 1)))

    (test-case "each UTF-8 width grows with a preserved prefix"
      ;; Each nonempty ASCII prefix leaves one byte too few for the next char.
      (for (input '("abcdZ!" "abc\u00a2!" "ab\u20ac!" "a\U0001f600!"))
        (check-utf8-growth input #f)
        (check-utf8-growth input #t)))

    (test-case "repeated growth with mixed UTF-8 widths"
      (let* ((chars "a\u00a2\u20ac\U0001f600")
             (input (list->string
                     (for/collect (i (in-range 4096))
                       (string-ref chars (modulo i 4))))))
        (check-utf8-growth input #f)
        (check-utf8-growth input #t)))))

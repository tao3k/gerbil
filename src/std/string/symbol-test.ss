;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/string/symbol
        :std/test)
(export symbol-test)

(def symbol-test
  (test-suite "test :std/string/symbol"
    (test-case "compare-symbolic"
      (def less? (compare-symbolic symbol->string string<?))
      (check (less? 'a 'b) => #t)
      (check (less? 'b 'a) => #f)
      (check ((compare-symbolic keyword->string string<=?) a: a:) => #t))
    (test-case "compare-symbolic uses the current conversion"
      (def key (box "a"))
      (def less? (compare-symbolic unbox string<?))
      (def other (box "b"))
      (check (less? key other) => #t)
      (set-box! key "c")
      (check (less? key other) => #f))
    (test-case "symbol<=?"
      (check (symbol<=? 'a 'b) => #t)
      (check (symbol<=? 'a 'a) => #t)
      (check (symbol<=? 'b 'a) => #f))
    (test-case "keyword<=?"
      (check (keyword<=? a: b:) => #t)
      (check (keyword<=? a: a:) => #t)
      (check (keyword<=? b: a:) => #f))))

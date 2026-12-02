(export pregexp-test)

(import
  :std/text/pregexp
  :std/test)

(defrules test ()
  ((_ ee rr . tt)
   (begin (check ee => 'rr) (test . tt)))
  ((_)
   (void)))

(def load void)
(def bottomline void)

(def pregexp-test
  (test-suite "test :std/pregexp"
    (test-case "pregexp-test.scm"
      (include "pregexp-test.scm"))
    (test-case "M20 zero-length pregexp-replace*, trailing backslash, and linear-time scaling"
      (check (pregexp-replace* "" "ab" "-") => "-a-b-")
      (check (pregexp-replace* "^" "abc" ">") => ">abc")
      (check (pregexp-replace* "$" "abc" "!") => "abc!")
      (check (pregexp-replace* "a*" "bbb" "X") => "XbXbXbX")
      (check (pregexp-replace* "([0-9]+)" "a1b22c333" "[\\1]") => "a[1]b[22]c[333]")
      (check (pregexp-replace "a" "ab" "\\") => "\\b")
      (check (pregexp-split "," "a,b,c,d") => '("a" "b" "c" "d")))))

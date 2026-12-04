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
      (check (pregexp-split "," "a,b,c,d") => '("a" "b" "c" "d")))
    (test-case "M23: OOB parser guards, { ,q }/bignum bounds, nullable *?, split $, ^ O(1), and ReDoS memo"
      ;; 1. Truncated/malformed patterns must raise cleanly (no unchecked ##string-ref OOB)
      (for-each
        (lambda (bad)
          (check-exception (pregexp bad) Error?))
        '("(?#" "\\" "(?" "(?a" "[\\" "[a-" "(?<" "a{99999999999999999999999999}"))
      ;; 2. Bounds check on start/end
      (check-exception (pregexp-match-positions "a" "abc" 0 10) Error?)
      (check-exception (pregexp-match-positions "a" "abc" -1 2) Error?)
      ;; 3. {,q} repetition quantifier
      (check (pregexp-match "^a{,2}$" "") => '(""))
      (check (pregexp-match "^a{,2}$" "aa") => '("aa"))
      (check (pregexp-match "^a{,2}$" "aaa") => #f)
      ;; 4. pregexp-split trailing zero-width match & non-greedy nullable quantifier
      (check (pregexp-split "$" "ab") => '("ab"))
      (check (pregexp-match "(a*)*?b" "aaab") => '("aaab" "aaa"))
      ;; 5. Anchored ^ O(1) short-circuit on long non-matching input
      (let ((t0 (##current-time-point))
            (res (pregexp-match "^z" (make-string 50000 #\a))))
        (check res => #f)
        (check (< (- (##current-time-point) t0) 0.25) => #t))
      ;; 6. ReDoS failure memoization defeats exponential backtracking
      (let ((t0 (##current-time-point))
            (res (pregexp-match "(a+)+$" (string-append (make-string 28 #\a) "!"))))
        (check res => #f)
        (check (< (- (##current-time-point) t0) 0.5) => #t))
      ;; 7. M27: unmatched ')', empty match at end in replace*, bounded & backref ReDoS cap
      (check-exception (pregexp "abc)def") true)
      (check (pregexp-replace* "a*" "bb" "x") => "xbxbx")
      (check (pregexp-match "(?i:a)b" "Ab") => '("Ab"))
      (check (pregexp-match "(?:(?i:a)x|ab)" "AB") => #f)
      (let ((res (pregexp-match "(a{1,2}){12}$" (string-append (make-string 20 #\a) "!"))))
        (check res => #f)))))

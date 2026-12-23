;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; std/net/waf/libinjection tests: each expectation is what libinjection-go v0.3.3 gives
(import :std/error
        :std/test
        :std/encoding/hex
        :std/net/waf/libinjection)
(export libinjection-test)

;; an octet string from its hex
(def (octets hex)
  (let* ((v (hex-decode hex)) (n (u8vector-length v)) (s (make-string n)))
    (let loop ((i 0))
      (when (fx< i n)
        (string-set! s i (integer->char (u8vector-ref v i)))
        (loop (fx1+ i))))
    s))

(def libinjection-test
  (test-suite "test :std/net/waf/libinjection"
    (test-case "SQL injection and its fingerprint"
      (check (sqli? "1' or '1'='1") => "s&sos")
      (check (sqli? "1 union select 1,2,3--") => "1UE1c")
      (check (sqli? "' OR 1=1 --") => "s&1c")
      (check (sqli? "admin'--") => "sc")
      (check (sqli? "1;drop table users") => "1;Tnn")
      (check (sqli? "$$x$$ or 1=1") => "s&1")
      (check (sqli? "1.e(1) or 1") => "1)&1")
      (check (sqli? "1 or sleep(5)#") => "1&f(1")
      (check (sqli? "sp_password' --") => "sc")
      (check (sqli? "x'41' or 1=1") => "1&1")
      (check (sqli? "q'[x]' or 1=1--") => "s&1c"))

    (test-case "evil: MySQL's /*! and { ``"
      (check (sqli? "/*!union*/ select") => "X")
      (check (sqli? "{`` .id}") => "X"))

    (test-case "no SQL injection"
      (check (sqli? "hello world") => #f)
      (check (sqli? "") => #f)
      (check (sqli? (octets "00")) => #f)
      (check (sqli? (octets "a0ff")) => #f))

    (test-case "Go's upper case: a long s (U+017F) is an S"
      (check (sqli? (octets "c5bf656c65637420312066726f6d207820776865726520313d31")) => "E1knk")
      (check (sqli? (octets "3120c5bf656c656374")) => #f))

    (test-case "q'...' with a delimiter from 80 up looks for its UTF-8"
      (check (sqli? (octets "7127e978c3a92720756e696f6e2073656c6563742031")) => #f))

    (test-case "cross-site scripts"
      (check (xss? "<script>alert(1)</script>") => #t)
      (check (xss? "<img src=x onerror=alert(1)>") => #t)
      (check (xss? "<a href='javascript:alert(1)'>") => #t)
      (check (xss? "<a href=\"&#x6a;avascript:x\">") => #t)
      (check (xss? "onload=alert(1)") => #t)
      (check (xss? "\" onfocus=alert(1) x=\"") => #t)
      (check (xss? "<!--[if IE]>") => #t)
      (check (xss? "<svgfoo>") => #t)
      (check (xss? "<!DOCTYPE html>") => #t)
      (check (xss? (octets "3c736372006970743e")) => #t)
      (check (xss? "<p style=x>") => #t))

    (test-case "no cross-site script"
      (check (xss? "<b>bold</b>") => #f)
      (check (xss? "<% import %>") => #f)
      (check (xss? "a < b and c > d") => #f)
      (check (xss? "") => #f)
      (check (xss? (octets "00")) => #f)
      (check (xss? (octets "a0ff")) => #f))

    (test-case "a string with a character above 255 is no octet string"
      (check-exception (sqli? "1 union select \x3b1;") ContractViolation?)
      (check-exception (xss? "<scr\x12b;pt>") ContractViolation?))))

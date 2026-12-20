(import :std/test
        :std/error
        ./uri)

(export uri-test)

(defrule (check-%-encode-decode uri ...)
  (begin
    (check (uri-decode (uri-encode uri)) => uri) ...))

(def uri-test
  (test-suite "URI strings encoding and decoding tests"
    (test-case "Percent encode-decode"
      (check-%-encode-decode "café" "ሴ" "100% pur & dur"))

    (test-case "Custom encoding tables"
      (let ((encode (make-uri-encoding-table "ab" '((#\space . #\+))))
            (decode (make-uri-encoding-table "" '((#\+ . #\space)))))
        (check (uri-encode "a b+" encode) => "a+b%2B")
        (check (uri-decode "a+b%2B" decode) => "a b+"))
      (check-exception (make-uri-encoding-table "" '((#\x . "y")))
                       contract-violation-error?))

    (test-case "Substitutions check only the byte being decoded"
      (let (decode (make-vector 256 #f))
        (vector-set! decode (char->integer #\x) (integer->char 256))
        (vector-set! decode (char->integer #\y) 42)
        (vector-set! decode (char->integer #\z) (integer->char #xa9))
        (check (uri-decode "%C3z" decode) => "é")
        (check-exception (uri-decode "x" decode) ContractViolation?)
        (check-exception (uri-decode "y" decode) ContractViolation?)))

    (test-case "Reserved characters and case"
      (check (uri-decode "%00%0A%41%7a") => (string (integer->char 0) #\newline #\A #\z))
      (check (uri-encode "100% pur & dur") => "100%25%20pur%20%26%20dur")
      (check (uri-decode "Caf%c3%a9") => "Café")
      (check (uri-decode "caf%C3%a9") => "café")
      (check (uri-decode "caf%c3%A9") => "café"))

    (test-case "Mixed strides at the end of the input"
      (check (uri-decode "") => "")
      (check (uri-decode "abc%41%42c%43") => "abcABcC")
      (let (decode (make-uri-encoding-table "" '((#\+ . #\space))))
        (check (uri-decode "%41+%42+c" decode) => "A B c")
        (check-exception (uri-decode "%41+%4" decode) ContractViolation?)))

    (test-case "Form URL Encoding"
      (check (form-url-encode '(("equation" . "1 + 1 = 2") ("query" . "hello world")))
             => "equation=1+%2B+1+%3D+2&query=hello+world")
      (check (form-url-encode '(("equation" . "1 + 1 = 2") ("query" . "hello world")) #f)
             => "equation=1%20%2B%201%20%3D%202&query=hello%20world")
      (check (form-url-decode "key1=val1&key2=&key3")
             => '(("key1" . "val1") ("key2" . "") ("key3" . #f)))
      (check (form-url-decode "search+engine=gerbil+scheme&v=%2B1")
             => '(("search engine" . "gerbil scheme") ("v" . "+1"))))

    (test-case "Repeated keys preserve flags, empty values and embedded equals"
      (let ((fields '(("k" . #f) ("k" . "") ("k" . "a=b")))
            (encoded "k&k=&k=a%3Db"))
        (check (form-url-encode fields) => encoded)
        (check (form-url-decode encoded) => fields)
        (check (form-url-decode "&&k&k=&&k=a=b&") => fields)))

    (test-case "Malformed URIs"
      (check-exception (uri-decode "bad%2") ContractViolation?)
      (check-exception (uri-decode "bad%") ContractViolation?)
      (check-exception (uri-decode "bad%ZZ") ContractViolation?)
      (check-exception (uri-decode "bad%G0") ContractViolation?)
      (check-exception (uri-decode "bad%1G") ContractViolation?)
      (check-exception (form-url-decode "key=val%ZZ") ContractViolation?))))

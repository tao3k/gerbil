(import :std/test
        :std/error
        :std/sync/barrier
        ./uri)

(export uri-test)

(defrule (check-%-encode-decode uri ...)
  (begin
    (check (uri-decode (uri-encode uri)) => uri) ...))

(def uri-test
  (test-suite "URI strings encoding and decoding tests"
    (test-case "Percent encode-decode"
      (check-%-encode-decode "café" "ሴ" "100% pur & dur"))

    (test-case "Reserved characters and case"
      (check (uri-encode "100% pur & dur") => "100%25%20pur%20%26%20dur")
      (check (uri-decode "Caf%c3%a9") => "Café")
      (check (uri-decode "caf%C3%a9") => "café")
      (check (uri-decode "caf%c3%A9") => "café"))

    (test-case "Form URL Encoding"
      (check (form-url-encode '(("equation" . "1 + 1 = 2") ("query" . "hello world")))
             => "equation=1+%2B+1+%3D+2&query=hello+world")
      (check (form-url-encode '(("equation" . "1 + 1 = 2") ("query" . "hello world")) #f)
             => "equation=1%20%2B%201%20%3D%202&query=hello%20world")
      (check (form-url-decode "key1=val1&key2=&key3")
             => '(("key1" . "val1") ("key2" . "") ("key3" . #f)))
      (check (form-url-decode "search+engine=gerbil+scheme&v=%2B1")
             => '(("search engine" . "gerbil scheme") ("v" . "+1"))))

    (test-case "Malformed URIs"
      (check-exception (uri-decode "bad%2") ContractViolation?)
      (check-exception (uri-decode "bad%") ContractViolation?)
      (check-exception (uri-decode "bad%ZZ") ContractViolation?)
      (check-exception (uri-decode "bad%1G") ContractViolation?)
      (check-exception (form-url-decode "key=val%ZZ") ContractViolation?)
      (check-exception (uri-encode "abc" (make-vector 10 #f)) ContractViolation?)
      (check-exception (uri-decode "abc" (make-vector 10 #f)) ContractViolation?))

    (test-case "ASCII fast-path, UTF-8 form-url-encode, and fresh string copy"
      (check (uri-encode "") => "")
      (check (uri-encode "abcXYZ019-._~") => "abcXYZ019-._~")
      (check (form-url-encode '()) => "")
      (check (form-url-encode '(("flag" . #f) ("caf\x00e9;" . "100% pure")))
             => "flag&caf%C3%A9=100%25+pure")
      (check (form-url-encode '(("flag" . #f) ("caf\x00e9;" . "100% pure")) #f)
             => "flag&caf%C3%A9=100%25%20pure")
      ;; ASCII passthrough uri-decode must return a fresh string independent of input
      (let* ((orig (string-copy "plain-unencoded"))
             (dec  (uri-decode orig)))
        (check dec => "plain-unencoded")
        (string-set! dec 0 #\X)
        (check orig => "plain-unencoded")))

    (test-case "SMP concurrent uri-decode / form-url-decode percent-hex stress"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (w (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (bar (make-barrier (+ w 1)))
             (workers
              (let lp ((i 0) (acc '()))
                (if (fx< i w)
                  (lp (fx+ i 1)
                      (cons (spawn
                             (lambda ()
                               (barrier-post! bar)
                               (barrier-wait! bar)
                               (let iter ((k 0))
                                 (when (fx< k 500)
                                   (unless (string=? (uri-decode "100%25%20Caf%c3%a9%20%26%20%3D%2B%2F")
                                                     "100% Café & =+/")
                                     (error "uri-decode mismatch"))
                                   (unless (equal? (form-url-decode "a=1+%2B+2&b=Caf%C3%A9")
                                                   '(("a" . "1 + 2") ("b" . "Café")))
                                     (error "form-url-decode mismatch"))
                                   (when (fx= (fxand k 63) 0)
                                     (check-exception (uri-decode "bad%ZZ") ContractViolation?))
                                   (iter (fx+ k 1))))
                               'ok))
                            acc))
                  acc))))
        (barrier-post! bar)
        (barrier-wait! bar)
        (for-each (lambda (th) (check (thread-join! th 10.0 'hung) => 'ok)) workers)))
    (test-case "M27: reject invalid URI encoding table inputs"
      (check-exception (make-uri-encoding-table '((256 . #\a))) true)
      (check-exception (uri-decode "abc" (make-vector 10 #f)) true))))

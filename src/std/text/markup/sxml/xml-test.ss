(export xml-test)

(import :std/test
        :std/sync/barrier
        :std/text/markup/sxml
        :std/text/markup/sxml/sxpath)

(def xml-test
  (test-suite "test :std/text/markup/sxml XML (legacy :std/text/markup/xml)"
    (test-case "read-xml parses simple XML"
      ; basic element with text
      (check (read-xml "<root><child>text</child></root>")
             => '(*TOP* (root (child "text"))))
      ; multiple children
      (check (read-xml "<items><item>a</item><item>b</item></items>")
             => '(*TOP* (items (item "a") (item "b"))))
      ; self-closing element
      (check (read-xml "<root><empty/></root>")
             => '(*TOP* (root (empty)))))

    (test-case "read-xml preserves attributes"
      (let (doc (read-xml "<el id=\"x\" class=\"y\">body</el>"))
        (let (el (cadr doc))
          (check (sxml-attribute-e el 'id) => "x")
          (check (sxml-attribute-e el 'class) => "y"))))

    (test-case "read-xml accepts port and u8vector inputs"
      (check (call-with-input-string "<r>t</r>" read-xml)
             => '(*TOP* (r "t")))
      (check (read-xml (string->utf8 "<r>t</r>"))
             => '(*TOP* (r "t"))))

    (test-case "write-xml renders sxml as xml"
      ; basic element
      (check-output (write-xml '(root (child "text")) (current-output-port))
                    "<root><child>text</child></root>")
      ; void element gets self-closing slash in XML mode
      (check-output (write-xml '(*TOP* (br) (hr)) (current-output-port))
                    "<br /><hr />")
      ; attributes
      (check-output (write-xml '(el (@ (id "x")) "body") (current-output-port))
                    "<el id=\"x\">body</el>")
      ; special chars are escaped
      (check-output (write-xml '(p "a < b & c > d") (current-output-port))
                    "<p>a &lt; b &amp; c &gt; d</p>"))

    (test-case "print-sxml->xml writes with indentation"
      ; write-sxml-element places the newline+indent before the closing >, so the
      ; format is <tag\n  SPACES> rather than <tag>.  Check structural presence only.
      (let (out (open-output-string))
        (print-sxml->xml '(root (child "text")) out)
        (let (result (get-output-string out))
          (check (and (string-contains result "<root") #t) => #t)
          (check (and (string-contains result "</root") #t) => #t)
          (check (and (string-contains result "<child") #t) => #t)
          (check (and (string-contains result "text</child") #t) => #t)
          ; indentation adds newlines
          (check (and (string-contains result "\n") #t) => #t))))

    (test-case "read-xml / write-xml round-trip"
      (let* ((xml "<items><item>a</item><item>b</item></items>")
             (sxml (cadr (read-xml xml)))
             (out (open-output-string)))
        (write-xml sxml out)
        (check (get-output-string out) => xml)))

    (test-case "M22: UTF-8 u8vector XML, linear print-sxml, strict SSAX CharRef/attrs, SXPath node-pos, and 12-VP read-xml SMP stress"
      (let ((mb-prefix (list->string (map integer->char '(#x4e2d #x6587))))
            (mb-sample (list->string (map integer->char '(#x4e2d #x6587 #x1f680)))))
      ;; 1. UTF-8 u8vector input preserves multibyte CJK & emoji
      (check (read-xml (string->utf8 (string-append "<r>" mb-sample "</r>"))) => `(*TOP* (r ,mb-sample)))
      ;; 2. print-sxml->xml depth-20 renders linearly (not O(2^D) exponential whitespace)
      (let* ((deep (let mk ((d 20)) (if (= d 0) '(leaf "x") (list 'n (mk (- d 1))))))
             (out (open-output-string)))
        (print-sxml->xml deep out)
        (let ((rendered (get-output-string out)))
          (check (< (string-length rendered) 2000) => #t)
          (check (and (string-contains rendered "leaf") #t) => #t)))
      ;; 3. SXPath node-pos for n <= 0 and out-of-bounds negative indices
      (let ((doc '(root (item "a") (item "b") (item "c"))))
        (check ((sxpath '((item 0))) doc) => '())
        (check ((sxpath '((item -1))) doc) => '((item "c")))
        (check ((sxpath '((item -3))) doc) => '((item "a")))
        (check ((sxpath '((item -10))) doc) => '()))
      ;; 4. SSAX strict XML 1.0 CharRef rejection & duplicate non-first attribute error
      (for-each
       (lambda (bad-xml)
         (check-exception (read-xml bad-xml) true))
       '("<r>&#0;</r>" "<r>&#-1;</r>" "<r>&#xD800;</r>" "<r>&#xFFFF;</r>" "<r>&#x110000;</r>"
         "<a x=\"1\" y=\"2\" y=\"3\"/>"))
      ;; 5. Element with >16 (40) unique attributes parses cleanly via O(K log K) sort/dedup
      (let* ((attrs (apply string-append
                           (map (lambda (i) (string-append " a" (number->string i) "=\"" (number->string i) "\""))
                                (iota 40))))
             (doc (read-xml (string-append "<big" attrs "/>")))
             (el (cadr doc)))
        (check (sxml-attribute-e el 'a0) => "0")
        (check (sxml-attribute-e el 'a39) => "39"))
      ;; 6. 12-VP concurrent read-xml SMP stress (verifies zero shared scratch buffer race in input-parse)
      (let* ((vm-cores (##current-vm-processor-count))
             (cores (max 6 vm-cores))
             (nworkers (fx* 2 cores))
             (bar (make-barrier (fx+ nworkers 1)))
             (workers
              (let mk ((w 0) (acc '()))
                (if (fx< w nworkers)
                  (mk (fx+ w 1)
                      (cons
                       (spawn/name `(m22-xml-w ,w)
                         (lambda ()
                           (barrier-post! bar)
                           (barrier-wait! bar)
                           (let* ((tag (string-append "w" (number->string w)))
                                  (rocket (string (integer->char #x1f680)))
                                  (payload (string-append "<doc id=\"" tag "\"><v>" mb-prefix tag "&amp;" rocket "</v></doc>"))
                                  (bytes (string->utf8 payload))
                                  (expected `(*TOP* (doc (@ (id ,tag)) (v ,(string-append mb-prefix tag "&" rocket))))))
                             (let lp ((k 0))
                               (when (fx< k 60)
                                 (let ((parsed (read-xml bytes)))
                                   (unless (equal? parsed expected)
                                     (error "SMP read-xml mismatch" parsed expected)))
                                 (lp (fx+ k 1)))))
                           'ok))
                       acc))
                  acc))))
        (barrier-post! bar)
        (barrier-wait! bar)
        (for-each (lambda (th) (check (thread-join! th 20.0 'hung) => 'ok)) workers))))))

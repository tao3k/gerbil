;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Regression and 12-thread concurrency tests for markup compaction and Djot slice scanning
(import :std/test
        :std/sync/threads
        :std/text/markup/djot
        (only-in :std/text/markup/html/reader read-html)
        (only-in :std/text/markup/html/writer html->string)
        (only-in :std/text/markup/xml/reader read-xml)
        (only-in :std/text/markup/xml/writer xml->string)
        (only-in :std/text/markup/tal/reader read-tal-template))
(export markup-compaction-test)

(def markup-compaction-test
  (test-suite "markup inlining compaction and Djot zero-allocation range predicates"
    (test-case "Djot ordered list styles cover decimal, Roman, and alphabetic markers"
      (let ((check-styles
             (lambda (src expected-style)
               (let* ((doc (string->djot src))
                      (kids (djot-container-children doc)))
                 (check (pair? kids) => #t)
                 (check (djot-ordered-list? (car kids)) => #t)
                 (check (djot-ordered-list-style (car kids)) => expected-style)))))
        (check-styles "1. one\n2. two\n" "1.")
        (check-styles "1) one\n2) two\n" "1)")
        (check-styles "(1) one\n(2) two\n" "(1)")
        (check-styles "i. one\nii. two\n" "i.")
        (check-styles "I) one\nII) two\n" "I)")
        (check-styles "(iv) four\n(v) five\n" "(i)")
        (check-styles "(IV) four\n(V) five\n" "(I)")
        (check-styles "M. thousand\n" "I.")
        (check-styles "m) thousand\n" "i)")
        (check-styles "a. alpha\nb. beta\n" "a.")
        (check-styles "A) alpha\nB) beta\n" "A)")
        (check-styles "(z) last\n" "(a)")
        (check-styles "(Z) last\n" "(A)")
        ;; Mixed-case Roman numerals are not valid ordered markers
        (let ((doc (string->djot "Iv. plain\n")))
          (check (djot-paragraph? (car (djot-container-children doc))) => #t))))

    (test-case "Djot fences, divs, references, and continuations validate in-place"
      ;; Short fences & invalid info strings remain paragraphs
      (let ((doc (string->djot "``short\n\n```bad info\n\n::: bad:class\n")))
        (check (length (djot-container-children doc)) => 3)
        (for-each (lambda (n) (check (djot-paragraph? n) => #t))
                  (djot-container-children doc)))
      ;; Valid code fence & div fence
      (let* ((doc (string->djot "```scheme\n(+ 1 2)\n```\n\n::: note\nhi\n:::\n"))
             (kids (djot-container-children doc)))
        (check (length kids) => 2)
        (check (djot-code-block? (car kids)) => #t)
        (check (djot-code-block-language (car kids)) => "scheme")
        (check (djot-div? (cadr kids)) => #t))
      ;; Valid reference with continuation vs space-containing rejected reference vs footnote
      (let ((doc (string->djot
                  "[good]: https://example.org\n  /path\n\n[bad]: has space\n\n[^n1]: footnote text with spaces\n")))
        (check (pair? (assoc "good" (djot-document-references doc))) => #t)
        (check (assoc "bad" (djot-document-references doc)) => #f)
        (check (pair? (assoc "n1" (djot-document-footnotes doc))) => #t)
        ;; Rejected reference falls back to paragraph
        (check (djot-paragraph? (car (djot-container-children doc))) => #t)))

    (test-case "12-thread concurrent Djot, HTML5, XML, and TAL round-trip"
      (let ((workers
             (let loop ((t 0) (acc []))
               (if (fx= t 12) acc
                   (loop (fx+ t 1)
                         (cons (spawn-thread
                                (lambda ()
                                  (let ((tid (number->string t)))
                                    (let inner ((i 0))
                                      (when (fx< i 120)
                                        (let* ((d (string-append "(i) item " tid "\n\n```code\nx" tid "\n```\n\n[r]: https://ex/" tid "\n"))
                                               (h (djot->html (string->djot d))))
                                          (unless (string? h) (error "djot html failed")))
                                        (let* ((hs (string-append "<!DOCTYPE html><html><body><p id=\"" tid "\">v &amp; ok</p></body></html>"))
                                               (hd (html->string (read-html hs))))
                                          (unless (string? hd) (error "html5 roundtrip failed")))
                                        (let* ((xs (string-append "<root><n id=\"" tid "\">a &lt; b</n></root>"))
                                               (xd (xml->string (read-xml xs))))
                                          (unless (string? xd) (error "xml roundtrip failed")))
                                        (when (fxzero? (fxremainder i 10))
                                          (let ((tpl (read-tal-template
                                                      (string-append "<div tal:content=\"x\">" tid "</div>")
                                                      "t.tal")))
                                            (unless tpl (error "tal read failed"))))
                                        (inner (fx+ i 1)))))))
                               acc))))))
        (for-each thread-join! workers)))))

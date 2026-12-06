;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Regression and 12-thread concurrency tests for text-parser compaction and CoW caching
(import :std/test
        :std/sync/threads
        :std/text/pregexp
        :std/text/markup/sxml/print
        :std/text/markup/sxml/html/parser
        :std/text/markup/sxml/ssax
        :std/text/markup/sxml/sxpath)
(export parser-compaction-test)

(def parser-compaction-test
  (test-suite "text parser compaction, wait-free cache, and immutable parser reuse"
    (test-case "pregexp CoW cache handles hits, overflow rotation, oversize, mutation, and errors"
      ;; Repeated hit & opt-lambda start/end bounds
      (let ((pat "^([a-z]+)-([0-9]+)$"))
        (check (pregexp-match pat "abc-123") => '("abc-123" "abc" "123"))
        (check (pregexp-match pat "abc-123") => '("abc-123" "abc" "123"))
        (check (pregexp-match "[0-9]+" "xx42yy" 2 4) => '("42"))
        (check (pregexp-match "[0-9]+" "xx42yy" 4 6) => #f)
        (check (pregexp-match-positions "[0-9]+" "xx42yy" 1 5) => '((2 . 4))))

      ;; Caller mutating pattern string after cache insertion must not poison key
      (let ((mut (string-copy "^foo([0-9]+)$")))
        (check (pregexp-match mut "foo99") => '("foo99" "99"))
        (string-set! mut 1 #\b)
        (string-set! mut 2 #\a)
        (string-set! mut 3 #\r)
        (check (pregexp-match "^foo([0-9]+)$" "foo99") => '("foo99" "99"))
        (check (pregexp-match mut "bar77") => '("bar77" "77"))
        (check (pregexp-match mut "foo99") => #f))

      ;; Exceed 256-entry CoW cache cap cleanly (rotates without error)
      (let loop ((i 0))
        (when (fx< i 320)
          (let ((p (string-append "^k" (number->string i) "$"))
                (s (string-append "k" (number->string i))))
            (check (pregexp-match p s) => (list s)))
          (loop (fx+ i 1))))

      ;; Oversize pattern (> 256 chars) bypasses cache cleanly
      (let* ((long-pat (string-append "^" (make-string 300 #\a) "$"))
             (long-str (make-string 300 #\a)))
        (check (pregexp-match long-pat long-str) => (list long-str))
        (check (pregexp-replace* long-pat long-str "ok") => "ok"))

      ;; Malformed regex fails closed on repeated calls (never cached)
      (check-exception (pregexp-match "(unclosed" "abc") true)
      (check-exception (pregexp-match "(unclosed" "abc") true)
      (check-exception (pregexp-replace* "[unclosed" "abc" "x") true)

      ;; pregexp-quote zero-alloc no-meta fast path and exact-length escaping
      (let ((plain "plain_ascii_0123"))
        (check (pregexp-quote plain) => plain)
        (check (pregexp-quote "") => ""))
      (check (pregexp-quote "a.b*c+d?e^f$g|h(i)[j]{k}\\l")
             => "a\\.b\\*c\\+d\\?e\\^f\\$g\\|h\\(i\\)\\[j\\]\\{k\\}\\\\l")
      (let* ((meta "price=$12.50 (a+b)*[0]?")
             (quoted (pregexp-quote meta)))
        (check (pregexp-match (string-append "^" quoted "$") meta) => (list meta))))

    (test-case "html->sxml, make-html-parser, html-strip, and html-escape preserve dynamic params"
      ;; Default immutable parser reuse with entities & plain attributes
      (let ((doc "<div class=\"a\" id=\"x\"><p>Hi &amp; &#65; &lt;b&gt;</p><script>1<2</script><br/></div>"))
        (check (html->sxml doc)
               => '(*TOP* (div (@ (class "a") (id "x"))
                               (p "Hi " "&" " " "A" " " "<" "b" ">")
                               (script "1<2")
                               (br))))
        (check (html-strip doc) => "Hi & A <b>1<2"))

      ;; Custom current-html-void-tags must bypass +default-html->sxml-parser+
      (let ((doc "<customvoid><p>after</p>"))
        (check (html->sxml doc)
               => '(*TOP* (customvoid (p "after"))))
        (parameterize ((current-html-void-tags '(customvoid)))
          (check (html->sxml doc)
                 => '(*TOP* (customvoid) (p "after")))))

      ;; Custom current-html-raw-tags must bypass +default-html->sxml-parser+ and +default-html-strip-parser+
      (let ((doc "<rawbox><b>literal</b></rawbox>"))
        (check (html->sxml doc)
               => '(*TOP* (rawbox (b "literal"))))
        (check (html-strip doc) => "literal")
        (parameterize ((current-html-raw-tags '(rawbox)))
          (check (html->sxml doc)
                 => '(*TOP* (rawbox "<b>literal</b>")))
          (check (html-strip doc) => "<b>literal</b>")))

      ;; Direct make-html-parser with custom callbacks and entity overrides
      (let* ((tags [])
             (p (make-html-parser
                 start: (lambda (t a s v) (set! tags (cons t tags)) s)
                 entities: '(("hi" . "HELLO")))))
        (p '() "<sec>&hi;<sub/></sec>")
        (check (reverse tags) => '(sec sub)))

      ;; html-escape default fast path, port output, and custom escapes
      (let ((plain "no escaping needed 123"))
        (check (html-escape plain) => plain))
      (check (html-escape "<a href=\"x\" title='y'>&</a>")
             => "&lt;a href=&quot;x&quot; title=&#39;y&#39;&gt;&amp;&lt;/a&gt;")
      (check (call-with-output-string
               (lambda (out) (html-escape "a<b>c" out)))
             => "a&lt;b&gt;c")
      (check (html-escape "a:b" escapes: '((#\: . "%3A"))) => "a%3Ab")
      (check (html-escape "abc" escapes: '((#\: . "%3A"))) => "abc"))

    (test-case "ssax read-xml empty/non-empty namespaces and sxpath"
      (let ((sxml (read-xml "<root><item id=\"1\">alpha</item><item id=\"2\">beta</item></root>")))
        (check ((sxpath '(root item *text*)) sxml) => '("alpha" "beta")))
      (let ((ns-xml (read-xml "<x:root xmlns:x=\"urn:test\"><x:v>ok</x:v></x:root>"
                              namespaces: '(("urn:test" . "t")))))
        (check ((sxpath '(t:root t:v *text*)) ns-xml) => '("ok"))))

    (test-case "12-thread concurrent pregexp CoW cache, html->sxml, html-strip, and read-xml"
      (let ((workers
             (let loop ((t 0) (acc []))
               (if (fx= t 12) acc
                   (loop (fx+ t 1)
                         (cons (spawn-thread
                                (lambda ()
                                  (let ((tid (number->string t)))
                                    (let inner ((i 0))
                                      (when (fx< i 250)
                                        ;; Mix shared & per-thread regex patterns to force concurrent CoW writes/rotations
                                        (let* ((pat (string-append "^w" tid "-" (number->string (fxremainder i 40)) ":([0-9]+)$"))
                                               (inp (string-append "w" tid "-" (number->string (fxremainder i 40)) ":7")))
                                          (unless (equal? (pregexp-match pat inp) (list inp "7"))
                                            (error "pregexp mismatch" pat inp))
                                          (unless (equal? (pregexp-replace* "[0-9]+" "a1b22c" "X") "aXbXc")
                                            (error "pregexp-replace* mismatch")))
                                        ;; Alternate default and parameterized html->sxml / html-strip
                                        (let ((h (string-append "<p id=\"" tid "\">v" tid " &amp; ok</p>")))
                                          (unless (equal? (html-strip h) (string-append "v" tid " & ok"))
                                            (error "html-strip mismatch" tid))
                                          (when (fxzero? (fxremainder i 10))
                                            (parameterize ((current-html-raw-tags '(rawbox)))
                                              (unless (equal? (html-strip "<rawbox><i>x</i></rawbox>") "<i>x</i>")
                                                (error "html-strip param leak" tid)))))
                                        (when (fxzero? (fxremainder i 25))
                                          (let ((x (read-xml (string-append "<n><v>" tid "</v></n>"))))
                                            (unless (equal? ((sxpath '(n v *text*)) x) (list tid))
                                              (error "ssax/sxpath mismatch" tid))))
                                        (inner (fx+ i 1)))))))
                               acc))))))
        (for-each thread-join! workers)))))

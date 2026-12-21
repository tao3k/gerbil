;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; :std/text/parsec unit-tests
(export parsec-test
        parsec-stream-test
        parsec-markdown-test
        parsec-org-test)
(import :std/test
        :std/error
        :std/instance
        :std/monad
        :std/text/parsec
        (only-in :std/string/misc string-index string-trim)
        (only-in :std/text/parser/base location make-location location-line location-col location-xoff parse-error?))

(def (error-message-of thunk)
  (try (thunk) 'no-error
       (catch (ParsecError? e)
         (string-append (Error-where e) ": " (Error-message e)))))

(defrule (check-error expr message)
  (check (error-message-of (lambda () expr)) => message))

;;; a calculator: precedence, associativity and recursion
(def-parsec (lexeme p)
  x <- p
  (.spaces)
  (.return x))

(def-parsec (symbol c)
  (lexeme (.char c)))

(def-parsec (operator c f)
  (symbol c)
  (.return f))

(def-parsec-bnf
  EXPRESSION ::= (.chainl1 TERM (.or (operator #\+ +) (operator #\- -)))
  TERM       ::= (.chainl1 POWER (.or (operator #\* *) (operator #\/ /)))
  POWER      ::= (.chainr1 FACTOR (operator #\^ expt))
  FACTOR     ::= (.or (lexeme (.natural))
                      (.between (symbol #\() (symbol #\)) EXPRESSION))
  CALCULATOR ::= (.spaces)
                 value <- EXPRESSION
                 (.eof)
                 (.return value))

;;; the input as it changes: the #include example
(def files '(("foo.h" . "This is foo!\n")))

(def-parsec-bnf
  INCLUDE ::=
    (.try (.string "#include "))
    name <- (.between (.char #\") (.char #\") (.take-while1 (lambda (c) (not (eqv? c #\")))))
    (.newline)
    rest <- (.input)
    (.input-set! (assget name files))
    included <- LINES
    (.input-set! rest)
    (.return included)
  PLAIN-LINE ::=
    text <- (.take-while (lambda (c) (not (eqv? c #\newline))))
    (.newline)
    (.return [text])
  LINES ::= (.liftM (cut apply append <>) (.many (.or INCLUDE PLAIN-LINE))))

;; an extension of the interface
(interface (MyParsec Parsec)
  (twice (p : :procedure)))

(defstruct (my-parsecT parsecT) ())

(instance (P MyParsec) my-parsecT
  ((twice p) (P.count 2 p)))

(instance (P Parsec) my-parsecT
  ((spaces) (P.skip-many (P.char #\_))))

(def parsec-test
  (test-suite "test :std/text/parsec"
    (test-case "return, fail and or"
      (check (run-parser (do-parsec (.return 42)) "") => 42)
      (check (run-parser (do-parsec (.or (.return 42) (.return 43))) "") => 42)
      (check (run-parser (do-parsec (.or (.>> (.return 42) (.fail)) (.return 43))) "") => 43)
      (check (run-parser (do-parsec (.or (.zero) (.return 43))) "") => 43)
      (check (run-parser (do-parsec (.or (.any-token) (.return 43))) "heh") => #\h)
      (check (run-parser (do-parsec (.or (.any-token) (.return 43))) "") => 43))

    (test-case "or is LL(1)"
      (check (run-parser (do-parsec (.or (.>> (.any-token) (.fail)) (.return 43))) "heh") => #f)
      (check (run-parser (do-parsec (.or (.satisfy char-numeric?) (.return 42))) "asdf") => 42))

    (test-case "try is LL(infinity)"
      (def-parsec END-BLOCK (.many (.char #\space)) (.string "here"))
      (check (run-parser (do-parsec (.or END-BLOCK (.return []))) "  her") => #f)
      (check (run-parser (do-parsec (.or (.try END-BLOCK) (.return []))) "  her") => '())
      (check (run-parser (do-parsec (.or (.try END-BLOCK) (.return []))) "  here") => "here")
      (def seen #f)
      (check (run-parser
              (do-parsec
                (.or (.try (do-parsec
                             second <- (.>> (.any-token) (.any-token))
                             (begin (set! seen second)
                                    (.throw "This Failed"))))
                     (do-parsec
                       first <- (.any-token)
                       (.return [seen first]))))
              "asdf")
             => '(#\s #\a))
      (check (run-parser (do-parsec
                           x <- (.or (.try (.>> (.digit) (.digit))) (.return 42))
                           off <- (.xoff)
                           (.return [x off]))
                         "1a3")
             => '(42 0))
      ;; nested
      (check (run-parser (do-parsec
                           (.or (.try (.>> (.or (.try (.string "ab!")) (.string "abc"))
                                           (.string "x")))
                                (.string "abcd")))
                         "abcd")
             => "abcd"))

    (test-case "throw and catch"
      ;; `or` doesn't go on after a throw, as it isn't about the input
      (check-error (run-parser (do-parsec (.or (.throw "Error Here") (.return 42))) " ")
                   "line 1, column 1: Error Here")
      (check (Error-irritants (run-parser (do-parsec (.throw "no" 1 2)) "" #f)) => '(1 2))
      (check (run-parser (do-parsec
                           (.catch (.>> (.any-token) (.throw "oops" 1))
                                   (lambda (e)
                                     (do-parsec
                                       c <- (.any-token)
                                       (.return [(Error-message e) (Error-irritants e) c])))))
                         "ab")
             => '("oops" (1) #\a))
      (check (run-parser (do-parsec (.catch (.char #\a) (lambda (e) (.return (ParsecError-expected e))))) "b")
             => '("#\\a")))

    (test-case "look-ahead and not"
      (check (run-parser (do-parsec
                           word <- (.look-ahead (.many (.letter)))
                           off <- (.xoff)
                           again <- (.many (.letter))
                           (.return [(equal? word again) off]))
                         "asd")
             => '(#t 0))
      (def-parsec KEYWORD (.string "let") (.not (.letter)))
      (check (run-parser KEYWORD "let x") => #t)
      (check (run-parser KEYWORD "let") => #t)
      (check (run-parser KEYWORD "letter") => #f))

    (test-case "repetition"
      (check (run-parser (do-parsec (.many (.digit))) "asd") => '())
      (check (run-parser (do-parsec (.many (.digit))) "12asd") => '(#\1 #\2))
      (check (run-parser (do-parsec (.many1 (.digit))) "asd") => #f)
      (check (run-parser (do-parsec (.many1 (.digit))) "12asd") => '(#\1 #\2))
      (check (run-parser (do-parsec (.skip-many (.digit))) "12asd") => 2)
      (check (run-parser (do-parsec (.skip-many1 (.digit))) "12asd") => 2)
      (check (run-parser (do-parsec (.many-till (.any-token) (.char #\:))) "asd:") => '(#\a #\s #\d))
      (check (run-parser (do-parsec (.many-till (.any-token) (.char #\:))) "asd") => #f)
      (check (run-parser (do-parsec (.count 2 (.any-token))) "asd") => '(#\a #\s))
      (check (run-parser (do-parsec (.count 4 (.any-token))) "asd") => #f)
      (check-error (parse (do-parsec (.many (.return 1))) "asd")
                   "line 1, column 1: a repeated parser succeeded without consuming input"))

    (test-case "separators"
      (def (try-all p) (map (cut run-parser p <>) ["" "1" "1,2" "1,2,"]))
      (def-parsec N (.natural))
      (def-parsec COMMA (.char #\,))
      (check (try-all (do-parsec (.sep-by N COMMA)))      => '(() (1) (1 2) #f))
      (check (try-all (do-parsec (.sep-by1 N COMMA)))     => '(#f (1) (1 2) #f))
      (check (try-all (do-parsec (.end-by N COMMA)))      => '(() #f #f (1 2)))
      (check (try-all (do-parsec (.end-by1 N COMMA)))     => '(#f #f #f (1 2)))
      (check (try-all (do-parsec (.sep-end-by N COMMA)))  => '(() (1) (1 2) (1 2)))
      (check (try-all (do-parsec (.sep-end-by1 N COMMA))) => '(#f (1) (1 2) (1 2)))
      (check (length (parse (do-parsec (.sep-end-by (.satisfy (cut eq? <> 1)) (.satisfy (cut eq? <> 0))))
                            (let loop ((i 0) (tokens []))
                              (if (= i 100000) tokens (loop (1+ i) [1 0 . tokens])))))
             => 100000))

    (test-case "choice, option and optional"
      (def-parsec ABC (.choice (.char #\a) (.char #\b) (.char #\c)))
      (check (map (cut run-parser ABC <>) ["a" "b" "c" "d"]) => '(#\a #\b #\c #f))
      (check (run-parser (do-parsec (.option 'none (.digit))) "a") => 'none)
      (check (run-parser (do-parsec (.optional (.char #\-)) (.natural)) "-42") => 42)
      (check (run-parser (do-parsec (.optional (.char #\-)) (.natural)) "42") => 42))

    (test-case "characters"
      (check (run-parser (do-parsec (.string "asd")) "asdfjkl;") => "asd")
      (check (run-parser (do-parsec (.string "asd" char-ci=?)) "AsDfjkl;") => "AsD")
      (check (run-parser (do-parsec (.string "")) "x") => "")
      (check (run-parser (do-parsec (.many (.one-of "ab"))) "abc") => '(#\a #\b))
      (check (run-parser (do-parsec (.many (.none-of "c"))) "abc") => '(#\a #\b))
      (check (run-parser (do-parsec (.take-while char-alphabetic?)) "foo bar") => "foo")
      (check (run-parser (do-parsec (.take-while1 char-numeric?)) "foo bar") => #f)
      (check (run-parser (do-parsec (.many-till (.any-token) (.end-of-line))) "ab\r\nc") => '(#\a #\b))
      (check (run-parser (do-parsec (.many-till (.any-token) (.end-of-line))) "ab") => '(#\a #\b))
      (def-parsec TOKEN
        c <- (.letter)
        cs <- (.many (.or (.letter) (.char #\_)))
        (.return (list->string (cons c cs))))
      (check (run-parser TOKEN "foo_bar bad") => "foo_bar")
      (check (run-parser TOKEN "x+y") => "x"))

    (test-case "locations"
      (def-parsec (after p)
        p
        loc <- (.location)
        (.return [(location-line loc) (location-col loc) (location-xoff loc)]))
      (check (run-parser (after (do-parsec (.return 1))) "asd") => '(0 0 0))
      (check (run-parser (after (do-parsec (.any-token))) "asd") => '(0 1 1))
      (check (run-parser (after (do-parsec (.many-till (.any-token) (.newline)))) "asd\n12") => '(1 0 4))
      (check (run-parser (after (do-parsec (.string "asd\n1"))) (open-input-string "asd\n12")) => '(1 1 5)))

    (test-case "errors"
      (check-error (parse CALCULATOR "1 + ")
                   "line 1, column 5: expected a number or #\\(, but found the end of the input")
      (check-error (parse CALCULATOR "1 +\n (2 * x)")
                   "line 2, column 7: expected a number or #\\(, but found #\\x")
      (check-error (parse (do-parsec (.choice (.digit) (.letter) (.char #\_))) "!")
                   "line 1, column 1: expected a digit, a letter or #\\_, but found #\\!")
      (check-error (parse (do-parsec (.? (.>> (.spaces) (.char #\a)) "the thing")) "b")
                   "line 1, column 1: expected the thing, but found #\\b")
      (check-error (parse (do-parsec (.any-token) (.fail "that's wrong")) "b")
                   "line 1, column 2: that's wrong")
      ;; the alternative that got further is the interesting one
      (check-error (parse (do-parsec (.or (.try (.string "lambda")) (.try (.string "let")))) "lamp")
                   "line 1, column 4: expected \"lambda\", but found #\\p")
      (check (try (parse CALCULATOR "x") (catch (parse-error? e) #t)) => #t))

    (test-case "a recursive grammar"
      (check (parse CALCULATOR " 1 + 2 * 3") => 7)
      (check (parse CALCULATOR "(1 + 2) * 3") => 9)
      (check (parse CALCULATOR "10 - 3 - 2") => 5)
      (check (parse CALCULATOR "2 ^ 3 ^ 2") => 512)
      (check (parse CALCULATOR "((((1))))") => 1))

    (test-case "the state of the user goes back too"
      (def-parsec (note! x)
        seen <- (.user)
        (.user-set! [x . seen]))
      (check (parse (do-parsec
                      (note! 'start)
                      (.or (.try (.>> (note! 'wrong) (.string "ab")))
                           (.>> (note! 'right) (.string "ac")))
                      (.user))
                    "ac" user: [])
             => '(right start)))

    (test-case "changing the input"
      (check (parse LINES "one\n#include \"foo.h\"\ntwo\n") => '("one" "This is foo!" "two")))

    (test-case "ports"
      ;; only what was consumed has been read
      (def port (open-input-string "42 is the answer"))
      (check (parse (do-parsec (.natural)) port) => 42)
      (check (read-char port) => #\space)
      (check (parse (do-parsec (.string "is")) port) => "is")
      (check-error (parse (do-parsec (.>> (.spaces) (.digit))) port)
                   "line 1, column 7: expected a digit, but found #\\t")
      (let ((values value rest) (parse/rest (do-parsec (.try (.string "ab"))) (open-input-string "abc")))
        (check [value (parse (do-parsec (.any-token)) rest)] => '("ab" #\c)))
      ;; going back over more than one chunk
      (def long (string-append (make-string 5000 #\a) "!"))
      (check (string-length
              (parse (do-parsec
                       (.or (.try (.>> (.take-while1 char-alphabetic?) (.string "?")))
                            (.take-while1 char-alphabetic?)))
                     (open-input-string long)))
             => 5000))

    (test-case "other tokens"
      (def-parsec SUM
        (.chainl1 (.satisfy number?)
                  (do-parsec (.satisfy (cut eq? <> '+)) (.return +))))
      (check (parse SUM '(1 + 2 + 39)) => 42)
      (check (run-parser SUM '(+ 1)) => #f))

    (test-case "bound names win over methods"
      (def (.return x) ['mine x])
      (check (.return 1) => '(mine 1))
      (check (run-parser (do-parsec (.many (.digit)) (let (x (.return 2)) (.fail))) "1") => #f)
      ;; `quote` and other syntax isn't touched
      (check (run-parser (do-parsec (.peek-token) (.liftM (lambda (_) '(.digit)) (.eof))) "") => '(.digit)))

    (test-case "an ambiguous grammar"
      (parameterize ((current-parsec (Parsec (make-parsecT []))))
        (check (parse-all (do-parsec (.plus (.return 42) (.return 43))) "") => '(42 43))
        (check (parse-all (do-parsec (.or (.return 42) (.return 43))) "") => '(42))
        (check (parse-all (do-parsec (.plus (.zero) (.return 43))) "") => '(43))
        ;; both ways to split a word
        (check (parse-all
                (do-parsec
                  x <- (.plus (.string "a") (.string "ab"))
                  y <- (.plus (.string "c") (.string "bc"))
                  (.eof)
                  (.return [x y]))
                "abc")
               => '(("a" "bc") ("ab" "c"))))
      ;; without a list, there's only the first that works
      (check (parse-all (do-parsec (.plus (.return 42) (.return 43))) "") => '(42)))

    (test-case "parsecT is a transformer"
      (parameterize ((current-parsec (Parsec (make-parsecT writer))))
        (def (say x) (do-parsec (.lift (MonadWriter-tell writer [x]))))
        (with ([r . output] (Runnable-run (current-parsec)
                                          (do-parsec (say 'a) (.any-token) (say 'b) (.any-token))
                                          "xy"))
          (check output => '(a b)))))

    (test-case "an extended interface"
      (def P (MyParsec (make-my-parsecT)))
      (check (run-parser (using (P : MyParsec) (P.twice (P.digit))) "42") => '(#\4 #\2))
      ;; the methods of Parsec that use `spaces` see the new one
      (parameterize ((current-parsec (Parsec (make-my-parsecT))))
        (check (run-parser (do-parsec (.spaces) (.letter)) "__a") => #\a)))

    (test-case "large input"
      (def str (make-string 200000 #\a))
      (check (parse (do-parsec (.skip-many (.char #\a))) str) => 200000)
      (check (length (parse (do-parsec (.many (.letter))) (open-input-string str))) => 200000)
      (check (length (parse (do-parsec (.many-till (.any-token) (.eof))) str)) => 200000)
      ;; nested, so not in constant space
      (def depth 10000)
      (check (parse CALCULATOR (string-append (make-string depth #\() "1" (make-string depth #\)))) => 1))))

;;; blocks of markdown

(def (make-line chars) (list->string chars))

(def-parsec-bnf
  (%INDENT n) ::=
    space <- (.option #f (.char #\space))
    (cond ((not space) (.return []))
          ((= n 1) (.return [space]))
          (else (.liftM (cut cons space <>) (%INDENT (1- n)))))
  INDENT ::= (%INDENT 3)

  (block p) ::=
    i <- INDENT
    b <- p
    (.return [(car b) pre-space: (length i) (cdr b) ...])

  ATX-HEADING ::=
    hashes <- (.many-till (.char #\#) (.or (.char #\space) (.eof)))
    chars <- (let (n (length hashes))
               (if (<= 1 n 6)
                 (.many-till (.any-token) (.end-of-line))
                 (.throw "Invalid hash number for ATX heading" n)))
    (.return ['ATX-HEADING level: (length hashes) string: (make-line chars)])
  ATX-BLOCK ::= (block ATX-HEADING)

  OPEN-CODE-FENCE ::=
    tick <- (.liftM (cut string-ref <> 0) (.or (.string "```") (.string "~~~")))
    rest <- (.many (.char tick))
    info <- (.many-till (.any-token) (.end-of-line))
    (.return ['OPEN-CODE-FENCE tick: tick ticks: (+ 3 (length rest))
                               info: (string-trim (make-line info))])
  (CLOSE-CODE-FENCE tick n) ::=
    INDENT
    (.string (make-string n tick))
    (.many (.char tick))
    (.many-till (.char #\space) (.end-of-line))
  CODE-LINE ::= (.liftM make-line (.many-till (.any-token) (.end-of-line)))
  FENCED-CODE ::=
    open <- (.liftM cdr OPEN-CODE-FENCE)
    content <- (.many-till CODE-LINE
                           (.or (.try (CLOSE-CODE-FENCE (pgetq tick: open) (pgetq ticks: open)))
                                (.eof)))
    (.return ['FENCED-CODE open ... content: content])

  OPEN-CONTAINER ::=
    (.string "... ")
    name <- (.take-while (lambda (c) (not (char-whitespace? c))))
    title <- (.or (.>> (.char #\space) (.liftM make-line (.many-till (.any-token) (.end-of-line))))
                  (.>> (.end-of-line) (.return #f)))
    (.return ['OPEN-CONTAINER name: name title: title])
  CLOSE-CONTAINER ::=
    INDENT
    (.string "...")
    (.many-till (.char #\space) (.end-of-line))
  CONTAINER ::=
    open <- (.liftM cdr OPEN-CONTAINER)
    contents <- (.liftM make-line
                        (.many-till (.any-token) (.try (.>> (.newline) CLOSE-CONTAINER))))
    (.return ['CONTAINER open ... contents: contents]))

(def parsec-markdown-test
  (test-suite "test :std/text/parsec with markdown"
    (test-case "ATX heading"
      (check (run-parser ATX-BLOCK " ### foo") => '(ATX-HEADING pre-space: 1 level: 3 string: "foo"))
      (check (run-parser ATX-BLOCK "####") => '(ATX-HEADING pre-space: 0 level: 4 string: ""))
      (check (run-parser ATX-BLOCK "#+id: foo") => #f)
      (check (Error-message (run-parser ATX-BLOCK "      ### foo" #f))
             => "Invalid hash number for ATX heading")
      (check (Error-irritants (run-parser ATX-BLOCK "####### foo" #f)) => '(7)))

    (test-case "fenced code"
      (def OPEN (block OPEN-CODE-FENCE))
      (check (run-parser OPEN "   ```") => '(OPEN-CODE-FENCE pre-space: 3 tick: #\` ticks: 3 info: ""))
      (check (run-parser OPEN " ````scheme")
             => '(OPEN-CODE-FENCE pre-space: 1 tick: #\` ticks: 4 info: "scheme"))
      (check (run-parser OPEN "    ```") => #f)
      (check (run-parser (block FENCED-CODE) "  ````\nasd\n123\n  ```` ")
             => '(FENCED-CODE pre-space: 2 tick: #\` ticks: 4 info: "" content: ("asd" "123")))
      (check (run-parser (block FENCED-CODE) "   ~~~~~~scheme\nasd\n123\n")
             => '(FENCED-CODE pre-space: 3 tick: #\~ ticks: 6 info: "scheme" content: ("asd" "123")))
      (check (run-parser (do-parsec (.or (.try (block FENCED-CODE)) (.any-token)))
                         "  ```scheme\n e \n ``\n foo\n ```")
             => '(FENCED-CODE pre-space: 2 tick: #\` ticks: 3 info: "scheme" content: (" e " " ``" " foo"))))

    (test-case "containers"
      (check (run-parser OPEN-CONTAINER "... tip Title for Tip!")
             => '(OPEN-CONTAINER name: "tip" title: "Title for Tip!"))
      (check (run-parser CONTAINER "... tip \nbar \n foo \n ...")
             => '(CONTAINER name: "tip" title: "" contents: "bar \n foo "))
      (check (run-parser CONTAINER "... warning Don't do this: \n .... \n foo \n ...")
             => '(CONTAINER name: "warning" title: "Don't do this: " contents: " .... \n foo ")))))

;;; elements of org mode

(def (non-space? c) (not (char-whitespace? c)))

(def lesser-block-names '("comment" "example" "export" "src" "verse"))

(def (element-props el) (cdr (cadr el)))

(def (make-paragraph lines)
  (let ((first (element-props (car lines)))
        (last (element-props (car (reverse lines)))))
    ['paragraph ['properties off: (pgetq off: first) soff: (pgetq soff: first) eoff: (pgetq eoff: last)]
                (map caddr lines) ...]))

(def-parsec-bnf
  KEYWORD ::=
    (.string "#+")
    key <- (.many-till (.satisfy non-space?) (.string ": "))
    value <- (.many-till (.any-token) (.end-of-line))
    (.return ['keyword key: (make-line key) value: (make-line value)])

  ;; at least one character, so that it fails at the end
  TEXT-LINE ::=
    (.not (.eof))
    text <- (.liftM make-line (.many-till (.any-token) (.end-of-line)))
    (.return ['line text])

  LINE ::= (.or (.try KEYWORD) TEXT-LINE)

  ;; a headline isn't one when it is indented
  HEADLINE ::=
    col <- (.liftM location-col (.location))
    (if (> col 0) (.zero) (.many1 (.char #\*)))
    (.char #\space)
    text <- (.liftM make-line (.many-till (.any-token) (.end-of-line)))
    (.return ['headline text])

  (element p indent?) ::=
    off <- (.xoff)
    (if indent? (.many (.or (.char #\space) (.char #\tab))) (.return #f))
    soff <- (.xoff)
    el <- p
    eoff <- (.xoff)
    (.return [(car el) ['properties off: off soff: soff eoff: eoff] (cdr el) ...])

  FIRST-ELEMENT ::=
    (.choice (.try (element HEADLINE #f))
             (.try (element KEYWORD #t))
             (element TEXT-LINE #f))

  LESSER-BLOCK-BEGIN ::=
    (.string "#+begin_" char-ci=?)
    name <- (.take-while non-space?)
    (if (member name lesser-block-names) (.return name) (.fail "not a lesser block" name))
    data <- (.many-till (.any-token) (.end-of-line))
    (.return ['lesser-block-begin name: name data: (string-trim (make-line data))])
  (LESSER-BLOCK-END name) ::=
    (.many (.one-of " \t"))
    (.string "#+end_" char-ci=?)
    (.string name char-ci=?)
    (.not (.satisfy non-space?))
    (.many-till (.any-token) (.end-of-line))
  LESSER-BLOCK ::=
    begin <- LESSER-BLOCK-BEGIN
    contents <- (.many-till (.liftM cadr TEXT-LINE) (.try (LESSER-BLOCK-END (pgetq name: (cdr begin)))))
    (.return ['lesser-block (cdr begin) ... contents: contents])

  ;; The lines until something else are a paragraph. That something is parsed
  ;; once, as the value is a list of one or two elements.
  (LESSER-ELEMENTS lines) ::=
    el <- (.option #f (.choice (.try (element LESSER-BLOCK #t))
                               (.try (element KEYWORD #t))
                               (element TEXT-LINE #f)))
    (cond ((and el (eq? (car el) 'line)) (LESSER-ELEMENTS [el . lines]))
          ((and (not el) (null? lines)) (.zero))
          (else
           (.return (append (if (null? lines) [] [(make-paragraph (reverse lines))])
                            (if el [el] [])))))
  SECTION ::= (.liftM (cut apply append <>) (.many (LESSER-ELEMENTS []))))

(def parsec-org-test
  (test-suite "test :std/text/parsec with org mode"
    (test-case "keywords and other lines"
      (check (run-parser KEYWORD "#+TITLE: Org Mode keyword!")
             => '(keyword key: "TITLE" value: "Org Mode keyword!"))
      ;; without try, the first two characters decide
      (def-parsec LINE-NO-TRY (.or KEYWORD TEXT-LINE))
      (check (run-parser LINE-NO-TRY "asd\njkl") => '(line "asd"))
      (check (run-parser LINE-NO-TRY "#+heh yeah!") => #f)
      (check (run-parser LINE "#+heh yeah!") => '(line "#+heh yeah!")))

    (test-case "headlines"
      (check (run-parser HEADLINE "* foo") => '(headline "foo"))
      (check (run-parser HEADLINE " * foo") => #f)
      (check (run-parser HEADLINE "*foo") => #f))

    (test-case "elements"
      (check (run-parser (element KEYWORD #t) "   #+foo: bar")
             => '(keyword (properties off: 0 soff: 3 eoff: 13) key: "foo" value: "bar"))
      (check (run-parser (do-parsec (.many FIRST-ELEMENT))
                         "#+TITLE: asd\n123\n* asd\n*asd\n #+not key \n**not headline \n\nend\n")
             => '((keyword (properties off: 0 soff: 0 eoff: 13) key: "TITLE" value: "asd")
                  (line (properties off: 13 soff: 13 eoff: 17) "123")
                  (headline (properties off: 17 soff: 17 eoff: 23) "asd")
                  (line (properties off: 23 soff: 23 eoff: 28) "*asd")
                  (line (properties off: 28 soff: 28 eoff: 40) " #+not key ")
                  (line (properties off: 40 soff: 40 eoff: 56) "**not headline ")
                  (line (properties off: 56 soff: 56 eoff: 57) "")
                  (line (properties off: 57 soff: 57 eoff: 61) "end"))))

    (test-case "lesser blocks"
      (check (run-parser (element LESSER-BLOCK #t)
                         "  #+Begin_src scheme\n  (displayln \"test\")\n  #f \n  #+eNd_src not blocked")
             => '(lesser-block (properties off: 0 soff: 2 eoff: 71)
                               name: "src" data: "scheme"
                               contents: ("  (displayln \"test\")" "  #f ")))
      (check (run-parser LESSER-BLOCK "#+begin_center\n#+end_center") => #f))

    (test-case "paragraphs are what is left"
      (check (parse SECTION "#+TITLE: foo\n\n#+bar: baz\n #+begin_src scheme\n#t\n#f\n#+end_src  \n\n here")
             => '((keyword (properties off: 0 soff: 0 eoff: 13) key: "TITLE" value: "foo")
                  (paragraph (properties off: 13 soff: 13 eoff: 14) "")
                  (keyword (properties off: 14 soff: 14 eoff: 25) key: "bar" value: "baz")
                  (lesser-block (properties off: 25 soff: 26 eoff: 63) name: "src" data: "scheme"
                                contents: ("#t" "#f"))
                  (paragraph (properties off: 63 soff: 63 eoff: 69) "" " here"))))))

;;; an input that isn't text or a list: the numbers up to `end`, one for each token
(defstruct countdown (n))
(instance Stream (self countdown)
  ((peek)     (if (zero? self.n) #!eof self.n))
  ((advance)  (Stream (if (zero? self.n) self (make-countdown (1- self.n)))))
  ((xoff)     (- 10 self.n))
  ((location) (make-location "countdown" 0 (- 10 self.n) (- 10 self.n) #f)))

(defstruct word (text))
(defmethod {describe word}
  (lambda (self) (string-append "the word " (word-text self))))

(def parsec-stream-test
  (test-suite ":std/text/parsec streams"
    (test-case "a Stream of your own"
      (check (parse (do-parsec (.many (.any-token))) (Stream (make-countdown 4))) => '(4 3 2 1))
      (check-error (parse (do-parsec (.many (.satisfy (cut > <> 2))) (.eof)) (Stream (make-countdown 4)))
                   "line 1, column 9: expected the end of the input, but found 2"))
    (test-case "tokens that describe themselves"
      (check-error (parse (do-parsec (.satisfy number?)) [(make-word "hello")])
                   "line 1, column 1: unexpected the word hello"))))

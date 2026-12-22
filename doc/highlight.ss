;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Syntax highlighting of the examples of the docs: (highlight-code language text) gives
;;; the HTML of the block, <pre><code class="language-…">, with spans of classes hl-*
;;; (doc/highlight.css), or #f when it doesn't know the language.
;;;
;;; Scheme is Gerbil's: comments, strings, characters, numbers, #t and such, keywords
;;; (name:), types and module paths (:std/format), the special forms, the names that a
;;; def defines, and => . An example with prompts ("> ") is a REPL transcript: the input
;;; is highlighted, and the results are dimmed. Shell gets its prompts ("$ "), comments
;;; and strings, and dimmed output. JavaScript and TypeScript, C, JSON and Haskell share a
;;; lexer, with the comments, strings, keywords and constants of each (lexicons).
;;; Text, and the languages it doesn't know, such as mermaid, stay as they are.
(export highlight-code)

;;; HTML

(def (escape-into out text)
  (string-for-each
   (lambda (c)
     (case c
       ((#\<) (write-string "&lt;" out))
       ((#\>) (write-string "&gt;" out))
       ((#\&) (write-string "&amp;" out))
       ((#\") (write-string "&quot;" out))
       (else (write-char c out))))
   text))

(def (span out class text)
  (if class
    (begin
      (write-string "<span class=\"hl-" out)
      (write-string class out)
      (write-string "\">" out)
      (escape-into out text)
      (write-string "</span>" out))
    (escape-into out text)))

(def (prefix? prefix string)
  (let ((n (string-length string)) (k (string-length prefix)))
    (and (>= n k) (string=? (substring string 0 k) prefix))))

(def (split-lines text)
  (let loop ((start 0) (i 0) (lines []))
    (cond
     ((= i (string-length text)) (reverse (cons (substring text start i) lines)))
     ((char=? (string-ref text i) #\newline)
      (loop (+ i 1) (+ i 1) (cons (substring text start i) lines)))
     (else (loop start (+ i 1) lines)))))

;;; Scheme

(def special-forms
  (let (table (make-hash-table))
    (for-each (lambda (name) (hash-put! table name #t))
              '("lambda" "lambda%" "case-lambda" "let" "let*" "letrec" "letrec*" "let-values"
                "let*-values" "let-syntax" "letrec-syntax" "if" "cond" "case" "when" "unless"
                "begin" "begin-syntax" "begin-foreign" "begin-annotation" "import" "export"
                "set!" "and" "or" "quote" "quasiquote" "unquote" "syntax" "quasisyntax"
                "syntax-rules" "syntax-case" "with-syntax" "match" "match*" "with" "with*"
                "using" "parameterize" "try" "catch" "finally" "do" "while" "until" "for"
                "for*" "for/collect" "for/fold" "declare" "cond-expand" "include" "module"
                "interface" "implement" "delay" "delay-force" "make-promise" "guard"
                "unwind-protect" "dynamic-wind" "else" "=>" "values" "receive" "assert"
                "check" "test-suite" "test-case" "spawn" "spawn/name" "<-" "->" "!"))
    table))

(def (defining? name)
  (or (prefix? "def" name)))

(def (delimiter? c)
  (or (char-whitespace? c) (memv c '(#\( #\) #\[ #\] #\{ #\} #\" #\; #\' #\` #\,))))

(def (number-token? token)
  (and (with-catch (lambda (_) #f) (lambda () (string->number token))) #t))

(def (atom-class token head?)
  (let (n (string-length token))
    (cond
     ((member token '("#t" "#f" "#true" "#false" "#!void" "#!eof" "#!default" "#!optional"
                      "#!rest" "#!key" "#!unbound"))
      "const")
     ((number-token? token) "number")
     ((and (> n 1) (char=? (string-ref token (- n 1)) #\:) (not (char=? (string-ref token 0) #\:)))
      "kw")
     ((and (> n 1) (char=? (string-ref token 0) #\:)) "type")
     ((string=? token "=>") "special")
     ((and head? (or (hash-get special-forms token) (defining? token))) "special")
     (else #f))))

;; The end of the token of text that starts at i, for each kind of token.
(def (end-of-line text i)
  (let loop ((i i))
    (if (or (= i (string-length text)) (char=? (string-ref text i) #\newline)) i (loop (+ i 1)))))

(def (end-of-block-comment text i)
  (let loop ((i (+ i 2)))
    (cond
     ((>= (+ i 1) (string-length text)) (string-length text))
     ((and (char=? (string-ref text i) #\|) (char=? (string-ref text (+ i 1)) #\#)) (+ i 2))
     (else (loop (+ i 1))))))

(def (end-of-string text i)
  (let loop ((i (+ i 1)))
    (cond
     ((>= i (string-length text)) (string-length text))
     ((char=? (string-ref text i) #\\) (loop (+ i 2)))
     ((char=? (string-ref text i) #\") (+ i 1))
     (else (loop (+ i 1))))))

(def (end-of-atom text i)
  (let loop ((i i))
    (if (or (= i (string-length text)) (delimiter? (string-ref text i))) i (loop (+ i 1)))))

;; #\x, and #\space or #\x41: a character, then what isn't a delimiter
(def (end-of-char text i)
  (let (n (string-length text))
    (if (>= (+ i 2) n) n (end-of-atom text (+ i 3)))))

;; Writes the HTML of the Scheme in text.
(def (scheme-into out text)
  (let ((n (string-length text))
        (head? #f)          ; the next atom is the head of a form
        (naming #f))        ; after a def: #t for the next atom, 'form when it is (name ...)
    (let loop ((i 0))
      (when (< i n)
        (let* ((c (string-ref text i))
               (next (and (< (+ i 1) n) (string-ref text (+ i 1)))))
          (define (emit class end)
            (span out class (substring text i end))
            (loop end))
          (cond
           ((char-whitespace? c)
            (let (end (let ws ((j i)) (if (and (< j n) (char-whitespace? (string-ref text j))) (ws (+ j 1)) j)))
              (write-string (substring text i end) out)
              (loop end)))
           ((char=? c #\;) (emit "comment" (end-of-line text i)))
           ((and (char=? c #\#) (eqv? next #\|)) (emit "comment" (end-of-block-comment text i)))
           ((and (char=? c #\#) (eqv? next #\;)) (emit "comment" (+ i 2)))
           ((and (char=? c #\#) (eqv? next #\\)) (set! head? #f) (emit "string" (end-of-char text i)))
           ((char=? c #\") (set! head? #f) (set! naming #f) (emit "string" (end-of-string text i)))
           ((memv c '(#\( #\[ #\{))
            (set! head? #t)
            (when (eq? naming #t) (set! naming 'form))
            (emit "paren" (+ i 1)))
           ((memv c '(#\) #\] #\}))
            (set! head? #f) (set! naming #f)
            (emit "paren" (+ i 1)))
           ((and (char=? c #\,) (eqv? next #\@)) (emit "quote" (+ i 2)))
           ((memv c '(#\' #\` #\,)) (emit "quote" (+ i 1)))
           ((and (char=? c #\#) (memv next '(#\( #\[))) (emit "quote" (+ i 1)))
           (else
            (let* ((end (max (+ i 1) (end-of-atom text i)))
                   (token (substring text i end))
                   (class (cond
                           (naming (set! naming #f) "def")
                           (else (atom-class token head?)))))
              (when (and head? (defining? token)) (set! naming #t))
              (set! head? #f)
              (emit class end)))))))))

;; A REPL transcript: the lines that start with "> " are input, with those that continue
;; them with two spaces; the others are results.
(def (transcript-into out text)
  (let loop ((lines (split-lines text)) (input? #f) (first? #t))
    (unless (null? lines)
      (let (line (car lines))
        (unless first? (newline out))
        (cond
         ((prefix? "> " line)
          (span out "prompt" "> ")
          (scheme-into out (substring line 2 (string-length line)))
          (loop (cdr lines) #t #f))
         ((and input? (prefix? "  " line))
          (scheme-into out line)
          (loop (cdr lines) #t #f))
         ((string=? line "") (loop (cdr lines) #f #f))
         (else
          (span out "out" line)
          (loop (cdr lines) #f #f)))))))

(def (transcript? text)
  (find (cut prefix? "> " <>) (split-lines text)))

;;; Shell

(def (shell-line-into out line)
  (let ((n (string-length line)))
    (let loop ((i 0) (start 0))
      (define (flush) (escape-into out (substring line start i)))
      (cond
       ((= i n) (flush))
       ((and (char=? (string-ref line i) #\#)
             (or (= i 0) (char-whitespace? (string-ref line (- i 1)))))
        (flush) (span out "comment" (substring line i n)))
       ((memv (string-ref line i) '(#\" #\'))
        (let* ((quote (string-ref line i))
               (end (let find-end ((j (+ i 1)))
                      (cond ((>= j n) n)
                            ((char=? (string-ref line j) quote) (+ j 1))
                            (else (find-end (+ j 1)))))))
          (flush) (span out "string" (substring line i end))
          (loop end end)))
       (else (loop (+ i 1) start))))))

(def (shell-into out text)
  (let* ((lines (split-lines text))
         (prompts? (find (cut prefix? "$ " <>) lines)))
    (let loop ((lines lines) (first? #t) (continued? #f))
      (unless (null? lines)
        (let (line (car lines))
          (unless first? (newline out))
          (cond
           ((prefix? "$ " line)
            (span out "prompt" "$ ")
            (shell-line-into out (substring line 2 (string-length line))))
           ((or (not prompts?) continued?) (shell-line-into out line))
           (else (span out "out" line)))
          (loop (cdr lines) #f
                (and (> (string-length line) 0)
                     (char=? (string-ref line (- (string-length line) 1)) #\\))))))))

;;; Other languages: one lexer, with the comments, strings, keywords and constants of each

(defstruct lexicon
  (line-comments    ; the starts of a comment to the end of the line
   block-comment    ; (open . close), or #f
   quotes           ; the characters that quote strings
   keywords         ; word -> #t
   constants        ; word -> #t
   keys?            ; a string before a colon is a key, as in JSON
   preprocessor?    ; a line that starts with # is a directive, as in C
   word-chars))     ; the characters of words besides letters, digits and _

(def (word-table words)
  (let (table (make-hash-table))
    (for-each (lambda (word) (hash-put! table word #t)) words)
    table))

(def javascript
  (make-lexicon '("//") '("/*" . "*/") '(#\" #\' #\`)
                (word-table '("async" "await" "break" "case" "catch" "class" "const" "continue"
                              "debugger" "default" "delete" "do" "else" "export" "extends"
                              "finally" "for" "from" "function" "get" "if" "import" "in"
                              "instanceof" "let" "new" "of" "return" "set" "static" "super"
                              "switch" "this" "throw" "try" "typeof" "var" "void" "while"
                              "with" "yield" "interface" "type" "enum" "implements"))
                (word-table '("true" "false" "null" "undefined" "NaN" "Infinity"))
                #t #f '(#\$)))

(def c-language
  (make-lexicon '("//") '("/*" . "*/") '(#\" #\')
                (word-table '("auto" "break" "case" "char" "const" "continue" "default" "do"
                              "double" "else" "enum" "extern" "float" "for" "goto" "if"
                              "inline" "int" "long" "register" "restrict" "return" "short"
                              "signed" "sizeof" "static" "struct" "switch" "typedef" "union"
                              "unsigned" "void" "volatile" "while" "bool" "size_t"))
                (word-table '("NULL" "true" "false"))
                #f #t '()))

(def json
  (make-lexicon '() #f '(#\") (word-table '()) (word-table '("true" "false" "null"))
                #t #f '()))

(def haskell
  (make-lexicon '("--") '("{-" . "-}") '(#\")
                (word-table '("as" "case" "class" "data" "default" "deriving" "do" "else"
                              "forall" "hiding" "if" "import" "in" "infix" "infixl" "infixr"
                              "instance" "let" "module" "newtype" "of" "qualified" "then"
                              "type" "where"))
                (word-table '("True" "False" "Nothing" "Just" "Left" "Right"))
                #f #f '(#\')))

(def lexicons
  [["js" . javascript] ["javascript" . javascript] ["mjs" . javascript]
   ["ts" . javascript] ["typescript" . javascript]
   ["c" . c-language] ["h" . c-language] ["cpp" . c-language] ["c++" . c-language]
   ["json" . json]
   ["haskell" . haskell] ["hs" . haskell]])

(def (lexicon-into out text lex)
  (let ((n (string-length text)))
    (def (at? piece i)
      (let (k (string-length piece))
        (and (<= (+ i k) n) (string=? (substring text i (+ i k)) piece))))
    (def (word-char? c)
      (or (char-alphabetic? c) (char-numeric? c) (char=? c #\_) (memv c (lexicon-word-chars lex))))
    (def (end-of-word i)
      (if (and (< i n) (word-char? (string-ref text i))) (end-of-word (+ i 1)) i))
    ;; a string ends at its quote, or at the end of the line, but for `
    (def (end-of-quoted i quote)
      (let loop ((j (+ i 1)))
        (cond
         ((>= j n) n)
         ((char=? (string-ref text j) #\\) (loop (+ j 2)))
         ((char=? (string-ref text j) quote) (+ j 1))
         ((and (char=? (string-ref text j) #\newline) (not (char=? quote #\`))) j)
         (else (loop (+ j 1))))))
    (def (key? end)
      (let loop ((j end))
        (cond
         ((>= j n) #f)
         ((memv (string-ref text j) '(#\space #\tab)) (loop (+ j 1)))
         (else (char=? (string-ref text j) #\:)))))
    (let loop ((i 0) (line-start? #t))
      (when (< i n)
        (let (c (string-ref text i))
          (def (emit class end)
            (span out class (substring text i end))
            (loop end #f))
          (cond
           ((char=? c #\newline) (write-char c out) (loop (+ i 1) #t))
           ((char-whitespace? c) (write-char c out) (loop (+ i 1) line-start?))
           ((find (cut at? <> i) (lexicon-line-comments lex)) (emit "comment" (end-of-line text i)))
           ((and (lexicon-block-comment lex) (at? (car (lexicon-block-comment lex)) i))
            (let* ((open (car (lexicon-block-comment lex)))
                   (close (cdr (lexicon-block-comment lex)))
                   (end (let find-close ((j (+ i (string-length open))))
                          (cond ((>= j n) n)
                                ((at? close j) (+ j (string-length close)))
                                (else (find-close (+ j 1)))))))
              (emit "comment" end)))
           ((and line-start? (char=? c #\#) (lexicon-preprocessor? lex))
            (emit "special" (end-of-line text i)))
           ((memv c (lexicon-quotes lex))
            (let (end (end-of-quoted i c))
              (emit (if (and (lexicon-keys? lex) (key? end)) "kw" "string") end)))
           ((char-numeric? c) (emit "number" (max (+ i 1) (end-of-word i))))
           ((word-char? c)
            (let* ((end (end-of-word i))
                   (word (substring text i end)))
              (emit (cond
                     ((hash-get (lexicon-keywords lex) word) "special")
                     ((hash-get (lexicon-constants lex) word) "const")
                     (else #f))
                    end)))
           ((memv c '(#\( #\) #\[ #\] #\{ #\})) (emit "paren" (+ i 1)))
           (else (emit #f (+ i 1)))))))))

;;; Blocks

(def scheme-languages '("scheme" "gerbil" "lisp" "elisp" "scm" "ss" "racket" "clojure"))
(def shell-languages '("shell" "sh" "bash" "console" "zsh"))

;; A block without a language is Scheme when it starts like Scheme.
(def (looks-like-scheme? text)
  (let loop ((i 0))
    (cond
     ((= i (string-length text)) #f)
     ((char-whitespace? (string-ref text i)) (loop (+ i 1)))
     (else (or (memv (string-ref text i) '(#\( #\; #\[))
               (prefix? "> " (substring text i (string-length text))))))))

(def (highlight-code language text)
  (let* ((text (if (and (> (string-length text) 0)
                        (char=? (string-ref text (- (string-length text) 1)) #\newline))
                 (substring text 0 (- (string-length text) 1))
                 text))
         (kind (cond
                ((and language (member language scheme-languages)) 'scheme)
                ((and language (member language shell-languages)) 'shell)
                ((and language (assoc language lexicons)) 'lexicon)
                ((and (not language) (looks-like-scheme? text)) 'scheme)
                (else #f))))
    (and kind
         (call-with-output-string
           (lambda (out)
             (write-string "<pre><code class=\"language-" out)
             (escape-into out (or language "scheme"))
             (write-string "\">" out)
             (case kind
               ((scheme) (if (transcript? text) (transcript-into out text) (scheme-into out text)))
               ((shell) (shell-into out text))
               ((lexicon) (lexicon-into out text (cdr (assoc language lexicons)))))
             (write-string "\n</code></pre>\n" out))))))

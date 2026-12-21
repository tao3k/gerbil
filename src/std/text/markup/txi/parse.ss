;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; The Texinfo parser: a parsec grammar for the whole of a document, blocks and inlines.
;;; It is for the web, so @ifhtml and @ifnottex count, and @iftex and @ifinfo don't.
(import :std/text/parsec
        (only-in :std/string/misc string-split string-trim string-join string-index string-concatenate
                 string-concatenate-reverse)
        ../base/text
        ./ast)
(export parse-txi
        txi-node-id)

;;; What the document has defined so far: the macros, from their name to a macro, and the
;;; values of @set. node is the id for the next heading, from @node, or #f.
(defstruct txi-context
  ((macros : :t)
   (values : :t)
   (title  :? :string)
   (node   :? :string))
  final: #t)

(defstruct txi-macro
  ((parameters : :list)
   (body       : :string))
  final: #t)

;;; The nodes of the text, and the title of the document or #f. values is an alist of
;;; strings, as if the document had @set each.
(def (parse-txi (text : :string) (values : :list))
  (let (ctx (make-txi-context (make-hash-table-string) (list->hash-table-string values) #f #f))
    (let (nodes (parse DOCUMENT text user: ctx))
      (cons (txi-context-title ctx) nodes))))

;;; The id of a node or an anchor by its name, such as "string-ports" for "String-ports".
(def (txi-node-id (name : :string)) => :string
  (let (port (open-output-string))
    (string-for-each
     (lambda ((c : :char)) => :void
       (cond
        ((char-whitespace? c) (write-char #\- port))
        ((or (char-alphabetic? c) (char-numeric? c) (memv c '(#\- #\_)))
         (write-char (char-downcase c) port))
        (else (void))))
     (string-trim name))
    (get-output-string port)))

;;; The kinds of commands.

(def headings
  '(("top" . 1) ("chapter" . 1) ("unnumbered" . 1) ("appendix" . 1) ("majorheading" . 1)
    ("chapheading" . 1) ("section" . 2) ("unnumberedsec" . 2) ("appendixsec" . 2) ("heading" . 2)
    ("subsection" . 3) ("unnumberedsubsec" . 3) ("appendixsubsec" . 3) ("subheading" . 3)
    ("subsubsection" . 4) ("unnumberedsubsubsec" . 4) ("appendixsubsubsec" . 4)
    ("subsubheading" . 4)))

;; Lines that say nothing about the text: of the printed book, the indices, or comments.
(def ignored-lines
  '("c" "comment" "cindex" "findex" "vindex" "kindex" "pindex" "tindex" "defindex" "defcodeindex"
    "syncodeindex" "synindex" "printindex" "setfilename" "finalout" "contents" "shortcontents"
    "summarycontents" "page" "need" "vskip" "sp" "noindent" "indent" "include" "author"
    "title" "subtitle" "documentencoding" "documentlanguage" "setchapternewpage" "paragraphindent"
    "exampleindent" "firstparagraphindent" "headings" "everyheading" "everyfooting" "smallbook"
    "afourpaper" "dircategory" "insertcopying" "refill" "raisesections" "lowersections"
    "tableindent"))

(def ignored-environments
  '("ignore" "menu" "detailmenu" "direntry" "titlepage" "copying" "documentdescription" "tex"
    "iftex" "ifinfo" "ifplaintext" "ifxml" "ifdocbook" "ifnothtml" "html" "xml" "docbook"))

;; Environments that count or not by a value of @set.
(def conditional-environments '("ifset" "ifclear"))

;; Environments that are only their contents here.
(def transparent-environments
  '("ifhtml" "ifnottex" "ifnotinfo" "ifnotplaintext" "ifnotxml" "ifnotdocbook"
    "group" "cartouche" "flushleft" "flushright" "raggedright"))

(def example-environments
  '("example" "smallexample" "lisp" "smalllisp" "display" "smalldisplay" "format" "smallformat"))

(def list-environments
  '("itemize" "enumerate" "table" "ftable" "vtable" "multitable"))

;; The definitions whose category is on the line, and the category of the others.
(def definition-commands
  '(("deffn" . #f) ("defvr" . #f) ("deftp" . #f) ("defop" . #f) ("defcv" . #f)
    ("defun" . "Function") ("defmac" . "Macro") ("defspec" . "Special Form")
    ("defvar" . "Variable") ("defopt" . "User Option")))

(def (definition-line-command (name : :string)) => :boolean
  (let (n (string-length name))
    (and (fx> n 1) (char=? (string-ref name (fx- n 1)) #\x)
         (assoc (substring name 0 (fx- n 1)) definition-commands)
         #t)))

(def (ignored-line? ctx (name : :string)) => :boolean
  (and (or (member name ignored-lines)
           (member name '("set" "clear")) ; which line-command obeys
           ;; the entries of an index of @defindex: @opindex for op
           (and (fx> (string-length name) 5)
                (string=? (substring name (fx- (string-length name) 5) (string-length name)) "index")))
       #t))

;; Whether a line that starts with this command ends the paragraph before it.
(def (block-command? ctx (name : :string)) => :boolean
  (and (or (assoc name headings)
           (member name ignored-environments)
           (member name transparent-environments)
           (member name conditional-environments)
           (member name example-environments)
           (member name list-environments)
           (assoc name definition-commands)
           (definition-line-command name)
           (member name '("node" "end" "item" "itemx" "headitem" "tab" "quotation"
                          "smallquotation" "verbatim" "macro" "rmacro" "settitle" "bye")))
       #t))

;; The nodes that @command{text} makes, from those of the text.
(def code-commands '("code" "samp" "kbd" "key" "file" "command" "option" "env" "verb" "t" "indicateurl" "email"))
(def emphasis-commands '("var" "emph" "i" "dfn" "cite" "slanted" "sansserif"))
(def strong-commands '("b" "strong"))
(def plain-commands '("r" "asis" "w" "acronym" "abbr" "sc" "titlefont" "dmn"))

(def symbols
  '(("dots" . "…") ("enddots" . "…") ("bullet" . "•") ("copyright" . "©")
    ("registeredsymbol" . "®") ("minus" . "−") ("result" . "⇒") ("expansion" . "↦")
    ("print" . "⊣") ("error" . "error→") ("equiv" . "≡") ("point" . "⋆") ("tie" . "\xa0;")
    ("TeX" . "TeX") ("LaTeX" . "LaTeX") ("lbracechar" . "{") ("rbracechar" . "}")
    ("atchar" . "@") ("comma" . ",") ("arrow" . "→") ("geq" . "≥") ("leq" . "≤")
    ("quotedblleft" . "“") ("quotedblright" . "”") ("quoteleft" . "‘") ("quoteright" . "’")))

;; The letters of each accent, and what they are with it. Others get the combining accent.
(def accents
  '((#\' "aeiouycnAEIOUYCN" "áéíóúýćńÁÉÍÓÚÝĆŃ" #\x301)
    (#\` "aeiouAEIOU" "àèìòùÀÈÌÒÙ" #\x300)
    (#\^ "aeiouAEIOU" "âêîôûÂÊÎÔÛ" #\x302)
    (#\" "aeiouyAEIOU" "äëïöüÿÄËÏÖÜ" #\x308)
    (#\~ "anoANO" "ãñõÃÑÕ" #\x303)
    (#\, "csCS" "çşÇŞ" #\x327)))

(def (accented (entry : :list) (letter : :char)) => :string
  (with ([_ letters result combining] entry)
    (let (i (string-index letters letter))
      (if i (string (string-ref result i)) (string letter combining)))))

;;; Nodes.

(def (text-node (str : :string)) => markup-node
  (make-txi-text [] [] #f str))

(def (soft-break) => markup-node
  (make-txi-soft-break [] [] #f))

(def (space-node? node) => :boolean
  (or (txi-soft-break? node)
      (and (txi-text? node)
           (let (text (markup-textual-text node))
             (let loop ((i 0))
               (or (fx= i (string-length text))
                   (and (char-whitespace? (string-ref text i)) (loop (fx+ i 1)))))))))

(def (drop-spaces (nodes : :list)) => :list
  (cond
   ((and (pair? nodes) (space-node? (car nodes))) (drop-spaces (cdr nodes)))
   (else nodes)))

;; The nodes in order, from those of the loops below, which are last first: without white
;; space at the ends, and with each run of text as one node.
(def (finish-inlines (nodes : :list)) => :list
  (let* ((nodes (join-text (drop-spaces (reverse (drop-spaces nodes)))))
         (nodes (trim-first nodes string-trim-prefix-space))
         (nodes (reverse (trim-first (reverse nodes) string-trim-suffix-space))))
    nodes))

(def (trim-first (nodes : :list) (trim : :procedure)) => :list
  (if (and (pair? nodes) (txi-text? (car nodes)))
    (cons (text-node (trim (markup-textual-text (car nodes)))) (cdr nodes))
    nodes))

(def (string-trim-prefix-space (str : :string)) => :string
  (let loop ((i 0))
    (if (and (fx< i (string-length str)) (char-whitespace? (string-ref str i)))
      (loop (fx+ i 1))
      (substring str i (string-length str)))))

(def (string-trim-suffix-space (str : :string)) => :string
  (let loop ((i (string-length str)))
    (if (and (fx> i 0) (char-whitespace? (string-ref str (fx- i 1))))
      (loop (fx- i 1))
      (substring str 0 i))))

(def (join-text (nodes : :list)) => :list
  (let loop ((rest nodes) (texts []) (result [])) => :list
    (def (flush) => :list
      (if (null? texts) result (cons (text-node (string-concatenate-reverse texts)) result)))
    (cond
     ((null? rest) (reverse (flush)))
     ((txi-text? (car rest))
      (loop (cdr rest) (cons (markup-textual-text (car rest)) texts) result))
     (else (loop (cdr rest) [] (cons (car rest) (flush)))))))

;; Code has no markup in it here: @code{(f @var{x})} is `(f x)`.
(def (plain-text (nodes : :list)) => :string
  (string-map (lambda ((c : :char)) => :char (if (char=? c #\newline) #\space c))
              (inline-string-content nodes)))

(def (code-node (text : :string)) => markup-node
  (make-txi-verbatim [] [] #f text))

(def (wrap (command : :string) (nodes : :list)) => :list
  (cond
   ((null? nodes) [])
   ((member command code-commands) [(code-node (plain-text nodes))])
   ((member command emphasis-commands) [(make-txi-emph [] [] #f nodes)])
   ((member command strong-commands) [(make-txi-strong [] [] #f nodes)])
   (else nodes)))

(def (id-attribute (id : :string)) => :list
  [(make-markup-attribute "id" id)])

;; The arguments of a command, from what is in its braces: apart at each comma that isn't in
;; other braces. #f stands for an empty one.
(def (split-arguments (text : :string)) => :list
  (let (n (string-length text))
    (def (argument start end)
      (let (text (string-trim (substring text start end)))
        (and (not (string=? text "")) text)))
    (let loop ((i 0) (start 0) (depth 0) (result [])) => :list
      (cond
       ((fx>= i n) (reverse (cons (argument start (fxmin n i)) result)))
       ((char=? (string-ref text i) #\@) (loop (fx+ i 2) start depth result))
       ((char=? (string-ref text i) #\{) (loop (fx+ i 1) start (fx+ depth 1) result))
       ((char=? (string-ref text i) #\}) (loop (fx+ i 1) start (fx- depth 1) result))
       ((and (fx= depth 0) (char=? (string-ref text i) #\,))
        (loop (fx+ i 1) (fx+ i 1) depth (cons (argument start i) result)))
       (else (loop (fx+ i 1) start depth result))))))

(def (nth-argument (arguments : :list) (i : :fixnum))
  (and (fx< i (length arguments)) (list-ref arguments i)))

;; Text with @@, @{ and @} as the characters.
(def (unescape (text : :string)) => :string
  (let loop ((chars (string->list text)) (result [])) => :string
    (match chars
      ([#\@ (? (cut memv <> '(#\@ #\{ #\})) c) . rest] (loop rest (cons c result)))
      ([c . rest] (loop rest (cons c result)))
      (else (list->string (reverse result))))))

;; The nodes of a piece of Texinfo, such as the title in a reference.
(def (parse-inlines ctx (text : :string) code?) => :list
  (parse (do-parsec (inlines 'braces/end code? [])) text user: ctx))

;; @ref{node, , title, info file, manual}: a link to the node, with the best title it has.
(def (reference-nodes ctx (command : :string) (arguments : :list) code?) => :list
  (let* ((node (or (nth-argument arguments 0) ""))
         (title (or (nth-argument arguments 2) (nth-argument arguments 1) node))
         (link (make-txi-link [] [] #f (parse-inlines ctx title code?)
                              (string-append "#" (txi-node-id (unescape node))) #f)))
    (cond
     ((string=? command "pxref") [(text-node "see ") link])
     ((string=? command "xref") [(text-node "See ") link])
     (else [link]))))

;; @uref{url, text, replacement}
(def (url-nodes ctx (arguments : :list) code?) => :list
  (let* ((url (or (nth-argument arguments 0) ""))
         (text (or (nth-argument arguments 2) (nth-argument arguments 1))))
    [(make-txi-link [] [] #f
                    (if text (parse-inlines ctx text code?) [(text-node (unescape url))])
                    (unescape url) #f)]))

;; The body of a macro with \parameter\ replaced by the arguments, and \\ by \.
(def (expand-macro (macro : txi-macro) (arguments : :list)) => :string
  (let loop ((parts (string-split macro.body #\\)) (inside? #f) (result [])) => :string
    (cond
     ((null? parts) (string-concatenate-reverse result))
     ((not inside?) (loop (cdr parts) #t (cons (car parts) result)))
     ((string=? (car parts) "") (loop (cdr parts) #f (cons "\\" result)))
     (else
      (let find ((names macro.parameters) (arguments arguments))
        (cond
         ((null? names) (error "Texinfo macro: no such parameter" (car parts)))
         ((equal? (car names) (car parts))
          (loop (cdr parts) #f (cons (or (and (pair? arguments) (car arguments)) "") result)))
         (else (find (cdr names) (if (pair? arguments) (cdr arguments) [])))))))))

;; Whether the line starts the environment.
(def (opens? (line : :string) (name : :string)) => :boolean
  (let ((line (string-trim line)) (command (string-append "@" name)))
    (and (string-prefix? command line)
         (or (fx= (string-length line) (string-length command))
             (not (char-alphabetic? (string-ref line (string-length command))))))))

(def (not-newline? c) (not (char=? c #\newline)))
(def (blank? c) (and (memv c '(#\space #\tab #\return)) #t))

;;; The grammar. mode says where inlines end:
;;;   line       at the end of the line
;;;   paragraph  at a blank line, or a line with a block command
;;;   braces     at the closing brace, or for braces/end at the end of the input
;;;   cell       at @tab, @item or @end
;;;   example    at @end, and each line break is kept
;;; code? is for inside @code and examples, where `` -- and '' stay as they are.
(def-parsec-bnf
  DOCUMENT ::=
    ;; \input texinfo, for TeX
    (.optional (.try (.>> (.string "\\input") LINE)))
    nodes <- (blocks [])
    (.eof)
    (.return nodes)

  ;; The name of the command that is next, or #f. Nothing is consumed.
  COMMAND-AHEAD ::=
    (.look-ahead (.option #f (.try (.>> (.char #\@) (.take-while1 char-alphabetic?)))))

  LINE ::=
    text <- (.take-while not-newline?)
    (.optional (.char #\newline))
    (.return text)

  BLANKS ::= (.take-while blank?)

  BLANK-LINE ::= (.try (.>> BLANKS (.char #\newline)))

  ;; The blocks up to the end, or the @end, @item or @tab that isn't one of theirs.
  (blocks result) ::=
    (.skip-many BLANK-LINE)
    ctx <- (.user)
    name <- COMMAND-AHEAD
    c <- (.peek-token)
    (cond
     ((eof-object? c) (.return (reverse result)))
     ((not name) (paragraph result))
     ((or (member name '("end" "item" "itemx" "headitem" "tab")) (definition-line-command name))
      (.return (reverse result)))
     ((string=? name "bye") (.>> (.take-while (lambda (c) #t)) (.return (reverse result))))
     ((or (ignored-line? ctx name) (block-command? ctx name))
      (do-parsec
        nodes <- (block-command name)
        (blocks (append (reverse nodes) result))))
     (else (paragraph result)))

  (paragraph result) ::=
    nodes <- (inlines 'paragraph #f [])
    (blocks (if (null? nodes)
              result
              (cons (make-txi-paragraph [] [] #f nodes) result)))

  (block-command name) ::=
    (.char #\@)
    (.string name)
    ctx <- (.user)
    (cond
     ((ignored-line? ctx name) (line-command name))
     ((assoc name headings) => (lambda (entry) (heading (cdr entry))))
     ((member name ignored-environments) (.>> (raw-until-end name []) (.return [])))
     ((member name conditional-environments) (conditional name))
     ((member name transparent-environments)
      (do-parsec
        LINE
        nodes <- (blocks [])
        (end-of name)
        (.return nodes)))
     ((member name example-environments) (example name))
     ((assoc name definition-commands) => (lambda (entry) (definition name (cdr entry))))
     (else
      (case (string->symbol name)
        ((node) (.>>= LINE (lambda (line)
                             (set! (txi-context-node ctx) (txi-node-id (car (string-split line #\,))))
                             (.return []))))
        ((settitle) (.>>= LINE (lambda (line)
                                 (set! (txi-context-title ctx) (string-trim line))
                                 (.return []))))
        ((macro rmacro) (macro-definition name))
        ((verbatim)
         (do-parsec
           LINE
           text <- (raw-until-end name [])
           (.return [(make-txi-code-block [] [] #f text #f)])))
        ((quotation smallquotation)
         (do-parsec
           LINE
           nodes <- (blocks [])
           (end-of name)
           (.return [(make-txi-block-quote [] [] #f nodes)])))
        ((itemize)
         (do-parsec
           LINE
           items <- (items [])
           (end-of name)
           (.return [(make-txi-bullet-list [] [] #f items #f "-")])))
        ((enumerate) ENUMERATE)
        ((table ftable vtable) (table name))
        ((multitable)
         (do-parsec
           LINE
           rows <- (rows [])
           (end-of name)
           (.return [(make-txi-table [] [] #f rows)])))
        (else (.throw "unexpected command" name)))))

  (end-of name) ::=
    (.skip-many BLANK-LINE)
    (.? (END name) (string-append "@end " name))
    LINE

  ;; @end with the whole of the name, up to what follows it.
  (END name) ::=
    (.try (do-parsec
            BLANKS (.string "@end") BLANKS (.string name) (.not (.letter))
            (.return #t)))

  ;; The text of the lines up to @end name, with everything in it as it is.
  (raw-until-end name lines) ::=
    end? <- (.option #f (END name))
    c <- (.peek-token)
    (cond
     (end? (.>> LINE (.return (string-concatenate-reverse lines))))
     ((eof-object? c) (.throw (string-append "there is no @end " name)))
     (else
      (do-parsec
        line <- LINE
        ;; conditionals can be in others of the same name
        inner <- (if (and (string-prefix? "if" name) (opens? line name))
                   (raw-until-end name [])
                   (.return ""))
        (raw-until-end name (cons* inner "\n" line lines)))))

  (heading level) ::=
    BLANKS
    ctx <- (.user)
    nodes <- (inlines 'line #f [])
    (let (node (txi-context-node ctx))
      (set! (txi-context-node ctx) #f)
      (.return [(make-txi-heading (if node (id-attribute node) []) [] #f nodes level)]))

  ;; @ifset name and @ifclear name.
  (conditional command) ::=
    ctx <- (.user)
    name <- LINE
    (if (eq? (string=? command "ifset")
             (and (hash-get (txi-context-values ctx) (string-trim name)) #t))
      (do-parsec
        nodes <- (blocks [])
        (end-of command)
        (.return nodes))
      (.>> (raw-until-end command []) (.return [])))

  ;; The rest of a line that has no text, after its command.
  (line-command name) ::=
    (cond
     ((string=? name "set") SET)
     ((string=? name "clear") CLEAR)
     (else (.>> LINE (.return []))))

  ;; All of such a line.
  (skip-line name) ::=
    (.char #\@)
    (.string name)
    (line-command name)

  CLEAR ::=
    ctx <- (.user)
    name <- LINE
    (begin
      (hash-remove! (txi-context-values ctx) (string-trim name))
      (.return []))

  SET ::=
    ctx <- (.user)
    BLANKS
    name <- (.take-while1 (lambda (c) (not (char-whitespace? c))))
    value <- LINE
    (begin
      (hash-put! (txi-context-values ctx) name (string-trim value))
      (.return []))

  (macro-definition command) ::=
    ctx <- (.user)
    BLANKS
    name <- (.take-while1 (lambda (c) (not (or (char-whitespace? c) (char=? c #\{)))))
    BLANKS
    parameters <- (.option "" BRACES-RAW)
    LINE
    body <- (raw-until-end command [])
    (begin
      (hash-put! (txi-context-macros ctx) name
                 (make-txi-macro (map string-trim (string-split parameters #\,))
                                 ;; the line break before @end isn't in it
                                 (substring body 0 (fxmax 0 (fx- (string-length body) 1)))))
      (.return []))

  ;; Examples in Gambit's manual, and most, are of a REPL or a shell. Only @lisp says what
  ;; it is, and @example with an argument.
  (example name) ::=
    argument <- LINE
    nodes <- (example-line [])
    (end-of name)
    (let* ((argument (string-trim argument))
           (language (cond
                      ((member name '("lisp" "smalllisp")) "lisp")
                      ((string=? argument "") #f)
                      (else (string-trim (car (string-split argument #\,)))))))
      (.return [(make-txi-code-block [] [] #f (inline-string-content nodes) language)]))

  ;; Lists.
  (items result) ::=
    SKIP-IGNORED
    name <- COMMAND-AHEAD
    (if (equal? name "item")
      (do-parsec
        (.string "@item")
        BLANKS
        nodes <- (blocks [])
        (items (cons (make-txi-list-item [] [] #f nodes) result)))
      (.return (reverse result)))

  SKIP-IGNORED ::=
    (.skip-many BLANK-LINE)
    ctx <- (.user)
    name <- COMMAND-AHEAD
    (if (and name (ignored-line? ctx name)) (.>> (skip-line name) SKIP-IGNORED) (.return #t))

  ENUMERATE ::=
    argument <- LINE
    items <- (items [])
    (end-of "enumerate")
    (let* ((argument (string-trim argument)) (number (string->number argument)))
      (.return [(make-txi-ordered-list [] [] #f items #f
                                       (if (or number (string=? argument "")) "1." (string-append argument "."))
                                       (or number 1))]))

  ;; @table @code: each term is as if in @code{...}.
  (table name) ::=
    BLANKS
    command <- (.option "asis" (.>> (.char #\@) (.take-while1 char-alphabetic?)))
    LINE
    children <- (table-items command [])
    (end-of name)
    (.return [(make-txi-definition-list [] [] #f children)])

  (table-items command result) ::=
    SKIP-IGNORED
    name <- COMMAND-AHEAD
    (cond
     ((member name '("item" "itemx"))
      (do-parsec
        (.string (string-append "@" name))
        BLANKS
        term <- (inlines 'line (and (member command code-commands) #t) [])
        nodes <- (blocks [])
        (table-items command
                     (let (result (cons (make-txi-term [] [] #f (wrap command term)) result))
                       (if (null? nodes)
                         result
                         (cons (make-txi-definition [] [] #f nodes) result))))))
     (else (.return (reverse result))))

  (rows result) ::=
    SKIP-IGNORED
    name <- COMMAND-AHEAD
    (if (member name '("item" "headitem"))
      (do-parsec
        (.string (string-append "@" name))
        cells <- (cells (string=? name "headitem") [])
        (rows (cons (make-txi-row [] [] #f cells (string=? name "headitem")) result)))
      (.return (reverse result)))

  (cells head? result) ::=
    nodes <- (inlines 'cell #f [])
    name <- COMMAND-AHEAD
    (let (result (cons (make-txi-cell [] [] #f nodes head? 'default) result))
      (if (equal? name "tab")
        (.>> (.string "@tab") (cells head? result))
        (.return (reverse result))))

  ;; Definitions.
  (definition name category) ::=
    line <- (definition-line category)
    lines <- (more-definition-lines (string-append name "x") category [])
    nodes <- (blocks [])
    (end-of name)
    (.return [(make-txi-definition-block
               [] [] #f
               (append (cons line lines)
                       (if (null? nodes) [] [(make-txi-definition [] [] #f nodes)])))])

  (more-definition-lines command category result) ::=
    SKIP-IGNORED
    name <- COMMAND-AHEAD
    (if (equal? name command)
      (do-parsec
        (.string (string-append "@" command))
        line <- (definition-line category)
        (more-definition-lines command category (cons line result)))
      (.return (reverse result)))

  (definition-line category) ::=
    BLANKS
    category <- (if category (.return category) DEFINITION-WORD)
    BLANKS
    name <- DEFINITION-WORD
    BLANKS
    arguments <- (inlines 'line #t [])
    (.return (make-txi-definition-line
              (id-attribute name) [] #f
              (join-text
               (append [(make-txi-strong [] [] #f [(text-node name)])]
                       (if (null? arguments) [] (cons (text-node " ") arguments))))
              category name arguments))

  ;; A word, or several in braces.
  DEFINITION-WORD ::=
    c <- (.peek-token)
    (if (eqv? c #\{)
      (do-parsec
        (.char #\{)
        nodes <- (inlines 'braces #t [])
        (.char #\})
        (.return (plain-text nodes)))
      (.liftM string-concatenate
              (.many1 (.choice (.take-while1 (lambda (c) (not (or (char-whitespace? c) (memv c '(#\@ #\{ #\}))))))
                               (.try (.>> (.char #\@) (.liftM string (.one-of "@{}"))))))))

  ;; Inlines.
  (inlines mode code? result) ::=
    ctx <- (.user)
    c <- (.peek-token)
    (cond
     ((eof-object? c)
      (if (eq? mode 'braces)
        (.throw "there is no closing brace")
        (.return (finish mode result))))
     ((char=? c #\newline)
      (case mode
        ((line) (.>> (.any-token) (.return (finish mode result))))
        ((example) (.>> (.any-token)
                        (example-line (cons (text-node "\n") result))))
        ((paragraph) (.>> (.any-token) (after-paragraph-line result)))
        (else (.>> (.any-token) (inlines mode code? (cons (soft-break) result))))))
     ((char=? c #\})
      (if (eq? mode 'braces)
        (.return (finish mode result))
        (.throw "a closing brace without an opening one")))
     ((char=? c #\{) (.throw "a brace without a command"))
     ((char=? c #\@)
      (do-parsec
        name <- COMMAND-AHEAD
        (if (or (and (eq? mode 'cell) (member name '("tab" "item" "headitem" "end")))
                (and (eq? mode 'example) (equal? name "end")))
          (.return (finish mode result))
          (do-parsec
            nodes <- (inline-command code?)
            (inlines mode code? (append (reverse nodes) result))))))
     ((and (not code?) (memv c '(#\` #\' #\-)))
      (do-parsec
        node <- PUNCTUATION
        (inlines mode code? (cons node result))))
     (else
      (do-parsec
        text <- (.take-while1 (if code? code-text? text?))
        (inlines mode code? (cons (text-node text) result)))))

  (after-paragraph-line result) ::=
    ctx <- (.user)
    blank? <- (.look-ahead (.option #f (.>> BLANK-LINE (.return #t))))
    name <- COMMAND-AHEAD
    (cond
     ((or blank? (and name (block-command? ctx name))) (.return (finish 'paragraph result)))
     ((and name (ignored-line? ctx name)) (.>> (skip-line name) (after-paragraph-line result)))
     (else (inlines 'paragraph #f (cons (soft-break) result))))

  ;; At the start of a line in an example.
  (example-line result) ::=
    ctx <- (.user)
    name <- COMMAND-AHEAD
    (cond
     ((and name (ignored-line? ctx name)) (.>> (skip-line name) (example-line result)))
     ((equal? name "group") (.>> LINE (example-line result)))
     ;; the text counts, but not that it is without the indentation of the example
     ((equal? name "exdent") (.>> (.string "@exdent") (.>> BLANKS (inlines 'example #t result))))
     ((equal? name "end")
      (do-parsec
        group? <- (.option #f (END "group"))
        (if group?
          (.>> LINE (example-line result))
          (.return (finish 'example result)))))
     (else (inlines 'example #t result)))

  PUNCTUATION ::=
    (.choice (.>> (.try (.string "``")) (.return (text-node "“")))
             (.>> (.try (.string "''")) (.return (text-node "”")))
             (.>> (.try (.string "---")) (.return (text-node "—")))
             (.>> (.try (.string "--")) (.return (text-node "–")))
             (.liftM (lambda (c) (text-node (string c))) (.any-token)))

  ;; A command with its argument, as a list of nodes.
  (inline-command code?) ::=
    (.char #\@)
    c <- (.peek-token)
    (cond
     ((eof-object? c) (.throw "a command without a name"))
     ((char-alphabetic? c)
      (do-parsec
        name <- (.take-while1 char-alphabetic?)
        (named-command name code?)))
     (else
      (do-parsec
        (.any-token)
        (case c
          ((#\@ #\{ #\} #\. #\! #\? #\&) (.return [(text-node (string c))]))
          ((#\space #\tab #\newline) (.return [(make-txi-nonbreaking-space [] [] #f)]))
          ((#\*) (.return [(make-txi-hard-break [] [] #f)]))
          ((#\: #\- #\/) (.return []))
          (else
           (let (accent (assv c accents))
             (if accent
               (.liftM (lambda (letter) [(text-node (accented accent letter))])
                       (.or (.between (.char #\{) (.char #\}) (.letter)) (.letter)))
               (.throw "unknown command" (string #\@ c)))))))))

  (named-command name code?) ::=
    ctx <- (.user)
    (cond
     ((assoc name symbols) => (lambda (entry) (.>> (.string "{}") (.return [(text-node (cdr entry))]))))
     ((hash-get (txi-context-macros ctx) name)
      => (lambda (macro)
           (do-parsec
             argument <- BRACES-RAW
             (.return (parse-inlines ctx
                                     (expand-macro macro
                                                   (if (fx= (length (txi-macro-parameters macro)) 1)
                                                     [argument]
                                                     (split-arguments argument)))
                                     code?)))))
     ((or (member name code-commands) (member name emphasis-commands)
          (member name strong-commands) (member name plain-commands))
      (do-parsec
        (.char #\{)
        nodes <- (inlines 'braces (or code? (and (member name code-commands) #t)) [])
        (.char #\})
        (.return (wrap name nodes))))
     (else
      (do-parsec
        argument <- BRACES-RAW
        (case (string->symbol name)
          ((value)
           (let (value (hash-get (txi-context-values ctx) (string-trim argument)))
             (if value
               (.return [(text-node value)])
               (.throw "no such value" argument))))
          ((math) (.return [(make-txi-inline-math [] [] #f (unescape argument))]))
          ((anchor) (.return [(make-txi-span (id-attribute (txi-node-id (unescape argument))) [] #f [])]))
          ((ref xref pxref) (.return (reference-nodes ctx name (split-arguments argument) code?)))
          ((uref url) (.return (url-nodes ctx (split-arguments argument) code?)))
          ((U) (.return [(text-node (string (integer->char (string->number (string-trim argument) 16))))]))
          (else (.throw "unknown command" (string-append "@" name)))))))

  ;; What is in the braces, as it is.
  BRACES-RAW ::=
    (.char #\{)
    (braces-raw 0 [])

  (braces-raw depth result) ::=
    c <- (.any-token)
    (case c
      ((#\@)
       (do-parsec
         next <- (.peek-token)
         (if (memv next '(#\@ #\{ #\}))
           (.>> (.any-token) (braces-raw depth (cons* next #\@ result)))
           (braces-raw depth (cons #\@ result)))))
      ((#\{) (braces-raw (fx+ depth 1) (cons c result)))
      ((#\})
       (if (fx= depth 0)
         (.return (list->string (reverse result)))
         (braces-raw (fx- depth 1) (cons c result))))
      (else (braces-raw depth (cons c result)))))

(def (finish mode result)
  (if (memq mode '(example braces braces/end))
    (join-text (reverse result))
    (finish-inlines result)))

(def (text? c)
  (not (memv c '(#\@ #\{ #\} #\newline #\` #\' #\-))))

(def (code-text? c)
  (not (memv c '(#\@ #\{ #\} #\newline))))

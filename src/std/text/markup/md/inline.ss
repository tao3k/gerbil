;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Markdown inlines, as md nodes. A parsec grammar turns the text into tokens:
;;; nodes, and the runs of * _ ~ that may become emphasis. The "process emphasis"
;;; algorithm of CommonMark (https://spec.commonmark.org/0.31.2/#emphasis-and-strong-emphasis)
;;; then pairs up those runs.
(import (only-in :gerbil/core/runtime char-set:punctuation char-set-contains?)
        :std/text/parsec
        (only-in ../base/text normalize-reference-label)
        ./ast
        ./dialect)
(export md-inlines
        md-label
        (struct-out md-link-target))

;;; Where a reference definition points.
(defstruct md-link-target
  ((destination : :string)
   (title       :? :string))
  final: #t)

;;; The text being parsed, the link reference definitions of the document, from
;;; md-label to md-link-target, and the dialect.
(defstruct inline-context
  ((text       : :string)
   (references : :t)
   (dialect    : md-dialect))
  final: #t)

;;; A run of delimiters. count goes down as they are used.
(defstruct delimiter-run
  ((char   : :char)
   (count  : :fixnum)
   (length : :fixnum)
   (open?  : :boolean)
   (close? : :boolean))
  final: #t)

;;; An opener on the stack, with the nodes after it, last first.
(defstruct opener
  ((run   : delimiter-run)
   (nodes : List))
  final: #t)

;;; A link label as CommonMark matches them: case folded, with white space as one space.
(def (md-label (label : :string)) => :string
  (let loop ((p 0) (space? #f) (chars [])) => :string
    (if (fx= p (string-length label))
      (list->string (reverse chars))
      (let (c (string-ref label p))
        (if (char-whitespace? c)
          (loop (fx+ p 1) (pair? chars) chars)
          (loop (fx+ p 1) #f
                (cons (char-foldcase c) (if space? (cons #\space chars) chars))))))))

(def (text-node (str : :string)) => markup-text
  (make-md-text [] [] #f str))

(def (ascii-punctuation? (c : :char)) => :boolean
  (let (n (char->integer c))
    (or (fx<= 33 n 47) (fx<= 58 n 64) (fx<= 91 n 96) (fx<= 123 n 126))))

(def (punctuation? (c : :char)) => :boolean
  (or (ascii-punctuation? c) (char-set-contains? char-set:punctuation c)))

(def (alnum? (c : :char)) => :boolean
  (or (char-alphabetic? c) (char-numeric? c)))

(def (ordinary? (c : :char)) => :boolean
  (case c
    ((#\\ #\` #\* #\_ #\~ #\^ #\= #\$ #\[ #\] #\! #\< #\& #\newline) #f)
    (else #t)))

;;; Keep spaces within a line in the same text run as the surrounding words.
;;; At a line boundary the spaces belong to the break, not the text.
(def (trim-end-spaces (str : :string)) => :string
  (let (n (string-length str))
    (let loop ((end n))
      (cond
       ((and (> end 0) (char=? (string-ref str (1- end)) #\space)) (loop (1- end)))
       ((= end n) str)
       (else (substring str 0 end))))))

(def (line-break (text : :string)
                 (pos  : :fixnum))
  (if (and (>= pos 2)
           (char=? (string-ref text (- pos 1)) #\space)
           (char=? (string-ref text (- pos 2)) #\space))
    (make-md-hard-break [] [] #f)
    (make-md-soft-break [] [] #f)))

;;; Named entities that the docs use; others stay as they are.
(def entities
  '(("amp" . "&") ("lt" . "<") ("gt" . ">") ("quot" . "\"") ("apos" . "'")
    ("nbsp" . "\xa0;") ("copy" . "©") ("reg" . "®") ("mdash" . "—") ("ndash" . "–")
    ("hellip" . "…") ("larr" . "←") ("rarr" . "→") ("times" . "×")))

(def (scheme-char? (c : :char)) => :boolean
  (or (char-alphabetic? c) (char-numeric? c) (and (memv c '(#\+ #\. #\-)) #t)))

(def (url-char? (c : :char)) => :boolean
  (not (or (char-whitespace? c) (memv c '(#\< #\>)))))

(def (email? (str : :string)) => :boolean
  (let (at (let loop ((i 0)) (cond ((fx= i (string-length str)) #f)
                                     ((char=? (string-ref str i) #\@) i)
                                     (else (loop (fx+ i 1))))))
    (and at (fx> at 0) (fx< (fx+ at 1) (string-length str)))))

(def (uri? (str : :string)) => :boolean
  (let (colon (let loop ((i 0)) (cond ((fx= i (string-length str)) #f)
                                        ((char=? (string-ref str i) #\:) i)
                                        ((scheme-char? (string-ref str i)) (loop (fx+ i 1)))
                                        (else #f))))
    (and colon (fx<= 2 colon 32) (char-alphabetic? (string-ref str 0)))))

;;; The runs of delimiters, flanking as in CommonMark. The runs of ~ ^ = are only
;;; delimiters in a dialect that has strikethrough or subscript, superscript or mark.
(def (delimiter-token (text    : :string)
                      (start   : :fixnum)
                      (end     : :fixnum)
                      (dialect : md-dialect)) => delimiter-run
  (let* ((c (string-ref text start))
         (before (if (fx= start 0) #\space (string-ref text (fx- start 1))))
         (after (if (fx= end (string-length text)) #\space (string-ref text end)))
         (left? (and (not (char-whitespace? after))
                     (or (not (punctuation? after))
                         (char-whitespace? before) (punctuation? before))))
         (right? (and (not (char-whitespace? before))
                      (or (not (punctuation? before))
                          (char-whitespace? after) (punctuation? after))))
         (n (fx- end start)))
    (cond
     ((char=? c #\_)
      (make-delimiter-run c n n
                          (and left? (or (not right?) (punctuation? before)))
                          (and right? (or (not left?) (punctuation? after)))))
     ((char=? c #\*) (make-delimiter-run c n n left? right?))
     ((case c
        ((#\~) (or (and (fx= n 2) (md-dialect-strikethrough? dialect))
                   (and (fx= n 1) (or (md-dialect-subscript? dialect)
                                      (md-dialect-strikethrough? dialect)))))
        ((#\^) (and (fx= n 1) (md-dialect-superscript? dialect)))
        ((#\=) (and (fx= n 2) (md-dialect-mark? dialect)))
        (else #f))
      (make-delimiter-run c n n left? right?))
     (else (make-delimiter-run c n n #f #f)))))

(def-parsec-bnf
  INLINES ::= (.many INLINE)

  INLINE ::=
    ctx <- (.user)
    c <- (.peek-token)
    (let (dialect (inline-context-dialect ctx))
      (case c
        ((#\\) ESCAPE)
        ((#\`) (.or (.try CODE) BACKTICKS))
        ((#\* #\_ #\~ #\^ #\=) DELIMITERS)
        ((#\$) (if (md-dialect-math? dialect) (.or (.try MATH) (one-char "$")) (one-char "$")))
        ((#\[) (.choice (if (md-dialect-wiki-links? dialect) (.try WIKI-LINK) (.zero))
                        (if (md-dialect-footnotes? dialect) (.try FOOTNOTE-REFERENCE) (.zero))
                        (.try LINK)
                        (one-char "[")))
        ((#\!) (.or (.try IMAGE) (one-char "!")))
        ((#\<) (.choice (.try AUTOLINK)
                        (if (md-dialect-raw-html? dialect) (.try HTML) (.zero))
                        (one-char "<")))
        ((#\&) (.or (.try ENTITY) (one-char "&")))
        ((#\newline)
         (do-parsec
           pos <- (.xoff)
           (.any-token)
           (.return (line-break (inline-context-text ctx) pos))))
        ((#\]) (one-char "]"))
        (else TEXT)))

  ;; A character that is only text here.
  (one-char str) ::= (.>> (.any-token) (.return (text-node str)))

  TEXT ::=
    str <- (.take-while1 ordinary?)
    next <- (.peek-token)
    (.return (text-node (if (or (eof-object? next) (eqv? next #\newline))
                          (trim-end-spaces str)
                          str)))

  ESCAPE ::=
    (.char #\\)
    c <- (.peek-token)
    (cond
     ((eof-object? c) (.return (text-node "\\")))
     ((char=? c #\newline) (.>> (.any-token) (.return (make-md-hard-break [] [] #f))))
     ((ascii-punctuation? c) (.>> (.any-token) (.return (text-node (string c)))))
     (else (.return (text-node "\\"))))

  BACKTICKS ::= (.liftM text-node (.take-while1 (cut char=? <> #\`)))

  ;; A code span ends with a run of exactly as many backticks.
  CODE ::=
    open <- (.take-while1 (cut char=? <> #\`))
    chunks <- (code-chunks (string-length open) [])
    (.return (make-md-verbatim [] [] #f (code-span-text chunks)))

  (code-chunks n chunks) ::=
    c <- (.peek-token)
    (cond
     ((eof-object? c) (.fail "unterminated code span"))
     ((char=? c #\`)
      (do-parsec
        run <- (.take-while1 (cut char=? <> #\`))
        (if (fx= (string-length run) n)
          (.return (reverse chunks))
          (code-chunks n (cons run chunks)))))
     (else
      (do-parsec
        str <- (.take-while1 (lambda (c) (not (char=? c #\`))))
        (code-chunks n (cons str chunks)))))

  DELIMITERS ::=
    ctx <- (.user)
    start <- (.xoff)
    c <- (.peek-token)
    (.take-while1 (cut char=? <> c))
    end <- (.xoff)
    (.return (delimiter-token (inline-context-text ctx) start end (inline-context-dialect ctx)))

  ;; $inline$, without space inside the $ or a digit after it, and $$display$$.
  MATH ::=
    (.char #\$)
    (.or (do-parsec
           (.char #\$)
           chars <- (.many-till (.any-token) (.try (.string "$$")))
           (.return (make-md-display-math [] [] #f (list->string chars))))
         (do-parsec
           c <- (.peek-token)
           (if (or (eof-object? c) (char-whitespace? c)) (.fail "not math") (.return #t))
           str <- (.take-while1 (lambda (c) (not (char=? c #\$))))
           (if (char-whitespace? (string-ref str (fx- (string-length str) 1)))
             (.fail "not math")
             (.return #t))
           (.char #\$)
           (.not (.digit))
           (.return (make-md-inline-math [] [] #f str))))

  ;; [[Page]] and [[Page|text]], to the page as it is named.
  WIKI-LINK ::=
    (.string "[[")
    target <- (.take-while1 (lambda (c) (not (memv c '(#\] #\| #\newline)))))
    text <- (.option #f (.>> (.char #\|) (.take-while1 (lambda (c) (not (memv c '(#\] #\newline)))))))
    (.string "]]")
    (.return (make-md-link [] [] #f [(text-node (or text target))] target #f))

  FOOTNOTE-REFERENCE ::=
    (.string "[^")
    label <- (.take-while1 (lambda (c) (not (or (char-whitespace? c) (memv c '(#\] #\[))))))
    (.char #\])
    (.return (make-md-footnote-reference [] [] #f (normalize-reference-label label)))

  ENTITY ::=
    (.char #\&)
    name <- (.or (.>> (.char #\#) (.liftM (cut string-append "#" <>) (.take-while1 alnum?)))
                 (.take-while1 alnum?))
    (.char #\;)
    (let (str (entity-string name))
      (if str (.return (text-node str)) (.fail "unknown entity")))

  AUTOLINK ::=
    (.char #\<)
    str <- (.take-while1 url-char?)
    (.char #\>)
    (cond
     ((uri? str) (.return (make-md-url [] [] #f str)))
     ((email? str) (.return (make-md-email [] [] #f str)))
     (else (.fail "not an autolink")))

  ;; A tag, a closing tag or a comment, as raw HTML.
  HTML ::=
    (.char #\<)
    body <- (.or (do-parsec
                   (.try (.string "!--"))
                   chars <- (.many-till (.any-token) (.try (.string "-->")))
                   (.return (string-append "!--" (list->string chars) "-->")))
                 (do-parsec
                   slash <- (.option "" (.string "/"))
                   name <- (.take-while1 (lambda (c) (or (alnum? c) (char=? c #\-))))
                   (if (char-alphabetic? (string-ref name 0)) (.return #t) (.fail "not a tag"))
                   rest <- (.take-while (lambda (c) (not (memv c '(#\< #\>)))))
                   (.char #\>)
                   (.return (string-append slash name rest ">"))))
    (.return (make-md-raw-inline [] [] #f (string-append "<" body) "html"))

  LINK ::=
    (.char #\[)
    label <- (bracketed 0 [])
    (link-target label #f)

  IMAGE ::=
    (.char #\!)
    (.char #\[)
    label <- (bracketed 0 [])
    (link-target label #t)

  ;; The text up to the matching ], which is consumed.
  (bracketed depth chunks) ::=
    c <- (.any-token)
    (cond
     ((char=? c #\\)
      (do-parsec
        d <- (.any-token)
        (bracketed depth (cons (string c d) chunks))))
     ((char=? c #\`)
      (do-parsec
        run <- (.take-while (cut char=? <> #\`))
        (bracketed depth (cons (string-append "`" run) chunks))))
     ((char=? c #\[) (bracketed (fx+ depth 1) (cons "[" chunks)))
     ((char=? c #\])
      (if (fx= depth 0)
        (.return (apply string-append (reverse chunks)))
        (bracketed (fx- depth 1) (cons "]" chunks))))
     (else (bracketed depth (cons (string c) chunks))))

  (link-target label image?) ::=
    ctx <- (.user)
    c <- (.peek-token)
    (cond
     ((eqv? c #\()
      (do-parsec
        (.char #\()
        (.take-while char-whitespace?)
        destination <- (.or (.between (.char #\<) (.char #\>)
                                      (.take-while (lambda (c) (not (memv c '(#\> #\newline))))))
                            (destination-chars 0 []))
        (.take-while char-whitespace?)
        title <- (.option #f TITLE)
        (.take-while char-whitespace?)
        (.char #\))
        (.return (link-node ctx label (make-md-link-target destination title) image?))))
     ((eqv? c #\[)
      (do-parsec
        (.char #\[)
        ref <- (.take-while (lambda (c) (not (memv c '(#\[ #\])))))
        (.char #\])
        (let (target (lookup-reference ctx (if (string=? ref "") label ref)))
          (if target
            (.return (link-node ctx label target image?))
            (.fail "undefined reference")))))
     (else
      (let (target (lookup-reference ctx label))
        (if target
          (.return (link-node ctx label target image?))
          (.fail "undefined reference")))))

  ;; A destination may have parentheses in it, if they are balanced.
  (destination-chars depth chars) ::=
    c <- (.peek-token)
    (cond
     ((or (eof-object? c) (char-whitespace? c) (and (char=? c #\)) (fx= depth 0)))
      (.return (list->string (reverse chars))))
     ((char=? c #\\)
      (do-parsec
        (.any-token)
        d <- (.any-token)
        (destination-chars depth (cons d chars))))
     (else
      (do-parsec
        (.any-token)
        (destination-chars (case c ((#\() (fx+ depth 1)) ((#\)) (fx- depth 1)) (else depth))
                           (cons c chars)))))

  TITLE ::=
    open <- (.one-of "\"'(")
    (let (close (if (char=? open #\() #\) open))
      (do-parsec
        str <- (.take-while (lambda (c) (not (char=? c close))))
        (.char close)
        (.return str))))

(def (entity-string (name : :string)) => :t
  (if (and (fx> (string-length name) 1) (char=? (string-ref name 0) #\#))
    (let* ((hex? (memv (string-ref name 1) '(#\x #\X)))
           (n (string->number (substring name (if hex? 2 1) (string-length name))
                              (if hex? 16 10))))
      (and n (fx< 0 n #x110000) (string (integer->char n))))
    (let (entry (assoc name entities))
      (and entry (cdr entry)))))

(def (lookup-reference (ctx   : inline-context)
                       (label : :string)) => :t
  (let (references (inline-context-references ctx))
    (and references (hash-get references (md-label label)))))

(def (link-node (ctx    : inline-context)
                (label  : :string)
                (target : md-link-target)
                (image? : :boolean)) => markup-node
  (let ((children (md-inlines label (inline-context-references ctx) (inline-context-dialect ctx)
                              link?: #t))
        (attributes (if (md-link-target-title target)
                      [(make-markup-attribute "title" (md-link-target-title target))]
                      [])))
    (if image?
      (make-md-image attributes [] #f children (md-link-target-destination target) #f)
      (make-md-link attributes [] #f children (md-link-target-destination target) #f))))

;;; Spaces at both ends go when there are some at both, and line ends are spaces.
(def (code-span-text (chunks : List)) => :string
  (let* ((str (apply string-append chunks))
         (str (list->string (map (lambda (c) (if (char=? c #\newline) #\space c))
                                 (string->list str))))
         (n (string-length str)))
    (if (and (fx>= n 2)
             (char=? (string-ref str 0) #\space)
             (char=? (string-ref str (fx- n 1)) #\space)
             (not (string-every-space? str)))
      (substring str 1 (fx- n 1))
      str)))

(def (string-every-space? (str : :string)) => :boolean
  (let loop ((i 0)) => :boolean
    (or (fx= i (string-length str))
        (and (char=? (string-ref str i) #\space) (loop (fx+ i 1))))))

;;; process emphasis

(def (run-text (run : delimiter-run)) => markup-text
  (text-node (make-string (delimiter-run-count run) (delimiter-run-char run))))

;;; Whether a closer may close an opener, by the rule of 3.
(def (matches? (open  : delimiter-run)
               (close : delimiter-run)) => :boolean
  (and (char=? (delimiter-run-char open) (delimiter-run-char close))
       (if (memv (delimiter-run-char open) '(#\~ #\^ #\=))
         (fx= (delimiter-run-count open) (delimiter-run-count close))
         (not (and (or (delimiter-run-close? open) (delimiter-run-open? close))
                   (fx= 0 (fxmodulo (fx+ (delimiter-run-length open) (delimiter-run-length close)) 3))
                   (not (and (fx= 0 (fxmodulo (delimiter-run-length open) 3))
                             (fx= 0 (fxmodulo (delimiter-run-length close) 3)))))))))

(def (wrap (char     : :char)
           (n        : :fixnum)
           (children : List)
           (dialect  : md-dialect)) => markup-node
  (cond
   ((char=? char #\~)
    (if (and (fx= n 1) (md-dialect-subscript? dialect))
      (make-md-subscript [] [] #f children)
      (make-md-delete [] [] #f children)))
   ((char=? char #\^) (make-md-superscript [] [] #f children))
   ((char=? char #\=) (make-md-mark [] [] #f children))
   ((fx= n 2) (make-md-strong [] [] #f children))
   (else (make-md-emph [] [] #f children))))

;;; The nodes of the tokens, with the delimiters made into emphasis or text.
(def (process-emphasis (tokens  : List)
                          (dialect : md-dialect)) => List
  (let ((bottom []) (stack []))
    (def (add! node)
      (if (null? stack)
        (set! bottom (cons node bottom))
        (let (top (car stack))
          (opener-nodes-set! top (cons node (opener-nodes top))))))
    ;; Pops the openers above target, which are text now.
    (def (pop-above! target)
      (let loop ((popped []))
        (if (eq? (car stack) target)
          (for-each
            (lambda (o)
              (add! (run-text (opener-run o)))
              (for-each add! (reverse (opener-nodes o))))
            popped)
          (let (o (car stack))
            (set! stack (cdr stack))
            (loop (cons o popped))))))
    (def (close! run)
      (let (target (let find ((rest stack))
                     (cond ((null? rest) #f)
                           ((matches? (opener-run (car rest)) run) (car rest))
                           (else (find (cdr rest))))))
        (when target
          (pop-above! target)
          (let* ((open (opener-run target))
                 (n (if (memv (delimiter-run-char run) '(#\~ #\^ #\=))
                      (delimiter-run-count run)
                      (if (and (fx>= (delimiter-run-count open) 2)
                               (fx>= (delimiter-run-count run) 2))
                        2 1)))
                 (node (wrap (delimiter-run-char run) n (reverse (opener-nodes target)) dialect)))
            (delimiter-run-count-set! open (fx- (delimiter-run-count open) n))
            (delimiter-run-count-set! run (fx- (delimiter-run-count run) n))
            (if (fx= 0 (delimiter-run-count open))
              (begin (set! stack (cdr stack)) (add! node))
              (opener-nodes-set! target [node]))
            (when (fx> (delimiter-run-count run) 0)
              (close! run))))))
    (for-each
      (lambda (token)
        (if (delimiter-run? token)
          (begin
            (when (delimiter-run-close? token) (close! token))
            (when (fx> (delimiter-run-count token) 0)
              (if (and (delimiter-run-open? token)
                       (not (and (char=? (delimiter-run-char token) #\~)
                                 (fx> (delimiter-run-count token) 2))))
                (set! stack (cons (make-opener token []) stack))
                (add! (run-text token)))))
          (add! token)))
      tokens)
    ;; Openers that are left are text, the lowest first.
    (for-each
      (lambda (o)
        (set! bottom (cons (run-text (opener-run o)) bottom))
        (set! bottom (append (opener-nodes o) bottom)))
      (reverse stack))
    (merge-text (reverse bottom))))

;;; Adjacent text is one node, and the empty text of trailing spaces goes.
(def (merge-text (nodes : List)) => List
  (let loop ((rest nodes) (result []))
    (cond
     ((null? rest) (reverse result))
     ((markup-text? (car rest))
      (let (str (markup-textual-text (car rest)))
        (cond
         ((string=? str "") (loop (cdr rest) result))
         ((and (pair? result) (markup-text? (car result)))
          (loop (cdr rest)
                (cons (text-node (string-append (markup-textual-text (car result)) str))
                      (cdr result))))
         (else (loop (cdr rest) (cons (car rest) result))))))
     (else (loop (cdr rest) (cons (car rest) result))))))

;;; The inline nodes of Markdown text. references is a hash table from md-label to
;;; md-link-target, or #f. link? is for the text of a link, which has no links.
(def (md-inlines (text       : :string)
                 (references : :t)
                 (dialect    : md-dialect)
                 link?: (link? : :boolean := #f)) => List
  (text-extensions
   (process-emphasis
    (parse INLINES text user: (make-inline-context text references dialect))
    dialect)
   dialect
   link?))

;;; The extensions in text: autolinks without < >, and smart punctuation. They go
;;; through the text of containers, such as emphasis, but not of code.
(def (text-extensions (nodes   : List)
                      (dialect : md-dialect)
                      (link?   : :boolean)) => List
  (let ((autolinks? (and (md-dialect-autolinks? dialect) (not link?)))
        (smart? (md-dialect-smart-punctuation? dialect))
        (before #\space))
    (def (visit nodes links?)
      (append-map
       (lambda (node)
         (cond
          ((markup-text? node)
           (let* ((str (markup-textual-text node))
                  (pieces (split-text str before links? smart?)))
             (unless (string=? str "")
               (set! before (string-ref str (fx- (string-length str) 1))))
             pieces))
          ((markup-container? node)
           (set! before #\a)
           (markup-container-children-set!
            node (visit (markup-container-children node)
                        (and links? (not (markup-link? node)) (not (markup-image? node)))))
           [node])
          (else
           (set! before (if (or (markup-soft-break? node) (markup-hard-break? node)) #\space #\a))
           [node])))
       nodes))
    (if (or autolinks? smart?) (visit nodes autolinks?) nodes)))

(def (append-map (f : :procedure) (lst : List)) => List
  (apply append (map f lst)))

;;; The text as nodes: text, URLs and smart punctuation. before is the character before it.
(def (split-text (str     : :string)
                 (before  : :char)
                 (links?  : :boolean)
                 (smart?  : :boolean)) => List
  (let ((n (string-length str)) (result []) (start 0))
    (def (previous i) (if (fx= i 0) before (string-ref str (fx- i 1))))
    (def (flush! i)
      (when (fx> i start) (set! result (cons (text-node (substring str start i)) result))))
    (def (emit! i end node)
      (flush! i) (set! result (cons node result)) (set! start end))
    (def (opening? i)
      (let (c (previous i)) (or (char-whitespace? c) (and (memv c '(#\( #\[ #\{ #\- #\—)) #t))))
    (let loop ((i 0))
      (when (fx< i n)
        (let (c (string-ref str i))
          (cond
           ((and links? (url-at str i (previous i)))
            => (lambda (end)
                 (let (url (substring str i end))
                   (emit! i end (if (string-prefix? "www." url)
                                  (make-md-link [] [] #f [(text-node url)] (string-append "http://" url) #f)
                                  (make-md-url [] [] #f url)))
                   (loop end))))
           ((and smart? (char=? c #\-) (string-at? str i "---"))
            (emit! i (fx+ i 3) (make-md-smart-punctuation [] [] #f "---" 'em-dash)) (loop (fx+ i 3)))
           ((and smart? (char=? c #\-) (string-at? str i "--"))
            (emit! i (fx+ i 2) (make-md-smart-punctuation [] [] #f "--" 'en-dash)) (loop (fx+ i 2)))
           ((and smart? (char=? c #\.) (string-at? str i "..."))
            (emit! i (fx+ i 3) (make-md-smart-punctuation [] [] #f "..." 'ellipses)) (loop (fx+ i 3)))
           ((and smart? (char=? c #\"))
            (emit! i (fx+ i 1) (make-md-smart-punctuation [] [] #f "\""
                                                          (if (opening? i) 'left-double-quote 'right-double-quote)))
            (loop (fx+ i 1)))
           ((and smart? (char=? c #\'))
            (emit! i (fx+ i 1) (make-md-smart-punctuation [] [] #f "'"
                                                          (if (opening? i) 'left-single-quote 'right-single-quote)))
            (loop (fx+ i 1)))
           (else (loop (fx+ i 1)))))))
    (flush! n)
    (reverse result)))

(def (string-at? (str : :string) (i : :fixnum) (sub : :string)) => :boolean
  (let (m (string-length sub))
    (and (fx<= (fx+ i m) (string-length str))
         (string=? (substring str i (fx+ i m)) sub))))

;;; The end of a URL of GitHub's extended autolinks at i, or #f: http://, https:// or
;;; www., after the start of the text, a space or ( * _ ~. The punctuation at its end
;;; and a ) that isn't matched are not in it.
(def (url-at (str : :string) (i : :fixnum) (before : :char)) => :t
  (and (or (char-whitespace? before) (memv before '(#\( #\* #\_ #\~)))
       (let (prefix (find (cut string-at? str i <>) '("https://" "http://" "www.")))
         (and prefix
              (let* ((end (let scan ((j i))
                            (if (and (fx< j (string-length str))
                                     (not (char-whitespace? (string-ref str j)))
                                     (not (char=? (string-ref str j) #\<)))
                              (scan (fx+ j 1)) j)))
                     (end (let trim ((end end))
                            (let (last (string-ref str (fx- end 1)))
                              (cond
                               ((memv last '(#\? #\! #\. #\, #\: #\* #\_ #\~ #\' #\"))
                                (trim (fx- end 1)))
                               ((and (char=? last #\))
                                     (fx> (count-char str i end #\)) (count-char str i end #\()))
                                (trim (fx- end 1)))
                               (else end))))))
                (and (fx> end (fx+ i (string-length prefix)))
                     (alnum? (string-ref str (fx+ i (string-length prefix))))
                     end))))))

(def (count-char (str : :string) (start : :fixnum) (end : :fixnum) (c : :char)) => :fixnum
  (let loop ((i start : :fixnum) (k 0 : :fixnum)) => :fixnum
    (if (fx= i end) k (loop (fx+ i 1) (if (char=? (string-ref str i) c) (fx+ k 1) k)))))

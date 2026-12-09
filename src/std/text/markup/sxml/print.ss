(import :std/string/misc
        (only-in ../html/rules raw-text-ends?))
(export #t)

; * Printer

;; SXML is, well, sexps! So we know that things are either a "list" or an
;; "atom".

;; An SXML element is a list that starts with a symbol. If the cadr is a
;; list starting with the =@= the cdr of that is the attributes as a
;; alist.

(def (sxml-element? t) (and (pair? t) (symbol? (car t))))
(def (sxml-element-attributes el)
  (match el
    ([name [(eq? '@) attr ...] _ ...] attr)
    (else #f)))

;; We are outputing/translating SXML into some kind of markup. Possibly XML.
(def current-sxml-output-port (make-parameter (current-output-port)))
(def current-sxml-output-xml? (make-parameter #t))

(def (%check-quote-char! quote-char)
  (unless (or (eqv? quote-char #\") (eqv? quote-char #\'))
    (error "Invalid SXML attribute quote character (expected #\\\" or #\\')" quote-char)))

(def (write-sxml
      sxml
      port: (port (current-sxml-output-port))
      indent: (indent #f)
      xml?: (xml? (current-sxml-output-xml?))
      quote-char: (quote-char #\"))
  (%check-quote-char! quote-char)
  (match sxml
    ([(? symbol? sym) _ ...]
     (let ((s (symbol->string sym)))
       (if (and (fx> (string-length s) 0) (eqv? (string-ref s 0) #\*))
         (write-sxml-special-tag sxml port: port indent: indent xml?: xml? quote-char: quote-char)
         (write-sxml-element sxml port: port indent: indent xml?: xml? quote-char: quote-char))))
    ((? pair?)
     (for-each (lambda (x)
                 (write-sxml x port: port indent: indent xml?: xml? quote-char: quote-char))
               sxml))
    ((? (or null? not)) (void))
    ((? procedure?)
     (write-sxml (sxml) port: port indent: indent xml?: xml? quote-char: quote-char))
    (else (write-sxml-atom sxml port: port in-attribute?: #f quote-char: quote-char))))


; ** Atoms

;; So an atom is simple enough as every atom in (X)(HT)ML is really just
;; a string of text with certain chars escaped.

;; Inside an attribute the quote character needs escaping as well.

(def (write-sxml-escaped-char char port in-attribute? quote-char)
  (case char
    ((#\<) (write-string "&lt;" port))
    ((#\>) (write-string "&gt;" port))
    ((#\&) (write-string "&amp;" port))
    ((#\") (if (and in-attribute? (eqv? char quote-char))
             (write-string "&quot;" port)
             (write-char #\" port)))
    ((#\') (if (and in-attribute? (eqv? char quote-char))
             (write-string "&apos;" port)
             (write-char #\' port)))
    (else (write-char char port))))

(def (write-sxml-atom
      thing
      port: (port (current-sxml-output-port))
      in-attribute?: (in-attribute? #f)
      quote-char: (quote-char #\"))
  (cond
   ((char? thing)
    (write-sxml-escaped-char thing port in-attribute? quote-char))
   ((string? thing)
    (let ((end (string-length thing)))
      (let lp ((from 0) (to 0))
        (if (fx>= to end)
          (cond
           ((fx= from 0)
            (when (fx> end 0)
              (write-string thing port)))
           ((fx< from end)
            (write-substring thing from end port)))
          (let ((char (string-ref thing to)))
            (if (or (eqv? char #\<)
                    (eqv? char #\>)
                    (eqv? char #\&)
                    (and in-attribute? (eqv? char quote-char)))
              (begin
                (when (fx< from to)
                  (write-substring thing from to port))
                (write-sxml-escaped-char char port in-attribute? quote-char)
                (lp (fx+ to 1) (fx+ to 1)))
              (lp from (fx+ to 1))))))))
   (else (write-sxml-atom
          (if (symbol? thing)
            (symbol->string thing)
            (call-with-output-string "" (cut write thing <>)))
          port: port
          in-attribute?: in-attribute?
          quote-char: quote-char))))


; ** Attributes

(def (write-sxml-attribute (attr : :t)
                           port: (port :~ output-port? := (current-sxml-output-port))
                           xml?: (xml? : :t := (current-sxml-output-xml?))
                           quote-char: (quote-char : :char := #\")) => :void

  (def (write-name (n : :t)) => :void
    (match n
      ((? symbol?) (write-string (symbol->string n) port))
      ((? string?) (write-string n port))))
  (%check-quote-char! quote-char)
  (match attr
    ((cons name val)
     (when (and (null? val) xml?)
       (error "Invalid attribute, XML needs a value." attr))
     (set! val (if (not (pair? val)) val (car val)))
     (unless (not val)
       (write-name name)
       (when (not (null? val))
	 (write-char #\= port)
	 (write-char quote-char port)
	 (write-sxml-atom
	  val in-attribute?: #t port: port quote-char: quote-char)
	 (write-char quote-char port))))
    ((? (or symbol? string?))
     (write-sxml-attribute
      [attr] port: port quote-char: quote-char xml?: xml?))
    ((? not) (void))))

; ** Printing an HTML/XML element from SXML

;; There are two types of "elements" in SXML. What I call "special"
;; elements are those whose names start with `#\*` as that's not valid
;; (X)(HT)ML but valid scheme

;; Special *XML* tags are, case insensitive, `*comment*`, `*cdata*` and
;; `*unencoded*`.

;; Special *HTML* tags are, case insensitive, `*decl*` (mostly for
;; doctype), `*pi*` (for processing instruction AKA php), `*comment*`,
;; `*unencoded*`.


; *** Write Special Elements
(def (sxml-special-tag? t)
  (and (pair? t) (symbol? (car t))
       (let ((s (symbol->string (car t))))
         (and (fx> (string-length s) 0)
              (eqv? #\* (string-ref s 0))))))

(def (write-sxml-special-tag sxml
      port: (port (current-sxml-output-port))
      xml?: (xml? (current-sxml-output-xml?))
      quote-char: (quote-char #\")
      indent: (indent #f))
  (def both-specials '("*comment*" "*pi*" "*top*" "*unencoded*"))
  (def xml-specials ["*cdata*" both-specials ...])
  (def html-specials ["*decl*" both-specials ...])
  (def tag (string-downcase (symbol->string (car sxml))))
  (def xml-special? (member tag xml-specials))
  (def html-special? (member tag html-specials))

  (def (display-pi-or-decl bdy out)
    (when (pair? bdy)
      (when (car bdy) (display (car bdy) out))
      (for-each (lambda (x) (display " " out) (display x out))
                (cdr bdy))))


  (unless (or (and xml? xml-special?) (and (not xml?) html-special?))
    (if xml? (error "Invalid XML tag" tag)
	(error "Invalid HTML tag" tag)))

  (let* ((name (car sxml))
	 (attributes (and (pair? (cdr sxml)) (pair? (cadr sxml)) (eq? '@ (caadr sxml))
			  (sxml-element-attributes sxml)))
	 (body (if (not attributes) (cdr sxml) (cddr sxml))))

    (case (string->symbol tag)
      ((*top*)
       (write-sxml
	body port: port xml?: xml? quote-char: quote-char indent: indent))
      ((*comment*)
       (let ((txt (call-with-output-string "" (lambda (p) (for-each (cut display <> p) body)))))
         (when (or (string-contains txt "--")
                   (and (fx> (string-length txt) 0)
                        (eqv? (string-ref txt (fx- (string-length txt) 1)) #\-)))
           (error "Invalid XML/HTML comment containing '--' or trailing '-'" txt))
         (write-string "<!--" port)
         (write-string txt port)
         (write-string "-->" port)))
      ((*cdata*)
       (let ((txt (call-with-output-string "" (lambda (p) (for-each (cut display <> p) body)))))
         (when (string-contains txt "]]>")
           (error "Invalid CDATA section containing ']]>'" txt))
         (write-string "<![CDATA[" port)
         (write-string txt port)
         (write-string "]]>" port)))
      ((*decl*)
       (let ((txt (call-with-output-string "" (cut display-pi-or-decl body <>))))
         (when (string-contains txt ">")
           (error "Invalid XML/HTML declaration containing '>'" txt))
         (write-string "<!" port)
         (write-string txt port)
         (write-string ">" port)))
      ((*pi*)
       (let ((txt (call-with-output-string "" (cut display-pi-or-decl body <>))))
         (when (string-contains txt "?>")
           (error "Invalid processing instruction containing '?>'" txt))
         (write-string "<?" port)
         (write-string txt port)
         (write-string "?>" port)))
      ((*unencoded*) (for-each (cut display <> port) body))))

  (void))

; *** The Printer for everything

;; Now the guts. Pretty much self explanatory.

(def current-indentation-width (make-parameter 0))

(def current-html-void-tags
  (make-parameter
   '(area base br col command embed hr img input keygen
     link meta param source track wbr)))

(def (symbol-ci-member? name tags)
  (let ((sname (symbol->string name)))
    (let lp ((rest tags))
      (and (pair? rest)
           (let ((tag (car rest)))
             (or (eq? name tag)
                 (string-ci=? sname (symbol->string tag))
                 (lp (cdr rest))))))))

(def (html-void-tag? name)
  (symbol-ci-member? name (current-html-void-tags)))

(def current-html-raw-tags
  (make-parameter '(script style xmp)))

(def (html-raw-tag? name)
  (symbol-ci-member? name (current-html-raw-tags)))

(def (write-sxml-element
      el
      port: (port (current-sxml-output-port))
      indent: (maybe-level #f)
      xml?: (xml? (current-sxml-output-xml?))
      quote-char: (quote-char #\"))
  (%check-quote-char! quote-char)
  (def name (car el))
  (def attrs (sxml-element-attributes el))
  (def body (if attrs (cddr el) (cdr el)))
  (def void-tag? (and (html-void-tag? name) (or (not xml?) (null? body))))
  (def outer-width (current-indentation-width))
  (def inner-width (if maybe-level (fx+ outer-width maybe-level) outer-width))

  (def (indent (end #f))
    (when maybe-level
      (write-char #\newline port)
      (let lp ((n (if end outer-width inner-width)))
        (when (fx> n 0)
          (write-char #\space port)
          (lp (fx- n 1))))))

  (parameterize ((current-indentation-width inner-width))
    ;; Open Tag
    (write-char #\< port)
    (write-string (symbol->string name) port)
    (when attrs
      (for-each
        (lambda (attr)
          (write-char #\space port)
          (write-sxml-attribute
           attr port: port xml?: xml? quote-char: quote-char))
        attrs))
    (unless void-tag? (indent))
    (when (and xml? void-tag?)
      (write-char #\space port)
      (write-char #\/ port))
    (write-char #\> port)
    ;; Body
    (if (and (not xml?) (html-raw-tag? name))
      (let* ((local (string-downcase (symbol->string name)))
             (txt (call-with-output-string "" (lambda (p) (for-each (cut display <> p) body)))))
        (unless (raw-text-ends? local (string=? local "script") txt)
          (error (string-append "Invalid HTML raw text ending <" local "> early") txt))
        (write-string txt port))
      (write-sxml
       body port: port xml?: xml?
       quote-char: quote-char
       indent: maybe-level))
    ;; End Tag
    (unless void-tag?
      (write-char #\< port) (write-char #\/ port)
      (write-string (symbol->string name) port)
      (indent #t) (write-char #\> port)))
  (void))

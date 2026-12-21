;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Markup documents as HTML. The rendering follows jgm/djot.js (MIT; djot/testdata/LICENSE),
;;; as Djot has the most kinds of nodes.
(import :std/interface
        (only-in :std/error raise/context)
        (only-in ../xml/node unchecked-node XML XMLName XMLAttribute XMLElement XMLElement?
                 XMLText XMLText?)
        (only-in ../html/node HTMLRaw)
        ../html/atoms
        (only-in ../html/rules known-name)
        (only-in ../html/types make-html-attribute)
        (only-in ../html/writer html->string)
        ./ast
        ./text)
(export markup->html-fragment
        markup->html)

;;; The attributes and text the renderer writes itself, shared by every rendering;
;;; tag and attribute names are the parser's (known-name).
(def role-backlink (unchecked-node XMLAttribute (known-name atom-role) "doc-backlink"))
(def role-endnotes (unchecked-node XMLAttribute (known-name atom-role) "doc-endnotes"))
(def checkbox-attributes
  [(unchecked-node XMLAttribute (known-name atom-disabled) "")
   (unchecked-node XMLAttribute (known-name atom-type) "checkbox")])
(def checked-checkbox-attributes
  (append checkbox-attributes [(unchecked-node XMLAttribute (known-name atom-checked) "")]))

(def text-newline (XMLText "\n"))
(def text-left-single-quote (XMLText "‘"))
(def text-right-single-quote (XMLText "’"))
(def text-left-double-quote (XMLText "“"))
(def text-right-double-quote (XMLText "”"))
(def text-ellipses (XMLText "…"))
(def text-en-dash (XMLText "–"))
(def text-em-dash (XMLText "—"))
(def text-inline-math-open (XMLText "\\("))
(def text-inline-math-close (XMLText "\\)"))
(def text-display-math-open (XMLText "\\["))
(def text-display-math-close (XMLText "\\]"))
(def text-backlink (XMLText "↩︎"))
(def raw-nbsp (HTMLRaw "&nbsp;"))

;;; str with U+0000, which HTML text and attribute values cannot carry, as
;;; U+FFFD (CommonMark's rule); str itself when it has none. Every text is
;;; scanned, eight characters per iteration: (string-index str #\nul)
;;; instead took 6% more instructions and 8% more cycles (djot-benchmark.ss
;;; mode render, FILE src/std/text/markup/djot/testdata/footnotes.test,
;;; ITERATIONS 4000).
(def (render-string (str : :string)) => :string
  (defrule (nul-at? k) (##eq? (##string-ref str k) #\nul))
  (let* ((n (##string-length str))
         (m (##fx- n 7)))
    (def (replace)
      (string-map (lambda ((c : :char)) => :char (if (eq? c #\nul) #\xfffd c)) str))
    (let loop ((k 0))
      (cond
       ((##fx< k m)
        (if (or (nul-at? k) (nul-at? (##fx+ k 1)) (nul-at? (##fx+ k 2)) (nul-at? (##fx+ k 3))
                (nul-at? (##fx+ k 4)) (nul-at? (##fx+ k 5)) (nul-at? (##fx+ k 6))
                (nul-at? (##fx+ k 7)))
          (replace)
          (loop (##fx+ k 8))))
       ((##fx= k n) str)
       ((nul-at? k) (replace))
       (else (loop (##fx+ k 1)))))))

(def (render-text-node (str : :string)) => XMLText
  (XMLText (render-string str)))

(definstance References (Table :string markup-reference))
(definstance Footnotes (Table :string markup-footnote))
(definstance NoteNumbers (Table :string :fixnum))
(definstance AttributeEntries (Table :string (Pair markup-attribute :null)))
(definstance NameSet (Table :string :boolean))

;;; All mutable state belongs to one rendering, never to the public document.
(defstruct render-context
  ((references : References)
   (notes      : NoteNumbers)
   (note-order : List)
   (emitted    : NameSet)
   (next-note  : :fixnum)))

(def (attribute-value (attributes : List)
                      (name       : :string)) => (Maybe :string)
  (let loop ((rest attributes)) => (Maybe :string)
    (and (pair? rest)
         (let (attribute (:- (car rest) markup-attribute))
           (if (string=? name (markup-attribute-name attribute))
             (markup-attribute-value attribute) (loop (cdr rest)))))))

;;; Replacement retains the original key's position, like ordered Djot attributes.
(def (overlay-attributes (base      : List)
                         (overrides : List)) => List
  (let ((index (:> AttributeEntries (make-hash-table-string))) (result []))
    (for-each
      (lambda ((attribute : markup-attribute)) => :void
        (let* ((key attribute.name)
               (entry (index.ref key #f)))
          (if entry (set-car! entry attribute)
              (let (entry (cons attribute []))
                (index.set! key entry)
                (set! result (cons entry result))))))
      (append base overrides))
    (map car (reverse result))))

(def (render-attributes (node  : markup-node)
                        (extra : List)) => List
  (if (and (null? node.attributes) (null? node.auto-attributes) (null? extra))
    []
    (render-attribute-list node extra)))

(def (render-attribute-list (node  : markup-node)
                            (extra : List)) => List
  (let* ((explicit node.attributes)
         (explicit-keys (:> NameSet (make-hash-table-string)))
         (attributes
          (begin
            (for-each
              (lambda ((a : markup-attribute)) => :void
                (explicit-keys.set! a.name #t))
              explicit)
            (append (filter (lambda ((a : markup-attribute)) => :boolean
                              (not (explicit-keys.ref a.name #f)))
                            node.auto-attributes)
                    explicit)))
         (extra-class (attribute-value extra "class"))
         (own-class (attribute-value explicit "class"))
         (seen-keys (:> NameSet (make-hash-table-string))))
    (filter-map
     (lambda ((a :- markup-attribute)) => (Maybe XMLAttribute)
       (let (key (string-map
                  (lambda ((c : :char)) => :char
                    (if (char<=? #\A c #\Z)
                      (integer->char (+ 32 (char->integer c))) c))
                  a.name))
         (and (not (seen-keys.ref key #f))
              (begin
                (seen-keys.set! key #t)
                (let (value (render-string
                             (if (and extra-class own-class (string=? a.name "class"))
                               (string-append extra-class " " own-class)
                               a.value)))
                  ;; Written in ASCII lower case, as HTML parsers read names.
                  (make-html-attribute key value))))))
     (append extra attributes))))

(def (render-element (tag      : XMLName)
                     (node     : markup-node)
                     (extra    : List)
                     (children : List)
                     (newlines : :fixnum)) => List
  (let (element (unchecked-node XMLElement tag (render-attributes node extra)
                                            (if (>= newlines 2) (cons text-newline children) children)))
    (if (> newlines 0) [element text-newline] [element])))

(def (render-children (node    : markup-container)
                      (context : render-context)
                      (tight?  : :boolean)
                      (depth   : :fixnum)) => List
  (let loop ((rest node.children) (result [])) => List
    (if (null? rest) (reverse result)
        (loop (cdr rest)
              (foldl cons result (render-node (car rest) context tight? (+ depth 1)))))))

;;; The reference definition label names, or #f when label is #f or names
;;; none.
(def (reference-of (context : render-context)
                   (label   :? :string)) => (Maybe markup-reference)
  (and label (context.references.ref label #f)))

;;; A link or image: an element tag with node's own attributes, then the
;;; attributes extra gives for its destination and those of the reference
;;; definition it uses, unless node has them, and children.
(def (render-reference (tag       : XMLName)
                       (node      : markup-container)
                       (reference :? markup-reference)
                       (extra     : List)
                       (children  : List)) => List
  (let (own-keys (:> NameSet (make-hash-table-string)))
    (for-each
      (lambda ((a : markup-attribute)) => :void
        (own-keys.set! a.name #t))
      (append node.auto-attributes node.attributes))
    (def (not-own? (a :- markup-attribute)) => :boolean
      (not (own-keys.ref a.name #f)))
    (let* ((extra (filter not-own? extra))
           (extra (if reference
                    (overlay-attributes extra
                                        (filter not-own?
                                                (overlay-attributes reference.auto-attributes
                                                                    reference.attributes)))
                    extra)))
      (render-element tag node extra children 0))))

(def (render-note-reference (node    : markup-footnote-reference)
                            (context : render-context)) => List
  (let* ((label node.text)
         (index (or (context.notes.ref label #f)
                    (let (index context.next-note)
                      (context.notes.set! label index)
                      (set! context.next-note (+ index 1))
                      (set! context.note-order (cons label context.note-order))
                      index)))
         (number (number->string index))
         (extra (if (context.emitted.ref label #f) []
                    [(make-markup-attribute "id" (string-append "fnref" number))])))
    (context.emitted.set! label #t)
    (render-element (known-name atom-a) node
                    (append extra [(make-markup-attribute "href" (string-append "#fn" number))
                                   (make-markup-attribute "role" "doc-noteref")])
                    [(unchecked-node XMLElement (known-name atom-sup) [] [(XMLText number)])] 0)))

;;; Internal HTML node rendering operation; public AST objects never hold
;;; render state.
(interface MarkupRender
  (render (context : render-context)
          (tight?  : :boolean)
          (depth   : :fixnum))
  => List)

(def (render-node (node    : markup-node)
                  (context : render-context)
                  (tight?  : :boolean)
                  (depth   : :fixnum)) => List
  (when (and (markup-container? node) (> depth 512))
    (raise/context (MarkupResourceError "markup rendering nesting limit exceeded"
                                      irritants: [depth: depth limit: 512])
                   where: render-node))

  (using (renderer node : MarkupRender)
    (renderer.render context tight? depth)))

(def (render-paragraph (node    : markup-paragraph)
                       (context : render-context)
                       (tight?  : :boolean)
                       (depth   : :fixnum)) => List
  (if tight? (append (render-children node context tight? depth) [text-newline]) (render-element (known-name atom-p) node [] (render-children node context tight? depth) 1)))

(def (render-section (node    : markup-section)
                     (context : render-context)
                     (tight?  : :boolean)
                     (depth   : :fixnum)) => List
  (render-element (known-name atom-section) node [] (render-children node context tight? depth) 2))

(def (render-div (node    : markup-div)
                 (context : render-context)
                 (tight?  : :boolean)
                 (depth   : :fixnum)) => List
  (render-element (known-name atom-div) node [] (render-children node context tight? depth) 2))

(def (render-block-quote (node    : markup-block-quote)
                         (context : render-context)
                         (tight?  : :boolean)
                         (depth   : :fixnum)) => List
  (render-element (known-name atom-blockquote) node [] (render-children node context tight? depth) 2))

(def (render-list-item (node    : markup-list-item)
                       (context : render-context)
                       (tight?  : :boolean)
                       (depth   : :fixnum)) => List
  (render-element (known-name atom-li) node [] (render-children node context tight? depth) 2))

(def (render-task-list-item (node    : markup-task-list-item)
                            (context : render-context)
                            (tight?  : :boolean)
                            (depth   : :fixnum)) => List
  (let (attributes (if node.checked? checked-checkbox-attributes checkbox-attributes))
    (render-element (known-name atom-li) node []
                    (append [(unchecked-node XMLElement (known-name atom-input) attributes []) text-newline] (render-children node context tight? depth)) 2)))

(def (render-definition-list-item (node    : markup-definition-list-item)
                                  (context : render-context)
                                  (tight?  : :boolean)
                                  (depth   : :fixnum)) => List
  (render-children node context tight? depth))

(def (render-definition (node    : markup-definition)
                        (context : render-context)
                        (tight?  : :boolean)
                        (depth   : :fixnum)) => List
  (render-element (known-name atom-dd) node [] (render-children node context tight? depth) 2))

(def (render-term (node    : markup-term)
                  (context : render-context)
                  (tight?  : :boolean)
                  (depth   : :fixnum)) => List
  (render-element (known-name atom-dt) node [] (render-children node context tight? depth) 1))

(def (render-definition-list (node    : markup-definition-list)
                             (context : render-context)
                             (tight?  : :boolean)
                             (depth   : :fixnum)) => List
  (render-element (known-name atom-dl) node [] (render-children node context tight? depth) 2))

(def (render-bullet-list (node    : markup-bullet-list)
                         (context : render-context)
                         (tight?  : :boolean)
                         (depth   : :fixnum)) => List
  (render-element (known-name atom-ul) node [] (render-children node context node.tight? depth) 2))

(def (render-task-list (node    : markup-task-list)
                       (context : render-context)
                       (tight?  : :boolean)
                       (depth   : :fixnum)) => List
  (render-element (known-name atom-ul) node [(make-markup-attribute "class" "task-list")]
                  (render-children node context node.tight? depth) 2))

(def (render-ordered-list (node    : markup-ordered-list)
                          (context : render-context)
                          (tight?  : :boolean)
                          (depth   : :fixnum)) => List
  (let ((extra (if (= node.start 1) []
                   [(make-markup-attribute "start" (number->string node.start))]))
        (style (list->string (filter char-alphabetic? (string->list node.style)))))
    (unless (string=? style "")
      (set! extra (append extra [(make-markup-attribute "type" style)])))
    (render-element (known-name atom-ol) node extra (render-children node context node.tight? depth) 2)))

(def (render-heading (node    : markup-heading)
                     (context : render-context)
                     (tight?  : :boolean)
                     (depth   : :fixnum)) => List
  (render-element (case node.level
                    ((1) (known-name atom-h1)) ((2) (known-name atom-h2)) ((3) (known-name atom-h3)) ((4) (known-name atom-h4)) ((5) (known-name atom-h5)) ((6) (known-name atom-h6))
                    (else (unchecked-node XMLName
                                          (string-append "h" (number->string node.level)) "" ""))) node [] (render-children node context tight? depth) 1))

(def (render-table (node    : markup-table)
                   (context : render-context)
                   (tight?  : :boolean)
                   (depth   : :fixnum)) => List
  (render-element (known-name atom-table) node [] (render-children node context tight? depth) 2))

(def (render-caption (node    : markup-caption)
                     (context : render-context)
                     (tight?  : :boolean)
                     (depth   : :fixnum)) => List
  (if (null? node.children) [] (render-element (known-name atom-caption) node [] (render-children node context tight? depth) 1)))

(def (render-row (node    : markup-row)
                 (context : render-context)
                 (tight?  : :boolean)
                 (depth   : :fixnum)) => List
  (render-element (known-name atom-tr) node [] (render-children node context tight? depth) 2))

(def (render-cell (node    : markup-cell)
                  (context : render-context)
                  (tight?  : :boolean)
                  (depth   : :fixnum)) => List
  (render-element (if node.head? (known-name atom-th) (known-name atom-td)) node (if (eq? node.alignment 'default) []
                                                   [(make-markup-attribute "style"
                                                                         (string-append "text-align: " (symbol->string node.alignment) ";"))]) (render-children node context tight? depth) 1))

(def (render-thematic-break (node    : markup-thematic-break)
                            (context : render-context)
                            (tight?  : :boolean)
                            (depth   : :fixnum)) => List
  (render-element (known-name atom-hr) node [] [] 1))

(def (render-code-block (node    : markup-code-block)
                        (context : render-context)
                        (tight?  : :boolean)
                        (depth   : :fixnum)) => List
  (let (language node.language)
    (render-element (known-name atom-pre) node []
                    [(unchecked-node XMLElement (known-name atom-code)
                                                 (if language
                                                   [(unchecked-node XMLAttribute (known-name atom-class)
                                                                                  (render-string (string-append "language-" language)))]
                                                   [])
                                                 [(render-text-node node.text)])] 1)))

(def (render-raw-block (node    : markup-raw-block)
                       (context : render-context)
                       (tight?  : :boolean)
                       (depth   : :fixnum)) => List
  (if (string=? node.format "html") [(HTMLRaw node.text)] []))

(def (render-raw-inline (node    : markup-raw-inline)
                        (context : render-context)
                        (tight?  : :boolean)
                        (depth   : :fixnum)) => List
  (if (string=? node.format "html") [(HTMLRaw node.text)] []))

(def (render-text (node    : markup-text)
                  (context : render-context)
                  (tight?  : :boolean)
                  (depth   : :fixnum)) => List
  (if (and (null? node.attributes) (null? node.auto-attributes))
    [(render-text-node node.text)]
    (render-element (known-name atom-span) node [] [(render-text-node node.text)] 0)))

(def (render-smart-punctuation (node    : markup-smart-punctuation)
                               (context : render-context)
                               (tight?  : :boolean)
                               (depth   : :fixnum)) => List
  [(case node.kind
     ((left-single-quote) text-left-single-quote) ((right-single-quote) text-right-single-quote)
     ((left-double-quote) text-left-double-quote) ((right-double-quote) text-right-double-quote)
     ((ellipses) text-ellipses) ((en-dash) text-en-dash) ((em-dash) text-em-dash)
     (else (render-text-node node.text)))])

(def (render-double-quoted (node    : markup-double-quoted)
                           (context : render-context)
                           (tight?  : :boolean)
                           (depth   : :fixnum)) => List
  (append [text-left-double-quote] (render-children node context tight? depth)
          [text-right-double-quote]))

(def (render-single-quoted (node    : markup-single-quoted)
                           (context : render-context)
                           (tight?  : :boolean)
                           (depth   : :fixnum)) => List
  (append [text-left-single-quote] (render-children node context tight? depth)
          [text-right-single-quote]))

(def (render-symbol (node    : markup-symbol)
                    (context : render-context)
                    (tight?  : :boolean)
                    (depth   : :fixnum)) => List
  [(render-text-node (string-append ":" node.alias ":"))])

(def (render-inline-math (node    : markup-inline-math)
                         (context : render-context)
                         (tight?  : :boolean)
                         (depth   : :fixnum)) => List
  (render-element (known-name atom-span) node [(make-markup-attribute "class" "math inline")]
    [text-inline-math-open (render-text-node node.text) text-inline-math-close] 0))

(def (render-display-math (node    : markup-display-math)
                          (context : render-context)
                          (tight?  : :boolean)
                          (depth   : :fixnum)) => List
  (render-element (known-name atom-span) node [(make-markup-attribute "class" "math display")]
    [text-display-math-open (render-text-node node.text) text-display-math-close] 0))

(def (render-verbatim (node    : markup-verbatim)
                      (context : render-context)
                      (tight?  : :boolean)
                      (depth   : :fixnum)) => List
  (render-element (known-name atom-code) node [] [(render-text-node node.text)] 0))

(def (render-soft-break (node    : markup-soft-break)
                        (context : render-context)
                        (tight?  : :boolean)
                        (depth   : :fixnum)) => List
  [text-newline])

(def (render-hard-break (node    : markup-hard-break)
                        (context : render-context)
                        (tight?  : :boolean)
                        (depth   : :fixnum)) => List
  [(unchecked-node XMLElement (known-name atom-br) [] []) text-newline])

(def (render-nonbreaking-space (node    : markup-nonbreaking-space)
                               (context : render-context)
                               (tight?  : :boolean)
                               (depth   : :fixnum)) => List
  [raw-nbsp])

(def (render-link (node    : markup-link)
                  (context : render-context)
                  (tight?  : :boolean)
                  (depth   : :fixnum)) => List
  (using (reference (reference-of context node.reference) :? markup-reference)
    (let (destination (if reference reference.destination node.destination))
      (render-reference (known-name atom-a) node reference
                        (if destination [(make-markup-attribute "href" destination)] [])
                        (render-children node context tight? depth)))))

;;; An image whose reference names no definition has no alt or src.
(def (render-image (node    : markup-image)
                   (context : render-context)
                   (tight?  : :boolean)
                   (depth   : :fixnum)) => List
  (using (reference (reference-of context node.reference) :? markup-reference)
    (let (destination (if reference reference.destination node.destination))
      (render-reference (known-name atom-img) node reference
                        (if (and node.reference (not reference))
                          []
                          (cons (make-markup-attribute "alt" (inline-string-content node.children))
                                (if destination [(make-markup-attribute "src" destination)] [])))
                        []))))

(def (render-url (node    : markup-url)
                 (context : render-context)
                 (tight?  : :boolean)
                 (depth   : :fixnum)) => List
  (render-element (known-name atom-a) node [(make-markup-attribute "href" node.text)]
    [(render-text-node node.text)] 0))

(def (render-email (node    : markup-email)
                   (context : render-context)
                   (tight?  : :boolean)
                   (depth   : :fixnum)) => List
  (render-element (known-name atom-a) node [(make-markup-attribute "href" (string-append "mailto:" node.text))]
    [(render-text-node node.text)] 0))

(def (render-footnote-reference (node    : markup-footnote-reference)
                                (context : render-context)
                                (tight?  : :boolean)
                                (depth   : :fixnum)) => List
  (render-note-reference node context))

(def (render-strong (node    : markup-strong)
                    (context : render-context)
                    (tight?  : :boolean)
                    (depth   : :fixnum)) => List
  (render-element (known-name atom-strong) node [] (render-children node context tight? depth) 0))

(def (render-emph (node    : markup-emph)
                  (context : render-context)
                  (tight?  : :boolean)
                  (depth   : :fixnum)) => List
  (render-element (known-name atom-em) node [] (render-children node context tight? depth) 0))

(def (render-span (node    : markup-span)
                  (context : render-context)
                  (tight?  : :boolean)
                  (depth   : :fixnum)) => List
  (render-element (known-name atom-span) node [] (render-children node context tight? depth) 0))

(def (render-mark (node    : markup-mark)
                  (context : render-context)
                  (tight?  : :boolean)
                  (depth   : :fixnum)) => List
  (render-element (known-name atom-mark) node [] (render-children node context tight? depth) 0))

(def (render-insert (node    : markup-insert)
                    (context : render-context)
                    (tight?  : :boolean)
                    (depth   : :fixnum)) => List
  (render-element (known-name atom-ins) node [] (render-children node context tight? depth) 0))

(def (render-delete (node    : markup-delete)
                    (context : render-context)
                    (tight?  : :boolean)
                    (depth   : :fixnum)) => List
  (render-element (known-name atom-del) node [] (render-children node context tight? depth) 0))

(def (render-superscript (node    : markup-superscript)
                         (context : render-context)
                         (tight?  : :boolean)
                         (depth   : :fixnum)) => List
  (render-element (known-name atom-sup) node [] (render-children node context tight? depth) 0))

(def (render-subscript (node    : markup-subscript)
                       (context : render-context)
                       (tight?  : :boolean)
                       (depth   : :fixnum)) => List
  (render-element (known-name atom-sub) node [] (render-children node context tight? depth) 0))

(def (render-invalid-node (node    : markup-node)
                          (context : render-context)
                          (tight?  : :boolean)
                          (depth   : :fixnum)) => List
  (error "Invalid visible markup node" node))

(implement MarkupRender markup-paragraph
           (render __render-paragraph))

(implement MarkupRender markup-section
           (render __render-section))

(implement MarkupRender markup-div
           (render __render-div))

(implement MarkupRender markup-block-quote
           (render __render-block-quote))

(implement MarkupRender markup-list-item
           (render __render-list-item))

(implement MarkupRender markup-task-list-item
           (render __render-task-list-item))

(implement MarkupRender markup-definition-list-item
           (render __render-definition-list-item))

(implement MarkupRender markup-definition
           (render __render-definition))

(implement MarkupRender markup-term
           (render __render-term))

(implement MarkupRender markup-definition-list
           (render __render-definition-list))

(implement MarkupRender markup-bullet-list
           (render __render-bullet-list))

(implement MarkupRender markup-task-list
           (render __render-task-list))

(implement MarkupRender markup-ordered-list
           (render __render-ordered-list))

(implement MarkupRender markup-heading
           (render __render-heading))

(implement MarkupRender markup-table
           (render __render-table))

(implement MarkupRender markup-caption
           (render __render-caption))

(implement MarkupRender markup-row
           (render __render-row))

(implement MarkupRender markup-cell
           (render __render-cell))

(implement MarkupRender markup-thematic-break
           (render __render-thematic-break))

(implement MarkupRender markup-code-block
           (render __render-code-block))

(implement MarkupRender markup-raw-block
           (render __render-raw-block))

(implement MarkupRender markup-raw-inline
           (render __render-raw-inline))

(implement MarkupRender markup-text
           (render __render-text))

(implement MarkupRender markup-smart-punctuation
           (render __render-smart-punctuation))

(implement MarkupRender markup-double-quoted
           (render __render-double-quoted))

(implement MarkupRender markup-single-quoted
           (render __render-single-quoted))

(implement MarkupRender markup-symbol
           (render __render-symbol))

(implement MarkupRender markup-inline-math
           (render __render-inline-math))

(implement MarkupRender markup-display-math
           (render __render-display-math))

(implement MarkupRender markup-verbatim
           (render __render-verbatim))

(implement MarkupRender markup-soft-break
           (render __render-soft-break))

(implement MarkupRender markup-hard-break
           (render __render-hard-break))

(implement MarkupRender markup-nonbreaking-space
           (render __render-nonbreaking-space))

(implement MarkupRender markup-link
           (render __render-link))

(implement MarkupRender markup-image
           (render __render-image))

(implement MarkupRender markup-url
           (render __render-url))

(implement MarkupRender markup-email
           (render __render-email))

(implement MarkupRender markup-footnote-reference
           (render __render-footnote-reference))

(implement MarkupRender markup-strong
           (render __render-strong))

(implement MarkupRender markup-emph
           (render __render-emph))

(implement MarkupRender markup-span
           (render __render-span))

(implement MarkupRender markup-mark
           (render __render-mark))

(implement MarkupRender markup-insert
           (render __render-insert))

(implement MarkupRender markup-delete
           (render __render-delete))

(implement MarkupRender markup-superscript
           (render __render-superscript))

(implement MarkupRender markup-subscript
           (render __render-subscript))

(implement MarkupRender markup-node
           (render __render-invalid-node))

;;; The "\n" text after a block element.
(def (newline-text? (node : XML)) => :boolean
  (and (XMLText? node)
       (using (text node :- XMLText)
         (string=? text.data "\n"))))

(def (paragraph? (node : XML)) => :boolean
  (and (XMLElement? node)
       (using (el node :- XMLElement)
         (eq? el.name (known-name atom-p)))))

(def (note-with-backlink (content : List)
                         (index   : :fixnum)) => List
  (let* ((backlink (unchecked-node XMLElement
                                   (known-name atom-a)
                                   [(unchecked-node XMLAttribute (known-name atom-href) (string-append "#fnref" (number->string index)))
                                    role-backlink]
                                   [text-backlink]))
         (reversed (reverse content)))
    (if (and (pair? reversed) (newline-text? (car reversed))
             (pair? (cdr reversed)) (paragraph? (cadr reversed)))
      (using (paragraph (cadr reversed) :- XMLElement)
        (reverse (cons text-newline
                       (cons (unchecked-node XMLElement (known-name atom-p) paragraph.attributes
                                                        (append paragraph.children [backlink]))
                             (cddr reversed)))))
      (append content [(unchecked-node XMLElement (known-name atom-p) [] [backlink]) text-newline]))))

(def (render-notes (document : markup-document)
                   (context  : render-context)) => List
  (let (definitions (:> Footnotes (list->hash-table-string document.footnotes)))
    ;; References are indexed before being queued, so cycles never requeue a note.
    (let loop ((labels []) (items [])) => List
      (cond
       ((pair? labels)
        (let* ((label (car labels) : :string)
               (index (hash-ref context.notes label))
               (definition (definitions.ref label #f))
               (content (if definition (render-children definition context #f 0) []))
               (item (unchecked-node XMLElement
                                     (known-name atom-li)
                                     [(unchecked-node XMLAttribute (known-name atom-id) (string-append "fn" (number->string index)))]
                                     (cons text-newline (note-with-backlink content index)))))
          (loop (cdr labels) (cons text-newline (cons item items)))))
       ((pair? context.note-order)
        (let (labels (reverse context.note-order))
          (set! context.note-order [])
          (loop labels items)))
       (else
        [(unchecked-node XMLElement (known-name atom-section) [role-endnotes]
                                     [text-newline (unchecked-node XMLElement (known-name atom-hr) [] []) text-newline
                                      (unchecked-node XMLElement (known-name atom-ol) [] (cons text-newline (reverse items)))
                                      text-newline])
         text-newline])))))

;;; Validate also image alternative text and unused notes, which need not pass
;;; through render-node. Public constructors can supply trees not made by parsing.
(def (check-render-nesting! (nodes : List)
                            (depth : :fixnum)) => :void
  (for-each
    (lambda ((node : markup-node)) => :void
      (when (markup-container? node)
        (using (node :- markup-container)
          (when (>= depth 512)
            (raise/context (MarkupResourceError "markup rendering nesting limit exceeded"
                                              irritants: [depth: (fx+ depth 1) limit: 512])
                           where: check-render-nesting!))
          (check-render-nesting! node.children (+ depth 1)))))
    nodes))

;;; The HTML nodes of document, in order; text is unescaped, raw HTML is
;;; HTMLRaw.
(def (markup->html-fragment (document : markup-document)) => List
  (check-render-nesting! document.children 0)
  (check-render-nesting! (map cdr document.footnotes) 0)
  (let* ((references (:> References
                         (list->hash-table-string
                          (append document.auto-references document.references))))
         (context (make-render-context references
                                       (:> NoteNumbers (make-hash-table-string))
                                       []
                                       (:> NameSet (make-hash-table-string))
                                       1)))
    (let (content (render-children document context #f 0))
      (if (> (render-context-next-note context) 1)
        (append content (render-notes document context))
        content))))

(def (markup->html (document : markup-document)) => :string
  (html->string (markup->html-fragment document)))

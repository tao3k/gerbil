;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; The base of the trees of all the markup languages. A parser subclasses these for its
;;; kinds of nodes, and its document is a final subclass of markup-document.
(import :std/error)
(export MarkupResourceError
        MarkupResourceError?
        (struct-out
  markup-source-range
  markup-attribute
  markup-node
  markup-container
  markup-textual
  markup-document
  markup-paragraph
  markup-section
  markup-div
  markup-block-quote
  markup-list-item
  markup-definition-list
  markup-definition-list-item
  markup-term
  markup-definition
  markup-table
  markup-caption
  markup-emph
  markup-strong
  markup-span
  markup-mark
  markup-superscript
  markup-subscript
  markup-insert
  markup-delete
  markup-double-quoted
  markup-single-quoted
  markup-text
  markup-verbatim
  markup-inline-math
  markup-display-math
  markup-url
  markup-email
  markup-footnote-reference
  markup-thematic-break
  markup-soft-break
  markup-hard-break
  markup-nonbreaking-space
  markup-heading
  markup-code-block
  markup-raw-block
  markup-raw-inline
  markup-bullet-list
  markup-ordered-list
  markup-task-list
  markup-task-list-item
  markup-row
  markup-cell
  markup-symbol
  markup-smart-punctuation
  markup-link
  markup-image
  markup-reference
  markup-footnote))

;;; Ranges are zero-based, half-open character offsets into the original input.
;;; Lines and columns are one-based; CRLF is one line ending, two characters.
;;; Attributes are ordered lists of markup-attribute; metadata maps are string-keyed alists.
(defstruct markup-source-range
  ((start        : :fixnum)
   (end          : :fixnum)
   (start-line   : :fixnum)
   (start-column : :fixnum)
   (end-line     : :fixnum)
   (end-column   : :fixnum))
  final: #t)

(defstruct markup-attribute
  ((name : :string) (value : :string))
  final: #t)

(defstruct markup-node
  ((attributes      : :list)
   (auto-attributes : :list)
   (source          :? markup-source-range)))

(defstruct (markup-container markup-node)
  ((children : :list)))

(defstruct (markup-textual markup-node)
  ((text : :string)))

;;; A whole document. The references and footnotes are its definitions, as alists from
;;; their labels.
(defstruct (markup-document markup-container)
  ((references      : :list)
   (auto-references : :list)
   (footnotes       : :list)))

;;; Raised when a document nests deeper than a parser or the renderer allows.
(deferror-class MarkupResourceError ())

;;; The kinds of nodes. Each markup language has a final subclass of each, named with
;;; its own prefix instead of markup-, and its parser makes those.

(defstruct (markup-paragraph markup-container)
  ())

(defstruct (markup-section markup-container)
  ())

(defstruct (markup-div markup-container)
  ())

(defstruct (markup-block-quote markup-container)
  ())

(defstruct (markup-list-item markup-container)
  ())

(defstruct (markup-definition-list markup-container)
  ())

(defstruct (markup-definition-list-item markup-container)
  ())

(defstruct (markup-term markup-container)
  ())

(defstruct (markup-definition markup-container)
  ())

(defstruct (markup-table markup-container)
  ())

(defstruct (markup-caption markup-container)
  ())

(defstruct (markup-emph markup-container)
  ())

(defstruct (markup-strong markup-container)
  ())

(defstruct (markup-span markup-container)
  ())

(defstruct (markup-mark markup-container)
  ())

(defstruct (markup-superscript markup-container)
  ())

(defstruct (markup-subscript markup-container)
  ())

(defstruct (markup-insert markup-container)
  ())

(defstruct (markup-delete markup-container)
  ())

(defstruct (markup-double-quoted markup-container)
  ())

(defstruct (markup-single-quoted markup-container)
  ())

(defstruct (markup-text markup-textual)
  ())

(defstruct (markup-verbatim markup-textual)
  ())

(defstruct (markup-inline-math markup-textual)
  ())

(defstruct (markup-display-math markup-textual)
  ())

(defstruct (markup-url markup-textual)
  ())

(defstruct (markup-email markup-textual)
  ())

(defstruct (markup-footnote-reference markup-textual)
  ())

(defstruct (markup-thematic-break markup-node)
  ())

(defstruct (markup-soft-break markup-node)
  ())

(defstruct (markup-hard-break markup-node)
  ())

(defstruct (markup-nonbreaking-space markup-node)
  ())

(defstruct (markup-heading markup-container)
  ((level : :fixnum)))

(defstruct (markup-code-block markup-textual)
  ((language :? :string)))

(defstruct (markup-raw-block markup-textual)
  ((format : :string)))

(defstruct (markup-raw-inline markup-textual)
  ((format : :string)))

(defstruct (markup-bullet-list markup-container)
  ((tight? : :boolean) (style : :string)))

(defstruct (markup-ordered-list markup-container)
  ((tight? : :boolean)
   (style  : :string)
   (start  : :integer)))

(defstruct (markup-task-list markup-container)
  ((tight? : :boolean)))

(defstruct (markup-task-list-item markup-container)
  ((checked? : :boolean)))

(defstruct (markup-row markup-container)
  ((head? : :boolean)))

(defstruct (markup-cell markup-container)
  ((head? : :boolean) (alignment : :symbol)))

(defstruct (markup-symbol markup-node)
  ((alias : :string)))

(defstruct (markup-smart-punctuation markup-textual)
  ((kind : :symbol)))

(defstruct (markup-link markup-container)
  ((destination :? :string) (reference :? :string)))

(defstruct (markup-image markup-container)
  ((destination :? :string) (reference :? :string)))

(defstruct (markup-reference markup-node)
  ((label : :string) (destination : :string)))

(defstruct (markup-footnote markup-container)
  ((label : :string)))

;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Texinfo nodes: a final subclass of each kind of markup node that Texinfo has, and two
;;; of its own for the definitions of procedures and the like.
(import ../base/ast)
(export (import: ../base/ast)
        (struct-out
  txi-document
  txi-paragraph
  txi-section
  txi-block-quote
  txi-list-item
  txi-definition-list
  txi-definition
  txi-term
  txi-table
  txi-emph
  txi-strong
  txi-span
  txi-text
  txi-verbatim
  txi-inline-math
  txi-soft-break
  txi-hard-break
  txi-nonbreaking-space
  txi-heading
  txi-code-block
  txi-bullet-list
  txi-ordered-list
  txi-row
  txi-cell
  txi-link
  txi-reference
  txi-definition-block
  txi-definition-line)
        txi-definition-block-lines
        txi-definition-block-body)

;;; title is that of @settitle, as text, or #f.
(defstruct (txi-document markup-document)
  ((title :? :string))
  final: #t)

(defstruct (txi-paragraph markup-paragraph)
  ()
  final: #t)

(defstruct (txi-section markup-section)
  ()
  final: #t)

(defstruct (txi-block-quote markup-block-quote)
  ()
  final: #t)

(defstruct (txi-list-item markup-list-item)
  ()
  final: #t)

(defstruct (txi-definition-list markup-definition-list)
  ()
  final: #t)

(defstruct (txi-definition markup-definition)
  ()
  final: #t)

(defstruct (txi-term markup-term)
  ()
  final: #t)

(defstruct (txi-table markup-table)
  ()
  final: #t)

(defstruct (txi-emph markup-emph)
  ()
  final: #t)

(defstruct (txi-strong markup-strong)
  ()
  final: #t)

(defstruct (txi-span markup-span)
  ()
  final: #t)

(defstruct (txi-text markup-text)
  ()
  final: #t)

(defstruct (txi-verbatim markup-verbatim)
  ()
  final: #t)

(defstruct (txi-inline-math markup-inline-math)
  ()
  final: #t)

(defstruct (txi-soft-break markup-soft-break)
  ()
  final: #t)

(defstruct (txi-hard-break markup-hard-break)
  ()
  final: #t)

(defstruct (txi-nonbreaking-space markup-nonbreaking-space)
  ()
  final: #t)

(defstruct (txi-heading markup-heading)
  ()
  final: #t)

(defstruct (txi-code-block markup-code-block)
  ()
  final: #t)

(defstruct (txi-bullet-list markup-bullet-list)
  ()
  final: #t)

(defstruct (txi-ordered-list markup-ordered-list)
  ()
  final: #t)

(defstruct (txi-row markup-row)
  ()
  final: #t)

(defstruct (txi-cell markup-cell)
  ()
  final: #t)

(defstruct (txi-link markup-link)
  ()
  final: #t)

(defstruct (txi-reference markup-reference)
  ()
  final: #t)

;;; A @deffn, @defvr and so on: a definition list, whose terms are the lines of the
;;; definition, the first and those of @deffnx, and whose one definition is the text.
(defstruct (txi-definition-block markup-definition-list)
  ()
  final: #t)

;;; A line of a definition block, such as
;;;   @deffn procedure vector-ref @var{vector} @var{k}
;;; The children are the whole line, with the name. category is "procedure", and
;;; arguments is the part after the name, as nodes.
(defstruct (txi-definition-line markup-term)
  ((category  : :string)
   (name      : :string)
   (arguments : :list))
  final: #t)

(def (txi-definition-block-lines (block : txi-definition-block)) => :list
  (filter txi-definition-line? block.children))

(def (txi-definition-block-body (block : txi-definition-block)) => :list
  (let (definition (find txi-definition? block.children))
    (if definition (markup-container-children definition) [])))

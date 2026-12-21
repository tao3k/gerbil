;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Markdown nodes: a final subclass of each kind of markup node.
(import ../base/ast)
(export (import: ../base/ast)
        (struct-out
  md-document
  md-paragraph
  md-section
  md-div
  md-block-quote
  md-list-item
  md-definition-list
  md-definition-list-item
  md-term
  md-definition
  md-table
  md-caption
  md-emph
  md-strong
  md-span
  md-mark
  md-superscript
  md-subscript
  md-insert
  md-delete
  md-double-quoted
  md-single-quoted
  md-text
  md-verbatim
  md-inline-math
  md-display-math
  md-url
  md-email
  md-footnote-reference
  md-thematic-break
  md-soft-break
  md-hard-break
  md-nonbreaking-space
  md-heading
  md-code-block
  md-raw-block
  md-raw-inline
  md-bullet-list
  md-ordered-list
  md-task-list
  md-task-list-item
  md-row
  md-cell
  md-symbol
  md-smart-punctuation
  md-link
  md-image
  md-reference
  md-footnote))

;;; front-matter is the YAML between the --- lines at the start, as text, or #f.
(defstruct (md-document markup-document)
  ((front-matter :? :string))
  final: #t)

(defstruct (md-paragraph markup-paragraph)
  ()
  final: #t)

(defstruct (md-section markup-section)
  ()
  final: #t)

(defstruct (md-div markup-div)
  ()
  final: #t)

(defstruct (md-block-quote markup-block-quote)
  ()
  final: #t)

(defstruct (md-list-item markup-list-item)
  ()
  final: #t)

(defstruct (md-definition-list markup-definition-list)
  ()
  final: #t)

(defstruct (md-definition-list-item markup-definition-list-item)
  ()
  final: #t)

(defstruct (md-term markup-term)
  ()
  final: #t)

(defstruct (md-definition markup-definition)
  ()
  final: #t)

(defstruct (md-table markup-table)
  ()
  final: #t)

(defstruct (md-caption markup-caption)
  ()
  final: #t)

(defstruct (md-emph markup-emph)
  ()
  final: #t)

(defstruct (md-strong markup-strong)
  ()
  final: #t)

(defstruct (md-span markup-span)
  ()
  final: #t)

(defstruct (md-mark markup-mark)
  ()
  final: #t)

(defstruct (md-superscript markup-superscript)
  ()
  final: #t)

(defstruct (md-subscript markup-subscript)
  ()
  final: #t)

(defstruct (md-insert markup-insert)
  ()
  final: #t)

(defstruct (md-delete markup-delete)
  ()
  final: #t)

(defstruct (md-double-quoted markup-double-quoted)
  ()
  final: #t)

(defstruct (md-single-quoted markup-single-quoted)
  ()
  final: #t)

(defstruct (md-text markup-text)
  ()
  final: #t)

(defstruct (md-verbatim markup-verbatim)
  ()
  final: #t)

(defstruct (md-inline-math markup-inline-math)
  ()
  final: #t)

(defstruct (md-display-math markup-display-math)
  ()
  final: #t)

(defstruct (md-url markup-url)
  ()
  final: #t)

(defstruct (md-email markup-email)
  ()
  final: #t)

(defstruct (md-footnote-reference markup-footnote-reference)
  ()
  final: #t)

(defstruct (md-thematic-break markup-thematic-break)
  ()
  final: #t)

(defstruct (md-soft-break markup-soft-break)
  ()
  final: #t)

(defstruct (md-hard-break markup-hard-break)
  ()
  final: #t)

(defstruct (md-nonbreaking-space markup-nonbreaking-space)
  ()
  final: #t)

(defstruct (md-heading markup-heading)
  ()
  final: #t)

(defstruct (md-code-block markup-code-block)
  ()
  final: #t)

(defstruct (md-raw-block markup-raw-block)
  ()
  final: #t)

(defstruct (md-raw-inline markup-raw-inline)
  ()
  final: #t)

(defstruct (md-bullet-list markup-bullet-list)
  ()
  final: #t)

(defstruct (md-ordered-list markup-ordered-list)
  ()
  final: #t)

(defstruct (md-task-list markup-task-list)
  ()
  final: #t)

(defstruct (md-task-list-item markup-task-list-item)
  ()
  final: #t)

(defstruct (md-row markup-row)
  ()
  final: #t)

(defstruct (md-cell markup-cell)
  ()
  final: #t)

(defstruct (md-symbol markup-symbol)
  ()
  final: #t)

(defstruct (md-smart-punctuation markup-smart-punctuation)
  ()
  final: #t)

(defstruct (md-link markup-link)
  ()
  final: #t)

(defstruct (md-image markup-image)
  ()
  final: #t)

(defstruct (md-reference markup-reference)
  ()
  final: #t)

(defstruct (md-footnote markup-footnote)
  ()
  final: #t)

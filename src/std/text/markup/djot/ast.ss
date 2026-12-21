;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Djot nodes: a final subclass of each kind of markup node.
(import :std/error
        ../base/ast)
(export (import: ../base/ast)
        (struct-out
  djot-document
  djot-paragraph
  djot-section
  djot-div
  djot-block-quote
  djot-list-item
  djot-definition-list
  djot-definition-list-item
  djot-term
  djot-definition
  djot-table
  djot-caption
  djot-emph
  djot-strong
  djot-span
  djot-mark
  djot-superscript
  djot-subscript
  djot-insert
  djot-delete
  djot-double-quoted
  djot-single-quoted
  djot-text
  djot-verbatim
  djot-inline-math
  djot-display-math
  djot-url
  djot-email
  djot-footnote-reference
  djot-thematic-break
  djot-soft-break
  djot-hard-break
  djot-nonbreaking-space
  djot-heading
  djot-code-block
  djot-raw-block
  djot-raw-inline
  djot-bullet-list
  djot-ordered-list
  djot-task-list
  djot-task-list-item
  djot-row
  djot-cell
  djot-symbol
  djot-smart-punctuation
  djot-link
  djot-image
  djot-reference
  djot-footnote)
        DjotResourceError
        DjotResourceError?)

(defstruct (djot-document markup-document)
  ()
  final: #t)

(defstruct (djot-paragraph markup-paragraph)
  ()
  final: #t)

(defstruct (djot-section markup-section)
  ()
  final: #t)

(defstruct (djot-div markup-div)
  ()
  final: #t)

(defstruct (djot-block-quote markup-block-quote)
  ()
  final: #t)

(defstruct (djot-list-item markup-list-item)
  ()
  final: #t)

(defstruct (djot-definition-list markup-definition-list)
  ()
  final: #t)

(defstruct (djot-definition-list-item markup-definition-list-item)
  ()
  final: #t)

(defstruct (djot-term markup-term)
  ()
  final: #t)

(defstruct (djot-definition markup-definition)
  ()
  final: #t)

(defstruct (djot-table markup-table)
  ()
  final: #t)

(defstruct (djot-caption markup-caption)
  ()
  final: #t)

(defstruct (djot-emph markup-emph)
  ()
  final: #t)

(defstruct (djot-strong markup-strong)
  ()
  final: #t)

(defstruct (djot-span markup-span)
  ()
  final: #t)

(defstruct (djot-mark markup-mark)
  ()
  final: #t)

(defstruct (djot-superscript markup-superscript)
  ()
  final: #t)

(defstruct (djot-subscript markup-subscript)
  ()
  final: #t)

(defstruct (djot-insert markup-insert)
  ()
  final: #t)

(defstruct (djot-delete markup-delete)
  ()
  final: #t)

(defstruct (djot-double-quoted markup-double-quoted)
  ()
  final: #t)

(defstruct (djot-single-quoted markup-single-quoted)
  ()
  final: #t)

(defstruct (djot-text markup-text)
  ()
  final: #t)

(defstruct (djot-verbatim markup-verbatim)
  ()
  final: #t)

(defstruct (djot-inline-math markup-inline-math)
  ()
  final: #t)

(defstruct (djot-display-math markup-display-math)
  ()
  final: #t)

(defstruct (djot-url markup-url)
  ()
  final: #t)

(defstruct (djot-email markup-email)
  ()
  final: #t)

(defstruct (djot-footnote-reference markup-footnote-reference)
  ()
  final: #t)

(defstruct (djot-thematic-break markup-thematic-break)
  ()
  final: #t)

(defstruct (djot-soft-break markup-soft-break)
  ()
  final: #t)

(defstruct (djot-hard-break markup-hard-break)
  ()
  final: #t)

(defstruct (djot-nonbreaking-space markup-nonbreaking-space)
  ()
  final: #t)

(defstruct (djot-heading markup-heading)
  ()
  final: #t)

(defstruct (djot-code-block markup-code-block)
  ()
  final: #t)

(defstruct (djot-raw-block markup-raw-block)
  ()
  final: #t)

(defstruct (djot-raw-inline markup-raw-inline)
  ()
  final: #t)

(defstruct (djot-bullet-list markup-bullet-list)
  ()
  final: #t)

(defstruct (djot-ordered-list markup-ordered-list)
  ()
  final: #t)

(defstruct (djot-task-list markup-task-list)
  ()
  final: #t)

(defstruct (djot-task-list-item markup-task-list-item)
  ()
  final: #t)

(defstruct (djot-row markup-row)
  ()
  final: #t)

(defstruct (djot-cell markup-cell)
  ()
  final: #t)

(defstruct (djot-symbol markup-symbol)
  ()
  final: #t)

(defstruct (djot-smart-punctuation markup-smart-punctuation)
  ()
  final: #t)

(defstruct (djot-link markup-link)
  ()
  final: #t)

(defstruct (djot-image markup-image)
  ()
  final: #t)

(defstruct (djot-reference markup-reference)
  ()
  final: #t)

(defstruct (djot-footnote markup-footnote)
  ()
  final: #t)

(defalias DjotResourceError MarkupResourceError)
(defalias DjotResourceError? MarkupResourceError?)

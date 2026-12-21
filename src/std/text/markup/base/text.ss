;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; The plain text of markup nodes.
(import (only-in :std/string/misc string-concatenate-reverse)
        ./ast)
(export inline-string-content
        normalize-reference-label)

;;; The text of nodes and their children, with breaks as newlines and without
;;; footnote references; for heading identifiers and alt text.
(def (inline-string-content (nodes : :list)) => :string
  (let (fragments [])
    (def (visit (nodes : :list)) => :void
      (for-each
        (lambda ((node : markup-node)) => :void
          (cond ((markup-footnote-reference? node)
                 (void))
                ((markup-textual? node)
                 (using (node :- markup-textual) (set! fragments (cons node.text fragments))))
                ((or (markup-soft-break? node) (markup-hard-break? node)) (set! fragments (cons "\n" fragments)))
                ((markup-container? node)
                 (using (node :- markup-container) (visit node.children)))))
        nodes))

    (visit nodes)
    (string-concatenate-reverse fragments)))

;;; A label as references are matched: the white space between words is one space,
;;; and there is none at either end. Case is kept.
(def (normalize-reference-label (label : :string)) => :string
  (let loop ((p 0) (space? #f) (characters [])) => :string
    (if (= p (string-length label)) (list->string (reverse characters))
        (let (c (string-ref label p))
          (if (memv c '(#\space #\tab #\newline #\return)) (loop (+ p 1) (pair? characters) characters)
              (loop (+ p 1) #f (cons c (if space? (cons #\space characters) characters))))))))

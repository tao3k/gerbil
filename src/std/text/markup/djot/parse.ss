;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import (only-in :gerbil/core/runtime char-set:punctuation char-set-contains?)
        ./ast
        ./block
        ../base/document)
(export string->djot)

;;; Djot prose removes punctuation rather than replacing it with separators.
;;; Gambit's Unicode punctuation set preserves letters and combining marks.
(def (djot-heading-id (text : :string)) => :string
  (let ((port (open-output-string))
        (separator? #f)
        (written? #f))
    (string-for-each
     (lambda ((char : :char)) => :void
       (let (code (char->integer char))
         (cond
          ((char-whitespace? char) (when written? (set! separator? #t)))
          ((and (not (memv char '(#\_ #\-)))
                (or (char-set-contains? char-set:punctuation char)
                    (<= 33 code 47) (<= 58 code 64) (<= 91 code 96) (<= 123 code 126)))
           (void))
          (else
           (when separator?
             (write-char #\- port)
             (set! separator? #f))
           (write-char char port)
           (set! written? #t)))))
     text)
    (get-output-string port)))

(def (string->djot (input : :string)
                   source-locations: (locations? : :boolean := #f))
  => djot-document
  (let (document (make-djot-document [] [] (and locations? (document-source input))
                                     (parse-blocks input locations?) [] [] []))
    (check-document-nesting! (markup-container-children document) 0)
    (collect-definitions! document)
    (finalize-headings! document make-djot-reference djot-heading-id)
    (sectionize! document make-djot-section)
    (check-document-nesting! (markup-container-children document) 0)
    document))

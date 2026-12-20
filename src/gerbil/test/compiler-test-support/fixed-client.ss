;;; -*- Gerbil -*-
(import "fixed-provider")
(export main)

(def (main)
  (replace!)
  (unless (equal? (fixed (zero) 1 2 3 (collect 4 5) (changeable 6))
                  '(0 1 2 3 (4 5) 6))
    (error "wrong arguments at the imported entry")))

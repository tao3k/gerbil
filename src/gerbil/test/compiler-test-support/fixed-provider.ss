;;; -*- Gerbil -*-
(export #t)

(def (zero) 0)
(def (fixed a b c d e f) (list a b c d e (car f)))
(def (collect x . xs) (cons x xs))
(def (changeable x) x)
(def (replace!)
  (set! changeable (lambda args args)))

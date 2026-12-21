;; the optimizer crashed on calls to a keyword lambda expression
(def (f)
  ((lambda (a k: (k 3)) (list a k)) 1 k: 9))
(def (g)
  ((lambda (a (b 2) k: (k 3)) (list a b k)) 1 k: 9))
(unless (equal? (list (f) (g)) '((1 9) (1 2 9)))
  (error "bad keyword lambda call" (f) (g)))

(import :std/test)
(defstruct item (x))

;; The types of the two results depend on each other through the clauses
(def (split-last lst)
  (let loop ((rest lst) (acc []))
    (match rest
      ([] (values lst #f))
      ([(? item? last)] (values (reverse acc) last))
      ([x . rest] (loop rest [x . acc])))))

(def (split lst)
  (let-values (((init last) (split-last lst)))
    [init (and last (item-x last))]))

(def (main)
  (check (split []) => [[] #f])
  (check (split [1 2]) => [[1 2] #f])
  (check (split [1 2 (make-item 3)]) => [[1 2] 3]))

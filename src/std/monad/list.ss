;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; the List monad: computations with any number of results
(import :std/instance
        (only-in :std/list/list append-map)
        ./interface)
(export)

;; a list is a :pair or :null
(defrule (deflist-instance Interface method ...)
  (begin
    (instance Interface :pair method ...)
    (instance Interface :null method ...)))

(deflist-instance Monad
  ((return a) [a])
  ((>>= ma f) (append-map f ma))
  ((>> ma mb) (append-map (lambda (_) mb) ma)))

(deflist-instance Fail
  ((fail . _) []))

(deflist-instance Zero
  ((zero) []))

(deflist-instance Plus
  ((plus a b) (append a b)))

(deflist-instance Or
  ((or a b) (if (null? a) b a)))

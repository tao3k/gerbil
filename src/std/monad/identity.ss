;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; the Identity monad
(import :std/instance
        ./interface)
(export (struct-out monad)
        Identity)

;; The base of the other monads, which inherit `>>`.
;;
;; There's deliberately no instance for all types, `:t`: an interface object is
;; also of that type. So a monad that has been cast to one interface would
;; silently become Identity when it is cast to Monad.
(defstruct monad ())

;; This isn't (instance (m Monad) monad ...), as that casts to Monad for every
;; call, of `return` and `>>=` too.
(instance Monad (self monad)
  ((return a) a)
  ((>>= ma f) (f ma))
  ((>> ma mb) (Monad->>= self ma (lambda (_) mb))))

(def Identity (make-monad))

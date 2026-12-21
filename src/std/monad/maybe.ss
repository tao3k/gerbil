;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; the maybeT transformer, and MaybeMonad, the maybe monad
;;;
;;; A value is an option of :std/struct/option in the inner monad: (Some a), or
;;; #f for nothing. So #f itself can be a value, as (Some #f).
(import :std/instance
        :std/struct/option
        ./interface
        ./identity
        ./transformer
        ./syntax)
(export MaybeMonad
        (struct-out maybeT))

(defstruct (maybeT direct-transformer) ())

(def MaybeMonad (make-maybeT Identity))

(instance Monad (self maybeT)
  ((return a)
   (using (inner self.inner : Monad)
     (inner.return (Some a))))
  ((>>= ma f)
   (du (inner self.inner : Monad)
     opt <- ma
     (if opt
       (f (option-ref opt))
       (inner.return #f)))))

(instance Transformer (self maybeT)
  ((lift c)
   (du (inner self.inner : Monad)
     a <- c
     (inner.return (Some a)))))

(instance Zero (self maybeT)
  ((zero) (Monad-return self.inner #f)))

(instance Fail (self maybeT)
  ((fail . _) (Monad-return self.inner #f)))

(instance Or (self maybeT)
  ((or a b)
   (du (inner self.inner : Monad)
     opt <- a
     (if opt (inner.return opt) b))))

;; there's only room for one value
(instance Plus (self maybeT)
  ((plus a b) (Or-or self a b)))

(instance MonadWriter (self maybeT)
  ((listen ma)
   (du (inner self.inner : MonadWriter)
     both <- (inner.listen ma)
     (with ([opt . output] both)
       (inner.return (and opt (Some [(option-ref opt) . output])))))))

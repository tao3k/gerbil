;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; the errorT transformer
;;;
;;; An error is a value of the inner monad that is an Error object. >>= doesn't
;;; pass it on, so returning an Error is the same as throwing it.
(import :std/error
        :std/instance
        ./interface
        ./transformer
        ./syntax)
(export (struct-out errorT))

(defstruct (errorT direct-transformer) ())

(instance Monad (self errorT)
  ((return a)
   (using (inner self.inner : Monad)
     (inner.return a)))
  ((>>= ma f)
   (using (me self : ErrorHandler)
     (du (inner self.inner : Monad)
       a <- ma
       (if (me.error? a)
         (inner.return a)
         (f a))))))

(instance Transformer errorT
  ((lift c) c))

(instance ErrorHandler (self errorT)
  ((error? thing) (Error? thing))
  ((throw message . irritants)
   (using (inner self.inner : Monad)
     (inner.return (Error message irritants: irritants))))
  ((catch exp handler)
   (using (me self : ErrorHandler)
     (du (inner self.inner : Monad)
       a <- exp
       (if (me.error? a)
         (handler a)
         (inner.return a))))))

(instance MonadWriter (self errorT)
  ((listen ma)
   (du (inner self.inner : MonadWriter)
     both <- (inner.listen ma)
     (inner.return (if (Error? (car both)) (car both) both)))))

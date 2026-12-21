;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; the contT transformer: continuations as values
;;;
;;; A value is a procedure that takes the continuation, which returns a value of
;;; the inner monad. Unlike the continuations of Scheme, these also work with
;;; what only exists in the monad, such as its state.
(import :std/instance
        ./interface
        ./identity
        ./transformer
        ./syntax)
(export cont
        (struct-out contT))

(defstruct (contT transformer) ())

(def cont (make-contT Identity))

(instance Monad contT
  ((return a)
   (lambda (k) (k a)))
  ((>>= ma f)
   (lambda (k)
     (ma (lambda (a) ((f a) k))))))

(instance Transformer (self contT)
  ((lift c)
   (lambda (k) (Monad->>= self.inner c k))))

;; the default continuation returns the value in the inner monad
(instance Runnable (self contT)
  ((run . args)
   (match args
     ([ma] (ma (lambda (a) (Monad-return self.inner a))))
     ([ma k] (ma k)))))

(instance MonadCont contT
  ((call/cc f)
   (lambda (k)
     ((f (lambda (a) (lambda (_) (k a)))) k))))

;; the continuation runs in the original environment again
(instance MonadReader (self contT)
  ((local f ma)
   (lambda (k)
     (du (inner self.inner : MonadReader)
       env <- (inner.ask)
       (inner.local f (ma (lambda (a) (inner.local (lambda (_) env) (k a)))))))))

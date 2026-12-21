;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; the base of the monad transformers
(import :std/instance
        ./interface
        ./identity
        ./syntax)
(export (struct-out transformer
                    direct-transformer
                    applied-transformer))

;; inner is the monad that is transformed
(defstruct (transformer monad) (inner))

;; What only makes a value of the inner monad can be lifted. So these methods
;; are the same for all transformers, however deep the stack is, and a
;; transformer only overrides the ones that it implements itself.
(instance State (self transformer)
  ((get) (Transformer-lift self (State-get self.inner)))
  ((put! s) (Transformer-lift self (State-put! self.inner s))))

(instance MonadState (self transformer)
  ((state f) (Transformer-lift self (MonadState-state self.inner f))))

(instance MonadReader (self transformer)
  ((ask) (Transformer-lift self (MonadReader-ask self.inner))))

(instance MonadWriter (self transformer)
  ((tell output) (Transformer-lift self (MonadWriter-tell self.inner output))))

(instance Zero (self transformer)
  ((zero) (Transformer-lift self (Zero-zero self.inner))))

(instance Fail (self transformer)
  ((fail . args) (Transformer-lift self (apply Fail-fail self.inner args))))

(instance ErrorHandler (self transformer)
  ((error? thing) (ErrorHandler-error? self.inner thing))
  ((throw message . irritants)
   (Transformer-lift self (apply ErrorHandler-throw self.inner message irritants))))

(instance Runnable (self transformer)
  ((run . args) (apply Runnable-run self.inner args)))

;; The other methods take monadic values, so they depend on what those are.

;; For a transformer whose values are values of the inner monad.
(defstruct (direct-transformer transformer) ())

(instance Or (self direct-transformer)
  ((or a b) (Or-or self.inner a b)))

(instance Plus (self direct-transformer)
  ((plus a b) (Plus-plus self.inner a b)))

(instance ErrorHandler (self direct-transformer)
  ((catch exp handler) (ErrorHandler-catch self.inner exp handler)))

(instance MonadReader (self direct-transformer)
  ((local f ma) (MonadReader-local self.inner f ma)))

(instance MonadWriter (self direct-transformer)
  ((censor f ma) (MonadWriter-censor self.inner f ma)))

;; For a transformer whose values are procedures that return values of the
;; inner monad. An error there has lost what the procedure was applied to, so
;; the handler gets the same as `exp`.
(defstruct (applied-transformer transformer) ())

(instance Or (self applied-transformer)
  ((or a b)
   (lambda (x) (Or-or self.inner (a x) (b x)))))

(instance Plus (self applied-transformer)
  ((plus a b)
   (lambda (x) (Plus-plus self.inner (a x) (b x)))))

(instance ErrorHandler (self applied-transformer)
  ((catch exp handler)
   (lambda (x)
     (ErrorHandler-catch self.inner (exp x) (lambda (e) ((handler e) x))))))

(instance MonadReader (self applied-transformer)
  ((local f ma)
   (lambda (x) (MonadReader-local self.inner f (ma x)))))

(instance MonadWriter (self applied-transformer)
  ((censor f ma)
   (lambda (x) (MonadWriter-censor self.inner f (ma x)))))

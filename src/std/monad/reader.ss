;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; the readerT transformer: an environment for a computation
;;;
;;; A value is a procedure from the environment to a value of the inner monad.
(import :std/instance
        ./interface
        ./identity
        ./transformer
        ./syntax)
(export reader
        (struct-out readerT))

(defstruct (readerT applied-transformer) ())

(def reader (make-readerT Identity))

(instance Monad (self readerT)
  ((return a)
   (lambda (_) (Monad-return self.inner a)))
  ((>>= ma f)
   (lambda (env)
     (du (inner self.inner : Monad)
       a <- (ma env)
       ((f a) env)))))

(instance Transformer readerT
  ((lift c) (lambda (_) c)))

(instance Runnable readerT
  ((run . args)
   (match args
     ([ma env] (ma env)))))

(instance MonadReader (self readerT)
  ((ask)
   (lambda (env) (Monad-return self.inner env)))
  ((local f ma)
   (lambda (env) (ma (f env)))))

(instance MonadWriter (self readerT)
  ((listen ma)
   (lambda (env) (MonadWriter-listen self.inner (ma env)))))

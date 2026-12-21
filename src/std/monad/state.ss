;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; the State monad and the stateT transformer
;;;
;;; A value of `state` is a procedure from a state to a pair of a value and the
;;; new state; one of `stateT` returns that pair in the inner monad.
(import :std/instance
        ./interface
        ./identity
        ./transformer
        ./syntax)
(export state
        (struct-out state-monad stateT))

(defstruct (state-monad monad) ())

(def state (make-state-monad))

(instance Monad state-monad
  ((return a) (lambda (s) [a . s]))
  ((>>= ma f)
   (lambda (s)
     (with ([a . s] (ma s))
       ((f a) s)))))

;; without a state, the monad itself is the state
(instance Runnable (self state-monad)
  ((run . args)
   (match args
     ([m] (m self))
     ([m . args] (apply m args)))))

(instance State state-monad
  ((get) (lambda (s) [s . s]))
  ((put! new) (lambda (s) [s . new])))

(instance (m MonadState) state-monad
  ((state f)
   (du m
     s <- (m.get)
     (with ([a . new] (f s))
       (m.>> (m.put! new) (m.return a))))))

(defstruct (stateT applied-transformer) ())

(instance Monad (self stateT)
  ((return a)
   (lambda (s)
     (using (inner self.inner : Monad)
       (inner.return [a . s]))))
  ((>>= ma f)
   (lambda (s)
     (du (inner self.inner : Monad)
       pair <- (ma s)
       (with ([a . s] pair)
         ((f a) s))))))

(instance Runnable stateT
  ((run . args)
   (match args
     ([m] (m (void)))
     ([m s] (m s)))))

(instance State (self stateT)
  ((get)
   (lambda (s)
     (using (inner self.inner : Monad)
       (inner.return [s . s]))))
  ((put! new)
   (lambda (s)
     (using (inner self.inner : Monad)
       (inner.return [s . new])))))

(instance MonadState (self stateT)
  ((state f)
   (lambda (s)
     (using (inner self.inner : Monad)
       (inner.return (f s))))))

;; [[a . s] . output] => [[a . output] . s]
(instance MonadWriter (self stateT)
  ((listen ma)
   (lambda (s)
     (du (inner self.inner : MonadWriter)
       both <- (inner.listen (ma s))
       (with ([[a . s] . output] both)
         (inner.return [[a . output] . s]))))))

(instance Transformer (self stateT)
  ((lift c)
   (lambda (s)
     (du (inner self.inner : Monad)
       a <- c
       (inner.return [a . s])))))

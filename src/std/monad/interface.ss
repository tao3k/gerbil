;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; :std/monad interfaces
(export (interface-out Monad
                       Runnable MonadRunnable
                       State MonadState
                       Fail MonadFail
                       Plus MonadPlus
                       Zero MonadZero MonadZeroPlus
                       Or MonadZeroOrPlus
                       ErrorHandler MonadError
                       MonadReader MonadWriter MonadCont
                       Transformer MonadTrans))

;; A monad value is what `return` makes and what `>>=` takes apart. The object
;; behind the interface only selects the methods, so any instance of it will do.
(interface Monad
  ;; wraps a plain value
  (return a)
  ;; passes the value in `ma` to `f`, which returns the next monadic value
  (>>= ma (f : :procedure))
  ;; sequences two monadic values, ignoring the value of the first
  (>> ma mb))

(interface Runnable
  (run . args))
(interface (MonadRunnable Monad Runnable))

(interface (State Runnable)
  ;; the state, as the value
  (get)
  ;; replaces the state; the value is the previous one
  (put! s))
(interface (MonadState Monad State)
  ;; `f` takes the state and returns a pair of a value and the new state
  (state (f : :procedure)))

(interface Fail
  (fail . args))
(interface (MonadFail Monad Fail))

;; all the results of both
(interface Plus
  (plus a b))
(interface (MonadPlus Monad Plus))

;; no result; the identity of `plus` and `or`
(interface Zero
  (zero))
(interface (MonadZero Monad Zero))
(interface (MonadZeroPlus Monad Zero Plus))

;; the results of the second only when the first has none
(interface Or
  (or a b))
(interface (MonadZeroOrPlus Monad Or Plus Zero))

(interface ErrorHandler
  (throw (message : :string) . irritants)
  ;; `handler` takes the error and returns a monadic value
  (catch exp (handler : :procedure))
  (error? thing) => :boolean)
(interface (MonadError Monad ErrorHandler))

;; Reader: an environment that a computation can read. These are only called
;; MonadReader and MonadWriter, as Reader and Writer are interfaces of :std/io.
(interface (MonadReader Monad)
  ;; the environment, as the value
  (ask)
  ;; runs `ma` in the environment that `f` makes from the current one
  (local (f : :procedure) ma))

;; Writer: output that is collected next to the values
(interface (MonadWriter Monad)
  ;; adds `output`; the value is void
  (tell output)
  ;; the value becomes a pair of the value and the output of `ma`
  (listen ma)
  ;; replaces the output of `ma` by the result of `f`
  (censor (f : :procedure) ma))

;; Continuation
(interface (MonadCont Monad)
  ;; `f` takes a procedure that leaves with a value, and returns a monadic value
  (call/cc (f : :procedure)))

(interface Transformer
  ;; makes a value of the inner monad into one of the transformed monad
  (lift c))
(interface (MonadTrans Monad Transformer))

;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; procedures for any monad
;;;
;;; The first argument is always the monad, as there's no type inference to find
;;; it. Those with an M work like the ones without it, in the monad.
(import ./interface
        ./syntax)
(export liftM
        apM
        joinM
        sequenceM
        mapM
        for-eachM
        foldM
        filterM
        zipWithM
        repeatM
        sumM
        guardM
        whenM
        unlessM
        getsM
        modifyM
        asksM)

;; applies `f` to the results of `mas`, from left to right
(def (liftM (m : Monad) (f : :procedure) . mas)
  (let loop ((rest mas) (args []))
    (match rest
      ([ma . rest]
       (m.>>= ma (lambda (a) (loop rest [a . args]))))
      (else
       (m.return (apply f (reverse args)))))))

;; like liftM, but the procedure is also a result
(def (apM (m : Monad) mf . mas)
  (m.>>= mf (lambda (f) (apply liftM m f mas))))

;; takes a monadic value out of another one
(def (joinM (m : Monad) mma)
  (m.>>= mma identity))

;; a list of the results of `f`
(def (mapM (m : Monad) (f : :procedure) (lst : :list))
  (foldM/reverse m
    (lambda (x acc)
      (du m
        a <- (f x)
        (m.return [a . acc])))
    lst))

(def (foldM/reverse (m : Monad) (f : :procedure) (lst : :list))
  (m.>>= (foldM m f [] lst)
         (lambda (acc) (m.return (reverse acc)))))

;; runs a list of monadic values, and returns a list of their results
(def (sequenceM (m : Monad) (mas : :list))
  (mapM m identity mas))

;; like mapM, for the effects only
(def (for-eachM (m : Monad) (f : :procedure) (lst : :list))
  (let loop ((rest lst))
    (match rest
      ([x . rest]
       (m.>>= (f x) (lambda (_) (loop rest))))
      (else
       (m.return (void))))))

;; like foldl: `f` takes an element and the result so far
(def (foldM (m : Monad) (f : :procedure) init (lst : :list))
  (let loop ((rest lst) (acc init))
    (match rest
      ([x . rest]
       (m.>>= (f x acc) (lambda (acc) (loop rest acc))))
      (else
       (m.return acc)))))

(def (filterM (m : Monad) (pred : :procedure) (lst : :list))
  (foldM/reverse m
    (lambda (x acc)
      (du m
        keep? <- (pred x)
        (m.return (if keep? [x . acc] acc))))
    lst))

;; like mapM for two lists, as long as the shorter one
(def (zipWithM (m : Monad) (f : :procedure) (as : :list) (bs : :list))
  (let loop ((as as) (bs bs) (acc []))
    (if (and (pair? as) (pair? bs))
      (m.>>= (f (car as) (car bs))
             (lambda (a) (loop (cdr as) (cdr bs) [a . acc])))
      (m.return (reverse acc)))))

;; runs `ma` n times, and returns a list of the results
(def (repeatM (m : Monad) (n : :fixnum) ma)
  (let loop ((n n) (acc []))
    (if (fx> n 0)
      (m.>>= ma (lambda (a) (loop (fx1- n) [a . acc])))
      (m.return (reverse acc)))))

;; the `plus` of all of `mas`
(def (sumM (m : MonadZeroPlus) (mas : :list))
  (foldr (lambda (a b) (m.plus a b)) (m.zero) mas))

;; `zero`, unless `test` is true
(def (guardM (m : MonadZero) test)
  (if test (m.return (void)) (m.zero)))

;; these only evaluate the body when it's needed
(defrule (whenM m test body ...)
  (if test
    (let () body ...)
    (Monad-return m (void))))

(defrule (unlessM m test body ...)
  (whenM m (not test) body ...))

;; `f` of the state
(def (getsM (m : MonadState) (f : :procedure))
  (m.>>= (m.get) (lambda (s) (m.return (f s)))))

;; replaces the state by `f` of it
(def (modifyM (m : MonadState) (f : :procedure))
  (m.state (lambda (s) (cons (void) (f s)))))

;; `f` of the environment
(def (asksM (m : MonadReader) (f : :procedure))
  (m.>>= (m.ask) (lambda (env) (m.return (f env)))))

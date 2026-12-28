;;; -*- Gerbil -*-
;;; © vyzo
;;; spin locks
(export SpinLock SpinLock?
        spin-lock!
        spin-unlock!
        do-with-spin-lock)


(defstruct SpinLock ((lk :- :vector) (max :- :fixnum))
  constructor: :init!
  final: #t)

(defmethod {:init! SpinLock}
  (lambda (self (max-spin 10 : :fixnum))
    (set! self.lk (vector #f))
    (set! self.max max-spin)))

(definline (spin-lock! (lock : SpinLock))
  (let ((lk lock.lk) (max-spin lock.max) (self (current-thread)))
    (let again ((spin 0))
      (let ((owner (let ()
                     (declare (not interrupts-enabled))
                     (##vector-cas! lk 0 self #f))))
        (cond
         ((not owner)
          #!void)
         ((##fx< spin max-spin)
          (cond-expand
            ((not gerbil-smp)
             (##thread-yield!)))
          (again (##fx+ spin 1)))
         (else
          (let ()
            ;; Always poll for GC/VM safepoints while waiting unlocked so a
            ;; lock holder parked at a STW GC barrier can never deadlock.
            (declare (interrupts-enabled))
            (__check-spin-deadlock! lk owner self)
            (##thread-yield!)
            (again 0))))))))

(def (__check-spin-deadlock! lk owner self)
  (declare (not interrupts-enabled))
  (when (thread? owner)
    (cond
     ((eq? owner self)
      (##thread-deadlock-action!))
     ((and (thread-dead? owner)
           (eq? (##vector-ref lk 0) owner))
      (##thread-abandoned-mutex-action!)))))

(definline (spin-unlock! (lock : SpinLock))
  (let (lk lock.lk)
    (declare (not interrupts-enabled))
    (##vector-cas! lk 0 #f (current-thread))))

(defrules do-with-spin-lock ()
  ((_ lock-expr ~ klass body rest ...)
   (signature-contract? #'(~ klass))
   (~ (do-with-spin-lock lock-expr body rest ...)
      klass))
  ((_ lock-expr body rest ...)
   (let (lock lock-expr)
    (spin-lock! lock)
    (let (result (begin body rest ...))
      (spin-unlock! lock)
      result))))

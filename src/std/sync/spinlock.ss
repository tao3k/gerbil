;;; -*- Gerbil -*-
;;; © vyzo
;;; spin locks (native SRFI-230 TTAS acquire/release with CPU relax & GC safepoint)
(import ./atomic)
(export SpinLock SpinLock?
        spin-lock!
        spin-unlock!
        with-spin-lock
        do-with-spin-lock)

;; Owner slot backed by a 128B-padded SRFI-230 AtomicBox so distinct locks
;; never false-share cache lines on multi-core SMP.
(defstruct SpinLock ((lk :- AtomicBox) (max :- :fixnum))
  constructor: :init!
  final: #t)

(defmethod {:init! SpinLock}
  (lambda (self (max-spin 10 : :fixnum))
    (set! self.lk (make-padded-atomic-box #f))
    (set! self.max max-spin)))

(def (%spin-safepoint!)
  ;; Always poll for GC/VM safepoints while waiting unlocked so a lock holder
  ;; parked at a STW GC barrier can never deadlock.
  (declare (interrupts-enabled))
  (##thread-yield!))

(def (__check-spin-deadlock! (lk :- AtomicBox) owner self)
  (when (thread? owner)
    (cond
     ((eq? owner self)
      (##thread-deadlock-action!))
     ((and (thread-dead? owner)
           (eq? (atomic-box-ref lk 'acquire) owner))
      (##thread-abandoned-mutex-action!)))))

(definline (spin-lock! (lock : SpinLock))
  (let ((lk lock.lk) (max-spin lock.max) (self (current-thread)))
    (let again ((spin 0))
      ;; Test-and-test-and-set (TTAS): avoid hammering cache lines with RMW CAS
      ;; while another core holds the lock.
      (let ((cur (atomic-box-ref lk 'relaxed)))
        (if (not cur)
          (let ((prev (atomic-box-compare-and-swap! lk #f self 'acquire)))
            (if (not prev)
              #!void
              (again spin)))
          (cond
           ((##fx< spin max-spin)
            (cond-expand
              (gerbil-smp (atomic-pause!))
              (else (##thread-yield!)))
            (again (##fx+ spin 1)))
           (else
            (__check-spin-deadlock! lk cur self)
            (%spin-safepoint!)
            (again 0))))))))

(definline (spin-unlock! (lock : SpinLock))
  (atomic-box-compare-and-swap! lock.lk (current-thread) #f 'release))

(def {R} (with-spin-lock (lock : SpinLock) (thunk : (Fn () R)))
  => R
  (spin-lock! lock)
  (unwind-protect
    (thunk)
    (spin-unlock! lock)))

(defrules do-with-spin-lock ()
  ((_ lock-expr ~ klass body rest ...)
   (signature-contract? #'(~ klass))
   (~ (do-with-spin-lock lock-expr body rest ...)
      klass))
  ((_ lock-expr body rest ...)
   (let (lock lock-expr)
     (spin-lock! lock)
     (unwind-protect
       (begin body rest ...)
       (spin-unlock! lock)))))

;;; -*- Gerbil -*-
;;; © vyzo
;;; thread barriers (native SRFI-230 lock-free counter + lazy owned-mutex wakeup)
(import :std/error
        ./atomic
        ./mutex-guard)
(export Barrier? Barrier
        (rename: make-Barrier make-barrier)
        barrier-wait!
        barrier-post!
        barrier-error!
        with-barrier-error)

(defstruct Barrier
  ((count   :- AtomicFxBox)
   (limit   :- :fixnum)
   (waiters :- AtomicFxBox)
   (exn     :- AtomicBox)
   (sync    :- AtomicBox))
  constructor: :init!
  final: #t)

(defmethod {:init! Barrier}
  (lambda (self (limit :~ nonnegative-fixnum? :- :fixnum))
    (set! self.count (make-atomic-fxbox 0))
    (set! self.limit limit)
    (set! self.waiters (make-atomic-fxbox 0))
    (set! self.exn (make-atomic-box #f))
    (set! self.sync (make-atomic-box #f))))

(def (%barrier-ensure-sync! (b :- Barrier))
  (let ((s (atomic-box-ref b.sync 'acquire)))
    (if s
      s
      (let* ((cand (cons (make-mutex 'barrier) (make-condition-variable 'barrier)))
             (prev (atomic-box-compare-and-swap! b.sync #f cand 'acquire-release)))
        (if prev prev cand)))))

(def (%barrier-wake! (b :- Barrier))
  (when (fx> (atomic-fxbox-ref b.waiters 'sequentially-consistent) 0)
    (let ((s (atomic-box-ref b.sync 'acquire)))
      (when s
        (let ((mx (car s))
              (cv (cdr s)))
          (with-deferred-mutex mx
            (%cv-broadcast! cv)))))))

(def (%barrier-waiter-reg! (wbox :- AtomicFxBox) (reg-box :- :vector))
  => :void
  (declare (not interrupts-enabled))
  (atomic-fxbox+/fetch! wbox 1 'sequentially-consistent)
  (##vector-set! reg-box 0 #t)
  (void))

(def (%barrier-waiter-unreg! (wbox :- AtomicFxBox) (reg-box :- :vector))
  => :void
  (declare (not interrupts-enabled))
  (when (##vector-ref reg-box 0)
    (##vector-set! reg-box 0 #f)
    (atomic-fxbox-/fetch! wbox 1 'relaxed))
  (void))

(def (barrier-wait! (b : Barrier))
  => :void
  ;; Fast path: check error or completion without touching mutexes.
  (let ((e (atomic-box-ref b.exn 'acquire)))
    (when e
      (abort! (raise e))))
  (if (fx>= (atomic-fxbox-ref b.count 'acquire) b.limit)
    (void)
    (let* ((s (%barrier-ensure-sync! b))
           (mx (car s))
           (cv (cdr s))
           (reg-box (##vector #f)))
      (%with-idempotent-cleanup
        (lambda ()
          (with-owned-mutex-wait mx
            (%barrier-waiter-reg! b.waiters reg-box)
            (let loop ()
              ;; SeqCst Dekker re-check paired with b.waiters SeqCst registration.
              (let ((e (atomic-box-ref b.exn 'sequentially-consistent)))
                (cond
                 (e
                  (abort! (raise e)))
                 ((fx< (atomic-fxbox-ref b.count 'sequentially-consistent) b.limit)
                  (%cv-wait-relock! mx cv)
                  (loop))
                 (else
                  (void)))))))
        (lambda ()
          (%barrier-waiter-unreg! b.waiters reg-box))))))

(def (barrier-post! (b : Barrier))
  => :void
  (let ((prev (atomic-fxbox+/fetch! b.count 1 'sequentially-consistent)))
    (unless (fx< (fx+ prev 1) b.limit)
      (%barrier-wake! b))
    (void)))

(def (barrier-error! (b : Barrier) exn)
  => :void
  (atomic-box-compare-and-swap! b.exn #f exn 'sequentially-consistent)
  (%barrier-wake! b)
  (void))

(defrules with-barrier-error ()
  ((_ b expr rest ...)
   (try
    expr rest ...
    (catch (e)
      (barrier-error! b e)
      (raise e)))))

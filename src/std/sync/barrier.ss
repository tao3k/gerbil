;;; -*- Gerbil -*-
;;; © vyzo
;;; thread barriers
(import :std/error
        :gerbil/runtime/util
        ./atomic
        ./mutex-guard)
(export Barrier? Barrier
        (rename: make-Barrier make-barrier)
        barrier-wait!
        barrier-post!
        barrier-error!
        with-barrier-error)

;; Scheme can raise #f; failure presence must not depend on payload truth.
;; Inline atomic layout (zero mutex/condvar allocation on uncontended trips):
;;   sync    = #f until slow path / error needed, lazily CAS-installed (mx . cv)
;;   tripped = 0=open, 1=passed, 2=failed
;;   count   = atomic posted count
;;   limit   = target post count
;;   exn     = first failure payload
;;   failed? = boolean guarded by sync mx
;;   waiters = Dekker SeqCst parked waiter count
(defstruct Barrier ((sync    :- :t)
                    (tripped :- :fixnum)
                    (count   :- :fixnum)
                    (limit   :- :fixnum)
                    exn
                    (failed? :- :boolean)
                    (waiters :- :fixnum))
  constructor: :init! final: #t)

(defmethod {:init! Barrier}
  (lambda (self (limit :~ nonnegative-fixnum? :- :fixnum))
    (set! self.sync #f)
    (set! self.tripped (if (fx= limit 0) 1 0))
    (set! self.count 0)
    (set! self.limit limit)
    (set! self.failed? #f)
    (set! self.waiters 0)))

(def (%barrier-ensure-sync! (b :- Barrier))
  (let ((cur (struct-atomic-ref Barrier b sync acquire)))
    (if cur
      cur
      (let* ((cand (cons (make-mutex 'barrier) (make-condition-variable 'barrier)))
             (prev (struct-atomic-cas! Barrier b sync #f cand acquire-release)))
        (if prev prev cand)))))

(def (%barrier-waiters-add! (b :- Barrier) (delta :- :fixnum))
  (declare (not interrupts-enabled))
  (let loop ()
    (let ((cur (:- (struct-atomic-ref Barrier b waiters sequentially-consistent) :fixnum)))
      (unless (##fx= (:- (struct-atomic-cas! Barrier b waiters cur (##fx+ cur delta) sequentially-consistent) :fixnum) cur)
        (__cpu-relax!)
        (loop)))))

(def (%barrier-waiter-register! (b :- Barrier) reg-box)
  (declare (not interrupts-enabled))
  (unless (##vector-ref reg-box 0)
    (%barrier-waiters-add! b 1)
    (##vector-set! reg-box 0 #t)))

(def (%barrier-waiter-unregister! (b :- Barrier) reg-box)
  (declare (not interrupts-enabled))
  (when (##vector-ref reg-box 0)
    (##vector-set! reg-box 0 #f)
    (%barrier-waiters-add! b -1)))

(def (%barrier-broadcast! (b :- Barrier))
  (declare (not interrupts-enabled))
  (let ((sync (struct-atomic-ref Barrier b sync acquire)))
    (when sync
      (let ((mx (##car sync))
            (cv (##cdr sync)))
        (with-internal-mutex-uninterruptible! mx
          (%mx-unlock! mx)
          (%cv-broadcast! cv))))))

;; Single slow-path park step: returns tripped state (0=spurious/retry, 1=passed, 2=failed).
(def (%barrier-park-step! (b :- Barrier) mx cv)
  => :fixnum
  (with-internal-mutex-cancellable! mx
    (let ((st (:- (struct-atomic-ref Barrier b tripped sequentially-consistent) :fixnum)))
      (if (##fx= st 0)
        (begin
          (%cv-wait! mx cv)
          (:- (struct-atomic-ref Barrier b tripped sequentially-consistent) :fixnum))
        (begin
          (%mx-unlock! mx)
          st)))))

(defrule (%barrier-spin-budget)
  (if (##fx> (##current-vm-processor-count) 1) 32 0))

(def (barrier-wait! (b : Barrier))
  => :void
  ;; Brief SMP-gated adaptive spin catches near-simultaneous arrivals without
  ;; allocating sync or parking (0 spins on -:p1).
  (let poll ((k (%barrier-spin-budget)))
    (let ((st (:- (struct-atomic-ref Barrier b tripped acquire) :fixnum)))
      (cond
       ((fx= st 1) (void))
       ((fx= st 2) (abort! (raise b.exn)))
       ((fx> k 0)
        (__cpu-relax!)
        (poll (fx- k 1)))
       (else
        (let* ((sync (%barrier-ensure-sync! b))
               (mx (##car sync))
               (cv (##cdr sync))
               (reg-box (##vector #f))
               (eh (##current-exception-handler))
               (st2
                (##with-exception-handler
                 (lambda (e)
                   (declare (not interrupts-enabled))
                   (%barrier-waiter-unregister! b reg-box)
                   (eh e))
                 (lambda ()
                   (%barrier-waiter-register! b reg-box)
                   (let loop ()
                     (let ((r (%barrier-park-step! b mx cv)))
                       (if (##fx= r 0)
                         (loop)
                         (begin
                           (%barrier-waiter-unregister! b reg-box)
                           r))))))))
          (if (fx= st2 1)
            (void)
            (abort! (raise b.exn)))))))))

(def (barrier-post! (b : Barrier))
  => :void
  ;; Already-tripped fast path avoids post-trip CAS cache-line traffic and fixnum wrap (Model 66).
  (when (##fx= (:- (struct-atomic-ref Barrier b tripped acquire) :fixnum) 0)
    ;; Keep count increment, tripped publish, and Dekker waiter wake uninterruptible (Model 45).
    (let ()
      (declare (not interrupts-enabled))
      (let ((limit b.limit))
        (let ((next
               (let loop ()
                 (let ((cur (:- (struct-atomic-ref Barrier b count acquire) :fixnum)))
                   (if (##fx>= cur limit)
                     cur
                     (let ((nxt (##fx+ cur 1)))
                       (if (##eq? (struct-atomic-cas! Barrier b count cur nxt acquire-release) cur)
                         nxt
                         (begin
                           (__cpu-relax!)
                           (loop)))))))))
          (unless (##fx< next limit)
            ;; Publish tripped=1 via SeqCst CAS (preserving failed=2) before Dekker waiters load.
            (struct-atomic-cas! Barrier b tripped 0 1 sequentially-consistent)
            (when (##fx> (:- (struct-atomic-ref Barrier b waiters sequentially-consistent) :fixnum) 0)
              (%barrier-broadcast! b)))))))
  (void))

;; Preserve the first failure even when its value is #f.
(def (barrier-error! (b : Barrier) exn)
  => :void
  (let* ((sync (%barrier-ensure-sync! b))
         (mx (##car sync))
         (cv (##cdr sync)))
    (with-internal-mutex-uninterruptible! mx
      (when (and (##not b.failed?)
                 (##fx= (:- (struct-atomic-ref Barrier b tripped acquire) :fixnum) 0))
        (set! b.exn exn)
        ;; Monotonic CAS 0 -> 2 preserves terminal tripped=1 (passed) against split-brain overwrite.
        (when (##fx= (:- (struct-atomic-cas! Barrier b tripped 0 2 sequentially-consistent) :fixnum) 0)
          (set! b.failed? #t)))
      (let ((wake? (##fx> (:- (struct-atomic-ref Barrier b waiters sequentially-consistent) :fixnum) 0)))
        (%mx-unlock! mx)
        (when wake?
          (%cv-broadcast! cv)))))
  (void))

(defrules with-barrier-error ()
  ((_ b expr rest ...)
   (try
    expr rest ...
    (catch (e)
      (barrier-error! b e)
      (raise e)))))

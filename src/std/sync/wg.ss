;;; -*- Gerbil -*-
;;; © fare
;;; transient parallel workgroups (native SRFI-230 LFQueue + Dekker park/wake)
(import :std/error
        :std/iter
        ./atomic
        ./concurrent
        ./mutex-guard)
(export WG? make-wg wg-add! wg-wait!)

;; State word (128B-padded AtomicFxBox):
;;   bit 0     : closed flag (%WG-CLOSED-BIT = 1)
;;   bits 1..  : in-flight wg-add! count (+%WG-ADDER-UNIT = 2)
;; Workers exit once state == %WG-CLOSED-BIT (closed AND all adders finished
;; enqueueing) and the lock-free queue is empty.
(def %WG-CLOSED-BIT 1)
(def %WG-ADDER-UNIT 2)
(def %WG-EMPTY (vector 'wg-empty))

(definstance WorkQueue (LFQueueOf (Fn () :t)))

(defstruct WG
  ((q       :- WorkQueue)
   (state   :- AtomicFxBox)
   (waiters :- AtomicFxBox)
   (mx      :- :mutex)
   (cv      :- :condvar)
   workers)
  final: #t)

(def (make-wg (cores : :fixnum))
  => WG
  (unless (fx>= cores 1)
    (raise-bad-argument make-wg "positive fixnum" cores))
  (let* ((q (WorkQueue))
         (state (make-padded-atomic-fxbox 0))
         (waiters (make-padded-atomic-fxbox 0))
         (mx (make-mutex 'wg))
         (cv (make-condition-variable 'wg))
         (wg (WG q state waiters mx cv #f))
         (threads (map (lambda (x) (spawn/name (list 'worker x) %wg-worker wg))
                       (iota cores))))
    (set! wg.workers threads)
    wg))

(def (%wg-waiter-reg! (wbox :- AtomicFxBox) (reg-box :- :vector))
  => :void
  (declare (not interrupts-enabled))
  (atomic-fxbox+/fetch! wbox 1 'sequentially-consistent)
  (##vector-set! reg-box 0 #t)
  (void))

(def (%wg-waiter-unreg! (wbox :- AtomicFxBox) (reg-box :- :vector))
  => :void
  (declare (not interrupts-enabled))
  (when (##vector-ref reg-box 0)
    (##vector-set! reg-box 0 #f)
    (atomic-fxbox-/fetch! wbox 1 'relaxed))
  (void))

(def (%wg-worker (wg :- WG))
  (let ((q wg.q)
        (state wg.state)
        (waiters wg.waiters)
        (mx wg.mx)
        (cv wg.cv)
        (smp-spins (cond-expand
                     (gerbil-smp (if (fx> (##current-vm-processor-count) 1) 32 0))
                     (else 0))))
    (let loop ((spins 0))
      (let ((next (lf-queue-try-dequeue! q %WG-EMPTY)))
        (cond
         ((not (eq? next %WG-EMPTY))
          (when (procedure? next)
            (next))
          (loop 0))
         ((fx= (atomic-fxbox-ref state 'acquire) %WG-CLOSED-BIT)
          ;; Final drain check after observing closed with 0 in-flight adders.
          (let ((tail (lf-queue-try-dequeue! q %WG-EMPTY)))
            (if (eq? tail %WG-EMPTY)
              (void)
              (begin
                (when (procedure? tail)
                  (tail))
                (loop 0)))))
         ((fx< spins smp-spins)
          (atomic-pause!)
          (loop (fx+ spins 1)))
         (else
          ;; Dekker-ordered park: register waiter under mx before SeqCst re-check.
          (let ((should-exit? #f)
                (reg-box (##vector #f)))
            (%with-idempotent-cleanup
              (lambda ()
                (with-owned-mutex-wait mx
                  (%wg-waiter-reg! waiters reg-box)
                  (let ((again (lf-queue-try-dequeue! q %WG-EMPTY)))
                    (cond
                     ((not (eq? again %WG-EMPTY))
                      (set! should-exit? again))
                     ((fx= (atomic-fxbox-ref state 'sequentially-consistent) %WG-CLOSED-BIT)
                      (set! should-exit? #t))
                     (else
                      (%cv-wait-relock! mx cv))))))
              (lambda ()
                (%wg-waiter-unreg! waiters reg-box)))
            (cond
             ((eq? should-exit? #t) (void))
             ((procedure? should-exit?)
              (should-exit?)
              (loop 0))
             (else
              (loop 0))))))))))

(def (wg-add! wg (thunk : (Fn () :t)))
  (if (WG? wg)
    (using (wg :- WG)
      (let ((state wg.state))
        ;; Reserve in-flight adder slot unless closed.
        (let loop ((cur (atomic-fxbox-ref state 'acquire)))
          (when (fxodd? cur)
            (raise-context-error wg-add! "workgroup is closed" wg))
          (let ((prev (atomic-fxbox-compare-and-swap!
                       state cur (fx+ cur %WG-ADDER-UNIT) 'acquire-release)))
            (unless (fx= prev cur)
              (atomic-pause!)
              (loop prev))))
        (unwind-protect
          (lf-queue-enqueue! wg.q thunk)
          (begin
            (atomic-fxbox-/fetch! state %WG-ADDER-UNIT 'sequentially-consistent)
            (when (fx> (atomic-fxbox-ref wg.waiters 'sequentially-consistent) 0)
              (with-deferred-mutex wg.mx
                (%cv-signal! wg.cv)))))))
    (thunk)))

(def (wg-wait! wg)
  (if (WG? wg)
    (using (wg :- WG)
      (let ((state wg.state))
        ;; Set closed bit atomically.
        (atomic-fxbox-ior/fetch! state %WG-CLOSED-BIT 'sequentially-consistent)
        ;; Wait until any concurrent wg-add! finishes enqueueing before final broadcast.
        (let drain ()
          (unless (fx= (atomic-fxbox-ref state 'acquire) %WG-CLOSED-BIT)
            (atomic-pause!)
            (drain)))
        ;; Wake all parked workers under wg.mx so none miss the closed transition.
        (with-deferred-mutex wg.mx
          (%cv-broadcast! wg.cv))
        (for (worker wg.workers)
          (with-catch
            (lambda (e)
              (raise (if (uncaught-exception? e) (uncaught-exception-reason e) e)))
            (cut thread-join! worker)))))
    (void)))

;;; -*- Gerbil -*-
;;; © vyzo
;;; transient parallel workgroups (SMP lock-free MPMC queue + single-word packed parker)
(import :std/error
        :std/iter
        :gerbil/runtime/util
        ./atomic
        ./concurrent
        ./mutex-guard)
(export WG? make-wg wg-add! wg-wait!)

;; Packed lifecycle word at state[0] (128B isolated from park-state at state[16]):
;;   bit  0      : closed flag (%WG-CLOSED-BIT = 1)
;;   bits 1..    : in-flight wg-add! counter (+%WG-ADDER-UNIT = 2)
;; A workgroup is fully drained for shutdown only when state[0] == %WG-CLOSED-BIT
;; (closed set AND all accepted adders have completed lf-queue-enqueue!).
(def %WG-CLOSED-BIT   1)
(def %WG-ADDER-UNIT   2)

;; Packed fixnum park-state word (lives at state[16], 128B isolated from state[0]):
;;   bits  0..11 : spinning worker count (+1, up to 4095 workers)
;;   bits 12..23 : sleeping worker count (+4096 = #x1000)
;;   bit  24     : waking latch (#x1000000)
;; Portable across 32-bit and 64-bit fixnums. Single atomic load in wg-wake-one!
;; replaces 3 separate cache-line loads.
(def %WG-SPIN-MASK    #xfff)
(def %WG-SLEEP-UNIT   #x1000)
(def %WG-SLEEP-MASK   #xfff000)
(def %WG-WAKING-BIT   #x1000000)
(def %WG-ACTIVE-MASK  (fxior %WG-SPIN-MASK %WG-WAKING-BIT))

(defstruct WG ((q     :- LFQueue)
               (state :- :vector)
               (mx    :- :mutex)
               (cv    :- :condvar)
               workers)
  final: #t)

(def (make-wg cores)
  (unless (and (fixnum? cores) (fx>= cores 1) (fx<= cores %WG-SPIN-MASK))
    (raise-bad-argument make-wg "fixnum in 1..4095" cores))
  (let* ((q (make-lf-queue))
         ;; state[0] = closed flag, state[16] = packed park-state (128B apart)
         (state (make-vector 32 0))
         (mx (make-mutex 'wg))
         (cv (make-condition-variable 'wg))
         (wg (WG q state mx cv #f))
         (threads (map (lambda (x) (spawn/name [worker x] worker wg)) (iota cores))))
    (set! (&WG-workers wg) threads)
    wg))

(def (wg-wake-one! (wg :- WG))
  (declare (not interrupts-enabled))
  ;; SeqCst fence orders prior enqueue before observing packed park-state.
  (atomic-fence! sequentially-consistent)
  (let* ((state wg.state)
         (ps (:- (__atomic-fx-load state 16 (__memory-order-code relaxed)) :fixnum)))
    (when (and (##fx> (##fxand ps %WG-SLEEP-MASK) 0)
               (##fx= (##fxand ps %WG-ACTIVE-MASK) 0))
      (let ((mx wg.mx) (cv wg.cv))
        (with-internal-mutex-uninterruptible! mx
          (let ((wake?
                 (and (##not (##fx= (:- (__atomic-fx-load state 0 (__memory-order-code acquire)) :fixnum)
                                    %WG-CLOSED-BIT))
                      (let ((ps2 (:- (__atomic-fx-load state 16 (__memory-order-code acquire)) :fixnum)))
                        (and (##fx> (##fxand ps2 %WG-SLEEP-MASK) 0)
                             (##fx= (##fxand ps2 %WG-ACTIVE-MASK) 0)
                             (begin
                               (__atomic-fx-fetch-ior! state 16 %WG-WAKING-BIT (__memory-order-code release))
                               #t))))))
            (%mx-unlock! mx)
            (when wake?
              (%cv-signal! cv))))))))

;; Atomically transition sleeper -> spinning (+1 - sleep_unit) and clear waking bit
;; in a single SeqCst CAS.
(def (%wg-wake-to-spinning! (state :- :vector))
  (declare (not interrupts-enabled))
  (let loop ()
    (let* ((cur (:- (__atomic-fx-load state 16 (__memory-order-code relaxed)) :fixnum))
           (nxt (##fxand (##fx+ cur (##fx- 1 %WG-SLEEP-UNIT)) (##fxnot %WG-WAKING-BIT))))
      (unless (##fx= (:- (__atomic-fx-cas! state 16 cur nxt (__memory-order-code sequentially-consistent)) :fixnum) cur)
        (__cpu-relax!)
        (loop)))))

;; Atomically clear a sleeping worker's SLEEP_UNIT and %WG-WAKING-BIT on async abort
;; inside %cv-wait! so neither sleeper count nor the waking latch can ever leak.
(def (%wg-abort-clear-sleeper! (state :- :vector))
  (declare (not interrupts-enabled))
  (let loop ()
    (let* ((cur (:- (__atomic-fx-load state 16 (__memory-order-code relaxed)) :fixnum))
           (nxt (##fxand (##fx- cur %WG-SLEEP-UNIT) (##fxnot %WG-WAKING-BIT))))
      (unless (##fx= (:- (__atomic-fx-cas! state 16 cur nxt (__memory-order-code sequentially-consistent)) :fixnum) cur)
        (__cpu-relax!)
        (loop)))))

;; Single slow-path park step: returns (values code thunk) where
;; code=0 woke/parked (already transitioned sleeper->spinning in spin-box!),
;; code=1 dequeued thunk, code=2 closed, code=3 contended retry outside lock.
;; Uses %lf-queue-try-dequeue-ni! so wg.mx is never held across an interruptible call,
;; and guards SLEEP_UNIT + %WG-WAKING-BIT with a non-interruptible handler across %cv-wait!.
(def (%wg-park-step! (q :- LFQueue) (state :- :vector) mx cv spin-box)
  (let ((eh (##current-exception-handler))
        (slept-box (##vector #f)))
    (##with-exception-handler
     (lambda (e)
       (declare (not interrupts-enabled))
       (when (##vector-ref slept-box 0)
         (##vector-set! slept-box 0 #f)
         (%wg-abort-clear-sleeper! state))
       (eh e))
     (lambda ()
       (with-internal-mutex-cancellable! mx
         (__atomic-fx-fetch-add! state 16 %WG-SLEEP-UNIT (__memory-order-code sequentially-consistent))
         ;; Full SeqCst fence prevents ARMv8.3 LDAPR acquire loads inside
         ;; %lf-queue-try-dequeue-ni! from reordering before the sleeper store (Model 54).
         (atomic-fence! sequentially-consistent)
         (##vector-set! slept-box 0 #t)
         (let-values (((dq-rc thunk2) (%lf-queue-try-dequeue-ni! q)))
           (cond
            ((##fx= dq-rc 1)
             (##vector-set! slept-box 0 #f)
             (__atomic-fx-fetch-sub! state 16 %WG-SLEEP-UNIT (__memory-order-code release))
             (%mx-unlock! mx)
             (values 1 thunk2))
            ((##fx= dq-rc 2)
             (##vector-set! slept-box 0 #f)
             (__atomic-fx-fetch-sub! state 16 %WG-SLEEP-UNIT (__memory-order-code release))
             (%mx-unlock! mx)
             (values 3 #f))
            ((##fx= (:- (__atomic-fx-load state 0 (__memory-order-code acquire)) :fixnum)
                    %WG-CLOSED-BIT)
             (##vector-set! slept-box 0 #f)
             (__atomic-fx-fetch-sub! state 16 %WG-SLEEP-UNIT (__memory-order-code release))
             (%mx-unlock! mx)
             (values 2 #f))
            (else
             (%cv-wait! mx cv)
             (##vector-set! slept-box 0 #f)
             (%wg-wake-to-spinning-record! state spin-box)
             (values 0 #f)))))))))

(def (%wg-spin-enter! (state :- :vector) spin-box)
  (declare (not interrupts-enabled))
  (unless (##vector-ref spin-box 0)
    (__atomic-fx-fetch-add! state 16 1 (__memory-order-code acquire-release))
    (##vector-set! spin-box 0 #t)))

(def (%wg-spin-leave! (state :- :vector) spin-box)
  (declare (not interrupts-enabled))
  (if (##vector-ref spin-box 0)
    (begin
      (##vector-set! spin-box 0 #f)
      (:- (__atomic-fx-fetch-sub! state 16 1 (__memory-order-code sequentially-consistent)) :fixnum))
    0))

(def (%wg-wake-to-spinning-record! (state :- :vector) spin-box)
  (declare (not interrupts-enabled))
  (%wg-wake-to-spinning! state)
  (##vector-set! spin-box 0 #t))

(def (%wg-spin-leave-and-relay! (wg :- WG) (state :- :vector) spin-box)
  (when (##vector-ref spin-box 0)
    (let ((prev (:- (%wg-spin-leave! state spin-box) :fixnum)))
      ;; If we were the last searching worker and sleepers + queued work remain,
      ;; cascade-wake one sleeper (covers both multicore ramp-up and async worker abort).
      (when (and (fx= (fxand prev %WG-SPIN-MASK) 1)
                 (fx> (fxand prev %WG-SLEEP-MASK) 0))
        ;; Full SeqCst fence prevents ARMv8.3 LDAPR acquire loads inside
        ;; lf-queue-empty? from reordering before spin-leave RMW (Model 54).
        (atomic-fence! sequentially-consistent)
        (when (not (lf-queue-empty? wg.q))
          (wg-wake-one! wg))))))

(def (worker (wg :- WG))
  (let ((q wg.q)
        (state wg.state)
        (mx wg.mx)
        (cv wg.cv)
        (spin-box (vector #f))
        (smp? (##fx> (##current-vm-processor-count) 1)))
    (unwind-protect
      (let loop ((spins 0))
        (let-values (((ok thunk) (lf-queue-try-dequeue! q)))
          (if ok
            (begin
              (when (##vector-ref spin-box 0)
                (%wg-spin-leave-and-relay! wg state spin-box))
              (thunk)
              (loop 0))
            (cond
             ((fx= (:- (__atomic-fx-load state 0 (__memory-order-code acquire)) :fixnum)
                   %WG-CLOSED-BIT)
              (when (##vector-ref spin-box 0)
                (%wg-spin-leave! state spin-box))
              ;; Drain any final item enqueued concurrently before close
              (let-values (((ok2 thunk2) (lf-queue-try-dequeue! q)))
                (when ok2
                  (thunk2)
                  (loop 0))))
             ((and smp? (fx< spins 64))
              ;; Zero-RMW steady state: when no workers are sleeping (sleepers == 0),
              ;; keep state[16] read-only in shared L1 S-state across all cores instead
              ;; of issuing fetch-add/fetch-sub on every empty poll. Only register
              ;; spinning when sleepers actually exist.
              (when (and (##not (##vector-ref spin-box 0))
                         (fx> (fxand (:- (__atomic-fx-load state 16 (__memory-order-code relaxed)) :fixnum)
                                     %WG-SLEEP-MASK)
                              0))
                (%wg-spin-enter! state spin-box))
              (let relax ((r (fxand spins 7)))
                (__cpu-relax!)
                (when (fx> r 0) (relax (fx- r 1))))
              (loop (fx+ spins 1)))
             ((fx< spins (if smp? 80 4))
              (thread-yield!)
              (loop (fx+ spins 1)))
             (else
              (when (##vector-ref spin-box 0)
                (%wg-spin-leave-and-relay! wg state spin-box))
              (let-values (((rc thunk2) (%wg-park-step! q state mx cv spin-box)))
                (cond
                 ((fx= rc 1)
                  (when (not (lf-queue-empty? q))
                    (wg-wake-one! wg))
                  (thunk2)
                  (loop 0))
                 ((fx= rc 2)
                  ;; Drain any final item enqueued concurrently after dq-rc=0 and before closed=1
                  (let-values (((ok3 thunk3) (lf-queue-try-dequeue! q)))
                    (when ok3
                      (thunk3)
                      (loop 0))))
                 ((fx= rc 3)
                  (thread-yield!)
                  (loop 0))
                 (else
                  (loop 0)))))))))
      ;; Ensure async worker abort never leaks a stuck spinning bit OR strands
      ;; sleeping peers via ARMv8.3 LDAPR reorder or nested interrupt (Model 59).
      (let ()
        (declare (not interrupts-enabled))
        (%wg-spin-leave-and-relay! wg state spin-box)
        (atomic-fence! sequentially-consistent)
        (when (and (##fx> (##fxand (:- (__atomic-fx-load state 16 (__memory-order-code sequentially-consistent)) :fixnum)
                                   %WG-SLEEP-MASK)
                          0)
                   (##not (lf-queue-empty? q)))
          (wg-wake-one! wg))))))

(def (%wg-adder-enter! (state :- :vector) entered-box)
  (declare (not interrupts-enabled))
  (let loop ()
    (let ((cur (:- (__atomic-fx-load state 0 (__memory-order-code acquire)) :fixnum)))
      (if (##not (##fx= (##fxand cur %WG-CLOSED-BIT) 0))
        #f
        (let ((nxt (##fx+ cur %WG-ADDER-UNIT)))
          (if (##fx= (:- (__atomic-fx-cas! state 0 cur nxt (__memory-order-code acquire-release)) :fixnum) cur)
            (begin
              (##vector-set! entered-box 0 #t)
              #t)
            (begin
              (__cpu-relax!)
              (loop))))))))

(def (%wg-adder-leave! (wg :- WG) (state :- :vector) entered-box)
  (declare (not interrupts-enabled))
  (when (##vector-ref entered-box 0)
    (##vector-set! entered-box 0 #f)
    (let ((prev (:- (__atomic-fx-fetch-sub! state 0 %WG-ADDER-UNIT (__memory-order-code release)) :fixnum)))
      (if (##fx= prev (##fxior %WG-CLOSED-BIT %WG-ADDER-UNIT))
        (let ((mx wg.mx) (cv wg.cv))
          (with-internal-mutex-uninterruptible! mx
            (%mx-unlock! mx)
            (%cv-broadcast! cv)))
        ;; Uninterruptible wake covers both normal wg-add! exit and async interrupts
        ;; right after lf-queue-enqueue! publishes a node (Model 54).
        (wg-wake-one! wg)))))

(def (wg-add! wg thunk)
  (if (WG? wg)
    (using (wg :- WG)
      (let ((state wg.state)
            (entered-box (##vector #f))
            (eh (##current-exception-handler)))
        (##with-exception-handler
         (lambda (e)
           (declare (not interrupts-enabled))
           (%wg-adder-leave! wg state entered-box)
           (eh e))
         (lambda ()
           (unless (%wg-adder-enter! state entered-box)
             (raise-io-closed wg-add! "workgroup is closed" wg))
           (lf-queue-enqueue! wg.q thunk)
           (%wg-adder-leave! wg state entered-box)))))
    (thunk)))

(def (wg-wait! wg)
  (if (WG? wg)
    (using (wg :- WG)
      (let ((state wg.state))
        (__atomic-fx-fetch-ior! state 0 %WG-CLOSED-BIT (__memory-order-code sequentially-consistent))
        ;; Wait for all accepted in-flight wg-add! calls to finish enqueueing.
        (let drain ((spins 0))
          (unless (fx= (:- (__atomic-fx-load state 0 (__memory-order-code acquire)) :fixnum)
                       %WG-CLOSED-BIT)
            (if (fx< spins 64)
              (begin
                (__cpu-relax!)
                (drain (fx+ spins 1)))
              (begin
                (thread-yield!)
                (drain spins))))))
      (let ((mx wg.mx) (cv wg.cv))
        (with-internal-mutex-uninterruptible! mx
          (%mx-unlock! mx)
          (%cv-broadcast! cv)))
      (let ((has-err? #f)
            (first-err #f))
        (for (w wg.workers)
          (with-catch
            (lambda (e)
              (unless has-err?
                (set! has-err? #t)
                (set! first-err (if (uncaught-exception? e) (uncaught-exception-reason e) e))))
            (cut thread-join! w)))
        (when has-err?
          (raise first-err))))
    (void)))

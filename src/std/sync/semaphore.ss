;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Lock-free fast-path counting semaphore on unified N:M Gambit threads
;;; (native SRFI-230 atomic CAS permit fast path + lazy owned-mutex Dekker slow path)

(import :std/error
        :std/time/timeout
        ./atomic
        ./mutex-guard)
(export Semaphore
        Semaphore?
        semaphore?
        make-semaphore
        semaphore-count
        semaphore-try-acquire!
        semaphore-acquire!
        semaphore-release!
        with-semaphore)

(defstruct Semaphore
  ((sync    :- AtomicBox)
   name
   (permits :- AtomicFxBox)
   (waiters :- AtomicFxBox))
  final: #t
  constructor: :init!)

(defalias semaphore? Semaphore?)

(defmethod {:init! Semaphore}
  (lambda (self (initial 0) (name 'semaphore))
    (unless (and (fixnum? initial) (fx>= initial 0))
      (raise-bad-argument make-semaphore "non-negative fixnum" initial))
    (set! self.sync (make-atomic-box #f))
    (set! self.name name)
    (set! self.permits (make-padded-atomic-fxbox (:- initial :fixnum)))
    (set! self.waiters (make-padded-atomic-fxbox 0))))

(def (make-semaphore (initial : :fixnum := 0) (name : :t := 'semaphore))
  => Semaphore
  (Semaphore initial name))

(def (semaphore-count (s : Semaphore))
  => :fixnum
  (atomic-fxbox-ref s.permits 'acquire))

(def (%semaphore-ensure-sync! (s :- Semaphore))
  (let ((pair (atomic-box-ref s.sync 'acquire)))
    (if pair
      pair
      (let* ((cand (cons (make-mutex s.name) (make-condition-variable s.name)))
             (prev (atomic-box-compare-and-swap! s.sync #f cand 'acquire-release)))
        (if prev prev cand)))))

(def (%semaphore-try-take! (s :- Semaphore))
  => :boolean
  (let ((pbox s.permits))
    (let loop ((cur (atomic-fxbox-ref pbox 'acquire)))
      (if (fx<= cur 0)
        #f
        (let ((prev (atomic-fxbox-compare-and-swap! pbox cur (fx- cur 1) 'acquire-release)))
          (if (fx= prev cur)
            #t
            (begin
              (atomic-pause!)
              (loop prev))))))))

;; SeqCst Dekker re-check paired with `s.waiters` SeqCst registration under `mx`,
;; atomically setting `held-box[0] = #t` when a permit is claimed.
(def (%semaphore-try-take-into! (s :- Semaphore) (held-box :- :vector))
  => :boolean
  (declare (not interrupts-enabled))
  (let ((pbox s.permits))
    (let loop ((cur (atomic-fxbox-ref pbox 'sequentially-consistent)))
      (if (fx<= cur 0)
        #f
        (let ((prev (atomic-fxbox-compare-and-swap! pbox cur (fx- cur 1) 'sequentially-consistent)))
          (if (fx= prev cur)
            (begin
              (##vector-set! held-box 0 #t)
              #t)
            (begin
              (atomic-pause!)
              (loop prev))))))))

(def (%semaphore-waiter-reg! (wbox :- AtomicFxBox) (reg-box :- :vector))
  => :void
  (declare (not interrupts-enabled))
  (atomic-fxbox+/fetch! wbox 1 'sequentially-consistent)
  (##vector-set! reg-box 0 #t)
  (void))

(def (%semaphore-waiter-unreg! (wbox :- AtomicFxBox) (reg-box :- :vector))
  => :boolean
  (declare (not interrupts-enabled))
  (if (##vector-ref reg-box 0)
    (begin
      (##vector-set! reg-box 0 #f)
      (atomic-fxbox-/fetch! wbox 1 'sequentially-consistent)
      #t)
    #f))

(def (semaphore-try-acquire! (s : Semaphore))
  => :boolean
  (%semaphore-try-take! s))

(def (%semaphore-acquire-into! (s : Semaphore) timeo (held-box :- :vector))
  => :boolean
  (if (%semaphore-try-take-into! s held-box)
    #t
    ;; Short SMP spin before parking
    (let spin ((n (cond-expand
                    (gerbil-smp (if (fx> (##current-vm-processor-count) 1) 32 0))
                    (else 0))))
      (cond
       ((%semaphore-try-take-into! s held-box)
        #t)
       ((fx> n 0)
        (atomic-pause!)
        (spin (fx- n 1)))
       (else
        (let* ((deadline (timeout->abs-timeout timeo value: seconds->time))
               (pair (%semaphore-ensure-sync! s))
               (mx (car pair))
               (cv (cdr pair))
               (reg-box (##vector #f)))
          (%with-idempotent-cleanup
            (lambda ()
              (with-owned-mutex-wait mx
                (%semaphore-waiter-reg! s.waiters reg-box)
                (let loop ()
                  (cond
                   ((%semaphore-try-take-into! s held-box)
                    #t)
                   ((%cv-wait-relock! mx cv deadline)
                    (loop))
                   (else
                    ;; Final SeqCst re-check after timeout wake in case permit arrived simultaneously
                    (%semaphore-try-take-into! s held-box))))))
            (lambda ()
              (when (%semaphore-waiter-unreg! s.waiters reg-box)
                ;; If cancelled or timed out without consuming a permit while
                ;; permits and peer waiters remain, cascade wakeup so a 1-permit
                ;; cv-signal! cannot be lost to this exiting waiter.
                (when (and (not (##vector-ref held-box 0))
                           (fx> (atomic-fxbox-ref s.permits 'sequentially-consistent) 0)
                           (fx> (atomic-fxbox-ref s.waiters 'sequentially-consistent) 0))
                  (let ((self (current-thread)))
                    (if (eq? (mutex-state mx) self)
                      (%cv-signal! cv)
                      (with-deferred-mutex mx
                        (%cv-signal! cv))))))))))))))

(def (%semaphore-release-from! (s :- Semaphore) (held-box :- :vector))
  => :void
  ;; 2-state atomic handoff in held-box[0]:
  ;;   #t    -> permit still held; atomically return permit and transition to 'wake.
  ;;   'wake -> permit already returned; deliver wakeup under deferred mutex and clear.
  ;; Guarantees zero permit leaks, zero double-releases, and zero lost wakeups
  ;; even if an async interrupt lands at any instruction boundary.
  (let ((st
         (let ()
           (declare (not interrupts-enabled))
           (let ((cur (##vector-ref held-box 0)))
             (cond
              ((eq? cur #t)
               (atomic-fxbox+/fetch! s.permits 1 'sequentially-consistent)
               (if (fx> (atomic-fxbox-ref s.waiters 'sequentially-consistent) 0)
                 (begin
                   (##vector-set! held-box 0 'wake)
                   'wake)
                 (begin
                   (##vector-set! held-box 0 #f)
                   #f)))
              ((eq? cur 'wake) 'wake)
              (else #f))))))
    (when (eq? st 'wake)
      (let ((pair (atomic-box-ref s.sync 'acquire)))
        (if pair
          (let ((mx (car pair))
                (cv (cdr pair)))
            (with-deferred-mutex mx
              (when (eq? (##vector-ref held-box 0) 'wake)
                (##vector-set! held-box 0 #f)
                (%cv-signal! cv))))
          (##vector-set! held-box 0 #f)))))
  (void))

(def (semaphore-acquire! (s : Semaphore) (timeo #f))
  => :boolean
  (let ((held-box (##vector #f))
        (done-box (##vector #f)))
    (%with-idempotent-cleanup
      (lambda ()
        (let ((ok? (%semaphore-acquire-into! s timeo held-box)))
          (##vector-set! done-box 0 #t)
          ok?))
      (lambda ()
        (when (and (##vector-ref held-box 0)
                   (not (##vector-ref done-box 0)))
          (%semaphore-release-from! s held-box))))))

(def (semaphore-release! (s : Semaphore) (n : :fixnum := 1))
  => :void
  (unless (and (fixnum? n) (fx>= n 0))
    (raise-bad-argument semaphore-release! "non-negative fixnum" n))
  (when (fx> n 0)
    (atomic-fxbox+/fetch! s.permits n 'sequentially-consistent)
    (when (fx> (atomic-fxbox-ref s.waiters 'sequentially-consistent) 0)
      (let ((pair (atomic-box-ref s.sync 'acquire)))
        (when pair
          (let ((mx (car pair))
                (cv (cdr pair)))
            (with-deferred-mutex mx
              (if (fx= n 1)
                (%cv-signal! cv)
                (%cv-broadcast! cv))))))))
  (void))

(def {R} (with-semaphore (s : Semaphore) (thunk : (Fn () R)))
  => R
  (let ((held-box (##vector #f)))
    (def (release-if-held!)
      (when (##vector-ref held-box 0)
        (%semaphore-release-from! s held-box)))
    (with-unwind-protect
      (lambda ()
        (%with-idempotent-cleanup
          (lambda ()
            (%semaphore-acquire-into! s #f held-box)
            (thunk))
          release-if-held!))
      release-if-held!)))

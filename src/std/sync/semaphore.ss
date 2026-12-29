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

(def (semaphore-try-acquire! (s : Semaphore))
  => :boolean
  (%semaphore-try-take! s))

(def (semaphore-acquire! (s : Semaphore) (timeo #f))
  => :boolean
  (if (%semaphore-try-take! s)
    #t
    ;; Short SMP spin before parking
    (let spin ((n (cond-expand
                    (gerbil-smp (if (fx> (##current-vm-processor-count) 1) 32 0))
                    (else 0))))
      (cond
       ((%semaphore-try-take! s)
        #t)
       ((fx> n 0)
        (atomic-pause!)
        (spin (fx- n 1)))
       (else
        (let* ((deadline (timeout->abs-timeout timeo value: seconds->time))
               (pair (%semaphore-ensure-sync! s))
               (mx (car pair))
               (cv (cdr pair)))
          (atomic-fxbox+/fetch! s.waiters 1 'sequentially-consistent)
          (unwind-protect
            (with-owned-mutex-wait mx
              (let loop ()
                (cond
                 ((%semaphore-try-take! s)
                  #t)
                 ((%cv-wait-relock! mx cv deadline)
                  (loop))
                 (else
                  ;; Final re-check after timeout wake in case permit arrived simultaneously
                  (%semaphore-try-take! s)))))
            (atomic-fxbox-/fetch! s.waiters 1 'relaxed))))))))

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
  (semaphore-acquire! s)
  (unwind-protect
    (thunk)
    (semaphore-release! s)))

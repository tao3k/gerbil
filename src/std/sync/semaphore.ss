;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Lock-free fast-path counting semaphore on unified N:M Gambit threads
;;; (inline atomic CAS permit fast path + lazy sync + raw-flonum anonymous-mutex Dekker slow path)

(import :std/error
        :gerbil/runtime/util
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

;; Inline atomic layout:
;;   sync    = #f until slow path needed, lazily CAS-installed (mx . cv)
;;   name    = debug name
;;   permits = available permits >= 0, updated via atomic CAS
;;   waiters = SeqCst count of threads entering or parked in slow path
(defstruct Semaphore ((sync    :- :t)
                      (name    :- :t)
                      (permits :- :fixnum)
                      (waiters :- :fixnum))
  final: #t
  constructor: :init!)

(defalias semaphore? Semaphore?)

(defmethod {:init! Semaphore}
  (lambda (self (initial 0) (name 'semaphore))
    (unless (and (fixnum? initial) (fx>= initial 0))
      (raise-bad-argument make-semaphore "non-negative fixnum" initial))
    (set! self.sync #f)
    (set! self.name name)
    (set! self.permits (:- initial :fixnum))
    (set! self.waiters 0)))

(def (make-semaphore (initial : :fixnum := 0) (name : :t := 'semaphore))
  => Semaphore
  (Semaphore initial name))

(def (%sem-ensure-sync! (s :- Semaphore))
  (let ((cur (struct-atomic-ref Semaphore s sync acquire)))
    (if cur
      cur
      (let* ((nm s.name)
             (cand (cons (make-mutex nm) (make-condition-variable nm)))
             (prev (struct-atomic-cas! Semaphore s sync #f cand acquire-release)))
        (if prev prev cand)))))

(def (%sem-waiters-add! (s :- Semaphore) (delta :- :fixnum))
  (declare (not interrupts-enabled))
  (let loop ()
    (let ((cur (:- (struct-atomic-ref Semaphore s waiters sequentially-consistent) :fixnum)))
      (unless (##fx= (:- (struct-atomic-cas! Semaphore s waiters cur (##fx+ cur delta) sequentially-consistent) :fixnum) cur)
        (__cpu-relax!)
        (loop)))))

(def (%sem-waiter-register! (s :- Semaphore) reg-box)
  (declare (not interrupts-enabled))
  (unless (##vector-ref reg-box 0)
    (%sem-waiters-add! s 1)
    (##vector-set! reg-box 0 #t)))

(def (%sem-waiter-unregister! (s :- Semaphore) reg-box)
  (declare (not interrupts-enabled))
  (when (##vector-ref reg-box 0)
    (##vector-set! reg-box 0 #f)
    (%sem-waiters-add! s -1)))

;; Non-interruptible permit CAS helper safe inside owned-mutex critical sections.
(def (%sem-try-acquire-ni! (s :- Semaphore))
  (declare (not interrupts-enabled))
  (let loop ()
    (let ((p (:- (struct-atomic-ref Semaphore s permits acquire) :fixnum)))
      (if (##fx> p 0)
        (if (##fx= (:- (struct-atomic-cas! Semaphore s permits p (##fx- p 1) acquire-release) :fixnum) p)
          #t
          (begin
            (__cpu-relax!)
            (loop)))
        #f))))

(def (%sem-try-acquire-record! (s :- Semaphore) acq-box)
  (declare (not interrupts-enabled))
  (if (%sem-try-acquire-ni! s)
    (begin
      (##vector-set! acq-box 0 #t)
      #t)
    #f))

(def (%sem-signal! mx cv broadcast?)
  (declare (not interrupts-enabled))
  (with-internal-mutex-uninterruptible! mx
    (%mx-unlock! mx)
    (%cv-notify! cv broadcast?)))

(def (semaphore-count (s : Semaphore))
  => :fixnum
  (:- (struct-atomic-ref Semaphore s permits acquire) :fixnum))

;; Lock-free non-blocking permit acquisition (0 mutex, 0 condvar).
(def (semaphore-try-acquire! (s : Semaphore))
  => :boolean
  (%sem-try-acquire-ni! s))

;; Single park step on raw Gambit timeout (`#t` = infinite, flonum = abs Unix time).
;; Returns fixnum: 0=woke/retry, 1=timed-out, 2=acquired (atomically recorded in acq-box).
(def (%sem-park-step! (s :- Semaphore) mx cv tm acq-box)
  (with-internal-mutex-cancellable! mx
    ;; Full SeqCst fence prevents ARMv8.3 LDAPR acquire load of permits inside
    ;; %sem-try-acquire-ni! from reordering before waiter registration CAS (Model 54).
    (atomic-fence! sequentially-consistent)
    (if (%sem-try-acquire-ni! s)
      (begin
        (##vector-set! acq-box 0 #t)
        (%mx-unlock! mx)
        2)
      (let ((wait-tm (if (##flonum? tm)
                       (if (##fl< (##current-time-point) tm) tm #f)
                       tm)))
        (if (##not wait-tm)
          (begin
            (%mx-unlock! mx)
            1)
          (let ((woke? (%cv-wait! mx cv wait-tm)))
            ;; Lock-free immediate try-acquire on wakeup/timeout avoids second mutex lock
            (cond
             ((%sem-try-acquire-ni! s)
              (##vector-set! acq-box 0 #t)
              2)
             (woke? 0)
             (else 1))))))))

(defrule (%sem-spin-budget)
  (if (##fx> (##current-vm-processor-count) 1) 32 0))

;; Non-interruptible cleanup helper: unregisters waiter and relays a wakeup if
;; timed out / asynchronously aborted while permits and sibling waiters remain.
(def (%sem-slow-cleanup! (s :- Semaphore) mx cv reg-box acq-box)
  (declare (not interrupts-enabled))
  (%sem-waiter-unregister! s reg-box)
  (when (and (##not (##vector-ref acq-box 0))
             (##fx> (:- (struct-atomic-ref Semaphore s permits sequentially-consistent) :fixnum) 0)
             (##fx> (:- (struct-atomic-ref Semaphore s waiters sequentially-consistent) :fixnum) 0))
    (%sem-signal! mx cv #f)))

(def (%sem-acquire-slow! (s :- Semaphore) tm orig-timeout acq-box)
  ;; Brief SMP-gated adaptive spin catches short critical sections before lazy
  ;; sync allocation & park (0 spins on -:p1 so single-VP never burns cycles).
  (let spin ((k (%sem-spin-budget)))
    (cond
     ((%sem-try-acquire-record! s acq-box) (void))
     ((fx> k 0)
      (__cpu-relax!)
      (spin (fx- k 1)))
     (else
      ;; Compute relative-real deadline lazily AFTER spin miss to avoid clock_gettime on fast hits.
      (let* ((wait-tm
              (cond
               ((eq? tm 'rel)
                (if (##flonum? orig-timeout)
                  (##fl+ (##current-time-point) orig-timeout)
                  (##fl+ (##current-time-point) (exact->inexact orig-timeout))))
               (else tm)))
             ;; Ensure (mx . cv) is published BEFORE incrementing waiters (SeqCst) so any
             ;; releaser observing waiters > 0 is guaranteed to see non-#f sync.
             (sync (%sem-ensure-sync! s))
             (mx (##car sync))
             (cv (##cdr sync))
             (reg-box (##vector #f))
             (eh (##current-exception-handler))
             (rc
              (##with-exception-handler
               (lambda (e)
                 (declare (not interrupts-enabled))
                 (%sem-slow-cleanup! s mx cv reg-box acq-box)
                 (eh e))
               (lambda ()
                 (%sem-waiter-register! s reg-box)
                 (let lp ()
                   (if (%sem-try-acquire-record! s acq-box)
                     (begin
                       (%sem-slow-cleanup! s mx cv reg-box acq-box)
                       2)
                     (let ((r (:- (%sem-park-step! s mx cv wait-tm acq-box) :fixnum)))
                       (if (##fx= r 0)
                         (lp)
                         (begin
                           (%sem-slow-cleanup! s mx cv reg-box acq-box)
                           r)))))))))
        (unless (fx= rc 2)
          (raise-timeout semaphore-acquire! "semaphore acquire timeout" s orig-timeout))
        (void))))))

(def (%sem-acquire-slow-guarded! (s :- Semaphore) tm orig-timeout)
  (let ((acq-box (##vector #f))
        (eh (##current-exception-handler)))
    (##with-exception-handler
     (lambda (e)
       (declare (not interrupts-enabled))
       (%sem-release-if-held! s acq-box)
       (eh e))
     (lambda ()
       (%sem-acquire-slow! s tm orig-timeout acq-box)))))

(def* semaphore-acquire!
  (((s : Semaphore))
   (unless (semaphore-try-acquire! s)
     (%sem-acquire-slow-guarded! s #t #f))
   (void))
  (((s : Semaphore) timeout)
   (unless (semaphore-try-acquire! s)
     (cond
      ((not timeout)
       (%sem-acquire-slow-guarded! s #t #f))
      ((time? timeout)
       (let* ((sec (time->seconds timeout))
              (dl (if (##flonum? sec) sec (exact->inexact sec))))
         (if (##fl<= dl (##current-time-point))
           (raise-timeout semaphore-acquire! "semaphore acquire timeout" s timeout)
           (%sem-acquire-slow-guarded! s dl timeout))))
      ((real? timeout)
       (if (<= timeout 0)
         (raise-timeout semaphore-acquire! "semaphore acquire timeout" s timeout)
         (%sem-acquire-slow-guarded! s 'rel timeout)))
      (else
       (raise-bad-argument semaphore-acquire! "time, real, or #f" timeout))))
   (void)))

(def (%sem-release-n! (s :- Semaphore) (n :- :fixnum))
  (unless (fx>= n 0)
    (raise-bad-argument semaphore-release! "non-negative fixnum" n))
  (when (fx> n 0)
    ;; Keep permit publish and Dekker waiter wake uninterruptible (Model 45/54);
    ;; reject fixnum wraparound before CAS so permits never turn negative.
    (let ((overflow? #f))
      (let ()
        (declare (not interrupts-enabled))
        (let loop ()
          (let* ((p (:- (struct-atomic-ref Semaphore s permits sequentially-consistent) :fixnum))
                 (next (##fx+? p n)))
            (if next
              (unless (##fx= (:- (struct-atomic-cas! Semaphore s permits p (:- next :fixnum) sequentially-consistent) :fixnum) p)
                (__cpu-relax!)
                (loop))
              (set! overflow? #t))))
        (when (and (##not overflow?)
                   (##fx> (:- (struct-atomic-ref Semaphore s waiters sequentially-consistent) :fixnum) 0))
          (let ((sync (struct-atomic-ref Semaphore s sync acquire)))
            (when sync
              (%sem-signal! (##car sync) (##cdr sync) (##fx> n 1))))))
      (when overflow?
        (raise-bad-argument semaphore-release! "permit count would overflow fixnum" n))))
  (void))

;; Atomic non-interruptible check-and-release for async-interrupt-safe with-semaphore.
;; Rejects fixnum wraparound via `##fx+?` matching `%sem-release-n!` (Model 59).
(def (%sem-release-if-held! (s :- Semaphore) acq-box)
  (let ((overflow? #f))
    (let ()
      (declare (not interrupts-enabled))
      (when (##vector-ref acq-box 0)
        (##vector-set! acq-box 0 #f)
        (let loop ()
          (let* ((p (:- (struct-atomic-ref Semaphore s permits sequentially-consistent) :fixnum))
                 (next (##fx+? p 1)))
            (if next
              (unless (##fx= (:- (struct-atomic-cas! Semaphore s permits p (:- next :fixnum) sequentially-consistent) :fixnum) p)
                (__cpu-relax!)
                (loop))
              (set! overflow? #t))))
        (when (and (##not overflow?)
                   (##fx> (:- (struct-atomic-ref Semaphore s waiters sequentially-consistent) :fixnum) 0))
          (let ((sync (struct-atomic-ref Semaphore s sync acquire)))
            (when sync
              (%sem-signal! (##car sync) (##cdr sync) #f))))))
    (when overflow?
      (raise-bad-argument semaphore-release! "permit count would overflow fixnum" 1))))

(def* semaphore-release!
  (((s : Semaphore))
   (%sem-release-n! s 1))
  (((s : Semaphore) (n : :fixnum))
   (%sem-release-n! s n)))

;; Async-interrupt-safe scoped semaphore acquisition: installs unwind-protect BEFORE
;; acquiring and records permit ownership atomically in acq-box so an async interrupt
;; right after permit CAS can never leak a permit.
(def (with-semaphore (s : Semaphore) (proc : :procedure))
  (let ((acq-box (vector #f)))
    (unwind-protect
      (begin
        (unless (%sem-try-acquire-record! s acq-box)
          (%sem-acquire-slow! s #t #f acq-box))
        (proc))
      (%sem-release-if-held! s acq-box))))

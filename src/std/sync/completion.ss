;;; -*- Gerbil -*-
;;; © vyzo
;;; asynchronous completions (native SRFI-230 lock-free state machine +
;;; kernel-native owned-mutex wakeup, preserving upstream slot layout)
(import :std/error
        :std/time/time
        ./atomic
        ./mutex-guard)
(export Completion
        Completion?
        (rename: make-Completion make-completion)
        completion-ready?
        completion-generation
        completion-prepare-wait!
        completion-wait!
        completion-wait-deadline!
        completion-wait-timeout!
        completion-post!
        completion-try-post!
        completion-try-post-gen!
        completion-try-abandon!
        completion-reset!
        completion-fast-reset!
        completion-error!
        completion-try-error!
        with-completion-error)

;; Packed single-word state encoding in `state` (AtomicFxBox):
;;   word = (gen << 4) | (parked << 3) | tag
;;   low 3 bits (tag):
;;     0 = PENDING
;;     1 = PUBLISHING (single winner writing val/exn/ready?)
;;     2 = VALUE      (ready with value)
;;     3 = ERROR      (ready with exception)
;;     4 = ABANDONED  (timed out / cancelled; late replies are dropped)
;;   bit 3 (PARKED = 8):
;;     1 iff a waiter registered under `mx` to sleep on `cv`, OR a general
;;     `completion-post!`/`completion-error!` publisher is committing under `mx`
;;     (guaranteeing `supervisor.ss` raw `mx`/`cv` waiters always receive a
;;     broadcast and waiters never deadlock spinning under `mx`).
;;   upper bits (gen, 57-bit wrap mask on 64-bit fixnum):
;;     monotonic generation counter guaranteeing single-CAS ABA freedom across
;;     `completion-fast-reset!` reuse and stale/duplicate direct actor RPC replies.
(def %COMPL-TAG-MASK   7)
(def %COMPL-PARKED-BIT 8)
(def %COMPL-GEN-SHIFT  4)
(def %COMPL-GEN-MASK   #x1ffffffffffffff)
(def %COMPL-PENDING    0)
(def %COMPL-PUBLISHING 1)
(def %COMPL-VALUE      2)
(def %COMPL-ERROR      3)
(def %COMPL-ABANDONED  4)

(defrule (%compl-tag word)
  (fxand word %COMPL-TAG-MASK))

(defrule (%compl-parked? word)
  (not (fx= (fxand word %COMPL-PARKED-BIT) 0)))

(defrule (%compl-gen word)
  (fxarithmetic-shift-right word %COMPL-GEN-SHIFT))

(defrule (%compl-make-word gen tag)
  (fxior (fxarithmetic-shift-left (fxand gen %COMPL-GEN-MASK) %COMPL-GEN-SHIFT) tag))

(defrule (%compl-make-word-parked gen parked? tag)
  (fxior (fxarithmetic-shift-left (fxand gen %COMPL-GEN-MASK) %COMPL-GEN-SHIFT)
         (if parked? %COMPL-PARKED-BIT 0)
         tag))

;; Preserves upstream slots (mx cv ready? val exn) so callers like
;; :std/ensemble/host/supervisor can perform timed/cancellable waits on mx/cv,
;; while packed `state` enables wait-free `completion-ready?`, ABA-free
;; generation-checked `completion-try-post-gen!`, and lock-free fast-path waits.
(defstruct Completion
  ((mx    :- :mutex)
   (cv    :- :condvar)
   ready?
   val
   exn
   (state :- AtomicFxBox))
  final: #t
  constructor: :init!
  print: (ready?))

(defmethod {:init! Completion}
  (lambda (self (name 'completion))
    (set! self.mx (make-mutex name))
    (set! self.cv (make-condition-variable name))
    (set! self.ready? #f)
    (set! self.val #f)
    (set! self.exn #f)
    (set! self.state (make-padded-atomic-fxbox %COMPL-PENDING))))

(def (completion-ready? (c : Completion))
  => :boolean
  (let ((tag (%compl-tag (atomic-fxbox-ref c.state 'acquire))))
    (or (fx= tag %COMPL-VALUE)
        (fx= tag %COMPL-ERROR))))

(def (completion-generation (c : Completion))
  => :fixnum
  (%compl-gen (atomic-fxbox-ref c.state 'acquire)))

;; Called while holding `c.mx` by an external `mx`/`cv` waiter (e.g. a
;; supervisor waiting with a separate cancellation flag) before calling
;; `mutex-unlock! c.mx c.cv ...`.
;; Atomically sets PARKED on PENDING via SeqCst CAS so lock-free publishers
;; (`completion-post!`, `completion-error!`) are guaranteed to acquire `c.mx`
;; and broadcast `c.cv`. Returns #t iff `c` has reached a terminal VALUE/ERROR
;; state (caller reads `c.val`/`c.exn` without sleeping), or #f after parking.
(def (completion-prepare-wait! (c : Completion))
  => :boolean
  (let loop () => :boolean
    (let* ((word (atomic-fxbox-ref c.state 'acquire))
           (tag (%compl-tag word)))
      (cond
       ((or (fx= tag %COMPL-VALUE) (fx= tag %COMPL-ERROR)) #t)
       ((fx= tag %COMPL-PUBLISHING)
        (if (%compl-parked? word)
          #f
          (begin
            ;; Non-interruptible 4-instruction unlocked publisher finishes without mx.
            (atomic-pause!)
            (loop))))
       ((and (fx= tag %COMPL-PENDING) (not (%compl-parked? word)))
        (let ((desired (fxior word %COMPL-PARKED-BIT)))
          (if (fx= (atomic-fxbox-compare-and-swap!
                    c.state word desired 'sequentially-consistent)
                   word)
            #f
            (loop))))
       (else #f)))))

(def (completion-reset! (c : Completion))
  => :void
  (with-deferred-mutex c.mx
    (let* ((word (atomic-fxbox-ref c.state 'relaxed))
           (next-gen (fxand (fx+ (%compl-gen word) 1) %COMPL-GEN-MASK)))
      (set! c.ready? #f)
      (set! c.val #f)
      (set! c.exn #f)
      (atomic-fxbox-set! c.state (%compl-make-word next-gen %COMPL-PENDING)
                         'sequentially-consistent)))
  (void))

;; Lock-free reset for single-owner reuse (e.g. actor-call) after the caller
;; has observed a terminal VALUE/ERROR state and no waiter can remain parked.
;; Advances generation atomically so any stale/duplicate publisher fails CAS.
(def (completion-fast-reset! (c : Completion))
  => :void
  (let* ((word (atomic-fxbox-ref c.state 'acquire))
         (next-gen (fxand (fx+ (%compl-gen word) 1) %COMPL-GEN-MASK)))
    (set! c.ready? #f)
    (set! c.val #f)
    (set! c.exn #f)
    (atomic-fxbox-set! c.state (%compl-make-word next-gen %COMPL-PENDING)
                       'sequentially-consistent))
  (void))

(def (%completion-deliver (c :- Completion) (tag :- :fixnum))
  (if (fx= tag %COMPL-ERROR)
    (raise c.exn)
    c.val))

(def (%completion-spin-iters)
  => :fixnum
  (cond-expand
    (gerbil-smp (if (fx> (##current-vm-processor-count) 1) 64 0))
    (else 0)))

(def (completion-wait! (c : Completion))
  ;; Fast path: already completed — single acquire load, zero mutex contention.
  (let ((tag (%compl-tag (atomic-fxbox-ref c.state 'acquire))))
    (if (or (fx= tag %COMPL-VALUE) (fx= tag %COMPL-ERROR))
      (%completion-deliver c tag)
      ;; Bounded SMP spin for short completions (including publishing window).
      (let spin ((n (%completion-spin-iters)))
        (let ((tag (%compl-tag (atomic-fxbox-ref c.state 'acquire))))
          (cond
           ((or (fx= tag %COMPL-VALUE) (fx= tag %COMPL-ERROR))
            (%completion-deliver c tag))
           ((fx> n 0)
            (atomic-pause!)
            (spin (fx- n 1)))
           (else
            (with-owned-mutex-wait c.mx
              (let loop ()
                (let* ((word (atomic-fxbox-ref c.state 'acquire))
                       (tag (%compl-tag word)))
                  (cond
                   ((or (fx= tag %COMPL-VALUE) (fx= tag %COMPL-ERROR))
                    (%completion-deliver c tag))
                   ((fx= tag %COMPL-PUBLISHING)
                    (if (%compl-parked? word)
                      (begin
                        ;; Locked publisher needs mx; atomically release into cv-wait.
                        (%cv-wait-relock! c.mx c.cv)
                        (loop))
                      (begin
                        ;; Non-interruptible direct publisher finishes in 3 insns without mx.
                        (atomic-pause!)
                        (loop))))
                   ((and (fx= tag %COMPL-PENDING) (not (%compl-parked? word)))
                    (let ((desired (fxior word %COMPL-PARKED-BIT)))
                      (if (fx= (atomic-fxbox-compare-and-swap!
                                c.state word desired 'sequentially-consistent)
                               word)
                        (begin
                          (%cv-wait-relock! c.mx c.cv)
                          (loop))
                        (loop))))
                   (else
                    (%cv-wait-relock! c.mx c.cv)
                    (loop)))))))))))))

;; Wait until completion settles or absolute monotonic/unix deadline (in
;; `##current-time-point` seconds) expires; returns `default` on timeout.
;; Fast path and SMP adaptive spin allocate zero `time` objects.
(def (completion-wait-deadline! (c : Completion)
                                (deadline : :flonum)
                                (default : :t := #f))
  (let ((tag (%compl-tag (atomic-fxbox-ref c.state 'acquire))))
    (cond
     ((or (fx= tag %COMPL-VALUE) (fx= tag %COMPL-ERROR))
      (%completion-deliver c tag))
     ((##fl<= deadline (##current-time-point))
      default)
     (else
      (let spin ((n (%completion-spin-iters)))
        (let ((tag (%compl-tag (atomic-fxbox-ref c.state 'acquire))))
          (cond
           ((or (fx= tag %COMPL-VALUE) (fx= tag %COMPL-ERROR))
            (%completion-deliver c tag))
           ((fx> n 0)
            (atomic-pause!)
            (spin (fx- n 1)))
           (else
            (let ((abs-time (seconds->time deadline)))
              (with-owned-mutex-wait c.mx
                (let loop ()
                  (let* ((word (atomic-fxbox-ref c.state 'acquire))
                         (tag (%compl-tag word)))
                    (cond
                     ((or (fx= tag %COMPL-VALUE) (fx= tag %COMPL-ERROR))
                      (%completion-deliver c tag))
                     ((##fl<= deadline (##current-time-point))
                      default)
                     ((fx= tag %COMPL-PUBLISHING)
                      (if (%compl-parked? word)
                        (let ((signaled? (%cv-wait-relock-timeout! c.mx c.cv abs-time)))
                          (if signaled?
                            (loop)
                            (let ((final-tag (%compl-tag (atomic-fxbox-ref c.state 'acquire))))
                              (if (or (fx= final-tag %COMPL-VALUE)
                                      (fx= final-tag %COMPL-ERROR))
                                (%completion-deliver c final-tag)
                                default))))
                        (begin
                          (atomic-pause!)
                          (loop))))
                     ((and (fx= tag %COMPL-PENDING) (not (%compl-parked? word)))
                      (let ((desired (fxior word %COMPL-PARKED-BIT)))
                        (if (fx= (atomic-fxbox-compare-and-swap!
                                  c.state word desired 'sequentially-consistent)
                                 word)
                          (let ((signaled? (%cv-wait-relock-timeout! c.mx c.cv abs-time)))
                            (if signaled?
                              (loop)
                              (let ((final-tag (%compl-tag (atomic-fxbox-ref c.state 'acquire))))
                                (if (or (fx= final-tag %COMPL-VALUE)
                                        (fx= final-tag %COMPL-ERROR))
                                  (%completion-deliver c final-tag)
                                  default))))
                          (loop))))
                     (else
                      (let ((signaled? (%cv-wait-relock-timeout! c.mx c.cv abs-time)))
                        (if signaled?
                          (loop)
                          (let ((final-tag (%compl-tag (atomic-fxbox-ref c.state 'acquire))))
                            (if (or (fx= final-tag %COMPL-VALUE)
                                    (fx= final-tag %COMPL-ERROR))
                              (%completion-deliver c final-tag)
                              default))))))))))))))))))

(def (completion-wait-timeout! (c : Completion)
                               (timeout : :real)
                               (default : :t := #f))
  (let* ((now (##current-time-point))
         (dt (if (##flonum? timeout) timeout (exact->inexact timeout)))
         (deadline (##fl+ now (:- dt :flonum))))
    (completion-wait-deadline! c deadline default)))

;; Non-interruptible 4-instruction lock-free publication core for general
;; `completion-post!`, `completion-try-post!`, `completion-error!`, and
;; `completion-try-error!`:
;;   returns 0 (already published / abandoned),
;;           1 (published lock-free, no parked waiter — zero mutex/cv/alloc!),
;;           2 (published, waiter parked — caller broadcasts `c.cv` under `c.mx`).
(def (%completion-publish-fast! (c :- Completion) val error? (wake-box :- :vector))
  => :fixnum
  (declare (not interrupts-enabled))
  (let ((st c.state))
    (let loop () => :fixnum
      (let* ((word (atomic-fxbox-ref st 'acquire))
             (tag (%compl-tag word)))
        (if (not (fx= tag %COMPL-PENDING))
          0
          (let* ((gen (%compl-gen word))
                 (parked? (%compl-parked? word))
                 (pub-word (%compl-make-word-parked gen parked? %COMPL-PUBLISHING))
                 (prev (atomic-fxbox-compare-and-swap!
                        st word pub-word 'acquire-release)))
            (if (fx= prev word)
              (begin
                (if error?
                  (set! c.exn val)
                  (set! c.val val))
                (set! c.ready? #t)
                (atomic-fxbox-set!
                 st
                 (%compl-make-word-parked gen parked? (if error? %COMPL-ERROR %COMPL-VALUE))
                 'release)
                (if parked?
                  (begin
                    (##vector-set! wake-box 0 #t)
                    2)
                  1))
              (if (fx= (%compl-tag prev) %COMPL-PENDING)
                (begin
                  (atomic-pause!)
                  (loop))
                0))))))))

;; Lock-free general publication: zero mutex, zero condvar, and zero closure
;; allocation when no waiter has parked (`PARKED == 0`); acquires `c.mx` and
;; broadcasts `c.cv` iff a waiter registered `PARKED == 1` (either via
;; `completion-wait!` / `completion-wait-deadline!` or `completion-prepare-wait!`).
;; `wake-box` is armed atomically inside `(not interrupts-enabled)` so an async
;; interrupt after publishing VALUE/ERROR still flushes the broadcast on unwind.
(def (%completion-publish! (c :- Completion) val error?)
  => :boolean
  (let ((wake-box (##vector #f)))
    (%with-idempotent-cleanup
      (lambda ()
        (let ((rc (%completion-publish-fast! c val error? wake-box)))
          (cond
           ((fx= rc 1) #t)
           ((fx= rc 2)
            (with-deferred-mutex c.mx
              (##vector-set! wake-box 0 #f)
              (%cv-broadcast! c.cv))
            #t)
           (else #f))))
      (lambda ()
        (when (##vector-ref wake-box 0)
          (##vector-set! wake-box 0 #f)
          (with-deferred-mutex c.mx
            (%cv-broadcast! c.cv)))))))

;; Non-interruptible 4-instruction direct RPC publication core:
;;   returns 0 (CAS failed / stale gen),
;;           1 (published lock-free, no parked waiter — zero mutex/cv!),
;;           2 (published, waiter parked — caller broadcasts `c.cv` under `c.mx`).
(def (%completion-try-post-gen-fast! (c :- Completion)
                                     (val : :t)
                                     (expected-gen :- :fixnum)
                                     (wake-box :- :vector))
  => :fixnum
  (declare (not interrupts-enabled))
  (let* ((st c.state)
         (exp0 (%compl-make-word expected-gen %COMPL-PENDING))
         (pub0 (%compl-make-word expected-gen %COMPL-PUBLISHING))
         (prev (atomic-fxbox-compare-and-swap! st exp0 pub0 'acquire-release)))
    (if (fx= prev exp0)
      (begin
        (set! c.val val)
        (set! c.ready? #t)
        (atomic-fxbox-set! st (%compl-make-word expected-gen %COMPL-VALUE) 'release)
        1)
      (let ((exp1 (%compl-make-word-parked expected-gen #t %COMPL-PENDING)))
        (if (fx= prev exp1)
          (let* ((pub1 (%compl-make-word-parked expected-gen #t %COMPL-PUBLISHING))
                 (prev2 (atomic-fxbox-compare-and-swap! st exp1 pub1 'acquire-release)))
            (if (fx= prev2 exp1)
              (begin
                (set! c.val val)
                (set! c.ready? #t)
                (atomic-fxbox-set! st (%compl-make-word-parked expected-gen #t %COMPL-VALUE) 'release)
                (##vector-set! wake-box 0 #t)
                2)
              0))
          0)))))

;; Single-CAS ABA-free publication guarded by exact `expected-gen`.
;; Lock-free (zero mutex, zero condvar, zero closure allocation) when no waiter
;; has parked on `c.cv`; falls back to locked `cv` broadcast iff `PARKED` was set.
(def (completion-try-post-gen! (c : Completion)
                               (val : :t)
                               (expected-gen : :fixnum))
  => :boolean
  (let ((wake-box (##vector #f)))
    (%with-idempotent-cleanup
      (lambda ()
        (let ((rc (%completion-try-post-gen-fast! c val expected-gen wake-box)))
          (cond
           ((fx= rc 1) #t)
           ((fx= rc 2)
            (with-deferred-mutex c.mx
              (##vector-set! wake-box 0 #f)
              (%cv-broadcast! c.cv))
            #t)
           (else #f))))
      (lambda ()
        (when (##vector-ref wake-box 0)
          (##vector-set! wake-box 0 #f)
          (with-deferred-mutex c.mx
            (%cv-broadcast! c.cv)))))))

;; Atomically mark a PENDING completion at `expected-gen` (whether parked or
;; unparked) as ABANDONED so any late reply after timeout/cancellation drops.
(def (completion-try-abandon! (c : Completion)
                              (expected-gen : :fixnum))
  => :boolean
  (let* ((st c.state)
         (exp0 (%compl-make-word expected-gen %COMPL-PENDING))
         (ab0  (%compl-make-word expected-gen %COMPL-ABANDONED))
         (prev (atomic-fxbox-compare-and-swap! st exp0 ab0 'acquire-release)))
    (if (fx= prev exp0)
      #t
      (let ((exp1 (%compl-make-word-parked expected-gen #t %COMPL-PENDING)))
        (if (fx= prev exp1)
          (let ((ab1 (%compl-make-word-parked expected-gen #t %COMPL-ABANDONED)))
            (fx= (atomic-fxbox-compare-and-swap! st exp1 ab1 'acquire-release) exp1))
          #f)))))

(def (completion-post! (compl : Completion) val)
  (unless (%completion-publish! compl val #f)
    (raise-context-error completion-post! "Completion has already been posted" compl))
  (void))

(def (completion-error! (compl : Completion) exn)
  (unless (%completion-publish! compl exn #t)
    (raise-context-error completion-error! "Completion has already been posted" compl))
  (void))

;; Competing terminal outcomes share one completion without a check/post race.
(def (completion-try-post! (compl : Completion)
                           (val   : :t))
  => :boolean
  (%completion-publish! compl val #f))

(def (completion-try-error! (compl : Completion)
                            (exn   : :t))
  => :boolean
  (%completion-publish! compl exn #t))

(defrules with-completion-error ()
  ((_ compl expr rest ...)
   (try
    expr rest ...
    (catch (e)
      (completion-error! compl e)
      (raise e)))))

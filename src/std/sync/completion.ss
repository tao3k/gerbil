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
;;   word = (gen << 3) | tag
;;   low 3 bits (tag):
;;     0 = PENDING
;;     1 = PUBLISHING (single winner writing val/exn/ready? under mx)
;;     2 = VALUE      (ready with value)
;;     3 = ERROR      (ready with exception)
;;     4 = ABANDONED  (timed out / cancelled; late replies are dropped)
;;   upper bits (gen): monotonic generation counter (57-bit wrap mask),
;;     guaranteeing single-CAS ABA freedom across completion reuse and
;;     stale/duplicate direct actor RPC replies.
(def %COMPL-TAG-MASK   7)
(def %COMPL-GEN-SHIFT  3)
(def %COMPL-GEN-MASK   #xffffffffffffff)
(def %COMPL-PENDING    0)
(def %COMPL-PUBLISHING 1)
(def %COMPL-VALUE      2)
(def %COMPL-ERROR      3)
(def %COMPL-ABANDONED  4)

(defrule (%compl-tag word)
  (fxand word %COMPL-TAG-MASK))

(defrule (%compl-gen word)
  (fxarithmetic-shift-right word %COMPL-GEN-SHIFT))

(defrule (%compl-make-word gen tag)
  (fxior (fxarithmetic-shift-left (fxand gen %COMPL-GEN-MASK) %COMPL-GEN-SHIFT) tag))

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
    (set! self.state (make-atomic-fxbox %COMPL-PENDING))))

(def (completion-ready? (c : Completion))
  => :boolean
  (let ((tag (%compl-tag (atomic-fxbox-ref c.state 'acquire))))
    (or (fx= tag %COMPL-VALUE)
        (fx= tag %COMPL-ERROR))))

(def (completion-generation (c : Completion))
  => :fixnum
  (%compl-gen (atomic-fxbox-ref c.state 'acquire)))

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
    (gerbil-smp (if (fx> (##current-vm-processor-count) 1) 32 0))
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
                (let ((tag (%compl-tag (atomic-fxbox-ref c.state 'acquire))))
                  (if (or (fx= tag %COMPL-VALUE) (fx= tag %COMPL-ERROR))
                    (%completion-deliver c tag)
                    (begin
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
                  (let ((tag (%compl-tag (atomic-fxbox-ref c.state 'acquire))))
                    (cond
                     ((or (fx= tag %COMPL-VALUE) (fx= tag %COMPL-ERROR))
                      (%completion-deliver c tag))
                     ((##fl<= deadline (##current-time-point))
                      default)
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

(def (%completion-commit! (c :- Completion) (gen :- :fixnum) val error?)
  => :void
  (let ((final-word (%compl-make-word gen (if error? %COMPL-ERROR %COMPL-VALUE))))
    (with-deferred-mutex c.mx
      (if error?
        (set! c.exn val)
        (set! c.val val))
      (set! c.ready? #t)
      (atomic-fxbox-set! c.state final-word 'sequentially-consistent)
      (%cv-broadcast! c.cv)))
  (void))

(def (%completion-publish! (c :- Completion) val error?)
  => :boolean
  (let loop () => :boolean
    (let* ((word (atomic-fxbox-ref c.state 'acquire))
           (tag (%compl-tag word)))
      (if (not (fx= tag %COMPL-PENDING))
        #f
        (let* ((gen (%compl-gen word))
               (pub-word (%compl-make-word gen %COMPL-PUBLISHING))
               (prev (atomic-fxbox-compare-and-swap!
                      c.state word pub-word 'acquire-release)))
          (if (fx= prev word)
            (begin
              (%completion-commit! c gen val error?)
              #t)
            (if (fx= (%compl-tag prev) %COMPL-PENDING)
              (begin
                (atomic-pause!)
                (loop))
              #f)))))))

;; Single-CAS ABA-free publication guarded by exact `expected-gen`.
;; Stale or duplicate publishers carrying an older generation fail the CAS
;; without ever entering PUBLISHING or disturbing a reused Completion.
(def (completion-try-post-gen! (c : Completion)
                               (val : :t)
                               (expected-gen : :fixnum))
  => :boolean
  (let* ((expected-word (%compl-make-word expected-gen %COMPL-PENDING))
         (pub-word (%compl-make-word expected-gen %COMPL-PUBLISHING))
         (prev (atomic-fxbox-compare-and-swap!
                c.state expected-word pub-word 'acquire-release)))
    (if (fx= prev expected-word)
      (begin
        (%completion-commit! c expected-gen val #f)
        #t)
      #f)))

;; Atomically mark a PENDING completion at `expected-gen` as ABANDONED so
;; any late reply arriving after caller timeout or cancellation is dropped.
(def (completion-try-abandon! (c : Completion)
                              (expected-gen : :fixnum))
  => :boolean
  (let* ((expected-word (%compl-make-word expected-gen %COMPL-PENDING))
         (abandoned-word (%compl-make-word expected-gen %COMPL-ABANDONED))
         (prev (atomic-fxbox-compare-and-swap!
                c.state expected-word abandoned-word 'acquire-release)))
    (fx= prev expected-word)))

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

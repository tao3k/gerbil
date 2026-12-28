;;; -*- Gerbil -*-
;;; © vyzo
;;; asynchronous completions (native SRFI-230 lock-free state machine +
;;; kernel-native owned-mutex wakeup, preserving upstream slot layout)
(import :std/error
        ./atomic
        ./mutex-guard)
(export Completion
        Completion?
        (rename: make-Completion make-completion)
        completion-ready?
        completion-wait!
        completion-post!
        completion-try-post!
        completion-reset!
        completion-error!
        completion-try-error!
        with-completion-error)

;; State encoding in `state` (AtomicFxBox):
;;   0 = pending
;;   1 = publishing (single winner writing val/exn/ready? under mx)
;;   2 = ready with value
;;   3 = ready with exception
(def %COMPL-PENDING    0)
(def %COMPL-PUBLISHING 1)
(def %COMPL-VALUE      2)
(def %COMPL-ERROR      3)

;; Preserves upstream slots (mx cv ready? val exn) so callers like
;; :std/ensemble/host/supervisor can perform timed/cancellable waits on mx/cv,
;; while `state` enables wait-free `completion-ready?` and lock-free fast-path
;; `completion-wait!`.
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
  (fx>= (atomic-fxbox-ref c.state 'acquire) %COMPL-VALUE))

(def (completion-reset! (c : Completion))
  => :void
  (with-deferred-mutex c.mx
    (set! c.ready? #f)
    (set! c.val #f)
    (set! c.exn #f)
    (atomic-fxbox-set! c.state %COMPL-PENDING 'release))
  (void))

(def (%completion-deliver (c :- Completion) (st :- :fixnum))
  (if (fx= st %COMPL-ERROR)
    (raise c.exn)
    c.val))

(def (completion-wait! (c : Completion))
  ;; Fast path: already completed — single acquire load, zero mutex contention.
  (let ((st (atomic-fxbox-ref c.state 'acquire)))
    (if (fx>= st %COMPL-VALUE)
      (%completion-deliver c st)
      ;; Bounded SMP spin for short completions (including publishing window).
      (let spin ((n (cond-expand
                      (gerbil-smp (if (fx> (##current-vm-processor-count) 1) 32 0))
                      (else 0))))
        (let ((st (atomic-fxbox-ref c.state 'acquire)))
          (cond
           ((fx>= st %COMPL-VALUE)
            (%completion-deliver c st))
           ((fx> n 0)
            (atomic-pause!)
            (spin (fx- n 1)))
           (else
            (with-owned-mutex-wait c.mx
              (let loop ()
                (let ((st (atomic-fxbox-ref c.state 'acquire)))
                  (if (fx>= st %COMPL-VALUE)
                    (%completion-deliver c st)
                    (begin
                      (%cv-wait-relock! c.mx c.cv)
                      (loop)))))))))))))

(def (%completion-publish! (c :- Completion) val error?)
  => :boolean
  (let ((prev (atomic-fxbox-compare-and-swap!
               c.state %COMPL-PENDING %COMPL-PUBLISHING 'acquire-release)))
    (if (not (fx= prev %COMPL-PENDING))
      #f
      (begin
        (with-deferred-mutex c.mx
          (if error?
            (set! c.exn val)
            (set! c.val val))
          (set! c.ready? #t)
          (atomic-fxbox-set! c.state
                             (if error? %COMPL-ERROR %COMPL-VALUE)
                             'sequentially-consistent)
          (%cv-broadcast! c.cv))
        #t))))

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

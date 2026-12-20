;;; -*- Gerbil -*-
;;; © vyzo
;;; asynchronous completions
(import :std/error)
(export Completion
        Completion?
        (rename: make-Completion make-completion)
        (rename: Completion-ready? completion-ready?)
        completion-wait!
        completion-post!
        completion-try-post!
        completion-reset!
        completion-error!
        completion-try-error!
        with-completion-error)

(defstruct Completion ((mx :- :mutex)
                       (cv :- :condvar)
                       ready? val exn)
  final: #t
  constructor: :init!
  print: (ready?))

(defmethod {:init! Completion}
  (lambda (self (name 'completion)) ;; name is for debugging
    (set! self.mx (make-mutex name))
    (set! self.cv (make-condition-variable name))))

(defrule (completion-reset! c)
  (begin
    (set! (Completion-ready? c) #f)
    (set! (Completion-val c) #f)
    (set! (Completion-exn c) #f)))

(def (completion-wait! (c : Completion))
  (let lp ()
    (mutex-lock! c.mx)
    (if c.ready?
      (begin
        (mutex-unlock! c.mx)
        (cond
         (c.exn => raise)
         (else c.val)))
      (begin
        (mutex-unlock! c.mx c.cv)
        (lp)))))

(defrule (do-completion-post! compl val set-e already-ready posted)
  (using (c compl :- Completion)
    (mutex-lock! c.mx)
    (if c.ready?
      (begin
        (mutex-unlock! c.mx)
        already-ready)
      (begin
        (set-e c val)
        (set! c.ready? #t)
        (mutex-unlock! c.mx)
        (condition-variable-broadcast! c.cv)
        posted))))

(def (completion-post! (compl : Completion) val)
  (do-completion-post! compl val &Completion-val-set!
    (raise-context-error completion-post! "Completion has already been posted" compl)
    (void)))

(def (completion-error! (compl : Completion) exn)
  (do-completion-post! compl exn &Completion-exn-set!
    (raise-context-error completion-error! "Completion has already been posted" compl)
    (void)))

;; Competing terminal outcomes share one completion without a check/post race.
(def (completion-try-post! (compl : Completion)
                           (val   : :t))
  => :boolean
  (do-completion-post! compl val &Completion-val-set! #f #t))

(def (completion-try-error! (compl : Completion)
                            (exn   : :t))
  => :boolean
  (do-completion-post! compl exn &Completion-exn-set! #f #t))

(defrules with-completion-error ()
  ((_ compl expr rest ...)
   (try
    expr rest ...
    (catch (e)
      (completion-error! compl e)
      (raise e)))))

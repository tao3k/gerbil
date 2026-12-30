;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Direct-Style Algebraic Effect Handlers built cleanly on Gambit production's
;;; native SRFI-226 prompts, O(1) continuation marks, and lock-free atomic
;;; one-shot composable continuations (with tail-resumptive zero-capture path).

(import :std/error
        ./prompt
        ./marks)
(export
  Effect
  make-effect
  effect?
  effect-name
  define-effect
  with-handler
  perform
  resume
  resume-multishot
  resume-with-thunk
  resume-with-exception
  effect-continuation?)

(defstruct Effect (name)
  name: effect
  final: #t)

(def (make-effect (name 'effect))
  => Effect
  (make-Effect name))

(def effect? Effect?)
(def effect-name Effect-name)

(defrule (define-effect name)
  (def name (make-effect 'name)))

(defstruct %HandlerEntry (effect kind proc) final: #t)
(defstruct %HandlerFrame (tag entries return-fn) final: #t)

(defstruct EffectContinuation (k frame) final: #t)
(def effect-continuation? EffectContinuation?)

(def %effect-handler-mark-key
  (make-continuation-mark-key 'std/control/effect-handlers))

(def (%entries-lookup entries eff)
  (let loop ((es entries))
    (cond
     ((null? es) #f)
     ((eq? (&%HandlerEntry-effect (##car es)) eff) (##car es))
     (else (loop (##cdr es))))))

(def (%find-handler eff)
  (let ((top (continuation-mark-set-first #f %effect-handler-mark-key #f)))
    (if top
      (let ((entry (%entries-lookup (&%HandlerFrame-entries top) eff)))
        (if entry
          (values top entry)
          (let ((frames (continuation-mark-set->list
                         (current-continuation-marks)
                         %effect-handler-mark-key)))
            (let loop ((fs (if (pair? frames) (##cdr frames) '())))
              (if (null? fs)
                (values #f #f)
                (let* ((frame (##car fs))
                       (e (%entries-lookup (&%HandlerFrame-entries frame) eff)))
                  (if e
                    (values frame e)
                    (loop (##cdr fs)))))))))
      (values #f #f))))

(def (%all-tail-entries? entries)
  (let loop ((es entries))
    (cond
     ((null? es) #t)
     ((eq? (&%HandlerEntry-kind (##car es)) 'tail) (loop (##cdr es)))
     (else #f))))

(def (%reinstall-frame frame thunk)
  (let ((tag (&%HandlerFrame-tag frame)))
    (if tag
      (call-with-continuation-prompt
       (lambda ()
         (with-continuation-mark %effect-handler-mark-key frame (thunk)))
       tag)
      (with-continuation-mark %effect-handler-mark-key frame (thunk)))))

(def (%call-with-handler-entries entries return-fn thunk)
  (let* ((tag (if (%all-tail-entries? entries)
                #f
                (make-continuation-prompt-tag 'effect-handler)))
         (frame (make-%HandlerFrame tag entries return-fn)))
    (%reinstall-frame
     frame
     (if return-fn
       (lambda () (return-fn (thunk)))
       thunk))))

(def* perform
  (((eff : Effect))
   (let-values (((frame entry) (%find-handler eff)))
     (unless entry
       (raise-context-error perform "unhandled algebraic effect" (effect-name eff) eff))
     (let ((kind (&%HandlerEntry-kind entry))
           (proc (&%HandlerEntry-proc entry)))
       (if (eq? kind 'tail)
         (proc)
         (let ((tag (&%HandlerFrame-tag frame)))
           (call-with-one-shot-composable-continuation
            (lambda (k)
              (let ((ek (make-EffectContinuation k frame)))
                (abort-current-continuation tag (lambda () (proc ek)))))
            tag))))))
  (((eff : Effect) a1)
   (let-values (((frame entry) (%find-handler eff)))
     (unless entry
       (raise-context-error perform "unhandled algebraic effect" (effect-name eff) eff))
     (let ((kind (&%HandlerEntry-kind entry))
           (proc (&%HandlerEntry-proc entry)))
       (if (eq? kind 'tail)
         (proc a1)
         (let ((tag (&%HandlerFrame-tag frame)))
           (call-with-one-shot-composable-continuation
            (lambda (k)
              (let ((ek (make-EffectContinuation k frame)))
                (abort-current-continuation tag (lambda () (proc a1 ek)))))
            tag))))))
  (((eff : Effect) a1 a2)
   (let-values (((frame entry) (%find-handler eff)))
     (unless entry
       (raise-context-error perform "unhandled algebraic effect" (effect-name eff) eff))
     (let ((kind (&%HandlerEntry-kind entry))
           (proc (&%HandlerEntry-proc entry)))
       (if (eq? kind 'tail)
         (proc a1 a2)
         (let ((tag (&%HandlerFrame-tag frame)))
           (call-with-one-shot-composable-continuation
            (lambda (k)
              (let ((ek (make-EffectContinuation k frame)))
                (abort-current-continuation tag (lambda () (proc a1 a2 ek)))))
            tag))))))
  (((eff : Effect) . args)
   (let-values (((frame entry) (%find-handler eff)))
     (unless entry
       (raise-context-error perform "unhandled algebraic effect" (effect-name eff) eff))
     (let ((kind (&%HandlerEntry-kind entry))
           (proc (&%HandlerEntry-proc entry)))
       (if (eq? kind 'tail)
         ;; Koka-style tail-resumptive fast path: zero prompt abort, zero capture.
         (apply proc args)
         ;; General / suspend effect: capture native lock-free atomic one-shot
         ;; composable continuation up to the matching handler's prompt tag.
         (let ((tag (&%HandlerFrame-tag frame)))
           (call-with-one-shot-composable-continuation
            (lambda (k)
              (let ((ek (make-EffectContinuation k frame)))
                (abort-current-continuation
                 tag
                 (lambda ()
                   (apply proc (append args (list ek)))))))
            tag)))))))

(def* resume
  (((ek : EffectContinuation))
   (let ((k (&EffectContinuation-k ek))
         (frame (&EffectContinuation-frame ek)))
     (%reinstall-frame frame (lambda () (k)))))
  (((ek : EffectContinuation) v1)
   (let ((k (&EffectContinuation-k ek))
         (frame (&EffectContinuation-frame ek)))
     (%reinstall-frame frame (lambda () (k v1)))))
  (((ek : EffectContinuation) v1 v2)
   (let ((k (&EffectContinuation-k ek))
         (frame (&EffectContinuation-frame ek)))
     (%reinstall-frame frame (lambda () (k v1 v2)))))
  (((ek : EffectContinuation) . vals)
   (let ((k (&EffectContinuation-k ek))
         (frame (&EffectContinuation-frame ek)))
     (%reinstall-frame
      frame
      (lambda () (apply k vals))))))

(def (resume-multishot (ek : EffectContinuation) . vals)
  (let ((k (&EffectContinuation-k ek))
        (frame (&EffectContinuation-frame ek)))
    (unless (one-shot-continuation-promoted? k)
      (promote-one-shot-continuation! k))
    (%reinstall-frame
     frame
     (lambda () (apply k vals)))))

(def (resume-with-thunk (ek : EffectContinuation) (thunk : :procedure))
  (let ((k (&EffectContinuation-k ek))
        (frame (&EffectContinuation-frame ek)))
    (%reinstall-frame
     frame
     (lambda () (call-in-one-shot-continuation k thunk)))))

(def (resume-with-exception (ek : EffectContinuation) exn)
  (resume-with-thunk ek (lambda () (raise exn))))

(defsyntax (with-handler stx)
  (def (split-args-and-k formals clause)
    (let ((xs (syntax->list formals)))
      (when (null? xs)
        (raise-syntax-error #f "suspend clause requires continuation parameter" stx clause))
      (let ((rev (reverse xs)))
        (values (reverse (cdr rev)) (car rev)))))
  (def (parse-clauses clauses)
    (let loop ((rest clauses) (entries '()) (ret #f))
      (if (null? rest)
        (values (reverse entries) ret)
        (let ((clause (car rest)))
          (syntax-case clause ()
            ((return: (var) body ...)
             (if ret
               (raise-syntax-error #f "duplicate return: clause in with-handler" stx clause)
               (loop (cdr rest) entries #'(lambda (var) body ...))))
            ((tail: (eff arg ...) body ...)
             (loop (cdr rest)
                   (cons #'(make-%HandlerEntry eff 'tail (lambda (arg ...) body ...)) entries)
                   ret))
            ((suspend: (eff . formals) body ...)
             (let-values (((args k) (split-args-and-k #'formals clause)))
               (with-syntax (((arg ...) args) (k k))
                 (loop (cdr rest)
                       (cons #'(make-%HandlerEntry eff 'suspend (lambda (arg ... k) body ...)) entries)
                       ret))))
            (((eff . formals) body ...)
             (let-values (((args k) (split-args-and-k #'formals clause)))
               (with-syntax (((arg ...) args) (k k))
                 (loop (cdr rest)
                       (cons #'(make-%HandlerEntry eff 'suspend (lambda (arg ... k) body ...)) entries)
                       ret))))
            (_
             (raise-syntax-error #f "invalid with-handler clause" stx clause)))))))
  (syntax-case stx ()
    ((_ (clause ...) body ...)
     (let-values (((entries ret) (parse-clauses (syntax->list #'(clause ...)))))
       (with-syntax (((e ...) entries)
                     (ret-fn (or ret #'#f)))
         #'(%call-with-handler-entries (list e ...) ret-fn (lambda () body ...)))))))

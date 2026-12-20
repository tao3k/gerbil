;;; Bindings consumed in a fresh compiler with only the SSI declarations.
(export (except-out #t small-step? satisfies))

(defstruct Point (x))
;; type: executes at phase one, where Point deliberately names another type.
(begin-syntax (deftype Point :string))

(defstruct PhaseProbe (x))
(begin-syntax
  (defstruct PhaseProbe (y))
  (defstruct ExplicitProbe () id: explicit-probe)
  (def probe (PhaseProbe 1)
    : LaterProbe)
  (deftype LaterProbe PhaseProbe))

(defsyntax (phase-probe-ids stx)
  (with-syntax ((ids [(class-type-id PhaseProbe::t)
                      (class-type-id ExplicitProbe::t)
                      (PhaseProbe? probe)]))
    #'(quote ids)))

(interface View (value))
(defmethod {value Point} (lambda (self) (Point-x self)) interface: View)

;; The initializer runs after Point exists. Its declared alias is forward.
(def point (Point 7)
  : Later)
(deftype Later ForwardPoint)
(deftype ForwardPoint Point)

;; Forward aliases may be exported before any consumer resolves them.
(deftype CycleA CycleB)
(deftype CycleB CycleA)
(deftype SelfAlias SelfAlias)

(def view point
  : View)

(def (reset! value)
  (set! point value)
  (set! view value))

(def fixed point
  : Point)
(def untyped point)
(def (replace-untyped! value) (set! untyped value))

;; Check the signature in the importing expander, after the provider's source
;; and optimizer state are gone. The predicate closes over the first argument.
(def (accept (low : :fixnum)
             (n :~ (lambda (x) (>= x low)) : :fixnum)
             (step 11 : :fixnum)
             key: (k : :symbol)
             limit: (limit : :fixnum := 97) . rest)
  => :fixnum
  n)

(def (above-point? (p : Point)
                   (n :~ (lambda (value) (> value p.x))))
  n)

(def* choose ((x) x) ((x y) y))

(def (small-step? n) (and (fixnum? n) (<= 0 n 255)))
(interface Gate
  (permit (low : :fixnum)
          (value :~ (lambda (n) (>= n low)) : :fixnum)
          cap: (limit 7 :~ small-step?)))

(defalias satisfies :~)

;; A type macro may inspect the signature before returning it to a binding.
;; Only the binding publishes helpers, including for a type returned as an object.
(defsyntax-for-type (InspectCallback stx)
  (syntax-case stx ()
    ((_ signature)
     (let (sig (resolve-type #'signature))
       (when (ormap procedure-formal-helper
               (procedure-arm-info-formals (car (lambda-type-info-arms sig))))
         (raise-syntax-error #f "Type inspection emitted a contract helper" stx))
       sig))))

(def callback accept
  : (InspectCallback
     (Fn ((low : :fixnum)
          (n :~ (lambda (x) (>= x low)) : :fixnum)
          (optional: (step satisfies small-step?))
          key: :symbol limit: (optional: (limit :~ small-step? : :fixnum)) . :t)
         :fixnum)))

(def (reset-callback!) (set! callback accept))

;; The introduced lower and the use-site upper have the same spelling.
;; The imported signature must keep them distinct.
(defrule (def-interval-callback id upper shadow)
  (def id values
    : (Fn ((lower : :fixnum)
           (upper : :fixnum)
           (n :~ (lambda (v) (<= lower v upper)))
           (shadow : :procedure)
           (step :~ small-step?))
          :t)))

(def-interval-callback interval-callback lower small-step?)

(deftype (Endo T) (Fn (T) T))
(defalias Endomorphism Endo)
(defsyntax-for-type (Fixnum stx) (resolve-type #':fixnum))
(defsyntax-for-type (CallbackOf stx)
  (syntax-case stx ()
    ((_ T) #'(Endomorphism T))))

(def unary values
  : (CallbackOf (Fixnum)))

(def maybe-view-or-point #f
  : (U :false View Point))
(def union-callback values
  : (Fn ((Maybe (U View Point))) (U :false Point View)))

(def projected 42
  : (Fixnum))

(def (invoke (f : (Fn (:fixnum) :fixnum))) (f 7))

;; The nested callback type mentions the outer argument. Validating it must
;; not emit a standalone predicate whose body would have an unbound low.
(def (invoke-above low
                   (f : (Fn ((n :~ (lambda (x) (> x low)))) :t)))
  (f low))

(defsyntax (check-callable-declarations stx)
  (def (sig id) (runtime-binding-type (resolve-identifier id)))
  (def (formals sig)
    (procedure-arm-info-formals (car (lambda-type-info-arms sig))))
  (def (shape arg)
    [(procedure-formal-info-kind arg) (procedure-formal-info-keyword arg)])
  (def (dependent-contract? args)
    (syntax-case (procedure-formal-info-contract (cadr args)) (:~ :)
      ((:~ (_ (_) (_ _ bound)) : t)
       (and (bound-identifier=? #'bound (procedure-formal-info-name (car args)))
            (free-identifier=? #'t #':fixnum)))
      (_ #f)))
  ;; Generate a call in the importer using only the reloaded declaration.
  ;; The predicate refers to an earlier formal, and the optional predicate
  ;; is private to this module. Exercise both success and failure.
  (def (exercise-contracts args prefix)
    (with-syntax ((depends (procedure-formal-helper (cadr args)))
                  (private? (procedure-formal-helper (caddr args)))
                  ((prior ...) prefix))
      #'(and (depends prior ... 10 11) (not (depends prior ... 10 9))
             (private? prior ... 10 11 255) (not (private? prior ... 10 11 256)))))

  (def (generated-contract? args)
    (let ((lo (procedure-formal-info-name (car args)))
          (hi (procedure-formal-info-name (cadr args))))
      (and (stx-eq? lo hi)
           (not (bound-identifier=? lo hi))
           (syntax-case (procedure-formal-info-contract (caddr args)) (:~)
             ((:~ (_ (_) (_ lower _ upper)))
              (and (bound-identifier=? #'lower lo)
                   (bound-identifier=? #'upper hi)))
             (_ #f))
           (syntax-case (procedure-formal-info-contract (list-ref args 4)) (:~)
             ((:~ p)
              (and (free-identifier=? #'p #'small-step?)
                   (not (bound-identifier=? #'p (procedure-formal-info-name (cadddr args))))))
             (_ #f)))))
  (syntax-case stx ()
    ((_ rich fn iface)
     (let* ((args (formals (sig #'rich)))
            (f (sig #'fn))
            (meta (syntax-local-value #'iface))
            (method (sig (car (interface-info-implementation-methods meta))))
            (raw (sig (car (interface-info-unchecked-implementation-methods meta)))))
       (and (generated-contract? (formals (sig #'interval-callback)))
            (let* ((expected (sig #'maybe-view-or-point))
                   (arm (car (lambda-type-info-arms (sig #'union-callback))))
                   (arg (car (procedure-arm-info-formals arm))))
              (and (union-type-info? expected)
                   (same-type? (resolve-type (procedure-arm-info-result arm)) expected)
                   (syntax-case (procedure-formal-info-contract arg) (:)
                     ((: T) (same-type? (resolve-type #'T) expected)))))
            (let* ((unary-type (sig #'unary))
                   (arm (car (lambda-type-info-arms unary-type)))
                   (arg (car (procedure-arm-info-formals arm))))
              (and (fn-type-info? unary-type)
                   (eq? (sig #'projected) (syntax-local-value #':fixnum))
                   (eq? (resolve-type (procedure-arm-info-result arm)) (sig #'projected))
                   (syntax-case (procedure-formal-info-contract arg) (:)
                     ((: T) (eq? (resolve-type #'T) (sig #'projected)))
                     (_ #f))))
            (let (outer (formals (sig #'invoke-above)))
              (syntax-case (procedure-formal-info-contract (cadr outer)) (: Fn :~)
                ((: (Fn ((_ :~ (_ (_) (_ _ bound)))) _))
                 (bound-identifier=? #'bound (procedure-formal-info-name (car outer))))
                (_ #f)))
            (fn-type-info? f)
            (equal? (map shape args) (map shape (formals f)))
            (equal? (map shape args)
                    '((required #f) (required #f) (optional #f)
                      (required key:) (optional limit:) (rest #f)))
            (dependent-contract? args)
            (dependent-contract? (formals f))
            (syntax-case (procedure-formal-info-contract (caddr (formals f))) (:~ small-step?)
              ((:~ small-step?) #t)
              (_ #f))
            (syntax-case (procedure-formal-info-contract (list-ref (formals f) 4)) (:~ small-step? :)
              ((:~ small-step? : t) (free-identifier=? #'t #':fixnum))
              (_ #f))
            (equal? (map (lambda (arm) (length (procedure-arm-info-formals arm)))
                         (lambda-type-info-arms (sig #'choose)))
                    '(1 2))
            (interface-method-type-info? method)
            (eq? meta (interface-method-type-info-meta method))
            (eq? 'value (interface-method-type-info-method method))
            (interface-method-type-info-checked? method)
            (not (interface-method-type-info-checked? raw))
            (let* ((gate (syntax-local-value #'Gate))
                   (checked (formals (sig (car (interface-info-implementation-methods gate)))))
                   (unchecked (formals (sig (car (interface-info-unchecked-implementation-methods gate))))))
              (and (free-identifier=? (procedure-formal-helper (caddr checked))
                                      (procedure-formal-helper (caddr unchecked)))
                   (with-syntax ((above? (procedure-formal-helper (cadr (formals (sig #'above-point?)))))
                                 (accept? (procedure-formal-helper (cadr args)))
                                 (interval? (procedure-formal-helper
                                             (caddr (formals (sig #'interval-callback)))))
                                 (callback-check (exercise-contracts (formals f) []))
                                 ((method-check ...)
                                  (map (lambda (args) (exercise-contracts (cdr args) [#f]))
                                       [checked unchecked])))
                     #'(and (above? (Point 7) 8) (not (above? (Point 7) 7))
                            (accept? 5 5) (not (accept? 5 4))
                            (interval? 3 8 6) (not (interval? 3 8 9))
                            callback-check method-check ...)))))))))

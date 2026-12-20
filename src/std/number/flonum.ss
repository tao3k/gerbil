;;; -*- Gerbil -*-
;;; © vyzo
;;; Unboxed flonum arithmetic.
(export fl!
        fl-loop)

;; Run a bounded recurrence and return the number of completed steps.
;; Initialize the state in parallel and evaluate the temporaries as in let*.
;; Test for termination before each step. All updates see the old state.
;; The iteration limit must be a nonnegative fixnum.
;; The native loop runs without a Scheme interrupt poll, so keep bounds small.
;;
;; (fl-loop 32 ((x 1.) (y 2.))
;;   ((d (- y x)))
;;   (until (< d 0.001))
;;   (values (* 0.5 (+ x y)) y))
(defrule (fl-loop limit . args)
  (let (bound limit : :fixnum)
    (when (< bound 0)
      (raise-contract-violation-error "Negative iteration limit" context: 'fl-loop))
    (fl! loop: bound . args)))

;; Like let*, with flonum temporaries followed by one or more vector stores.
;; Check the whole set of locations before the first write. Each load in the
;; bindings sees the original vector, even when two operands alias it.
;; Stores execute in order. The block returns void.
;;
;; Expressions accept flonum variables and literals, f64vector-ref, binary
;; + - * / and unary minus. Indices are fixnum variables or literals.
;;
;; (fl! ((a (f64vector-ref v i)) (b (f64vector-ref v j)))
;;   (f64vector-set! v i (+ a b))
;;   (f64vector-set! v j (- a b)))
(defsyntax (fl! stx)
  (def inputs [])
  (def locals [])
  (def locations [])
  (def outputs [])

  ;; Capture each external operand once. Only generated names enter C.
  (def (input expr type)
    (or (find (lambda (item)
                (and (free-identifier=? type (cadr item))
                     (if (identifier? expr)
                       (and (identifier? (car item)) (bound-identifier=? expr (car item)))
                       (eqv? (stx-e expr) (stx-e (car item))))))
              inputs)
        (let (item [expr type (genident) (string-append "___ARG" (number->string (1+ (length inputs))))])
          (set! inputs (cons item inputs))
          item)))

  (def (local id)
    (cond ((find (lambda (item) (bound-identifier=? id (car item))) locals) => cdr)
          (else #f)))

  (def (location vec index write?)
    (unless (and (identifier? vec) (not (local vec))
                 (or (fixnum? (stx-e index)) (and (identifier? index) (not (local index)))))
      (raise-syntax-error #f "Expected an f64vector and a fixnum index" stx vec index))
    (let* ((v (input vec #':f64vector))
           (i (input index #':fixnum))
           (key (cons (caddr v) (caddr i))))
      (unless (member key locations) (set! locations (cons key locations)))
      (when (and write? (not (memq (car key) outputs)))
        (set! outputs (cons (car key) outputs)))
      (string-append (cadddr v) ", " (cadddr i))))

  (def (binary op x y)
    (string-append "(" (expression x) op (expression y) ")"))

  (def (expression expr)
    (syntax-case expr (+ - * / f64vector-ref)
      ((f64vector-ref v i)
       (string-append "___F64VECTORREF(" (location #'v #'i #f) ")"))
      ((+ x y) (binary " + " #'x #'y))
      ((- x y) (binary " - " #'x #'y))
      ((* x y) (binary " * " #'x #'y))
      ((/ x y) (binary " / " #'x #'y))
      ((- x) (string-append "(-" (expression #'x) ")"))
      (id (or (identifier? #'id) (flonum? (stx-e #'id)))
          (or (and (identifier? #'id) (local #'id))
              (string-append "___F64UNBOX(" (cadddr (input #'id #':flonum)) ")")))
      (_ (raise-syntax-error #f "Expected a flonum expression" stx expr))))

  (def (bind! id value (decl "const double "))
    (let (name (string-append "fl" (number->string (length locals))))
      (set! locals (cons (cons id name) locals))
      (displayln decl name " = " value ";")
      name))

  (def (bindings ids exprs)
    (for-each (lambda (id expr) (bind! id (expression expr))) ids exprs))

  (def (comparison test)
    (syntax-case test (< <= = >= >)
      ((< a b)  (binary " < " #'a #'b))
      ((<= a b) (binary " <= " #'a #'b))
      ((= a b)  (binary " == " #'a #'b))
      ((>= a b) (binary " >= " #'a #'b))
      ((> a b)  (binary " > " #'a #'b))
      (_ (raise-syntax-error #f "Expected a flonum comparison" stx test))))

  (def (store! form)
    (syntax-case form (f64vector-set!)
      ((f64vector-set! v i expr)
       (displayln "___F64VECTORSET(" (location #'v #'i #t) ", " (expression #'expr) ");"))
      (_ (raise-syntax-error #f "Expected an f64vector store" stx form))))

  ;; Emitting the native block also collects the inputs for interpreted code.
  (def (expand emit fallback)
    (with-syntax* ((code (with-output-to-string emit))
                   (((arg type tmp _) ...) (reverse inputs))
                   (((v . i) ...) locations)
                   ((out ...) outputs)
                   (body (if (and (current-expander-compiling?) (compilation-target? C))
                           #'(##c-code code tmp ...)
                           fallback)))
      #'(let ((tmp arg : type) ...)
          (unless (and (##mutable? out) ... (and (<= 0 i) (< i (f64vector-length v))) ...)
            (raise-contract-violation-error "Invalid f64vector location" context: 'fl!))
          body)))

  ;; Resolve all right-hand sides before introducing any state bindings.
  ;; Stage the updates in temporaries so a swap reads both original values.
  (def (emit-loop! bound ids initial temps exprs test updates)
    (let ((limit (cadddr (input bound #':fixnum)))
          (state (map (cut bind! <> <> "double ") ids (map expression initial))))
      (displayln "___WORD n = 0;")
      (displayln "while (n < ___INT(" limit ")) {")
      (bindings temps exprs)
      (displayln "if " (comparison test) " break;")
      (let (next (map bind! ids (map expression updates)))
        (for-each (lambda (to from) (displayln to " = " from ";")) state next))
      (displayln "++n; }")
      (display "___RESULT = ___FIX(n);")))

  (syntax-case stx (until values)
    ((_ loop: bound ((id init) ...) ((tmp expr) ...) (until done?) (values next ...))
     (and (andmap identifier? #'(id ... tmp ...))
          (= (length #'(id ...)) (length #'(next ...))))
     (expand
      (lambda ()
        (emit-loop! #'bound #'(id ...) #'(init ...) #'(tmp ...) #'(expr ...) #'done? #'(next ...)))
      #'(let loop ((n 0) (id init) ...)
          (if (= n bound) n
            (let* ((tmp expr) ...)
              (if done? n (loop (1+ n) next ...)))))))
    ((_ ((id expr) ...) first rest ...)
     (andmap identifier? #'(id ...))
     (expand
      (lambda ()
        (bindings #'(id ...) #'(expr ...))
        (for-each store! #'(first rest ...))
        (display "___RESULT = ___VOID;"))
      #'(let* ((id expr) ...) first rest ... (void))))))

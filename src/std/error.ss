;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil standard error objects
(import (for-syntax :gerbil/expander))
(export Exception Exception?
        RuntimeException RuntimeException?
        Error Error?
        Error-message Error-irritants Error-where
        exception-context
        Error:::init!
        deferror-class
        defraise/context
        raise/context
        StackTrace StackTrace?
        check-argument
        exception-context
        IOError IOError? raise-io-error io-error?
        Closed Closed? raise-io-closed io-closed-error?
        PrematureEndOfInput PrematureEndOfInput? raise-premature-end-of-input
        premature-end-of-input-error?
        Timeout Timeout? raise-timeout timeout-error?
        UnboundKeyError UnboundKeyError? raise-unbound-key unbound-key-error?
        ContextError ContextError? raise-context-error context-error?
        UnsupportedMethod UnsupportedMethod? raise-unsupported-method unsupported-method-error?
        ContractViolation ContractViolation? raise-contract-violation contract-violation-error?
        raise-bad-argument
        (rename: raise-bug BUG)
        is-it-bug?
        (rename: raise-todo TODO)
        is-it-todo?
        __raise/context
        __raise-with-context
        __raise-with-context-list
        __raise-check-argument
        __raise-io-error
        __raise-io-closed
        __raise-timeout
        __raise-context-error
        __raise-premature-end-of-input
        __raise-unsupported-method
        __raise-contract-violation/ctx
        __raise-bad-argument
        __raise-unbound-key
        __raise-arithmetic-overflow
        __raise-bug
        __raise-todo
        with-exception-stack-trace
        dump-stack-trace?
        dump-stack-trace!
        exit-with-error
        exit-on-error?
        call-with-exit-on-error
        with-exit-on-error
        ignore-errors
        report-errors
        exception->string)

;; utility macro for definint error classes
(defsyntax (deferror-class stx)
  (syntax-case stx ()
    ((_ Class slots)
     (identifier? #'Class)
     #'(deferror-class (Class Error) slots #f Error:::init!))
    ((_ Class slots predicate-alias)
     (identifier? #'Class)
     #'(deferror-class (Class Error) slots predicate-alias Error:::init!))
    ((_ Class slots predicate-alias kons)
     (identifier? #'Class)
     #'(deferror-class (Class Error) slots predicate-alias kons))
    ((_ (Class Mixin ...) slots)
     (identifier-list? #'(Class Mixin ...))
     #'(deferror-class (Class Mixin ...) slots #f Error:::init!))
    ((_ (Class Mixin ...) slots predicate-alias)
     (identifier-list? #'(Class Mixin ...))
     #'(deferror-class (Class Mixin ...) slots predicate-alias Error:::init!))
    ((_ (Class Mixin ...) slots predicate-alias kons)
     (identifier-list? #'(Class Mixin ...))
     (with-syntax ((defpredicate-alias
                     (if (stx-e #'predicate-alias)
                       (with-identifier (Class? #'Class #'Class "?")
                         #'(def predicate-alias Class?))
                       #'(begin))))
       #'(begin
           (defclass (Class Mixin ...) slots transparent: #t)
           (defmethod {:init! Class}
             kons)
           defpredicate-alias)))))

;; IO Errors
(deferror-class IOError () io-error?)
(deferror-class (PrematureEndOfInput IOError) () premature-end-of-input-error?)
(deferror-class (Closed IOError) () io-closed-error?)

;; Timeouts
(deferror-class Timeout () timeout-error?)

;; contextual errors
(deferror-class ContextError () context-error?)

;; unsupported interface methods
(deferror-class UnsupportedMethod () unsupported-method-error?)

;; arithematic errors
(deferror-class ArithmeticError () arithmetic-error?)
(deferror-class (ArithmeticOverflow ArithmeticError) () arithmetic-overflow-error?)

;; utility macros
(defsyntax (exception-context stx)
  (syntax-case stx ()
    ((macro)
     #'(exception-context macro))
    ((_ here)
     (with-syntax ((where
                    (cond
                     ((or (stx-source #'here)
                          (stx-source stx))
                      => (lambda (locat)
                           (call-with-output-string "" (cut ##display-locat locat #t <>))))
                     (else
                      (expander-context-id (core-context-top))))))
       #'(quote where)))))

;; Shared immutable message constants & outlined context-error raisers so
;; macro call sites emit a single positional call instead of inline structure
;; allocation, cons lists, duplicated message literals, keyword init!, and raise.
(def +contract-violation-msg+ "contract violation")
(def +premature-eof-msg+      "premature end of input")
(def +unsupported-method-msg+ "unsupported method")
(def +unbound-key-msg+        "no value associated with key")
(def +arith-overflow-msg+     "arithmetic operation overflow")

(def (__do-raise-with-context klass message ctx irritants)
  (unless (class-type? klass)
    (error "expected error class descriptor" klass))
  (raise
   (make-instance klass message where: ctx irritants: irritants)))

(def (__raise/context exn ctx)
  (set! (@ exn where) ctx)
  (raise exn))

(def __raise-with-context
  (case-lambda
    ((klass message ctx where-sym)
     (__do-raise-with-context klass message ctx [where-sym]))
    ((klass message ctx where-sym a0)
     (__do-raise-with-context klass message ctx [where-sym a0]))
    ((klass message ctx where-sym a0 a1)
     (__do-raise-with-context klass message ctx [where-sym a0 a1]))
    ((klass message ctx where-sym a0 a1 a2)
     (__do-raise-with-context klass message ctx [where-sym a0 a1 a2]))
    ((klass message ctx where-sym a0 a1 a2 a3)
     (__do-raise-with-context klass message ctx [where-sym a0 a1 a2 a3]))
    ((klass message ctx where-sym . rest)
     (__do-raise-with-context klass message ctx (cons where-sym rest)))))

(def (__raise-with-context-list klass message ctx where-sym irritants)
  (__do-raise-with-context klass message ctx (cons where-sym irritants)))

(def (make-var-error-raiser klass::t)
  (case-lambda
    ((ctx where-sym message)
     (__do-raise-with-context klass::t message ctx [where-sym]))
    ((ctx where-sym message a0)
     (__do-raise-with-context klass::t message ctx [where-sym a0]))
    ((ctx where-sym message a0 a1)
     (__do-raise-with-context klass::t message ctx [where-sym a0 a1]))
    ((ctx where-sym message a0 a1 a2)
     (__do-raise-with-context klass::t message ctx [where-sym a0 a1 a2]))
    ((ctx where-sym message . rest)
     (__do-raise-with-context klass::t message ctx (cons where-sym rest)))))

(def (make-fixed-error-raiser klass::t msg-const)
  (case-lambda
    ((ctx where-sym)
     (__do-raise-with-context klass::t msg-const ctx [where-sym]))
    ((ctx where-sym a0)
     (__do-raise-with-context klass::t msg-const ctx [where-sym a0]))
    ((ctx where-sym a0 a1)
     (__do-raise-with-context klass::t msg-const ctx [where-sym a0 a1]))
    ((ctx where-sym a0 a1 a2)
     (__do-raise-with-context klass::t msg-const ctx [where-sym a0 a1 a2]))
    ((ctx where-sym . rest)
     (__do-raise-with-context klass::t msg-const ctx (cons where-sym rest)))))

(def (make-tagged-error-raiser klass::t msg-const tag-kw)
  (case-lambda
    ((ctx where-sym tag-val)
     (__do-raise-with-context klass::t msg-const ctx [where-sym tag-kw tag-val]))
    ((ctx where-sym tag-val a0)
     (__do-raise-with-context klass::t msg-const ctx [where-sym tag-kw tag-val a0]))
    ((ctx where-sym tag-val a0 a1)
     (__do-raise-with-context klass::t msg-const ctx [where-sym tag-kw tag-val a0 a1]))
    ((ctx where-sym tag-val a0 a1 a2)
     (__do-raise-with-context klass::t msg-const ctx [where-sym tag-kw tag-val a0 a1 a2]))
    ((ctx where-sym tag-val . rest)
     (__do-raise-with-context klass::t msg-const ctx (cons* where-sym tag-kw tag-val rest)))))

(def __raise-io-error               (make-var-error-raiser IOError::t))
(def __raise-io-closed              (make-var-error-raiser Closed::t))
(def __raise-timeout                (make-var-error-raiser Timeout::t))
(def __raise-context-error          (make-var-error-raiser ContextError::t))

(def __raise-premature-end-of-input (make-fixed-error-raiser PrematureEndOfInput::t +premature-eof-msg+))
(def __raise-unbound-key            (make-fixed-error-raiser UnboundKeyError::t +unbound-key-msg+))
(def __raise-arithmetic-overflow    (make-fixed-error-raiser ArithmeticOverflow::t +arith-overflow-msg+))

(def __raise-unsupported-method     (make-tagged-error-raiser UnsupportedMethod::t +unsupported-method-msg+ method:))
(def __raise-contract-violation/ctx (make-tagged-error-raiser ContractViolation::t +contract-violation-msg+ contract:))
(def __raise-bad-argument           (make-tagged-error-raiser ContractViolation::t +contract-violation-msg+ expectation:))

(def (__raise-check-argument ctx arg-sym expr-datum expectation arg)
  (__do-raise-with-context
   ContractViolation::t
   +contract-violation-msg+
   ctx
   [arg-sym contract: expr-datum (string-append "bad argument; expected " expectation) arg]))

(defrules check-argument ()
  ((_ expr expectation argument)
   (begin-annotation @contract
     (unless expr
       (abort!
        (__raise-check-argument
         (exception-context argument) 'argument 'expr expectation argument))))))

;; check to the raiser!
(defrules raise/context ()
  ((macro exn)
   (raise/context exn where: macro))
  ((_ exn where: ctx)
   (abort!
    (__raise/context exn (exception-context ctx)))))

(defsyntax (defraise/context stx)
  (syntax-case stx ()
    ((_ (rule where args ...) (Klass message irritants: irritants))
     (and (identifier? #'rule) (identifier? #'where) (identifier? #'Klass))
     (let* ((info (syntax-local-value #'Klass false))
            (klass::t (and (class-type-info? info) (!class-type-descriptor info)))
            (lit-msg? (stx-string? #'message))
            (list-items
             (and (stx-pair? #'irritants)
                  (identifier? (stx-car #'irritants))
                  (free-identifier=? (stx-car #'irritants) #'@list)
                  (stx-list? (stx-cdr #'irritants))
                  (stx-cdr #'irritants))))
       (if klass::t
         (with-syntax ((klass::t klass::t)
                       (def-msg
                         (if lit-msg?
                           (with-syntax ((msg-id (stx-identifier #'rule "__" #'rule "::message")))
                             #'(def msg-id message))
                           #'(begin)))
                       (msg-ref
                         (if lit-msg?
                           (stx-identifier #'rule "__" #'rule "::message")
                           #'message)))
           (if list-items
             (with-syntax (((item ...) list-items))
               (syntax/loc stx
                 (begin
                   def-msg
                   (defrules rule ()
                     ((_ where args ...)
                      (abort!
                       (__raise-with-context
                        klass::t msg-ref (exception-context where) 'where item ...)))))))
             (syntax/loc stx
               (begin
                 def-msg
                 (defrules rule ()
                   ((_ where args ...)
                    (abort!
                     (__raise-with-context-list
                      klass::t msg-ref (exception-context where) 'where irritants))))))))
         (syntax/loc stx
           (defrules rule ()
             ((_ where args ...)
              (abort!
               (raise
                (Klass message
                       where: (exception-context where)
                       irritants: (cons 'where irritants))))))))))))

(defrules raise-io-error ()
  ((_ where message irritants ...)
   (abort! (__raise-io-error (exception-context where) 'where message irritants ...))))

(defrules raise-premature-end-of-input ()
  ((_ where irritants ...)
   (abort! (__raise-premature-end-of-input (exception-context where) 'where irritants ...))))

(defrules raise-io-closed ()
  ((_ where message irritants ...)
   (abort! (__raise-io-closed (exception-context where) 'where message irritants ...))))

(defrules raise-timeout ()
  ((_ where message irritants ...)
   (abort! (__raise-timeout (exception-context where) 'where message irritants ...))))

(defrules raise-context-error ()
  ((_ where message irritants ...)
   (abort! (__raise-context-error (exception-context where) 'where message irritants ...))))

(defrules raise-unsupported-method ()
  ((_ where method irritants ...)
   (abort! (__raise-unsupported-method (exception-context where) 'where 'method irritants ...))))

(defrules raise-contract-violation ()
  ((_ where contract irritants ...)
   (abort! (__raise-contract-violation/ctx (exception-context where) 'where 'contract irritants ...))))

(defrules raise-bad-argument ()
  ((_ where expectation irritants ...)
   (abort! (__raise-bad-argument (exception-context where) 'where expectation irritants ...))))

(defrules raise-unbound-key ()
  ((_ where irritants ...)
   (abort! (__raise-unbound-key (exception-context where) 'where irritants ...))))

(defrules raise-arithmetic-overflow ()
  ((_ where irritants ...)
   (abort! (__raise-arithmetic-overflow (exception-context where) 'where irritants ...))))

;; it's a bug
(deferror-class BUG () is-it-bug?)

(def (__raise-bug ctx where-sym message . irritants)
  (__do-raise-with-context BUG::t (string-append "BUG: " message) ctx (cons where-sym irritants)))

(defrules raise-bug ()
  ((_ where message irritants ...)
   (abort! (__raise-bug (exception-context where) 'where message irritants ...))))

;; it's not implemented yet
(deferror-class TODO () is-it-todo?)

(def (__raise-todo ctx where-sym . irritants)
  (__do-raise-with-context TODO::t (string-append "TODO: " (symbol->string where-sym)) ctx (cons where-sym irritants)))

(defrules raise-todo ()
  ((_ where irritants ...)
   (abort! (__raise-todo (exception-context where) 'where irritants ...))))

;; runtime exceptions
(defrules export-runtime-exceptions ()
  ((_ (symbol ...) ...)
   (begin (export symbol ...) ...)))

(export-runtime-exceptions
  (abandoned-mutex-exception?)

  (cfun-conversion-exception?
   cfun-conversion-exception-arguments
   cfun-conversion-exception-code
   cfun-conversion-exception-message
   cfun-conversion-exception-procedure)

  (datum-parsing-exception?
   datum-parsing-exception-kind
   datum-parsing-exception-parameters
   datum-parsing-exception-readenv)

  (deadlock-exception?)

  (divide-by-zero-exception?
   divide-by-zero-exception-arguments
   divide-by-zero-exception-procedure)

  (error-exception?
   error-exception-message
   error-exception-parameters)

  (expression-parsing-exception?
   expression-parsing-exception-kind
   expression-parsing-exception-parameters
   expression-parsing-exception-source)

  (file-exists-exception?
   file-exists-exception-arguments
   file-exists-exception-procedure)

  (fixnum-overflow-exception?
   fixnum-overflow-exception-arguments
   fixnum-overflow-exception-procedure)

  (heap-overflow-exception?)

  (inactive-thread-exception?
   inactive-thread-exception-arguments
   inactive-thread-exception-procedure)

  (initialized-thread-exception?
   initialized-thread-exception-arguments
   initialized-thread-exception-procedure)

  (invalid-hash-number-exception?
   invalid-hash-number-exception-arguments
   invalid-hash-number-exception-procedure)

  (invalid-utf8-encoding-exception?
   invalid-utf8-encoding-exception-arguments
   invalid-utf8-encoding-exception-procedure)

  (join-timeout-exception?
   join-timeout-exception-arguments
   join-timeout-exception-procedure)

  (keyword-expected-exception?
   keyword-expected-exception-arguments
   keyword-expected-exception-procedure)

  (length-mismatch-exception?
   length-mismatch-exception-arg-id
   length-mismatch-exception-arguments
   length-mismatch-exception-procedure)

  (mailbox-receive-timeout-exception?
   mailbox-receive-timeout-exception-arguments
   mailbox-receive-timeout-exception-procedure)

  (module-not-found-exception?
   module-not-found-exception-arguments
   module-not-found-exception-procedure)

  (multiple-c-return-exception?)

  (no-such-file-or-directory-exception?
   no-such-file-or-directory-exception-arguments
   no-such-file-or-directory-exception-procedure)

  (noncontinuable-exception?
   noncontinuable-exception-reason)

  (nonempty-input-port-character-buffer-exception?
   nonempty-input-port-character-buffer-exception-arguments
   nonempty-input-port-character-buffer-exception-procedure)

  (nonprocedure-operator-exception?
   nonprocedure-operator-exception-arguments
   nonprocedure-operator-exception-code
   nonprocedure-operator-exception-operator
   nonprocedure-operator-exception-rte)

  (not-in-compilation-context-exception?
   not-in-compilation-context-exception-arguments
   not-in-compilation-context-exception-procedure)

  (number-of-arguments-limit-exception?
   number-of-arguments-limit-exception-arguments
   number-of-arguments-limit-exception-procedure)

  (os-exception?
   os-exception-arguments
   os-exception-code
   os-exception-message
   os-exception-procedure)

  (permission-denied-exception?
   permission-denied-exception-arguments
   permission-denied-exception-procedure)

  (range-exception?
   range-exception-arg-id
   range-exception-arguments
   range-exception-procedure)

  (rpc-remote-error-exception?
   rpc-remote-error-exception-arguments
   rpc-remote-error-exception-message
   rpc-remote-error-exception-procedure)

  (scheduler-exception?
   scheduler-exception-reason)

  (sfun-conversion-exception?
   sfun-conversion-exception-arguments
   sfun-conversion-exception-code
   sfun-conversion-exception-message
   sfun-conversion-exception-procedure)

  (stack-overflow-exception?)

  (started-thread-exception?
   started-thread-exception-arguments
   started-thread-exception-procedure)

  (terminated-thread-exception?
   terminated-thread-exception-arguments
   terminated-thread-exception-procedure)

  (type-exception?
   type-exception-arg-id
   type-exception-arguments
   type-exception-procedure
   type-exception-type-id)

  (unbound-global-exception?
   unbound-global-exception-code
   unbound-global-exception-rte
   unbound-global-exception-variable)

  (unbound-key-exception?
   unbound-key-exception-arguments
   unbound-key-exception-procedure)

  (unbound-os-environment-variable-exception?
   unbound-os-environment-variable-exception-arguments
   unbound-os-environment-variable-exception-procedure)

  (unbound-serial-number-exception?
   unbound-serial-number-exception-arguments
   unbound-serial-number-exception-procedure)

  (uncaught-exception?
   uncaught-exception-arguments
   uncaught-exception-procedure
   uncaught-exception-reason)

  (uninitialized-thread-exception?
   uninitialized-thread-exception-arguments
   uninitialized-thread-exception-procedure)

  (unknown-keyword-argument-exception?
   unknown-keyword-argument-exception-arguments
   unknown-keyword-argument-exception-procedure)

  (unterminated-process-exception?
   unterminated-process-exception-arguments
   unterminated-process-exception-procedure)

  (wrong-number-of-arguments-exception?
   wrong-number-of-arguments-exception-arguments
   wrong-number-of-arguments-exception-procedure)

  (wrong-number-of-values-exception?
   wrong-number-of-values-exception-code
   wrong-number-of-values-exception-rte
   wrong-number-of-values-exception-vals)

  (wrong-processor-c-return-exception?))

(def exit-on-error? (make-parameter #t))

(def (exit-with-error e)
  (def port (current-error-port))
  (defrules ignore-errors () ((_ body ...) (with-catch void (lambda () body ...))))
  (ignore-errors (force-output port))
  (ignore-errors (display-build-manifest (build-manifest) port))
  (ignore-errors (newline port))
  (ignore-errors (display-exception e port))
  ;; If the stack trace was printed, making the message out of reach of the user,
  ;; then redundantly print the error message at the bottom without the stack trace.
  (ignore-errors
   (when (and (dump-stack-trace?) (StackTrace? e))
     (parameterize ((dump-stack-trace? #f))
       (display-exception e port))))
  (ignore-errors (force-output port))
  (exit 2))

(def (call-with-exit-on-error thunk)
  (with-catch
    (lambda (e)
      (if (exit-on-error?)
        (exit-with-error e)
        (raise e)))
    thunk))

(defrules with-exit-on-error ()
  ((_ body ...) (call-with-exit-on-error (lambda () body ...))))

(defrules ignore-errors (=>)
  ((_ => value expr rest ...)
   (with-catch (lambda (e) value) (lambda () expr rest ...)))
  ((_ expr rest ...)
   (ignore-errors => #!void expr rest ...)))

(defrules report-errors (=>)
  ((_ => value expr rest ...)
   (with-catch
    (lambda (e)
      (display-exception e (current-error-port))
      value)
    (lambda () expr rest ...)))
  ((_ expr rest ...)
   (report-errors => #!void expr rest ...)))

(def (exception->string e)
  => :string
  (call-with-output-string "" (cut display-exception e <>)))

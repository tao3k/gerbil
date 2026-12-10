;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil exceptions
prelude: "../core"
package: gerbil/runtime
namespace: #f

(import "gambit" "util" "table" "mop")
(export #t)

;;; Exception classes
;; Exceptions base class for all exceptional conditions
(defclass Exception ())

;; Mixin for getting stack traces
(defclass StackTrace (continuation)
  transparent: #t)

;; Error base class
(defclass (Error StackTrace Exception) (message irritants where)
  constructor: :init!
  transparent: #t)

(defclass (ContractViolation Error) ())

;;; Runtime Errors -- wrapped gambit emitted exceptions
(defclass (RuntimeException StackTrace Exception) (exception)
  transparent: #t)

;;; exception control
(def (gerbil-exception-handler-hook exn continue)
  (let (exn (wrap-runtime-exception exn))
    (##repl-exception-handler-hook exn continue)))

(##primordial-exception-handler-hook-set! gerbil-exception-handler-hook)

(def (raise exn)
  (when (StackTrace? exn)
    (unless (&StackTrace-continuation exn)
      (##continuation-capture
       (lambda (cont)
         (unchecked-slot-set! exn 'continuation cont)))))
  (##raise exn))

(def (error message . irritants)
  (raise
   (Error message irritants: irritants)))


(def (__raise-contract-violation-error message context: (ctx #f) contract: (contract-expr #f) value: (value #f))
  (raise
   (ContractViolation message
                      where: ctx
                      irritants: [contract: contract-expr value: value])))

(def (__raise-contract-violation-impl ctx contract-expr value)
  (raise
   (ContractViolation "contract violation"
                      where: ctx
                      irritants: [contract: contract-expr value: value])))

(set! raise-contract-violation-error __raise-contract-violation-error)
(set! __raise-contract-violation __raise-contract-violation-impl)

;; Shared immutable closure factory for typed defclass/defstruct checked slot
;; mutators with resolved class-type-info? value contracts.
(def (__make-class-slot-checked-mutator klass slot obj-contract usetf val-pred nullable? val-contract ctx)
  (unless (class-type? klass)
    (error "expected class type" klass))
  (unless (symbol? slot)
    (error "expected slot symbol" slot))
  (unless (procedure? usetf)
    (error "expected unchecked mutator procedure" usetf))
  (unless (or (not val-pred) (procedure? val-pred))
    (error "expected predicate procedure or #f" val-pred))
  (unless (boolean? nullable?)
    (error "expected boolean nullable flag" nullable?))
  (let (field (symbolic-table-ref (&class-type-slot-table klass) slot #f))
    (unless field
      (abort! (error "unknown slot" class: klass slot: slot)))
    (defrules make-mutator ()
      ((_ check-obj write-slot!)
       (cond
        ((not val-pred)
         (lambda (obj val)
           (if (check-obj obj)
             (begin (write-slot! obj val) (void))
             (begin (__raise-contract-violation ctx obj-contract obj) (void)))))
        (nullable?
         (lambda (obj val)
           (if (check-obj obj)
             (if (or (not val) (val-pred val))
               (begin (write-slot! obj val) (void))
               (begin (__raise-contract-violation ctx val-contract val) (void)))
             (begin (__raise-contract-violation ctx obj-contract obj) (void)))))
        (else
         (lambda (obj val)
           (if (check-obj obj)
             (if (val-pred val)
               (begin (write-slot! obj val) (void))
               (begin (__raise-contract-violation ctx val-contract val) (void)))
             (begin (__raise-contract-violation ctx obj-contract obj) (void))))))))
    (cond
     ((class-type-final? klass)
      (let (type-id (&class-type-id klass))
        (make-mutator
         (lambda (o) (let () (declare (not safe)) (##structure-direct-instance-of? o type-id)))
         (lambda (o v) (let () (declare (not safe)) (##unchecked-structure-set! o v field #f #f))))))
     ((class-type-struct? klass)
      (let (type-id (&class-type-id klass))
        (make-mutator
         (lambda (o) (let () (declare (not safe)) (##structure-instance-of? o type-id)))
         (lambda (o v) (let () (declare (not safe)) (##unchecked-structure-set! o v field #f #f))))))
     (else
      (make-mutator
       (lambda (o) (class-instance? klass o))
       (lambda (o v) (usetf o v)))))))

;; Shared immutable closure factory for plain positional typed defstruct
;; constructors (no defaults, custom constructor method, or metaclass).
;; `specs` is a flat vector of 3*N entries: (pred-or-#f nullable? contract-expr).
(def (__make-struct-checked-constructor klass ctx specs)
  (unless (and (class-type? klass) (class-type-struct? klass))
    (error "expected struct class type" klass))
  (unless (vector? specs)
    (error "expected contract specifications vector" specs))
  (let ((nfields (class-type-field-count klass))
        (len (vector-length specs)))
    (unless (fx= len (fx* nfields 3))
      (error "struct constructor contract specification length mismatch"
             class: klass fields: nfields length: len))
    (let lp ((i 0))
      (when (fx< i len)
        (let ((pred (vector-ref specs i))
              (nul  (vector-ref specs (fx+ i 1))))
          (unless (or (not pred) (procedure? pred))
            (error "expected slot contract predicate or #f" class: klass slot-index: (fxquotient i 3) value: pred))
          (unless (boolean? nul)
            (error "expected boolean nullable flag" class: klass slot-index: (fxquotient i 3) value: nul))
          (lp (fx+ i 3)))))
    (defrules check-arg! ()
      ((_ idx val)
       (let* ((base (let () (declare (not safe)) (##fx* idx 3)))
              (pred (let () (declare (not safe)) (##vector-ref specs base))))
         (when pred
           (let (nul (let () (declare (not safe)) (##vector-ref specs (##fx+ base 1))))
             (unless (or (and nul (not val)) (pred val))
               (begin
                 (__raise-contract-violation
                  ctx
                  (let () (declare (not safe)) (##vector-ref specs (##fx+ base 2)))
                  val)
                 (void))))))))
    (case nfields
      ((0) (lambda () (##structure klass)))
      ((1) (lambda (a0)
             (check-arg! 0 a0)
             (##structure klass a0)))
      ((2) (lambda (a0 a1)
             (check-arg! 0 a0) (check-arg! 1 a1)
             (##structure klass a0 a1)))
      ((3) (lambda (a0 a1 a2)
             (check-arg! 0 a0) (check-arg! 1 a1) (check-arg! 2 a2)
             (##structure klass a0 a1 a2)))
      ((4) (lambda (a0 a1 a2 a3)
             (check-arg! 0 a0) (check-arg! 1 a1) (check-arg! 2 a2) (check-arg! 3 a3)
             (##structure klass a0 a1 a2 a3)))
      ((5) (lambda (a0 a1 a2 a3 a4)
             (check-arg! 0 a0) (check-arg! 1 a1) (check-arg! 2 a2) (check-arg! 3 a3)
             (check-arg! 4 a4)
             (##structure klass a0 a1 a2 a3 a4)))
      ((6) (lambda (a0 a1 a2 a3 a4 a5)
             (check-arg! 0 a0) (check-arg! 1 a1) (check-arg! 2 a2) (check-arg! 3 a3)
             (check-arg! 4 a4) (check-arg! 5 a5)
             (##structure klass a0 a1 a2 a3 a4 a5)))
      ((7) (lambda (a0 a1 a2 a3 a4 a5 a6)
             (check-arg! 0 a0) (check-arg! 1 a1) (check-arg! 2 a2) (check-arg! 3 a3)
             (check-arg! 4 a4) (check-arg! 5 a5) (check-arg! 6 a6)
             (##structure klass a0 a1 a2 a3 a4 a5 a6)))
      ((8) (lambda (a0 a1 a2 a3 a4 a5 a6 a7)
             (check-arg! 0 a0) (check-arg! 1 a1) (check-arg! 2 a2) (check-arg! 3 a3)
             (check-arg! 4 a4) (check-arg! 5 a5) (check-arg! 6 a6) (check-arg! 7 a7)
             (##structure klass a0 a1 a2 a3 a4 a5 a6 a7)))
      (else
       (letrec ((ctor
                 (lambda args
                   (let lp ((rest args) (i 0))
                     (cond
                      ((null? rest)
                       (unless (let () (declare (not safe)) (##fx= i nfields))
                         (##raise-wrong-number-of-arguments-exception ctor args))
                       (##apply ##structure (cons klass args)))
                      ((let () (declare (not safe)) (##fx>= i nfields))
                       (##raise-wrong-number-of-arguments-exception ctor args))
                      (else
                       (check-arg! i (let () (declare (not safe)) (##car rest)))
                       (lp (let () (declare (not safe)) (##cdr rest))
                           (let () (declare (not safe)) (##fx+ i 1)))))))))
         ctor)))))

(def contract-violation-error? ContractViolation?)

(def (with-exception-handler (handler : :procedure) (thunk : :procedure))
  (##with-exception-handler
   (lambda (exn)
     (let (exn (wrap-runtime-exception exn))
       (handler exn)))
   thunk))

(def (with-catch (handler : :procedure) (thunk : :procedure))
  (##continuation-capture
   (lambda (cont)
     (with-exception-handler
      (lambda (exn) (##continuation-graft cont handler exn))
      thunk))))

;; redefine this to avoid clown shoes
(def with-exception-catcher with-catch)

(def __wrapping-runtime-exception? (make-parameter #f))

(def (wrap-runtime-exception exn)
  (cond
   ((or (heap-overflow-exception? exn)   ; out of memory, don't allocate
        (stack-overflow-exception? exn)  ; not safe to do much
        (__wrapping-runtime-exception?)) ; prevent recursive exception wrapping under SMP
    exn)
   (else
    (##parameterize1
     __wrapping-runtime-exception? #t
     (lambda ()
       (cond
        ((Exception? exn)                ; already has it if we want it
         exn)
        ((macro-exception? exn)          ; runtime emitted exception
         (let (rte (RuntimeException exception: exn))
           (##continuation-capture
            (lambda (cont)
              (unchecked-slot-set! rte 'continuation (##continuation-next cont))))
           rte))
        (else
         exn)))))))

;; compatibility shims for existing code
(def exception? Exception?)
(def error? Error?)

(def (error-object? obj)
  (or (Error? obj)
      (error-exception? obj)))

(def (error-message obj)
  (cond
   ((slot-ref obj 'message false))
   ((error-exception? obj)
    (error-exception-message obj))
   (else #f)))

(def (error-irritants obj)
  (cond
   ((Error? obj)
    (&Error-irritants obj))
   ((error-exception? obj)
    (error-exception-parameters obj))
   (else #f)))

(def (error-trace obj)
  (and (Error? obj)
       (&Error-where obj)))

;; exception display
(def (display-exception e (port (current-error-port)))
  (cond
   ((method-ref e 'display-exception)
    => (lambda (f) (f e port)))
   (else
    (##default-display-exception e port))))

(##display-exception-hook-set! display-exception)

;; method implementations
(defmethod {:init! Error}
  (lambda (self message . rest)
    (let (message
          (if (string? message)
            message
            (call-with-output-string "" (cut display message <>))))
      (set! self.message message)
      (apply class-instance-init! self rest))))

(defmethod {:init! ContractViolation}
  Error:::init!)

(def dump-stack-trace? (make-parameter #f))

(defmethod {display-exception Error}
  (lambda (self port)
    (let ((tmp-port (open-output-string))
          (display-error-newline
           (> (output-port-column port) 0)))
      (fix-port-width! tmp-port)
      (parameterize ((current-output-port tmp-port))
        (when display-error-newline ; avoid clown shoes at the repl prompt
          (newline))
        (display "*** ERROR IN ")
        (cond
         (self.where => display)
         (else (display "?")))
        (display* " [" (##type-name (object-class self)) "]: ")
        (displayln self.message)
        (let (irritants self.irritants)
          (unless (null? irritants)
            (display "--- irritants: ")
            (for-each
              (lambda (obj)
                (if (u8vector? obj)
                  (write ['<u8vector> (u8vector-length obj)])
                  (write obj))
                (write-char #\space))
              irritants)
            (newline)))
        (when (dump-stack-trace?)
          (alet (cont self.continuation)
            (displayln "--- continuation backtrace:")
            (display-continuation-backtrace cont))))
      (##write-string (get-output-string tmp-port) port)))
  rebind: #t)

(defmethod {display-exception RuntimeException}
  (lambda (self port)
    (let (tmp-port (open-output-string))
      (fix-port-width! tmp-port)
      (##default-display-exception self.exception tmp-port)
      (when (dump-stack-trace?)
        (alet (cont self.continuation)
          (display "--- continuation backtrace:" tmp-port)
          (newline tmp-port)
          (display-continuation-backtrace cont tmp-port)))
      (##write-string (get-output-string tmp-port) port))))

;;;; Hack to workaround stack trace line truncation issues with port widths
(def (fix-port-width! port)
  (when (macro-character-port? port)
    (let (old-width (macro-character-port-output-width port))
      (macro-character-port-output-width-set! port (lambda (port) 512))
      old-width)))

(def (reset-port-width! port old-width)
  (when (macro-character-port? port)
    (macro-character-port-output-width-set! port old-width)))

;; hook for expander
(def (datum-parsing-exception-filepos e)
  (macro-readenv-filepos (datum-parsing-exception-readenv e)))

;;; Runtime Exceptions
(defsyntax (defruntime-exception stx)
  (syntax-case stx ()
    ((_ (is? getf ...))
     (with-syntax ((macro-is? (stx-identifier #'is? "macro-" #'is?))
                   ((macro-getf ...)
                    (map (lambda (f) (stx-identifier f "macro-" f))
                         #'(getf ...))))
       #'(begin
           (extern macro-is? macro-getf ...)
           (def (is? exn)
             (if (RuntimeException? exn)
               (let (e (&RuntimeException-exception exn))
                 (macro-is? e))
               (macro-is? exn)))
           (def (getf exn)
             (if (RuntimeException? exn)
               (let (e (&RuntimeException-exception exn))
                 (if (macro-is? e)
                   (macro-getf e)
                   (error "not an instance" 'is? ['getf e])))
               (if (macro-is? exn)
                 (macro-getf exn)
                 (error "not an instance" 'is? ['getf exn]))))
           ...)))))

(defrules defruntime-exceptions ()
  ((_ defexn ...)
   (begin
     (defruntime-exception defexn)
     ...)))

(defruntime-exceptions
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

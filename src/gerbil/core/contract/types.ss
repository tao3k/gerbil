;;; -*- Gerbil -*-
;;; © vyzo
;;; gerbil core prelude: contract type info, references, casts, and type environment
;;;
prelude: :<root>
package: gerbil/core/contract

(import "../module-sugar" (phi: +1 "../module-sugar"))
(import "../runtime"
        "../sugar"
        (except-in "../mop" @method)
        "../match"
        "../more-sugar"
        (phi: +1
              "../runtime"
              "../sugar"
              (except-in "../mop" @method)
              "../match"
              "../more-sugar"
              "../expander"
              "../macro-object"
              "../more-syntax-sugar")
        (phi: +2
              "../runtime"
              "../expander"))
(export #t
        (import: TypeReference TypeCast)
        (phi: +1 (import: InterfaceInfo TypeEnv)))

(module InterfaceInfo
  (import "../expander"
          "../mop"
          MOP-2 MOP-3)
  (export #t)
  (defclass (interface-info runtime-type-info)
    (namespace
     interface-mixin
     interface-methods
     interface-precedence-list
     interface-descriptor
     instance-constructor instance-try-constructor
     instance-predicate instance-satisfies-predicate
     implementation-methods
     unchecked-implementation-methods
     implementation-macros
     unchecked-implementation-macros))

  (defmethod {apply-macro-expander interface-info}
    (with-syntax ((cast (quote-syntax cast)))
      (lambda (self stx)
        (syntax-case stx ()
          ((_ obj)
           (with-syntax ((descriptor (interface-info-interface-descriptor self))
                         (klass      (!runtime-type-descriptor self)))
             #'(begin-annotation (@type klass)
                 (cast descriptor obj))))
          (_ (identifier? stx)
             (with-syntax ((descriptor (interface-info-interface-descriptor self)))
               #'descriptor))))))

  (def (interface-identifier->precedence-list id)
    (cons id (interface-info-interface-precedence-list (syntax-local-value id))))

  (def (interface-mixin->precedence-list lst)
    (let ((values linearized _)
          (c4-linearize [] lst
                        get-precedence-list: interface-identifier->precedence-list
                        struct: false
                        eq: free-identifier=?
                        get-name: stx-e))
      linearized))

  (def (interface-info-method-signature info method)
    (alet (sig (find (lambda (sig) (eq? method (car sig)))
                     (interface-info-interface-methods info)))
      (cdr sig)))

  (def (interface-info-method-offset info method)
    (let (methods (interface-info-interface-methods info))
     (let loop ((rest methods) (index 2))
       (match rest
         ([method-sig . rest]
          (if (eq? method (car method-sig))
            index
            (loop rest (fx+ index 1))))
         (else #f)))))

  (def (syntax-local-interface-info? stx (is? true))
    (and (identifier? stx)
         (alet (e (syntax-local-value stx false))
           (and (interface-info? e)
                (is? e))))))

(module TypeReference
  (import (phi: +1 InterfaceInfo))
  (export #t (phi: +1 #t))

  (defrules Maybe ())

  (begin-syntax
    (defclass type-reference (identifier))

    (def (type-identifier? id)
      (and (identifier? id)
           (alet (t (syntax-local-value id false))
             (or (class-type-info? t)
                 (interface-info? t)
                 (type-reference? t)))))

    (def (resolve-type stx id)
      (let loop ((cur id) (t (syntax-local-value id false)) (seen []))
        (cond
         ((class-type-info? t) t)
         ((interface-info? t) t)
         ((type-reference? t)
          (when (memq t seen)
            (raise-syntax-error #f "cyclic type reference" stx id cur))
          (let (next (type-reference-identifier t))
            (loop next (syntax-local-value next false) (cons t seen))))
         ((not t)
          (raise-syntax-error #f "unresolved type" stx id))
         (else
          (raise-syntax-error #f "unexpected type; expected class, interface or type reference" stx id t)))))

    (def (resolve-type->identifier stx id)
      (let loop ((cur id) (t (syntax-local-value id false)) (seen []))
        (cond
         ((class-type-info? t) cur)
         ((interface-info? t) cur)
         ((type-reference? t)
          (when (memq t seen)
            (raise-syntax-error #f "cyclic type reference" stx id cur))
          (let (next (type-reference-identifier t))
            (loop next (syntax-local-value next false) (cons t seen))))
         ((not t)
          (raise-syntax-error #f "unresolved type" stx id))
         (else
          (raise-syntax-error #f "unexpected type; expected class, interface or type reference" stx id t)))))

    (def (resolve-type->type-descriptor stx id)
      (let (t (resolve-type stx id))
        (cond
         ((class-type-info? t)
          (!class-type-descriptor t))
         ((interface-info? t)
          (!runtime-type-descriptor t))
         (else
          (raise-syntax-error #f "unexpected type; expected class, interface or type reference" stx id t)))))

    ;; Return expressions only: other type positions still require identifiers.
    (def (resolve-return-type stx type)
      (let loop ((type type) (maybe? #f))
        (syntax-case type (Maybe)
          ((Maybe base) (loop #'base #t))
          ((Maybe . _)
           (raise-syntax-error #f "invalid Maybe return type; expected (Maybe Type)" stx type))
          (id (identifier? #'id)
              (if (type-identifier? #'id)
                (values #'id maybe?)
                (raise-syntax-error #f "invalid return type; expected class, interface or type reference" stx type)))
          (_ (raise-syntax-error #f "invalid return type; expected type identifier or (Maybe Type)" stx type)))))

    (def (resolve-return-type->type-descriptor stx type)
      (let* (((values base maybe?) (resolve-return-type stx type))
             (descriptor (resolve-type->type-descriptor stx base)))
        (if maybe? ['nullable descriptor] descriptor))))

  (defrules deftype ()
    ((_ reference-id type-id)
     (and (identifier? #'reference-id)
          (identifier? #'type-id))
     (defsyntax reference-id
       (make-type-reference identifier: (quote-syntax type-id))))))

(module TypeCast
  (import TypeReference (phi: +1 InterfaceInfo))
  (export #t)

  ;; Internal return adapter. Maybe always checks/adapts nonfalse results,
  ;; including calls through unchecked interface dispatch wrappers.
  (defsyntax (return-contract stx)
    (syntax-case stx ()
      ((_ expr type checked?)
       (let ((values base maybe?) (resolve-return-type stx #'type))
         (with-syntax ((base base))
           (cond
            (maybe? #'(return-contract expr type))
            ((stx-e #'checked?) #'(: expr base))
            (else #'(:- expr base))))))
      ((_ expr type)
       (let ((values base maybe?) (resolve-return-type stx #'type))
         (if maybe?
           (let (meta (resolve-type stx base))
             (with-syntax ((base base)
                           (klass (resolve-type->type-descriptor stx base)))
               (if (and (class-type-info? meta) (eq? (!class-type-id meta) 'void))
                 (with-syntax ((predicate (!class-type-predicate meta)))
                   #'(begin-annotation (@type (nullable klass))
                       (let (val (begin-annotation (@type.return (nullable klass)) expr))
                         (if (or (not val) (predicate val))
                           val
                           (contract-violation! expr (predicate val) val)))))
                 #'(:? (begin-annotation (@type.return (nullable klass)) expr) base))))
           #'expr)))))

  ;; checked type cast
  (defsyntax (: stx)
    (syntax-case stx ()
      ((_ expr type)
       (identifier? #'type)
       (let (meta (resolve-type stx #'type))
         (cond
          ((class-type-info? meta)
           (with-syntax ((klass (!class-type-descriptor meta))
                         (predicate (!class-type-predicate meta)))
             (if (memq (!class-type-id meta)
                       ;; everything is t, void we don't need to check.
                       '(t void))
               #'(begin-annotation (@type klass) expr)
               #'(begin-annotation (@type klass)
                 (let (val expr)
                   (if (predicate val)
                     val
                     (contract-violation! expr (predicate val) val)))))))
          ((interface-info? meta)
           (with-syntax ((klass (!runtime-type-descriptor meta))
                         (cast-it (resolve-type->identifier stx #'type)))
             #'(begin-annotation (@type klass)
                 (cast-it expr))))
          (else
           (raise-syntax-error #f "not a class type or interface" stx #'type)))))
      ((_ expr runtime: type)
       (identifier? #'type)
       (let (meta (resolve-type stx #'type))
         (cond
          ((class-type-info? meta)
           (with-syntax ((klass (!class-type-descriptor meta))
                         (predicate (!class-type-predicate meta)))
             (if (memq (!class-type-id meta)
                       ;; everything is t, void we don't need to check.
                       '(t void))
               #'(begin-annotation (@type klass) expr)
               #'(begin-annotation (@type klass)
                   (let (val (begin-annotation (@type t::t) expr))
                     (if (predicate val)
                       val
                       (runtime-contract-violation! expr (predicate val) val)))))))
          ((interface-info? meta)
           (with-syntax ((klass (!runtime-type-descriptor meta))
                         (cast-it (resolve-type->identifier stx #'type)))
             #'(begin-annotation (@type klass)
                 (cast-it expr))))
          (else
           (raise-syntax-error #f "not a class type or interface" stx #'type)))))))

  ;; OrFalse type assertion; #f is allowed (the null pointer, oh boy)
  (defsyntax (:? stx)
    (syntax-case stx ()
      ((_ expr type)
       (identifier? #'type)
       (let (meta (resolve-type stx #'type))
         (cond
          ((class-type-info? meta)
           (with-syntax ((klass (!class-type-descriptor meta))
                         (predicate (!class-type-predicate meta)))
             (if (memq (!class-type-id meta)
                       ;; everything is t, void we don't need to check.
                       '(t void))
               #'(begin-annotation (@type (nullable klass)) expr)
               #'(begin-annotation (@type (nullable klass))
                   (let (val expr)
                     (if (or (not val) (predicate val))
                       val
                       (contract-violation! expr (predicate val) val)))))))
          ((interface-info? meta)
           (with-syntax ((klass (!runtime-type-descriptor meta))
                         (cast-it (resolve-type->identifier stx #'type)))
             #'(begin-annotation (@type (nullable klass))
                 (let (val expr)
                   (and val (cast-it val))))))
          (else
           (raise-syntax-error #f "not a class type or interface" stx #'type)))))))

  ;; type assertion (unchecked cast)
  (defsyntax (:- stx)
    (syntax-case stx ()
      ((_ expr type)
       (identifier? #'type)
       (with-syntax ((klass (resolve-type->type-descriptor stx #'type)))
         #'(begin-annotation (@type klass) expr)))))

  (defrules do-with-lock (:- :)
    ((_ lock :- type body rest ...)
     (:- (do-with-lock lock body rest ...)
         type))
    ((_ lock : type body rest ...)
     (: (do-with-lock lock body rest ...)
         type))
    ((_ lock body rest ...)
     (with-lock lock (lambda () body rest ...))))

    ;; predicate contract check
  (defrules :~ (:-)
    ((_ expr predicate)
     (let (val expr)
       (if (predicate val)
         val
         (contract-violation! expr predicate val))))
    ((_ expr predicate :- type)
     (:- (:~ expr predicate) type)))

  ;; uncasted interface, but checked interface method invocations
  (defrules ::- ())

  ;; default value
  (defrules := ())

  ;; nil checks
  (defrules check-nil! ()
    ((_ expr)
     (or expr (nil-dereference! expr))))

  (begin-syntax
    ;; Thread-safe cached `##display-locat` formatter for contract error sites:
    ;; eliminates repeated `##os-path-normalize-directory` / `getcwd()` syscalls
    ;; and transient string-port allocations while maintaining exact byte-for-byte
    ;; parity with `(call-with-output-string "" (cut ##display-locat locat #t <>))`
    ;; (`inv_CachedLocatByteParityWithDisplayLocat`).
    (def __contract-locat-primordial-cache (##vector #f #f #f #f #f))
    (def +contract-locat-shards+ 16)
    (def +contract-locat-shard-mask+ 15)
    (def __contract-locat-locks
      (let ((v (make-vector +contract-locat-shards+ #f)))
        (let lp ((i 0))
          (when (fx< i +contract-locat-shards+)
            (vector-set! v i (make-mutex 'contract/locat-cache))
            (lp (fx+ i 1))))
        v))
    (def __contract-locat-entries (make-vector +contract-locat-shards+ #f))

    (def (format-contract-locat-written-path path)
      (let ((hook ##repl-path-normalize-hook))
        (cond
         ((not hook)
          (let* ((rel ##repl-location-relative)
                 (origin ##repl-location-origin)
                 (cwd (if origin #f (current-directory))))
            (if (##eq? (##current-thread) ##primordial-thread)
              (let ((c __contract-locat-primordial-cache))
                (if (and (equal? path (##vector-ref c 0))
                         (eq? rel (##vector-ref c 1))
                         (equal? origin (##vector-ref c 2))
                         (equal? cwd (##vector-ref c 3)))
                  (##vector-ref c 4)
                  (let* ((norm (##repl-path-normalize path))
                         (written (call-with-output-string "" (cut ##write norm <>))))
                    (##vector-set! c 0 path)
                    (##vector-set! c 1 rel)
                    (##vector-set! c 2 origin)
                    (##vector-set! c 3 cwd)
                    (##vector-set! c 4 written)
                    written)))
              (let* ((shard (fxand (string-hash path) +contract-locat-shard-mask+))
                     (mx (vector-ref __contract-locat-locks shard))
                     (hit (with-lock mx
                            (lambda ()
                              (let ((e (vector-ref __contract-locat-entries shard)))
                                (and e
                                     (equal? path (##vector-ref e 0))
                                     (eq? rel (##vector-ref e 1))
                                     (equal? origin (##vector-ref e 2))
                                     (equal? cwd (##vector-ref e 3))
                                     (##vector-ref e 4)))))))
                (or hit
                    (let* ((norm (##repl-path-normalize path))
                           (written (call-with-output-string "" (cut ##write norm <>)))
                           (rec (##vector path rel origin cwd written)))
                      (with-lock mx
                        (lambda ()
                          (vector-set! __contract-locat-entries shard rec)))
                      written))))))
         ((eq? hook identity)
          (if (##eq? (##current-thread) ##primordial-thread)
            (let ((c __contract-locat-primordial-cache))
              (if (and (equal? path (##vector-ref c 0))
                       (eq? 'identity (##vector-ref c 1)))
                (##vector-ref c 4)
                (let ((written (call-with-output-string "" (cut ##write path <>))))
                  (##vector-set! c 0 path)
                  (##vector-set! c 1 'identity)
                  (##vector-set! c 2 #f)
                  (##vector-set! c 3 #f)
                  (##vector-set! c 4 written)
                  written)))
            (call-with-output-string "" (cut ##write path <>))))
         (else #f))))

    (def (format-contract-locat locat)
      (if (and (##locat? locat)
               (eq? ##pinpoint-locat-hook ##default-pinpoint-locat))
        (let* ((container (##locat-container locat))
               (path (##container->path container))
               (written (and (string? path)
                             (format-contract-locat-written-path path))))
          (if written
            (let* ((spos (##locat-start-position locat))
                   (sfp (##position->filepos spos))
                   (sl (number->string (fx+ (##filepos-line sfp) 1)))
                   (sc (number->string (fx+ (##filepos-col sfp) 1)))
                   (epos (##locat-end-position locat)))
              (if epos
                (let* ((efp (##position->filepos epos))
                       (el (number->string (fx+ (##filepos-line efp) 1)))
                       (ec (number->string (fx+ (##filepos-col efp) 1))))
                  (string-append written "@" sl "." sc "-" el "." ec))
                (string-append written "@" sl "." sc)))
            (call-with-output-string "" (cut ##display-locat locat #t <>))))
        (call-with-output-string "" (cut ##display-locat locat #t <>)))))

  (defsyntax (contract-violation! stx)
    (let ((e (syntax-e stx)))
      (if (pair? e)
        (let* ((macro (car e))
               (r1 (syntax-e (cdr e))))
          (if (pair? r1)
            (let* ((ctx (car r1))
                   (r2 (syntax-e (cdr r1))))
              (if (pair? r2)
                (let* ((contract-expr (car r2))
                       (r3 (syntax-e (cdr r2))))
                  (if (and (pair? r3) (stx-null? (cdr r3)))
                    (let* ((val (car r3))
                           (src-ctx
                            (cond
                             ((or (stx-source ctx)
                                  (stx-source stx)
                                  (stx-source macro))
                              => format-contract-locat)
                             (else
                              (expander-context-id (core-context-top))))))
                      (list #'%#begin-annotation
                            (list #'@contract-violation src-ctx contract-expr val)
                            (list #'%#begin-annotation
                                  (list #'@abort)
                                  (list #'%#begin
                                        (list #'__raise-contract-violation
                                              (list #'%#quote src-ctx)
                                              (list #'%#quote contract-expr)
                                              val)
                                        #'(void)))))
                    (raise-syntax-error #f "Bad syntax" stx)))
                (raise-syntax-error #f "Bad syntax" stx)))
            (raise-syntax-error #f "Bad syntax" stx)))
        (raise-syntax-error #f "Bad syntax" stx))))

  (defsyntax (runtime-contract-violation! stx)
    (let ((e (syntax-e stx)))
      (if (pair? e)
        (let* ((macro (car e))
               (r1 (syntax-e (cdr e))))
          (if (pair? r1)
            (let* ((ctx (car r1))
                   (r2 (syntax-e (cdr r1))))
              (if (pair? r2)
                (let* ((contract-expr (car r2))
                       (r3 (syntax-e (cdr r2))))
                  (if (and (pair? r3) (stx-null? (cdr r3)))
                    (let* ((val (car r3))
                           (src-ctx
                            (cond
                             ((or (stx-source ctx)
                                  (stx-source stx)
                                  (stx-source macro))
                              => format-contract-locat)
                             (else
                              (expander-context-id (core-context-top))))))
                      (list #'%#begin-annotation
                            (list #'@abort)
                            (list #'%#begin
                                  (list #'__raise-contract-violation
                                        (list #'%#quote src-ctx)
                                        (list #'%#quote contract-expr)
                                        val)
                                  #'(void))))
                    (raise-syntax-error #f "Bad syntax" stx)))
                (raise-syntax-error #f "Bad syntax" stx)))
            (raise-syntax-error #f "Bad syntax" stx)))
        (raise-syntax-error #f "Bad syntax" stx))))

  (defsyntax (nil-dereference! stx)
    (let ((e (syntax-e stx)))
      (if (pair? e)
        (let* ((macro (car e))
               (r1 (syntax-e (cdr e))))
          (if (and (pair? r1) (stx-null? (cdr r1)))
            (let* ((expr (car r1))
                   (src-ctx
                    (cond
                     ((or (stx-source expr)
                          (stx-source stx)
                          (stx-source macro))
                      => format-contract-locat)
                     (else
                      (expander-context-id (core-context-top))))))
              (list #'%#begin-annotation
                    (list #'@abort)
                    (list #'%#begin
                          (list #'raise-contract-violation-error
                                (list #'%#quote "nil (#f) derefence")
                                #'context: (list #'%#quote src-ctx)
                                #'contract: (list #'%#quote (list #'check-nil! expr))
                                #'value: (list #'%#quote #f))
                          #'(void))))
            (raise-syntax-error #f "Bad syntax" stx)))
        (raise-syntax-error #f "Bad syntax" stx))))

  (defrule (abort! expr)
    (begin-annotation (@abort)
      (begin
        expr
        ;; abort means the exception is not continuable
        ;; create a frame for the stack trace
        (void)))))

(module TypeEnv
  (import "../expander")
  (export #t)
  (defstruct type-env (var type checked? nullable? super)
    final: #t)

  (def (current-type-env)
    (syntax-local-value (syntax-local-introduce '@@type) false))

  (def (type-env-lookup var)
    (let loop ((te (current-type-env)))
      (cond
       ((not te) #f)
       ((free-identifier=? var (type-env-var te)) te)
       (else (loop (type-env-super te)))))))


(import TypeReference TypeCast
        (phi: +1 InterfaceInfo TypeEnv))

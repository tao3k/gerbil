;;; -*- Gerbil -*-
;;; © vyzo
;;; gerbil core prelude: interface definition and dispatch macros
;;;
prelude: :<root>
package: gerbil/core/contract

(import "../module-sugar" (phi: +1 "../module-sugar"))
(import "../runtime"
        "../sugar"
        (except-in "../mop" @method)
        "../match"
        "../more-sugar"
        "types"
        "using"
        "class-meta"
        "signature"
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
        (import: Interface))

(module Interface
  (import TypeCast TypeReference Using Signature
          (phi: +1 InterfaceInfo TypeEnv ClassMeta))
  (export #t (import: Signature) (phi: +1 #t))

  (defsyntax (interface stx)
    (def (fold-methods mixin specs)
      (let* ((methods (fold-specs specs))
             (methods (fold-mixins mixin methods)))
        ;; processinng:
        ;; - verify method compatibility
        ;; - remove duplicates from mixins
        ;; - sort lexicographically
        (let lp ((rest methods) (methods []))
          (match rest
            ([method . rest]
             (cond
              ((find (lambda (other) (stx-eq? (stx-car method) (stx-car other))) rest)
               => (lambda (duplicate)
                    (if (compatible-signatures? duplicate method)
                      (lp rest methods)
                      (raise-syntax-error #f "invalid interface specification; incompatible method signatures" stx method duplicate))))
              (else
               (lp rest (cons method methods)))))
            (else
             (list-sort (lambda (x y) (symbol<? (stx-car x) (stx-car y)))
                        methods))))))

    (def (fold-mixins mixin methods)
      (foldl
        (lambda (mixin methods)
          (cond
           ((syntax-local-value mixin false)
            => (lambda (info)
                 (if (interface-info? info)
                   (foldl cons methods (map syntax-local-introduce (interface-info-interface-methods info)))
                   (raise-syntax-error #f "invalid mixin; not an interface type" stx mixin info))))
           (else
            (raise-syntax-error #f "invalid mixin; unknown type" stx mixin))))
        methods mixin))

    (def (fold-specs specs)
      (let loop ((rest specs) (methods []))
        (syntax-case rest (=>)
          (((id . args) => return-type . rest)
           (identifier? #'id)
           (begin
             (check-signature! stx #'args #'return-type)
             (loop #'rest (cons [#'id #'args #'return-type] methods))))
          (((id . args) . rest)
           (identifier? #'id)
           (begin
             (check-signature! stx #'args #f)
             (loop #'rest (cons [#'id #'args (core-quote-syntax ':t)] methods))))
          (() methods)
          (bad (raise-syntax-error #f "invalid interface specification" stx #'bad)))))

    (def (make-method-defs Interface)
      (lambda (method)
        (let (signature (stx-car (stx-cdr method)))
          (with-syntax ((Interface Interface)
                        (method method)
                        (method-name (stx-car method)))
            (syntax/loc stx
              (definterface-method Interface method))))))

    (def (make-interface-namespace name)
      (if (module-context? (current-expander-context))
        (cond
         ((module-context-ns (current-expander-context))
          => (lambda (ns) (make-symbol ns "::" name)))
         (else name))
        (make-symbol (gensym name))))

    (def (make-method-name-spec method-name namespace mixin)
      (let loop ((rest mixin) (result [(make-symbol namespace "::" method-name)]))
        (match rest
          ([info . rest]
           (if (find (lambda (ms) (eq? method-name (car ms)))
                     (interface-info-interface-methods info))
             (loop rest
                   (cons (make-symbol (interface-info-namespace info) "::" method-name)
                         result))
             (loop rest result)))
          (else
           (reverse! (cons method-name result))))))

    (syntax-case stx ()
      ((_ hd spec ...)
       (or (identifier? #'hd)
           (identifier-list? #'hd))
       (with-syntax* ((name (if (identifier? #'hd) #'hd (stx-car #'hd)))
                      (namespace (make-interface-namespace (stx-e #'name)))
                      (klass (stx-identifier #'name #'name "::t"))
                      (klass-quoted (core-quote-syntax #'klass))
                      (klass-type-id (make-class-type-id #'name))
                      (descriptor (stx-identifier #'name #'name "::interface"))
                      (make (stx-identifier #'name "make-" #'name))
                      (try-make (stx-identifier #'name "try-" #'name))
                      (predicate (stx-identifier #'name #'name "?"))
                      (instance-predicate (stx-identifier #'name "is-" #'name "?"))
                      ((mixin ...)
                       (if (identifier? #'hd) [] (syntax->list (stx-cdr #'hd))))
                      ((method ...)
                       (fold-methods #'(mixin ...) #'(spec ...)))
                      ((method-name ...)
                       (map stx-car #'(method ...)))
                      ((mixin-precedence-list ...)
                       (interface-mixin->precedence-list #'(mixin ...)))
                      ((values linearized-mixins)
                       (map syntax-local-value #'(mixin-precedence-list ...)))
                      ((method-name-spec ...)
                       (map (cut make-method-name-spec <> (stx-e #'namespace) linearized-mixins)
                            (map stx-e #'(method-name ...))))
                      ((method-signature ...)
                       (map stx-cdr #'(method ...)))
                      ((method-impl-name ...)
                       (map (lambda (method-name)
                              (stx-identifier #'name "::" #'name "-" method-name))
                            #'(method-name ...)))
                      ((unchecked-method-impl-name ...)
                       (map (lambda (method-name)
                              (stx-identifier #'name "__" #'name "-" method-name))
                            #'(method-name ...)))
                      ((macro-impl-name ...)
                       (map (lambda (method-name)
                              (stx-identifier #'name #'name "-" method-name))
                            #'(method-name ...)))
                      ((unchecked-macro-impl-name ...)
                       (map (lambda (method-name)
                              (stx-identifier #'name "&" #'name "-" method-name))
                            #'(method-name ...)))
                      ((defmethod-impl ...)
                       (map (make-method-defs #'name)
                            #'(method ...)))
                      (defdescriptor
                        #'(def descriptor
                            (begin-annotation (@interface klass-quoted (method-name ...))
                              (make-interface-descriptor klass '(method-name-spec ...))))) ; constructor (none)
                      (defklass
                        #'(def klass
                            (begin-annotation (@mop.class klass-type-id
                                                          (interface-instance::t)
                                                          (method-name ...)
                                                          #f #t #t #f)
                              (make-class-type 'klass-type-id ; type id
                                               'name          ; name
                                               [interface-instance::t] ; super
                                               '(method-name ...) ; direct slots
                                               '((final: . #t) (struct: . #t)) ; plist
                                               #f))))
                      (putdesc
                       #'(class-type-properties-put! klass interface-descriptor: descriptor))
                      (defmake
                        #'(def (make obj)
                            (begin-annotation (@type.signature return: klass-quoted
                                                               effect: (cast)
                                                               arguments: (t::t))
                              (cast descriptor obj))))
                      (deftry-make
                        #'(def (try-make obj)
                            (begin-annotation (@type.signature return: (nullable klass-quoted)
                                                               effect: (cast)
                                                               arguments: (t::t))

                              (begin-annotation (@type (nullable klass-quoted))
                                (try-cast descriptor obj)))))
                      (defpred
                        #'(def predicate
                            (begin-annotation (@mop.predicate klass-quoted)
                              (lambda (obj)
                                (direct-instance? klass obj)))))
                      (defpred-instance
                        #'(def (instance-predicate obj)
                            (begin-annotation (@type.signature return: boolean::t
                                                               effect: (pure)
                                                               arguments: (t::t))
                              (and (satisfies? descriptor obj) #t))))
                      (definfo
                        #'(defsyntax name
                            (make-interface-info
                             name: 'name
                             type-descriptor: (quote-syntax klass)
                             id: 'klass-type-id
                             namespace: 'namespace
                             interface-mixin: [(quote-syntax mixin) ...]
                             interface-precedence-list: [(quote-syntax mixin-precedence-list) ...]
                             interface-methods: '(method ...)
                             interface-descriptor: (quote-syntax descriptor)
                             instance-constructor: (quote-syntax make)
                             instance-try-constructor: (quote-syntax try-make)
                             instance-predicate: (quote-syntax predicate)
                             instance-satisfies-predicate: (quote-syntax instance-predicate)
                             implementation-methods: [(quote-syntax method-impl-name) ...]
                             unchecked-implementation-methods: [(quote-syntax unchecked-method-impl-name) ...]
                             implementation-macros: [(quote-syntax macro-impl-name) ...]
                             unchecked-implementation-macros: [(quote-syntax unchecked-macro-impl-name) ...]))))
         #'(begin defklass defdescriptor putdesc defmake deftry-make defpred defpred-instance definfo
                  defmethod-impl ...)))))

  ;; syntax for defining interface (extension) methods
  (defsyntax (definterface-method stx)
    (def (make-unchecked-macro Interface unchecked-macro-name unchecked-method-name method signature return)
      (let (info (syntax-local-value Interface))
        (with-syntax ((Interface       Interface)
                      (unchecked-macro  unchecked-macro-name)
                      (unchecked-method unchecked-method-name)
                      (method           method)
                      (return           return)
                      ($self           (syntax-local-temp 'self))
                      (((in ...) tail) (signature-arguments-in-split signature))
                      ((out ...)       (signature-arguments-out signature)))
          (if (stx-null? #'tail)
            (syntax/loc stx
              (defdispatch-rule (unchecked-macro $self in ...)
                  lift: unchecked-method
                  (return-contract (interface-dispatch-method Interface method ($self out ...))
                    return #f)))
            (with-syntax (((out ... tail-out) #'(out ...)))
              (syntax/loc stx
                (defdispatch-rule (unchecked-macro $self in ... . tail)
                    lift: unchecked-method
                    (return-contract (interface-dispatch-method Interface method ($self out ... :: tail-out))
                      return #f))))))))

    (def (make-checked-macro Interface macro-name checked-method-name method signature return)
      (let (info   (syntax-local-value Interface))
        (with-syntax* ((Interface        Interface)
                       (macro            macro-name)
                       (method           method)
                       (checked-method   checked-method-name)
                       (return           return)
                       ($self            (syntax-local-temp 'self))
                       (((in ...) tail)  (signature-arguments-in-split signature))
                       ((out ...)        (signature-arguments-out signature))
                       (contract         (make-interface-method-contract stx #'$self #'Interface signature #t)))
          (if (stx-null? #'tail)
            (syntax/loc stx
              (defdispatch-rule (macro $self in ...)
                lift: checked-method
                (using contract
                  (if __DEBUG
                    (return-contract (interface-dispatch-method Interface method ($self out ...)) return #t)
                    (return-contract (interface-dispatch-method Interface method ($self out ...)) return #f)))))
            (with-syntax (((out ... tail-out) #'(out ...)))
              (syntax/loc stx
                (defdispatch-rule (macro $self in ... . tail)
                  lift: checked-method
                  (using contract
                    (if __DEBUG
                      (return-contract (interface-dispatch-method Interface method ($self out ... :: tail-out)) return #t)
                      (return-contract (interface-dispatch-method Interface method ($self out ... :: tail-out)) return #f))))))))))

    (def (make-unchecked-method-def Interface unchecked-method-name unchecked-macro-name method signature return)
      (with-syntax ((Interface Interface)
                    (unchecked-method unchecked-method-name)
                    (unchecked-macro  unchecked-macro-name)
                    (method           method)
                    (return           return)
                    (signature        signature)
                    ($self            (syntax-local-temp 'self))
                    (((in ...) tail)  (signature-arguments-in-split signature))
                    ((out ...)        (signature-arguments-out signature)))
        (if (stx-null? #'tail)
          (syntax/loc stx
            (define-values (unchecked-method)
              (lambda ($self in ...)
                (with-interface-unchecked-method-signature $self (Interface signature return)
                  (return-contract (interface-dispatch-method Interface method ($self out ...))
                    return #f)))
              macro: unchecked-macro))
          (with-syntax (((out ... tail-out) #'(out ...)))
            (syntax/loc stx
              (define-values (unchecked-method)
                (lambda ($self in ... . tail)
                  (with-interface-unchecked-method-signature $self (Interface signature return)
                    (return-contract (interface-dispatch-method Interface method ($self out ... :: tail-out))
                      return #f)))
                macro: unchecked-macro))))))

    (def (make-checked-method-def Interface checked-method-name checked-macro-name unchecked-method-name method signature return)
      (with-syntax ((Interface Interface)
                    (checked-method   checked-method-name)
                    (checked-macro    checked-macro-name)
                    (unchecked-method unchecked-method-name)
                    (method           method)
                    (signature        signature)
                    (return           return)
                    ($self            (syntax-local-temp 'self))
                    (((in ...) tail)  (signature-arguments-in-split signature))
                    ((out ...)        (signature-arguments-out signature)))
        (if (stx-null? #'tail)
          (syntax/loc stx
            (define-values (checked-method)
              (lambda ($self in ...)
                (with-interface-checked-method-signature $self (Interface signature return unchecked-method)
                  (if __DEBUG
                    (return-contract (interface-dispatch-method Interface method ($self out ...)) return #t)
                    (return-contract (interface-dispatch-method Interface method ($self out ...)) return #f))))
              macro: checked-macro))
          (with-syntax (((out ... tail-out) #'(out ...)))
            (syntax/loc stx
              (define-values (checked-method)
                (lambda ($self in ... . tail)
                  (with-interface-checked-method-signature $self (Interface signature return unchecked-method)
                    (if __DEBUG
                      (return-contract (interface-dispatch-method Interface method ($self out ... :: tail-out)) return #t)
                      (return-contract (interface-dispatch-method Interface method ($self out ... :: tail-out)) return #f))))
                macro: checked-macro))))))

      (syntax-case stx ()
        ((_ Interface (method signature return))
         (and (syntax-local-interface-info? #'Interface)
              (identifier? #'method))
         (let* ((info (syntax-local-value #'Interface))
                (interface-name (interface-info-name info))
                (method-name
                 (stx-identifier #'method interface-name "-" #'method))
                (checked-macro-name method-name)
                (unchecked-macro-name
                 (stx-identifier #'method "&"  method-name))
                (checked-method-name
                 (stx-identifier #'method "::" method-name))
                (unchecked-method-name
                 (stx-identifier #'method "__" method-name))
                (method (stx-e #'method)))
           (check-signature! stx #'signature #'return)
           (with-syntax ((defunchecked-macro
                           (make-unchecked-macro
                            #'Interface
                            unchecked-macro-name
                            unchecked-method-name
                            method
                            #'signature
                            #'return))
                         (defchecked-macro
                           (make-checked-macro
                            #'Interface
                            checked-macro-name
                            checked-method-name
                            method
                            #'signature
                            #'return))
                         (defunchecked-method
                           (make-unchecked-method-def
                            #'Interface
                            unchecked-method-name
                            unchecked-macro-name
                            method
                            #'signature
                            #'return))
                         (defchecked-method
                           (make-checked-method-def
                            #'Interface
                            checked-method-name
                            checked-macro-name
                            unchecked-method-name
                            method
                            #'signature
                            #'return)))
             #'(begin defunchecked-macro defchecked-macro
                      defunchecked-method defchecked-method))))))

  (defsyntax-case interface-dispatch-method ()
    ((_ Interface method (self arg ... :: rest))
     (and (syntax-local-interface-info? #'Interface)
          (identifier? #'method))
     (let* ((info (syntax-local-value #'Interface))
            (offset (or (interface-info-method-offset info (stx-e #'method))
                        (raise-syntax-error #f "unknown interface method"
                                            #'Interface #'method))))
       (with-syntax ((instance::t (!runtime-type-descriptor info))
                     (self-quoted (core-quote-syntax #'self))
                     ($object      (syntax-local-temp 'object))
                     ($method      (syntax-local-temp 'method))
                     (offset       offset))
         #'(begin-annotation (@interface-dispatch instance::t method self-quoted)
             (let ()
               (declare (not safe))
               (let (($object (##unchecked-structure-ref self 1 #f 'method))
                     ($method (##unchecked-structure-ref self offset #f 'method)))
                 (##apply $method $object arg ... rest)))))))
    ((_ Interface method (self arg ...))
     (and (syntax-local-interface-info? #'Interface)
          (identifier? #'method))
     (let* ((info (syntax-local-value #'Interface))
            (offset (or (interface-info-method-offset info (stx-e #'method))
                        (raise-syntax-error #f "unknown interface method"
                                            #'Interface #'method))))
       (with-syntax ((instance::t (!runtime-type-descriptor info))
                     (self-quoted (core-quote-syntax #'self))
                     ($object     (syntax-local-temp 'object))
                     ($method     (syntax-local-temp 'method))
                     (offset       offset))
         #'(begin-annotation (@interface-dispatch instance::t method self-quoted)
             (let ()
               (declare (not safe))
               (let (($object (##unchecked-structure-ref self 1 #f 'method))
                     ($method (##unchecked-structure-ref self offset #f 'method)))
                 ($method $object arg ...))))))))

  (begin-syntax
    ;; Shared closure factory for defdispatch-rule so typed functions, struct
    ;; constructors, and setters do not duplicate full syntax-case dispatch
    ;; templates per definition. Atomic promise publication keeps module load
    ;; O(1) and acquire-release safe across SMP threads.
    (def (make-dispatch-rule thunk)
      (let (cached (make-atomic-promise thunk))
        (lambda (stx)
          (cond
           ((stx-pair? stx)
            (let (args (stx-cdr stx))
              (if (stx-list? args)
                (let (spec (force cached))
                  (stx-wrap-source
                   (cons (##vector-ref spec 0)
                         (cons (list (##vector-ref spec 2) args)
                               (##vector-ref spec 3)))
                   (stx-source stx)))
                (raise-syntax-error #f "Bad syntax; invalid match target" stx))))
           ((identifier? stx)
            (##vector-ref (force cached) 1))
           (else
            (raise-syntax-error #f "Bad syntax; invalid match target" stx)))))))

  (defrule (defdispatch-rule (macro . in) lift: proc body rest ...)
    (defsyntax macro
      (make-dispatch-rule
       (lambda ()
         #'#(with-dispatch-arguments proc in (body rest ...))))))

  (defsyntax (with-dispatch-arguments stx)
    ;; Zero-`syntax-case` signature splitter for general optional/keyword/tail signatures.
    (def (explode sig)
      (let loop ((rest sig) (required []) (optional []) (keywords []))
        (let ((re (syntax-e rest)))
          (if (pair? re)
            (let ((hd (car re))
                  (tl (cdr re)))
              (cond
               ((stx-keyword? hd)
                (let ((tle (syntax-e tl)))
                  (if (pair? tle)
                    (let ((key (stx-e hd)))
                      (if (memq key keywords)
                        (raise-syntax-error #f "bad signature: duplicate keyword" stx key)
                        (loop (cdr tle) required optional (cons* (car tle) key keywords))))
                    (raise-syntax-error #f "bad signature: invalid tail" stx rest))))
               ((identifier? hd)
                (if (null? optional)
                  (loop tl (cons hd required) optional keywords)
                  (raise-syntax-error #f "bad signature: required argument after optionals" stx hd)))
               (else
                (let ((he (syntax-e hd)))
                  (if (and (pair? he)
                           (identifier? (car he))
                           (let ((h2 (syntax-e (cdr he))))
                             (and (pair? h2) (stx-null? (cdr h2)))))
                    (if (null? keywords)
                      (loop tl required (cons [(car he) (car (syntax-e (cdr he)))] optional) keywords)
                      (raise-syntax-error #f "bad signature: optional after keyword" stx (car he)))
                    (raise-syntax-error #f "bad signature: invalid tail" stx rest))))))
            (let ((tail
                   (cond
                    ((identifier? rest) rest)
                    ((null? re) [])
                    (else
                     (raise-syntax-error #f "bad signature: invalid tail" stx rest)))))
              (values
               (reverse! required)
               (reverse! optional)
               (reverse! keywords)
               tail))))))

    ;; Pure-positional fast path: when `sig` is a proper list of distinct
    ;; identifiers and `args` matches its exact arity, emit one parallel
    ;; `%#let-values` (zero `syntax-case`, zero `let*` macro hops, 1 local-context).
    ;; Falls back to `#f` whenever optionals, keywords, rest tails, duplicate
    ;; formals, or short arguments occur (preserving exact validation order).
    (def (try-positional-fast sig args body)
      (let lp ((sr sig) (ar args) (seen '()) (binds '()))
        (let ((se (syntax-e sr)))
          (cond
           ((null? se)
            (if (stx-null? ar)
              (cons* #'%#let-values (reverse! binds) body)
              (raise-syntax-error #f "unexpected arguments" stx (syntax->list ar))))
           ((and (pair? se) (identifier? (car se)))
            (let* ((id (car se))
                   (sym (stx-e id)))
              (if (memq sym seen)
                #f
                (let ((ae (syntax-e ar)))
                  (if (pair? ae)
                    (lp (cdr se) (cdr ae) (cons sym seen)
                        (cons (list (list id) (car ae)) binds))
                    #f)))))
           (else #f)))))

    (let ((e (syntax-e stx)))
      (if (pair? e)
        (let ((t1 (syntax-e (cdr e))))
          (if (pair? t1)
            (let* ((hdr (syntax-e (car t1)))
                   (body (cdr t1)))
              (if (and (pair? hdr)
                       (let ((h2 (syntax-e (cdr hdr))))
                         (and (pair? h2) (stx-null? (cdr h2))))
                       (pair? (syntax-e body))
                       (stx-list? body))
                (let* ((sig (car hdr))
                       (args (car (syntax-e (cdr hdr)))))
                  (if (stx-list? args)
                    (or (try-positional-fast sig args body)
                        (let ((values required optional keywords tail)
                              (explode sig))

                          ;; Emit direct nested `%#let-values` (zero `let*` macro hop)
                          ;; preserving exact left-to-right sequential binding scope for
                          ;; optional and keyword defaults.
                          (def (implode bindings)
                            (if (null? bindings)
                              (cons* #'%#let-values '() body)
                              (let* ((last-b (car bindings))
                                     (init (cons* #'%#let-values
                                                  (list (list (list (car last-b)) (cadr last-b)))
                                                  body)))
                                (let lp ((rest (cdr bindings)) (acc init))
                                  (if (null? rest)
                                    acc
                                    (let ((b (car rest)))
                                      (lp (cdr rest)
                                          (list #'%#let-values
                                                (list (list (list (car b)) (cadr b)))
                                                acc))))))))

                          (def (pack-tail bindings rest)
                            (if (null? tail)
                              (if (null? rest)
                                bindings
                                (raise-syntax-error #f "unexpected arguments" stx rest))
                              (if (null? rest)
                                (cons [tail (list #'%#quote '())] bindings)
                                (cons [tail (cons #'list rest)] bindings))))

                          (def (implode-tail bindings rest)
                            (implode (pack-tail bindings rest)))

                          (def (implode-keywords-tail bindings fullfilled rest)
                            (let loop ((keywords-rest keywords) (bindings bindings))
                              (match keywords-rest
                                ([key spec . keywords-rest]
                                 (if (memq key fullfilled)
                                   (loop keywords-rest bindings)
                                   (if (stx-list? spec)
                                     (loop keywords-rest (cons (syntax->list spec) bindings))
                                     (raise-syntax-error #f "missing value for required keyword" stx key))))
                                (else
                                 (implode-tail bindings rest)))))

                          (def (implode-keywords bindings args-rest)
                            (let loop ((args-rest args-rest)
                                       (fullfilled [])
                                       (bindings bindings))
                              (match args-rest
                                ([first . rest]
                                 (if (and (stx-keyword? first) (not (null? keywords)))
                                   (let (key (stx-e first))
                                     (cond
                                      ((memq key fullfilled)
                                       (raise-syntax-error #f "duplicate keyword" stx first))
                                      ((pgetq key keywords)
                                       => (lambda (spec)
                                            (match rest
                                              ([arg . args-rest]
                                               (let* ((id (if (stx-list? spec) (stx-car spec) spec))
                                                      (bindings (cons [id arg] bindings)))
                                                 (loop args-rest (cons key fullfilled) bindings)))
                                              (else
                                               (raise-syntax-error #f "missing value for keyword argument" stx first)))))
                                      (else
                                       (raise-syntax-error #f "unexpected keyword" stx first))))
                                   ;; no more keyword call args
                                   (implode-keywords-tail bindings fullfilled args-rest)))
                                (else
                                 ;; no more call args
                                 (implode-keywords-tail bindings fullfilled [])))))

                          ;; process positionals first
                          (let loop ((required-rest required)
                                     (args-rest    (syntax->list args))
                                     (bindings    []))
                            (match required-rest
                              ([id . required-rest]
                               (match args-rest
                                 ([arg . args-rest]
                                  (if (and (stx-keyword? arg) (not (null? keywords)))
                                    (raise-syntax-error #f "keyword argument instead of positional argument" stx arg id)
                                    (let (bindings (cons [id arg] bindings))
                                      (loop required-rest args-rest bindings))))
                                 (else
                                  (raise-syntax-error #f "missing required argument" stx id))))
                              (else
                               ;; no more required arguments, process optionals
                               (let loop ((args-rest args-rest) (optional-rest optional) (bindings bindings))
                                 (match optional-rest
                                   ;; we have more optionals
                                   ([next . rest]
                                    (match args-rest
                                      ([arg . args-rest*]
                                       (if (and (stx-keyword? arg) (not (null? keywords)))
                                         ;; keyword arguments start
                                         (let (bindings (fold cons bindings optional-rest))
                                           (implode-keywords bindings args-rest))
                                         ;; an optional argument
                                         (let (bindings (cons [(car next) arg] bindings))
                                           (loop args-rest* rest bindings))))
                                      (else
                                       ;; no more call arguments
                                       (let (bindings (fold cons bindings optional-rest))
                                         (implode-keywords bindings [])))))
                                   ;; we don't expect any more optionals, process keywords
                                   (else
                                    (implode-keywords bindings args-rest)))))))))
                    (raise-syntax-error #f "Bad syntax" stx)))
                (raise-syntax-error #f "Bad syntax" stx)))
            (raise-syntax-error #f "Bad syntax" stx)))
        (raise-syntax-error #f "Bad syntax" stx))))

  (defsyntax-case definterface-extension-method (=>)
    ((_ Interface (method self . signature) => return body ...)
     (syntax-local-interface-info? #'Interface)
     (let* ((info           (syntax-local-value #'Interface))
            (interface-name (interface-info-name info)))
       (with-identifiers ((method-name      #'method interface-name "-" #'method)
                          (unchecked-macro  #'method "&"  #'method-name)
                          (checked-method   #'method "::" #'method-name)
                          (unchecked-method #'method "__" #'method-name))
         (with-syntax ((((in ...) tail)    (signature-arguments-in-split #'signature))
                       ((out ...)          (signature-arguments-out #'signature))
                       (checked-contract   (make-interface-method-contract stx #'self #'Interface #'signature #t))
                       (unchecked-contract (make-interface-method-contract stx #'self #'Interface #'signature #f))
                       (checked-macro       #'method-name))
           (if (stx-null? #'tail)
             #'(begin
                 (defdispatch-rule (unchecked-macro self in ...)
                   lift: unchecked-method
                   (using unchecked-contract
                     (unchecked-method self out ...)))
                 (defdispatch-rule (checked-macro self in ...)
                   lift: checked-method
                   (using checked-contract
                     (unchecked-method self out ...)))
                 (def (unchecked-method self in ...)
                   (with-interface-unchecked-method-signature self (Interface signature return)
                     body ...))
                 (def checked-method
                   (lambda (self in ...)
                     (with-interface-checked-method-signature self (Interface signature return unchecked-method)
                       body ...))
                   macro: checked-macro))
             (with-syntax (((out ... tail-out) #'(out ...)))
               #'(begin
                   (defdispatch-rule (unchecked-macro self in ... . tail)
                     lift: unchecked-method
                     (using unchecked-contract
                       (apply unchecked-method self out ... tail-out)))
                   (defdispatch-rule (checked-macro self in ... . tail)
                     lift: checked-method
                     (using checked-contract
                       (apply unchecked-method self out ... tail-out)))
                   (def (unchecked-method self in ... . tail)
                     (with-interface-unchecked-method-signature self (Interface signature return)
                       body ...))
                   (define-values (checked-method)
                     (lambda (self in ... . tail)
                       (with-interface-checked-method-signature self (Interface signature return unchecked-method)
                         body ...))
                     macro: checked-macro))))))))
    ((_ Interface (method self . signature) body ...)
     #'(definterface-extension-method Interface (method self . signature) => :t body ...)))

  (defsyntax-case with-interface-method-signature ()
    ((_ self (Interface signature return unchecked-proc) body ...)
     (let (checked? (and (stx-e #'unchecked-proc) #t))
       (with-syntax ((lambda-signature
                      (make-interface-method-lambda-signature stx
                        #'self #'Interface #'signature #'return #'unchecked-proc))
                     (contract
                      (make-interface-method-contract stx
                        #'self #'Interface #'signature checked?)))
         #'(begin-annotation (@type.signature . lambda-signature)
             (return-contract (using contract body ...) return))))))

  (defrule (with-interface-checked-method-signature self (Interface signature return unchecked-method)
             body ...)
    (with-interface-method-signature self (Interface signature return unchecked-method) body ...))

  (defrule (with-interface-unchecked-method-signature self (Interface signature return)
             body ...)
    (with-interface-method-signature self (Interface signature return #f) body ...))

  (defsyntax-for-export (interface-out stx)
    (def (expand body unchecked?)
      (syntax-case body ()
        ((id ...)
         (identifier-list? #'(id ...))
         (let lp ((rest #'(id ...)) (ids []))
           (syntax-case rest ()
             ((id . rest)
              (let (info (syntax-local-value #'id false))
                (unless (interface-info? info)
                  (raise-syntax-error #f "not an interface type" stx #'id))
                (with ((interface-info type-descriptor: type
                                       interface-descriptor: descriptor
                                       instance-constructor: constructor
                                       instance-try-constructor: try-constructor
                                       instance-predicate: predicate
                                       instance-satisfies-predicate: satisfies-predicate
                                       implementation-methods: method-impl
                                       unchecked-implementation-methods: unchecked-impl
                                       implementation-macros: macro-impl
                                       unchecked-implementation-macros: unchecked-macro-impl)
                       info)
                  (lp #'rest [#'id type descriptor constructor try-constructor predicate satisfies-predicate method-impl ... (if unchecked? unchecked-impl []) ... macro-impl ... (if unchecked? unchecked-macro-impl []) ... ids ...]))))
             (_ (cons begin: ids)))))))

    (syntax-case stx ()
      ((_ unchecked: unchecked? body ...)
       (expand #'(body ...) (stx-e #'unchecked?)))
      ((_ body ...)
       (expand #'(body ...) #t)))))


(import Interface)

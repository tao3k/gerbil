;;; -*- Gerbil -*-
;;; © vyzo
;;; gerbil core prelude: contract using bindings and predicate rules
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
        (import: Using ContractRules))

(module Using
  (import TypeCast TypeReference (phi: +1 InterfaceInfo TypeEnv))
  (export #t (phi: +1 #t))

  (begin-syntax
    ;; Single-resolution hygienic sigil classifier (`inv_UsingAndWithClassFusionExact`).
    (def (using-sigil-kind id)
      (and (identifier? id)
           (let ((b (resolve-identifier id)))
             (and (binding? b)
                  (case (binding-id b)
                    ((|gerbil/core/contract/types~TypeCast[:0:]#:|) ':)
                    ((|gerbil/core/contract/types~TypeCast[:0:]#:-|) ':-)
                    ((|gerbil/core/contract/types~TypeCast[:0:]#::-|) '::-)
                    ((|gerbil/core/contract/types~TypeCast[:0:]#:?|) ':?)
                    ((|gerbil/core/contract/types~TypeCast[:0:]#:~|) ':~)
                    (else
                     (cond
                      ((free-identifier=? id #':) ':)
                      ((free-identifier=? id #':-) ':-)
                      ((free-identifier=? id #'::-) '::-)
                      ((free-identifier=? id #':?) ':?)
                      ((free-identifier=? id #':~) ':~)
                      (else #f))))))))

    ;; Direct single-step predicate contract emission (zero `defrules` / `if` hops).
    (def (expand-using-contract var pred body)
      (list #'%#if
            (list pred var)
            (cons* #'%#let-values '() body)
            (list #'contract-violation! var pred var)))

    ;; Direct single-step class check wrapper:
    ;; For nullable `:?`, uses inline `(%#if var (pred var) (%#quote #t))`
    ;; instead of expanding `:gerbil/core/match` `(? (or not pred))`, while
    ;; keeping the exact `(? (or not pred))` contract annotation on violation.
    (def (wrap-using-class-check var klass maybe? inner)
      (let ((instance? (!class-type-predicate klass)))
        (if maybe?
          (list #'%#if
                (list #'%#if var (list instance? var) (list #'%#quote #t))
                inner
                (list #'contract-violation!
                      var
                      (list #'? (list #'or #'not instance?))
                      var))
          (list #'%#if
                (list instance? var)
                inner
                (list #'contract-violation! var instance? var)))))

    ;; Direct single-step multi-spec class batch emission:
    ;; `specs` is a non-empty list of `#(var klass checked? checked-mutators? maybe?)`
    ;; with strictly distinct `var` symbols. Emits one parallel `%#let-values`
    ;; and one `%#let-syntax` (`@@type`) building the exact `type-env` chain
    ;; via core `%#call`/`%#ref`/`%#quote-syntax`/`%#quote`, wrapped in
    ;; left-to-right predicate checks.
    (def (expand-using-class-batch specs body)
      (let* ((cte (current-type-env))
             (@@type (syntax-local-introduce '@@type))
             (let-binds
              (map (lambda (s)
                     (let* ((var (##vector-ref s 0))
                            (klass (##vector-ref s 1))
                            (maybe? (##vector-ref s 4))
                            (td (if maybe?
                                  (list 'nullable (!class-type-descriptor klass))
                                  (!class-type-descriptor klass))))
                       (list (list var)
                             (list #'%#begin-annotation (list #'@type td) var))))
                   specs))
             (te-expr
              (let lp ((rest specs) (acc (list #'%#quote cte)))
                (if (null? rest)
                  acc
                  (let* ((s (car rest))
                         (var (##vector-ref s 0))
                         (klass (##vector-ref s 1))
                         (chk? (##vector-ref s 2))
                         (mut? (##vector-ref s 3))
                         (maybe? (##vector-ref s 4)))
                    (lp (cdr rest)
                        (list #'%#call
                              (list #'%#ref #'make-type-env)
                              (list #'%#quote-syntax var)
                              (list #'%#quote klass)
                              (list #'%#quote (or chk? mut?))
                              (list #'%#quote maybe?)
                              acc))))))
             (inner-body
              (list #'%#let-values
                    let-binds
                    (cons* #'%#let-syntax
                           (list (list @@type te-expr))
                           body))))
        (let lp ((rest (reverse specs)) (acc inner-body))
          (if (null? rest)
            acc
            (let ((s (car rest)))
              (lp (cdr rest)
                  (if (##vector-ref s 2)
                    (wrap-using-class-check (##vector-ref s 0)
                                            (##vector-ref s 1)
                                            (##vector-ref s 4)
                                            acc)
                    acc)))))))

    ;; Direct single-step interface emission (no redundant inner `(%#let-values () ...)`).
    (def (expand-using-interface type var iface-id body checked? checked-methods? maybe?)
      (let* ((cte (current-type-env))
             (@@type (syntax-local-introduce '@@type))
             (td (if maybe?
                   (list 'nullable (!runtime-type-descriptor type))
                   (!runtime-type-descriptor type)))
             (te-expr
              (list #'%#call
                    (list #'%#ref #'make-type-env)
                    (list #'%#quote-syntax var)
                    (list #'%#quote type)
                    (list #'%#quote (or checked? checked-methods?))
                    (list #'%#quote maybe?)
                    (list #'%#quote cte)))
             (expr-body
              (list #'%#let-values
                    (list (list (list var)
                                (list #'%#begin-annotation (list #'@type td) var)))
                    (cons* #'%#let-syntax
                           (list (list @@type te-expr))
                           body))))
        (if checked?
          (if maybe?
            (list #'%#let-values
                  (list (list (list var)
                              (list #'%#if var (list iface-id var) (list #'%#quote #f))))
                  expr-body)
            (list #'%#let-values
                  (list (list (list var) (list iface-id var)))
                  expr-body))
          expr-body)))

    ;; Resolve an interface identifier or type-reference to `(values info iface-id)`.
    (def (resolve-using-iface stx Type)
      (if (identifier? Type)
        (let ((t (syntax-local-value Type false)))
          (cond
           ((interface-info? t) (values t Type))
           ((type-reference? t)
            (let* ((id (resolve-type->identifier stx Type))
                   (resolved (syntax-local-value id false)))
              (if (interface-info? resolved)
                (values resolved id)
                (values #f #f))))
           (else (values #f #f))))
        (values #f #f)))

    ;; Classify a single spec if it is a pure class spec suitable for batch fusion:
    ;; returns `#(var klass checked? checked-mutators? maybe?)` or `#f`.
    (def (try-parse-class-spec stx spec)
      (let ((se (syntax-e spec)))
        (and (pair? se)
             (let ((a (car se))
                   (r1 (syntax-e (cdr se))))
               (and (identifier? a)
                    (pair? r1)
                    (let ((b (car r1))
                          (r2 (syntax-e (cdr r1))))
                      (and (pair? r2)
                           (let ((c (car r2))
                                 (r3 (syntax-e (cdr r2))))
                             (cond
                              ((and (null? r3) (identifier? c))
                               (let ((sk (using-sigil-kind b)))
                                 (and sk (not (eq? sk ':~))
                                      (let ((meta (resolve-type stx c)))
                                        (and (class-type-info? meta)
                                             (case sk
                                               ((:)   (##vector a meta #t #t #f))
                                               ((:?)  (##vector a meta #t #t #t))
                                               ((:-)  (##vector a meta #f #f #f))
                                               ((::-) (##vector a meta #f #t #f))
                                               (else #f)))))))
                              ((and (pair? r3)
                                    (stx-null? (cdr r3))
                                    (identifier? c)
                                    (eq? (using-sigil-kind b) ':?)
                                    (eq? (stx-e (car r3)) 'unchecked:))
                               (let ((meta (resolve-type stx c)))
                                 (and (class-type-info? meta)
                                      (##vector a meta #f #t #t))))
                              (else #f)))))))))))

  (defsyntax (using stx)
    (def (expand-single spec body)
      (let ((se (syntax-e spec)))
        (if (pair? se)
          (let* ((a (car se))
                 (r1 (syntax-e (cdr se))))
            (if (pair? r1)
              (let* ((b (car r1))
                     (r2 (syntax-e (cdr r1))))
                (if (pair? r2)
                  (let* ((c (car r2))
                         (r3 (syntax-e (cdr r2))))
                    (cond
                     ;; 3 elements (hot path): `(id ~ Type)` or `(id :~ pred)`
                     ((null? r3)
                      (let ((sk (using-sigil-kind b)))
                        (cond
                         ((and (eq? sk ':~) (identifier? a))
                          (expand-using-contract a c body))
                         ((and sk (identifier? a) (identifier? c))
                          (let ((meta (resolve-type stx c)))
                            (cond
                             ((class-type-info? meta)
                              (case sk
                                ((:)   (expand-using-class-batch (list (##vector a meta #t #t #f)) body))
                                ((:?)  (expand-using-class-batch (list (##vector a meta #t #t #t)) body))
                                ((:-)  (expand-using-class-batch (list (##vector a meta #f #f #f)) body))
                                ((::-) (expand-using-class-batch (list (##vector a meta #f #t #f)) body))
                                (else #f)))
                             ((interface-info? meta)
                              (let ((iface-id (resolve-type->identifier stx c)))
                                (case sk
                                  ((:)   (expand-using-interface meta a iface-id body #t #t #f))
                                  ((:?)  (expand-using-interface meta a iface-id body #t #t #t))
                                  ((:-)  (expand-using-interface meta a iface-id body #f #f #f))
                                  ((::-) (expand-using-interface meta a iface-id body #f #t #f))
                                  (else #f))))
                             (else
                              (raise-syntax-error #f "unexpected type; must be a class type or interface" stx c meta)))))
                         (else #f))))
                     ;; 4 elements: `(id :? Type unchecked:)` or `(id expr ~ contract)`
                     ((pair? r3)
                      (let* ((d (car r3))
                             (r4 (syntax-e (cdr r3))))
                        (cond
                         ((null? r4)
                          (cond
                           ((and (identifier? a)
                                 (identifier? c)
                                 (eq? (using-sigil-kind b) ':?)
                                 (eq? (stx-e d) 'unchecked:))
                            (let ((meta (resolve-type stx c)))
                              (cond
                               ((class-type-info? meta)
                                (expand-using-class-batch (list (##vector a meta #f #t #t)) body))
                               ((interface-info? meta)
                                (let ((iface-id (resolve-type->identifier stx c)))
                                  (expand-using-interface meta a iface-id body #f #t #t)))
                               (else
                                (raise-syntax-error #f "unexpected type; must be a class type or interface" stx c meta)))))
                           ((and (identifier? a) (using-sigil-kind c))
                            (list #'%#let-values
                                  (list (list (list a) b))
                                  (cons* #'using (list a c d) body)))
                           (else #f)))
                         ;; 5 elements: `(id :~ pred ~ Type)`
                         ((pair? r4)
                          (let* ((e5 (car r4))
                                 (r5 (syntax-e (cdr r4))))
                            (cond
                             ((null? r5)
                              (let ((sk2 (using-sigil-kind d)))
                                (if (and (identifier? a)
                                         (eq? (using-sigil-kind b) ':~)
                                         (identifier? e5)
                                         sk2 (not (eq? sk2 ':~)))
                                  (list #'using (list a b c)
                                        (cons* #'using (list a d e5) body))
                                  #f)))
                             ;; 6 elements: `(id expr :~ contract ~ Type)`
                             ((pair? r5)
                              (let* ((e6 (car r5))
                                     (r6 (syntax-e (cdr r5))))
                                (if (and (null? r6)
                                         (identifier? a)
                                         (eq? (using-sigil-kind c) ':~)
                                         (identifier? e6)
                                         (let ((sk3 (using-sigil-kind e5)))
                                           (and sk3 (not (eq? sk3 ':~)))))
                                  (list #'%#let-values
                                        (list (list (list a) b))
                                        (list #'using (list a c d)
                                              (cons* #'using (list a e5 e6) body)))
                                  #f)))
                             (else #f))))
                         (else #f))))
                     (else #f)))
                  #f))
              #f))
          #f)))

    ;; Collect a maximal contiguous prefix of distinct-var pure class specs;
    ;; break cleanly before any duplicate variable symbol, interface, predicate,
    ;; or value-binding spec to preserve exact shadowing & evaluation order.
    (def (expand-multi specs body)
      (let lp ((rest specs) (seen '()) (acc '()))
        (let ((re (syntax-e rest)))
          (if (pair? re)
            (let* ((spec (car re))
                   (cs (try-parse-class-spec stx spec)))
              (if (and cs (not (memq (stx-e (##vector-ref cs 0)) seen)))
                (lp (cdr re)
                    (cons (stx-e (##vector-ref cs 0)) seen)
                    (cons cs acc))
                (if (pair? acc)
                  (expand-using-class-batch
                   (reverse acc)
                   (list (cons* #'using rest body)))
                  (let ((next-specs (cdr re)))
                    (if (stx-null? next-specs)
                      (or (expand-single spec body)
                          (raise-syntax-error #f "Bad syntax" stx))
                      (or (expand-single spec (list (cons* #'using next-specs body)))
                          (raise-syntax-error #f "Bad syntax" stx)))))))
            (if (pair? acc)
              (expand-using-class-batch (reverse acc) body)
              (cons* #'%#let-values '() body))))))

    (let ((e (syntax-e stx)))
      (if (pair? e)
        (let ((t1 (syntax-e (cdr e))))
          (if (pair? t1)
            (let ((spec (car t1))
                  (body (cdr t1)))
              (if (stx-list? body)
                (let ((se (syntax-e spec)))
                  (cond
                   ;; Empty spec `(using () body ...)` -> preserve local-block scope.
                   ((null? se)
                    (cons* #'%#let-values '() body))
                   ;; Multi-spec `(using ((hd . contract) . rest) body ...)` -> batch-fuse distinct class runs.
                   ((and (pair? se)
                         (let ((hd (syntax-e (car se))))
                           (and (pair? hd) (identifier? (car hd)))))
                    (expand-multi spec body))
                   (else
                    (or (expand-single spec body)
                        (raise-syntax-error #f "Bad syntax" stx)))))
                (raise-syntax-error #f "Bad syntax" stx)))
            (raise-syntax-error #f "Bad syntax" stx)))
        (raise-syntax-error #f "Bad syntax" stx))))

  (defsyntax (with-contract stx)
    (let ((e (syntax-e stx)))
      (if (pair? e)
        (let ((t1 (syntax-e (cdr e))))
          (if (pair? t1)
            (let ((spec (syntax-e (car t1)))
                  (body (cdr t1)))
              (if (and (pair? spec) (stx-list? body))
                (let* ((id (car spec))
                       (r1 (syntax-e (cdr spec))))
                  (if (and (identifier? id) (pair? r1))
                    (let* ((sigil (car r1))
                           (r2 (syntax-e (cdr r1))))
                      (if (and (eq? (using-sigil-kind sigil) ':~)
                               (pair? r2)
                               (stx-null? (cdr r2)))
                        (expand-using-contract id (car r2) body)
                        (raise-syntax-error #f "Bad syntax" stx)))
                    (raise-syntax-error #f "Bad syntax" stx)))
                (raise-syntax-error #f "Bad syntax" stx)))
            (raise-syntax-error #f "Bad syntax" stx)))
        (raise-syntax-error #f "Bad syntax" stx))))

  (begin-syntax
    (def (!class-slot-type klass slot)
      (cond
       ((!class-type-slot-types klass)
        => (lambda (slot-types)
             (agetq slot slot-types)))
       (else #f)))

    (def (!class-slot-default klass slot)
      (cond
       ((!class-type-slot-defaults klass)
        => (lambda (slot-defaults)
             (cond
              ((assq slot slot-defaults)
               => (lambda (pair) (syntax-local-introduce (cdr pair))))
              (else absent-value))))
       (else absent-value)))

    (def (!class-slot-contract klass slot)
      (cond
       ((!class-type-slot-contracts klass)
        => (lambda (slot-contracts)
             (cond
              ((agetq slot slot-contracts) => syntax-local-introduce)
              (else #f))))
       (else #f)))

    (def (!class-slot-checked-method-contract? klass slot)
      (alet (contract (!class-slot-contract klass slot))
        (syntax-case contract (:~ : :- ::- :?)
          ((~ type)
           (and (identifier? #'~)
                (or (free-identifier=? #'~ #':)
                    (free-identifier=? #'~ #':-)
                    (free-identifier=? #'~ #'::-)
                    (free-identifier=? #'~ #':?)))
           (not (free-identifier=? #'~ #':-)))
          ((:~ pred-expr ~ type)
           (and (identifier? #'~)
                (or (free-identifier=? #'~ #':)
                    (free-identifier=? #'~ #':-)
                    (free-identifier=? #'~ #'::-)
                    (free-identifier=? #'~ #':?)))
           (not (free-identifier=? #'~ #':-)))
          ((:~ pred-expr)
           #f))))

    (def (!class-slot-nullable? klass slot)
      (alet (contract (!class-slot-contract klass slot))
        (stx-ormap (lambda (x)
                    (and (identifier? x) (free-identifier=? x #':?)))
                  contract)))

    (def (!class-slot-checked-mutator-contract? klass slot)
      (alet (contract (!class-slot-contract klass slot))
        (syntax-case contract (:~ : :- ::- :?)
          ((~ type)
           (and (identifier? #'~)
                (or (free-identifier=? #'~ #':)
                    (free-identifier=? #'~ #':-)
                    (free-identifier=? #'~ #'::-)
                    (free-identifier=? #'~ #':?)))
           (not (free-identifier=? #'~ #':-)))
          ((:~ pred-expr ~ type)
           (and (identifier? #'~)
                (or (free-identifier=? #'~ #':)
                    (free-identifier=? #'~ #':-)
                    (free-identifier=? #'~ #'::-)
                    (free-identifier=? #'~ #':?)))
           #t)
          ((:~ pred-expr)
           #t))))

    (def (dotted-identifier? id)
      (and (identifier? id)
           (let ((sym (stx-e id)))
             (and (symbol? sym)
                  (let* ((str (##symbol->string sym))
                         (len (##string-length str)))
                    (and (##fx> len 2)
                         (let lp ((i 0) (saw-dot? #f))
                           (if (##fx< i len)
                             (if (##char=? (##string-ref str i) #\.)
                               (if (or (##fx= i 0)
                                       (##fx= (##fx+ i 1) len)
                                       (##char=? (##string-ref str (##fx+ i 1)) #\.))
                                 #f
                                 (lp (##fx+ i 1) #t))
                               (lp (##fx+ i 1) saw-dot?))
                             saw-dot?))))))))

    (def (split-dotted-identifier stx id)
      (let (parts (string-split (symbol->string (stx-e id)) #\.))
        (if (find string-empty? parts)
          (raise-syntax-error #f "bad dotted identifier" stx id)
          (cons (stx-identifier id (car parts))
                (map string->symbol (cdr parts))))))

    (def (get-slot-accessor stx klass-or-id slot (checked? #f))
      (let* ((klass (if (identifier? klass-or-id)
                      (resolve-type stx klass-or-id)
                      klass-or-id)))
        (cond
         ((agetq slot (if checked?
                       (!class-type-accessors klass)
                       (!class-type-unchecked-accessors klass))))
         ((agetq slot (or (!class-type-slot-offsets klass) []))
          => (lambda (offset)
               (with-syntax ((rtd (!runtime-type-descriptor klass))
                             (slot slot)
                             (offset offset)
                             (predicate (!class-type-predicate klass)))
                 ;; System classes have shadow descriptors, so check with their
                 ;; predicate rather than Gambit's structure type-id check.
                 (with-syntax ((object (if checked? #'(:~ $obj predicate) #'$obj)))
                   (syntax/loc stx
                     (lambda ($obj)
                       (##unchecked-structure-ref object offset rtd 'slot)))))))
         (else
          (raise-syntax-error #f "no accessor for slot" stx klass slot)))))

    (def (get-slot-mutator stx klass-or-id slot checked?)
      (let* ((klass (if (identifier? klass-or-id)
                      (resolve-type stx klass-or-id)
                      klass-or-id))
             (mutators (if checked?
                         (!class-type-mutators klass)
                         (!class-type-unchecked-mutators klass))))
        (cond
         ((agetq slot mutators))
         ((agetq slot (or (!class-type-slot-offsets klass) []))
          => (lambda (offset)
               (with-syntax ((rtd (!runtime-type-descriptor klass))
                             (slot slot)
                             (offset offset)
                             (predicate (!class-type-predicate klass)))
                 (with-syntax ((object (if checked? #'(:~ $obj predicate) #'$obj)))
                   (syntax/loc stx
                     (lambda ($obj $val)
                       (##unchecked-structure-set! object $val offset rtd 'slot)))))))
         (else
          (raise-syntax-error #f "no mutator for slot" stx klass slot))))))

  (defsyntax (with-class stx)
    (def (expand klass var body checked? checked-mutators? maybe?)
      (expand-using-class-batch
       (list (##vector var klass checked? checked-mutators? maybe?))
       body))

    (def (resolve-class Type)
      (and (identifier? Type)
           (let ((t (syntax-local-value Type false)))
             (cond
              ((class-type-info? t) t)
              ((type-reference? t)
               (let ((resolved (resolve-type stx Type)))
                 (and (class-type-info? resolved) resolved)))
              (else #f)))))

    (let ((e (syntax-e stx)))
      (if (pair? e)
        (let ((t1 (syntax-e (cdr e))))
          (if (pair? t1)
            (let ((spec (syntax-e (car t1)))
                  (body (cdr t1)))
              (if (and (pair? spec) (stx-list? body))
                (let* ((var (car spec))
                       (r1 (syntax-e (cdr spec))))
                  (if (pair? r1)
                    (let* ((sigil (car r1))
                           (r2 (syntax-e (cdr r1))))
                      (if (pair? r2)
                        (let* ((Type (car r2))
                               (r3 (syntax-e (cdr r2)))
                               (sk (using-sigil-kind sigil)))
                          (cond
                           ((and (null? r3) (identifier? var) sk)
                            (let ((klass (resolve-class Type)))
                              (if klass
                                (case sk
                                  ((:)  (expand klass var body #t #t #f))
                                  ((:?) (expand klass var body #t #t #t))
                                  ((:-) (expand klass var body #f #f #f))
                                  ((::-) (expand klass var body #f #t #f))
                                  (else (raise-syntax-error #f "Bad syntax" stx)))
                                (raise-syntax-error #f "Bad syntax" stx))))
                           ((and (pair? r3)
                                 (stx-null? (cdr r3))
                                 (identifier? var)
                                 (eq? sk ':?)
                                 (eq? (stx-e (car r3)) 'unchecked:))
                            (let ((klass (resolve-type stx Type)))
                              (if (class-type-info? klass)
                                (expand klass var body #f #t #t)
                                (raise-syntax-error #f "Bad syntax" stx))))
                           (else
                            (raise-syntax-error #f "Bad syntax" stx))))
                        (raise-syntax-error #f "Bad syntax" stx)))
                    (raise-syntax-error #f "Bad syntax" stx)))
                (raise-syntax-error #f "Bad syntax" stx)))
            (raise-syntax-error #f "Bad syntax" stx)))
        (raise-syntax-error #f "Bad syntax" stx))))

  (defsyntax (with-interface stx)
    (let ((e (syntax-e stx)))
      (if (pair? e)
        (let ((t1 (syntax-e (cdr e))))
          (if (pair? t1)
            (let ((spec (syntax-e (car t1)))
                  (body (cdr t1)))
              (if (and (pair? spec) (stx-list? body))
                (let* ((var (car spec))
                       (r1 (syntax-e (cdr spec))))
                  (if (pair? r1)
                    (let* ((sigil (car r1))
                           (r2 (syntax-e (cdr r1))))
                      (if (pair? r2)
                        (let* ((Type (car r2))
                               (r3 (syntax-e (cdr r2)))
                               (sk (using-sigil-kind sigil)))
                          (cond
                           ((and (null? r3) (identifier? var) sk)
                            (let-values (((type iface-id) (resolve-using-iface stx Type)))
                              (if type
                                (case sk
                                  ((:)  (expand-using-interface type var iface-id body #t #t #f))
                                  ((:?) (expand-using-interface type var iface-id body #t #t #t))
                                  ((:-) (expand-using-interface type var iface-id body #f #f #f))
                                  ((::-) (expand-using-interface type var iface-id body #f #t #f))
                                  (else (raise-syntax-error #f "Bad syntax" stx)))
                                (raise-syntax-error #f "Bad syntax" stx))))
                           ((and (pair? r3)
                                 (stx-null? (cdr r3))
                                 (identifier? var)
                                 (eq? sk ':?)
                                 (eq? (stx-e (car r3)) 'unchecked:))
                            (let* ((iface-id (resolve-type->identifier stx Type))
                                   (type (syntax-local-value iface-id false)))
                              (if (interface-info? type)
                                (expand-using-interface type var iface-id body #f #t #t)
                                (raise-syntax-error #f "Bad syntax" stx))))
                           (else
                            (raise-syntax-error #f "Bad syntax" stx))))
                        (raise-syntax-error #f "Bad syntax" stx)))
                    (raise-syntax-error #f "Bad syntax" stx)))
                (raise-syntax-error #f "Bad syntax" stx)))
            (raise-syntax-error #f "Bad syntax" stx)))
        (raise-syntax-error #f "Bad syntax" stx))))

  (defsyntax (%%app-dotted stx)
    (def (expand-dotted-app id-stx rands-stx)
      (if (dotted-identifier? id-stx)
        (with ([var . parts] (split-dotted-identifier stx id-stx))
          (cond
           ((type-env-lookup var)
            => (lambda (te)
                 (with-syntax (((rand ...) rands-stx))
                   (let loop ((parts parts)
                              (type (type-env-type te))
                              (object var)
                              (checked-method? (type-env-checked? te))
                              (checked-receiver? (type-env-nullable? te))
                              (nil-check? #f))
                     (match parts
                       ([part . rest]
                        (cond
                         ((and (not nil-check?) (string-prefix? "?" (symbol->string part)))
                          (let (str (symbol->string part))
                            (loop (cons (string->symbol
                                         (substring str 1 (string-length str)))
                                        rest)
                                  type object checked-method? checked-receiver? #t)))
                         ((class-type-info? type)
                          (with-syntax ((object
                                         (if nil-check?
                                           ['check-nil! object]
                                           object))
                                        (accessor (get-slot-accessor stx type part checked-receiver?)))
                            (cond
                             ((null? rest)
                              #'(%%app (accessor object) rand ...))
                             ((!class-slot-type type part)
                              => (lambda (slot-type)
                                   (let (slot-type (resolve-type stx slot-type))
                                     (loop rest slot-type
                                           #'(accessor object)
                                           (!class-slot-checked-method-contract? type part)
                                           (!class-slot-nullable? type part)
                                           #f))))
                             (else
                              (raise-syntax-error #f "unresolved dotted reference value; unknown type for slot" stx id-stx part)))))
                         ((interface-info? type)
                          (if (null? rest)
                            (with-syntax ((object
                                           (if nil-check?
                                             ['check-nil! object]
                                             object))
                                          (method
                                           (stx-identifier id-stx
                                             (if checked-method? "" "&")
                                             (interface-info-name type)
                                             "-" part)))
                              #'(method object rand ...))
                            (raise-syntax-error #f "illegal dotted reference; interface has no slots" stx id-stx part)))
                         (else
                          (raise-syntax-error #f "unexpected type" stx type))))
                       (else
                        (with-syntax ((rator object))
                          #'(%%app rator rand ...))))))))
           (else
            ;; no type info for base of dots, dispatch to %%app
            (with-syntax ((id id-stx) ((rand ...) rands-stx))
              #'(%%app id rand ...)))))
        (with-syntax ((id id-stx) ((rand ...) rands-stx))
          #'(%%app id rand ...))))
    ;; Zero-splice fast path for ordinary non-dotted calls `(f arg ...)`:
    ;; avoids `syntax-split-splice`, `with-syntax`, and `foldr` list rebuilds while
    ;; rejecting improper argument lists and preserving dotted / `%%ref-dotted` forms.
    (let ((e (syntax-e stx)))
      (if (pair? e)
        (let* ((tail (cdr e))
               (te (syntax-e tail)))
          (if (and (pair? te)
                   (identifier? (car te))
                   (not (dotted-identifier? (car te)))
                   (stx-list? (cdr te)))
            (cons #'%%app tail)
            (syntax-case stx (%%ref-dotted)
              ((_ id rand ...)
               (identifier? #'id)
               (expand-dotted-app #'id #'(rand ...)))
              ((_ (%%ref-dotted id) rand ...)
               (expand-dotted-app #'id #'(rand ...)))
              ((_ arg ...)
               #'(%%app arg ...)))))
        (syntax-case stx (%%ref-dotted)
          ((_ id rand ...)
           (identifier? #'id)
           (expand-dotted-app #'id #'(rand ...)))
          ((_ (%%ref-dotted id) rand ...)
           (expand-dotted-app #'id #'(rand ...)))
          ((_ arg ...)
           #'(%%app arg ...))))))

  (defsyntax (%%ref-dotted stx)
    (def (expand-dotted-ref id-stx)
      (with ([var . parts] (split-dotted-identifier stx id-stx))
        (cond
         ((type-env-lookup var)
          => (lambda (te)
               (let loop ((parts parts) (type (type-env-type te)) (object var)
                          (checked-receiver? (type-env-nullable? te)) (nil-check? #f))
                 (match parts
                   ([part . rest]
                    (cond
                     ((and (not nil-check?) (string-prefix? "?" (symbol->string part)))
                      (let (str (symbol->string part))
                        (loop (cons (string->symbol
                                     (substring str 1 (string-length str)))
                                    rest)
                              type object checked-receiver? #t)))
                     ((class-type-info? type)
                      (with-syntax ((object
                                     (if nil-check?
                                       `(check-nil! ,object)
                                       object))
                                    (accessor (get-slot-accessor stx type part checked-receiver?)))
                        (cond
                         ((null? rest)
                          (cond
                           ((!class-slot-type type part)
                            => (lambda (slot-type)
                                 (with-syntax ((slot-type
                                                (let (descriptor (resolve-type->type-descriptor stx slot-type))
                                                  (if (!class-slot-nullable? type part)
                                                    ['nullable descriptor]
                                                    descriptor))))
                                   #'(begin-annotation (@type slot-type)
                                       (accessor object)))))
                           (else
                            #'(accessor object))))
                         ((!class-slot-type type part)
                          => (lambda (next-type)
                               (loop rest (resolve-type stx next-type)
                                     #'(accessor object)
                                     (!class-slot-nullable? type part)
                                     #f)))
                         (else
                          (raise-syntax-error #f "unresolved dotted reference; unknown type for slot" stx id-stx part)))))
                     ((interface-info? type)
                      (raise-syntax-error #f "illegal dotted reference; interface has no slots" stx id-stx))
                     (else
                      (raise-syntax-error #f "unexpected type" stx type))))
                   (else object)))))
         (else
          ;; no type info for base of dots, dispatch to %%ref
          (list #'%%ref id-stx)))))
    ;; Zero-`syntax-case` fast path for plain non-dotted identifiers.
    (let ((e (syntax-e stx)))
      (if (pair? e)
        (let* ((tail (cdr e))
               (t1 (syntax-e tail)))
          (if (and (pair? t1) (stx-null? (cdr t1)))
            (let ((id (car t1)))
              (if (dotted-identifier? id)
                (expand-dotted-ref id)
                (cons #'%%ref tail)))
            (raise-syntax-error #f "Bad syntax" stx)))
        (raise-syntax-error #f "Bad syntax" stx))))

  (defsyntax (%%set-dotted! stx)
    (syntax-case stx ()
      ((_ id value)
       (dotted-identifier? #'id)
       (with ([var . parts] (split-dotted-identifier stx #'id))
         (cond
          ((type-env-lookup var)
           => (lambda (te)
                (let loop ((parts parts)
                           (type (type-env-type te))
                           (object var)
                           (checked-mutator? (type-env-checked? te))
                           (checked-receiver? (type-env-nullable? te))
                           (nil-check? #f))
                  (match parts
                    ([part . rest]
                     (cond
                      ((and (not nil-check?) (string-prefix? "?" (symbol->string part)))
                       (let (str (symbol->string part))
                         (loop (cons (string->symbol
                                      (substring str 1 (string-length str)))
                                     rest)
                               type object checked-mutator? checked-receiver? #t)))
                      ((class-type-info? type)
                       (cond
                        ((null? rest)
                         (with-syntax ((object object)
                                       (mutator
                                        (get-slot-mutator
                                         stx type part
                                         ;; Check nullable receivers even for slots
                                         ;; without a value contract.
                                         (or checked-receiver?
                                             (and checked-mutator?
                                                  (!class-slot-contract type part))))))
                           (if nil-check?
                             #'(mutator (check-nil! object) value)
                             #'(mutator object value))))
                        ((!class-slot-type type part)
                         => (lambda (next-type)
                              (let (next-type (resolve-type stx next-type))
                                (with-syntax ((object
                                               (if nil-check?
                                                 `(check-nil! ,object)
                                                 object))
                                              (accessor (get-slot-accessor stx type part checked-receiver?)))
                                  (loop rest next-type
                                        #'(accessor object)
                                        (!class-slot-checked-mutator-contract? type part)
                                        (!class-slot-nullable? type part)
                                        #f)))))
                        (else
                         (raise-syntax-error #f "unresolved dotted setter; unknown type for slot" stx #'id part))))
                      ((interface-info? type)
                       (raise-syntax-error #f "illegal dotted setter; interface has no slots" stx #'id))
                      (else
                       (raise-syntax-error #f "unexpected type" stx type))))))))
          (else
           ;; no type info for base of dots, dispatch to set!
           (expand-set! stx)))))
      ((_ target value)
       (expand-set! stx)))))

(module ContractRules
  (export #t)

  (defrule (maybe pred)
    (? (or not pred)))

  (defrule (in-range? start end)
    (lambda (o)
      (and (fixnum? o)
           (fx>= o start)
           (fx< o end))))

  (defrule (in-range-inclusive? start end)
    (lambda (o)
      (and (fixnum? o)
           (fx<= start o end))))

  (defrule (list-of? pred)
    (lambda (o)
      (and (list? o)
           (andmap pred o))))

  (defrule (one-of val ...)
    (lambda (o)
      (or (eq? o `val) ...))))


(import Using ContractRules)

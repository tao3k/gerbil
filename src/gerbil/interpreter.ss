;;; -*- Gerbil -*-
;;; Check expanded source before lowering it for Gambit's evaluator.
prelude: "core"
package: gerbil

(import "expander" "expander/bootstrap"
        "compiler/base" "compiler/method" "compiler/contract")
(export interpreter-compile)

;; Each module or transformer is checked when the expander evaluates it.
;; Visiting those bodies here would check them in the wrong context and
;; could change the module that a subsequent compilation sees.
(defcompile-method (collect-interpreter-calls visit: visit record: record guards: guards)
  (::interpreter-calls ::collect-proof-bindings)
  (record guards)
  final:
  (%#module        void-method)
  (%#begin-syntax  void-method)
  (%#define-syntax void-method)
  (%#begin-annotation record-return%)
  (%#call          record-call%))

(def (record-call% (self :- ::interpreter-calls) stx)
  (self.record stx)
  (apply-operands self stx))

;; A nominal result needs a check on each normal exit without evidence.
;; Synthetic and procedural contracts already have their own expansions.
(def (record-return% (self :- ::interpreter-calls) stx)
  (ast-case stx (@return)
    ((_ (@return type) _)
     (alet* ((meta (stx-e #'type))
             (_ (object? meta))
             (contract (method-ref meta ':return-contract))
             (check (contract meta)))
       (hash-put! self.guards stx (cons meta check))))
    (_ (void)))
  (apply-begin-annotation% self stx))

(defcompile-method (guard-interpreter-calls guards: guards result: result)
  (::interpreter-guards ::component-guards)
  (result)
  final:
  (%#module        identity-method)
  (%#begin-syntax  identity-method)
  (%#define-syntax identity-method)
  (%#begin-annotation guard-return%))

;; Push the obligation through tail contexts. In particular a recursive
;; branch must not return through a check belonging to the other branch.
;; The ordinary transform still visits every operand and nested procedure.
(def (guard-return% (self :- ::interpreter-guards) stx)
  (def (rewrite expr) (compile-e self expr))
  (def (guard meta check body)
    (def (matches? other)
      (and other (or (eq? meta other) {:same-type? meta other})))
    (let tail ((expr body))
      (ast-case expr (%#begin %#if %#begin-annotation)
        ((%#if test yes no)
         (xform-wrap-source ['%#if (rewrite #'test) (tail #'yes) (tail #'no)] expr))
        ((%#begin step ... result)
         (xform-wrap-source ['%#begin (map rewrite #'(step ...)) ... (tail #'result)] expr))
        ((form ((hd rhs) ...) result)
         (memq (stx-e #'form) '(%#let-values %#letrec-values %#letrec*-values))
         (with-syntax (((rhs ...) (map rewrite #'(rhs ...)))
                       (result (tail #'result)))
           (xform-wrap-source #'(form ((hd rhs) ...) result) expr)))
        ((%#begin-annotation (tag type) _)
         (and (memq (stx-e #'tag) '(@type @return)) (matches? (stx-e #'type)))
         (rewrite expr))
        ((%#begin-annotation annotation result)
         (xform-wrap-source ['%#begin-annotation #'annotation (tail #'result)] expr))
        (_
         (if (matches? (self.result expr))
           (rewrite expr)
           (xform-wrap-source (apply-value-check check (rewrite expr)) expr))))))
  (cond
   ((hash-get self.guards stx)
    => (lambda (entry)
         (ast-case stx ()
           ((_ _ body) (guard (car entry) (cdr entry) #'body)))))
   (else (xform-begin-annotation% self stx))))

(def (check-interpreted-source stx)
  (def sources (make-hash-table-eq))
  (def calls [])
  (def guards (make-hash-table-eq))
  (def results (make-hash-table-eq))

  ;; gxc indexes these rules while importing types. An interpreted form can
  ;; instead ask its operands for their declarations without loading any SSXI.
  (def (lookup-guard expr id args sources seen)
    (def (lookup meta project receiver)
      (ormap
       (lambda (rule)
         (with ([op _ arity 'component _ pos field . value] rule)
           (and (= pos receiver) (= arity (length args))
                (compile-free-identifier=? id op)
                (alet (contract (method-ref meta ':component-contract))
                  (component-guard contract meta receiver field value)))))
       (project meta)))
    (let lp ((rest args) (i 0))
      (and (pair? rest)
           (cond
            ((alet* ((meta (query (car rest) seen))
                     (project (method-ref meta ':type-operation-rules)))
               (lookup meta project i))
             => (lambda (guard) (hash-put! guards expr guard) guard))
            (else (lp (cdr rest) (fx1+ i)))))))

  (def (query expr seen)
    (query-declared-type expr sources: sources seen: seen
                         lookup: lookup-guard results: results))

  ;; A private entry may have no signature, but its lambda still checks
  ;; @return. For a separately defined procedure require an actual result
  ;; declaration. Instantiating an erased T at a call proves no runtime test.
  (def (result expr)
    (def (declared id)
      (alet (binding (compile-resolve-identifier id))
        (and (runtime-binding? binding) (runtime-binding-type binding))))
    (ast-case expr (%#call %#ref)
      ((%#call (%#ref id) . _)
       (or (alet (rhs (hash-get sources (identifier-symbol #'id)))
             (ast-case rhs (%#lambda %#begin-annotation @return)
               ((%#lambda _ (%#begin-annotation (@return type) _)) (stx-e #'type))
               (_ #f)))
           (alet* ((type (hash-get results expr))
                   (proc (declared #'id))
                   (returns (method-ref proc ':declared-results)))
             (and (memq type (returns proc)) type))))
      ((%#ref id) (declared #'id))
      (_ #f)))

  ;; Follow immutable aliases, including forward references within a group.
  (def (visit hd rhs)
    (ast-case hd ()
      ((id)
       (when (and (identifier? #'id) (not (mutable-binding? #'id)))
         (hash-put! sources (identifier-symbol #'id) rhs)))
      (_ (void))))

  (collect-interpreter-calls stx visit: visit guards: guards
                             record: (lambda (expr) (set! calls (cons expr calls))))
  (for-each (cut query <> []) calls)
  (if (zero? (hash-length guards))
    stx
    (guard-interpreter-calls stx guards: guards result: result)))

;; Leaf core forms carry no calls or @return annotations, so checking them is
;; a no-op; avoid allocating a symbol table and checker hash tables on every
;; compile-time property or datum evaluation.
(def (interpreter-leaf-form? stx)
  (and (not (syntax-wrap? stx))
       (let (e (stx-e stx))
         (and (pair? e)
              (let (cdr-stx (cdr e))
                (and (not (syntax-wrap? cdr-stx))
                     (let ((hd (stx-e (car e)))
                           (tl (stx-e cdr-stx)))
                       (and (pair? tl)
                            (null? (stx-e (cdr tl)))
                            (or (eq? hd '%#ref)
                                (eq? hd '%#quote)
                                (eq? hd '%#quote-syntax))))))))))

(def (interpreter-compile stx)
  (if (interpreter-leaf-form? stx)
    (bootstrap-compile stx)
    (parameterize ((current-compile-symbol-table (make-symbol-table)))
      (bootstrap-compile (check-interpreted-source stx)))))

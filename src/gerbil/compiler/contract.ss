;;; Declared component contracts shared by the interpreter and compiler.
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" HashTable hash-get hash-put! hash-key?)
        "../expander" "base" "method")
(export query-declared-type component-guard apply-component-guards apply-value-check
        ::component-guards ::component-guards-bind-methods!)

;; Only an explicit contract constrains future writes. In particular, the
;; initial contents of an ordinary box or pair give no such guarantee.
(defcompile-method (query-declared-type sources: sources seen: seen lookup: lookup results: results)
  (::declared-value-type ::false)
  ((sources : HashTable) seen lookup results)
  final:
  (%#ref              declared-value-ref%)
  (%#call             declared-value-call%)
  (%#begin-annotation declared-value-annotation%)
  (%#begin            apply-last-begin%)
  (%#if               declared-value-if%)
  (%#let-values       apply-body-last-let-values%)
  (%#letrec-values    apply-body-last-let-values%)
  (%#letrec*-values   apply-body-last-let-values%))

;; A write through a conditional receiver needs a contract common to both
;; possible objects. Ask the prelude to compare structural declarations.
(def (declared-value-if% self stx)
  (ast-case stx ()
    ((_ _ yes no)
     (alet* ((left (compile-e self #'yes)) (right (compile-e self #'no)))
       (and (or (eq? left right)
                (alet (same? (method-ref left ':same-type?))
                  (same? left right)))
            left)))))

;; Prefer the binding's declared type. Follow a known initializer when needed,
;; stopping at cycles in the chain of aliases.
(def (declared-value-ref% (self :- ::declared-value-type) stx)
  (ast-case stx ()
    ((_ id)
     (alet (binding (compile-resolve-identifier #'id))
       (and (runtime-binding? binding)
            (or (runtime-binding-type binding)
                (alet* ((name (identifier-symbol #'id))
                        (rhs (hash-get self.sources name)))
                  (and (not (memq name self.seen))
                       (query-declared-type rhs sources: self.sources seen: (cons name self.seen)
                                            lookup: self.lookup results: self.results)))))))))

;; The interpreter queries every call. Nested applications can also request
;; their operands' results, including the absence of a declaration. gxc starts
;; at indexed operations and can omit the per-form results table.
(def (declared-value-call% (self :- ::declared-value-type) stx)
  (cond
   (self.results
    => (lambda (results)
         (if (hash-key? results stx)
           (hash-get results stx)
           (let (type (query-declared-call-result self stx))
             (hash-put! results stx type)
             type))))
   (else (query-declared-call-result self stx))))

;; Recover the declared result of an accessor or a call to a stable procedure.
;; Keep keyword positions intact for the arm selection protocol.
(def (query-declared-call-result (self :- ::declared-value-type) stx)
  (ast-case stx (%#ref)
    ((_ (%#ref id) args ...)
     (and (not (mutable-binding? #'id))
          (or (alet (guard (self.lookup stx #'id #'(args ...) self.sources self.seen))
                (and (not (car guard)) (cadr guard)))
              (alet* ((proc (compile-e self #'(%#ref id)))
                      (result (method-ref proc ':declared-call-result)))
                (def (operand arg)
                  (ast-case arg (%#quote)
                    ((%#quote key) (keyword? (stx-e #'key)) #'key)
                    (_ arg)))
                (result proc stx (map operand #'(args ...)) (cut compile-e self <>))))))
    (_ #f)))

;; Accept a type object supplied by @type. Other annotations do not introduce a
;; new declaration for the value.
(def (declared-value-annotation% self stx)
  (ast-case stx (@type)
    ((_ (@type t) body)
     (let (meta (stx-e #'t))
       (and (object? meta) (method-ref meta ':type) meta)))
    ((_ _ body) (compile-e self #'body))))

;; A store carries the operand positions and the receiver declaration. For a
;; read, only the result needs checking. Delay expansion until we rewrite it.
(def (component-guard contract meta receiver field value)
  (alet (guard (contract meta field))
    (cons (and (pair? value) [(car value) receiver meta]) guard)))

;; Revisit the tree only when collection found sites that require checks. Node
;; identity pairs each call with its contract.
(defcompile-method (apply-component-guards guards: guards)
  (::component-guards ::basic-xform)
  ((guards : HashTable))
  (%#call guard-component-call%))

;; Inline the expanded unary contract with a single evaluation of its input.
(def (apply-value-check expand-check expr)
  (ast-case (expand-check) (%#lambda)
    ((%#lambda (id) body) ['%#let-values [[#'(id) expr]] #'body])))

;; Check a projected value on read or the incoming component on write. Bind
;; arguments once and retain the operation's identity so the proof pass can
;; remove redundant checks or invalidate facts about the receiver.
(def (guard-component-call% (self :- ::component-guards) stx)
  (cond
   ((hash-get self.guards stx)
    => (lambda (guard)
         (with ([store meta . expand-check] guard)
           (def (check expr) (apply-value-check expand-check expr))
           (ast-case stx ()
             ((_ op arg ...)
              (let (args (map (cut compile-e self <>) #'(arg ...)))
                (xform-wrap-source
                 (if store
                   ;; All operands run before checking the value to store.
                   (with ([value receiver owner] store)
                     (let* ((ids (map (lambda (_) (generate-runtime-temporary)) args))
                            (refs (map (lambda (id) ['%#ref id]) ids))
                            (indices (iota (length args))))
                       ['%#begin-annotation ['@component-write receiver owner]
                        ['%#let-values
                         (map (lambda (id arg i)
                                [[id] (if (= i value) ['%#begin-annotation ['@checked-cast meta] arg] arg)])
                           ids args indices)
                         ['%#call #'op (map (lambda (ref i) (if (= i value) (check ref) ref)) refs indices) ...]]]))
                   ['%#begin-annotation ['@component-read meta]
                    (check ['%#call #'op args ...])])
                 stx)))))))
   (else (xform-call% self stx))))

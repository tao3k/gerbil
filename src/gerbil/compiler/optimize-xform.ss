;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler optimization passes
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" hash-get hash-put! hash-update!)
        "../core/expander"
        "../expander"
        "base"
        "method"
        "compile"
        "optimize-base")
(export #t)

;; Rename resolved uses of one binding, including writes. Comparing bindings
;; keeps a shadowing declaration with the same spelling independent.
(defcompile-method (apply-expression-subst id: id new-id: new-id)
  (::expression-subst ::basic-xform-expression)
  (id new-id)
  final:
  (%#begin xform-begin%)
  (%#ref   expression-subst-ref%)
  (%#set!  expression-subst-setq%))

;; Rename several bindings simultaneously. Each occurrence is looked up once in
;; the original substitution list.
(defcompile-method (apply-expression-subst* subst: subst)
  (::expression-subst* ::basic-xform-expression)
  (subst)
  final:
  (%#begin xform-begin%)
  (%#ref   expression-subst*-ref%)
  (%#set!  expression-subst*-setq%))

;; Replace reads with arbitrary expressions during inlining. A substitution
;; cannot serve as the destination of an assignment.
(defcompile-method (apply-inline-subst subst: subst)
  (::inline-subst ::basic-xform-expression)
  (subst)
  final:
  (%#begin xform-begin%)
  (%#ref   inline-subst-ref%)
  (%#set!  inline-subst-setq%))

;; Short-circuit a search on the first non-false answer. Subclasses supply the
;; terminals of interest and inherit traversal of compound expressions.
;; method to find expressions
(defcompile-method #f (::find-expression ::false-expression) ()
  (%#begin                   find-body%)
  (%#begin-annotation        apply-begin-annotation%)
  (%#lambda                  apply-body-lambda%)
  (%#case-lambda             find-case-lambda%)
  (%#let-values              find-let-values%)
  (%#letrec-values           find-let-values%)
  (%#letrec*-values          find-let-values%)
  (%#call                    find-body%)
  (%#call-unchecked          find-body%)
  (%#if                      find-body%)
  (%#set!                    apply-body-setq%)
  (%#struct-instance?        find-body%)
  (%#struct-direct-instance? find-body%)
  (%#struct-ref              find-body%)
  (%#struct-set!             find-body%)
  (%#struct-direct-ref       find-body%)
  (%#struct-direct-set!      find-body%)
  (%#struct-unchecked-ref    find-body%)
  (%#struct-unchecked-set!   find-body%))

;; Search compiled code at its definition phase, including nested modules.
(defcompile-method #f (::find-code ::find-expression ::false-special-form) ()
  (%#module        apply-module%)
  (%#begin-syntax  find-begin-syntax%)
  (%#define-syntax apply-define-syntax%)
  (%#define-values apply-define-values%))

;; Find a read or write of any identifier in the supplied set, even inside a
;; nested procedure.
;; method to find references for certain ids
(defcompile-method (apply-find-var-refs ids: ids)
  (::find-var-refs ::find-code)
  (ids)
  final:
  (%#ref  find-var-refs-ref%)
  (%#set! find-var-refs-setq%))

;; Count occurrences by runtime name. The counts distinguish one use from
;; repeated references to the same binding.
;; method to collect runtime references
(defcompile-method (apply-collect-runtime-refs table: table)
  (::collect-runtime-refs ::collect-expression-refs)
  ()
  final:
  (%#ref  collect-runtime-refs-ref%)
  (%#set! collect-runtime-refs-setq%))

;;; Binding declarations from the expanded source
(def (collect-declared-type! id bind)
  (alet* ((_ (runtime-binding? bind))
          ;; An incoming formal still has to pass its entry checks. Its
          ;; declaration describes the call contract, not evidence at entry.
          (_ (not (and (binding-properties bind) (pgetq formal: (binding-properties bind)))))
          (meta (runtime-binding-type bind))
          (_ (method-ref meta ':type)))
    (let* ((key (identifier-symbol id))
           (table (current-compile-local-type)))
      (unless (hash-get table key)
        (hash-put! table key (optimizer-admit-type id meta))))))

;; Admit the declared type on demand when visiting a reference to its binding.
(def (collect-declared-reference% self stx)
  (ast-case stx ()
    ((_ id)
     (collect-declared-type! #'id (compile-resolve-identifier #'id)))))

;;; apply-subst-refs
;; Rename the matching reference while retaining the source of the use.
(def (expression-subst-ref% (self :- ::expression-subst) stx)
  (ast-case stx ()
    ((_ xid)
     (if (compile-free-identifier=? #'xid self.id)
       (xform-wrap-source
        ['%#ref self.new-id]
        stx)
       stx))))

;; Use the first matching binding pair and leave the replacement untouched.
(def (expression-subst*-ref% (self :- ::expression-subst*) stx)
  (ast-case stx ()
    ((_ xid)
     (cond
      ((find (lambda (sub) (compile-free-identifier=? #'xid (car sub)))
             self.subst)
       => (lambda (sub)
            (xform-wrap-source
             ['%#ref (cdr sub)]
             stx)))
      (else stx)))))

;; Rename the destination independently of any occurrences in the value.
(def (expression-subst-setq% (self :- ::expression-subst) stx)
  (ast-case stx ()
    ((_ xid expr)
     (let ((new-expr (compile-e self #'expr))
           (new-xid
            (if (compile-free-identifier=? #'xid self.id)
              self.new-id
              #'xid)))
       (xform-wrap-source
        ['%#set! new-xid new-expr]
        stx)))))

;; Apply the same substitution list to writes and reads in the initializer.
(def (expression-subst*-setq% (self :- ::expression-subst*) stx)
  (ast-case stx ()
    ((_ xid expr)
     (let ((new-expr (compile-e self #'expr))
           (new-xid
            (cond
             ((find (lambda (sub) (compile-free-identifier=? #'xid (car sub)))
                    self.subst)
              => cdr)
             (else #'xid))))
       (xform-wrap-source
        ['%#set! new-xid new-expr]
        stx)))))


;;; apply-inline-subst
;; Splice the replacement expression at the reference's source location.
(def (inline-subst-ref% (self :- ::inline-subst) stx)
  (ast-case stx ()
    ((_ xid)
     (cond
      ((find (lambda (sub) (compile-free-identifier=? #'xid (car sub)))
             self.subst)
       => (lambda (sub)
            (xform-wrap-source
	     (cdr sub)
	     stx)))
      (else stx)))))

;; Reject writes to substituted formals. Other assignments can still contain
;; reads that need substitution.
(def (inline-subst-setq% (self :- ::inline-subst) stx)
  (ast-case stx ()
    ((_ xid expr)
     (if (find (lambda (sub) (compile-free-identifier=? #'xid (car sub)))
	       self.subst)
       (raise-compile-error "mutating inline substitution" stx #'xid)
       (xform-wrap-source
	['%#set! #'xid (compile-e self #'expr)]
	stx)))))

;;; apply-collect-runtime-refs
;; Count this occurrence even when the name already has a table entry.
(def (collect-runtime-refs-ref% (self :- ::collect-runtime-refs) stx)
  (ast-case stx ()
    ((_ id)
     (let (eid (identifier-symbol #'id))
       (hash-update! self.table eid 1+ 0)))))

;; Count the write itself before traversing the value being assigned.
(def (collect-runtime-refs-setq% (self :- ::collect-runtime-refs) stx)
  (ast-case stx ()
    ((_ id expr)
     (let (eid (identifier-symbol #'id))
       (hash-update! self.table eid 1+ 0)
       (compile-e self #'expr)))))

;;; ::find-expression
;; Return the first match among the children in source order.
(def (find-body% self stx)
  (ast-case stx ()
    ((_ expr ...)
     (ormap (cut compile-e self <>) #'(expr ...)))))

;; Resolve names one phase higher while searching transformer code.
(def (find-begin-syntax% self stx)
  (parameterize ((current-expander-phi (fx1+ (current-expander-phi))))
    (find-body% self stx)))

;; Search each arm's body, skipping the identifiers introduced by its formals.
(def (find-case-lambda% self stx)
  (ast-case stx ()
    ((_ (_ body) ...)
     (ormap (cut compile-e self <>) #'(body ...)))))

;; Search initializer expressions first and then the body. The binding patterns
;; are declarations.
(def (find-let-values% self stx)
  (ast-case stx ()
    ((_ ((bind expr) ...) body)
     (or (ormap (cut compile-e self <>) #'(expr ...))
         (compile-e self #'body)))))

;;; apply-find-var-refs
;; Return the matching identifier so the caller can tell which binding was
;; found.
(def (find-var-refs-ref% (self :- ::find-var-refs) stx)
  (ast-case stx ()
    ((_ id)
     (find (cut compile-free-identifier=? #'id <>) self.ids))))

;; A matching destination suffices. Otherwise search the stored expression.
(def (find-var-refs-setq% (self :- ::find-var-refs) stx)
  (ast-case stx ()
    ((_ id expr)
     (or (find (cut compile-free-identifier=? #'id <>) self.ids)
         (compile-e self #'expr)))))

;;; -*- Gerbil -*-
;;; © vyzo
;;; gerbil core prelude: contract class metadata and synchronization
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
        (phi: +1 (import: ClassMeta)))

(module ClassMetaState
  (export #t)
  (def __class-meta-mutex (make-mutex 'core/class-meta)))

(module ClassMeta
  (export #t (import: ClassMetaState))
  (import ClassMetaState (phi: +1 ClassMetaState) "../expander" "../mop" MOP-2 MOP-3)
  (def (!class-precedence-list klass)
    (or (with-lock __class-meta-mutex
          (lambda () (!class-type-precedence-list klass)))
        (let* (((values precedence-list base-struct)
                (c4-linearize [] (!class-type-super klass)
                              get-precedence-list:
                              (lambda (klass-id)
                                (cons klass-id (!class-precedence-list (syntax-local-value klass-id))))
                              struct:
                              (lambda (klass-id)
                                (!class-type-struct? (syntax-local-value klass-id)))
                              eq: free-identifier=?
                              get-name: stx-e))
               (precedence-list
                (cond
                 ((memq (!class-type-id klass) '(t object class))
                  precedence-list)
                 ((member ':object precedence-list free-identifier=?)
                  precedence-list)
                 ((!class-type-system? klass)
                  (if (member ':t precedence-list free-identifier=?)
                    precedence-list
                    (append precedence-list [(core-quote-syntax ':t)])))
                 (else
                  (let loop ((tail precedence-list) (head []))
                    (match tail
                      ([hd . rest]
                       (if (free-identifier=? hd ':t)
                         (foldl cons (cons (core-quote-syntax ':object) tail) head)
                         (loop rest (cons hd head))))
                      (else
                       (foldl cons [(core-quote-syntax ':object)
                                    (core-quote-syntax ':t)]
                              head))))))))
          (with-lock __class-meta-mutex
            (lambda ()
              (or (!class-type-precedence-list klass)
                  (begin
                    (set! (!class-type-precedence-list klass) precedence-list)
                    precedence-list)))))))

  (defmethod {precedence-list class-type-info}
    !class-precedence-list)

  (begin-syntax
    (def (meta-object-methods! meta)
      (with-lock __class-meta-mutex
        (lambda ()
          (or (meta-object-methods meta)
              (let (tab (make-hash-table-eq))
                (set! (meta-object-methods meta) tab)
                tab)))))

    (def (meta-object-method-put! meta method proc)
      (with-lock __class-meta-mutex
        (lambda ()
          (let (tab (or (meta-object-methods meta)
                        (let (tab (make-hash-table-eq))
                          (set! (meta-object-methods meta) tab)
                          tab)))
            (hash-put! tab method proc))))))

  (def (meta-object-method-ref meta method)
    (with-lock __class-meta-mutex
      (lambda ()
        (alet (tab (meta-object-methods meta))
          (hash-get tab method)))))

  (def (get-meta-object-method meta method)
    (or (meta-object-method-ref meta method)
        (get-meta-object-method-mixin meta method)))

  (def (get-meta-object-method-mixin meta method)
    (cond
     ((method-ref meta 'precedence-list)
      => (lambda (get-precedence-list)
           (let loop ((rest (get-precedence-list meta)))
             (match rest
               ([klass . rest]
                (let (meta (syntax-local-value klass))
                  (or (and (meta-object? meta)
                           (meta-object-method-ref meta method))
                      (loop rest))))
               (else #f)))))
     (else #f)))

  (def (call-meta-object meta method . args)
    (cond
     ((get-meta-object-method meta method)
      => (lambda (proc)
           (apply proc meta args)))
     (else
      (error "missing meta object method" meta-object: meta method: 'method))))

  ;; meta object method dispatch
  (defsyntax-case @call-meta-object ()
    ((_ klass (method arg ...))
     (identifier? #'method)
     (let (meta (syntax-local-value #'klass false))
       (unless (meta-object? meta)
         (raise-syntax-error #f "not a meta-object" stx #'klass meta))
       #'(let (meta (syntax-local-value #'klass))
           (call-meta-object meta 'method arg ...)))))

  (defsyntax-case defmethod-for-meta ()
    ((_ klass (method arg ...) body rest ...)
     (identifier? #'method)
     (let (meta (syntax-local-value #'klass false))
       (unless (meta-object? meta)
         (raise-syntax-error #f "not a meta-object" stx #'klass meta))
       #'(begin-syntax
           (meta-object-method-put! (syntax-local-value #'klass)
                                    'method
                                    (lambda (arg ...) body rest ...)))))))


(import (phi: +1 ClassMeta))

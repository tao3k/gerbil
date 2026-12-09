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
  (def __class-meta-mutex (make-mutex 'core/class-meta))
  (def __class-meta-cpl-cell (vector (make-hash-table-symbolic)))
  (def __class-meta-methods-cell (vector (make-hash-table-symbolic)))

  ;; Use runtime Acquire/Release cell ops when linked; fall back to SeqCst
  ;; vector-cas! during early bootstrap before runtime/util exports them.
  (def __cm-cell-load
    (let ((fn (##global-var-ref (##make-global-var '__cow-cell-load))))
      (if (procedure? fn)
        fn
        (lambda (cell)
          (vector-cas! cell 0 #!unbound #!unbound)))))

  (def __cm-cell-store!
    (let ((fn (##global-var-ref (##make-global-var '__cow-cell-store!))))
      (if (procedure? fn)
        fn
        (lambda (cell val)
          (let lp ()
            (let ((cur (vector-cas! cell 0 #!unbound #!unbound)))
              (unless (eq? (vector-cas! cell 0 val cur) cur)
                (lp))))))))

  ;; Caller must hold `__class-meta-mutex`.
  (def (__cm-symbolic-cow-put! cell key val)
    (let* ((cur (__cm-cell-load cell))
           (nxt (make-hash-table-symbolic size: (fx+ (hash-length cur) 1))))
      (hash-for-each (lambda (k v) (hash-put! nxt k v)) cur)
      (hash-put! nxt key val)
      (__cm-cell-store! cell nxt)
      nxt)))

(module ClassMeta
  (export #t (import: ClassMetaState))
  (import ClassMetaState (phi: +1 ClassMetaState) "../expander" "../mop" MOP-2 MOP-3)
  (def (!class-precedence-list klass)
    (let* ((id (!class-type-id klass))
           (fast (and (symbol? id)
                      (hash-get (__cm-cell-load __class-meta-cpl-cell) id))))
      (if (and fast (eq? (car fast) klass))
        (cdr fast)
        (or (with-lock __class-meta-mutex
              (lambda ()
                (let ((existing (!class-type-precedence-list klass)))
                  (when (and existing (symbol? id))
                    (__cm-symbolic-cow-put! __class-meta-cpl-cell id (cons klass existing)))
                  existing)))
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
                     ((memq id '(t object class))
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
                  (let ((cpl (or (!class-type-precedence-list klass)
                                 (begin
                                   (set! (!class-type-precedence-list klass) precedence-list)
                                   precedence-list))))
                    (when (symbol? id)
                      (__cm-symbolic-cow-put! __class-meta-cpl-cell id (cons klass cpl)))
                    cpl))))))))

  (defmethod {precedence-list class-type-info}
    !class-precedence-list)

  (begin-syntax
    (def (meta-object-methods! meta)
      (with-lock __class-meta-mutex
        (lambda ()
          (or (meta-object-methods meta)
              (let (tab (make-hash-table-symbolic))
                (set! (meta-object-methods meta) tab)
                tab)))))

    (def (meta-object-method-put! meta method proc)
      (with-lock __class-meta-mutex
        (lambda ()
          (let* ((cur (meta-object-methods meta))
                 (nxt (make-hash-table-symbolic
                       size: (if cur (fx+ (hash-length cur) 1) 4))))
            (when cur
              (hash-for-each (lambda (k v) (hash-put! nxt k v)) cur))
            (hash-put! nxt method proc)
            (set! (meta-object-methods meta) nxt)
            (when (class-type-info? meta)
              (let ((id (!class-type-id meta)))
                (when (symbol? id)
                  (__cm-symbolic-cow-put! __class-meta-methods-cell id (cons meta nxt))))))))))

  (def (meta-object-method-ref meta method)
    (let ((id (and (class-type-info? meta) (!class-type-id meta))))
      (if (and (symbol? id) (symbol? method))
        (let ((fast (hash-get (__cm-cell-load __class-meta-methods-cell) id)))
          (if (and fast (eq? (car fast) meta))
            (hash-get (cdr fast) method)
            (with-lock __class-meta-mutex
              (lambda ()
                (let ((tab (meta-object-methods meta)))
                  (when tab
                    (__cm-symbolic-cow-put! __class-meta-methods-cell id (cons meta tab)))
                  (and tab (hash-get tab method)))))))
        (with-lock __class-meta-mutex
          (lambda ()
            (alet (tab (meta-object-methods meta))
              (hash-get tab method)))))))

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

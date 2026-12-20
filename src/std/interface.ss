;;; -*- Gerbil -*-
;;; © vyzo
;;; interface utilities
(export #t)

(defsyntax-case @implement ()
  ((_ Interface klass)
   (and (syntax-local-interface-info? #'Interface)
        (syntax-local-runtime-type-info? #'klass))
   (let ((iface-info (syntax-local-value #'Interface))
         (klass-info (syntax-local-value #'klass)))
     (with-syntax ((descriptor     (interface-info-interface-descriptor iface-info))
                   (instance-klass (!runtime-type-descriptor iface-info))
                   (object-klass   (!runtime-type-descriptor klass-info)))
       #'(create-prototype descriptor instance-klass object-klass))))
  ((_ Interface klass rest ...)
   #'(begin (@implement Interface klass)
            (@implement Interface rest ...)))
  ((_ Interface)
   #'(begin)))

(begin-syntax
  (def (check-interface! stx Interface)
    (unless (syntax-local-interface-info? Interface)
      (raise-syntax-error #f "not defined as an interface" stx Interface)))
  (def (check-type-info! stx klass)
    (unless (syntax-local-runtime-type-info? klass)
      (raise-syntax-error #f "not defined as a metatype" stx klass))))

(defsyntax-case implement ()
  ((_ Interface klass (method proc) ...)
   (and (identifier? #'Interface)
        (identifier? #'klass))
   (begin
     (check-interface! stx #'Interface)
     (check-type-info! stx #'klass)
     #'(begin
       (defmethod {method klass}
         proc
         interface: Interface)
       ...
       (@implement Interface klass))))
  ((_ (Interface (klass (method proc) ...) ...) ...)
   (and (andmap identifier? #'(Interface ...))
        (andmap (cut andmap identifier? <>)
                #'((klass ...) ...)))
   (begin
     (for-each (cut check-interface! stx <>)
               #'(Interface ...))
     (for-each (cut for-each (cut check-type-info! stx <>) <>)
               #'((klass ...) ...))
     (with-syntax
         (((methods ...)
           (let loop ((rest #'((Interface (klass (method proc) ...) ...) ...))
                      (methods []))
             (syntax-case rest ()
               (((Interface . klass-method-procs) . rest)
                (loop #'rest
                      (foldl
                        (lambda (klass-method-procs methods)
                          (with-syntax (((klass . method-procs) klass-method-procs))
                            (foldl
                              (lambda (method-proc methods)
                                (with-syntax (((method proc) method-proc))
                                  (cons #'(defmethod {method klass}
                                            proc
                                            interface: Interface)
                                        methods)))
                              methods #'method-procs)))
                        methods #'klass-method-procs)))
               (_ (reverse! methods))))))
       #'(begin methods ... (@implement Interface klass ...) ...))))
  ((_ Interface (klass (method proc) ...) ...)
   (and (identifier? #'Interface)
	(andmap identifier? #'(klass ...)))
   #'(implement (Interface (klass (method proc) ...) ...))))

(defsyntax-case @interface-descriptor ()
  ((_ Interface)
   (syntax-local-interface-info? #'Interface)
   (let (info (syntax-local-value #'Interface))
     (interface-info-interface-descriptor info))))

;; Let the prelude bind defaults and enforce the method contract before
;; dispatch. The prototype call works with either a raw or a wrapped receiver.
(defsyntax-case @call-interface-method ()
  ((_ Interface method obj arg ...)
   (begin
     (check-interface! stx #'Interface)
     (let* ((info (syntax-local-value #'Interface))
            (offset (interface-info-method-offset info (stx-e #'method))))
       (unless offset
         (raise-syntax-error #f "unknown interface method" stx #'Interface #'method))
       (with-syntax ((call (list-ref (interface-info-prototype-call-macros info)
                                     (fx- offset 2))))
         #'(call obj arg ...))))))

(defrules defcall-interface-method ()
  ((_ Interface method (proc obj arg ...))
   (def (proc obj arg ...)
     (@call-interface-method Interface method obj arg ...)))
  ((_ Interface method (proc obj arg ...) ~ Type)
   (def (proc obj arg ...) => Type
     (~ (@call-interface-method Interface method obj arg ...) Type))))

;; A "class interface" is a meta interface that applies on the class,
;; meaning methods are invoked with a nil/#f receiver (the prototype
;; has none).
;; which in Gerbil's object system means "just grab the prototype"...
;; USE WITH CARE.
(def (class-interface-prototype (klass          : :class)
				(descriptor     : interface-descriptor)
				(instance-class : :class))
  (let (tab (class-type-interface-table klass))
    (cond
     ((__prototype-table-get tab descriptor))
     (else
      (create-prototype descriptor instance-class klass)))))

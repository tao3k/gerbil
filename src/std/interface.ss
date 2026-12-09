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

(defsyntax-case @interface-method-offset ()
  ((_ Interface method)
   (and (syntax-local-interface-info? #'Interface)
        (identifier? #'method))
   (let ((method (stx-e #'method))
         (info (syntax-local-value #'Interface)))
     (cond
      ((interface-info-method-offset info method))
      (else
       (raise-syntax-error #f "unknown interface method" stx #'Interface method))))))

(def (__raise-missing-interface-prototype descriptor receiver method-name)
  (abort!
   (raise-cast-error 'apply-prototype-method "cannot create interface prototype"
                     interface: descriptor
                     object: receiver
                     method: method-name)))

;; Shared outlined method resolvers so defcall-interface-method and
;; @call-interface-method do not replicate the 6-branch @cast expansion and
;; raise-cast-error payload at every call site.
(def (__resolve-interface-method descriptor obj method-offset method-name)
  (@cast descriptor obj create-prototype
         (lambda (desc prototype receiver)
           (if prototype
             (let ()
               (declare (not safe))
               (values (##unchecked-structure-ref prototype method-offset #f method-name)
                       receiver))
             (__raise-missing-interface-prototype desc receiver method-name)))
         (lambda (iface-obj)
           (declare (not safe))
           (values (##unchecked-structure-ref iface-obj method-offset #f method-name)
                   (&interface-instance-object iface-obj)))))

(def (__try-resolve-interface-method descriptor obj method-offset method-name)
  (@cast descriptor obj try-create-prototype
         (lambda (_desc prototype receiver)
           (if prototype
             (let ()
               (declare (not safe))
               (values (##unchecked-structure-ref prototype method-offset #f method-name)
                       receiver))
             (values #f receiver)))
         (lambda (iface-obj)
           (declare (not safe))
           (values (##unchecked-structure-ref iface-obj method-offset #f method-name)
                   (&interface-instance-object iface-obj)))))

(defrule (@apply-prototype-method method-name method-offset arg ...)
  (lambda (descriptor prototype receiver)
    (if prototype
      (let ()
        (declare (not safe))
        (let (method
              (##unchecked-structure-ref
               prototype
               method-offset
               #f 'method-name))
          (method receiver arg ...)))
      (__raise-missing-interface-prototype descriptor receiver 'method-name))))

(defrule (@apply-prototype-method/fallback method-name method-offset fallback arg ...)
  (lambda (descriptor prototype receiver)
    (if prototype
      (let ()
        (declare (not safe))
        (let (method
              (##unchecked-structure-ref
               prototype
               method-offset
               #f 'method-name))
          (method receiver arg ...)))
      (fallback receiver arg ...))))

(defrule (@apply-prototype-method/object method-name method-offset arg ...)
  (lambda (obj)
    (declare (not safe))
    (let* ((receiver (&interface-instance-object obj))
           (method
            (##unchecked-structure-ref
             obj
             method-offset
             #f 'method-name)))
      (method receiver arg ...))))

(defrule (%dispatch-interface-method descriptor obj method-name method-offset arg ...)
  (let (($desc descriptor)
        ($obj  obj))
    (if (and (##structure? $obj)
             (##eq? (##type-id (##structure-type $obj))
                    (##type-id (&interface-descriptor-type $desc))))
      (let ()
        (declare (not safe))
        (let (($receiver (&interface-instance-object $obj))
              ($method   (##unchecked-structure-ref $obj method-offset #f 'method-name)))
          ($method $receiver arg ...)))
      (let-values ((($method $receiver)
                    (__resolve-interface-method $desc $obj method-offset 'method-name)))
        ($method $receiver arg ...)))))

(defrule (%dispatch-interface-method/fallback descriptor obj method-name method-offset fallback arg ...)
  (let (($desc descriptor)
        ($obj  obj))
    (if (and (##structure? $obj)
             (##eq? (##type-id (##structure-type $obj))
                    (##type-id (&interface-descriptor-type $desc))))
      (let ()
        (declare (not safe))
        (let (($receiver (&interface-instance-object $obj))
              ($method   (##unchecked-structure-ref $obj method-offset #f 'method-name)))
          ($method $receiver arg ...)))
      (let-values ((($method $receiver)
                    (__try-resolve-interface-method $desc $obj method-offset 'method-name)))
        (if $method
          ($method $receiver arg ...)
          (fallback $receiver arg ...))))))

;; TODO extract interface method signature and check/set argument contracts
(defrule (@call-interface-method Interface method obj arg ...)
  (%dispatch-interface-method
   (@interface-descriptor Interface)
   obj
   method
   (@interface-method-offset Interface method)
   arg ...))

;; TODO extract interface method signature and check/set argument contracts
(defrules defcall-interface-method ()
  ((_ Interface method (proc obj arg ...))
   (def (proc obj arg ...)
     (%dispatch-interface-method
      (@interface-descriptor Interface)
      obj
      method
      (@interface-method-offset Interface method)
      arg ...)))
  ((_ Interface method (proc obj arg ...) ~ Type)
   (def (proc obj arg ...) => Type
     (~ (%dispatch-interface-method
         (@interface-descriptor Interface)
         obj
         method
         (@interface-method-offset Interface method)
         arg ...)
        Type))))

;; TODO extract interface method signature and check/set argument contracts
(defrules defcall-interface-method/fallback ()
  ((_ Interface method (proc obj arg ...) fallback)
   (def (proc obj arg ...)
     (%dispatch-interface-method/fallback
      (@interface-descriptor Interface)
      obj
      method
      (@interface-method-offset Interface method)
      fallback
      arg ...)))
  ((_ Interface method (proc obj arg ...) fallback ~ Type)
   (def (proc obj arg ...) => Type
     (~ (%dispatch-interface-method/fallback
         (@interface-descriptor Interface)
         obj
         method
         (@interface-method-offset Interface method)
         fallback
         arg ...)
        Type))))

;; A "class interface" is a meta interface that applies on the class,
;; meaning methods are invoked with a nil/#f receiver (the prototype
;; has none).
;; which in Gerbil's object system means "just grab the prototype"...
;; USE WITH CARE.
(def (class-interface-prototype (klass          : class)
				(descriptor     : interface-descriptor)
				(instance-class : class))
  (let* ((tab (class-type-interface-table klass))
         (proto (__prototype-table-get tab descriptor)))
    (if (and proto (not (void? proto)))
      proto
      (create-prototype descriptor instance-class klass))))

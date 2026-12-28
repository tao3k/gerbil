;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil interfaces
prelude: "../core"
package: gerbil/runtime
namespace: #f

(import "gambit" "util" "table" "mop" "error")
(export #t)

;; interface related errors
(defclass (CastError Error) ()
  constructor: :init!)

(defmethod {:init! CastError}
  Error:::init!)

(def (raise-cast-error where message . irritants)
  (raise
   (CastError message  where: where irritants: irritants)))

(def interface-cast-error? CastError?)

;; base type for all interface instances
(defstruct interface-instance (object)
  print: (object))

;; interface meta descriptor
(defstruct interface-descriptor
  (type methods
   (index : :fixnum))
  final: #t
  print: (type index)
  constructor: :init!)

(def __next-interface-index 0
  : :fixnum)
(def __next-interface-index-lock (__make-inline-lock))
(def (__get-next-interface-index)
  (__do-inline-lock! __next-interface-index-lock
    (let (index __next-interface-index)
      (set! __next-interface-index (fx+ index 1))
      index)))

(defmethod {:init! interface-descriptor}
  (lambda (self type methods)
    (set! self.type type)
    (set! self.methods methods)
    (set! self.index (__get-next-interface-index))))

(defstruct prototype-table (lock table)
  final: #t
  constructor: :init!)

(defmethod {:init! prototype-table}
  (lambda (self)
    (set! self.lock  (__make-inline-lock))
    (set! self.table (make-vector __next-interface-index #f))))

(def (__prototype-table-get (prototable :- prototype-table)
                            (descriptor :- interface-descriptor))
  (declare (not safe) (not interrupts-enabled))
  (let ((tab   prototable.table)
        (index descriptor.index))
    (if (< index (vector-length tab))
      (vector-ref tab index)
      #f)))

(def (__prototype-table-set! (prototable :- prototype-table)
                             (descriptor :- interface-descriptor)
                             prototype)
  (declare (not safe))
  (let ((lock  prototable.lock)
        (index descriptor.index))
    (__do-inline-lock! lock
      (let (tab prototable.table)
        (if (< index (vector-length tab))
          (vector-set! tab index prototype)
          (let (new-size __next-interface-index)
            (if (< index new-size)
              (let (new-tab (make-vector new-size #f))
                (subvector-move! tab 0 (vector-length tab) new-tab 0)
                (vector-set! new-tab index prototype)
                (set! prototable.table new-tab))
              (error "interface index out of range" interface: descriptor index: index max-index: new-size))))))))

(def (interface-subclass? klass)
  (alet (super (##type-super klass))
    ;; A native descriptor's parent can itself be a Gambit type.
    (__substruct? super interface-instance::t)))

(def (class-type-interface-table klass)
  (cond
   ((&class-type-interface klass))
   (else
    (let (tab (make-prototype-table))
      (let ()
        (declare (not interrupts-enabled))
        (__lock-inline! __next-interface-index-lock)
        (let (existing (&class-type-interface klass))
          (if existing
            (begin
              (__unlock-inline! __next-interface-index-lock)
              existing)
            (begin
              (set! (&class-type-interface klass) tab)
              (__unlock-inline! __next-interface-index-lock)
              tab))))))))

(defrules do-create-prototype ()
  ((_ descriptor klass obj-klass continue fail!)
   (let (method-table (specialize-class obj-klass))
     (let loop ((count 0 :- :fixnum)
                (rest (&interface-descriptor-methods descriptor))
                (methods []))
       (match rest
         ([method-spec . rest]
          (cond
           ((pair? method-spec)
            (let loop-inner ((methods-rest method-spec))
              (match methods-rest
                ([method-name . methods-rest]
                 (cond
                  ((symbolic-table-ref method-table method-name #f)
                   => (lambda (method) (loop (+ count 1) rest (cons method methods))))
                  (else
                   (loop-inner methods-rest))))
                (else
                 (let (tab (class-type-interface-table obj-klass))
                   (__prototype-table-set! tab descriptor #!void)
                   (fail! method-spec))))))
           ((symbolic-table-ref method-table method-spec #f)
            => (lambda (method) (loop (+ count 1) rest (cons method methods))))
           (else
            (let (tab (class-type-interface-table obj-klass))
              (__prototype-table-set! tab descriptor #!void)
              (fail! method-spec)))))
         (else
          (let (prototype (__make-object klass (##fx+ count 2)))
            (let loop ((off (+ count 1) :- :fixnum)
                       (rest methods))
              (match rest
                ([method . rest]
                 (##unchecked-structure-set! prototype method off klass #f)
                 (loop (- off 1) rest))
                (else
                 (let (tab (class-type-interface-table obj-klass))
                   (__prototype-table-set! tab descriptor prototype)
                   (continue prototype))))))))))))

(def (create-prototype descriptor klass obj-klass)
  (do-create-prototype
   descriptor klass obj-klass
   (lambda (prototype) prototype)
   (lambda (method)
     (abort!
      (raise-cast-error 'create-prototype "cannot create interface prototype; missing method"
                        interface: descriptor
                        class: obj-klass
                        method: method)))))

(def (try-create-prototype descriptor klass obj-klass)
  (do-create-prototype
   descriptor klass obj-klass
   (lambda (prototype) prototype)
   (lambda (method) #f)))

;; A cached failure has no method name. Strict callers retry on that path
;; so create-prototype reports the same missing method as on the first cast.
(defrule (@require-prototype descriptor prototype receiver)
  (or prototype
      (create-prototype descriptor (&interface-descriptor-type descriptor)
                        (class-of receiver))))

(defrule (@cast-adapt descriptor klass obj obj-klass do-prototype do-instance retry)
  (cond
   ((interface-instance? obj)
    ;; An interface shell can implement another interface itself. Cache misses
    ;; on the shell before retrying with its underlying object.
    (let loop-interface ((iface-klass obj-klass))
      (if iface-klass
        (let (tab (class-type-interface-table iface-klass))
          (cond
           ((__prototype-table-get tab descriptor)
            => (lambda (prototype)
                 (if (void? prototype)
                   (loop-interface (##type-super iface-klass))
                   (do-instance descriptor prototype obj))))
           ((try-create-prototype descriptor klass iface-klass)
            => (lambda (prototype)
                 (do-instance descriptor prototype obj)))
           (else
            (loop-interface (##type-super iface-klass)))))
        (retry (&interface-instance-object obj)))))
   (else
    (let (tab (class-type-interface-table obj-klass))
      (cond
       ((__prototype-table-get tab descriptor)
        => (lambda (prototype)
             (do-instance descriptor (and (not (void? prototype)) prototype) obj)))
       ((do-prototype descriptor klass obj-klass)
        => (lambda (prototype)
             (do-instance descriptor prototype obj)))
       (else
        (do-instance descriptor #f obj)))))))

(defrule (@cast descriptor obj do-prototype do-instance do-object)
  (let* ((klass (&interface-descriptor-type descriptor))
         (klass-id (##type-id klass)))
    (let loop ((obj obj))
      (declare (not interrupts-enabled))
      (let (obj-klass (class-of obj))
        (if (##eq? klass-id (##type-id obj-klass))
          (do-object obj)
          (@cast-adapt descriptor klass obj obj-klass do-prototype do-instance loop))))))

(defrule (defcast cast-it do-prototype do-instance do-object)
  (def (cast-it descriptor obj)
    (@cast descriptor obj do-prototype do-instance do-object)))

;; cast an object to an interface, creating an instance from the prototype
(defrule (@cast-or-adapt descriptor obj)
  (if (##structure-direct-instance-of? obj (##type-id (&interface-descriptor-type descriptor)))
    obj
    (cast-adapt descriptor obj)))

(def (cast descriptor obj)
  (declare (not interrupts-enabled))
  (@cast-or-adapt descriptor obj))

;; The exemplar selects the concrete interface, even when two wrappers
;; around the same receiver instantiate the same template arguments.
(def (cast-to (exemplar : interface-instance) obj)
  (let* ((klass (class-of exemplar))
         (descriptor (agetq interface-descriptor: (class-type-properties klass))))
    (if (and (interface-descriptor? descriptor) (eq? (&interface-descriptor-type descriptor) klass))
      (cast descriptor obj)
      (raise-cast-error 'cast-to "expected a concrete interface instance" exemplar: exemplar))))

;; The caller has ruled out an exact wrapper. Unwrapping a different
;; interface starts a new cast, since the inner object may already match.
(def (cast-adapt descriptor obj)
  (declare (not interrupts-enabled))
  (let ((klass (&interface-descriptor-type descriptor))
        (obj-klass (class-of obj)))
    (if (class-type-abstract? klass)
      (if (struct-instance? klass obj) obj
        (raise-cast-error 'cast "expected an instance of the abstract interface" klass obj))
      (@cast-adapt descriptor klass obj obj-klass create-prototype
        (lambda (descriptor prototype receiver)
          (let (instance (##structure-copy (@require-prototype descriptor prototype receiver)))
            (##unchecked-structure-set! instance receiver 1 #f 'cast)
            instance))
        (lambda (inner) (@cast-or-adapt descriptor inner))))))

;; try to cast an object to an interface
(def (try-cast descriptor obj)
  (declare (not interrupts-enabled))
  (let (klass (&interface-descriptor-type descriptor))
    (cond
     ((##structure-direct-instance-of? obj (##type-id klass)) obj)
     ((class-type-abstract? klass) (and (struct-instance? klass obj) obj))
     (else
      (let (obj-klass (class-of obj))
        (@cast-adapt descriptor klass obj obj-klass try-create-prototype
          (lambda (descriptor prototype receiver)
            (and prototype
                 (let (instance (##structure-copy prototype))
                   (##unchecked-structure-set! instance receiver 1 #f 'cast)
                   instance)))
          (lambda (inner) (try-cast descriptor inner))))))))

;; check if an object satisfies an interface, optimistically creating a prototype
(defcast satisfies?
  try-create-prototype
  (lambda (descriptor prototype obj)
    (and prototype #t))
  (lambda (obj) #t))

(def (with-prototype (descriptor : interface-descriptor) obj
       (with-prototype+receiver : :procedure)
       (with-receiver           : :procedure))
  (@cast descriptor obj create-prototype
    (lambda (descriptor prototype receiver)
      (with-prototype+receiver descriptor (@require-prototype descriptor prototype receiver) receiver))
    with-receiver))

;; The selected method lives in the prototype. Its receiver may be the input
;; object, the object inside an existing wrapper, or an interface shell that
;; implements the requested interface itself. @cast resolves those consistently.
(defcast resolve-interface-prototype
  create-prototype
  (lambda (descriptor prototype receiver)
    (values (@require-prototype descriptor prototype receiver) receiver))
  (lambda (instance)
    (values instance (&interface-instance-object instance))))

;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; 28.1 The Reflect Object, and 28.2 Proxy Objects
;;;
;;; A proxy for an object is a JSProxy. For a function it's a procedure, whose object has the
;;; JSProxy as its prototype: there's nothing else in it, so every property is looked up there.
(import :std/error
        ../object ../operator ../runtime ./define ./object)
(export Proxy Reflect)

;;; 10.5 the internal methods; get, set and has are in object.ss

(defmethod {get-own JSProxy}
  (lambda (self key)
    (let (trap (proxy-trap self 'getOwnPropertyDescriptor))
      (if trap
        (let (descriptor (call-trap self trap (key->value key)))
          (if (undefined? descriptor)
            (values #f #f)
            (descriptor->property descriptor)))
        (get-own-property (as-object self.target) key))))
  interface: Exotic)

;; the value as it's stored, and the flags
(def (descriptor->property d)
  (def (flag name value) (if (truthy? (get d name)) value 0))
  (let (flags (fxior (flag 'enumerable ENUMERABLE) (flag 'configurable CONFIGURABLE)))
    (if (or (has-property? d 'get) (has-property? d 'set))
      (values (cons (half d 'get) (half d 'set)) (fxior flags ACCESSOR))
      (values (get-stored d 'value) (fxior flags (flag 'writable WRITABLE))))))
(def (half d name)
  (let (f (get-stored d name)) (if (undefined? f) #f f)))

(defmethod {put-own! JSProxy}
  (lambda (self key value flags)
    (let (trap (proxy-trap self 'defineProperty))
      (if trap
        (truthy? (call-trap self trap (key->value key) (property->descriptor value flags)))
        (begin (define-own! self.target key value flags) #t))))
  interface: Exotic)

(defmethod {delete-own! JSProxy}
  (lambda (self key)
    (let (trap (proxy-trap self 'deleteProperty))
      (if trap
        (truthy? (call-trap self trap (key->value key)))
        (delete! self.target key))))
  interface: Exotic)

(defmethod {own-keys JSProxy}
  (lambda (self)
    (let (trap (proxy-trap self 'ownKeys))
      (if trap
        (map to-key (iterable->list (call-trap self trap)))
        (own-property-keys self.target))))
  interface: Exotic)

;;; 28.2 Proxy Objects

(def (new-proxy target handler)
  (unless (and (or (JSObject? target) (procedure? target)) (or (JSObject? handler) (procedure? handler)))
    (throw-type-error "a Proxy needs an object and a handler"))
  (let (p (make-JSProxy [] exotic-shape #() #t target handler))
    (if (procedure? target) (proxy-function p) p)))

(def (proxy-function p)
  (let* ((self #f)
         (target (JSProxy-target p))
         (call (lambda (this . args)
                 (let (trap (proxy-trap p 'apply))
                   (if trap
                     (call-trap p trap this (list->array args))
                     (apply call-with-this target this args)))))
         (make (lambda (new-target . args)
                 (let (trap (proxy-trap p 'construct))
                   (if trap
                     (let (object (call-trap p trap (list->array args) new-target))
                       (unless (object-value? object)
                         (throw-type-error "the trap `construct` has to return an object"))
                       object)
                     (apply construct target (if (eq? new-target self) target new-target) args)))))
         (object (new-function #f call (and (constructor? target) make) (make-info "" 0))))
    (set! (JSFunction-described? object) #t)
    (set! self (property-value object))
    (set! (JSObject-proto object) p)
    self))

(def (proxy-of x)
  (cond
   ((JSProxy? x) x)
   ((procedure? x) (let (proto (JSObject-proto (function-object x))) (and (JSProxy? proto) proto)))
   (else #f)))

(def Proxy
  (let (f (needs-new "Proxy"))
    (register-function!
     (new-function f #f (lambda (_ (target (undefined)) (handler (undefined)) . rest) (new-proxy target handler)) (make-info 'Proxy 2)))
    f))

(def-functions Proxy
  ((revocable target handler)
   (let ((proxy (new-proxy target handler)) (result (new-object)))
     (define-own! result 'proxy proxy)
     (define-own! result 'revoke
       (lambda _ (set! (JSProxy-handler (proxy-of proxy)) #f) (undefined)))
     result)))

;;; 28.1 The Reflect Object

(def Reflect (new-object))
(define-own! Reflect Symbol.toStringTag "Reflect" CONFIGURABLE)

(def (check-target x)
  (unless (object-value? x) (throw-type-error "the target has to be an object"))
  x)

;; #f instead of a TypeError
(defrule (succeeds? body ...)
  (with-catch (lambda (e)
                (if (and (JSObject? e) (eq? (JSObject-proto e) TypeError.prototype)) #f (raise e)))
              (lambda () body ... #t)))

(def-functions Reflect
  ((apply f this args) (apply call-with-this (check-function f) this (iterable->list args)))
  ((construct f args new-target)
   (unless (and (constructor? f) (or (undefined? new-target) (constructor? new-target)))
     (throw-type-error "this is not a constructor"))
   (apply construct f (if (undefined? new-target) f new-target) (iterable->list args)))
  ((defineProperty x key descriptor) (succeeds? (define-property! (check-target x) (to-key key) descriptor)))
  ((deleteProperty x key) (succeeds? (delete! (check-target x) (to-key key))))
  ((get x key . this)
   (property-value (get-from (check-target x) (to-key key) (if (pair? this) (car this) x))))
  ((getOwnPropertyDescriptor x key) (property-descriptor (check-target x) (to-key key)))
  ((getPrototypeOf x) (prototype-of (check-target x)))
  ((has x key) (has-property? (check-target x) (to-key key)))
  ((isExtensible x) (extensible? (check-target x)))
  ((ownKeys x) (list->array (map key->value (own-property-keys (check-target x)))))
  ((preventExtensions x) (succeeds? (set-integrity! (check-target x) 0)))
  ((set x key value . this)
   (succeeds? (put! (check-target x) (to-key key) value (if (pair? this) (car this) x))))
  ((setPrototypeOf x proto) (succeeds? (set-prototype! (check-target x) proto))))

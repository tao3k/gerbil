;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; 20 Fundamental Objects, and 27.1 Iteration
(import :std/error
        ../object ../operator ../runtime ../promise ./define)
(export #t)

;;; 20.1 Object Objects

(def Object
  (let (convert (fn (x) (if (nullish? x) (new-object) x)))
    (make-constructor 'Object Object.prototype convert
                      (lambda (new-target . args)
                        (if (eq? new-target Object)
                          (apply convert args)
                          (allocate new-target))))))

(def (keys-of x)
  (check-object x)
  (cond
   ((string? x) (iota (string-length x)))
   ((or (JSObject? x) (procedure? x)) (filter (lambda (k) (not (JSSymbol? k))) (enumerable-own-keys x)))
   (else [])))

(def (entry key value) (list->array [key value]))

(def (check-ordinary x)
  (unless (or (JSObject? x) (procedure? x))
    (throw-type-error "this only works with an object of JavaScript"))
  (as-object x))

;; 6.2.6.5 ToPropertyDescriptor and 10.1.6.3 ValidateAndApplyPropertyDescriptor
(def (define-property! x key descriptor)
  (unless (and (object-value? descriptor) (or (JSObject? descriptor) (procedure? descriptor)))
    (throw-type-error "a property descriptor has to be an object"))
  (let (obj (check-ordinary x))
    (if (JSProxy? obj)
      (let (trap (proxy-trap obj 'defineProperty))
        (if trap
          (unless (truthy? (call-trap obj trap (key->value key) descriptor))
            (throw-type-error "the trap `defineProperty` refused this"))
          (define-property! (JSProxy-target obj) key descriptor)))
      (define-ordinary-property! obj key descriptor))
    x))
(def (define-ordinary-property! obj key descriptor)
  (def (has? name) (has-property? descriptor name))
  (def (refuse) (throw-type-error (string-append "can't redefine `" (key->string key) "`")))
  (let* ((enumerable? (has? 'enumerable)) (enumerable (and enumerable? (truthy? (get descriptor 'enumerable))))
         (configurable? (has? 'configurable)) (configurable (and configurable? (truthy? (get descriptor 'configurable))))
         (value? (has? 'value)) (value (if value? (get descriptor 'value) (undefined)))
         (writable? (has? 'writable)) (writable (and writable? (truthy? (get descriptor 'writable))))
         (getter? (has? 'get)) (getter (and getter? (accessor-half (get descriptor 'get))))
         (setter? (has? 'set)) (setter (and setter? (accessor-half (get descriptor 'set))))
         (accessor? (or getter? setter?)) (data? (or value? writable?)))
    (when (and accessor? data?)
      (throw-type-error "a property can't have both a value and a getter or setter"))
    (let ((values old old-flags) (get-own-property obj key))
      (def (old? flag) (and old-flags (flag? old-flags flag)))
      (def same-kind? (and old-flags (eq? (old? ACCESSOR) accessor?)))
      (unless (or old-flags (extensible? obj))
        (throw-type-error (string-append "can't define `" (key->string key) "`: the object isn't extensible")))
      (when (and old-flags (not (old? CONFIGURABLE)))
        (when (or configurable
                  (and enumerable? (not (eq? enumerable (old? ENUMERABLE))))
                  (and (or accessor? data?) (not same-kind?)))
          (refuse))
        (cond
         (accessor?
          (when (or (and getter? (not (eq? getter (car old)))) (and setter? (not (eq? setter (cdr old)))))
            (refuse)))
         ((and data? (not (old? WRITABLE)))
          (when (or writable (and value? (not (same-value? value (property-value old)))))
            (refuse)))))
      (let (flags (fxior (if (if enumerable? enumerable (old? ENUMERABLE)) ENUMERABLE 0)
                         (if (if configurable? configurable (old? CONFIGURABLE)) CONFIGURABLE 0)))
        (if (or accessor? (and (not data?) (old? ACCESSOR)))
          (let (old (if (old? ACCESSOR) old '(#f . #f)))
            (when (and (fixnum? key) (ExoticObject? obj))
              (throw-type-error "an element of an array can't have a getter or setter"))
            (own-put! obj key (cons (if getter? getter (car old)) (if setter? setter (cdr old)))
                      (fxior flags ACCESSOR)))
          (define-own! obj key
                       (cond
                        (value? value)
                        ((and old-flags (not (old? ACCESSOR))) (property-value old))
                        (else (undefined)))
                       (fxior flags (if (if writable? writable (and (old? WRITABLE) (not (old? ACCESSOR)))) WRITABLE 0))))))))

(def (accessor-half f)
  (if (undefined? f) #f (stored-value (check-function f))))

(def (property-descriptor x key)
  (let ((values value flags) (get-own-property (as-ordinary x) key))
    (if flags (property->descriptor value flags) (undefined))))

;; 7.1.18 ToObject, for reading: a string has its characters, and other primitive values nothing
(def (as-ordinary x)
  (check-object x)
  (cond
   ((string? x) (string->keys x))
   ((or (JSObject? x) (procedure? x)) (as-object x))
   (else (new-object))))

(def (property->descriptor value flags)
      (let (d (new-object))
        (if (flag? flags ACCESSOR)
          (begin
            (define-own! d 'get (if (car value) (property-value (car value)) (undefined)))
            (define-own! d 'set (if (cdr value) (property-value (cdr value)) (undefined))))
          (begin
            (define-own! d 'value (property-value value))
            (define-own! d 'writable (flag? flags WRITABLE))))
        (define-own! d 'enumerable (flag? flags ENUMERABLE))
        (define-own! d 'configurable (flag? flags CONFIGURABLE))
        d))

;; 7.3.15 SetIntegrityLevel. The elements of an array follow the object.
(def (set-integrity! x clear)
  (cond
   ((JSProxy? x)
    (let (trap (proxy-trap x 'preventExtensions))
      (if trap
        (unless (truthy? (call-trap x trap))
          (throw-type-error "the trap `preventExtensions` refused this"))
        (set-integrity! (JSProxy-target x) clear))))
   ((or (JSObject? x) (procedure? x))
    (let (obj (as-object x))
      (set! (JSObject-extensible? obj) #f)
      (for-each (lambda (key)
                  (let ((values value flags) (own-property obj key))
                    (when flags
                      ;; there's no WRITABLE in the flags of an accessor
                      (own-put! obj key value (fxand flags (fxnot clear))))))
                (own-keys-in-order obj)))))
  x)

(def (extensible? x)
  => :boolean
  (cond
   ((JSProxy? x)
    (let (trap (proxy-trap x 'isExtensible))
      (if trap (truthy? (call-trap x trap)) (extensible? (JSProxy-target x)))))
   (else
    (and (or (JSObject? x) (procedure? x)) (JSObject-extensible? (as-object x)) #t))))

(def (integrity? x flag)
  (or (not (or (JSObject? x) (procedure? x)))
      (let (obj (as-object x))
        (and (not (JSObject-extensible? obj))
             (andmap (lambda (key)
                       (let ((values value flags) (own-property obj key))
                         (or (not flags) (flag? flags ACCESSOR) (not (flag? flags flag)))))
                     (own-keys-in-order obj))))))

(def-functions Object
  ((keys x)    (list->array (map key->value (keys-of x))))
  ((values x)  (list->array (map (lambda (k) (get x k)) (keys-of x))))
  ((entries x) (list->array (map (lambda (k) (entry (key->value k) (get x k))) (keys-of x))))
  ((assign target . sources)
   (check-object target)
   (for-each (lambda (source)
               (unless (nullish? source)
                 (for-each (lambda (k) (put! target k (get source k)))
                           (if (or (JSObject? source) (procedure? source))
                             (enumerable-own-keys source)
                             (keys-of source)))))
             sources)
   target)
  ((fromEntries entries)
   (let (object (new-object))
     (for-each (lambda (e) (define-own! object (to-key (get e 0)) (get e 1)))
               (iterable->list entries))
     object))
  ((create proto properties)
   (unless (or (null? proto) (JSObject? proto) (procedure? proto))
     (throw-type-error "a prototype has to be an object or null"))
   (let (object (new-object proto))
     (unless (undefined? properties)
       (for-each (lambda (k) (define-property! object k (get properties k)))
                 (enumerable-own-keys properties)))
     object))
  ((getPrototypeOf x) (prototype-of* x))
  ((setPrototypeOf x proto)
   (set-prototype! x proto)
   x)
  ((defineProperty x key descriptor) (define-property! x (to-key key) descriptor))
  ((defineProperties x properties)
   (for-each (lambda (k) (define-property! x k (get properties k)))
             (enumerable-own-keys properties))
   x)
  ((getOwnPropertyDescriptor x key) (property-descriptor x (to-key key)))
  ((getOwnPropertyDescriptors x)
   (let (object (new-object))
     (for-each (lambda (k) (define-own! object k (property-descriptor x k))) (own-property-keys x))
     object))
  ((getOwnPropertyNames x)
   (list->array (map key->value (filter (lambda (k) (not (JSSymbol? k))) (own-property-keys (as-ordinary x))))))
  ((getOwnPropertySymbols x)
   (list->array (filter JSSymbol? (own-property-keys (as-ordinary x)))))
  ((preventExtensions x) (set-integrity! x 0))
  ((seal x)   (set-integrity! x CONFIGURABLE))
  ((freeze x) (set-integrity! x (fxior CONFIGURABLE WRITABLE)))
  ((isExtensible x)
   (extensible? x))
  ((isSealed x) (integrity? x CONFIGURABLE))
  ((isFrozen x) (integrity? x WRITABLE))
  ((is a b) (same-value? a b))
  ((hasOwn x key) (has-own-property? (check-ordinary x) (to-key key)))
  ((groupBy items f)
   (let ((object (new-object [])) (i -1))
     (for-each (lambda (item)
                 (set! i (1+ i))
                 (let* ((key (to-key (f item i))) (group (get object key)))
                   (if (undefined? group)
                     (define-own! object key (list->array [item]))
                     (array-push! group item))))
               (iterable->list items))
     object)))

(def (prototype-of* x)
  (check-object x)
  (cond
   ((string? x) String.prototype)
   ((Number? x) Number.prototype)
   ((boolean? x) Boolean.prototype)
   ((JSSymbol? x) Symbol.prototype)
   ((JSBigInt? x) BigInt.prototype)
   (else (prototype-of x))))

(def (set-prototype! x proto)
  (unless (or (null? proto) (JSObject? proto) (procedure? proto))
    (throw-type-error "a prototype has to be an object or null"))
  (let loop ((p proto))
    (cond
     ((null? p) (void))
     ((eq? p x) (throw-type-error "an object can't be in the chain of its own prototypes"))
     (else (loop (prototype-of p)))))
  (let (object (check-ordinary x))
    (cond
     ((JSProxy? object)
      (let (trap (proxy-trap object 'setPrototypeOf))
        (if trap
          (unless (truthy? (call-trap object trap proto))
            (throw-type-error "the trap `setPrototypeOf` refused this"))
          (set-prototype! (JSProxy-target object) proto))))
     ((eq? proto (JSObject-proto object)) (void))
     ((JSObject-extensible? object) (set! (JSObject-proto object) proto))
     (else (throw-type-error "the prototype of this object can't change")))))

(def (class-name x)
  (cond
   ((undefined? x) "Undefined")
   ((null? x) "Null")
   ((JSArray? x) "Array")
   ((procedure? x) "Function")
   ((Error? x) "Error")
   ((boolean? x) "Boolean")
   ((Number? x) "Number")
   ((string? x) "String")
   ((ormap (lambda (p) (and ((car p) x) (cdr p))) class-names) => values)
   (else "Object")))

;; (predicate . name) for other structs
(def class-names [])
(def (add-class-name! predicate name)
  (set! class-names [(cons predicate name) . class-names]))

(def-methods Object.prototype
  ((toString this)
   (let (tag (if (or (nullish? this) (not (or (JSObject? this) (procedure? this))))
               (undefined)
               (get this Symbol.toStringTag)))
     (if (and (not (JSObject? this)) (object-value? this) (not (procedure? this)))
       ;; an object of Gerbil, as Gerbil shows it
       (call-with-output-string "" (cut display this <>))
       (string-append "[object " (if (string? tag) tag (class-name this)) "]"))))
  ((toLocaleString this) (to-string this))
  ((valueOf this) this)
  ((hasOwnProperty this key) (has-own-property? (check-ordinary this) (to-key key)))
  ((isPrototypeOf this x)
   (let loop ((x (if (object-value? x) (prototype-of x) [])))
     (cond ((null? x) #f) ((eq? x this) #t) (else (loop (prototype-of x))))))
  ((propertyIsEnumerable this key)
   (let ((values value flags) (get-own-property (check-ordinary this) (to-key key)))
     (and flags (flag? flags ENUMERABLE)))))

;; B.2.2
(def (lookup-accessor this key half)
  (let loop ((obj (check-ordinary this)) (key (to-key key)))
    (if (null? obj)
      (undefined)
      (let ((values value flags) (get-own-property (as-object obj) key))
        (cond
         ((not flags) (loop (prototype-of obj) key))
         ((flag? flags ACCESSOR) (let (f (half value)) (if f (property-value f) (undefined))))
         (else (undefined)))))))
(def (accessor-descriptor name f)
  (let (descriptor (new-object))
    (define-own! descriptor name (check-function f))
    (define-own! descriptor 'enumerable #t)
    (define-own! descriptor 'configurable #t)
    descriptor))
(def-methods Object.prototype
  ((__defineGetter__ this key f)
   (define-property! (check-ordinary this) (to-key key) (accessor-descriptor 'get f)) (undefined))
  ((__defineSetter__ this key f)
   (define-property! (check-ordinary this) (to-key key) (accessor-descriptor 'set f)) (undefined))
  ((__lookupGetter__ this key) (lookup-accessor this key car))
  ((__lookupSetter__ this key) (lookup-accessor this key cdr)))

(define-accessor! Object.prototype '__proto__
  (method->property (fn/this (this) (prototype-of* this)))
  (method->property (fn/this (this proto) (set-prototype! this proto) (undefined))))

;;; 20.2 Function Objects

(def Function
  (make-constructor 'Function Function.prototype
                    (lambda _ (throw-type-error "can't make a function from text"))
                    (lambda _ (throw-type-error "can't make a function from text"))))

;; the name of a procedure, without its module or the number of one without a name
(def (function-name f)
  (let (name (get f 'name)) (if (string? name) name "")))

;; 10.4.1: `new` makes an object of the target, without the bound `this`
(def (bound-function target first info f)
  (let (object (new-function f #f
                             (and (constructor? target)
                                  (lambda (new-target . args)
                                    (apply construct target (if (eq? new-target f) target new-target) (append first args))))
                             info))
    (register-function! object)
    f))

(def-methods Function.prototype
  ((call this self . args) (apply call-with-this this self args))
  ((apply this self args)
   (apply call-with-this this self (if (nullish? args) [] (iterable->list args))))
  ((bind this self . first)
   (check-function this)
   (bound-function this first
                   (make-info (string-append "bound " (function-name this))
                              (let (n (get this 'length)) (if (fixnum? n) (fxmax 0 (fx- n (length first))) 0)))
                   (lambda args (apply call-with-this this self (append first args)))))
  ((toString this) (string-append "function " (function-name this) "() { [native code] }")))

(own-put! Function.prototype 'length 0 CONFIGURABLE)
(own-put! Function.prototype 'name "" CONFIGURABLE)

;; 20.2.3.6
(own-put! Function.prototype Symbol.hasInstance ordinary-has-instance 0)

;;; 20.3 Boolean Objects

(def Boolean
  (make-constructor 'Boolean Boolean.prototype (fn (x) (truthy? x)) (lambda (new-target (x #f) . _) (truthy? x))))

(def-methods Boolean.prototype
  ((toString this)
   (unless (boolean? this) (throw-type-error "this is not a Boolean"))
   (to-string this))
  ((valueOf this) this))

;;; 20.4 Symbol Objects

(def Symbol
  (make-constructor 'Symbol Symbol.prototype
                    (fn (description)
                      (make-JSSymbol (if (undefined? description) #f (to-string description)) #f))
                    (lambda _ (throw-type-error "Symbol can't be used with `new`"))))

(def symbol-registry (make-hash-table))

(def-functions Symbol
  ((for key)
   (let (key (to-string key))
     (or (hash-get symbol-registry key)
         (let (symbol (make-JSSymbol key #f))
           (hash-put! symbol-registry key symbol)
           symbol)))))
(def-constants Symbol
  (iterator Symbol.iterator) (asyncIterator Symbol.asyncIterator) (hasInstance Symbol.hasInstance)
  (toPrimitive Symbol.toPrimitive) (toStringTag Symbol.toStringTag) (match Symbol.match)
  (matchAll Symbol.matchAll) (replace Symbol.replace) (search Symbol.search) (split Symbol.split)
  (species Symbol.species) (unscopables Symbol.unscopables))

(def-methods Symbol.prototype
  ((toString this) (key->string this))
  ((valueOf this) this))
(def-getters Symbol.prototype
  ((description this) (or (JSSymbol-description this) (undefined))))

;;; 20.5 Error Objects

(def (make-error-class name proto parent)
  (let* ((construct
          (lambda (new-target (message (undefined)) (options (undefined)) . _)
            (let (e (new-error (if new-target (prototype-for new-target proto) proto)
                               (if (undefined? message) "" (to-string message))))
              (when (undefined? message) (own-remove! e 'message))
              (when (and (JSObject? options) (has-property? options 'cause))
                (define-own! e 'cause (get options 'cause) HIDDEN))
              e)))
         (class (make-constructor name proto (lambda args (apply construct #f args)) construct parent)))
    (define-own! proto 'name (symbol->string name) HIDDEN)
    (define-own! proto 'message "" HIDDEN)
    class))

(def ErrorClass     (make-error-class 'Error Error.prototype Function.prototype))
(def TypeError      (make-error-class 'TypeError TypeError.prototype ErrorClass))
(def RangeError     (make-error-class 'RangeError RangeError.prototype ErrorClass))
(def ReferenceError (make-error-class 'ReferenceError ReferenceError.prototype ErrorClass))
(def SyntaxError    (make-error-class 'SyntaxError SyntaxError.prototype ErrorClass))

(def (error->string e)
  (if (JSObject? e)
    (let ((name (to-string (get e 'name))) (message (to-string (get e 'message))))
      (cond
       ((string-empty? name) message)
       ((string-empty? message) name)
       (else (string-append name ": " message))))
    (string-append "Error: " (to-string (Error-message e)))))

(def-methods Error.prototype
  ((toString this) (error->string this)))

(def AggregateError.prototype (new-object Error.prototype))
(def URIError.prototype       (new-object Error.prototype))
(def EvalError.prototype      (new-object Error.prototype))
(def URIError  (make-error-class 'URIError URIError.prototype ErrorClass))
(def EvalError (make-error-class 'EvalError EvalError.prototype ErrorClass))

(def AggregateError
  (let* ((construct
          (lambda (new-target (errors (undefined)) (message (undefined)) . _)
            (let (e (new-error (if new-target (prototype-for new-target AggregateError.prototype)
                                   AggregateError.prototype)
                               (if (undefined? message) "" (to-string message))))
              (when (undefined? message) (own-remove! e 'message))
              (define-own! e 'errors (list->array (iterable->list errors)) HIDDEN)
              e)))
         (class (make-constructor 'AggregateError AggregateError.prototype
                                  (lambda args (apply construct #f args)) construct ErrorClass)))
    (define-own! AggregateError.prototype 'name "AggregateError" HIDDEN)
    (define-own! AggregateError.prototype 'message "" HIDDEN)
    class))

;;; 21.2 BigInt Objects

(def BigInt
  (make-constructor 'BigInt BigInt.prototype
                    (fn (x)
                      (let (x (to-primitive x 'number))
                        (cond
                         ((JSBigInt? x) x)
                         ((fixnum? x) (make-JSBigInt x))
                         ((boolean? x) (make-JSBigInt (if x 1 0)))
                         ((and (flonum? x) (flinteger? x)) (make-JSBigInt (inexact->exact x)))
                         ((and (string? x) (string->integer (trim x)))
                          => (lambda (n)
                               (if (exact-integer? n)
                                 (make-JSBigInt n)
                                 (raise (new-error SyntaxError.prototype "this is not an integer")))))
                         ((flonum? x) (throw-range-error "this is not an integer"))
                         ((string? x) (raise (new-error SyntaxError.prototype "this is not an integer")))
                         (else (throw-type-error "can't convert this to a BigInt")))))
                    (lambda _ (throw-type-error "BigInt can't be used with `new`"))))

(def (check-bigint x)
  (unless (JSBigInt? x) (throw-type-error "this is not a BigInt"))
  x)
;; 7.1.13 ToBigInt
(def (to-bigint x)
  (let (x (to-primitive x 'number))
    (if (or (JSBigInt? x) (boolean? x) (string? x))
      (BigInt x)
      (throw-type-error "can't convert this to a BigInt"))))
(def (low-bits bits x)
  (let (bits (to-integer bits))
    (unless (and (fixnum? bits) (<= 0 bits max-integer)) (throw-range-error "this is not a number of bits"))
    (let (n (JSBigInt-value (to-bigint x)))
      (values bits (if (and (>= n 0) (<= (integer-length n) bits)) n (modulo n (expt 2 bits)))))))

(def-functions BigInt
  ((asUintN bits x) (let ((values bits n) (low-bits bits x)) (make-JSBigInt n)))
  ((asIntN bits x)
   (let ((values bits n) (low-bits bits x))
     (make-JSBigInt (if (and (> bits 0) (= (integer-length n) bits)) (- n (expt 2 bits)) n)))))

(def-methods BigInt.prototype
  ((toString this radix)
   (let (radix (if (undefined? radix) 10 (to-integer radix)))
     (check-bigint this)
     (unless (and (fixnum? radix) (fx<= 2 radix 36)) (throw-range-error "the radix has to be from 2 to 36"))
     (integer->string (JSBigInt-value this) radix)))
  ((toLocaleString this) (number->string (JSBigInt-value (check-bigint this))))
  ((valueOf this) (check-bigint this)))
(define-own! BigInt.prototype Symbol.toStringTag "BigInt" CONFIGURABLE)

;;; 27.1 Iteration, and 27.5 Generator Objects

(def Iterator
  (make-constructor 'Iterator Iterator.prototype (needs-new "Iterator")
                    (lambda (new-target . _) (allocate new-target))))

(define-own! Iterator.prototype Symbol.iterator (method->property (lambda (this . _) this)) HIDDEN)

;; an iterator with the values of `next`, which closes `it`
(def (helper it next)
  (iteration->iterator (make-Iteration next (cut stop! it) #f)))

;; stops `it` if the body raises something, which is what counts
(defrule (closing it body ...)
  (with-catch (lambda (e) (with-catch void (lambda () (stop! it))) (raise e)) (lambda () body ...)))

(def (count-of n)
  (let (n (to-integer n))
    (if (< n 0) (throw-range-error "this can't be negative") n)))

(def-functions Iterator
  ((from x) (iteration->iterator (if (nullish? (get-stored x Symbol.iterator))
                                   (iterator->iteration x)
                                   (iterate x))
                                 Iterator.wrap)))

(def-methods Iterator.prototype
  ((map this f)
   (check-function f)
   (let ((it (iterator->iteration this)) (i -1))
     (helper it (lambda ()
                  (let (x (next-value it))
                    (if (done? x) x
                        (begin (set! i (fx1+ i)) (closing it (f x i)))))))))
  ((filter this f)
   (check-function f)
   (let ((it (iterator->iteration this)) (i -1))
     (helper it (lambda ()
                  (let loop ()
                    (let (x (next-value it))
                      (if (done? x) x
                          (begin
                            (set! i (fx1+ i))
                            (if (closing it (truthy? (f x i))) x (loop))))))))))
  ((flatMap this f)
   (check-function f)
   (let ((it (iterator->iteration this)) (inner #f))
     (helper it (lambda ()
                  (let loop ()
                    (let (x (if inner (next-value inner) done))
                      (if (done? x)
                        (let (y (next-value it))
                          (if (done? y) y (begin (set! inner (closing it (iterate (f y)))) (loop))))
                        x)))))))
  ((take this n)
   (let ((it (iterator->iteration this)) (n (count-of n)))
     (helper it (lambda ()
                  (if (> n 0)
                    (begin (set! n (- n 1)) (next-value it))
                    (begin (stop! it) done))))))
  ((drop this n)
   (let ((it (iterator->iteration this)) (n (count-of n)))
     (helper it (lambda ()
                  (let loop ()
                    (let (x (next-value it))
                      (if (and (> n 0) (not (done? x))) (begin (set! n (- n 1)) (loop)) x)))))))
  ((toArray this) (rest->array (iterator->iteration this)))
  ((forEach this f)
   (check-function f)
   (let (it (iterator->iteration this))
     (let loop ((i 0))
       (let (x (next-value it))
         (unless (done? x) (closing it (f x i)) (loop (fx1+ i)))))))
  ((reduce this f . initial)
   (check-function f)
   (let* ((it (iterator->iteration this))
          (first (if (pair? initial) (car initial) (next-value it))))
     (when (done? first) (throw-type-error "reduce of nothing without an initial value"))
     (let loop ((value first) (i (if (pair? initial) 0 1)))
       (let (x (next-value it))
         (if (done? x) value (loop (closing it (f value x i)) (fx1+ i)))))))
  ((some this f)  (iteration-find this f #t (lambda (x) #t) #f))
  ((every this f) (iteration-find this f #f (lambda (x) #f) #t))
  ((find this f)  (iteration-find this f #t identity (undefined))))

;; the first value for which f is `wanted`
(def (iteration-find this f wanted found default)
  (check-function f)
  (unless (object-value? this) (throw-type-error "this is not an iterator"))
  (let (it (iterator->iteration this))
    (let loop ((i 0))
      (let (x (next-value it))
        (cond
         ((done? x) default)
         ((eq? (closing it (truthy? (f x i))) wanted) (stop! it) (found x))
         (else (loop (fx1+ i))))))))

(define-own! AsyncIterator.prototype Symbol.asyncIterator (method->property (lambda (this . _) this)) HIDDEN)
(def-methods AsyncGenerator.prototype
  ((next this value)   (async-generator-enqueue this 'next value))
  ((return this value) (async-generator-enqueue this 'return value))
  ((throw this e)      (async-generator-enqueue this 'throw e)))
(define-own! AsyncGenerator.prototype Symbol.toStringTag "AsyncGenerator" CONFIGURABLE)

(def-methods Generator.prototype
  ((next this value)   (generator-next this value))
  ((return this value) (generator-return this value))
  ((throw this e)      (generator-throw this e)))
(define-own! Generator.prototype Symbol.toStringTag "Generator" CONFIGURABLE)

;;; 27.2 Promise Objects

(def Promise
  (make-constructor 'Promise Promise.prototype (needs-new "Promise")
                    (lambda (new-target (executor (undefined)) . _)
                      (check-function executor)
                      (let (p (new-promise (prototype-for new-target Promise.prototype)))
                        (let ((values resolve reject) (resolving-functions p))
                          (with-catch (lambda (e) (reject (caught e)))
                                      (lambda () (executor resolve reject))))
                        p))))

;; Calls (each promise index count-down) for all, where (count-down) resolves the result with
;; `value` when it was called for each.
(def (promise-combine items result value each)
  (try-settle result
    (lambda ()
      (let* ((promises (map ->promise (iterable->list items))) (left (length promises))
             (array (vector->array (make-vector left (undefined)))))
        (def (count-down)
          (set! left (1- left))
          (when (zero? left) (value array)))
        (if (null? promises)
          (value array)
          (for-each (lambda (p i) (each p (lambda (x) (array-set! array i (stored-value x)) (count-down))))
                    promises (iota left))))))
  result)

(def (object-of . keys-and-values)
  (let (object (new-object))
    (let loop ((rest keys-and-values))
      (match rest
        ([k v . rest] (define-own! object k v) (loop rest))
        (else object)))))

(def-functions Promise
  ((resolve x) (->promise x))
  ((reject e) (let (p (new-promise)) (reject! p e) p))
  ((all items)
   (let (result (new-promise))
     (promise-combine items result (cut resolve! result <>)
       (lambda (p done)
         (when-settled! p (lambda (state value)
                            (if (eq? state 'fulfilled) (done value) (reject! result value))))))))
  ((allSettled items)
   (let (result (new-promise))
     (promise-combine items result (cut resolve! result <>)
       (lambda (p done)
         (when-settled! p (lambda (state value)
                            (done (if (eq? state 'fulfilled)
                                    (object-of 'status "fulfilled" 'value value)
                                    (object-of 'status "rejected" 'reason value)))))))))
  ((any items)
   (let (result (new-promise))
     (promise-combine items result
       (lambda (errors)
         (let (e (new-error AggregateError.prototype "all promises were rejected"))
           (define-own! e 'errors errors HIDDEN)
           (reject! result e)))
       (lambda (p done)
         (when-settled! p (lambda (state value)
                            (if (eq? state 'fulfilled) (settle! result state value) (done value))))))))
  ((race items)
   (let (result (new-promise))
     (for-each (lambda (p) (when-settled! (->promise p) (cut settle! result <> <>)))
               (iterable->list items))
     result))
  ((try f . args)
   (let (result (new-promise))
     (try-settle result (lambda () (resolve! result (apply call-with-this (check-function f) (undefined) args))))
     result))
  ((withResolvers)
   (let* ((p (new-promise)) ((values resolve reject) (resolving-functions p)))
     (object-of 'promise p 'resolve resolve 'reject reject))))

(def-methods Promise.prototype
  ((then this on-fulfilled on-rejected) (promise-then this on-fulfilled on-rejected))
  ((catch this on-rejected) (promise-then this (undefined) on-rejected))
  ((finally this f)
   (check-function f)
   (promise-then this
                 (lambda (value) (promise-then (->promise (f)) (lambda _ value) (undefined)))
                 (lambda (e) (promise-then (->promise (f)) (lambda _ (raise e)) (undefined))))))
(define-own! Promise.prototype Symbol.toStringTag "Promise" CONFIGURABLE)

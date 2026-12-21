;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; the objects of JavaScript
;;;
;;; The quotes are from ECMA-262, 17th edition. An object is a struct with a prototype and its
;;; own properties. What the specification calls the essential internal methods are procedures
;;; here for ordinary objects, and the interface Exotic for those that differ.
;;;
;;; A function is a Gerbil procedure. What else a function object has, such as `prototype`, is in
;;; a JSFunction, which is found from the procedure in a weak table. One that uses `this` has a
;;; `method`, which takes `this` before the arguments, as the methods of Gerbil's classes do. As
;;; the value of a property, the JSFunction itself is stored, so a method call has no need for
;;; the table; see `property-value` and `stored-value`.
(import (only-in :gerbil/runtime/hash HashTable)
        :std/error
        ./ordered)
(export #t)

;;; 6.1 ECMAScript Language Types
;;;
;;; undefined is #!void, null is (), a Number is a fixnum or a flonum, and a String is a string.

(defrule (undefined) #!void)
(defrule (undefined? x) (eq? x #!void))
(defrule (nullish? x) (let (v x) (or (eq? v #!void) (null? v))))

;; 6.1.5 The Symbol Type; `private?` is for the names of private fields, such as #x
(defstruct JSSymbol (description private?)
  final: #t)

;; 6.1.6.2 The BigInt Type. Not just an integer, as those are Numbers
(defstruct JSBigInt ((value : :integer))
  final: #t)

;; A string with one character. Those up to 255 are always the same ones.
(def char-strings
  (let (strings (make-vector 256))
    (let loop ((i 0))
      (when (fx< i 256)
        (vector-set! strings i (string (integer->char i)))
        (loop (fx1+ i))))
    strings))
(def (char->String (c : :char))
  (let (i (char->integer c))
    (if (fx< i 256) (##vector-ref char-strings i) (string c))))

;;; shapes
;;;
;;; Objects whose properties were made in the same order share a shape, which says where the
;;; value of each key is. A shape never changes: adding a property moves the object to the next.

;; `keys` are in the order of creation, and `flags` is a fixnum for each. `index` is a table for
;; shapes with many keys, and `next` has the shapes after this one: ((key . flags) . shape).
(defstruct Shape ((keys : :vector) (flags : :vector) index next)
  final: #t)

;; Where the shapes of objects start. Arrays and other exotic objects have their own, so a shape says
;; whether the object is an ordinary one (see cache.ss).
(def empty-shape  (make-Shape (vector) (vector) #f []))
(def array-shape  (make-Shape (vector) (vector) #f []))
(def exotic-shape (make-Shape (vector) (vector) #f []))

;; 6.1.7.1 Property Attributes
(def WRITABLE     1)
(def ENUMERABLE   2)
(def CONFIGURABLE 4)
;; the value is a pair: [[Get]] and [[Set]]
(def ACCESSOR     8)

;; the flags of a property that an assignment makes, and of one that's built in
(def DEFAULT (fxior WRITABLE ENUMERABLE CONFIGURABLE))
(def HIDDEN  (fxior WRITABLE CONFIGURABLE))

(defrule (flag? flags flag)
  (not (fx= (fxand flags flag) 0)))

(def linear-keys 8)

;; where the key is, or #f
(def (shape-index (shape : Shape) key)
  (let* ((keys shape.keys) (n (vector-length keys)))
    (if (fx<= n linear-keys)
      (let loop ((i 0))
        (and (fx< i n)
             (if (eq? (##vector-ref keys i) key) i (loop (fx1+ i)))))
      (hash-get (or shape.index (make-shape-index! shape)) key))))

(def (make-shape-index! (shape : Shape))
  => HashTable
  (let (index (make-hash-table-eq))
    (let loop ((i 0))
      (when (fx< i (vector-length shape.keys))
        (hash-put! index (vector-ref shape.keys i) i)
        (loop (fx1+ i))))
    (set! shape.index index)
    index))

;; With many keys, each has a shape of its own, and it would take n² to keep them. So from here
;; on, `next` stays empty.
(def shared-keys 64)

(def (shape-add (shape : Shape) key (flags : :fixnum))
  => Shape
  (let loop ((rest shape.next))
    (match rest
      ([next . rest]
       (if (and (eq? (caar next) key) (eq? (cdar next) flags))
         (:- (cdr next) Shape)
         (loop rest)))
      (else
       (let* ((n (vector-length shape.keys))
              (next (make-Shape (vector-append shape.keys (vector key))
                                (vector-append shape.flags (vector flags))
                                #f [])))
         (when (fx< n shared-keys)
           (set! shape.next [[[key . flags] . next] . shape.next]))
         next)))))

(def (shape-set-flags (shape : Shape) (i : :fixnum) (flags : :fixnum))
  => Shape
  (let (all (vector-copy shape.flags))
    (vector-set! all i flags)
    (make-Shape shape.keys all shape.index [])))

(def (vector-remove (v : :vector) (i : :fixnum))
  => :vector
  (vector-append (subvector v 0 i) (subvector v (fx1+ i) (vector-length v))))

;;; 10.1 Ordinary Object Internal Methods and Internal Slots
;;;
;;; `proto` is a JSObject, a procedure or (). `values` can be longer than the keys of the shape.
;;; When an object has many properties, or one was deleted, its shape is an
;;; OrderedTable with all of them.

(defstruct JSObject (proto shape values extensible?))

(def (new-object (proto Object.prototype))
  (make-JSObject proto empty-shape #() #t))

;;; the own properties of the struct itself

;; evaluates the body with the value and the flags of the property, or is #f without one
(defrule (with-own-property (obj key value flags) body ...)
  (let (shape (&JSObject-shape obj))
    (if (OrderedTable? shape)
      (let (e (ordered-ref shape key))
        (and e (let ((value (&Entry-value e)) (flags (&Entry-flags e))) body ...)))
      (let (i (shape-index shape key))
        (and i (let ((value (##vector-ref (&JSObject-values obj) i))
                     (flags (##vector-ref (&Shape-flags shape) i)))
                 body ...))))))

(def (own-set-value! (obj : JSObject) key value)
  => :void
  (let (shape obj.shape)
    (if (OrderedTable? shape)
      (set! (Entry-value (ordered-ref shape key)) value)
      (vector-set! obj.values (shape-index shape key) value))))

;; adds or replaces one
(def (own-put! (obj : JSObject) key value (flags : :fixnum))
  => :void
  (let (shape obj.shape)
    (cond
     ((OrderedTable? shape)
      (ordered-put! shape key value flags))
     ((shape-index shape key)
      => (lambda (i)
           (unless (eq? flags (vector-ref (Shape-flags shape) i))
             (set! obj.shape (shape-set-flags shape i flags)))
           (vector-set! obj.values i value)))
     ((fx>= (vector-length (Shape-keys shape)) shared-keys)
      (use-ordered-table! obj)
      (own-put! obj key value flags))
     (else
      (let ((n (vector-length (Shape-keys shape)))
            (values obj.values))
        (when (fx= n (vector-length values))
          (let (more (make-vector (fxmax 4 (fx* n 2)) #f))
            (subvector-move! values 0 n more 0)
            (set! obj.values more)))
        (vector-set! obj.values n value)
        (set! obj.shape (shape-add shape key flags)))))))

(def (use-ordered-table! (obj : JSObject))
  => :void
  (let ((table (new-ordered-table)) (shape obj.shape))
    (using (shape :- Shape)
      (let loop ((i 0))
        (when (fx< i (vector-length shape.keys))
          (ordered-put! table (vector-ref shape.keys i) (vector-ref obj.values i)
                        (vector-ref shape.flags i))
          (loop (fx1+ i)))))
    (set! obj.shape table)
    (set! obj.values #f)))

(def (own-remove! (obj : JSObject) key)
  => :void
  (unless (OrderedTable? obj.shape)
    (use-ordered-table! obj))
  (ordered-remove! obj.shape key))

;; in the order of creation
(def (own-keys-in-order (obj : JSObject))
  => :list
  (let (shape obj.shape)
    (if (OrderedTable? shape)
      (ordered-keys shape)
      (vector->list (Shape-keys shape)))))

;;; exotic objects

;; 6.1.7.2: “An ordinary object is an object that satisfies all of the following criteria”, which
;; is that these are the ones of 10.1. So a struct for an exotic object extends ExoticObject,
;; and implements this with `defmethod`. The methods that aren't here only use these.
(defstruct (ExoticObject JSObject) ())

(interface Exotic
  ;; [[GetOwnProperty]]: the value and the flags, where the flags are #f without a property
  (get-own key)
  ;; [[DefineOwnProperty]]: whether it was possible. `flags` are for a new property
  (put-own! key value flags)
  ;; [[Delete]]
  (delete-own! key)
  ;; [[OwnPropertyKeys]]
  (own-keys) => :list)

;;; 10.2 ECMAScript Function Objects

;; `procedure` is the value. `method` takes `this` and the arguments, or is #f if the procedure
;; has no use for `this`. `construct` is [[Construct]]: it takes new.target and the arguments,
;; and returns the object. `info` is the name, or what `make-info` returns. From this the properties `length` and
;; `name` are made on first use, and then it's `described?`.
(defstruct (JSFunction JSObject) (procedure method construct info described?)
  final: #t)

(def function-table (make-hash-table-eq weak-keys: #t))
(def function-table-mutex (make-mutex 'javascript))

;; Each `new` looks up its class a few times. So the last ones are here too, as (procedure . object).
(def recent-functions (make-vector 4 '(#f . #f)))
(def recent-function-index 0)

(def (find-function (f : :procedure))
  (let loop ((i 0))
    (if (fx< i 4)
      (let (recent (##vector-ref recent-functions i))
        (if (eq? (##car recent) f) (##cdr recent) (loop (fx1+ i))))
      (begin
        (mutex-lock! function-table-mutex)
        (let (object (hash-get function-table f))
          (mutex-unlock! function-table-mutex)
          (when object
            (set! recent-function-index (fxand (fx1+ recent-function-index) 3))
            (vector-set! recent-functions recent-function-index (cons f object)))
          object)))))

(def (register-function! (f : JSFunction))
  => :void
  (mutex-lock! function-table-mutex)
  (hash-put! function-table f.procedure f)
  (mutex-unlock! function-table-mutex))

;; The function object of any procedure, also one of Gerbil's. It's made on first use.
(def (function-object (f : :procedure))
  => JSFunction
  (let (object (or (find-function f)
                   (let (object (new-function f #f #f (hash-get function-infos (function-code f))))
                     (register-function! object)
                     object)))
    (using (object :- JSFunction)
      (unless object.described? (describe! object))
      object)))

(def (new-function procedure method construct info)
  => JSFunction
  (make-JSFunction Function.prototype empty-shape #() #t procedure method construct info #f))

;;; `length` and `name`
;;;
;;; A closure is made often, and these are rarely used. So the info isn't with the closure but with
;;; its code, which all closures of the same `lambda` share. It's a vector: whether it's registered,
;;; the name, the length, what `new` does, which is #t for a constructor, and something unique.

(def (make-info name length (constructor? #f))
  (vector #t name length constructor? #f))

(def function-infos (make-hash-table-eq weak-keys: #t))

(def (function-code f)
  (cond
   ((##interp-procedure? f) (##interp-procedure-code f))
   ((##closure? f) (##closure-code f))
   (else f)))

;; `info` is a literal in the code
(def (described (f : :procedure) (info : :vector))
  (unless (vector-ref info 0)
    (mutex-lock! function-table-mutex)
    (hash-put! function-infos (function-code f) info)
    (mutex-unlock! function-table-mutex)
    ;; a literal is immutable for vector-set!
    (##vector-set! info 0 #t))
  f)

;; 10.2.9 SetFunctionName and 10.2.10 SetFunctionLength
(def (describe! (f : JSFunction))
  => :void
  (let (info f.info)
    (set! f.described? #t)
    (own-put! f 'length (if (vector? info) (vector-ref info 2) 0) CONFIGURABLE)
    (own-put! f 'name
              (cond
               ((vector? info) (name->string (vector-ref info 1)))
               (info (name->string info))
               (else (gerbil-name f.procedure)))
              CONFIGURABLE)))

(def (name->string name)
  (cond
   ((JSSymbol? name)
    (let (text (JSSymbol-description name)) (if text (string-append "[" text "]") "")))
   ((symbol? name) (symbol->string name))
   ((fixnum? name) (number->string name))
   (else name)))

;; module#name
(def (gerbil-name f)
  (let* ((name (and f (##procedure-name f))) (str (if name (symbol->string name) ""))
         (i (string-rindex str #\#)))
    (if i (substring str (fx1+ i) (string-length str)) str)))

;; 7.2.4 IsConstructor. Any procedure of Gerbil can be one.
(def (constructor? f)
  => :boolean
  (and (procedure? f)
       (using (object (function-object f) :- JSFunction)
         (and (or object.construct
                  (not object.info)
                  (and (vector? object.info) (eq? (vector-ref object.info 3) #t)))
              #t))))

;; A property has the JSFunction itself if there is a `method`. Outside of properties, a function
;; is always its procedure; this one makes it on first use.
(def (property-value value)
  (if (JSFunction? value)
    (or (JSFunction-procedure value)
        (let* ((method (JSFunction-method value))
               (procedure (lambda args (apply method (undefined) args))))
          (set! (JSFunction-procedure value) procedure)
          (register-function! value)
          procedure))
    value))

;; the same for values, most of which aren't a struct or a procedure
(defrule (shown-value x)
  (let (v x) (if (##structure? v) (property-value v) v)))
(defrule (stored x)
  (let (v x) (if (procedure? v) (stored-value v) v)))

(def (stored-value value)
  (if (procedure? value)
    (let (object (find-function value))
      (if (and object (JSFunction-method object)) object value))
    value))

;;; the prototypes, which builtin.ss fills

(def Object.prototype   (make-JSObject [] empty-shape #() #t))
(def Function.prototype (new-object))
(def Array.prototype    (new-object))
(def String.prototype   (new-object))
(def Number.prototype   (new-object))
(def Boolean.prototype  (new-object))
(def Symbol.prototype   (new-object))
(def BigInt.prototype   (new-object))
(def Error.prototype    (new-object))
(def TypeError.prototype      (new-object Error.prototype))
(def RangeError.prototype     (new-object Error.prototype))
(def ReferenceError.prototype (new-object Error.prototype))
(def SyntaxError.prototype    (new-object Error.prototype))
(def Iterator.prototype (new-object))

;; 6.1.5.1 Well-Known Symbols
(def Symbol.iterator      (make-JSSymbol "Symbol.iterator" #f))
(def Symbol.asyncIterator (make-JSSymbol "Symbol.asyncIterator" #f))
(def Symbol.hasInstance   (make-JSSymbol "Symbol.hasInstance" #f))
(def Symbol.toPrimitive   (make-JSSymbol "Symbol.toPrimitive" #f))
(def Symbol.toStringTag   (make-JSSymbol "Symbol.toStringTag" #f))
(def Symbol.match         (make-JSSymbol "Symbol.match" #f))
(def Symbol.matchAll      (make-JSSymbol "Symbol.matchAll" #f))
(def Symbol.replace       (make-JSSymbol "Symbol.replace" #f))
(def Symbol.search        (make-JSSymbol "Symbol.search" #f))
(def Symbol.split         (make-JSSymbol "Symbol.split" #f))
(def Symbol.species       (make-JSSymbol "Symbol.species" #f))
(def Symbol.unscopables   (make-JSSymbol "Symbol.unscopables" #f))

;;; 20.5 Error Objects
;;;
;;; These are also an Error of Gerbil, which can be caught and shown there.

(defclass (JSError Error JSObject) ())

(defmethod {:init! JSError} Error:::init!)

(def (new-error proto (message : :string))
  => JSError
  (let (e (JSError message where: 'javascript irritants: []
                   proto: proto shape: empty-shape values: #() extensible?: #t))
    (own-put! e 'message message HIDDEN)
    e))

(def (throw-type-error (message : :string))
  (raise (new-error TypeError.prototype message)))
(def (throw-range-error (message : :string))
  (raise (new-error RangeError.prototype message)))
(def (throw-reference-error (message : :string))
  (raise (new-error ReferenceError.prototype message)))

;;; 10.4.2 Array Exotic Objects
;;;
;;; The elements are in `elements`, from 0 to `count`. There are no holes: these are undefined.

(defstruct (JSArray ExoticObject) (elements count)
  final: #t)

(def (vector->array (v : :vector))
  => JSArray
  (make-JSArray Array.prototype array-shape #() #t v (vector-length v)))
(def (list->array (lst : :list))
  => JSArray
  (vector->array (list->vector lst)))
(def (array->list (a : JSArray))
  => :list
  (vector->list a.elements 0 a.count))
(def (array->vector (a : JSArray))
  => :vector
  (subvector a.elements 0 a.count))

(def (array-ref (a : JSArray) (i : :fixnum))
  (if (and (fx>= i 0) (fx< i a.count)) (vector-ref a.elements i) (undefined)))

(def (array-set! (a : JSArray) (i : :fixnum) value)
  => :void
  (when (fx>= i a.count)
    (array-resize! a (fx1+ i)))
  (vector-set! a.elements i value))

(def (array-push! (a : JSArray) value)
  => :void
  (array-set! a a.count value))

(def (array-resize! (a : JSArray) (n : :fixnum))
  => :void
  (let (count a.count)
    (cond
     ((fx< n count)
      (vector-fill! a.elements (undefined) n count))
     ((fx> n (vector-length a.elements))
      (let (more (make-vector (fxmax 4 n (if (fx= n (fx1+ count)) (fx* 2 count) 0)) (undefined)))
        (subvector-move! a.elements 0 count more 0)
        (set! a.elements more))))
    (set! a.count n)))

(defmethod {get-own JSArray}
  (lambda (self key)
    (cond
     ((fixnum? key)
      (if (fx< key self.count)
        (values (vector-ref self.elements key) DEFAULT)
        (values #f #f)))
     ((eq? key 'length)
      (values self.count WRITABLE))
     (else
      (own-property self key))))
  interface: Exotic)

(defmethod {put-own! JSArray}
  (lambda (self key value flags)
    (cond
     ((fixnum? key)
      (and self.extensible?
           (begin (array-set! self key value) #t)))
     ((eq? key 'length)
      (if (and (fixnum? value) (fx>= value 0))
        (array-resize! self value)
        (throw-range-error "Invalid array length"))
      #t)
     (else
      (own-put! self key value flags)
      #t)))
  interface: Exotic)

(defmethod {delete-own! JSArray}
  (lambda (self key)
    (cond
     ((fixnum? key)
      (when (fx< key self.count)
        (vector-set! self.elements key (undefined)))
      #t)
     ((eq? key 'length) #f)
     (else (own-remove! self key) #t)))
  interface: Exotic)

(defmethod {own-keys JSArray}
  (lambda (self)
    (:- (append (iota self.count) (cons 'length (own-keys-in-order self))) :list))
  interface: Exotic)

;;; the structs of 25.1 ArrayBuffer and 23.2 TypedArray Objects. The rest is in builtins/binary.ss

;; `bytes` is #f when it's detached
(defstruct (JSBuffer JSObject) (bytes)
  final: #t)

;; a kind of typed array. (read array i) and (write! array i value) are what `a[i]` does, for a fixnum from 0
(defstruct Kind (name (size : :fixnum) convert ref put! read write! prototype)
  final: #t)

(defstruct (JSTyped ExoticObject) ((kind : Kind) (buffer : JSBuffer) (offset : :fixnum) (count : :fixnum))
  final: #t)

;;; properties

;; the value and the flags of one in the struct itself; the flags are #f without one
(def (own-property (obj : JSObject) key)
  (let (found (with-own-property (obj key value flags) (cons value flags)))
    (if found
      (values (car found) (cdr found))
      (values #f #f))))

;; 7.1.21 CanonicalNumericIndexString, for an array index: the fixnum, or a symbol
(def (string->key (str : :string))
  (let (n (string-length str))
    (if (and (fx> n 0) (fx< n 10)
             (char<=? #\0 (string-ref str 0) #\9)
             (or (fx= n 1) (not (eqv? (string-ref str 0) #\0))))
      (let loop ((i 0) (value 0))
        (if (fx< i n)
          (let (c (string-ref str i))
            (if (char<=? #\0 c #\9)
              (loop (fx1+ i) (fx+ (fx* value 10) (fx- (char->integer c) 48)))
              (string->symbol str)))
          value))
      (string->symbol str))))

;; what a key is as a value
(def (key->value key)
  (cond
   ((symbol? key) (symbol->string key))
   ((fixnum? key) (number->string key))
   (else key)))

(def (key->string key)
  => :string
  (cond
   ((JSSymbol? key)
    (string-append "Symbol(" (or (JSSymbol-description key) "") ")"))
   (else (: (key->value key) :string))))

;; 10.1.5 [[GetOwnProperty]] for any object
(def (get-own-property (obj : JSObject) key)
  (if (ExoticObject? obj)
    (Exotic-get-own obj key)
    (own-property obj key)))

;; a function has its JSFunction as the object
(defrule (as-object x)
  (let (v x) (if (procedure? v) (function-object v) v)))

;; 10.5 Proxy Object Internal Methods. builtins/reflect.ss has the methods of Exotic for these. The
;; handler is #f when it's revoked.
(defstruct (JSProxy ExoticObject) (target handler)
  final: #t)

;; the method of the handler, or #f
(def (proxy-trap (p : JSProxy) name)
  (unless p.handler
    (throw-type-error "this proxy is revoked"))
  (let (trap (get-stored p.handler name))
    (cond
     ((nullish? trap) #f)
     ((or (procedure? trap) (JSFunction? trap)) trap)
     (else (throw-type-error (string-append "the trap `" (symbol->string name) "` is not a function"))))))

(def (call-trap (p : JSProxy) trap . args)
  (property-value (apply call-with-this trap p.handler (property-value p.target) args)))

(def (proxy-get (p : JSProxy) key this)
  (let (trap (proxy-trap p 'get))
    (if trap
      (stored-value (call-trap p trap (key->value key) this))
      (get-from p.target key this))))

(def (proxy-has? (p : JSProxy) key)
  => :boolean
  (let (trap (proxy-trap p 'has))
    (if trap
      (let (value (call-trap p trap (key->value key)))
        (not (or (nullish? value) (memv value '(#f 0 "" 0. -0.)))))
      (has-property? p.target key))))

(def (proxy-put! (p : JSProxy) key value this)
  (let (trap (proxy-trap p 'set))
    (if trap
      (unless (eq? (call-trap p trap (key->value key) value this) #t)
        (throw-type-error (string-append "the trap `set` refused `" (key->string key) "`")))
      (put! p.target key value this))))

;; 10.1.8 [[Get]], without a call of [[Get]]: the value as it is stored, or an accessor. Calls
;; (found value flags), or (missing), or (proxy p) when the rest is up to a proxy.
(def (find-property obj key found missing proxy)
  (let loop ((obj obj))
    (cond
     ((JSObject? obj)
      (if (ExoticObject? obj)
        (if (JSProxy? obj)
          (proxy obj)
          (let ((values value flags) (Exotic-get-own obj key))
            (if flags
              (found value flags)
              (loop (&JSObject-proto obj)))))
        (let (shape (&JSObject-shape obj))
          (if (OrderedTable? shape)
            (let (e (ordered-ref shape key))
              (if e
                (found (&Entry-value e) (&Entry-flags e))
                (loop (&JSObject-proto obj))))
            (let (i (shape-index shape key))
              (if i
                (found (##vector-ref (&JSObject-values obj) i)
                       (##vector-ref (&Shape-flags shape) i))
                (loop (&JSObject-proto obj))))))))
     ((procedure? obj) (loop (function-object obj)))
     (else (missing)))))

;; the stored value of a property, for a value with properties in `obj`, and `this` for a getter
(def (get-from obj key this)
  (find-property obj key
    (lambda (value flags)
      (if (flag? flags ACCESSOR)
        (if (car value)
          (call-with-this (car value) this)
          (undefined))
        value))
    (lambda () (undefined))
    (lambda (p) (proxy-get p key this))))

;; calls a function, stored or not
(def (call-with-this f this . args)
  (cond
   ((JSFunction? f) (apply (JSFunction-method f) this args))
   ((procedure? f)
    (let (object (find-function f))
      (if (and object (JSFunction-method object))
        (apply (JSFunction-method object) this args)
        (apply f args))))
   (else
    (throw-type-error "this is not a function"))))

;; 10.2.5 MakeConstructor. It's made on first use, as most functions aren't constructors.
(def (function-prototype (f : :procedure))
  (let (object (function-object f))
    (let ((values value flags) (own-property object 'prototype))
      (if flags
        value
        (if (constructor? f)
          (let (proto (new-object))
            (own-put! proto 'constructor f HIDDEN)
            (own-put! object 'prototype proto WRITABLE)
            proto)
          (get-from object 'prototype f))))))

;; 7.3.2 Get and 7.3.3 GetV, as it is stored
(def (get-stored obj key)
  (cond
   ((JSObject? obj) (get-from obj key obj))
   ((procedure? obj)
    (if (eq? key 'prototype)
      (function-prototype obj)
      (get-from (function-object obj) key obj)))
   ((string? obj)
    (cond
     ((fixnum? key)
      (if (fx< key (string-length obj)) (char->String (string-ref obj key)) (undefined)))
     ((eq? key 'length) (string-length obj))
     (else (get-from String.prototype key obj))))
   ((or (fixnum? obj) (flonum? obj)) (get-from Number.prototype key obj))
   ((boolean? obj)   (get-from Boolean.prototype key obj))
   ((nullish? obj)
    (throw-type-error (string-append "can't read `" (key->string key) "` of "
                                     (if (null? obj) "null" "undefined"))))
   ((JSSymbol? obj)  (get-from Symbol.prototype key obj))
   ((JSBigInt? obj)  (get-from BigInt.prototype key obj))
   (else (get-foreign obj key))))

(defrule (get obj key)
  (property-value (get-stored obj key)))

;; 7.3.4 Set, which is always strict here. The value is `value`, and `this` is for a setter.
(def (put! obj key value (this obj))
  (def (fail)
    (throw-type-error (string-append "can't set `" (key->string key) "`")))
  (def stored (stored-value value))
  (def (put-in! target)
    (find-property target key
      (lambda (old flags)
        (cond
         ((flag? flags ACCESSOR)
          (if (cdr old)
            (call-with-this (cdr old) this value)
            (fail)))
         ((flag? flags WRITABLE) (add! target))
         (else (fail))))
      (lambda () (add! target))
      (lambda (p) (proxy-put! p key value this))))
  (def (add! target)
    (if (eq? this obj) (add-to! target) (add-to-other! this)))
  ;; “Let existingDescriptor be ? Receiver.[[GetOwnProperty]](P)”, when a prototype or Reflect.set
  ;; does this for another object
  (def (add-to-other! x)
    (let (target (if (or (JSObject? x) (procedure? x)) (as-object x) (fail)))
      (let ((values old flags) (get-own-property target key))
        (cond
         ((not flags) (add-to! target))
         ((and (flag? flags WRITABLE) (not (flag? flags ACCESSOR))) (define-own! target key value flags))
         (else (fail))))))
  (def (add-to! target)
    (if (ExoticObject? target)
      (unless (Exotic-put-own! target key stored DEFAULT)
        (fail))
      (or (with-own-property (target key old flags)
            (own-set-value! target key stored)
            #t)
          (if (&JSObject-extensible? target)
            (own-put! target key stored DEFAULT)
            (fail)))))
  (cond
   ((JSObject? obj)
    ;; the usual cases
    (if (and (JSArray? obj) (fixnum? key) (&JSObject-extensible? obj))
      (array-set! obj key stored)
      (put-in! obj)))
   ((procedure? obj)
    (when (eq? key 'prototype) (function-prototype obj))
    (put-in! (function-object obj)))
   ((nullish? obj)
    (throw-type-error (string-append "can't set `" (key->string key) "` of "
                                     (if (null? obj) "null" "undefined"))))
   ((or (string? obj) (number? obj) (boolean? obj) (JSSymbol? obj) (JSBigInt? obj))
    (fail))
   (else (put-foreign! obj key value)))
  value)

;; 7.3.5 CreateDataProperty and others: without looking at the prototypes
(def (define-own! obj key value (flags DEFAULT))
  (let (obj (as-object obj))
    (if (ExoticObject? obj)
      (Exotic-put-own! obj key (stored-value value) flags)
      (own-put! obj key (stored-value value) flags))))

;; adds one half of an accessor
(def (define-accessor! obj key getter setter (flags HIDDEN))
  (let (obj (as-object obj))
    (let ((values old old-flags) (get-own-property obj key))
      (let (old (if (and old-flags (flag? old-flags ACCESSOR)) old '(#f . #f)))
        (own-put! obj key
                  (cons (or (stored-value getter) (car old)) (or (stored-value setter) (cdr old)))
                  (fxior ACCESSOR (fxand flags (fxnot WRITABLE))))))))

;; 7.3.11 HasProperty
(def (has-property? obj key)
  => :boolean
  (: (find-property obj key (lambda (value flags) #t) (lambda () #f) (lambda (p) (proxy-has? p key)))
     :boolean))

(def (has-own-property? obj key)
  => :boolean
  (let ((values value flags) (get-own-property (as-object obj) key))
    (and flags #t)))

;; 13.5.1 The delete Operator, in strict mode
(def (delete! obj key)
  => :boolean
  (let (obj (as-object obj))
    (if (JSObject? obj)
      (let ((values value flags) (if (JSProxy? obj) (values #f CONFIGURABLE) (get-own-property obj key)))
        (when flags
          (unless (and (flag? flags CONFIGURABLE)
                       (if (ExoticObject? obj)
                         (Exotic-delete-own! obj key)
                         (begin (own-remove! obj key) #t)))
            (throw-type-error (string-append "can't delete `" (key->string key) "`"))))
        #t)
      #t)))

;; 10.1.11.1 OrdinaryOwnPropertyKeys: “in ascending numeric index order”, then “in ascending
;; chronological order of property creation”. Symbols are last.
(def (own-property-keys obj)
  => :list
  (let* ((obj (as-object obj))
         (keys (if (ExoticObject? obj)
                 (Exotic-own-keys obj)
                 (own-keys-in-order obj))))
    (append (sort-indexes (filter fixnum? keys))
            (filter symbol? keys)
            (filter (lambda (key) (and (JSSymbol? key) (not (JSSymbol-private? key)))) keys))))

(def (sort-indexes (keys : :list))
  => :list
  (let loop ((rest keys))
    (match rest
      ([a b . _] (if (fx< a b) (loop (cdr rest)) (list-sort fx< keys)))
      (else keys))))

(def (enumerable-own-keys obj)
  => :list
  (let (obj (as-object obj))
    (filter (lambda (key)
              (let ((values value flags) (get-own-property obj key))
                (and flags (flag? flags ENUMERABLE))))
            (own-property-keys obj))))

;;; Gerbil's own objects
;;;
;;; `obj.slot` is a slot, and `obj.method(...)` a method.

(def absent (cons #f #f))

(def (get-foreign obj key)
  (cond
   ((and (vector? obj) (fixnum? key))
    (if (fx< key (vector-length obj)) (vector-ref obj key) (undefined)))
   ((and (vector? obj) (eq? key 'length)) (vector-length obj))
   ((and (symbol? key) (object? obj))
    (let (value (slot-ref obj key (lambda (obj key) absent)))
      (cond
       ((not (eq? value absent)) value)
       ((method-ref obj key)
        => (lambda (method) (new-function #f method #f key)))
       (else (get-from (if (Error? obj) Error.prototype Object.prototype) key obj)))))
   (else (get-from Object.prototype key obj))))

(def (put-foreign! obj key value)
  (cond
   ((and (vector? obj) (fixnum? key))
    (vector-set! obj key value))
   ((and (symbol? key) (object? obj))
    (slot-set! obj key value
               (lambda (obj key) (throw-type-error (string-append "there is no slot `" (key->string key) "`")))))
   (else
    (throw-type-error (string-append "can't set `" (key->string key) "`")))))

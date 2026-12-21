;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; inline caches: where a property was the last time
;;;
;;; Each place in a program that reads or writes a property, calls a method, or makes an object has
;;; a site, which is a vector in a variable of the module. It remembers for a few shapes where the
;;; value is. What isn't there goes the usual way, and is then remembered if that's possible.
;;;
;;; An entry is never changed, only replaced, so a thread always sees one that fits together. It's
;;; valid as long as the object has the shape, and the prototypes on the way to the property are the
;;; same and have the same shapes. So nothing has to be told when a prototype changes.
(import ./object
        ./operator
        ./runtime)
(export #t)

;;; the struct itself. The type is at 0 and the slots of JSObject follow.

(defrule (proto-of obj)  (##unchecked-structure-ref obj 1 #f #f))
(defrule (shape-of obj)  (##unchecked-structure-ref obj 2 #f #f))
(defrule (values-of obj) (##unchecked-structure-ref obj 3 #f #f))
(defrule (set-shape-of! obj shape)   (##unchecked-structure-set! obj shape 2 #f #f))
(defrule (set-values-of! obj values) (##unchecked-structure-set! obj values 3 #f #f))
;; Whether it can have a shape. If its shape is one from an entry, it's a JSObject.
(defrule (shaped? x)
  (and (##structure? x) (##fx> (##structure-length x) 3)))

;;; sites and entries

;; An entry has
;;   0  the shape, if the property is in the object itself, and otherwise #f
;;   1  the index of the value, or #f if there's no such property
;;   2  the shape of the object
;;   3  #f, or the prototypes to check: [p shape p shape ...], with () at the end if it's all of them
;;   4  the prototype with the value, or #f for the object itself. For a new property, the next shape
;;   5  the key, which is the same each time except for a private name
;; and those of `remember-get!`, for calls of a method
;;   6  the shape of the object, if the property is in its prototype, and otherwise #f
;;   7  the shape of the prototype
(defrule (make-entry arg ...) (vector arg ...))
;; one that fits nothing
(def no-entry (make-entry #f #f (list 'none) #f #f #f #f #f))

(def ways 4)
;; After so many entries it stops: the shapes are always new ones there.
(def max-entries 100)

(def (make-site)
  (vector no-entry no-entry no-entry no-entry 0))

(def (remember! (site : :vector) entry)
  => :void
  (let (n (##vector-ref site ways))
    (when (fx< n max-entries)
      (##vector-set! site ways (fx1+ n))
      (##vector-set! site 3 (##vector-ref site 2))
      (##vector-set! site 2 (##vector-ref site 1))
      (##vector-set! site 1 (##vector-ref site 0))
      (##vector-set! site 0 entry))))

;; The value with the first entry for the shape that passes the test, or `otherwise`
(defrule (with-entry (entry site shape) test value otherwise)
  (let ((s site) (sh shape))
    (let loop ((i 0))
      (if (##fx= i 4)
        otherwise
        (let (entry (##vector-ref s i))
          (if (and (eq? (##vector-ref entry 2) sh) test)
            value
            (loop (##fx+ i 1))))))))

(def (same-prototypes? obj links)
  (let loop ((links links) (proto (&JSObject-proto obj)))
    (cond
     ((null? links) #t)
     ((null? (##car links)) (null? proto))
     ;; if it's the same one, it's a JSObject
     ((and (eq? proto (##car links)) (eq? (&JSObject-shape proto) (##cadr links)))
      (loop (##cddr links) (&JSObject-proto proto)))
     (else #f))))

;; Whether all properties with this key are where the shape says. Exotic objects other than arrays
;; have a shape of their own from the start (`exotic-shape`), and so do arrays.
(def (has-shape? obj key)
  (and (JSObject? obj)
       (Shape? (&JSObject-shape obj))
       (or (not (ExoticObject? obj))
           (and (JSArray? obj) (not (fixnum? key)) (not (eq? key 'length))))))

;; Looks for the property in the object and up to 5 prototypes. Calls (found holder index flags links),
;; with a holder of #f for the object itself, or (missing links), or is #f if it can't be remembered.
(def (locate obj key found missing)
  (let loop ((holder obj) (links []) (depth 0))
    (cond
     ((null? holder) (missing (reverse (cons [] links))))
     ((or (fx> depth 5) (not (has-shape? holder key))) #f)
     (else
      (let* ((shape (&JSObject-shape holder))
             (own? (eq? holder obj))
             (links (if own? links (cons* shape holder links)))
             (i (shape-index shape key)))
        (if i
          (found (if own? #f holder) i (vector-ref (Shape-flags shape) i) (reverse links))
          (loop (&JSObject-proto holder) links (fx1+ depth))))))))

;;; 7.3.2 Get

(def (remember-get! obj key site)
  (locate obj key
    (lambda (holder i flags links)
      (unless (flag? flags ACCESSOR)
        (let (shape (&JSObject-shape obj))
          (if holder
            (remember! site (make-entry #f i shape links holder key
                                        (and (eq? holder (&JSObject-proto obj)) shape)
                                        (&JSObject-shape holder)))
            (remember! site (make-entry shape i shape #f #f key #f #f))))))
    (lambda (links)
      (remember! site (make-entry #f #f (&JSObject-shape obj) links #f key #f #f)))))

;; the stored value of a property in `obj`, and `this` for a getter
(def (cached-get-from obj key this site)
  (def (slow)
    (when (has-shape? obj key) (remember-get! obj key site))
    (get-from obj key this))
  (if (shaped? obj)
    (with-entry (entry site (shape-of obj))
      (let (links (##vector-ref entry 3)) (or (not links) (same-prototypes? obj links)))
      (let (i (##vector-ref entry 1))
        (if i
          (##vector-ref (values-of (or (##vector-ref entry 4) obj)) i)
          (undefined)))
      (slow))
    (slow)))

;; `get-stored` for a key that is a symbol
(def (cached-get-stored obj key site)
  (cond
   ((shaped? obj)
    (if (and (eq? key 'length) (JSArray? obj))
      (JSArray-count obj)
      (with-entry (entry site (shape-of obj))
        (let (links (##vector-ref entry 3)) (or (not links) (same-prototypes? obj links)))
        (let (i (##vector-ref entry 1))
          (if i
            (##vector-ref (values-of (or (##vector-ref entry 4) obj)) i)
            (undefined)))
        (begin
          (when (has-shape? obj key) (remember-get! obj key site))
          (get-stored obj key)))))
   ((string? obj)
    (if (eq? key 'length) (string-length obj) (cached-get-from String.prototype key obj site)))
   ((procedure? obj)
    (if (eq? key 'prototype) (function-prototype obj) (cached-get-from (function-object obj) key obj site)))
   (else (get-stored obj key))))

;; obj.key, where `key` is a literal symbol
(defrule (cached-get site obj key)
  (let* ((o obj) (entry (##vector-ref site 0)))
    (shown-value
     (if (and (shaped? o) (eq? (shape-of o) (##vector-ref entry 0)))
       (##vector-ref (values-of o) (##vector-ref entry 1))
       (cached-get-stored o key site)))))

(defrule (cached-get-length site obj)
  (let (o obj)
    (if (JSArray? o) (JSArray-count o) (shown-value (cached-get-stored o 'length site)))))

;; super.key
(def (cached-super-get-stored site home key this)
  (cached-get-from (prototype-of home) key this site))
(defrule (cached-super-get site home key this)
  (shown-value (cached-super-get-stored site home key this)))
(defrule (cached-super-call site home key this arg ...)
  (let ((f (cached-super-get-stored site home key this)) (t this))
    (call-stored f t key arg ...)))

;;; 13.3.6 Function Calls

;; obj.key(arg ...). The first entry is checked here if the method is in the prototype.
(defrule (cached-call-property site obj key arg ...)
  (let* ((this obj)
         (entry (##vector-ref site 0))
         (f (if (and (shaped? this)
                     (eq? (shape-of this) (##vector-ref entry 6))
                     (eq? (proto-of this) (##vector-ref entry 4))
                     (eq? (shape-of (##vector-ref entry 4)) (##vector-ref entry 7)))
              (##vector-ref (values-of (##vector-ref entry 4)) (##vector-ref entry 1))
              (cached-get-stored this key site))))
    (call-stored f this key arg ...)))

;;; 7.3.4 Set

;; What an assignment will do, which is known before it
(def (remember-put! obj key site)
  (let (shape (&JSObject-shape obj))
    (def (remember-add! links)
      (when (fx< (vector-length (Shape-keys shape)) shared-keys)
        (remember! site (make-entry #f (vector-length (Shape-keys shape)) shape links
                                    (shape-add shape key DEFAULT) key))))
    (locate obj key
      (lambda (holder i flags links)
        (when (and (flag? flags WRITABLE) (not (flag? flags ACCESSOR)))
          (if holder
            (remember-add! links)
            (remember! site (make-entry shape i shape #f #f key)))))
      remember-add!)))

(defrule (add-value! obj n shape value)
  (begin
    (##vector-set! (values-with-room obj n 1) n value)
    (set-shape-of! obj shape)))

;; the values of `obj`, which has `n`, with room for `count` more
(defrule (values-with-room obj n count)
  (let (values (values-of obj))
    (if (##fx<= (##fx+ n count) (##vector-length values))
      values
      (more-values! obj n count))))
(def (more-values! obj n count)
  (let (more (make-vector (fxmax 4 (fx* n 2) (fx+ n count)) #f))
    (subvector-move! (values-of obj) 0 n more 0)
    (set-values-of! obj more)
    more))

(def (cached-put-value! obj key value site)
  (if (shaped? obj)
    (with-entry (entry site (shape-of obj))
      (let (links (##vector-ref entry 3))
        (or (not links) (and (&JSObject-extensible? obj) (same-prototypes? obj links))))
      (let ((i (##vector-ref entry 1)) (next (##vector-ref entry 4)) (new (stored value)))
        (if next
          (add-value! obj i next new)
          (##vector-set! (values-of obj) i new))
        value)
      (begin
        (when (has-shape? obj key) (remember-put! obj key site))
        (put! obj key value)))
    (put! obj key value)))

;; obj.key = value
(defrule (cached-put! site obj key value)
  (let* ((o obj) (v value) (entry (##vector-ref site 0)))
    (if (and (shaped? o) (eq? (shape-of o) (##vector-ref entry 0)))
      (begin (##vector-set! (values-of o) (##vector-ref entry 1) (stored v)) v)
      (cached-put-value! o key v site))))

;; obj.key = value, and so on. `keys` is the list of the different symbols, and each `i` is the
;; index of a key in it. An object without any of them, such as a new one, is checked only once.
;; Otherwise it's one after the other. So the code of a `value` is there twice, and it has to be
;; something that can't do anything.
(defrule (cached-put-all! site obj keys count (i key put-site value) ...)
  (let* ((o obj) (entry (group-entry o keys site)))
    (if entry
      (let* ((n (##vector-ref entry 1)) (values (values-with-room o n count)))
        (##vector-set! values (##fx+ n i) (stored value)) ...
        (set-shape-of! o (##vector-ref entry 4)))
      (begin (cached-put! put-site obj key value) ...))))

;; An entry is as for one property that is added, with the index of the first. It has #f instead if
;; objects with this shape don't get them all as new ones.
(def (group-entry obj keys site)
  (and (shaped? obj)
       (with-entry (entry site (shape-of obj))
         (let (links (##vector-ref entry 3))
           (or (not links) (and (&JSObject-extensible? obj) (same-prototypes? obj links))))
         (and (##vector-ref entry 1) entry)
         (begin
           (when (and (&JSObject-extensible? obj) (andmap (cut has-shape? obj <>) keys))
             (remember-group! obj keys site))
           #f))))

(def (remember-group! obj keys site)
  (let* ((shape (&JSObject-shape obj)) (n (vector-length (Shape-keys shape))))
    ;; the longest list of prototypes has those of the others
    (let loop ((rest keys) (links []))
      (def (add more)
        (loop (cdr rest) (if (fx> (length more) (length links)) more links)))
      (cond
       ((pair? rest)
        (unless (locate obj (car rest)
                  (lambda (holder i flags links)
                    (and holder (flag? flags WRITABLE) (not (flag? flags ACCESSOR))
                         (begin (add links) #t)))
                  (lambda (links) (add links) #t))
          (remember! site (make-entry #f #f shape #f #f #f))))
       ((fx<= (fx+ n (length keys)) shared-keys)
        (remember! site (make-entry #f n shape links
                                    (foldl (lambda (key shape) (shape-add shape key DEFAULT)) shape keys)
                                    #f)))))))

;;; fields, and private names. The key can be another one if the class is evaluated again.

(defrule (def-cached-define name flags slow)
  (def (name site obj key value)
    (def (add-slowly)
      (when (and (has-shape? obj key) (not (shape-index (&JSObject-shape obj) key)))
        (let* ((shape (&JSObject-shape obj)) (n (vector-length (Shape-keys shape))))
          (when (fx< n shared-keys)
            (remember! site (make-entry #f n shape #f (shape-add shape key flags) key)))))
      (slow obj key value))
    (if (shaped? obj)
      (with-entry (entry site (shape-of obj))
        (eq? (##vector-ref entry 5) key)
        (add-value! obj (##vector-ref entry 1) (##vector-ref entry 4) (stored value))
        (add-slowly))
      (add-slowly))))

(def-cached-define cached-define-own!  DEFAULT  define-own!)
(def-cached-define cached-private-add! WRITABLE private-add!)

(def (cached-private-stored obj name site)
  (def (slow)
    (let (value (private-stored obj name))
      (when (has-shape? obj name) (remember-get! obj name site))
      value))
  (if (shaped? obj)
    (with-entry (entry site (shape-of obj))
      (and (eq? (##vector-ref entry 5) name) (not (##vector-ref entry 3)))
      (##vector-ref (values-of obj) (##vector-ref entry 1))
      (slow))
    (slow)))
(defrule (cached-private-get site obj name)
  (shown-value (cached-private-stored obj name site)))
(defrule (cached-private-call site obj name arg ...)
  (let* ((this obj) (n name) (f (cached-private-stored this n site)))
    (call-stored f this n arg ...)))

(def (cached-private-set! site obj name value)
  (def (slow)
    (private-set! obj name value)
    (when (has-shape? obj name) (remember-put! obj name site))
    value)
  (if (shaped? obj)
    (with-entry (entry site (shape-of obj))
      (and (eq? (##vector-ref entry 5) name) (not (##vector-ref entry 3)))
      (begin (##vector-set! (values-of obj) (##vector-ref entry 1) (stored value)) value)
      (slow))
    (slow)))

;;; object literals

;; the shape of an object with these keys, which are different symbols and not too many
(def (literal-shape keys)
  (foldl (lambda (key shape) (shape-add shape key DEFAULT)) empty-shape keys))
;; each value is one as it's stored
(defrule (literal-object shape value ...)
  (make-JSObject Object.prototype shape (vector value ...) #t))

;;; 13.3.5 The new Operator
;;;
;;; A site for this has vectors with
;;;   0  the function, if it has a [[Construct]], and otherwise #f
;;;   1  its [[Construct]]
;;;   2  the function
;;;   3  its JSFunction

;; new.target is another one for super()
(defrule (cached-construct site f new-target arg ...)
  (let* ((g f) (entry (##vector-ref site 0)))
    (if (and (procedure? g) (eq? g (##vector-ref entry 0)))
      ((##vector-ref entry 1) new-target arg ...)
      (construct-function site g new-target arg ...))))
(defrule (cached-new site f arg ...)
  (let (g f) (cached-construct site g g arg ...)))

(def (construct-function site f new-target . args)
  (def (call entry)
    (let (object (##vector-ref entry 3))
      (cond
       ((##vector-ref entry 1) => (lambda (construct) (apply construct new-target args)))
       ((and (JSFunction-method object) (eq? f new-target))
        (let* ((this (new-object (function-prototype* object f)))
               (value (apply (JSFunction-method object) this args)))
          (constructed value this)))
       (else (apply construct f new-target args)))))
  (with-entry (entry site f)
    #t
    (call entry)
    (if (constructor? f)
      (let* ((object (function-object f)) (construct (JSFunction-construct object))
             (entry (make-entry (and construct f) construct f object)))
        (remember! site entry)
        (call entry))
      (construct f new-target))))

;; what `prototype-for` finds, when the object is known
(def (function-prototype* object f)
  (let (proto (or (with-own-property (object 'prototype value flags) value)
                  (function-prototype f)))
    (if (JSObject? proto) proto Object.prototype)))

;;; 10.1.13 OrdinaryCreateFromConstructor
;;;
;;; A site for this has vectors with
;;;   0  the last object, until the number of its properties is known
;;;   1  that number, for the size of the next ones, or #f
;;;   2  new.target, which is a class, so its `prototype` can't change
;;;   3  its prototype
(def (cached-allocate site new-target)
  (with-entry (entry site new-target)
    #t
    (let (size (or (##vector-ref entry 1) (learn-size! entry)))
      (if size
        (make-JSObject (##vector-ref entry 3) empty-shape (if (eq? size 0) #() (make-vector size #f)) #t)
        (let (object (new-object (##vector-ref entry 3)))
          (##vector-set! entry 0 object)
          object)))
    (begin
      (when (procedure? new-target)
        (with-own-property ((function-object new-target) 'prototype proto flags)
          (when (and (eq? flags 0) (JSObject? proto))
            (remember! site (make-entry #f #f new-target proto)))))
      (allocate new-target))))

(def (learn-size! entry)
  (let (object (##vector-ref entry 0))
    (and object
         (let* ((shape (&JSObject-shape object))
                (size (if (Shape? shape) (vector-length (Shape-keys shape)) 0)))
           (##vector-set! entry 1 size)
           (##vector-set! entry 0 #f)
           size))))

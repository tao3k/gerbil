;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; what the code that compiler.ss makes calls: functions, classes, iteration, generators
(import :std/error
        ./object
        ./operator)
(export #t)

;;; variables

;; what a `let`, `const` or `class` has before its declaration ran
(def unset (cons 'unset #f))

(defrule (check-set x name)
  (let (v x)
    (if (eq? v unset)
      (throw-reference-error (string-append "can't use `" (symbol->string 'name) "` before its declaration"))
      v)))

(def (assign-constant name)
  (throw-type-error (string-append "`" (symbol->string name) "` is a constant")))

;;; 13.3 Left-Hand-Side Expressions

(def (not-a-function name)
  (throw-type-error (string-append name " is not a function")))

;; What a[key] is for a call. The elements of an array aren't always as they're stored elsewhere.
(def (get-method obj key)
  (stored (get-stored obj key)))

;; a[key](arg ...): `this` is `a`
(defrule (call-property obj key arg ...)
  (let* ((this obj) (k key) (f (get-method this k)))
    (call-stored f this k arg ...)))
;; the same when it was looked up already
(defrule (call-stored f this key arg ...)
  (cond
   ((JSFunction? f) ((&JSFunction-method f) this arg ...))
   ((procedure? f)  (f arg ...))
   (else (not-a-function (key->string key)))))

(def (apply-property this key args)
  (let (f (get-method this key))
    (cond
     ((JSFunction? f) (apply (JSFunction-method f) this args))
     ((procedure? f)  (apply f args))
     (else (not-a-function (key->string key))))))

;; A variable as the function of a call. Gerbil doesn't compile a call of something that can't be a
;; procedure, but here that's an error when the program runs.
(defrule (callee f) (:- f :t))

;; f(arg ...) where `f` is anything
(defrule (call-value f arg ...)
  (let (v f)
    (if (procedure? v)
      (v arg ...)
      (not-a-function "this"))))

(def (apply-value f args)
  (if (procedure? f)
    (apply f args)
    (not-a-function "this")))

;; 13.3.7 The super Keyword
(def (super-get home key this)
  (property-value (get-from (prototype-of home) key this)))
(def (super-call home key this . args)
  (apply call-with-this (get-from (prototype-of home) key this) this args))

;; a[key], for any value of the key. An element that's there is read and written in place.
(defrule (get-index obj key)
  (let* ((o obj) (k key))
    (if (and (fixnum? k) (JSArray? o) (##fx>= k 0) (##fx< k (&JSArray-count o)))
      (shown-value (##vector-ref (&JSArray-elements o) k))
      (get-index-slowly o k))))
(defrule (put-index! obj key value)
  (let* ((o obj) (k key) (v value))
    (if (and (fixnum? k) (JSArray? o) (##fx>= k 0) (##fx< k (&JSArray-count o)) (&JSObject-extensible? o))
      (begin (##vector-set! (&JSArray-elements o) k (stored v)) v)
      (put-index-slowly! o k v))))

(def (get-index-slowly obj key)
  (cond
   ((and (fixnum? key) (fx>= key 0))
    (cond
     ((JSTyped? obj) ((&Kind-read (&JSTyped-kind obj)) obj key))
     ((string? obj)
      (if (fx< key (string-length obj)) (char->String (string-ref obj key)) (undefined)))
     ((and (JSArray? obj) (fx<= key max-index)) (property-value (array-ref obj key)))
     (else (get obj (to-key key)))))
   ((nullish? obj) (throw-type-error "undefined and null have no properties"))
   (else
    (let (key (to-key key))
      (if (and (fixnum? key) (or (JSArray? obj) (JSTyped? obj)))
        (get-index-slowly obj key)
        (get obj key))))))
(def (put-index-slowly! obj key value)
  (cond
   ((and (fixnum? key) (fx>= key 0))
    (cond
     ((JSTyped? obj) ((&Kind-write! (&JSTyped-kind obj)) obj key value) value)
     ((and (JSArray? obj) (fx<= key max-index) (JSObject-extensible? obj))
      (array-set! obj key (stored-value value))
      value)
     (else (put! obj (to-key key) value))))
   (else (put! obj (to-key key) value))))

;; 13.2.8.4 GetTemplateObject: “each TemplateLiteral in the program code of a realm is associated
;; with a unique template object”. It's found by the literal list in the code.
(def template-objects (make-hash-table-eq))
(def (template-object cooked raw)
  (or (hash-get template-objects raw)
      (let (object (list->array cooked))
        (define-own! object 'raw (list->array raw) 0)
        (hash-put! template-objects raw object)
        object)))

;;; 10.2 functions and classes

;; a function that uses `this`, as a value and as the value of a property
(def (method->function method (info #f))
  (property-value (new-function #f method #f info)))
(def (method->property method (info #f))
  (new-function #f method #f info))

;; what [[Construct]] returns: “If result.[[Value]] is an Object, return result.[[Value]]”
(defrule (constructed value this)
  (let (v value)
    (if (and (not (undefined? v)) (object-value? v)) v this)))
;; 10.2.2: “If thisBinding is [...] and result.[[Value]] is not undefined, throw a TypeError”
(defrule (constructed-derived value this)
  (let (v value)
    (cond
     ((undefined? v) this)
     ((object-value? v) v)
     (else (throw-type-error "a constructor can only return an object")))))
;; 9.1.1.3.1 BindThisValue
(defrule (bind-this! this value)
  (let (v value)
    (if (eq? this unset)
      (set! this v)
      (throw-reference-error "super() was already called"))))

;; A function that uses `new.target`, which is the first parameter of `f`, and `this` the second
(def (function-with-new-target f info)
  (let (object (new-function #f (lambda (this . args) (apply f (undefined) this args)) #f info))
    (set! (JSFunction-construct object)
      (lambda (new-target . args)
        (let (this (allocate new-target))
          (constructed (apply f new-target this args) this))))
    (property-value object)))

;; 10.1.13 OrdinaryCreateFromConstructor
(def (prototype-for new-target (default Object.prototype))
  (if (procedure? new-target)
    (let (proto (get new-target 'prototype))
      (if (JSObject? proto) proto default))
    default))

(def (allocate new-target)
  (new-object (prototype-for new-target)))

;; 13.3.5 The new Operator, and 7.3.14 Construct. Any procedure of Gerbil that returns an object
;; can be a constructor.
(def (js-new f . args)
  (apply construct f f args))

(def (construct f new-target . args)
  (unless (constructor? f)
    (throw-type-error "this is not a constructor"))
  (using (object (function-object f) :- JSFunction)
    (if object.construct
      (apply object.construct new-target args)
      (let* ((this (and (or object.method (not (eq? f new-target))) (allocate new-target)))
             (value (if object.method (apply object.method this args) (apply f args))))
        (cond
         ((object-value? value) value)
         (this this)
         (else (allocate new-target)))))))

;; 15.7.14 ClassDefinitionEvaluation, without the elements
(def (make-class info parent? parent constructor)
  (when (and parent? (not (null? parent)) (not (procedure? parent)))
    (throw-type-error "a class can only extend a constructor or null"))
  (let* ((proto (new-object (cond
                             ((not parent?) Object.prototype)
                             ((null? parent) [])
                             (else (get parent 'prototype)))))
         (f (lambda args
              (throw-type-error (string-append "class " (name->string (vector-ref info 1))
                                               " needs `new`"))))
         (object (new-function f #f constructor info)))
    (describe! object)
    (when (procedure? parent)
      (set! (JSObject-proto object) parent))
    (own-put! object 'prototype proto 0)
    (own-put! proto 'constructor f HIDDEN)
    (register-function! object)
    f))

;; 7.3.33 InitializeInstanceElements. `initialize` is #f until the class is complete
(defrule (initialize-fields! initialize this)
  (let (f initialize) (when f (f this))))
(def (no-fields this) (void))

(def (super-construct parent new-target . args)
  (apply construct parent new-target args))

;; 7.3.28 PrivateFieldAdd, 7.3.26 PrivateGet and 7.3.27 PrivateSet. The names are symbols that
;; aren't in the list of the keys.
(def (make-private-name name)
  (make-JSSymbol name #t))
(def (private-add! obj name value (flags WRITABLE))
  (let (obj (as-object obj))
    (when (has-own-property? obj name)
      (throw-type-error (string-append "this object already has " (JSSymbol-description name))))
    (own-put! obj name (stored-value value) flags)))
(def (private-stored obj name)
  (let (object (as-object obj))
    (let ((values value flags)
          (if (JSObject? object) (own-property object name) (values #f #f)))
      (cond
       ((not flags)
        (throw-type-error (string-append "this object has no " (JSSymbol-description name))))
       ((flag? flags ACCESSOR)
        (if (car value) (call-with-this (car value) obj)
            (throw-type-error (string-append (JSSymbol-description name) " has no getter"))))
       (else value)))))
(def (private-get obj name)
  (property-value (private-stored obj name)))
(def (private-set! obj name value)
  (let (object (as-object obj))
    (let ((values old flags)
          (if (JSObject? object) (own-property object name) (values #f #f)))
      (cond
       ((not flags)
        (throw-type-error (string-append "this object has no " (JSSymbol-description name))))
       ((flag? flags ACCESSOR)
        (if (cdr old) (call-with-this (cdr old) obj value)
            (throw-type-error (string-append (JSSymbol-description name) " has no setter"))))
       ((flag? flags WRITABLE) (own-set-value! object name (stored-value value)))
       (else (throw-type-error (string-append (JSSymbol-description name) " can't be set"))))
      value)))
(def (private-has? obj name)
  (let (object (as-object obj))
    (unless (object-value? obj) (throw-type-error "`in` needs an object"))
    (and (JSObject? object) (has-own-property? object name))))

(def (private-add-method! this name kind method)
  (case kind
    ((get set)
     (let* ((object (as-object this))
            ((values old flags) (own-property object name))
            (old (if flags old '(#f . #f)))
            (method (stored-value method)))
       (when (if (eq? kind 'get) (car old) (cdr old))
         (throw-type-error (string-append "this object already has " (JSSymbol-description name))))
       (own-put! object name
                 (if (eq? kind 'get) (cons method (cdr old)) (cons (car old) method))
                 ACCESSOR)))
    (else (private-add! this name method 0))))
(def (private-call obj name . args)
  (apply call-with-this (private-stored obj name) obj args))

;;; objects and patterns

(defrule (default value initializer)
  (let (v value) (if (undefined? v) initializer v)))

;; the arguments of a function that uses `arguments`
(def (arguments-after args n)
  (if (or (fx= n 0) (null? args)) args (arguments-after (cdr args) (fx1- n))))
(def (argument-ref args n)
  (match (arguments-after args n)
    ([x . _] x)
    (else (undefined))))

;; 13.2.5.5: `__proto__: value` in an object literal
(def (set-literal-prototype! object proto)
  (when (or (null? proto) (JSObject? proto) (procedure? proto))
    (set! (JSObject-proto object) proto)))

;; 7.3.25 CopyDataProperties
(def (copy-properties! target source (except []))
  (cond
   ((nullish? source) target)
   ((string? source)
    (let loop ((i 0))
      (if (fx< i (string-length source))
        (begin
          (define-own! target i (string (string-ref source i)))
          (loop (fx1+ i)))
        target)))
   ((or (JSObject? source) (procedure? source))
    (for-each (lambda (key)
                (unless (memq key except)
                  (define-own! target key (get source key))))
              (enumerable-own-keys source))
    target)
   (else target)))

(def (rest-properties source . except)
  (check-object source)
  (copy-properties! (new-object) source except))

;;; 7.4 iteration
;;;
;;; An Iteration is a procedure that returns the next value or `done`, and one that stops it.

(defstruct Iteration (next stop finished?)
  final: #t)

(def done (cons 'done #f))
(defrule (done? x) (eq? x done))

(def (next-value (it : Iteration))
  (if it.finished?
    done
    ;; after an error it's finished too
    (begin
      (set! it.finished? #t)
      (let (value (it.next))
        (unless (done? value) (set! it.finished? #f))
        value))))

(def (next-or-undefined it)
  (let (value (next-value it))
    (if (done? value) (undefined) value)))

;; 7.4.11 IteratorClose
(def (stop! (it : Iteration))
  (unless it.finished?
    (set! it.finished? #t)
    (when it.stop (it.stop)))
  (void))

(def (index-iteration size ref)
  (let (i -1)
    (make-Iteration (lambda ()
                      (set! i (fx1+ i))
                      (if (fx< i (size)) (ref i) done))
                    #f #f)))

;; For the code between the steps of an iterator: “If iteratorRecord.[[Done]] is false, return
;; ? IteratorClose(iteratorRecord, status)”, and the error of `body` is the one that stays
(defrule (stopping it body)
  (with-catch (lambda (e)
                (with-catch void (lambda () (stop! it)))
                (raise e))
              (lambda () body)))

;; 7.4.3 GetIterator, also for what Gerbil has. () is an empty list here, and not null.
(def (iterate x)
  (cond
   ((and (JSArray? x) (eq? (get-stored x Symbol.iterator) array-values))
    (index-iteration (lambda () (JSArray-count x))
                     (lambda (i) (property-value (vector-ref (JSArray-elements x) i)))))
   ((string? x)
    (index-iteration (lambda () (string-length x)) (lambda (i) (char->String (string-ref x i)))))
   ((or (pair? x) (null? x)) (list-iteration x))
   ((vector? x)
    (index-iteration (lambda () (vector-length x)) (lambda (i) (vector-ref x i))))
   ((hash-table? x)
    (list-iteration (map (lambda (p) (list->array [(car p) (cdr p)])) (hash->list x))))
   (else
    (let (method (if (nullish? x) x (get-stored x Symbol.iterator)))
      (if (nullish? method)
        (throw-type-error "this is not iterable")
        (iterator->iteration (call-with-this method x)))))))

(def (list-iteration lst)
  (make-Iteration (lambda ()
                    (match lst
                      ([x . rest] (set! lst rest) x)
                      (else done)))
                  #f #f))

(def (iterator->iteration iterator)
  (let (next (get-stored iterator 'next))
    (make-Iteration
     (lambda ()
       (let (result (call-with-this next iterator))
         (unless (object-value? result)
           (throw-type-error "the result of an iterator has to be an object"))
         (if (truthy? (get result 'done))
           done
           (get result 'value))))
     (lambda ()
       (let (method (get-stored iterator 'return))
         (unless (or (nullish? method) (object-value? (call-with-this method iterator)))
           (throw-type-error "the result of `return` has to be an object"))))
     #f)))

(def (iterable->list x)
  (if (pair? x)
    x
    (let (it (iterate x))
      (let loop ((values []))
        (let (value (next-value it))
          (if (done? value) (reverse values) (loop [value . values])))))))

(def (rest->array it)
  (let loop ((values []))
    (let (value (next-value it))
      (if (done? value) (list->array (reverse values)) (loop [value . values])))))

;; [a, ...b]: each part is a list
(def (concat->array . lists)
  (list->array (apply append lists)))

;; 14.7.5.9 EnumerateObjectProperties
(def (enumerate-keys x)
  (if (nullish? x)
    []
    (let loop ((obj (if (string? x) (string->keys x) (as-object x))) (seen []) (keys []))
      (if (JSObject? obj)
        (let (own (filter (lambda (key) (and (not (JSSymbol? key)) (not (memq key seen))))
                          (own-property-keys obj)))
          (loop (as-object (JSObject-proto obj))
                (append own seen)
                (append keys
                        (filter (lambda (key)
                                  (let ((values value flags) (get-own-property obj key))
                                    (and flags (flag? flags ENUMERABLE))))
                                own))))
        (map key->value keys)))))

(def (string->keys (str : :string))
  (list->array (map string (string->list str))))

;; The iterators of the built-in objects. Each type has a prototype with its own `next`.
(defstruct (JSIterator JSObject) ((iteration : Iteration) type)
  final: #t)

(def (iteration->iterator it (proto Iterator.helper))
  => JSIterator
  (make-JSIterator proto empty-shape #() #t it proto))

(def (check-iterator x type)
  (unless (and (JSIterator? x) (eq? (JSIterator-type x) type))
    (throw-type-error "this is not the right iterator"))
  x)

(def (make-iterator-prototype tag)
  (let (proto (new-object Iterator.prototype))
    (define-own! proto 'next
      (method->property
       (lambda (this . _)
         (let (value (next-value (JSIterator-iteration (check-iterator this proto))))
           (if (done? value) (iterator-result (undefined) #t) (iterator-result value #f))))
       (make-info 'next 0))
      HIDDEN)
    (when tag (define-own! proto Symbol.toStringTag tag CONFIGURABLE))
    proto))

(def Iterator.array  (make-iterator-prototype "Array Iterator"))
(def Iterator.map    (make-iterator-prototype "Map Iterator"))
(def Iterator.set    (make-iterator-prototype "Set Iterator"))
(def Iterator.string (make-iterator-prototype "String Iterator"))
(def Iterator.regexp (make-iterator-prototype "RegExp String Iterator"))
;; 27.1.2.1 %IteratorHelperPrototype% and 27.1.3.2.1.1 %WrapForValidIteratorPrototype%
(def Iterator.helper (make-iterator-prototype "Iterator Helper"))
(def Iterator.wrap   (make-iterator-prototype #f))
(for-each
 (lambda (proto)
   (define-own! proto 'return
     (method->property
      (lambda (this . _)
        (stop! (JSIterator-iteration (check-iterator this proto)))
        (iterator-result (undefined) #t))
      (make-info 'return 0))
     HIDDEN))
 [Iterator.helper Iterator.wrap])

(def (iterator-result value done?)
  (let (object (new-object))
    (own-put! object 'value (stored-value value) DEFAULT)
    (own-put! object 'done done? DEFAULT)
    object))

(def array-values
  (method->property (lambda (this . _)
                      (if (JSArray? this)
                        (iteration->iterator (index-iteration (lambda () (JSArray-count this))
                                                              (lambda (i) (property-value (vector-ref (JSArray-elements this) i))))
                                             Iterator.array)
                        ;; anything with a length
                        (let (this (if (nullish? this) (check-object this) this))
                          (iteration->iterator (index-iteration (lambda () (to-integer (get this 'length)))
                                                                (lambda (i) (get this i)))
                                               Iterator.array))))
                    (make-info 'values 0)))

;;; coroutines, for generators and async functions
;;;
;;; The body runs in a continuation of its own. It's the one of the first call of `resume`, so an
;;; exception of the body is given to `resume` as a value, to be raised there.

(defstruct Coroutine (continuation return finished?)
  final: #t)

;; what is raised in a generator by its method `return`, so that `finally` runs
(defstruct Return (value)
  final: #t)

;; `body` takes the coroutine
(def (make-coroutine body)
  => Coroutine
  (using (co (make-Coroutine #f #f #f) :- Coroutine)
    (set! co.continuation
      (lambda (thunk)
        (let (result
              (with-catch
               (lambda (e)
                 (if (Return? e)
                   (lambda () (Return-value e))
                   (lambda () (raise e))))
               (lambda ()
                 (thunk)
                 (let (value (body co)) (lambda () value)))))
          (set! co.finished? #t)
          (co.return result))))
    co))

;; Runs it until the next `suspend` or its end, and returns the value of that. `thunk` is what
;; the `suspend` it waits in will do.
(def (resume (co : Coroutine) thunk)
  ((call/cc
    (lambda (return)
      (set! co.return return)
      (co.continuation thunk)))))

(def (suspend (co : Coroutine) value)
  ((call/cc
    (lambda (continuation)
      (set! co.continuation continuation)
      (co.return (lambda () value))))))

;;; 27.5 Generator Objects

(defstruct (JSGenerator JSObject) (coroutine state)
  final: #t)

(def Generator.prototype (new-object Iterator.prototype))

(def (new-generator body)
  => JSGenerator
  (make-JSGenerator Generator.prototype empty-shape #() #t (make-coroutine body) 'start))

(def (generator-resume (g : JSGenerator) thunk)
  (when (eq? g.state 'running)
    (throw-type-error "this generator is already running"))
  (set! g.state 'running)
  (using (co g.coroutine :- Coroutine)
    (let (value (try (resume co thunk)
                     (catch (e) (set! g.state 'finished) (raise e))))
      (set! g.state (if co.finished? 'finished 'waiting))
      (iterator-result value co.finished?))))

(def (generator-next (g : JSGenerator) (value (undefined)))
  (if (eq? g.state 'finished)
    (iterator-result (undefined) #t)
    (generator-resume g (lambda () value))))

(def (generator-return (g : JSGenerator) (value (undefined)))
  (if (memq g.state '(start finished))
    (begin
      (set! g.state 'finished)
      (iterator-result value #t))
    (generator-resume g (lambda () (raise (make-Return value))))))

(def (generator-throw (g : JSGenerator) (e (undefined)))
  (if (memq g.state '(start finished))
    (begin
      (set! g.state 'finished)
      (raise e))
    (generator-resume g (lambda () (raise e)))))

;; 15.5.5: yield*. Its value is the one that the iterator returned. `wait` is for the result of a
;; method, and `yield` gives a value to whoever called the generator. What that calls is passed
;; on: next, throw, or return.
(def (delegate iterator wait yield (next (get-stored iterator 'next)))
  (def (call method . args)
    (let (result (wait (apply call-with-this method iterator args)))
      (unless (object-value? result)
        (throw-type-error "the result of an iterator has to be an object"))
      result))
  (let loop ((result (call next (undefined))))
    (if (truthy? (get result 'done))
      (get result 'value)
      (match (with-catch (lambda (e) (cons 'raise e))
                         (lambda () (cons 'next (yield (get result 'value)))))
        (['next . value] (loop (call next value)))
        ((cons 'raise (? Return? e))
         (let (method (get-stored iterator 'return))
           (if (nullish? method)
             (raise e)
             (let (result (call method (Return-value e)))
               (if (truthy? (get result 'done))
                 (raise (make-Return (get result 'value)))
                 (loop result))))))
        (['raise . e]
         (let (method (get-stored iterator 'throw))
           (if (nullish? method)
             (let (method (get-stored iterator 'return))
               (unless (nullish? method) (call method))
               (throw-type-error "this iterator has no method `throw`"))
             (loop (call method e)))))))))

(def (yield-all co x)
  (let* ((method (get-stored x Symbol.iterator))
         (iterator (if (nullish? method)
                     (iteration->iterator (iterate x))
                     (call-with-this method x))))
    (delegate iterator identity (cut suspend co <>))))

;;; 16.2.1.10 Module Namespace Objects, and import.meta

;; `names` and `values` are those of the exports
;; each argument is a list of names and values
(def (make-namespace . parts)
  (let (object (new-object []))
    (def (define! rest)
      (match rest
        ([name value . rest] (define-own! object name value (fxior WRITABLE ENUMERABLE)) (define! rest))
        (else (void))))
    (for-each define! parts)
    (define-own! object Symbol.toStringTag "Module" 0)
    (set! (JSObject-extensible? object) #f)
    object))

(def (import-meta path)
  (let ((object (new-object [])) (path (if path (path-normalize path) "")))
    (define-own! object 'url (string-append "file://" path))
    (define-own! object 'filename path)
    (define-own! object 'dirname (path-strip-trailing-directory-separator (path-directory path)))
    object))

;;; 14.14 throw and 14.15 try

(def (throw value)
  (raise value))

;; What a `catch` gets. Errors that Gambit found are a TypeError or RangeError, and the ones of
;; Gerbil stay as they are. A Return isn't for `catch`.
(def (caught e)
  (let (e (if (RuntimeException? e) (using (e :- RuntimeException) e.exception) e))
    (cond
     ((Return? e) (raise e))
     ((nonprocedure-operator-exception? e)
      (new-error TypeError.prototype "this is not a function"))
     ((wrong-number-of-arguments-exception? e)
      (new-error TypeError.prototype "wrong number of arguments"))
     ((type-exception? e)
      (new-error TypeError.prototype "wrong type of argument"))
     ((range-exception? e)
      (new-error RangeError.prototype "an argument is out of range"))
     ((or (heap-overflow-exception? e) (stack-overflow-exception? e))
      (new-error RangeError.prototype "out of memory"))
     ((divide-by-zero-exception? e)
      (new-error RangeError.prototype "division by zero"))
     ((unbound-global-exception? e)
      (new-error ReferenceError.prototype
                 (string-append "`" (symbol->string (unbound-global-exception-variable e))
                                "` has no value")))
     (else e))))

;; Both return a thunk, which is what to do after it
(defrule (try-catch body e handler)
  (with-catch (lambda (exn) (let (e (caught exn)) handler))
              (lambda () body)))
(defrule (try-finally body)
  (with-catch (lambda (exn) (lambda () (raise exn)))
              (lambda () body)))

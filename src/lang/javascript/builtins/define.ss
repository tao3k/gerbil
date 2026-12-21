;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; how the built-in objects are defined
(import ../object ../operator ../runtime)
(export #t)

;; A procedure that can be called as in JavaScript: all parameters are optional, and more
;; arguments are no problem
(defrules fn ()
  ((_ (param ...) body ...)
   (lambda ((param (void)) ... . _) body ...))
  ((_ (param ... . rest) body ...)
   (lambda ((param (void)) ... . rest) body ...))
  ((_ rest body ...)
   (lambda rest body ...)))

;; the same, where the first parameter is `this`
(defrules fn/this ()
  ((_ (this param ...) body ...)
   (lambda (this (param (void)) ... . _) body ...))
  ((_ (this param ... . rest) body ...)
   (lambda (this (param (void)) ... . rest) body ...))
  ((_ (this . rest) body ...)
   (lambda (this . rest) body ...)))

(defrule (def-methods object ((name . params) body ...) ...)
  (begin
    (define-own! object 'name (method->property (fn/this params body ...) (builtin-info 'name 'params)) HIDDEN) ...))

(defrule (def-functions object ((name . params) body ...) ...)
  (begin
    (define-own! object 'name (named-function (builtin-info 'name '(this . params)) (fn params body ...)) HIDDEN) ...))

(defrule (def-constants object (name value) ...)
  (begin (define-own! object 'name value 0) ...))

(defrule (def-getters object ((name this) body ...) ...)
  (begin
    (define-accessor! object 'name (method->property (fn/this (this) body ...) (make-info (string-append "get " (symbol->string 'name)) 0)) #f) ...))

(def (named-function info f)
  (register-function! (new-function f #f #f info))
  f)

;; “Every built-in function object [...] has a "length" property whose value is a non-negative integral
;; Number. Unless otherwise specified, this value is the number of required parameters”. Here that's
;; the number of parameters, except for these, and those with an optional `rest`.
(def builtin-lengths
  (hash (push 1) (unshift 1) (concat 1) (splice 2) (toSpliced 2) (indexOf 1) (lastIndexOf 1) (includes 1) (fill 1)
        (copyWithin 2) (map 1) (filter 1) (forEach 1) (some 1) (every 1) (find 1) (findIndex 1) (findLast 1) (findLastIndex 1)
        (reduce 1) (reduceRight 1) (flat 0) (flatMap 1) (from 1) (of 0) (startsWith 1) (endsWith 1)
        (localeCompare 1) (normalize 0) (raw 1) (fromCharCode 1) (fromCodePoint 1) (call 1) (bind 1) (UTC 7) (toJSON 1)
        (assign 2) (max 2) (min 2) (hypot 2) (get 1) (set 2) (construct 2) (transfer 0) (transferToFixedLength 0)
        (toLocaleString 0) (toLocaleDateString 0) (toLocaleTimeString 0)))
(def (builtin-info name params)
  (make-info name
             (or (hash-get builtin-lengths name)
                 (let loop ((params (cdr params)) (n 0)) (if (pair? params) (loop (cdr params) (fx1+ n)) n)))))
(def (constructor-length name)
  (case name
    ((Symbol Map Set WeakMap WeakSet TypedArray Iterator) 0)
    ((AggregateError RegExp) 2)
    ((Date) 7)
    (else (if (memq name '(Int8Array Uint8Array Uint8ClampedArray Int16Array Uint16Array Int32Array Uint32Array
                           BigInt64Array BigUint64Array Float16Array Float32Array Float64Array))
            3 1))))

;; `call` is the function itself, and `construct` takes new.target and the arguments
(def (make-constructor name proto call construct (parent Function.prototype))
  (let (object (new-function call #f construct (make-info name (constructor-length name) #t)))
    (describe! object)
    (set! (JSObject-proto object) parent)
    (own-put! object 'prototype proto 0)
    (own-put! proto 'constructor call HIDDEN)
    (register-function! object)
    call))

(def (needs-new name)
  (lambda _ (throw-type-error (string-append name " needs `new`"))))

(def (check-function f)
  (unless (procedure? f)
    (throw-type-error "this is not a function"))
  f)

;; for a callback, and the value of `this` in it
(def (callback f this)
  (check-function f)
  (if (undefined? this)
    f
    (lambda args (apply call-with-this f this args))))

;; 7.1.22 ToIndex and the like: a position from the start, or the end if it's negative
(def (relative-index x size (default 0))
  (if (undefined? x)
    default
    (let (n (to-integer x))
      (cond
       ((flonum? n) (if (fl> n 0.) size 0))
       ((fx< n 0) (fxmax 0 (fx+ size n)))
       (else (fxmin n size))))))

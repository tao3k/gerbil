;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; 23.2 TypedArray Objects, 25.1 ArrayBuffer Objects and 25.3 DataView Objects
;;;
;;; The bytes are a u8vector. One of Gerbil's can be the argument of `new Uint8Array`, which then
;;; has the same bytes. An ArrayBuffer has a fixed size.
(import :std/error
        :std/vector/u8vector
        ../object ../operator ../runtime ./define ./object ./array ./text)
(export #t)

;;; 25.1 ArrayBuffer Objects

(def ArrayBuffer.prototype (new-object))

(def (new-buffer bytes (proto ArrayBuffer.prototype))
  => JSBuffer
  (make-JSBuffer proto empty-shape #() #t bytes))

(def (check-buffer x)
  (unless (JSBuffer? x) (throw-type-error "this is not an ArrayBuffer"))
  x)
(def (buffer-bytes (b : JSBuffer))
  (or b.bytes (throw-type-error "the ArrayBuffer is detached")))
(def (buffer-size (b : JSBuffer))
  (if b.bytes (u8vector-length b.bytes) 0))

;; 7.1.22 ToIndex
(def (to-index x)
  (let (n (to-integer x))
    (unless (and (fixnum? n) (fx<= 0 n max-integer))
      (throw-range-error "this is not a valid length or position"))
    n))

(def (allocate-bytes size)
  (when (> size 4294967296) (throw-range-error "the ArrayBuffer is too long"))
  (make-u8vector size 0))

(def ArrayBuffer
  (make-constructor 'ArrayBuffer ArrayBuffer.prototype (needs-new "ArrayBuffer")
                    (lambda (new-target (size (undefined)) . _)
                      (new-buffer (allocate-bytes (to-index size)) (prototype-for new-target ArrayBuffer.prototype)))))

(def-functions ArrayBuffer
  ((isView x) (or (JSTyped? x) (JSDataView? x))))
(def-getters ArrayBuffer.prototype
  ((byteLength this) (buffer-size (check-buffer this)))
  ((maxByteLength this) (buffer-size (check-buffer this)))
  ((resizable this) (check-buffer this) #f)
  ((detached this) (not (JSBuffer-bytes (check-buffer this)))))
(def (transfer! b size)
  (let* ((bytes (buffer-bytes (check-buffer b))) (old (u8vector-length bytes))
         (size (if (undefined? size) old (to-index size))))
    (set! (JSBuffer-bytes b) #f)
    (if (= size old)
      (new-buffer bytes)
      (let (new (allocate-bytes size))
        (subu8vector-move! bytes 0 (min old size) new 0)
        (new-buffer new)))))
(def-methods ArrayBuffer.prototype
  ((slice this from to)
   (let* ((bytes (buffer-bytes (check-buffer this))) (n (u8vector-length bytes))
          (from (relative-index from n)) (to (relative-index to n n)))
     (new-buffer (subu8vector bytes from (max from to)))))
  ((transfer this size) (transfer! this size))
  ((transferToFixedLength this size) (transfer! this size)))
(define-own! ArrayBuffer.prototype Symbol.toStringTag "ArrayBuffer" CONFIGURABLE)

;;; 23.2 Table 69: The TypedArray Constructors
;;;
;;; `ref` takes the bytes, the position in them, and whether it's little-endian. `convert` is what
;;; a value is before it's stored, so it's the only part that can call a program.

(defrule (order little?) (if little? little big))

(def (integer-kind name size signed?)
  (let* ((bits (* 8 size)) (mask (1- (expt 2 bits)))
         ;; 7.1.6 ToInt32 and the like
         (convert (lambda (x)
                    (let (n (to-number x))
                      (cond
                       ((fixnum? n) (bitwise-and n mask))
                       ((flfinite? n) (bitwise-and (inexact->exact (fltruncate n)) mask))
                       (else 0)))))
         (half (expt 2 (1- bits))))
    (make-Kind name size convert
               (cond
                ((and (= size 1) signed?) (lambda (bytes i little?) (u8vector-s8-ref bytes i)))
                ((= size 1) (lambda (bytes i little?) (u8vector-ref bytes i)))
                (signed?
                 (lambda (bytes i little?)
                   (let (n (u8vector-uint-ref bytes i (order little?) size)) (if (>= n half) (- n mask 1) n))))
                (else (lambda (bytes i little?) (u8vector-uint-ref bytes i (order little?) size))))
               (if (= size 1)
                 (lambda (bytes i n little?) (u8vector-set! bytes i n))
                 (lambda (bytes i n little?) (u8vector-uint-set! bytes i n (order little?) size)))
               #f #f #f)))

;; 7.1.12 ToUint8Clamp
(def clamped-kind
  (let (kind (integer-kind 'Uint8ClampedArray 1 #f))
    (set! (Kind-convert kind)
      (lambda (x)
        (let (n (to-number x))
          (cond
           ((fixnum? n) (fxmax 0 (fxmin 255 n)))
           ((flnan? n) 0)
           (else (inexact->exact (flround (flmax 0. (flmin 255. n)))))))))
    kind))

(def (bigint-kind name signed?)
  (make-Kind name 8
             (lambda (x) (bitwise-and (JSBigInt-value (to-bigint x)) #xffffffffffffffff))
             (lambda (bytes i little?)
               (let (n (u8vector-uint-ref bytes i (order little?) 8))
                 (make-JSBigInt (if (and signed? (>= n (expt 2 63))) (- n (expt 2 64)) n))))
             (lambda (bytes i n little?) (u8vector-uint-set! bytes i n (order little?) 8))
             #f #f #f))

(def (float-kind name size ref put!)
  (make-Kind name size
             (lambda (x) (->fl (to-number x)))
             (lambda (bytes i little?) (normalize (ref bytes i (order little?))))
             (lambda (bytes i x little?) (put! bytes i x (order little?)))
             #f #f #f))

;; IEEE 754 binary16
(def (half-ref bytes i order)
  (let* ((n (u8vector-uint-ref bytes i order 2)) (exponent (bitwise-and (arithmetic-shift n -10) 31))
         (fraction (exact->inexact (bitwise-and n 1023)))
         (x (cond
             ((= exponent 31) (if (= fraction 0.) +inf.0 +nan.0))
             ((= exponent 0) (* fraction (expt 2. -24)))
             (else (* (+ 1024. fraction) (expt 2. (->fl (- exponent 25))))))))
    (if (>= n 32768) (fl- x) x)))
(def (half-put! bytes i x order)
  (u8vector-uint-set! bytes i (half-bits x) order 2))
(def (half-bits x)
  (let* ((a (flabs x)) (sign (if (or (fl< x 0.) (eqv? x -0.)) 32768 0))
         (exact-round (lambda (x) (inexact->exact (flround x)))))
    (cond
     ((flnan? x) #x7e00)
     ((fl>= a 65520.) (+ sign #x7c00))
     ((fl< a (expt 2. -14)) (+ sign (exact-round (fl* a (expt 2. 24)))))
     (else
      (let loop ((e -14))
        (if (fl>= a (expt 2. (->fl (1+ e))))
          (loop (1+ e))
          (+ sign (* 1024 (+ e 14)) (exact-round (fl* a (expt 2. (->fl (- 10 e))))))))))))

(def kinds
  [(integer-kind 'Int8Array 1 #t) (integer-kind 'Uint8Array 1 #f) clamped-kind
   (integer-kind 'Int16Array 2 #t) (integer-kind 'Uint16Array 2 #f)
   (integer-kind 'Int32Array 4 #t) (integer-kind 'Uint32Array 4 #f)
   (bigint-kind 'BigInt64Array #t) (bigint-kind 'BigUint64Array #f)
   (float-kind 'Float16Array 2 half-ref half-put!)
   (float-kind 'Float32Array 4 u8vector-float-ref u8vector-float-set!)
   (float-kind 'Float64Array 8 u8vector-double-ref u8vector-double-set!)])

(def (kind-named name) (find (lambda (k) (eq? (Kind-name k) name)) kinds))

;;; 10.4.5 TypedArray Exotic Objects

(def (typed-size (a : JSTyped)) (if (JSBuffer-bytes a.buffer) a.count 0))

;; 10.4.5.17 TypedArrayGetElement, and 10.4.5.18 TypedArraySetElement
(def (typed-ref (a : JSTyped) (i : :fixnum))
  ((Kind-read a.kind) a i))
(def (typed-set! (a : JSTyped) i value)
  (if (and (fixnum? i) (fx>= i 0))
    ((Kind-write! a.kind) a i value)
    (begin ((Kind-convert a.kind) value) (void))))

;; for any kind, with `ref` and `put!`
(def (general-read (a : JSTyped) (i : :fixnum))
  (if (fx< i (typed-size a))
    (let (kind a.kind)
      ((Kind-ref kind) (JSBuffer-bytes a.buffer) (fx+ a.offset (fx* i (Kind-size kind))) #t))
    (undefined)))
(def (general-write! (a : JSTyped) (i : :fixnum) value)
  (let* ((kind a.kind) (x ((Kind-convert kind) value)))
    (when (fx< i (typed-size a))
      ((Kind-put! kind) (JSBuffer-bytes a.buffer) (fx+ a.offset (fx* i (Kind-size kind))) x #t))))

;; The memory of a u8vector read as that of another vector of numbers, which only works in C. The
;; offset is always a multiple of the size, and `shift` is for the division.
(defrule (def-kind-access kind shift (bytes j) ref (value k) convert set)
  (let (a-kind kind)
    (set! (Kind-read a-kind)
      (lambda (a i)
        (let (bytes (&JSBuffer-bytes (&JSTyped-buffer a)))
          (if (and bytes (##fx< i (&JSTyped-count a)))
            (let (j (##fx+ (##fxarithmetic-shift-right (&JSTyped-offset a) shift) i)) ref)
            (undefined)))))
    (set! (Kind-write! a-kind)
      (lambda (a i value)
        ;; this can call a program, which can detach the buffer
        (let* ((k convert) (bytes (&JSBuffer-bytes (&JSTyped-buffer a))))
          (when (and bytes (##fx< i (&JSTyped-count a)))
            (let (j (##fx+ (##fxarithmetic-shift-right (&JSTyped-offset a) shift) i)) set)))))))

(defrule (integer-value kind value mask)
  (if (fixnum? value) (##fxand value mask) ((Kind-convert kind) value)))
(defrule (float-value value)
  (if (flonum? value) value (->fl (to-number value))))

(for-each (lambda (kind)
            (set! (Kind-read kind) general-read)
            (set! (Kind-write! kind) general-write!))
          kinds)

(def (use-native-access!)
  (def int8 (kind-named 'Int8Array)) (def uint8 (kind-named 'Uint8Array))
  (def int16 (kind-named 'Int16Array)) (def uint16 (kind-named 'Uint16Array))
  (def int32 (kind-named 'Int32Array)) (def uint32 (kind-named 'Uint32Array))
  (def-kind-access int8 0 (bytes j) (##s8vector-ref bytes j) (value k)
    (integer-value int8 value #xff) (##u8vector-set! bytes j k))
  (def-kind-access uint8 0 (bytes j) (##u8vector-ref bytes j) (value k)
    (integer-value uint8 value #xff) (##u8vector-set! bytes j k))
  (def-kind-access clamped-kind 0 (bytes j) (##u8vector-ref bytes j) (value k)
    ((Kind-convert clamped-kind) value) (##u8vector-set! bytes j k))
  (def-kind-access int16 1 (bytes j) (##s16vector-ref bytes j) (value k)
    (integer-value int16 value #xffff) (##u16vector-set! bytes j k))
  (def-kind-access uint16 1 (bytes j) (##u16vector-ref bytes j) (value k)
    (integer-value uint16 value #xffff) (##u16vector-set! bytes j k))
  (def-kind-access int32 2 (bytes j) (##s32vector-ref bytes j) (value k)
    (integer-value int32 value #xffffffff) (##u32vector-set! bytes j k))
  (def-kind-access uint32 2 (bytes j) (##u32vector-ref bytes j) (value k)
    (integer-value uint32 value #xffffffff) (##u32vector-set! bytes j k))
  (def-kind-access (kind-named 'Float32Array) 2 (bytes j) (##f32vector-ref bytes j) (value k)
    (float-value value) (##f32vector-set! bytes j k))
  (def-kind-access (kind-named 'Float64Array) 3 (bytes j) (##f64vector-ref bytes j) (value k)
    (float-value value) (##f64vector-set! bytes j k)))

;; also not on a machine that's big-endian, as the arrays are little-endian here
(cond-expand
  (,(compilation-target? C)
   (when (and (wide?) (fx= (##u16vector-ref (:- (u8vector 1 0) :t) 0) 1))
     (use-native-access!)))
  (else))

(defmethod {get-own JSTyped}
  (lambda (self key)
    (if (fixnum? key)
      (if (fx< key (typed-size self)) (values (typed-ref self key) DEFAULT) (values #f #f))
      (own-property self key)))
  interface: Exotic)

(defmethod {put-own! JSTyped}
  (lambda (self key value flags)
    (if (or (fixnum? key) (numeric-key? key))
      (typed-set! self key (property-value value))
      (own-put! self key value flags))
    #t)
  interface: Exotic)

;; 7.1.21 CanonicalNumericIndexString, for what isn't an index: "-1" or "1.5"
(def (numeric-key? key)
  (and (symbol? key)
       (let (str (symbol->string key))
         (and (not (string-empty? str))
              (memv (string-ref str 0) '(#\- #\0 #\1 #\2 #\3 #\4 #\5 #\6 #\7 #\8 #\9 #\I #\N))
              (or (equal? str "-0") (equal? (to-string (to-number str)) str))))))

(defmethod {delete-own! JSTyped}
  (lambda (self key)
    (if (fixnum? key) (fx>= key (typed-size self)) (begin (own-remove! self key) #t)))
  interface: Exotic)

(defmethod {own-keys JSTyped}
  (lambda (self) (:- (append (iota (typed-size self)) (own-keys-in-order self)) :list))
  interface: Exotic)

;;; 23.2.5 The TypedArray Constructors

(def TypedArray.prototype (new-object))
(def TypedArray
  (make-constructor 'TypedArray TypedArray.prototype
                    (lambda _ (throw-type-error "TypedArray is abstract"))
                    (lambda _ (throw-type-error "TypedArray is abstract"))))

(def (new-typed kind buffer offset count (proto (Kind-prototype kind)))
  (make-JSTyped proto exotic-shape #() #t kind buffer offset count))

(def (empty-typed kind count (proto (Kind-prototype kind)))
  (new-typed kind (new-buffer (allocate-bytes (* count (Kind-size kind)))) 0 count proto))

(def (list->typed kind items (proto (Kind-prototype kind)))
  (let (a (empty-typed kind (length items) proto))
    (let loop ((rest items) (i 0))
      (when (pair? rest)
        (typed-set! a i (car rest))
        (loop (cdr rest) (fx1+ i))))
    a))

(def (typed->list a)
  (map (lambda (i) (typed-ref a i)) (iota (typed-size a))))

;; the values of an object for `new` and `from`
(def (values-of x)
  (cond
   ((JSTyped? x) (typed->list x))
   ((JSArray? x) (map property-value (array->list x)))
   ((and (JSObject? x) (nullish? (get-stored x Symbol.iterator))) (array-like->list x))
   (else (iterable->list x))))

(def (view-of-buffer kind buffer offset count proto)
  (let* ((size (Kind-size kind)) (offset (to-index offset)) (count (if (undefined? count) #f (to-index count)))
         (all (u8vector-length (buffer-bytes buffer))))
    (unless (= 0 (modulo offset size))
      (throw-range-error "the offset has to be a multiple of the size of an element"))
    (unless (or count (= 0 (modulo all size)))
      (throw-range-error "the length of the ArrayBuffer has to be a multiple of the size of an element"))
    (let (count (or count (quotient (- all offset) size)))
      (unless (<= 0 offset (+ offset (* count size)) all)
        (throw-range-error "this is outside of the ArrayBuffer"))
      (new-typed kind buffer offset count proto))))

(def (make-typed-class kind)
  (let* ((proto (new-object TypedArray.prototype)) (name (Kind-name kind)))
    (set! (Kind-prototype kind) proto)
    (let (class (make-constructor name proto (needs-new (symbol->string name))
                                  (lambda (new-target (x (undefined)) (offset (undefined)) (count (undefined)) . _)
                                    (let (proto (prototype-for new-target proto))
                                      (cond
                                       ((JSBuffer? x) (view-of-buffer kind x offset count proto))
                                       ((u8vector? x) (view-of-buffer kind (new-buffer x) offset count proto))
                                       ((object-value? x)
                                        (let (items (values-of x))
                                          (when (and (JSTyped? x)
                                                     (not (eq? (bigint-kind? (JSTyped-kind x)) (bigint-kind? kind))))
                                            (throw-type-error "can't mix BigInt and other types"))
                                          (list->typed kind items proto)))
                                       (else (empty-typed kind (to-index x) proto)))))
                                  TypedArray))
      (define-own! class 'BYTES_PER_ELEMENT (Kind-size kind) 0)
      (define-own! proto 'BYTES_PER_ELEMENT (Kind-size kind) 0)
      class)))

(def (bigint-kind? kind) (and (memq (Kind-name kind) '(BigInt64Array BigUint64Array)) #t))

(defrule (def-typed-classes name ...)
  (begin (def name (make-typed-class (kind-named 'name))) ...))
(def-typed-classes Int8Array Uint8Array Uint8ClampedArray Int16Array Uint16Array Int32Array Uint32Array
  BigInt64Array BigUint64Array Float16Array Float32Array Float64Array)

;; 23.2.2 `this` is the class
(define-own! TypedArray 'from
  (method->property
   (fn/this (this items f self)
     (let (items (values-of items))
       (js-new this
               (list->array
                (if (undefined? f)
                  items
                  (let (f (callback f self)) (map (lambda (x i) (f x i)) items (iota (length items)))))))))
   (make-info 'from 1))
  HIDDEN)
(define-own! TypedArray 'of
  (method->property (lambda (this . items) (js-new this (list->array items))) 'of)
  HIDDEN)

;;; 23.2.3 Properties of the %TypedArray% Prototype Object

(def (check-typed x)
  (unless (JSTyped? x) (throw-type-error "this is not a typed array"))
  (buffer-bytes (JSTyped-buffer x))
  x)

(def (typed->array a) (list->array (typed->list (check-typed a))))

;; what doesn't change it is done by the method of an array
(for-each
 (lambda (name)
   (let (method (get-stored Array.prototype name))
     (define-own! TypedArray.prototype name
       (method->property (lambda (this . args)
                          (let (copy (typed->array this))
                            (call-with-copy copy this (lambda (copy) (apply call-with-this method copy args))))) (builtin-info name '(this _)))
       HIDDEN)))
 '(at entries every find findIndex findLast findLastIndex forEach includes indexOf join keys lastIndexOf
 reduce reduceRight some toLocaleString))
(define-own! TypedArray.prototype 'values
  (method->property (lambda (this . _) (call-with-this array-values (check-typed this))) (make-info 'values 0))
  HIDDEN)
(define-own! TypedArray.prototype Symbol.iterator (get-stored TypedArray.prototype 'values) HIDDEN)
(define-own! TypedArray.prototype 'toString (get-stored Array.prototype 'toString) HIDDEN)

(def (write-back! a items)
  (let loop ((items items) (i 0))
    (when (pair? items)
      (typed-set! a i (car items))
      (loop (cdr items) (fx1+ i))))
  a)
;; of the same type
(def (same-type a items)
  (list->typed (JSTyped-kind a) items))

;; 23.2.4.7 CompareTypedArrayElements
(def (typed-sorted a compare)
  (unless (or (undefined? compare) (procedure? compare))
    (throw-type-error "the argument of sort has to be a function"))
  (list-sort
   (if (procedure? compare)
     (lambda (x y) (truthy? (js< (to-number (compare x y)) 0)))
     (lambda (x y)
       (cond
        ((and (flonum? x) (flnan? x)) #f)
        ((and (flonum? y) (flnan? y)) #t)
        ((js< x y) #t)
        (else (and (eqv? x -0.) (eqv? y 0))))))
   (typed->list (check-typed a))))

(def-methods TypedArray.prototype
  ((copyWithin this to from end)
   (let* ((n (typed-size (check-typed this))) (to (relative-index to n)) (from (relative-index from n))
          (end (relative-index end n n)) (count (min (- end from) (- n to)))
          (size (Kind-size (JSTyped-kind this))) (start (JSTyped-offset this)) (bytes (JSBuffer-bytes (JSTyped-buffer this))))
     (when (> count 0)
       (subu8vector-move! bytes (+ start (* from size)) (+ start (* (+ from count) size)) bytes (+ start (* to size))))
     this))
  ((fill this value from to)
   (let* ((n (typed-size (check-typed this))) (value ((if (bigint-kind? (JSTyped-kind this)) to-bigint to-number) value))
          (from (relative-index from n)) (to (relative-index to n n)))
     (let loop ((i from)) (when (fx< i to) (typed-set! this i value) (loop (fx1+ i))))
     this))
  ((filter this f self)
   (let (f (callback f self))
     (let loop ((i 0) (items (typed->list (check-typed this))) (found []))
       (match items
         ([x . rest] (loop (fx1+ i) rest (if (truthy? (f x i this)) [x . found] found)))
         (else (same-type this (reverse found)))))))
  ((map this f self)
   (let (f (callback f self))
     (let loop ((i 0) (items (typed->list (check-typed this))) (found []))
       (match items
         ([x . rest] (loop (fx1+ i) rest [(f x i this) . found]))
         (else (same-type this (reverse found)))))))
  ((reverse this) (write-back! this (reverse (typed->list (check-typed this)))))
  ((toReversed this) (same-type this (reverse (typed->list (check-typed this)))))
  ((sort this compare) (write-back! this (typed-sorted this compare)))
  ((toSorted this compare) (same-type this (typed-sorted this compare)))
  ((with this i value)
   (let* ((items (typed->list (check-typed this))) (n (length items)) (i (to-integer i)) (i (if (< i 0) (+ n i) i))
          (value ((if (bigint-kind? (JSTyped-kind this)) to-bigint to-number) value)))
     (unless (and (fixnum? i) (fx< -1 i n)) (throw-range-error "the index is out of range"))
     (let (copy (same-type this items)) (typed-set! copy i value) copy)))
  ((slice this from to)
   (let* ((n (typed-size (check-typed this))) (from (relative-index from n)) (to (max from (relative-index to n n)))
          (kind (JSTyped-kind this)) (size (Kind-size kind)) (start (JSTyped-offset this)))
     (new-typed kind (new-buffer (subu8vector (JSBuffer-bytes (JSTyped-buffer this)) (+ start (* from size)) (+ start (* to size))))
                0 (- to from))))
  ((subarray this from to)
   (unless (JSTyped? this) (throw-type-error "this is not a typed array"))
   (let* ((n (typed-size this)) (from (relative-index from n)) (to (max from (relative-index to n n)))
          (kind (JSTyped-kind this)))
     (new-typed kind (JSTyped-buffer this) (+ (JSTyped-offset this) (* from (Kind-size kind))) (- to from))))
  ((set this source offset)
   (let* ((offset (to-integer offset)) (n (typed-size (check-typed this)))
          (items (if (JSTyped? source) (typed->list source) (array-like->list source))))
     (when (or (< offset 0) (> (+ offset (length items)) n))
       (throw-range-error "the offset is out of range"))
     (let loop ((items items) (i offset))
       (when (pair? items) (typed-set! this i (car items)) (loop (cdr items) (fx1+ i))))
     (undefined))))

(def (typed-or-fail x)
  (unless (JSTyped? x) (throw-type-error "this is not a typed array"))
  x)
(def-getters TypedArray.prototype
  ((buffer this) (JSTyped-buffer (typed-or-fail this)))
  ((byteLength this) (* (typed-size (typed-or-fail this)) (Kind-size (JSTyped-kind this))))
  ((byteOffset this) (if (JSBuffer-bytes (JSTyped-buffer (typed-or-fail this))) (JSTyped-offset this) 0))
  ((length this) (typed-size (typed-or-fail this))))
(define-accessor! TypedArray.prototype Symbol.toStringTag
  (method->property (lambda (this . _) (if (JSTyped? this) (symbol->string (Kind-name (JSTyped-kind this))) (undefined)))
                    '|get [Symbol.toStringTag]|)
  #f)

;; for Gerbil: the bytes of an ArrayBuffer, a typed array or a DataView, which aren't copied if
;; they're all of the buffer
(def (js-bytes x)
  (def (part buffer offset size)
    (let (bytes (buffer-bytes buffer))
      (if (= size (u8vector-length bytes)) bytes (subu8vector bytes offset (+ offset size)))))
  (cond
   ((u8vector? x) x)
   ((JSBuffer? x) (buffer-bytes x))
   ((JSTyped? x) (part (JSTyped-buffer x) (JSTyped-offset x) (* (JSTyped-count x) (Kind-size (JSTyped-kind x)))))
   ((JSDataView? x) (part (JSDataView-buffer x) (JSDataView-offset x) (JSDataView-size x)))
   (else (throw-type-error "this has no bytes"))))

;;; 25.3 DataView Objects

(defstruct (JSDataView JSObject) ((buffer : JSBuffer) (offset : :fixnum) (size : :fixnum))
  final: #t)

(def DataView.prototype (new-object))
(def DataView
  (make-constructor 'DataView DataView.prototype (needs-new "DataView")
                    (lambda (new-target (buffer (undefined)) (offset (undefined)) (size (undefined)) . _)
                      (let* ((offset (begin (check-buffer buffer) (to-index offset))) (all (u8vector-length (buffer-bytes buffer)))
                             (size (if (undefined? size) (- all offset) (to-index size))))
                        (unless (<= 0 offset (+ offset size) all)
                          (throw-range-error "this is outside of the ArrayBuffer"))
                        (make-JSDataView (prototype-for new-target DataView.prototype) empty-shape #() #t buffer offset size)))))

(def (check-view x)
  (unless (JSDataView? x) (throw-type-error "this is not a DataView"))
  x)
(def-getters DataView.prototype
  ((buffer this) (JSDataView-buffer (check-view this)))
  ((byteLength this) (buffer-bytes (JSDataView-buffer (check-view this))) (JSDataView-size this))
  ((byteOffset this) (buffer-bytes (JSDataView-buffer (check-view this))) (JSDataView-offset this)))
(define-own! DataView.prototype Symbol.toStringTag "DataView" CONFIGURABLE)

;; where a value is in the bytes
(def (view-position (view : JSDataView) (at : :fixnum) (size : :fixnum))
  (buffer-bytes view.buffer)
  (when (fx> (fx+ at size) view.size)
    (throw-range-error "the offset is outside of the DataView"))
  (fx+ view.offset at))

(for-each
 (lambda (kind)
   (unless (eq? (Kind-name kind) 'Uint8ClampedArray)
     (let* ((name (symbol->string (Kind-name kind))) (type (substring name 0 (- (string-length name) 5)))
            (getter (string->symbol (string-append "get" type))) (setter (string->symbol (string-append "set" type))))
       (define-own! DataView.prototype getter
         (method->property
          (fn/this (this at little?)
            (let* ((at (begin (check-view this) (to-index at))) (little? (truthy? little?))
                   (position (view-position this at (Kind-size kind))))
              ((Kind-ref kind) (JSBuffer-bytes (JSDataView-buffer this)) position little?)))
          (make-info getter 1))
         HIDDEN)
       (define-own! DataView.prototype setter
         (method->property
          (fn/this (this at value little?)
            (let* ((at (begin (check-view this) (to-index at))) (x ((Kind-convert kind) value)) (little? (truthy? little?))
                   (position (view-position this at (Kind-size kind))))
              ((Kind-put! kind) (JSBuffer-bytes (JSDataView-buffer this)) position x little?)
              (undefined)))
          (make-info setter 2))
         HIDDEN))))
 kinds)

;; 21.3.2.17 Math.f16round
(def-functions Math
  ((f16round x)
   (let (bytes (make-u8vector 2 0))
     (half-put! bytes 0 (->fl (to-number x)) little)
     (normalize (half-ref bytes 0 little)))))

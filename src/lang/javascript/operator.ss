;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; type conversion and the operators
;;;
;;; The quotes are from ECMA-262, 17th edition. Operators on two fixnums are macros, which call a
;;; procedure for everything else.
(import :std/error
        ./object)
(export #t)

;;; 6.1.6.1 The Number Type
;;;
;;; A Number is a fixnum, if it's an integer that a fixnum and a double can both have, or a
;;; flonum. Minus zero is always a flonum. An integer can also be a flonum: 1 and 1. are the same.

(def max-integer 9007199254740991)

(defrule (Number? x)
  (let (v x) (or (fixnum? v) (flonum? v))))

;; whether a fixnum is one
(defrule (in-range? r)
  (or (not (fixnum? 9007199254740991))
      (and (##fx<= -9007199254740991 r) (##fx<= r 9007199254740991))))

;; Whether a fixnum has more than 32 bits, as it does in C. The operators on fixnums need no more than
;; that for all but the largest shifts, and `<<` drops those bits first.
(defrule (wide?) (fixnum? 9007199254740991))

;; 7.1.6 ToInt32 and 7.1.7 ToUint32 for a fixnum
(defrule (fixnum->uint32 n) (##fxand n #xffffffff))
(defrule (fixnum->int32 n)
  (##fx- (##fxand (##fx+ n #x80000000) #xffffffff) #x80000000))

;; for an exact integer
(def (integer->Number n)
  (if (and (fixnum? n) (in-range? n))
    n
    (exact->inexact n)))

;; a flonum as a fixnum, if it can be one
(def (normalize x)
  (if (and (flonum? x) (fl= x (flfloor x)) (fl< (flabs x) (if (wide?) 9007199254740991. 1e9))
           (not (and (fl= x 0.) (fl< (fl/ 1. x) 0.))))
    (inexact->exact x)
    x))

(defrule (->fl x)
  (let (v x) (if (fixnum? v) (fixnum->flonum v) v)))

;;; 7.1 Type Conversion

;; 7.1.2 ToBoolean
(def (truthy? x)
  => :boolean
  (cond
   ((boolean? x) x)
   ((fixnum? x)  (not (eq? x 0)))
   ((nullish? x) #f)
   ((string? x)  (not (string-empty? x)))
   ((flonum? x)  (not (or (fl= x 0.) (flnan? x))))
   ((JSBigInt? x) (not (eqv? (JSBigInt-value x) 0)))
   (else #t)))

;; 7.1.1 ToPrimitive; `hint` is string, number or default
(def (to-primitive x (hint 'default))
  (def (try-method key)
    (let (f (get x key))
      (if (procedure? f)
        (let (value (call-with-this f x))
          (if (object-value? value) absent value))
        absent)))
  (if (object-value? x)
    (let (exotic (if (or (JSObject? x) (procedure? x)) (get x Symbol.toPrimitive) (undefined)))
      (if (nullish? exotic)
        (let* ((string? (eq? hint 'string))
               (first (try-method (if string? 'toString 'valueOf))))
          (if (eq? first absent)
            (let (second (try-method (if string? 'valueOf 'toString)))
              (if (eq? second absent)
                (throw-type-error "can't convert an object to a primitive value")
                second))
            first))
        (let (value (call-with-this exotic x (symbol->string hint)))
          (if (object-value? value)
            (throw-type-error "can't convert an object to a primitive value")
            value))))
    x))

;; whether it's an Object for the specification, which is everything that isn't primitive
(def (object-value? x)
  => :boolean
  (not (or (fixnum? x) (string? x) (boolean? x) (nullish? x) (flonum? x) (JSSymbol? x)
           (JSBigInt? x) (symbol? x) (char? x) (number? x))))

;; 7.1.4 ToNumber
(def (to-number x)
  (cond
   ((fixnum? x) x)
   ((flonum? x) x)
   ((undefined? x) +nan.0)
   ((null? x) 0)
   ((boolean? x) (if x 1 0))
   ((string? x) (string->Number x))
   ((JSBigInt? x) (throw-type-error "can't convert a BigInt to a number"))
   ((or (JSSymbol? x) (symbol? x)) (throw-type-error "can't convert a symbol to a number"))
   ;; numbers of Gerbil that JavaScript doesn't have
   ((exact-integer? x) (integer->Number x))
   ((real? x) (exact->inexact x))
   (else (to-number (to-primitive x 'number)))))

;; 7.1.3 ToNumeric
(def (to-numeric x)
  (let (x (to-primitive x 'number))
    (if (JSBigInt? x) x (to-number x))))

(def (white-space? (c : :char))
  => :boolean
  (or (char-whitespace? c) (eqv? c #\xfeff)))

(def (trim (str : :string) (start? #t) (end? #t))
  => :string
  (let* ((n (string-length str))
         (from (if start?
                 (let loop ((i 0))
                   (if (and (fx< i n) (white-space? (string-ref str i))) (loop (fx1+ i)) i))
                 0))
         (to (if end?
               (let loop ((i n))
                 (if (and (fx> i from) (white-space? (string-ref str (fx1- i)))) (loop (fx1- i)) i))
               n)))
    (substring str from to)))

;; 7.1.4.1.1 StringToNumber
(def (string->Number (str : :string))
  (let* ((str (trim str)) (n (string-length str)))
    (cond
     ((fx= n 0) 0)
     ((and (fx> n 2) (eqv? (string-ref str 0) #\0)
           (assv (char-downcase (string-ref str 1)) '((#\x . 16) (#\o . 8) (#\b . 2))))
      => (lambda (base)
           (let (digits (substring str 2 n))
             (or (and (string-every-digit? digits (cdr base))
                      (integer->Number (string->number digits (cdr base))))
                 +nan.0))))
     ((member str '("Infinity" "+Infinity")) +inf.0)
     ((equal? str "-Infinity") -inf.0)
     ((decimal? str)
      (let (x (string->number str 10))
        (cond
         ((not x) +nan.0)
         ((flonum? x) (normalize x))
         ((and (eqv? x 0) (eqv? (string-ref str 0) #\-)) -0.)
         (else (integer->Number x)))))
     (else +nan.0))))

(def (string-every-digit? (str : :string) (base : :fixnum))
  => :boolean
  (let loop ((i 0))
    (or (fx= i (string-length str))
        (and (digit-value (string-ref str i) base)
             (loop (fx1+ i))))))

(def (digit-value (c : :char) (base : :fixnum))
  (let (value (cond
               ((char<=? #\0 c #\9) (fx- (char->integer c) 48))
               ((char<=? #\a c #\z) (fx- (char->integer c) 87))
               ((char<=? #\A c #\Z) (fx- (char->integer c) 55))
               (else 99)))
    (and (fx< value base) value)))

;; whether all of it is a StrDecimalLiteral: digits with one point, and an exponent
(def (decimal? (str : :string))
  => :boolean
  (= (decimal-prefix str) (string-length str)))

;; the length of the StrDecimalLiteral at the start, or 0
(def (decimal-prefix (str : :string))
  (let (n (string-length str))
    (def (digits (i : :fixnum))
      (let loop ((i i))
        (if (and (fx< i n) (char<=? #\0 (string-ref str i) #\9)) (loop (fx1+ i)) i)))
    (def (char-at? (i : :fixnum) chars)
      (and (fx< i n) (memv (string-ref str i) chars)))
    (let* ((start (if (char-at? 0 '(#\+ #\-)) 1 0))
           (whole (digits start))
           (end (if (char-at? whole '(#\.)) (digits (fx1+ whole)) whole)))
      (if (or (fx> whole start) (fx> end (fx1+ whole)))
        (if (char-at? end '(#\e #\E))
          (let* ((from (if (char-at? (fx1+ end) '(#\+ #\-)) (fx+ end 2) (fx1+ end)))
                 (to (digits from)))
            (if (fx> to from) to end))
          end)
        0))))

;; Gambit's number->string only knows 2, 8, 10 and 16
(def (integer->string n radix)
  (if (memv radix '(2 8 10 16))
    (number->string n radix)
    (let loop ((rest (abs n)) (digits []))
      (if (and (zero? rest) (pair? digits))
        (string-append (if (< n 0) "-" "") (list->string digits))
        (loop (quotient rest radix)
              [(string-ref "0123456789abcdefghijklmnopqrstuvwxyz" (remainder rest radix)) . digits])))))

;; 6.1.6.1.20 Number::toString, for the radix 10
(def (Number->string x)
  => :string
  (cond
   ((fixnum? x) (digits x))
   ((flnan? x) "NaN")
   ((fl= x 0.) "0")
   ((fl< x 0.) (string-append "-" (Number->string (fl- x))))
   ((fl= x +inf.0) "Infinity")
   (else
    ;; “let n, k, and s be integers such that k ≥ 1, 10^(k-1) ≤ s < 10^k, 𝔽(s × 10^(n-k)) is x,
    ;; and k is as small as possible”
    (let* (((values s n) (flonum-digits x))
           (k (string-length s)))
      (cond
       ((and (fx<= k n) (fx<= n 21))
        (string-append s (make-string (fx- n k) #\0)))
       ((and (fx< 0 n) (fx<= n 21))
        (string-append (substring s 0 n) "." (substring s n k)))
       ((and (fx< -6 n) (fx<= n 0))
        (string-append "0." (make-string (fx- n) #\0) s))
       (else
        (string-append (substring s 0 1)
                       (if (fx= k 1) "" (string-append "." (substring s 1 k)))
                       (if (fx> n 0) "e+" "e-")
                       (number->string (abs (fx1- n))))))))))

;; the shortest digits of a positive flonum, and the position of the point in these
(def (flonum-digits (x : :flonum))
  (let* ((str (number->string x))
         (e (string-index str #\e))
         (mantissa (if e (substring str 0 e) str))
         (exponent (if e (string->number (substring str (fx1+ e) (string-length str))) 0))
         (point (or (string-index mantissa #\.) (string-length mantissa)))
         (digits (string-append (substring mantissa 0 point)
                                (if (fx< point (string-length mantissa))
                                  (substring mantissa (fx1+ point) (string-length mantissa))
                                  "")))
         (n (string-length digits))
         (from (let loop ((i 0)) (if (and (fx< i (fx1- n)) (eqv? (string-ref digits i) #\0)) (loop (fx1+ i)) i)))
         (to (let loop ((i n)) (if (and (fx> i (fx1+ from)) (eqv? (string-ref digits (fx1- i)) #\0)) (loop (fx1- i)) i))))
    (values (substring digits from to) (fx- (fx+ point exponent) from))))

;; number->string has no type
(def (digits n)
  => :string
  (: (number->string n) :string))

;; 7.1.17 ToString
(def (to-string x)
  (cond
   ((string? x) x)
   ((fixnum? x) (digits x))
   ((flonum? x) (Number->string x))
   ((boolean? x) (if x "true" "false"))
   ((undefined? x) "undefined")
   ((null? x) "null")
   ((JSBigInt? x) (digits (JSBigInt-value x)))
   ((JSSymbol? x) (throw-type-error "can't convert a symbol to a string"))
   ((symbol? x) (symbol->string x))
   ((char? x) (string x))
   ((number? x) (digits x))
   (else
    (let (primitive (to-primitive x 'string))
      (to-string primitive)))))

;; 7.1.19 ToPropertyKey
;; the largest with 9 digits, as in `string->key`
(def max-index 999999999)
(def (to-key x)
  (cond
   ((fixnum? x)
    (if (fx<= 0 x max-index) x (string->symbol (number->string x))))
   ((string? x) (string->key x))
   ((JSSymbol? x) x)
   ((flonum? x)
    (let (n (normalize x))
      (if (fixnum? n) (to-key n) (string->key (Number->string x)))))
   ((symbol? x) x)
   (else
    (let (primitive (to-primitive x 'string))
      (if (JSSymbol? primitive) primitive (string->key (to-string primitive)))))))

;; 7.1.5 ToIntegerOrInfinity: a fixnum, or infinite
(def (to-integer x)
  (let (x (to-number x))
    (cond
     ((fixnum? x) x)
     ((flnan? x) 0)
     ((flinfinite? x) x)
     (else
      (let (n (inexact->exact (fltruncate x)))
        (if (fixnum? n) n (if (fl> x 0.) +inf.0 -inf.0)))))))

;; 7.1.6 ToInt32, as an exact integer
(def (to-int32 x)
  (let (x (to-number x))
    (cond
     ((and (fixnum? x) (<= -2147483648 x 2147483647)) x)
     ((and (wide?) (flonum? x) (fl< (flabs x) 9e15)) (fixnum->int32 (##flonum->fixnum x)))
     ((and (flonum? x) (or (flnan? x) (flinfinite? x))) 0)
     (else
      (let (n (bitwise-and (if (flonum? x) (inexact->exact (fltruncate x)) x) #xffffffff))
        (if (>= n #x80000000) (- n #x100000000) n))))))

;; 7.1.18 ToObject, only for what it does to undefined and null
(def (check-object x)
  (when (nullish? x)
    (throw-type-error "can't convert undefined or null to an object"))
  x)

;;; operators

;; 13.5.3 The typeof Operator
(def (typeof x)
  => :string
  (cond
   ((string? x) "string")
   ((Number? x) "number")
   ((boolean? x) "boolean")
   ((undefined? x) "undefined")
   ((procedure? x) "function")
   ((JSBigInt? x) "bigint")
   ((or (JSSymbol? x) (symbol? x)) "symbol")
   ((number? x) "number")
   (else "object")))

(defrule (def-arithmetic name op? fl-op slow)
  (defrule (name x y)
    (let* ((a x) (b y))
      (or (and (fixnum? a) (fixnum? b)
               (let (r (op? a b))
                 (and r (in-range? r) r)))
          (and (flonum? a) (flonum? b) (fl-op a b))
          (slow a b)))))

(def-arithmetic js+ ##fx+? ##fl+ add)
(def-arithmetic js- ##fx-? ##fl- subtract)

;; These are for operands whose types the compiler knows (types.ss): an `int` is a fixnum that's a
;; Number, and a `float` a flonum.
(defrule (def-int-comparison name fx-op js-op)
  (defrule (name a b) (if (wide?) (fx-op a b) (js-op a b))))
(def-int-comparison int<  ##fx<  js<)
(def-int-comparison int>  ##fx>  js>)
(def-int-comparison int<= ##fx<= js<=)
(def-int-comparison int>= ##fx>= js>=)
(defrule (int=== a b) (eq? a b))

(defrule (def-int-arithmetic name fx-op js-op)
  (defrule (name x y)
    (if (wide?)
      (let (r (fx-op x y))
        (if (in-range? r) r (fixnum->flonum r)))
      (js-op x y))))
(def-int-arithmetic int+ ##fx+ js+)
(def-int-arithmetic int- ##fx- js-)

;; for the ++ or -- of a loop's counter, which the loop's test keeps in the range (types.ss)
(defrule (int-step+ x n) (if (wide?) (##fx+ x n) (js+ x n)))
(defrule (int-step- x n) (if (wide?) (##fx- x n) (js- x n)))

(defrule (int->float x) (if (wide?) (##fixnum->flonum x) (->fl x)))
(defrule (float+ a b)   (##fl+ a b))
(defrule (float- a b)   (##fl- a b))
(defrule (float* a b)   (##fl* a b))
(defrule (float/ a b)   (##fl/ a b))
(defrule (float< a b)   (##fl< a b))
(defrule (float> a b)   (##fl> a b))
(defrule (float<= a b)  (##fl<= a b))
(defrule (float>= a b)  (##fl>= a b))
(defrule (float=== a b) (##fl= a b))
(defrule (float-negate x) (##fl- x))

(defrule (def-comparison name fx-op slow)
  (defrule (name x y)
    (let* ((a x) (b y))
      (if (and (fixnum? a) (fixnum? b))
        (fx-op a b)
        (slow a b)))))

(def-comparison js<  ##fx<  less?)
(def-comparison js>  ##fx>  greater?)
(def-comparison js<= ##fx<= less-or-equal?)
(def-comparison js>= ##fx>= greater-or-equal?)

(defrule (js=== x y)
  (let* ((a x) (b y))
    (if (and (fixnum? a) (fixnum? b))
      (eq? a b)
      (strictly-equal? a b))))

;; 13.15.3 ApplyStringOrNumericBinaryOperator
(def (add a b)
  (cond
   ((and (string? a) (string? b)) (string-append a b))
   ((and (Number? a) (Number? b))
    (numeric a b + fl+ +))
   (else
    (let ((a (to-primitive a)) (b (to-primitive b)))
      (if (or (string? a) (string? b))
        (string-append (to-string a) (to-string b))
        (numeric a b + fl+ +))))))

;; Both operands are numbers, or both are a BigInt, after they are converted. `op` is for exact integers with an exact
;; result, or #f.
(defrule (numeric x y op fl-op big-op)
  (let ((a x) (b y))
    (if (and (Number? a) (Number? b) (not (and (fixnum? a) (fixnum? b) op)))
      (fl-op (->fl a) (->fl b))
      (general-numeric a b op fl-op big-op))))
(def (general-numeric a b op fl-op big-op)
  (let* ((a (to-numeric a)) (b (to-numeric b)))
    (cond
     ((and (fixnum? a) (fixnum? b) op)
      (integer->Number (op a b)))
     ((and (Number? a) (Number? b))
      (fl-op (->fl a) (->fl b)))
     ((and (JSBigInt? a) (JSBigInt? b))
      (make-JSBigInt (big-op (JSBigInt-value a) (JSBigInt-value b))))
     (else
      (throw-type-error "can't mix BigInt and other types")))))

(def (subtract a b) (numeric a b - fl- -))

(defrule (js* x y)
  (let* ((a x) (b y))
    (or (and (fixnum? a) (fixnum? b)
             (let (r (##fx*? a b))
               ;; 0 can be -0
               (and r (in-range? r) (not (eq? r 0)) r)))
        (and (flonum? a) (flonum? b) (##fl* a b))
        (multiply a b))))
(def (multiply a b)
  (if (and (fixnum? a) (fixnum? b))
    (if (or (eq? a 0) (eq? b 0))
      (if (or (fx< a 0) (fx< b 0)) -0. 0)
      (integer->Number (* a b)))
    (if (and (Number? a) (Number? b))
      (fl* (->fl a) (->fl b))
      (let ((a (to-numeric a)) (b (to-numeric b)))
        (if (and (fixnum? a) (fixnum? b))
          (multiply a b)
          (numeric a b #f fl* *))))))

(defrule (js/ x y)
  (let* ((a x) (b y))
    (or (and (flonum? a) (flonum? b) (##fl/ a b))
        (divide a b))))
(def (divide a b)
  (if (and (fixnum? a) (fixnum? b) (not (eq? b 0)) (not (eq? a 0)) (eq? (fxremainder a b) 0))
    (fxquotient a b)
    (numeric a b #f fl/
             (lambda (a b)
               (if (eqv? b 0) (throw-range-error "division by zero") (quotient a b))))))

(defrule (js% x y)
  (let* ((a x) (b y))
    (if (and (fixnum? a) (fixnum? b) (##fx> b 0) (##fx>= a 0))
      (##fxremainder a b)
      (js-remainder a b))))
(def (js-remainder a b)
  (if (and (fixnum? a) (fixnum? b) (not (eq? b 0)) (fx>= a 0))
    (fxremainder a b)
    (numeric a b #f flremainder
             (lambda (a b)
               (if (eqv? b 0) (throw-range-error "division by zero") (remainder a b))))))

;; 6.1.6.1.6 Number::remainder: “the result [...] equals the dividend” for an infinite divisor,
;; and has its sign
(def (flremainder (a : :flonum) (b : :flonum))
  (cond
   ((or (flnan? a) (flnan? b) (flinfinite? a) (fl= b 0.)) +nan.0)
   ((or (flinfinite? b) (fl= a 0.)) a)
   (else
    (let (r (exact->inexact (let ((x (inexact->exact (flabs a))) (y (inexact->exact (flabs b))))
                              (- x (* y (floor (/ x y)))))))
      (normalize-sign r a)))))

(def (normalize-sign (r : :flonum) (a : :flonum))
  (if (fl< a 0.) (fl- r) (normalize r)))

(def (js** a b)
  (let* ((a (to-numeric a)) (b (to-numeric b)))
    (cond
     ((and (fixnum? a) (fixnum? b) (fx<= 0 b 64))
      (integer->Number (expt a b)))
     ((and (Number? a) (Number? b))
      (let ((x (->fl a)) (y (->fl b)))
        (cond
         ((flnan? y) +nan.0)
         ((fl= y 0.) 1)
         ((and (flinfinite? y) (fl= (flabs x) 1.)) +nan.0)
         (else
          (let (r (flexpt x y))
            (if (flonum? r) r +nan.0))))))
     ((and (JSBigInt? a) (JSBigInt? b))
      (when (< (JSBigInt-value b) 0)
        (throw-range-error "the exponent can't be negative"))
      (make-JSBigInt (expt (JSBigInt-value a) (JSBigInt-value b))))
     (else
      (throw-type-error "can't mix BigInt and other types")))))

;; 13.5.4 - 13.5.6, and the update operators
(def (negate x)
  (let (x (to-numeric x))
    (cond
     ((eq? x 0) -0.)
     ((fixnum? x) (fx- x))
     ((flonum? x) (fl- x))
     (else (make-JSBigInt (- (JSBigInt-value x)))))))

(defrule (increment x)
  (let (n x) (if (fixnum? n) (js+ n 1) (slow-increment n))))
(defrule (decrement x)
  (let (n x) (if (fixnum? n) (js- n 1) (slow-decrement n))))
(def (slow-increment x)
  (if (JSBigInt? x) (make-JSBigInt (1+ (JSBigInt-value x))) (js+ x 1)))
(def (slow-decrement x)
  (if (JSBigInt? x) (make-JSBigInt (1- (JSBigInt-value x))) (js- x 1)))

;; 13.12 Binary Bitwise Operators, 13.9 Bitwise Shift Operators
(def (bitwise a b op big-op)
  (let* ((a (to-numeric a)) (b (to-numeric b)))
    (cond
     ((and (JSBigInt? a) (JSBigInt? b))
      (make-JSBigInt (big-op (JSBigInt-value a) (JSBigInt-value b))))
     ((or (JSBigInt? a) (JSBigInt? b))
      (throw-type-error "can't mix BigInt and other types"))
     (else
      (integer->Number (op (to-int32 a) (to-int32 b)))))))

(def (shift-count n) (bitwise-and n 31))

;; `(fast a b)` is for any two fixnums, and `op` for two of 32 bits
(defrule (def-bitwise name slow (a b) fast op big-op)
  (begin
    (defrule (name x y)
      (let* ((a x) (b y))
        (if (and (wide?) (fixnum? a) (fixnum? b))
          fast
          (slow a b))))
    (def (slow a b) (bitwise a b op big-op))))

(def-bitwise js& slow-and (a b)
  (fixnum->int32 (##fxand a b))
  bitwise-and bitwise-and)
(def-bitwise js-or slow-or (a b)
  (fixnum->int32 (##fxior a b))
  bitwise-ior bitwise-ior)
(def-bitwise js^ slow-xor (a b)
  (fixnum->int32 (##fxxor a b))
  bitwise-xor bitwise-xor)
(def-bitwise js<< slow-shift-left (a b)
  (let (n (##fxand b 31))
    (fixnum->int32 (##fxarithmetic-shift-left (##fxand a (##fxarithmetic-shift-right #xffffffff n)) n)))
  (lambda (a b) (to-int32 (integer->Number (arithmetic-shift a (shift-count b)))))
  arithmetic-shift)
(def-bitwise js>> slow-shift-right (a b)
  (##fxarithmetic-shift-right (fixnum->int32 a) (##fxand b 31))
  (lambda (a b) (arithmetic-shift a (- (shift-count b))))
  (lambda (a b) (arithmetic-shift a (- b))))
(def-bitwise js>>> slow-unsigned-shift-right (a b)
  (##fxarithmetic-shift-right (fixnum->uint32 a) (##fxand b 31))
  (lambda (a b) (arithmetic-shift (bitwise-and a #xffffffff) (- (shift-count b))))
  (lambda (a b) (throw-type-error "a BigInt has no unsigned shift")))

(defrule (bitwise-complement x)
  (let (a x)
    (if (and (wide?) (fixnum? a))
      (fixnum->int32 (##fxnot a))
      (slow-complement a))))
(def (slow-complement x)
  (let (x (to-numeric x))
    (if (JSBigInt? x)
      (make-JSBigInt (bitwise-not (JSBigInt-value x)))
      (bitwise-not (to-int32 x)))))

;; 7.1.14 StringToBigInt, or #f
(def (string->integer str)
  (cond
   ((string-empty? str) 0)
   ((assoc (string-downcase (substring str 0 (fxmin 2 (string-length str)))) '(("0x" . 16) ("0o" . 8) ("0b" . 2)))
    => (lambda (p)
         (let (digits (string->list (substring str 2 (string-length str))))
           (and (pair? digits)
                (andmap (cut digit-value <> (cdr p)) digits)
                (foldl (lambda (c n) (+ (* n (cdr p)) (digit-value c (cdr p)))) 0 digits)))))
   (else
    (let (digits (string->list (if (memv (string-ref str 0) '(#\+ #\-)) (substring str 1 (string-length str)) str)))
      (and (pair? digits) (andmap (cut digit-value <> 10) digits) (string->number str 10))))))

;; The value of a BigInt. A string that's compared with one is an integer too, or NaN.
(def (compared x other)
  (cond
   ((JSBigInt? x) (JSBigInt-value x))
   ((and (string? x) (JSBigInt? other)) (or (string->integer (trim x)) +nan.0))
   (else (to-number x))))

;; 7.2.12 IsLessThan: `lt` is for two numbers, and `str` for two strings. NaN is never right
(defrule (def-order name fl-op op str-op)
  (def (name a b)
    => :boolean
    (if (and (Number? a) (Number? b))
      (fl-op (->fl a) (->fl b))
      (let* ((a (to-primitive a 'number)) (b (to-primitive b 'number)))
        (if (and (string? a) (string? b))
          (and (str-op a b) #t)
          ;; a BigInt with anything else is compared by value
          (let ((x (compared a b)) (y (compared b a)))
            (cond
             ((and (Number? x) (Number? y)) (fl-op (->fl x) (->fl y)))
             ((or (and (flonum? x) (flnan? x)) (and (flonum? y) (flnan? y))) #f)
             (else (op x y)))))))))

(def-order less?             fl<  <  string<?)
(def-order greater?          fl>  >  string>?)
(def-order less-or-equal?    fl<= <= string<=?)
(def-order greater-or-equal? fl>= >= string>=?)

;; 7.2.14 IsStrictlyEqual
(def (strictly-equal? a b)
  => :boolean
  (cond
   ((flonum? a) (and (Number? b) (fl= a (->fl b))))
   ((eq? a b) #t)
   ((string? a) (and (string? b) (string=? a b)))
   ((fixnum? a) (and (flonum? b) (fl= (fixnum->flonum a) b)))
   ((JSBigInt? a) (and (JSBigInt? b) (= (JSBigInt-value a) (JSBigInt-value b))))
   (else #f)))

;; 7.2.13 IsLooselyEqual
(def (loosely-equal? a b)
  => :boolean
  (cond
   ((nullish? a) (nullish? b))
   ((nullish? b) #f)
   ((or (and (Number? a) (Number? b)) (and (string? a) (string? b))
        (and (object-value? a) (object-value? b)))
    (strictly-equal? a b))
   ((boolean? a) (if (boolean? b) (eq? a b) (loosely-equal? (to-number a) b)))
   ((boolean? b) (loosely-equal? a (to-number b)))
   ((object-value? a) (loosely-equal? (to-primitive a) b))
   ((object-value? b) (loosely-equal? a (to-primitive b)))
   ((or (JSSymbol? a) (JSSymbol? b)) (eq? a b))
   ((or (JSBigInt? a) (JSBigInt? b))
    (let ((x (compared a b)) (y (compared b a)))
      (and (not (and (flonum? x) (flnan? x))) (not (and (flonum? y) (flnan? y))) (= x y))))
   (else
    (strictly-equal? (to-number a) (to-number b)))))

;; 7.2.10 SameValueZero, and 7.2.9 SameValue
(def (same-value-zero? a b)
  => :boolean
  (or (strictly-equal? a b)
      (and (flonum? a) (flonum? b) (flnan? a) (flnan? b))))
(def (same-value? a b)
  => :boolean
  (if (and (Number? a) (Number? b))
    (let ((a (->fl a)) (b (->fl b))) (eqv? a b))
    (strictly-equal? a b)))

;; 13.10.1: `in`
(def (js-in key obj)
  (unless (object-value? obj)
    (throw-type-error "the right side of `in` has to be an object"))
  (has-property? obj (if (and (JSSymbol? key) (JSSymbol-private? key)) key (to-key key))))

;; 13.10.2 InstanceofOperator, 7.3.21 OrdinaryHasInstance
(def (js-instanceof x class)
  (unless (object-value? class)
    (throw-type-error "the right side of `instanceof` has to be a function"))
  (let (method (if (class-type? class) (undefined) (get-stored class Symbol.hasInstance)))
    (cond
     ;; a class of Gerbil, such as Point::t
     ((class-type? class) (class-instance? class x))
     ((or (nullish? method) (eq? method ordinary-has-instance))
      (begin
        (unless (procedure? class)
          (throw-type-error "the right side of `instanceof` has to be a function"))
        (has-instance? class x)))
     (else (truthy? (property-value (call-with-this method class x)))))))

;; 7.3.21 OrdinaryHasInstance
(def (has-instance? class x)
  (and (procedure? class)
       (object-value? x)
       (let (proto (get class 'prototype))
         (unless (object-value? proto)
           (throw-type-error "the prototype of the right side of `instanceof` has to be an object"))
         (let loop ((x (prototype-of x)))
           (cond
            ((null? x) #f)
            ((eq? x proto) #t)
            (else (loop (prototype-of x))))))))
(def ordinary-has-instance
  (new-function #f (lambda (this (x (undefined)) . _) (has-instance? this x)) #f (make-info "[Symbol.hasInstance]" 1)))

;; of any object; () for a primitive value
(def (prototype-of x)
  (cond
   ((JSProxy? x)
    (let (trap (proxy-trap x 'getPrototypeOf))
      (if trap (call-trap x trap) (prototype-of (JSProxy-target x)))))
   ((JSObject? x) (JSObject-proto x))
   ((procedure? x)
    ;; the prototype of a proxy for a function is the JSProxy
    (let (proto (JSObject-proto (function-object x)))
      (if (and (JSProxy? proto) (procedure? (JSProxy-target proto))) (prototype-of proto) proto)))
   ;; an error of Gerbil is one here too
   ((Error? x) Error.prototype)
   (else [])))

;; 13.2.8.6 TemplateLiteral
(def (template . parts)
  (apply string-append (map to-string parts)))

;; for ++, -- and the like
(defrule (to-numeric* x)
  (let (v x) (if (fixnum? v) v (to-numeric v))))

;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; 21.1 Number, 21.3 Math and 22.1 String Objects
(import ../object ../operator ../runtime ../normalize ./define)
(export #t)

;;; 21.1 Number Objects

(def (->Number x)
  (let (n (to-numeric x))
    (if (JSBigInt? n) (integer->Number (JSBigInt-value n)) n)))

(def Number
  (make-constructor 'Number Number.prototype
                    (lambda args (if (null? args) 0 (->Number (car args))))
                    (lambda (_ . args) (if (null? args) 0 (->Number (car args))))))

(def (integer-value? x)
  (or (fixnum? x) (and (flonum? x) (flinteger? x))))

(def isNaN    (named-function (make-info 'isNaN 1) (fn (x) (let (x (to-number x)) (and (flonum? x) (flnan? x))))))
(def isFinite (named-function (make-info 'isFinite 1) (fn (x) (let (x (to-number x)) (or (fixnum? x) (flfinite? x))))))

;; 19.2.4 parseFloat and 19.2.5 parseInt
(def parseFloat
  (named-function (make-info 'parseFloat 1) (fn (x)
    (let* ((str (trim (to-string x))) (prefix (decimal-prefix str)))
      (cond
       ((and prefix (fx> prefix 0)) (string->Number (substring str 0 prefix)))
       (else +nan.0))))))

(def parseInt
  (named-function (make-info 'parseInt 2) (fn (x radix)
    (let* ((str (trim (to-string x)))
           (negative? (string-prefix? "-" str))
           (str (if (or negative? (string-prefix? "+" str)) (substring str 1 (string-length str)) str))
           (radix (to-int32 radix))
           (hex? (and (memv radix '(0 16)) (or (string-prefix? "0x" str) (string-prefix? "0X" str))))
           (str (if hex? (substring str 2 (string-length str)) str))
           (radix (cond (hex? 16) ((eqv? radix 0) 10) (else radix))))
      (let loop ((i 0) (value 0))
        (let (digit (and (<= 2 radix 36) (fx< i (string-length str)) (digit-value (string-ref str i) radix)))
          (cond
           (digit (loop (fx1+ i) (+ (* value radix) digit)))
           ((fx= i 0) +nan.0)
           (else (let (n (integer->Number value)) (if negative? (negate n) n))))))))))

(def-functions Number
  ((isInteger x) (integer-value? x))
  ((isSafeInteger x) (and (integer-value? x) (fixnum? (normalize (->fl x))) (<= (abs x) max-integer)))
  ((isFinite x) (or (fixnum? x) (and (flonum? x) (flfinite? x))))
  ((isNaN x) (and (flonum? x) (flnan? x))))
(define-own! Number 'parseFloat parseFloat HIDDEN)
(define-own! Number 'parseInt parseInt HIDDEN)
(def-constants Number
  (MAX_SAFE_INTEGER max-integer) (MIN_SAFE_INTEGER (- max-integer))
  (MAX_VALUE 1.7976931348623157e308) (MIN_VALUE 5e-324) (EPSILON 2.220446049250313e-16)
  (POSITIVE_INFINITY +inf.0) (NEGATIVE_INFINITY -inf.0) (NaN +nan.0))

(def (round-half-up q) (floor (+ q 1/2)))

;; the digits of |x| with `n` of them after the point
(def (fixed-digits x n)
  (let* ((scaled (round-half-up (* (abs (inexact->exact x)) (expt 10 n))))
         (str (number->string scaled))
         (str (if (fx<= (string-length str) n)
                (string-append (make-string (fx- (fx1+ n) (string-length str)) #\0) str)
                str))
         (point (fx- (string-length str) n)))
    (string-append (if (and (< x 0) (> scaled 0)) "-" "")
                   (substring str 0 point)
                   (if (fx> n 0) (string-append "." (substring str point (string-length str))) ""))))

;; `n` digits and the exponent
(def (exponential-digits x n)
  (let* ((q (abs (inexact->exact x)))
         (e (let loop ((e (if (zero? q) 0 (inexact->exact (floor (/ (log (exact->inexact q)) (log 10)))))))
              (cond ((zero? q) 0) ((>= q (expt 10 (1+ e))) (loop (1+ e))) ((< q (expt 10 e)) (loop (1- e))) (else e))))
         (scaled (round-half-up (* q (expt 10 (- (1- n) e))))))
    (if (>= scaled (expt 10 n))
      (values (number->string (quotient scaled 10)) (1+ e))
      (let (str (number->string scaled))
        (values (string-append str (make-string (fx- n (string-length str)) #\0)) e)))))

(def (exponential x n)
  (let ((values str e) (exponential-digits x n))
    (string-append (if (< x 0) "-" "") (substring str 0 1)
                   (if (fx> n 1) (string-append "." (substring str 1 n)) "")
                   (if (< e 0) "e-" "e+") (number->string (abs e)))))

(def (digit-count x low high)
  (let (n (to-integer x))
    (unless (and (fixnum? n) (fx<= low n high)) (throw-range-error "the number of digits is out of range"))
    n))

(def (radix-string x radix)
  (if (fixnum? x)
    (integer->string x radix)
    (let* ((negative? (fl< x 0.)) (q (abs (inexact->exact x))) (whole (floor q)))
      (string-append
       (if negative? "-" "") (integer->string whole radix)
       ;; digits until it's the same flonum
       (let loop ((rest (- q whole)) (digits []) (value whole) (unit (/ 1 radix)))
         (if (or (zero? rest) (= (exact->inexact value) (exact->inexact q)) (> (length digits) 1100))
           (if (null? digits) "" (string-append "." (apply string-append (reverse digits))))
           (let* ((scaled (* rest radix)) (digit (floor scaled)))
             (loop (- scaled digit) [(integer->string digit radix) . digits]
                   (+ value (* digit unit)) (/ unit radix)))))))))

(def (finite-number? x) (or (fixnum? x) (flfinite? x)))

(def-methods Number.prototype
  ((toString this radix)
   (if (or (undefined? radix) (eqv? radix 10) (not (finite-number? this)))
     (to-string this)
     (radix-string this (digit-count radix 2 36))))
  ((toLocaleString this)
   (let* ((str (if (fixnum? this) (number->string (abs this)) (fixed-digits (abs this) 3)))
          (point (or (string-index str #\.) (string-length str)))
          (fraction (let loop ((n (string-length str)))
                      (if (and (fx> n point) (memv (string-ref str (fx1- n)) '(#\0 #\.))) (loop (fx1- n))
                          (substring str point n)))))
     (string-append (if (< this 0) "-" "")
                    (let loop ((end point) (groups []))
                      (if (fx> end 3)
                        (loop (fx- end 3) [(substring str (fx- end 3) end) . groups])
                        (string-join [(substring str 0 end) . groups] ",")))
                    fraction)))
  ((toFixed this n)
   (let (n (digit-count n 0 100))
     (if (and (finite-number? this) (< (abs this) 1e21)) (fixed-digits this n) (to-string this))))
  ((toExponential this n)
   (cond
    ((not (finite-number? this)) (to-string this))
    ((undefined? n)
     (let ((values str _) (if (zero? this) (values "0" 1) (flonum-digits (->fl (abs this)))))
       (exponential this (string-length str))))
    (else (exponential this (fx1+ (digit-count n 0 100))))))
  ((toPrecision this n)
   (if (or (undefined? n) (not (finite-number? this)))
     (to-string this)
     (let* ((n (digit-count n 1 100)) ((values _ e) (exponential-digits this n)))
       (if (or (< e -6) (>= e n))
         (exponential this n)
         (fixed-digits this (- (1- n) e))))))
  ((valueOf this) this))

;;; 21.3 The Math Object

(def Math (new-object))
(define-own! Math Symbol.toStringTag "Math" CONFIGURABLE)

(def-constants Math
  (E 2.718281828459045) (PI 3.141592653589793) (LN2 0.6931471805599453) (LN10 2.302585092994046)
  (LOG2E 1.4426950408889634) (LOG10E 0.4342944819032518) (SQRT2 1.4142135623730951)
  (SQRT1_2 0.7071067811865476))

(defrule (def-float-functions (name f) ...)
  (def-functions Math ((name x) (normalize (f (->fl (to-number x))))) ...))

(def-float-functions
  (sin flsin) (cos flcos) (tan fltan) (atan flatan) (asin flasin*) (acos flacos*) (exp flexp) (log fllog*)
  (sinh flsinh) (cosh flcosh) (tanh fltanh) (asinh flasinh) (acosh flacosh*) (atanh flatanh*)
  (expm1 flexpm1) (log1p fllog1p*) (cbrt cbrt) (log2 (log-of 2)) (log10 (log-of 10))
  (fround fround) (sqrt sqrt*))

;; these are NaN outside of their domain, where Gerbil has complex numbers or an error
(defrule (inside x test f) (if test (f x) +nan.0))
(def (flasin* x) (inside x (fl<= -1. x 1.) flasin))
(def (flacos* x) (inside x (fl<= -1. x 1.) flacos))
(def (flacosh* x) (inside x (fl>= x 1.) flacosh))
(def (flatanh* x) (inside x (fl<= -1. x 1.) flatanh))
(def (fllog* x) (cond ((fl= x 0.) -inf.0) (else (inside x (fl> x 0.) fllog))))
(def (fllog1p* x) (cond ((fl= x -1.) -inf.0) (else (inside x (fl> x -1.) fllog1p))))
(def (sqrt* x) (if (fl= x 0.) x (inside x (fl> x 0.) flsqrt)))
(def (fround x)
  (if (or (flnan? x) (flinfinite? x)) x
      (let (v (make-f32vector 1 0.)) (f32vector-set! v 0 x) (f32vector-ref v 0))))
(def (cbrt x)
  (if (or (fl= x 0.) (not (flfinite? x))) x
      (let* ((r (flexpt (flabs x) (fl/ 1. 3.))) (n (flround r)) (r (if (fl= (fl* n n n) (flabs x)) n r)))
        (if (fl< x 0.) (fl- r) r))))
;; exact for a power of the base
(def (log-of base)
  (lambda (x)
    (let (r (fl/ (fllog* x) (fllog (exact->inexact base))))
      (if (and (flfinite? r) (fl< (flabs r) 400.))
        (let (n (flround r)) (if (= (inexact->exact x) (expt base (inexact->exact n))) n r))
        r))))

(defrule (def-roundings (name f) ...)
  (def-functions Math
    ((name x) (let (x (to-number x)) (if (fixnum? x) x (normalize (f x))))) ...))
(def-roundings
  (floor flfloor) (ceil flceiling) (trunc fltruncate) (round round-up))
(def (round-up x)
  (cond
   ((not (flfinite? x)) x)
   ((and (fl< x 0.) (fl>= x -.5)) -0.)
   (else (let (n (flfloor x)) (if (fl>= (fl- x n) .5) (fl+ n 1.) n)))))

;; 21.3.2.25 Math.max: NaN if there's one, and 0 is more than -0
(def (extreme args start better?)
  (let loop ((rest (map to-number args)) (value start))
    (match rest
      ([x . rest]
       (loop rest
             (cond
              ((and (flonum? value) (flnan? value)) value)
              ((and (flonum? x) (flnan? x)) x)
              ((better? x value) x)
              (else value))))
      (else value))))
(def (negative-zero? x) (and (flonum? x) (eqv? x -0.)))

(def-functions Math
  ((abs x) (let (x (to-number x)) (if (fixnum? x) (fxabs x) (normalize (flabs x)))))
  ((sign x) (let (x (to-number x)) (cond ((js> x 0) 1) ((js< x 0) -1) (else x))))
  ((max . args) (extreme args -inf.0 (lambda (a b) (or (> a b) (and (= a b) (negative-zero? b))))))
  ((min . args) (extreme args +inf.0 (lambda (a b) (or (< a b) (and (= a b) (negative-zero? a))))))
  ((pow x y) (js** (to-number x) (to-number y)))
  ((atan2 y x) (normalize (atan (->fl (to-number y)) (->fl (to-number x)))))
  ((hypot . args)
   (normalize (flsqrt (foldl (lambda (x sum) (let (x (->fl (to-number x))) (fl+ sum (fl* x x)))) 0. args))))
  ((random) (random-real))
  ((imul a b) (to-int32 (* (to-int32 a) (to-int32 b))))
  ((clz32 x) (- 32 (integer-length (js>>> x 0)))))

;;; 22.1 String Objects
;;;
;;; A string is a sequence of code points here, not of UTF-16 code units.

(def String
  (let (convert (lambda args
                  (cond
                   ((null? args) "")
                   ((JSSymbol? (car args)) (key->string (car args)))
                   (else (to-string (car args))))))
    (make-constructor 'String String.prototype convert (lambda (_ . args) (apply convert args)))))

(def (code->string x)
  (let (n (to-integer x))
    (if (and (fixnum? n) (fx<= 0 n #x10ffff) (not (fx<= #xd800 n #xdfff)))
      (string (integer->char n))
      (throw-range-error "this is not a code point"))))

(def-functions String
  ((fromCharCode . codes) (apply string-append (map code->string (join-surrogates (map to-integer codes)))))
  ((fromCodePoint . codes) (apply string-append (map code->string codes)))
  ((raw template . values)
   (let loop ((strings (let (raw (get template 'raw))
                         (if (JSArray? raw) (iterable->list raw)
                             (map (cut get raw <>) (iota (let (n (to-integer (get raw 'length))) (if (fixnum? n) (fxmax n 0) 0)))))))
              (values values) (parts []))
     (match strings
       ([] "")
       ([s] (apply string-append (reverse [(to-string s) . parts])))
       ([s . strings]
        (if (null? values)
          (loop strings [] [(to-string s) . parts])
          (loop strings (cdr values) [(to-string (car values)) (to-string s) . parts])))))))

;; two halves of a surrogate pair become one code point
(def (join-surrogates codes)
  (match codes
    ([(? (lambda (x) (and (fixnum? x) (fx<= #xd800 x #xdbff))) a)
      (? (lambda (x) (and (fixnum? x) (fx<= #xdc00 x #xdfff))) b) . rest]
     (cons (fx+ #x10000 (fx* (fx- a #xd800) 1024) (fx- b #xdc00)) (join-surrogates rest)))
    ([x . rest] (cons x (join-surrogates rest)))
    (else [])))

(def (this-string x)
  (if (string? x) x (to-string (check-object x))))

;; the position of `what` in `str` at `from` or later, or #f
(def (find-string (str : :string) (what : :string) (from : :fixnum))
  (let ((n (string-length str)) (m (string-length what)))
    (let loop ((i from))
      (cond
       ((fx> (fx+ i m) n) #f)
       ((string-at? str what i) i)
       (else (loop (fx1+ i)))))))
(def (string-at? (str : :string) (what : :string) (i : :fixnum))
  (let (m (string-length what))
    (and (fx>= i 0) (fx<= (fx+ i m) (string-length str))
         (let loop ((j 0))
           (or (fx= j m)
               (and (eq? (string-ref str (fx+ i j)) (string-ref what j)) (loop (fx1+ j))))))))

(def (pad str size fill)
  (let* ((n (to-integer size)) (fill (if (undefined? fill) " " (to-string fill)))
         (missing (if (fixnum? n) (fx- n (string-length str)) 0)))
    (if (or (fx<= missing 0) (string-empty? fill))
      ""
      (let (count (fx1+ (fxquotient missing (string-length fill))))
        (substring (apply string-append (map (lambda (_) fill) (iota count))) 0 missing)))))

;; 22.1.3.19.1 GetSubstitution. `groups` is a list of the groups as a string or undefined, and
;; `named` is an object with them, or undefined.
(def (substitute template str what i (groups []) (named (undefined)))
  (def size (string-length template))
  (def count (length groups))
  (def (group n) (let (g (list-ref groups (fx1- n))) (if (undefined? g) "" g)))
  (def (digit j)
    (and (fx< j size) (digit-value (string-ref template j) 10)))
  (if (string-index template #\$)
    (let loop ((j 0) (parts []))
      (let (next (string-index template #\$ j))
        (if (and next (fx< (fx1+ next) size))
          (let (parts [(substring template j next) . parts])
            (def (add text n) (loop (fx+ next n) [text . parts]))
            (case (string-ref template (fx1+ next))
              ((#\$) (add "$" 2))
              ((#\&) (add what 2))
              ((#\`) (add (substring str 0 i) 2))
              ((#\') (add (substring str (fxmin (string-length str) (fx+ i (string-length what)))
                                     (string-length str))
                          2))
              ((#\<)
               (let (end (and (not (undefined? named)) (string-index template #\> next)))
                 (if end
                   (let (value (get named (string->key (substring template (fx+ next 2) end))))
                     (add (if (undefined? value) "" (to-string value)) (fx- (fx1+ end) next)))
                   (add "$<" 2))))
              (else
               (let* ((a (digit (fx1+ next))) (b (and a (digit (fx+ next 2))))
                      (two (and b (fx+ (fx* 10 a) b))))
                 (cond
                  ((and two (fx<= 1 two count)) (add (group two) 3))
                  ((and a (fx<= 1 a count)) (add (group a) 2))
                  (else (add "$" 1)))))))
          (apply string-append (reverse [(substring template j size) . parts])))))
    template))

(def (replace str what with all?)
  (let* ((what (to-string what))
         (f (if (procedure? with)
              with
              (let (t (to-string with)) (lambda (what i str) (substitute t str what i)))))
         (m (string-length what)))
    (let loop ((from 0) (search 0) (parts []))
      (let (i (and (or all? (null? parts)) (find-string str what search)))
        (if i
          (loop (fx+ i m) (fx+ i (fxmax m 1))
                [(to-string (f what i str)) (substring str from i) . parts])
          (apply string-append
            (reverse [(substring str (fxmin from (string-length str)) (string-length str)) . parts])))))))

;; “Let replacer be ? GetMethod(searchValue, %Symbol.replace%)”, and the like. Calls the method
;; with the arguments, or (else-thunk) if there's none.
(def (call-symbol-method object symbol args else-thunk)
  (let (method (if (and (object-value? object) (or (JSObject? object) (procedure? object)))
                 (get-stored object symbol)
                 (undefined)))
    (if (nullish? method)
      (else-thunk)
      (property-value (apply call-with-this method object args)))))

;; for the methods that make a RegExp of their argument; see regexp.ss
(def make-regexp #f)
(def (set-make-regexp! f) (set! make-regexp f))
(def (delegate-regexp this object symbol flags)
  (check-object this)
  (call-symbol-method object symbol [this]
    (lambda ()
      (let (regexp (make-regexp (if (undefined? object) "" (to-string object)) flags))
        (property-value (call-with-this (get-stored regexp symbol) regexp (this-string this)))))))

(def (split str separator limit)
  (let (parts (cond
               ((undefined? separator) [str])
               (else (split-string str (to-string separator)))))
    (list->array (if (undefined? limit) parts (take* parts (js>>> limit 0))))))

(def (split-string str separator)
  (let (m (string-length separator))
    (if (fx= m 0)
      (map string (string->list str))
      (let loop ((from 0) (parts []))
        (let (i (find-string str separator from))
          (if i
            (loop (fx+ i m) [(substring str from i) . parts])
            (reverse [(substring str from (string-length str)) . parts])))))))

(def (take* lst n)
  (if (or (null? lst) (<= n 0)) [] (cons (car lst) (take* (cdr lst) (1- n)))))

(defrule (def-string-methods ((name str . params) body ...) ...)
  (def-methods String.prototype
    ((name this . params) (let (str (this-string this)) body ...)) ...))

(def (char-at str i)
  (let (i (to-integer i))
    (and (fixnum? i) (fx<= 0 i) (fx< i (string-length str)) (string-ref str i))))

(def-string-methods
  ((toString str) str)
  ((valueOf str) str)
  ((at str i)
   (let* ((i (to-integer i)) (c (char-at str (if (< i 0) (+ (string-length str) i) i))))
     (if c (string c) (undefined))))
  ((charAt str i) (let (c (char-at str i)) (if c (string c) "")))
  ((charCodeAt str i) (let (c (char-at str i)) (if c (char->integer c) +nan.0)))
  ((codePointAt str i) (let (c (char-at str i)) (if c (char->integer c) (undefined))))
  ((indexOf str what from)
   (or (find-string str (to-string what) (relative-start from str)) -1))
  ((lastIndexOf str what)
   (let (what (to-string what))
     (let loop ((i (fx- (string-length str) (string-length what))))
       (cond ((fx< i 0) -1) ((string-at? str what i) i) (else (loop (fx1- i)))))))
  ((includes str what from) (and (find-string str (search-string what) (relative-start from str)) #t))
  ((startsWith str what from) (string-at? str (search-string what) (relative-start from str)))
  ((endsWith str what to)
   (let ((what (search-string what)) (end (if (undefined? to) (string-length str) (relative-start to str))))
     (string-at? str what (fx- end (string-length what)))))
  ((slice str from to)
   (let* ((n (string-length str)) (from (relative-index from n)) (to (relative-index to n n)))
     (if (fx< from to) (substring str from to) "")))
  ((substring str from to)
   (let* ((from (relative-start from str))
          (to (if (undefined? to) (string-length str) (relative-start to str))))
     (substring str (fxmin from to) (fxmax from to))))
  ((substr str from count)
   (let* ((n (string-length str)) (from (relative-index from n))
          (count (if (undefined? count) n (to-integer count)))
          (to (if (flonum? count) n (fxmin n (fx+ from (fxmax 0 count))))))
     (substring str from to)))
  ((toUpperCase str) (string-upcase str))
  ((toLowerCase str) (string-downcase str))
  ((toLocaleUpperCase str) (string-upcase str))
  ((toLocaleLowerCase str) (string-downcase str))
  ((trim str) (trim str))
  ((trimStart str) (trim str #t #f))
  ((trimEnd str) (trim str #f #t))
  ((padStart str size fill) (string-append (pad str size fill) str))
  ((padEnd str size fill) (string-append str (pad str size fill)))
  ((repeat str n)
   (let (n (to-integer n))
     (unless (and (fixnum? n) (fx>= n 0)) (throw-range-error "the count has to be positive and finite"))
     (apply string-append (map (lambda (_) str) (iota n)))))
  ((concat str . rest) (apply string-append str (map to-string rest)))
;; 22.1.3.15
  ((normalize str form)
   (let (form (if (undefined? form) "NFC" (to-string form)))
     (unless (member form '("NFC" "NFD" "NFKC" "NFKD"))
       (throw-range-error "the form has to be NFC, NFD, NFKC or NFKD"))
     (normalize-string str (and (string-index form #\K) #t) (and (string-index form #\C) #t))))
  ;; there are no halves of surrogate pairs
  ((isWellFormed str) #t)
  ((toWellFormed str) str)
  ((localeCompare str other)
   (let (other (to-string other)) (cond ((string<? str other) -1) ((string=? str other) 0) (else 1)))))

;; 7.2.8 IsRegExp
(def (regexp-value? x)
  (and (JSObject? x)
       (let (matcher (get x Symbol.match))
         (not (or (undefined? matcher) (not (truthy? matcher)))))))
(def (search-string x)
  (when (regexp-value? x) (throw-type-error "the argument can't be a regular expression"))
  (to-string x))

(def-methods String.prototype
  ((split this separator limit)
   (check-object this)
   (call-symbol-method separator Symbol.split [this limit]
             (lambda () (split (this-string this) separator limit))))
  ((replace this what with)
   (check-object this)
   (call-symbol-method what Symbol.replace [this with]
             (lambda () (replace (this-string this) what with #f))))
  ((replaceAll this what with)
   (check-object this)
   (when (and (regexp-value? what) (not (string-index (to-string (get what 'flags)) #\g)))
     (throw-type-error "replaceAll needs the flag `g`"))
   (call-symbol-method what Symbol.replace [this with]
             (lambda () (replace (this-string this) what with #t))))
  ((match this regexp) (delegate-regexp this regexp Symbol.match ""))
  ((matchAll this regexp)
   (when (and (regexp-value? regexp) (not (string-index (to-string (get regexp 'flags)) #\g)))
     (throw-type-error "matchAll needs the flag `g`"))
   (delegate-regexp this regexp Symbol.matchAll "g"))
  ((search this regexp) (delegate-regexp this regexp Symbol.search "")))

(def (relative-start x str)
  (let (n (to-integer x))
    (cond
     ((flonum? n) (if (fl> n 0.) (string-length str) 0))
     (else (fxmax 0 (fxmin n (string-length str)))))))

(define-own! String.prototype Symbol.iterator
  (method->property (lambda (this . _) (check-object this) (iteration->iterator (iterate (to-string this)) Iterator.string))
                    (make-info "[Symbol.iterator]" 0))
  HIDDEN)

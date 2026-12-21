;;; -*- Gerbil -*-
;;; © vyzo
;;; printf style float formatting, for targets without a printf
(export format-flonum)

;; flags is a list of characters or #f; width and precision are fixnums or #f;
;; conversion is one of the characters e E f F g G.
;; It calculates with exact numbers, so it rounds like the printf of C.
(def (format-flonum (num : :flonum) flags width precision (conversion : :char))
  => :string
  (def (flag? char)
    (and flags (memv char flags) #t))
  (let* ((alt?      (flag? #\#))
         (finite?   (##flfinite? num))
         (precision (or precision 6))
         (sign      (cond
                     ((or (fl< num 0.0) (eqv? num -0.0)) "-")
                     ((flag? #\+) "+")
                     ((flag? #\space) " ")
                     (else "")))
         (digits    (cond
                     ((##flnan? num) "nan")
                     ((not finite?) "inf")
                     (else
                      (let (x (abs (inexact->exact num)))
                        (case (char-downcase conversion)
                          ((#\f) (format-fixed x precision alt?))
                          ((#\e) (format-scientific x precision alt?))
                          (else  (format-general x (max precision 1) alt?)))))))
         (digits    (if (char-upper-case? conversion) (string-upcase digits) digits))
         (padding   (max 0 (- (or width 0)
                              (string-length sign)
                              (string-length digits)))))
    (cond
     ((flag? #\-)
      (string-append sign digits (make-string padding #\space)))
     ((and finite? (flag? #\0))
      (string-append sign (make-string padding #\0) digits))
     (else
      (string-append (make-string padding #\space) sign digits)))))

(def (format-fixed x precision alt?)
  (insert-point (round (* x (expt 10 precision))) precision alt?))

(def (format-scientific x precision alt?)
  (let ((values n exponent) (scientific x precision))
    (string-append (insert-point n precision alt?)
                   (if (negative? exponent) "e-" "e+")
                   (pad-zeros (number->string (abs exponent)) 2))))

(def (format-general x precision alt?)
  (let* (((values _ exponent) (scientific x (1- precision)))
         (fixed? (and (<= -4 exponent) (< exponent precision)))
         (digits (if fixed?
                   (format-fixed x (- precision 1 exponent) alt?)
                   (format-scientific x (1- precision) alt?))))
    (if alt? digits (strip-zeros digits))))

;; returns an integer of precision + 1 digits, and the exponent of the first one
(def (scientific x precision)
  (if (zero? x)
    (values 0 0)
    (let* ((exponent
            (let loop ((e (inexact->exact (floor (/ (log x) (log 10))))))
              (cond
               ((< x (expt 10 e)) (loop (1- e)))
               ((>= x (expt 10 (1+ e))) (loop (1+ e)))
               (else e))))
           (n (round (* x (expt 10 (- precision exponent))))))
      (if (= n (expt 10 (1+ precision)))
        (values (quotient n 10) (1+ exponent))
        (values n exponent)))))

;; n with a decimal point before its last count digits
(def (insert-point n count alt?)
  (let* ((str   (pad-zeros (number->string n) (1+ count)))
         (point (- (string-length str) count)))
    (if (and (zero? count) (not alt?))
      str
      (string-append (substring str 0 point) "."
                     (substring str point (string-length str))))))

(def (pad-zeros str len)
  (string-append (make-string (max 0 (- len (string-length str))) #\0) str))

;; remove the zeros at the end of the fraction, and the point when nothing is left of it
(def (strip-zeros str)
  (let* ((len  (string-length str))
         (find (lambda (char)
                 (let loop ((i 0))
                   (and (< i len)
                        (if (eqv? (string-ref str i) char) i (loop (1+ i)))))))
         (end  (or (find #\e) len)))
    (if (find #\.)
      (let loop ((i end))
        (case (string-ref str (1- i))
          ((#\0) (loop (1- i)))
          ((#\.) (string-append (substring str 0 (1- i)) (substring str end len)))
          (else  (string-append (substring str 0 i) (substring str end len)))))
      str)))

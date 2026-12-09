;;; -*- Gerbil -*-
;;; © feeley
;;; © mikael more
;;; © vyzo
;;; base64 encoding; RFC 4648 table-driven single-allocation codec.
(import :std/error)
(export (rename: base64-string->u8vector base64-decode)
        (rename: u8vector->base64-string base64-encode)
        base64-decoded-length
        base64-substring->u8vector
        subu8vector->base64-string)

(declare (fixnum))

(def +base64-std-alphabet+
  "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/")

(def +base64-url-alphabet+
  "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_")

(def (make-base64-decode-table (alphabet : :string))
  => :u8vector
  (let ((tbl (make-u8vector 128 #xff)))
    (let loop ((i 0))
      (when (fx< i 64)
        (##u8vector-set! tbl (##char->integer (##string-ref alphabet i)) i)
        (loop (fx+ i 1))))
    tbl))

(def +base64-std-decode+ (make-base64-decode-table +base64-std-alphabet+))
(def +base64-url-decode+ (make-base64-decode-table +base64-url-alphabet+))

;; Strict canonical validation of str[start,end), without allocating decoded data.
;; Completed groups contribute three bytes; the partial group is counted at EOF.
(def (base64-decoded-length (str   : :string)
                            (start : :fixnum := 0)
                            (end   : :fixnum := (string-length str))
                            padding: (padding? : :boolean := #t)
                            urlsafe: (urlsafe? : :boolean := #f))
  => (Maybe :fixnum)
  (unless (and (fx<= 0 start) (fx<= start end) (fx<= end (string-length str)))
    (raise-bad-argument base64-decoded-length "0 <= start <= end <= string length"
                        start end (string-length str)))
  (let ((tbl (if urlsafe? +base64-url-decode+ +base64-std-decode+)))
    (let loop ((i start) (rest 0) (last 0) (bytes 0))
      (if (fx= i end)
        (case rest
          ((0) bytes)
          ((2) (and (not padding?) (fxzero? (fxand last 15)) (fx+ bytes 1)))
          ((3) (and (not padding?) (fxzero? (fxand last 3)) (fx+ bytes 2)))
          (else #f))
        (let (c (##string-ref str i))
          (if (eq? c #\=)
            (and padding?
                 (case rest
                   ((2) (and (fx= (fx- end i) 2)
                             (eq? (##string-ref str (fx+ i 1)) #\=)
                             (fxzero? (fxand last 15))
                             (fx+ bytes 1)))
                   ((3) (and (fx= (fx- end i) 1)
                             (fxzero? (fxand last 3))
                             (fx+ bytes 2)))
                   (else #f)))
            (let ((code (##char->integer c)))
              (and (fx< code 128)
                   (let ((sextet (##u8vector-ref tbl code)))
                     (and (fx< sextet 64)
                          ;; i+1 <= end; bytes+3 never exceeds consumed input length.
                          (if (fx= rest 3)
                            (loop (fx+ i 1) 0 sextet (fx+ bytes 3))
                            (loop (fx+ i 1) (fx+ rest 1) sextet bytes))))))))))))

(def (base64-string->u8vector (str   : :string)
                              no-padding: (nopadding-ok? #f)
                              urlsafe:    (urlsafe? #f))
  => :u8vector
  (base64-substring->u8vector str 0 (string-length str)
                              no-padding: nopadding-ok?
                              urlsafe:    urlsafe?))

(def (base64-substring->u8vector (str   : :string)
                                 (start : :fixnum)
                                 (end   : :fixnum)
                                 no-padding: (nopadding-ok? #f)
                                 urlsafe:    (urlsafe? #f))
  => :u8vector
  (unless (and (fx<= 0 start) (fx<= start end) (fx<= end (string-length str)))
    (raise-bad-argument base64-substring->u8vector "0 <= start <= end <= string length"
                        start end (string-length str)))
  (let ((len (fx- end start)))
    (if (fx= len 0)
      (make-u8vector 0)
      (let* ((padding-required? (not nopadding-ok?))
             (tbl (if urlsafe? +base64-url-decode+ +base64-std-decode+))
             (cap (fx+ (fx* (fxarithmetic-shift-right len 2) 3)
                       (fxarithmetic-shift-right (fx* (fxand len 3) 3) 2)))
             (out (make-u8vector cap)))
        (defrule (err str-location code-location)
          (error "base64 decoding error" str-location code-location))

        (defrule (done j)
          (if (fx= j cap)
            out
            (begin
              (##u8vector-shrink! out j)
              out)))

        (defrule (decode-char c)
          (let ((code (##char->integer c)))
            (if (fx< code 128)
              (##u8vector-ref tbl code)
              #xff)))

        (def (loop0 i j)
          (if (fx<= (fx+ i 4) end)
            ;; Unrolled 4-char ASCII fast path
            (let* ((c0 (##char->integer (##string-ref str i)))
                   (c1 (##char->integer (##string-ref str (fx+ i 1))))
                   (c2 (##char->integer (##string-ref str (fx+ i 2))))
                   (c3 (##char->integer (##string-ref str (fx+ i 3)))))
              (if (fx< (fxior c0 c1 c2 c3) 128)
                (let ((x0 (##u8vector-ref tbl c0))
                      (x1 (##u8vector-ref tbl c1))
                      (x2 (##u8vector-ref tbl c2))
                      (x3 (##u8vector-ref tbl c3)))
                  (if (fx< (fxior x0 x1 x2 x3) 64)
                    (begin
                      (##u8vector-set! out j
                                       (fxior (fxarithmetic-shift-left x0 2)
                                              (fxarithmetic-shift-right x1 4)))
                      (##u8vector-set! out (fx+ j 1)
                                       (fxand #xff (fxior (fxarithmetic-shift-left x1 4)
                                                          (fxarithmetic-shift-right x2 2))))
                      (##u8vector-set! out (fx+ j 2)
                                       (fxand #xff (fxior (fxarithmetic-shift-left x2 6) x3)))
                      (loop0 (fx+ i 4) (fx+ j 3)))
                    (loop0-slow i j)))
                (loop0-slow i j)))
            (loop0-slow i j)))

        (def (loop0-slow i j)
          (if (fx>= i end)
            (done j)
            (let* ((c0 (##string-ref str i))
                   (x0 (decode-char c0)))
              (if (fx< x0 64)
                (let loop1 ((i (fx+ i 1)))
                  (if (fx>= i end)
                    (err i '@a)
                    (let* ((c1 (##string-ref str i))
                           (x1 (decode-char c1)))
                      (if (fx< x1 64)
                        (let loop2 ((i (fx+ i 1)))
                          (if (and padding-required? (fx>= i end))
                            (err i '@b)
                            (let* ((c2 (if (and nopadding-ok? (fx>= i end))
                                         #\=
                                         (##string-ref str i)))
                                   (x2 (decode-char c2)))
                              (if (fx< x2 64)
                                (let loop3 ((i (fx+ i 1)))
                                  (if (and padding-required? (fx>= i end))
                                    (err i '@c)
                                    (let* ((c3 (if (and nopadding-ok? (fx>= i end))
                                                 #\=
                                                 (##string-ref str i)))
                                           (x3 (decode-char c3)))
                                      (if (fx< x3 64)
                                        (begin
                                          (##u8vector-set! out j
                                                           (fxior (fxarithmetic-shift-left x0 2)
                                                                  (fxarithmetic-shift-right x1 4)))
                                          (##u8vector-set! out (fx+ j 1)
                                                           (fxand #xff (fxior (fxarithmetic-shift-left x1 4)
                                                                              (fxarithmetic-shift-right x2 2))))
                                          (##u8vector-set! out (fx+ j 2)
                                                           (fxand #xff (fxior (fxarithmetic-shift-left x2 6) x3)))
                                          (loop0 (fx+ i 1) (fx+ j 3)))
                                        (if (eq? c3 #\=)
                                          (begin
                                            (##u8vector-set! out j
                                                             (fxior (fxarithmetic-shift-left x0 2)
                                                                    (fxarithmetic-shift-right x1 4)))
                                            (##u8vector-set! out (fx+ j 1)
                                                             (fxand #xff (fxior (fxarithmetic-shift-left x1 4)
                                                                                (fxarithmetic-shift-right x2 2))))
                                            (done (fx+ j 2)))
                                          (loop3 (fx+ i 1)))))))
                                (if (eq? c2 #\=)
                                  (begin
                                    (##u8vector-set! out j
                                                     (fxior (fxarithmetic-shift-left x0 2)
                                                            (fxarithmetic-shift-right x1 4)))
                                    (done (fx+ j 1)))
                                  (loop2 (fx+ i 1)))))))
                        (if (eq? c1 #\=)
                          (err i '@e)
                          (loop1 (fx+ i 1)))))))
                (if (eq? c0 #\=)
                  (err i '@f)
                  (loop0-slow (fx+ i 1) j))))))

        (loop0 start 0)))))

(def (u8vector->base64-string (u8vect : :u8vector)
                              width:   (width 0)
                              padding: (padding? #t)
                              urlsafe: (urlsafe? #f))
  => :string
  (subu8vector->base64-string u8vect 0 (u8vector-length u8vect)
                              width: width
                              padding: padding?
                              urlsafe: urlsafe?))

(def (subu8vector->base64-string (u8vect : :u8vector)
                                 (start  : :fixnum)
                                 (end    : :fixnum)
                                 width:   (width 0)
                                 padding: (padding? #t)
                                 urlsafe: (urlsafe? #f))
  => :string
  (unless (and (fx<= 0 start) (fx<= start end) (fx<= end (u8vector-length u8vect)))
    (raise-bad-argument subu8vector->base64-string "0 <= start <= end <= u8vector length"
                        start end (u8vector-length u8vect)))
  (unless (fixnum? width)
    (raise-bad-argument subu8vector->base64-string "fixnum width" width))
  (let ((n (fx- end start)))
    (if (fx= n 0)
      ""
      (let* ((alpha (if urlsafe? +base64-url-alphabet+ +base64-std-alphabet+))
             (full  (fxquotient n 3))
             (rem   (fxremainder n 3))
             (chars (fx+ (fx* full 4)
                         (cond
                          ((fx= rem 0) 0)
                          (padding? 4)
                          (else (fx+ rem 1)))))
             (limit (fx- end 2)))
        (if (fx<= width 0)
          ;; Unwrapped fast path: single exact-length string allocation
          (let ((out (make-string chars)))
            (let loop ((i start) (j 0))
              (if (fx< i limit)
                (let ((b0 (##u8vector-ref u8vect i))
                      (b1 (##u8vector-ref u8vect (fx+ i 1)))
                      (b2 (##u8vector-ref u8vect (fx+ i 2))))
                  (##string-set! out j
                                 (##string-ref alpha (fxarithmetic-shift-right b0 2)))
                  (##string-set! out (fx+ j 1)
                                 (##string-ref alpha
                                               (fxand #x3f
                                                      (fxior (fxarithmetic-shift-left b0 4)
                                                             (fxarithmetic-shift-right b1 4)))))
                  (##string-set! out (fx+ j 2)
                                 (##string-ref alpha
                                               (fxand #x3f
                                                      (fxior (fxarithmetic-shift-left b1 2)
                                                             (fxarithmetic-shift-right b2 6)))))
                  (##string-set! out (fx+ j 3)
                                 (##string-ref alpha (fxand #x3f b2)))
                  (loop (fx+ i 3) (fx+ j 4)))
                (begin
                  (cond
                   ((fx= rem 2)
                    (let ((b0 (##u8vector-ref u8vect i))
                          (b1 (##u8vector-ref u8vect (fx+ i 1))))
                      (##string-set! out j
                                     (##string-ref alpha (fxarithmetic-shift-right b0 2)))
                      (##string-set! out (fx+ j 1)
                                     (##string-ref alpha
                                                   (fxand #x3f
                                                          (fxior (fxarithmetic-shift-left b0 4)
                                                                 (fxarithmetic-shift-right b1 4)))))
                      (##string-set! out (fx+ j 2)
                                     (##string-ref alpha
                                                   (fxand #x3f (fxarithmetic-shift-left b1 2))))
                      (when padding?
                        (##string-set! out (fx+ j 3) #\=))))
                   ((fx= rem 1)
                    (let ((b0 (##u8vector-ref u8vect i)))
                      (##string-set! out j
                                     (##string-ref alpha (fxarithmetic-shift-right b0 2)))
                      (##string-set! out (fx+ j 1)
                                     (##string-ref alpha
                                                   (fxand #x3f (fxarithmetic-shift-left b0 4))))
                      (when padding?
                        (##string-set! out (fx+ j 2) #\=)
                        (##string-set! out (fx+ j 3) #\=)))))
                  out))))
          ;; Wrapped path (width > 0): exact-length string including newlines
          (let* ((newlines (fxquotient (fx- chars 1) width))
                 (out (make-string (fx+ chars newlines))))
            (def (emit! j col ch)
              (if (fx= col 0)
                (begin
                  (##string-set! out j #\newline)
                  (##string-set! out (fx+ j 1) ch)
                  (values (fx+ j 2) (fx- width 1)))
                (begin
                  (##string-set! out j ch)
                  (values (fx+ j 1) (fx- col 1)))))

            (let loop ((i start) (j 0) (col width))
              (if (fx< i limit)
                (let* ((b0 (##u8vector-ref u8vect i))
                       (b1 (##u8vector-ref u8vect (fx+ i 1)))
                       (b2 (##u8vector-ref u8vect (fx+ i 2)))
                       ((values j col)
                        (emit! j col (##string-ref alpha (fxarithmetic-shift-right b0 2))))
                       ((values j col)
                        (emit! j col (##string-ref alpha
                                                   (fxand #x3f
                                                          (fxior (fxarithmetic-shift-left b0 4)
                                                                 (fxarithmetic-shift-right b1 4))))))
                       ((values j col)
                        (emit! j col (##string-ref alpha
                                                   (fxand #x3f
                                                          (fxior (fxarithmetic-shift-left b1 2)
                                                                 (fxarithmetic-shift-right b2 6))))))
                       ((values j col)
                        (emit! j col (##string-ref alpha (fxand #x3f b2)))))
                  (loop (fx+ i 3) j col))
                (begin
                  (cond
                   ((fx= rem 2)
                    (let* ((b0 (##u8vector-ref u8vect i))
                           (b1 (##u8vector-ref u8vect (fx+ i 1)))
                           ((values j col)
                            (emit! j col (##string-ref alpha (fxarithmetic-shift-right b0 2))))
                           ((values j col)
                            (emit! j col (##string-ref alpha
                                                       (fxand #x3f
                                                              (fxior (fxarithmetic-shift-left b0 4)
                                                                     (fxarithmetic-shift-right b1 4))))))
                           ((values j col)
                            (emit! j col (##string-ref alpha
                                                       (fxand #x3f (fxarithmetic-shift-left b1 2))))))
                      (when padding?
                        (emit! j col #\=))))
                   ((fx= rem 1)
                    (let* ((b0 (##u8vector-ref u8vect i))
                           ((values j col)
                            (emit! j col (##string-ref alpha (fxarithmetic-shift-right b0 2))))
                           ((values j col)
                            (emit! j col (##string-ref alpha
                                                       (fxand #x3f (fxarithmetic-shift-left b0 4))))))
                      (when padding?
                        (let-values (((j col) (emit! j col #\=)))
                          (emit! j col #\=))))))
                  out)))))))))

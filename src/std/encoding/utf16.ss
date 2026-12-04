;;; -*- Gerbil -*-
;;; © vyzo
;;; string<->utf16 conversion (direct inline endianness loops + exact allocation)

(import :std/error
        :std/vector/u8vector)
(export string->utf16 utf16->string)

(def (resolve-endianness who (endianness : :symbol))
  => :symbol
  (case endianness
    ((big) 'big)
    ((little) 'little)
    ((native) native-endianness)
    (else
     (raise-bad-argument who "endianness" endianness))))

(def (string->utf16
      (str : :string)
      (endianness : :symbol := big)
      (bom? : :boolean := #f))
  => :u8vector
  (let* ((end (resolve-endianness string->utf16 endianness))
         (str-len (string-length str))
         ;; Single tight pass: validate surrogates and count exact UTF-16 code units.
         (units
          (let ()
            (declare (not safe))
            (let loop ((i 0) (u 0))
              (if (##fx< i str-len)
                (let ((cp (##char->integer (##string-ref str i))))
                  (cond
                   ((##fx< cp #xd800)
                    (loop (##fx+ i 1) (##fx+ u 1)))
                   ((##fx<= cp #xdfff)
                    (raise-io-error utf16-encode! "Illegal codepoint" (##string-ref str i) cp))
                   ((##fx<= cp #xffff)
                    (loop (##fx+ i 1) (##fx+ u 1)))
                   ((##fx<= cp #x10ffff)
                    (loop (##fx+ i 1) (##fx+ u 2)))
                   (else
                    (raise-io-error utf16-encode! "Illegal codepoint" (##string-ref str i) cp))))
                u))))
         (byte-len (+ (if bom? 2 0) (* 2 units))))
    (unless (fixnum? byte-len)
      (raise-contract-violation string->utf16 "UTF-16 output length exceeds fixnum range"
                                length: str-len output-length: byte-len))
    (let ((bytes (make-u8vector (:- byte-len :fixnum))))
      (if (eq? end 'big)
        (let ()
          (declare (not safe))
          (let ((j0 (if bom?
                      (begin
                        (##u8vector-set! bytes 0 #xfe)
                        (##u8vector-set! bytes 1 #xff)
                        2)
                      0)))
            (let lp ((i 0) (j j0))
              (when (##fx< i str-len)
                (let ((cp (##char->integer (##string-ref str i))))
                  (if (##fx<= cp #xffff)
                    (begin
                      (##u8vector-set! bytes j (##fxarithmetic-shift-right cp 8))
                      (##u8vector-set! bytes (##fx+ j 1) (##fxand cp #xff))
                      (lp (##fx+ i 1) (##fx+ j 2)))
                    (let* ((v (##fx- cp #x10000))
                           (hi (##fxior #xd800 (##fxarithmetic-shift-right v 10)))
                           (lo (##fxior #xdc00 (##fxand v #x3ff))))
                      (##u8vector-set! bytes j (##fxarithmetic-shift-right hi 8))
                      (##u8vector-set! bytes (##fx+ j 1) (##fxand hi #xff))
                      (##u8vector-set! bytes (##fx+ j 2) (##fxarithmetic-shift-right lo 8))
                      (##u8vector-set! bytes (##fx+ j 3) (##fxand lo #xff))
                      (lp (##fx+ i 1) (##fx+ j 4)))))))))
        (let ()
          (declare (not safe))
          (let ((j0 (if bom?
                      (begin
                        (##u8vector-set! bytes 0 #xff)
                        (##u8vector-set! bytes 1 #xfe)
                        2)
                      0)))
            (let lp ((i 0) (j j0))
              (when (##fx< i str-len)
                (let ((cp (##char->integer (##string-ref str i))))
                  (if (##fx<= cp #xffff)
                    (begin
                      (##u8vector-set! bytes j (##fxand cp #xff))
                      (##u8vector-set! bytes (##fx+ j 1) (##fxarithmetic-shift-right cp 8))
                      (lp (##fx+ i 1) (##fx+ j 2)))
                    (let* ((v (##fx- cp #x10000))
                           (hi (##fxior #xd800 (##fxarithmetic-shift-right v 10)))
                           (lo (##fxior #xdc00 (##fxand v #x3ff))))
                      (##u8vector-set! bytes j (##fxand hi #xff))
                      (##u8vector-set! bytes (##fx+ j 1) (##fxarithmetic-shift-right hi 8))
                      (##u8vector-set! bytes (##fx+ j 2) (##fxand lo #xff))
                      (##u8vector-set! bytes (##fx+ j 3) (##fxarithmetic-shift-right lo 8))
                      (lp (##fx+ i 1) (##fx+ j 4))))))))))
      bytes)))

(def (utf16-decode-loop (bytes :- :u8vector) (start :- :fixnum) (byte-len :- :fixnum) (be? :- :boolean))
  => :string
  (let* ((max-chars (fxarithmetic-shift-right (fx- byte-len start) 1))
         (str (make-string max-chars)))
    (let ()
      (declare (not safe))
      (defrule (read-u16 idx)
        (if be?
          (##fxior (##fxarithmetic-shift-left (##u8vector-ref bytes idx) 8)
                   (##u8vector-ref bytes (##fx+ idx 1)))
          (##fxior (##u8vector-ref bytes idx)
                   (##fxarithmetic-shift-left (##u8vector-ref bytes (##fx+ idx 1)) 8))))
      (let lp ((i start) (j 0))
        (cond
         ((##fx< i byte-len)
          (let ((word (read-u16 i)))
            (cond
             ((or (##fx< word #xd800) (##fx> word #xdfff))
              (##string-set! str j (##integer->char word))
              (lp (##fx+ i 2) (##fx+ j 1)))
             ((##fx<= word #xdbff)
              (let ((next-i (##fx+ i 2)))
                (if (##fx< next-i byte-len)
                  (let ((next-word (read-u16 next-i)))
                    (if (and (##fx>= next-word #xdc00) (##fx<= next-word #xdfff))
                      (let ((cp (##fx+ #x10000
                                       (##fxior (##fxarithmetic-shift-left (##fx- word #xd800) 10)
                                                (##fx- next-word #xdc00)))))
                        (##string-set! str j (##integer->char cp))
                        (lp (##fx+ i 4) (##fx+ j 1)))
                      (begin
                        ;; Preserve the next word; it may begin a valid character.
                        (##string-set! str j (##integer->char #xfffd))
                        (lp next-i (##fx+ j 1)))))
                  (begin
                    (##string-set! str j (##integer->char #xfffd))
                    (lp next-i (##fx+ j 1))))))
             (else
              (##string-set! str j (##integer->char #xfffd))
              (lp (##fx+ i 2) (##fx+ j 1))))))
         ((##fx< j max-chars)
          (string-shrink! str j)
          str)
         (else str))))))

(def (utf16->string
      (bytes : :u8vector)
      (endianness : :symbol := big)
      (endianness-mandatory? : :boolean := #f))
  => :string
  (let* ((end (resolve-endianness utf16->string endianness))
         (len (u8vector-length bytes)))
    (unless (fxzero? (fxand len 1))
      (raise-io-error utf16-decode "Cannot decode UTF-16; odd length u8vector" bytes))
    (if (not endianness-mandatory?)
      (if (fx>= len 2)
        (let ((b0 (##u8vector-ref bytes 0))
              (b1 (##u8vector-ref bytes 1)))
          (cond
           ((and (fx= b0 #xfe) (fx= b1 #xff))
            (utf16-decode-loop bytes 2 len #t))
           ((and (fx= b0 #xff) (fx= b1 #xfe))
            (utf16-decode-loop bytes 2 len #f))
           (else
            (utf16-decode-loop bytes 0 len (eq? end 'big)))))
        "")
      (utf16-decode-loop bytes 0 len (eq? end 'big)))))

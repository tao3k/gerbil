;;; -*- Gerbil -*-
;;; © vyzo
;;; string<->utf32 conversion (direct inline endianness loops + surrogate validation)

(import :std/error
        :std/vector/u8vector)
(export string->utf32 utf32->string)

(def (resolve-endianness who (endianness : :symbol))
  => :symbol
  (case endianness
    ((big) 'big)
    ((little) 'little)
    ((native) native-endianness)
    (else
     (raise-bad-argument who "endianness" endianness))))

(def (string->utf32
      (str : :string)
      (endianness : :symbol := big)
      (bom? : :boolean := #f))
  => :u8vector
  (let* ((end (resolve-endianness string->utf32 endianness))
         (str-len (string-length str))
         (byte-len (* 4 (+ str-len (if bom? 1 0)))))
    (unless (fixnum? byte-len)
      (raise-contract-violation string->utf32 "UTF-32 output length exceeds fixnum range"
                                length: str-len output-length: byte-len))
    (let ((bytes (make-u8vector (:- byte-len :fixnum))))
      (if (eq? end 'big)
        (let ()
          (declare (not safe))
          (let ((j0 (if bom?
                      (begin
                        (##u8vector-set! bytes 0 #x00)
                        (##u8vector-set! bytes 1 #x00)
                        (##u8vector-set! bytes 2 #xfe)
                        (##u8vector-set! bytes 3 #xff)
                        4)
                      0)))
            (let lp ((i 0) (j j0))
              (when (##fx< i str-len)
                (let* ((ch (##string-ref str i))
                       (cp (##char->integer ch)))
                  (when (or (and (##fx>= cp #xd800) (##fx<= cp #xdfff))
                            (##fx> cp #x10ffff))
                    (raise-io-error utf32-encode! "Illegal codepoint" ch cp))
                  (##u8vector-set! bytes j 0)
                  (##u8vector-set! bytes (##fx+ j 1) (##fxand (##fxarithmetic-shift-right cp 16) #xff))
                  (##u8vector-set! bytes (##fx+ j 2) (##fxand (##fxarithmetic-shift-right cp 8) #xff))
                  (##u8vector-set! bytes (##fx+ j 3) (##fxand cp #xff))
                  (lp (##fx+ i 1) (##fx+ j 4)))))))
        (let ()
          (declare (not safe))
          (let ((j0 (if bom?
                      (begin
                        (##u8vector-set! bytes 0 #xff)
                        (##u8vector-set! bytes 1 #xfe)
                        (##u8vector-set! bytes 2 #x00)
                        (##u8vector-set! bytes 3 #x00)
                        4)
                      0)))
            (let lp ((i 0) (j j0))
              (when (##fx< i str-len)
                (let* ((ch (##string-ref str i))
                       (cp (##char->integer ch)))
                  (when (or (and (##fx>= cp #xd800) (##fx<= cp #xdfff))
                            (##fx> cp #x10ffff))
                    (raise-io-error utf32-encode! "Illegal codepoint" ch cp))
                  (##u8vector-set! bytes j (##fxand cp #xff))
                  (##u8vector-set! bytes (##fx+ j 1) (##fxand (##fxarithmetic-shift-right cp 8) #xff))
                  (##u8vector-set! bytes (##fx+ j 2) (##fxand (##fxarithmetic-shift-right cp 16) #xff))
                  (##u8vector-set! bytes (##fx+ j 3) 0)
                  (lp (##fx+ i 1) (##fx+ j 4))))))))
      bytes)))

(def (utf32-decode-loop (bytes :- :u8vector) (start :- :fixnum) (byte-len :- :fixnum) (be? :- :boolean))
  => :string
  (let* ((char-len (fxarithmetic-shift-right (fx- byte-len start) 2))
         (str (make-string char-len)))
    (if be?
      (let ()
        (declare (not safe))
        (let lp ((i start) (j 0))
          (when (##fx< i byte-len)
            (let ((b0 (##u8vector-ref bytes i))
                  (b1 (##u8vector-ref bytes (##fx+ i 1))))
              (if (and (##fx= b0 0) (##fx<= b1 #x10))
                (let ((cp (fxior (##fxarithmetic-shift-left b1 16)
                                 (##fxarithmetic-shift-left (##u8vector-ref bytes (##fx+ i 2)) 8)
                                 (##u8vector-ref bytes (##fx+ i 3)))))
                  (##string-set! str j
                                 (if (and (##fx>= cp #xd800) (##fx<= cp #xdfff))
                                   (##integer->char #xfffd)
                                   (##integer->char cp))))
                (##string-set! str j (##integer->char #xfffd)))
              (lp (##fx+ i 4) (##fx+ j 1))))))
      (let ()
        (declare (not safe))
        (let lp ((i start) (j 0))
          (when (##fx< i byte-len)
            (let ((b3 (##u8vector-ref bytes (##fx+ i 3)))
                  (b2 (##u8vector-ref bytes (##fx+ i 2))))
              (if (and (##fx= b3 0) (##fx<= b2 #x10))
                (let ((cp (fxior (##fxarithmetic-shift-left b2 16)
                                 (##fxarithmetic-shift-left (##u8vector-ref bytes (##fx+ i 1)) 8)
                                 (##u8vector-ref bytes i))))
                  (##string-set! str j
                                 (if (and (##fx>= cp #xd800) (##fx<= cp #xdfff))
                                   (##integer->char #xfffd)
                                   (##integer->char cp))))
                (##string-set! str j (##integer->char #xfffd)))
              (lp (##fx+ i 4) (##fx+ j 1)))))))
    str))

(def (utf32->string
      (bytes : :u8vector)
      (endianness : :symbol := big)
      (endianness-mandatory? : :boolean := #f))
  => :string
  (let* ((end (resolve-endianness utf32->string endianness))
         (len (u8vector-length bytes)))
    (unless (fxzero? (fxand len 3))
      (raise-io-error utf32-decode
                      "Cannot decode UTF-32; u8vector length is not a multiple of 4"
                      bytes))
    (if (not endianness-mandatory?)
      (if (fx>= len 4)
        (let ((b0 (##u8vector-ref bytes 0))
              (b1 (##u8vector-ref bytes 1))
              (b2 (##u8vector-ref bytes 2))
              (b3 (##u8vector-ref bytes 3)))
          (cond
           ((and (fx= b0 #x00) (fx= b1 #x00) (fx= b2 #xfe) (fx= b3 #xff))
            (utf32-decode-loop bytes 4 len #t))
           ((and (fx= b0 #xff) (fx= b1 #xfe) (fx= b2 #x00) (fx= b3 #x00))
            (utf32-decode-loop bytes 4 len #f))
           (else
            (utf32-decode-loop bytes 0 len (eq? end 'big)))))
        "")
      (utf32-decode-loop bytes 0 len (eq? end 'big)))))

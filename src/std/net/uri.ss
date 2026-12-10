;;; -*- Gerbil -*-
;;; © vyzo
;;; URI support; rfc3986

(import :std/error
        :std/iter)

(export uri-encode uri-decode form-url-encode form-url-decode
        make-uri-encoding-table
        uri-unreserved-chars uri-gendelim-chars uri-subdelim-chars)

;; rfc3986 unreserved chars: ALPHA / DIGIT / "-" / "." / "_" / "~"
(def uri-unreserved-chars
  "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-._~")
(def uri-gendelim-chars
  ":/?#[]@")
(def uri-subdelim-chars
  "!$&'()*+,;=")

(def +uri-hex-upper+ "0123456789ABCDEF")

(def (make-uri-encoding-table (self-chars : :string)
                              (sub-chars [] : :list)) ; AList char char
  => :vector
  (let ((vt (make-vector 256 #f))
        (len (string-length self-chars)))
    (let loop ((i 0 :- :fixnum))
      (when (fx< i len)
        (let* ((char (##string-ref self-chars i))
               (code (char->integer char)))
          (unless (fx< code 256)
            (raise-bad-argument make-uri-encoding-table "Latin-1/ASCII character (code < 256)" char))
          (vector-set! vt code char)
          (loop (fx+ i 1)))))
    (for-each (lambda (entry)
                (match entry
                  ([char . sub]
                   (unless (and (char? char) (fx< (char->integer char) 256))
                     (raise-bad-argument make-uri-encoding-table "ASCII/byte key char" entry))
                   (unless (or (not sub) (char? sub))
                     (raise-bad-argument make-uri-encoding-table "char or #f replacement" entry))
                   (vector-set! vt (char->integer char) sub))
                  (_
                   (raise-bad-argument make-uri-encoding-table "(char . char) pair" entry))))
              sub-chars)
    vt))

(def uri-encoding
  (make-uri-encoding-table uri-unreserved-chars))

;; uri-encoding with space as #\+
(def uri-space-encoding
  (make-uri-encoding-table uri-unreserved-chars '((#\space . #\+))))

(def (check-uri-table! where (vt : :vector) (byte-values? : :boolean := #f))
  (unless (or (eq? vt uri-encoding)
              (eq? vt uri-space-encoding)
              (eq? vt uri-space-decoding))
    (unless (fx>= (vector-length vt) 256)
      (raise-bad-argument where "256-element URI encoding table" vt))
    (let loop ((i 0 :- :fixnum))
      (when (fx< i 256)
        (let ((v (##vector-ref vt i)))
          (when v
            (unless (and (char? v)
                         (or (not byte-values?)
                             (fx<= (##char->integer v) 255)))
              (raise-bad-argument where "URI table entries must be char or #f" vt i v))))
        (loop (fx+ i 1))))))

;; Measure encoded length for pure-ASCII strings without allocating UTF-8 bytes.
;; Returns exact encoded length, or #f if `str` contains a non-ASCII char.
(def (uri-encoded-ascii-length (str : :string) (vt : :vector))
  (let ((len (string-length str)))
    (let loop ((i 0 :- :fixnum) (out 0 :- :fixnum))
      (if (fx< i len)
        (let ((code (##char->integer (##string-ref str i))))
          (if (fx< code 128)
            (loop (fx+ i 1)
                  (if (##vector-ref vt code) (fx+ out 1) (fx+ out 3)))
            #f))
        out))))

(def (uri-encoded-u8-length (utf8 : :u8vector) (vt : :vector))
  => :fixnum
  (let ((len (u8vector-length utf8)))
    (let loop ((i 0 :- :fixnum) (out 0 :- :fixnum))
      (if (fx< i len)
        (let ((byte (##u8vector-ref utf8 i)))
          (loop (fx+ i 1)
                (if (##vector-ref vt byte) (fx+ out 1) (fx+ out 3))))
        out))))

(def (uri-write-ascii! (out : :string) (pos : :fixnum) (str : :string) (vt : :vector))
  => :fixnum
  (let ((len (string-length str))
        (hex +uri-hex-upper+))
    (let loop ((i 0 :- :fixnum) (j pos :- :fixnum))
      (if (fx< i len)
        (let* ((code (##char->integer (##string-ref str i)))
               (mapped (##vector-ref vt code)))
          (if mapped
            (begin
              (##string-set! out j mapped)
              (loop (fx+ i 1) (fx+ j 1)))
            (begin
              (##string-set! out j #\%)
              (##string-set! out (fx+ j 1) (##string-ref hex (fxarithmetic-shift-right code 4)))
              (##string-set! out (fx+ j 2) (##string-ref hex (fxand code #x0f)))
              (loop (fx+ i 1) (fx+ j 3)))))
        j))))

(def (uri-write-u8! (out : :string) (pos : :fixnum) (utf8 : :u8vector) (vt : :vector))
  => :fixnum
  (let ((len (u8vector-length utf8))
        (hex +uri-hex-upper+))
    (let loop ((i 0 :- :fixnum) (j pos :- :fixnum))
      (if (fx< i len)
        (let* ((byte (##u8vector-ref utf8 i))
               (mapped (##vector-ref vt byte)))
          (if mapped
            (begin
              (##string-set! out j mapped)
              (loop (fx+ i 1) (fx+ j 1)))
            (begin
              (##string-set! out j #\%)
              (##string-set! out (fx+ j 1) (##string-ref hex (fxarithmetic-shift-right byte 4)))
              (##string-set! out (fx+ j 2) (##string-ref hex (fxand byte #x0f)))
              (loop (fx+ i 1) (fx+ j 3)))))
        j))))

;; uri-encode a string into a single exact-length output string (zero character ports)
(def (uri-encode (str : :string) (vt uri-encoding : :vector))
  => :string
  (check-uri-table! uri-encode vt)
  (let ((alen (uri-encoded-ascii-length str vt)))
    (if alen
      (let ((out (make-string alen)))
        (uri-write-ascii! out 0 str vt)
        out)
      (let* ((utf8 (string->utf8 str))
             (ulen (uri-encoded-u8-length utf8 vt))
             (out  (make-string ulen)))
        (uri-write-u8! out 0 utf8 vt)
        out))))

;; form-url-encode: [[string . string/#f] ...] => string
;; if +space? is #t, #\space is encoded as #\+ (otherwise %20)
(def (form-url-encode (fields : :list) (+space? #t))
  => :string
  (if (null? fields)
    ""
    (let ((encoding (if +space? uri-space-encoding uri-encoding)))
      ;; Pass 1: measure total length and convert non-ASCII strings once.
      (let measure ((rest fields :- :list)
                    (first? #t :- :boolean)
                    (total 0 :- :fixnum)
                    (plan '() :- :list))
        (match rest
          ([[key . val] . tail]
           (let* ((sep-len (if first? 0 1))
                  (kalen (uri-encoded-ascii-length key encoding))
                  (ksrc  (if kalen key (string->utf8 key)))
                  (klen  (or kalen (uri-encoded-u8-length ksrc encoding))))
             (if val
               (let* ((valen (uri-encoded-ascii-length val encoding))
                      (vsrc  (if valen val (string->utf8 val)))
                      (vlen  (or valen (uri-encoded-u8-length vsrc encoding))))
                 (measure tail #f
                          (fx+ total sep-len klen 1 vlen)
                          (cons (cons ksrc vsrc) plan)))
               (measure tail #f
                        (fx+ total sep-len klen)
                        (cons (cons ksrc #f) plan)))))
          ([]
           (let ((out (make-string total)))
             (let emit ((items (reverse plan) :- :list)
                        (pos 0 :- :fixnum)
                        (first? #t :- :boolean))
               (match items
                 ([[ksrc . vsrc] . tail]
                  (let ((pos (if first?
                               pos
                               (begin
                                 (##string-set! out pos #\&)
                                 (fx+ pos 1)))))
                    (let ((pos (if (string? ksrc)
                                 (uri-write-ascii! out pos ksrc encoding)
                                 (uri-write-u8! out pos ksrc encoding))))
                      (if vsrc
                        (begin
                          (##string-set! out pos #\=)
                          (let ((pos (if (string? vsrc)
                                       (uri-write-ascii! out (fx+ pos 1) vsrc encoding)
                                       (uri-write-u8! out (fx+ pos 1) vsrc encoding))))
                            (emit tail pos #f)))
                        (emit tail pos #f)))))
                 ([] out))))))))))

;; uri-decoding (flat 256-slot ASCII nibble lookup vector: O(1) wait-free, zero gc-table)
(def hex-bytes
  (let (v (make-vector 256 -1))
    (for (i (in-range 0 16))
      (let (char (string-ref "0123456789ABCDEF" i))
        (vector-set! v (char->integer char) i)
        (vector-set! v (char->integer (char-downcase char)) i)))
    v))

(def (uri-decode-ascii-passthrough? (str : :string) (encoding :? :vector))
  => :boolean
  (let ((len (string-length str)))
    (let loop ((i 0 :- :fixnum))
      (if (fx< i len)
        (let ((code (##char->integer (##string-ref str i))))
          (if (and (fx< code 128)
                   (not (fx= code 37)) ; #\%
                   (or (not encoding) (not (##vector-ref encoding code))))
            (loop (fx+ i 1))
            #f))
        #t))))

(def (uri-decode (str : :string) (encoding #f :? :vector))
  => :string
  (when encoding
    (check-uri-table! uri-decode encoding #t))
  (if (uri-decode-ascii-passthrough? str encoding)
    (string-copy str)
    (let ()
      (def (hex-byte (byte :- :fixnum))
        => :fixnum
        (let ((val (:- (##vector-ref hex-bytes byte) :fixnum)))
          (if (fx>= val 0)
            val
            (raise-bad-argument uri-decode "uri encoded string: unexpected character"
                                str (integer->char byte)))))

      (let* ((utf8 (string->utf8 str))
             (len  (u8vector-length utf8))
             (u8-buffer (make-u8vector len)))
        (let loop ((i 0 :- :fixnum)
                   (j 0 :- :fixnum))
          (if (fx< i len)
            (let (next (##u8vector-ref utf8 i))
              (cond
               ((and encoding (##vector-ref encoding next))
                => (lambda (char)
                     (##u8vector-set! u8-buffer j (##char->integer char))
                     (loop (fx+ i 1) (fx+ j 1))))
               ((fx= next 37) ; #\%
                (let (i (fx+ i 1))
                  (if (fx< (fx+ i 1) len)
                    (let ((hi (##u8vector-ref utf8 i))
                          (lo (##u8vector-ref utf8 (fx+ i 1))))
                      (##u8vector-set! u8-buffer j (fxior (fxarithmetic-shift-left (hex-byte hi) 4)
                                                          (hex-byte lo)))
                      (loop (fx+ i 2) (fx+ j 1)))
                    (raise-bad-argument uri-decode "uri encoded string: malformed component" str i))))
               (else
                (##u8vector-set! u8-buffer j next)
                (loop (fx+ i 1) (fx+ j 1)))))

            (utf8->string u8-buffer 0 j)))))))

(def uri-space-decoding
  (make-uri-encoding-table "" '((#\+ . #\space))))

;; form-url-decode: string => [[string . string/#f] ...]
(def (form-url-decode (str : :string))
  => :list
  (filter-map
   (lambda (part)
     (and (not (string-empty? part))
          (let (idx (string-index part #\=))
            (if idx
              ;; Split at '='. "key=" returns "" instead of #f to follow
              ;; web standards and prevent JSON/Struct type errors later.
              (let ((key (substring part 0 idx))
                    (val (substring part (fx+ idx 1) (string-length part))))
                (cons (uri-decode key uri-space-decoding)
                      (uri-decode val uri-space-decoding)))
              ;; No '=', it is a boolean flag (returns #f).
              (cons (uri-decode part uri-space-decoding) #f)))))
   (string-split str #\&)))

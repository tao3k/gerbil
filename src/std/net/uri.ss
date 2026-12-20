;;; -*- Gerbil -*-
;;; © vyzo
;;; URI support; rfc3986

(import (only-in :std/encoding/hex hex-digit-value)
        :std/error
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

(def (make-uri-encoding-table (self-chars : :string)
                              (sub-chars  : (AList :char :char) := []))
  => (Vector (Maybe :char))
  (let ((vt (make-vector 256 #f))
        (len (string-length self-chars)))
    (let loop ((i 0))
      (when (< i len)
        (let (char (string-ref self-chars i))
          (vector-set! vt (char->integer char) char)
          (loop (+ i 1)))))
    (for-each (lambda (entry)
                (vector-set! vt (char->integer (car entry)) (cdr entry)))
              sub-chars)
    vt))

(def uri-encoding
  (make-uri-encoding-table uri-unreserved-chars))

;; uri-encoding with space as #\+
(def uri-space-encoding
  (make-uri-encoding-table uri-unreserved-chars '((#\space . #\+))))

;; Accept custom tables without scanning all entries on each call.
(def (uri-encode (str : :string)
                 (vt  : :vector := uri-encoding))
  => :string
  (with-output-to-string []
    (lambda () (write-uri-encoded str vt))))

;; if +space? is #t, #\space is encoded as #\+ (otherwise %20)
(def (form-url-encode (fields : (AList :string (Maybe :string)))
                      (+space? #t))
  => :string
  (def encoding
    (if +space? uri-space-encoding uri-encoding))

  (def (encode-field (field :- :pair))
    (write-uri-encoded (car field) encoding)
    (let (val (cdr field))
      (when val
        (write-char #\=)
        (write-uri-encoded val encoding))))

  (match fields
    ([first . rest]
     (with-output-to-string []
       (lambda ()
         (encode-field first)
         (for (field (in-list rest))
           (write-char #\&)
           (encode-field field)))))
    ([] "")))

(def (write-uri-encoded (str      :- :string)
                        (encoding :- :vector))
  => :void
  (def (write-hex n)
    (write-char (##string-ref "0123456789ABCDEF" n)))

  (let* ((utf8 (string->utf8 str))
         (len  (u8vector-length utf8)))
    (let loop ((i 0))
      (when (< i len)
        (let (byte (u8vector-ref utf8 i))
          (cond
           ((vector-ref encoding byte) => write-char)
           (else
            (write-char #\%)
            (write-hex (bitwise-and (arithmetic-shift byte -4) #xf))
            (write-hex (bitwise-and byte #xf))))
          (loop (+ i 1)))))))

;; uri-decoding
;; Decoding tables must map bytes to byte-sized characters or #f.
(def (uri-decode (str      :  :string)
                 (encoding :? :vector := #f))
  => :string
  (def (bad-digit byte)
    (raise-bad-argument uri-decode "uri encoded string: unexpected character"
                        str (integer->char byte)))

  (def (bad-substitution char)
    (raise-bad-argument uri-decode "expected a byte-sized character" char))

  (let* ((utf8 (string->utf8 str))
         (len  (u8vector-length utf8))
         (pct  (char->integer #\%))
         (u8-buffer  (make-u8vector len)))
    (let loop ((i 0) (j 0))
      (if (< i len)
        (let (next (u8vector-ref utf8 i))
          (cond
           ((and encoding (vector-ref encoding next))
            => (lambda (char)
                 (unless (char? char)
                   (bad-substitution char))
                 (let (byte (char->integer char))
                   (unless (<= byte 255)
                     (bad-substitution char))
                   (u8vector-set! u8-buffer j byte))
                 (loop (+ i 1) (+ j 1))))
           ((eq? next pct)
            (let* ((first (fx+ i 1))
                   (last (fx+ first 1)))
              (if (< last len)
                (let* ((a (u8vector-ref utf8 first))
                       (b (u8vector-ref utf8 last))
                       (hi (hex-digit-value a))
                       (lo (hex-digit-value b))
                       (bits (bitwise-ior hi lo)))
                  ;; Invalid digits set bits above the low nibble.
                  (unless (<= bits 15)
                    (bad-digit (if (> hi 15) a b)))
                  (let* ((upper (arithmetic-shift hi 4))
                         (byte (bitwise-ior upper lo)))
                    (u8vector-set! u8-buffer j byte))
                  (loop (fx+ i 3) (+ j 1)))
                (raise-bad-argument uri-decode "uri encoded string: malformed component" str first))))
           (else
            (u8vector-set! u8-buffer j next)
            (loop (+ i 1) (+ j 1)))))
        (utf8->string u8-buffer 0 j)))))

(def uri-space-decoding
  (make-uri-encoding-table "" '((#\+ . #\space))))

(def (form-url-decode (str : :string))
  => (AList :string (Maybe :string))
  (filter-map
   (lambda (part)
     (and (not (string-empty? part))
          (let (idx (string-index part #\=))
            ;; A bare key is a flag (#f), whereas "key=" has an empty value.
            (cons (uri-decode (if idx (substring part 0 idx) part) uri-space-decoding)
                  (and idx
                       (uri-decode (substring part (fx+ idx 1) (string-length part))
                                   uri-space-decoding))))))
   (string-split str #\&)))

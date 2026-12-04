;;; -*- Gerbil -*-
;;; © vyzo
;;; hex encoding
(import :std/error)
(export hex-encode hexlify
        hex-decode unhexlify
        hex-decode-byte hex-decode-nibble
        hex unhex unhex*)

(def hexes "0123456789abcdef")

(def +unhex-table+
  (let ((tbl (make-u8vector 128 255)))
    (let loop ((i 0))
      (when (fx< i 16)
        (let ((c (string-ref hexes i)))
          (u8vector-set! tbl (char->integer c) i)
          (u8vector-set! tbl (char->integer (char-upcase c)) i)
          (loop (fx+ i 1)))))
    tbl))

(def (hex-encode (bytes  : :u8vector)
                 (start  :~ (in-range-inclusive? 0 (u8vector-length bytes))
                         :- :fixnum := 0)
                 (end    :~ (in-range-inclusive? start (u8vector-length bytes))
                         :- :fixnum := (u8vector-length bytes)))
  => :string
  (let* ((len (fx- end start))
         (out-len (* 2 len)))
    (unless (fixnum? out-len)
      (raise-contract-violation hex-encode "hex output length exceeds fixnum range"
                                length: len output-length: out-len))
    (let ((str (make-string (:- out-len :fixnum)))
          (tbl hexes))
      (let ()
        (declare (not safe))
        (let loop ((i start) (j 0))
          (when (##fx< i end)
            (let ((b (##u8vector-ref bytes i)))
              (##string-set! str j (##string-ref tbl (##fxarithmetic-shift-right b 4)))
              (##string-set! str (##fx+ j 1) (##string-ref tbl (##fxand b #x0f)))
              (loop (##fx+ i 1) (##fx+ j 2))))))
      str)))

(def (hex (u4 :~ (in-range? 0 16) :- :fixnum))
  => :char
  (##string-ref hexes u4))

(def (unhex* (char : :char))
  ;; returns nibble (0..15) or #f if char is not a hex digit
  (let ((i (##char->integer char)))
    (and (##fx< i 128)
         (let ((d (##u8vector-ref +unhex-table+ i)))
           (and (##fx< d 16) d)))))

(def (unhex (char : :char))
  => :fixnum
  (or (unhex* char) (raise-bad-argument unhex "hex digit (0-9, a-f, A-F)" char)))

(def (hex-decode-nibble
      (string : :string)
      (pos :~ (in-range? 0 (string-length string)) :- :fixnum)) => :fixnum
  (unhex (##string-ref string pos)))

(def (hex-decode-byte (string : :string)
                      (pos :~ (in-range? 0 (fx- (string-length string) 1)) :- :fixnum)) => :fixnum
  (let* ((c0 (##string-ref string pos))
         (c1 (##string-ref string (##fx+ pos 1)))
         (i0 (##char->integer c0))
         (i1 (##char->integer c1))
         (hi (if (##fx< i0 128) (##u8vector-ref +unhex-table+ i0) 255))
         (lo (if (##fx< i1 128) (##u8vector-ref +unhex-table+ i1) 255)))
    (if (##fx< (##fxior hi lo) 16)
      (##fxior (##fxarithmetic-shift-left hi 4) lo)
      (raise-bad-argument unhex "hex digit (0-9, a-f, A-F)"
                          (if (##fx>= hi 16) c0 c1)))))

(def (hex-decode (str    : :string)
                 (start  :~ (in-range-inclusive? 0 (string-length str))
                         :- :fixnum := 0)
                 (end    :~ (in-range-inclusive? start (string-length str))
                         :- :fixnum := (string-length str)))
  => :u8vector
  (let* ((len (fx- end start))
         (blen (fxarithmetic-shift-right (fx+ len 1) 1))
         (bytes (make-u8vector blen))
         (tbl +unhex-table+))
    (when (fx> len 0)
      (let ()
        (declare (not safe))
        (let* ((odd? (##fx= (##fxand len 1) 1))
               (s0 (if odd?
                     (let* ((ch (##string-ref str start))
                            (ci (##char->integer ch))
                            (v (if (##fx< ci 128) (##u8vector-ref tbl ci) 255)))
                       (when (##fx>= v 16)
                         (raise-bad-argument unhex "hex digit (0-9, a-f, A-F)" ch))
                       (##u8vector-set! bytes 0 v)
                       (##fx+ start 1))
                     start))
               (b0 (if odd? 1 0)))
          (let loop ((si s0) (bi b0))
            (when (##fx< si end)
              (let* ((c0 (##string-ref str si))
                     (c1 (##string-ref str (##fx+ si 1)))
                     (i0 (##char->integer c0))
                     (i1 (##char->integer c1))
                     (hi (if (##fx< i0 128) (##u8vector-ref tbl i0) 255))
                     (lo (if (##fx< i1 128) (##u8vector-ref tbl i1) 255)))
                (if (##fx< (##fxior hi lo) 16)
                  (begin
                    (##u8vector-set! bytes bi (##fxior (##fxarithmetic-shift-left hi 4) lo))
                    (loop (##fx+ si 2) (##fx+ bi 1)))
                  (raise-bad-argument unhex "hex digit (0-9, a-f, A-F)"
                                      (if (##fx>= hi 16) c0 c1)))))))))
    bytes))

(defalias hexlify hex-encode)
(defalias unhexlify hex-decode)

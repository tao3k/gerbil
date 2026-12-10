;;; -*- Gerbil -*-
;;; © vyzo
;;; Protobuf I/O

(import :std/error
        :std/io
        :std/io/bio/buffer
        :std/io/bio/types
        :std/string/utf8)

;; reader/writer extensions automatically exported
(export marshal-protobuf unmarshal-protobuf max-protobuf-bytes max-protobuf-depth
        check-protobuf-delim-exhausted!)

(def max-protobuf-bytes (make-parameter (* 64 1024 1024)))
(def max-protobuf-depth (make-parameter 100))
(def %protobuf-depth (make-parameter 0))

(def +max-protobuf-field-number+ #x1fffffff)

(def (check-protobuf-delim-size! where len)
  (let ((limit (max-protobuf-bytes)))
    (when (or (< len 0) (> len limit))
      (raise-io-error where "delimited payload exceeds limit" len limit))))

(def (check-protobuf-delim-exhausted! where (buf :- BufferedReader))
  (let ((raw (&interface-instance-object buf)))
    (when (delimited-input-buffer? raw)
      (using (d raw :- delimited-input-buffer)
        (when (> d.remaining 0)
          (raise-premature-end-of-input where d.remaining))))))

(def 2^31 (expt 2 31))
(def 2^32 (expt 2 32))
(def 2^63 (expt 2 63))
(def 2^64 (expt 2 64))

;;; marshalling
(def (marshal-protobuf obj write-e)
  (let ((buf (open-buffered-writer #f small-buffer-size))
        (done? #f))
    (unwind-protect
      (begin
        (write-e buf obj)
        (let ((out (get-memory-output-u8vector buf)))
          (set! done? #t)
          out))
      (unless done?
        (ignore-errors (Closer-close buf))))))

(def (unmarshal-protobuf bytes read-e)
  (let (buf (open-buffered-reader bytes))
    (read-e buf)))

;; field encoding
(defreader-ext (read-field buf)
  (let* ((field (buf.read-varuint))
         (num (arithmetic-shift field -3)))
    (unless (and (>= num 1) (<= num +max-protobuf-field-number+))
      (raise-io-error protobuf "Invalid field number" num))
    (values
      num
      (byte->tag (bitwise-and field #b111)))))

(defwriter-ext (write-field buf x tag)
  (buf.write-varuint (bitwise-ior (arithmetic-shift x 3) (tag->byte tag))))

(def (byte->tag x)
  (case x
    ((0) 'VARINT)
    ((1) 'FIXED64)
    ((2) 'VARLEN)
    ((5) 'FIXED32)
    (else
     (raise-io-error protobuf "Unknown type tag" x))))

(def (tag->byte x)
  (case x
    ((VARINT)  0)
    ((FIXED64) 1)
    ((VARLEN)  2)
    ((FIXED32) 5)
    (else
     (raise-io-error protobuf "Unknown type tag" x))))


;; unknown field skipping
(defreader-ext (skip-unknown buf tag)
  (case tag
    ((VARINT)
     (buf.skip-varint))
    ((FIXED64)
     (buf.skip 8))
    ((VARLEN)
     (let loop ((rem (buf.read-varuint)))
       (when (> rem 0)
         (let ((chunk (if (> rem default-buffer-size)
                        default-buffer-size
                        (:- rem :fixnum))))
           (buf.skip chunk)
           (loop (- rem chunk))))))
    ((FIXED32)
     (buf.skip 4))
    (else
     (raise-io-error protobuf "Unknown type tag" tag))))

(defreader-ext (skip-varint buf)
  (let lp ((n 0))
    (when (fx>= n 10)
      (raise-io-error BufferedReader-skip-varint "varint exceeds 10 bytes"))
    (let (byte (buf.read-u8))
      (when (eof-object? byte)
        (raise-premature-end-of-input BufferedReader-skip-varint))
      (when (and (fx= n 9) (fx> byte 1))
        (raise-io-error BufferedReader-skip-varint "varint exceeds 64 bits" byte))
      (unless (fx= (fxand byte #x80) 0)
        (lp (fx+ n 1))))))

;; packed encoding
(defreader-ext (read-packed buf read-e)
  (let* ((len (buf.read-varuint))
         (_ (check-protobuf-delim-size! BufferedReader-read-packed len))
         (delim (buf.delimit len)))
    (unwind-protect
      (using (delim :- BufferedReader)
        (let lp ((r []))
          (if (eof-object? (delim.peek-u8))
            (begin
              (check-protobuf-delim-exhausted! BufferedReader-read-packed delim)
              (reverse r))
            (lp (cons (read-e delim) r)))))
      (ignore-errors (buffer-detach! delim)))))

(defwriter-ext (write-packed buf xs write-e)
  (let ((tmpbuf (open-buffered-writer #f small-buffer-size))
        (done? #f))
    (let ((bytes
           (unwind-protect
             (begin
               (for-each (cut write-e tmpbuf <>) xs)
               (let ((out (get-memory-output-u8vector tmpbuf)))
                 (set! done? #t)
                 out))
             (unless done?
               (ignore-errors (Closer-close tmpbuf))))))
      (let* ((wr1 (buf.write-varuint (u8vector-length bytes)))
             (wr2 (buf.write bytes)))
        (fx+ wr1 wr2)))))

;; map encoding
(defreader-ext (read-key-value-pair buf read-key-e read-value-e (ktag #f) (vtag #f))
  (let* ((len (buf.read-varuint))
         (_ (check-protobuf-delim-size! BufferedReader-read-key-value-pair len))
         (depth (fx+ (%protobuf-depth) 1))
         (_ (when (fx> depth (max-protobuf-depth))
              (raise-io-error BufferedReader-read-key-value-pair "maximum protobuf nesting depth exceeded" depth)))
         (delim (buf.delimit len)))
    (parameterize ((%protobuf-depth depth))
      (unwind-protect
        (using (delim :- BufferedReader)
          (let lp ((key #f) (value #f))
            (if (eof-object? (delim.peek-u8))
              (begin
                (check-protobuf-delim-exhausted! BufferedReader-read-key-value-pair delim)
                (cons key value))
              (let ((values field tag) (delim.read-field))
                (case field
                  ((1)
                   (when (and ktag (not (eq? tag ktag)))
                     (raise-io-error BufferedReader-read-key-value-pair "unexpected wire type for map key" ktag tag))
                   (lp (read-key-e delim) value))
                  ((2)
                   (when (and vtag (not (eq? tag vtag)))
                     (raise-io-error BufferedReader-read-key-value-pair "unexpected wire type for map value" vtag tag))
                   (lp key (read-value-e delim)))
                  (else
                   (delim.skip-unknown tag)
                   (lp key value)))))))
        (ignore-errors (buffer-detach! delim))))))

(defwriter-ext (write-key-value-pair buf k v ktag write-key-e vtag write-value-e)
  (let* ((tmpbuf (open-buffered-writer #f small-buffer-size))
         (done? #f)
         (tmpbuf-write
          (using (tmpbuf :- BufferedWriter)
            (lambda (field tag val write-e)
              (tmpbuf.write-field field tag)
              (write-e tmpbuf val))))
         (data
          (unwind-protect
            (begin
              (tmpbuf-write 1 ktag k write-key-e)
              (tmpbuf-write 2 vtag v write-value-e)
              (let ((out (get-memory-output-u8vector tmpbuf)))
                (set! done? #t)
                out))
            (unless done?
              (ignore-errors (Closer-close tmpbuf))))))
    (let* ((wr1 (buf.write-varuint (u8vector-length data)))
           (wr2 (buf.write data)))
      (fx+ wr1 wr2))))

;; length delimited objects
(defwriter-ext (write-delimited-string buf (str : :string))
  (let* ((len (string-utf8-length str))
         (wr1 (buf.write-varuint len))
         (wr2 (buf.write-string-utf8 str)))
    (fx+ wr1 wr2)))

(defreader-ext (read-delimited-string buf)
  (utf8->string (buf.read-delimited-u8vector)))

(defwriter-ext (write-delimited-u8vector buf (bytes : :u8vector))
  (let* ((len (u8vector-length bytes))
         (wr1 (buf.write-varuint len))
         (wr2 (buf.write bytes)))
    (fx+ wr1 wr2)))

(defreader-ext (read-delimited-u8vector buf)
  (let* ((len (buf.read-varuint))
         (limit (max-protobuf-bytes)))
    (when (or (not (fixnum? len)) (fx< len 0) (> len limit))
      (raise-io-error BufferedReader-read-delimited-u8vector "delimited payload exceeds limit" len limit))
    (cond
     ((fx= len 0) '#u8())
     ((fx<= len 65536)
      (let ((bytes (make-u8vector len)))
        (buf.read bytes 0 len len)
        bytes))
     (else
      ;; Read large payloads in bounded chunks so a forged varint length on a
      ;; truncated stream raises PrematureEndOfInput without pre-allocating up to limit.
      (let loop ((rem len) (chunks []))
        (if (fx= rem 0)
          (let ((out (make-u8vector len)))
            (let copy ((cs (reverse! chunks)) (off 0))
              (if (null? cs)
                out
                (let* ((c (car cs))
                       (clen (u8vector-length c)))
                  (subu8vector-move! c 0 clen out off)
                  (copy (cdr cs) (fx+ off clen))))))
          (let* ((step (fxmin rem 65536))
                 (chunk (make-u8vector step)))
            (buf.read chunk 0 step step)
            (loop (fx- rem step) (cons chunk chunks)))))))))

(defwriter-ext (write-delimited buf obj (write-e : :procedure))
  (let ((tmp (open-buffered-writer #f small-buffer-size))
        (done? #f))
    (let ((bytes
           (unwind-protect
             (begin
               (write-e tmp obj)
               (let ((out (get-memory-output-u8vector tmp)))
                 (set! done? #t)
                 out))
             (unless done?
               (ignore-errors (Closer-close tmp))))))
      (let* ((wr1 (buf.write-varuint (u8vector-length bytes)))
             (wr2 (buf.write bytes)))
        (fx+ wr1 wr2)))))

(defreader-ext (read-delimited buf (read-e : :procedure))
  (let* ((size  (buf.read-varuint))
         (_ (check-protobuf-delim-size! BufferedReader-read-delimited size))
         (depth (fx+ (%protobuf-depth) 1))
         (_ (when (fx> depth (max-protobuf-depth))
              (raise-io-error BufferedReader-read-delimited "maximum protobuf nesting depth exceeded" depth)))
         (delim (buf.delimit size)))
    (parameterize ((%protobuf-depth depth))
      (unwind-protect
        (begin0 (read-e delim)
          (check-protobuf-delim-exhausted! BufferedReader-read-delimited delim))
        (ignore-errors (buffer-detach! delim))))))

;; booleans
(defreader-ext (read-boolean buf)
  (not (zero? (buf.read-varuint 64))))

(defwriter-ext (write-boolean buf x)
  (buf.write-u8 (if x 1 0)))

;; numbers
;; protobuf varints are 64-bit little-endian base-128 (up to 10 bytes).
(defreader-ext (read-varuint64 buf)
  (let lp ((shift 0) (r 0))
    (when (fx>= shift 70)
      (raise-io-error BufferedReader-read-varuint64 "varint exceeds 64 bits"))
    (let* ((bits (buf.read-u8!))
           (limb (fxand bits #x7f)))
      (when (and (fx= shift 63) (fx> limb 1))
        (raise-io-error BufferedReader-read-varuint64 "varint exceeds 64 bits" bits))
      (let ((r (bitwise-ior (arithmetic-shift limb shift) r)))
        (if (fxzero? (fxand bits #x80))
          r
          (lp (fx+ shift 7) r))))))

(defwriter-ext (write-varuint64 buf x)
  (when (or (< x 0) (>= x 2^64))
    (raise-bad-argument BufferedWriter-write-varuint64 "uint64 out of range" x))
  (if (fixnum? x)
    (let fxloop ((bits (:- x :fixnum)) (wr 0 :- :fixnum))
      => :fixnum
      (if (fx< bits 128)
        (fx+ (buf.write-u8 bits) wr)
        (begin
          (buf.write-u8 (fxior (fxand bits #x7f) #x80))
          (fxloop (fxarithmetic-shift-right bits 7) (fx+ wr 1)))))
    (let loop ((bits x) (wr 0 :- :fixnum))
      => :fixnum
      (if (< bits 128)
        (fx+ (buf.write-u8 bits) wr)
        (let* ((limb (bitwise-and bits #x7f))
               (obits (fxior limb #x80)))
          (buf.write-u8 obits)
          (loop (arithmetic-shift bits -7) (fx+ wr 1)))))))

(defreader-ext (read-varuint32 buf)
  (let ((r (buf.read-varuint64)))
    (when (>= r 2^32)
      (raise-io-error BufferedReader-read-varuint32 "uint32 varint exceeds 32 bits" r))
    r))

(defwriter-ext (write-varuint32 buf x)
  (when (or (< x 0) (>= x 2^32))
    (raise-bad-argument BufferedWriter-write-varuint32 "uint32 out of range" x))
  (buf.write-varuint64 x))

(defreader-ext (read-varint* buf)
  (let ((r (buf.read-varuint64)))
    (if (< r 2^63)
      r
      (- r 2^64))))

(defwriter-ext (write-varint* buf x)
  (when (or (< x (- 2^63)) (>= x 2^63))
    (raise-bad-argument BufferedWriter-write-varint* "int64 out of range" x))
  (let ((bits (if (< x 0)
                (+ 2^64 x)
                x)))
    (buf.write-varuint64 bits)))

(defreader-ext (read-varint32 buf)
  (let ((r (buf.read-varint*)))
    (when (or (< r (- 2^31)) (>= r 2^31))
      (raise-io-error BufferedReader-read-varint32 "int32 varint out of range" r))
    r))

(defwriter-ext (write-varint32 buf x)
  (when (or (< x (- 2^31)) (>= x 2^31))
    (raise-bad-argument BufferedWriter-write-varint32 "int32 out of range" x))
  ;; Per protobuf wire spec, negative int32 encodes as 10-byte sign-extended two's complement.
  (buf.write-varint* x))

(defreader-ext (read-varint-zigzag* buf)
  (let (y (buf.read-varuint64))
    (if (even? y)
      (quotient y 2)
      (- (quotient (1+ y) 2)))))

(defwriter-ext (write-varint-zigzag* buf x)
  (let (y (if (negative? x)
            (- (+ (* x 2) 1))
            (* x 2)))
    (buf.write-varuint64 y)))

(defreader-ext (read-varint-zigzag32 buf)
  (let ((y (buf.read-varuint32)))
    (if (even? y)
      (quotient y 2)
      (- (quotient (1+ y) 2)))))

(defwriter-ext (write-varint-zigzag32 buf x)
  (when (or (< x (- 2^31)) (>= x 2^31))
    (raise-bad-argument BufferedWriter-write-varint-zigzag32 "sint32 out of range" x))
  (let ((y (if (negative? x)
             (- (+ (* x 2) 1))
             (* x 2))))
    (buf.write-varuint64 y)))

(def (bio-read-fixed-uint buf n)
  (using (buf :- BufferedReader)
    (let loop ((i 0) (bits 0))
      (if (fx< i n)
        (let (byte (buf.read-u8))
          (when (eof-object? byte)
            (raise-premature-end-of-input bio-read-fixed-uint))
          (loop (fx+ i 1)
                (bitwise-ior bits (arithmetic-shift byte (fx* 8 i)))))
        bits))))

(def (bio-write-fixed-uint buf x n)
  (using (buf :- BufferedWriter)
    (let loop ((i 0 :- :fixnum) (bits x))
      => :fixnum
      (if (fx< i n)
        (begin
          (buf.write-u8 (bitwise-and bits #xff))
          (loop (fx+ i 1) (arithmetic-shift bits -8)))
        i))))

(defreader-ext (read-fixed32 buf)
  (bio-read-fixed-uint buf 4))

(defwriter-ext (write-fixed32 buf x)
  (bio-write-fixed-uint buf x 4))

(defreader-ext (read-sfixed32 buf)
  (let (x (bio-read-fixed-uint buf 4))
    (if (< x 2^31)
      x
      (- x 2^32))))

(defwriter-ext (write-sfixed32 buf x)
  (let (y (if (< x 0)
            (+ 2^32 x)
            x))
    (bio-write-fixed-uint buf y 4)))

(defreader-ext (read-fixed64 buf)
  (bio-read-fixed-uint buf 8))

(defwriter-ext (write-fixed64 buf x)
  (bio-write-fixed-uint buf x 8))

(defreader-ext (read-sfixed64 buf)
  (let (x (bio-read-fixed-uint buf 8))
    (if (< x 2^63)
      x
      (- x 2^64))))

(defwriter-ext (write-sfixed64 buf x)
  (let (y (if (< x 0)
            (+ 2^64 x)
            x))
    (bio-write-fixed-uint buf y 8)))

;; Delegate float/double directly to zero-UB BIO primitives (exact need + zero alloc).
(defreader-ext (read-float buf)
  (buf.read-f32))

(defwriter-ext (write-float buf x)
  (buf.write-f32 x))

(defreader-ext (read-double buf)
  (buf.read-f64))

(defwriter-ext (write-double buf x)
  (buf.write-f64 x))

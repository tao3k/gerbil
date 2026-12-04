;;; -*- Gerbil -*-
;;; (C) vyzo
;;; UUID utilities — RFC 9562

(import :std/crypto/digest
        :std/crypto/random
        :std/error
        :std/number/misc
        :std/sync/atomic)

(export UUID uuid-length UUID::t make-UUID uuid
        UUID? uuid-hash
        uuid->u8vector u8vector->uuid uuid->string string->uuid
        uuid-nil uuid-max
        uuid-namespace-dns uuid-namespace-url uuid-namespace-oid uuid-namespace-x500
        uuid-version
        uuid-v5 uuid-v5-sha256
        uuid-v6 uuid-v6-timestamp
        uuid-v7 uuid-v7-timestamp
        uuid-v8
        random-uuid)

(def uuid-length 16)

(defstruct UUID
  ((bytes :  :u8vector)
   (str   :? :string := #f))
  final: #t equal: (bytes) constructor: :init!)

(defmethod {:init! UUID}
  (lambda (self
           (bytes :~ (lambda (v) (and (u8vector? v) (##fx= (u8vector-length v) uuid-length)))
                  :  :u8vector))
    (set! self.bytes bytes)))

(def (uuid x) => UUID
  (cond
   ((UUID? x)     x)
   ((u8vector? x) (u8vector->uuid x))
   ((string? x)   (string->uuid x))
   (else (raise-bad-argument uuid "uuid, uuid string, or u8vector of length 16" x))))

(def (uuid-hash (u : UUID)) => :fixnum
  (equal?-hash (UUID-bytes u)))

;;; Nil UUID — all zeros (RFC 9562 §5.9)
(def uuid-nil ;; "00000000-0000-0000-0000-000000000000"
  (UUID (make-u8vector uuid-length 0)))

;;; Max UUID — all ones (RFC 9562 §5.10)
(def uuid-max ;; "ffffffff-ffff-ffff-ffff-ffffffffffff"
  (UUID (make-u8vector uuid-length #xFF)))

;;; Standard namespaces (RFC 9562 Appendix C) — differ only in byte 3
(def uuid-namespace-dns
  (UUID (u8vector #x6b #xa7 #xb8 #x10 #x9d #xad #x11 #xd1
                  #x80 #xb4 #x00 #xc0 #x4f #xd4 #x30 #xc8)))
(def uuid-namespace-url
  (UUID (u8vector #x6b #xa7 #xb8 #x11 #x9d #xad #x11 #xd1
                  #x80 #xb4 #x00 #xc0 #x4f #xd4 #x30 #xc8)))
(def uuid-namespace-oid
  (UUID (u8vector #x6b #xa7 #xb8 #x12 #x9d #xad #x11 #xd1
                  #x80 #xb4 #x00 #xc0 #x4f #xd4 #x30 #xc8)))
(def uuid-namespace-x500
  (UUID (u8vector #x6b #xa7 #xb8 #x14 #x9d #xad #x11 #xd1
                  #x80 #xb4 #x00 #xc0 #x4f #xd4 #x30 #xc8)))

;;; Version field: high nibble of byte 6 (bits 48–51)
(def (uuid-version (u : UUID)) => :fixnum
  (fxarithmetic-shift-right (fxand (##u8vector-ref (UUID-bytes u) 6) #xF0) 4))

;;; UUIDv4: random (RFC 9562 §5.4)
(def (random-uuid) => UUID
  (let (bytes (make-u8vector uuid-length))
    (random-bytes! bytes)
    (##u8vector-set! bytes 6 (fxior (fxand (##u8vector-ref bytes 6) #x0F) #x40))
    (##u8vector-set! bytes 8 (fxior (fxand (##u8vector-ref bytes 8) #x3F) #x80))
    (UUID bytes)))

(def (uuid-name->u8vector name) => :u8vector
  (cond
   ((u8vector? name) name)
   ((string? name)   (string->utf8 name))
   (else (raise-bad-argument uuid-name->u8vector "u8vector or string name" name))))

;;; UUIDv5: SHA-1-based name UUID (RFC 9562 §5.5)
(def (uuid-v5 namespace name) => UUID
  (let* ((ns    (UUID-bytes (uuid namespace)))
         (nb    (uuid-name->u8vector name))
         (bytes (subu8vector (sha1 (u8vector-append ns nb)) 0 uuid-length)))
    (##u8vector-set! bytes 6 (fxior #x50 (fxand (##u8vector-ref bytes 6) #x0F)))
    (##u8vector-set! bytes 8 (fxior #x80 (fxand (##u8vector-ref bytes 8) #x3F)))
    (UUID bytes)))

;;; UUIDv5-SHA256: SHA-256-based name UUID, encoded as UUIDv8 (private convention).
;;; Same algorithm as UUIDv5 with SHA-256 substituted for SHA-1; first 16 bytes used.
;;; Not standardized, but the most natural extension and independently re-derived in
;;; several Rust/Go ecosystems.
(def (uuid-v5-sha256 namespace name) => UUID
  (let* ((ns    (UUID-bytes (uuid namespace)))
         (nb    (uuid-name->u8vector name))
         (bytes (subu8vector (sha256 (u8vector-append ns nb)) 0 uuid-length)))
    (##u8vector-set! bytes 6 (fxior #x80 (fxand (##u8vector-ref bytes 6) #x0F)))
    (##u8vector-set! bytes 8 (fxior #x80 (fxand (##u8vector-ref bytes 8) #x3F)))
    (UUID bytes)))

;;; UUIDv6: reordered Gregorian time UUID (RFC 9562 §5.6)
;;; timestamp-100ns: 100-nanosecond intervals since Unix epoch
(def gregorian-epoch-offset 122192928000000000) ; 100-ns from 1582-10-15 to 1970-01-01

(def +uuid-v6-max-greg+ (- (arithmetic-shift 1 60) 1))
(def +uuid-v7-max-ms+   (- (arithmetic-shift 1 48) 1))

(def (current-time-100ns) => :integer
  (:- (truncate (* (inexact->exact (##current-time-point)) 10000000)) :integer))

(def (uuid-v6 (timestamp-100ns (current-time-100ns))) => UUID
  (unless (and (exact? timestamp-100ns) (integer? timestamp-100ns) (>= timestamp-100ns 0)
               (<= (+ timestamp-100ns gregorian-epoch-offset) +uuid-v6-max-greg+))
    (raise-bad-argument uuid-v6 "in-range non-negative exact integer (100-ns intervals)" timestamp-100ns))
  (let* ((greg   (+ timestamp-100ns gregorian-epoch-offset))
         (hi-mid (arithmetic-shift greg -12))
         (lo     (bitwise-and greg #xFFF))
         (bytes  (make-u8vector uuid-length)))
    (random-bytes! bytes)
    (if (fixnum? hi-mid)
      (begin
        (##u8vector-set! bytes 0 (fxand (fxarithmetic-shift-right hi-mid 40) #xFF))
        (##u8vector-set! bytes 1 (fxand (fxarithmetic-shift-right hi-mid 32) #xFF))
        (##u8vector-set! bytes 2 (fxand (fxarithmetic-shift-right hi-mid 24) #xFF))
        (##u8vector-set! bytes 3 (fxand (fxarithmetic-shift-right hi-mid 16) #xFF))
        (##u8vector-set! bytes 4 (fxand (fxarithmetic-shift-right hi-mid  8) #xFF))
        (##u8vector-set! bytes 5 (fxand hi-mid #xFF)))
      (begin
        (##u8vector-set! bytes 0 (bitwise-and (arithmetic-shift hi-mid -40) #xFF))
        (##u8vector-set! bytes 1 (bitwise-and (arithmetic-shift hi-mid -32) #xFF))
        (##u8vector-set! bytes 2 (bitwise-and (arithmetic-shift hi-mid -24) #xFF))
        (##u8vector-set! bytes 3 (bitwise-and (arithmetic-shift hi-mid -16) #xFF))
        (##u8vector-set! bytes 4 (bitwise-and (arithmetic-shift hi-mid  -8) #xFF))
        (##u8vector-set! bytes 5 (bitwise-and hi-mid #xFF))))
    (##u8vector-set! bytes 6 (fxior #x60 (fxarithmetic-shift-right lo 8)))
    (##u8vector-set! bytes 7 (fxand lo #xFF))
    (##u8vector-set! bytes 8 (fxior #x80 (fxand (##u8vector-ref bytes 8) #x3F)))
    (UUID bytes)))

;;; Extract Gregorian 100-ns timestamp from a UUIDv6
(def (uuid-v6-timestamp (u : UUID)) => :integer
  (let* ((b      (UUID-bytes u))
         (hi-mid (+ (arithmetic-shift (##u8vector-ref b 0) 40)
                    (arithmetic-shift (##u8vector-ref b 1) 32)
                    (arithmetic-shift (##u8vector-ref b 2) 24)
                    (arithmetic-shift (##u8vector-ref b 3) 16)
                    (arithmetic-shift (##u8vector-ref b 4)  8)
                    (##u8vector-ref b 5)))
         (lo     (fx+ (fxarithmetic-shift-left (fxand (##u8vector-ref b 6) #x0F) 8)
                      (##u8vector-ref b 7))))
    (+ (arithmetic-shift hi-mid 12) lo)))

;;; UUIDv7: Unix epoch ms UUID (RFC 9562 §5.7)
;;; timestamp-ms: milliseconds since Unix epoch
(def (current-time-ms) => :integer
  (integer-part (* (##current-time-point) 1000)))

(def (uuid-v7 (timestamp-ms : :integer := (current-time-ms))) => UUID
  (unless (and (exact? timestamp-ms) (integer? timestamp-ms)
               (>= timestamp-ms 0) (<= timestamp-ms +uuid-v7-max-ms+))
    (raise-bad-argument uuid-v7 "in-range 48-bit non-negative exact integer (milliseconds)" timestamp-ms))
  (let (bytes (make-u8vector uuid-length))
    (random-bytes! bytes)
    (if (fixnum? timestamp-ms)
      (begin
        (##u8vector-set! bytes 0 (fxand (fxarithmetic-shift-right timestamp-ms 40) #xFF))
        (##u8vector-set! bytes 1 (fxand (fxarithmetic-shift-right timestamp-ms 32) #xFF))
        (##u8vector-set! bytes 2 (fxand (fxarithmetic-shift-right timestamp-ms 24) #xFF))
        (##u8vector-set! bytes 3 (fxand (fxarithmetic-shift-right timestamp-ms 16) #xFF))
        (##u8vector-set! bytes 4 (fxand (fxarithmetic-shift-right timestamp-ms  8) #xFF))
        (##u8vector-set! bytes 5 (fxand timestamp-ms #xFF)))
      (begin
        (##u8vector-set! bytes 0 (bitwise-and (arithmetic-shift timestamp-ms -40) #xFF))
        (##u8vector-set! bytes 1 (bitwise-and (arithmetic-shift timestamp-ms -32) #xFF))
        (##u8vector-set! bytes 2 (bitwise-and (arithmetic-shift timestamp-ms -24) #xFF))
        (##u8vector-set! bytes 3 (bitwise-and (arithmetic-shift timestamp-ms -16) #xFF))
        (##u8vector-set! bytes 4 (bitwise-and (arithmetic-shift timestamp-ms  -8) #xFF))
        (##u8vector-set! bytes 5 (bitwise-and timestamp-ms #xFF))))
    (##u8vector-set! bytes 6 (fxior #x70 (fxand (##u8vector-ref bytes 6) #x0F)))
    (##u8vector-set! bytes 8 (fxior #x80 (fxand (##u8vector-ref bytes 8) #x3F)))
    (UUID bytes)))

;;; Extract Unix millisecond timestamp from a UUIDv7
(def (uuid-v7-timestamp (u : UUID)) => :integer
  (let (b (UUID-bytes u))
    (+ (arithmetic-shift (##u8vector-ref b 0) 40)
       (arithmetic-shift (##u8vector-ref b 1) 32)
       (arithmetic-shift (##u8vector-ref b 2) 24)
       (arithmetic-shift (##u8vector-ref b 3) 16)
       (arithmetic-shift (##u8vector-ref b 4)  8)
       (##u8vector-ref b 5))))

;;; UUIDv8: custom UUID (RFC 9562 §5.8)
;;; Caller provides 16 bytes of application data; version and variant bits are overwritten.
(def (uuid-v8 (bytes : :u8vector)) => UUID
  (unless (##fx= (u8vector-length bytes) uuid-length)
    (raise-bad-argument uuid-v8 "u8vector of UUID length" bytes))
  (let (b (u8vector-copy bytes))
    (##u8vector-set! b 6 (fxior #x80 (fxand (##u8vector-ref b 6) #x0F)))
    (##u8vector-set! b 8 (fxior #x80 (fxand (##u8vector-ref b 8) #x3F)))
    (UUID b)))

;;; ---- internal helpers ----

(def +uuid-hex-digits+ "0123456789abcdef")

(def +uuid-byte-offsets+
  '#u8(0 2 4 6 9 11 14 16 19 21 24 26 28 30 32 34))

(def +uuid-hex-nibble+
  (let ((tbl (make-u8vector 128 #xff)))
    (let lp ((i 0))
      (when (fx< i 10)
        (##u8vector-set! tbl (fx+ 48 i) i)
        (lp (fx+ i 1))))
    (let lp ((i 0))
      (when (fx< i 6)
        (##u8vector-set! tbl (fx+ 65 i) (fx+ 10 i))
        (##u8vector-set! tbl (fx+ 97 i) (fx+ 10 i))
        (lp (fx+ i 1))))
    tbl))

(def (u8vector->uuid (u8v : :u8vector)) => UUID
  (unless (##fx= (u8vector-length u8v) uuid-length)
    (raise-bad-argument u8vector->uuid "u8vector of UUID length" u8v))
  (UUID (u8vector-copy u8v)))

(def (uuid->u8vector (u : UUID)) => :u8vector
  (u8vector-copy (UUID-bytes u)))

(def (string->uuid (str : :string)) => UUID
  (unless (and (fx= (string-length str) 36)
               (eq? (##string-ref str 8) #\-)
               (eq? (##string-ref str 13) #\-)
               (eq? (##string-ref str 18) #\-)
               (eq? (##string-ref str 23) #\-))
    (raise-bad-argument string->uuid "uuid string" str))
  (let ((bytes (make-u8vector uuid-length))
        (offs +uuid-byte-offsets+)
        (nib +uuid-hex-nibble+))
    (let loop ((bi 0 :- :fixnum))
      (if (fx< bi 16)
        (let* ((off (##u8vector-ref offs bi))
               (c0  (##char->integer (##string-ref str off)))
               (c1  (##char->integer (##string-ref str (fx+ off 1)))))
          (if (and (fx< c0 128) (fx< c1 128))
            (let ((n0 (##u8vector-ref nib c0))
                  (n1 (##u8vector-ref nib c1)))
              (if (fx= (fxand (fxior n0 n1) #xf0) 0)
                (begin
                  (##u8vector-set! bytes bi (fxior (fxarithmetic-shift-left n0 4) n1))
                  (loop (fx+ bi 1)))
                (raise-bad-argument string->uuid "uuid string" str)))
            (raise-bad-argument string->uuid "uuid string" str)))
        (UUID bytes)))))

(def (uuid->string (u : UUID)) => :string
  (let ((cached (struct-atomic-ref UUID u str acquire)))
    (if cached
      cached
      (let ((bytes (UUID-bytes u))
            (out   (make-string 36))
            (offs  +uuid-byte-offsets+)
            (hex   +uuid-hex-digits+))
        (##string-set! out 8 #\-)
        (##string-set! out 13 #\-)
        (##string-set! out 18 #\-)
        (##string-set! out 23 #\-)
        (let loop ((bi 0 :- :fixnum))
          (when (fx< bi 16)
            (let ((b   (##u8vector-ref bytes bi))
                  (off (##u8vector-ref offs bi)))
              (##string-set! out off (##string-ref hex (fxarithmetic-shift-right b 4)))
              (##string-set! out (fx+ off 1) (##string-ref hex (fxand b #x0f)))
              (loop (fx+ bi 1)))))
        ;; struct-atomic-cas! returns the previous slot value (#f on win,
        ;; or the winning canonical string published by a racing thread).
        (or (struct-atomic-cas! UUID u str #f out acquire-release)
            out)))))

;;; -*- Gerbil -*-
;;; © vyzo
;;; inet address utilities
(import :std/error
        :std/text/pregexp
        ./types)
(export #t)

(def ip4-address-rx
  (pregexp "^(\\d{1,3})\\.(\\d{1,3})\\.(\\d{1,3})\\.(\\d{1,3})$"))
(def dns-host-rx
  (pregexp "^[a-zA-Z0-9]([a-zA-Z0-9-]*[a-zA-Z0-9])?(\\.[a-zA-Z0-9]([a-zA-Z0-9-]*[a-zA-Z0-9])?)*$"))

(def (ascii-alnum-code? (c :- :fixnum))
  => :boolean
  (or (and (fx>= c 97) (fx<= c 122))   ; a-z
      (and (fx>= c 65) (fx<= c 90))    ; A-Z
      (and (fx>= c 48) (fx<= c 57))))  ; 0-9

;; Exact zero-regex predicate matching `ip4-address-rx`: 4 dot-separated 1..3-digit ASCII numbers.
(def (ip4-address-dotted-quad? (str : :string))
  => :boolean
  (let ((len (string-length str)))
    (and (fx>= len 7)
         (fx<= len 15)
         (let loop ((i 0 :- :fixnum) (dots 0 :- :fixnum) (digits 0 :- :fixnum))
           (if (fx< i len)
             (let ((c (##char->integer (##string-ref str i))))
               (cond
                ((and (fx>= c 48) (fx<= c 57))
                 (let ((d (fx+ digits 1)))
                   (and (fx<= d 3)
                        (loop (fx+ i 1) dots d))))
                ((fx= c 46) ; #\.
                 (and (fx> digits 0)
                      (fx< dots 3)
                      (loop (fx+ i 1) (fx+ dots 1) 0)))
                (else #f)))
             (and (fx= dots 3) (fx> digits 0)))))))

;; Exact zero-regex predicate matching `dns-host-rx`.
(def (dns-host-string? (str : :string))
  => :boolean
  (let ((len (string-length str)))
    (and (fx> len 0)
         (let label ((i 0 :- :fixnum))
           (and (fx< i len)
                (ascii-alnum-code? (##char->integer (##string-ref str i)))
                (let inner ((j (fx+ i 1) :- :fixnum) (last-hyphen? #f :- :boolean))
                  (if (fx< j len)
                    (let ((c (##char->integer (##string-ref str j))))
                      (cond
                       ((ascii-alnum-code? c)
                        (inner (fx+ j 1) #f))
                       ((fx= c 45) ; #\-
                        (inner (fx+ j 1) #t))
                       ((fx= c 46) ; #\.
                        (and (not last-hyphen?)
                             (label (fx+ j 1))))
                       (else #f)))
                    (not last-hyphen?))))))))

(def (parse-port-substring (str : :string) (start : :fixnum) (end : :fixnum))
  (let ((n (fx- end start)))
    (if (and (fx> n 0) (fx<= n 5))
      (let loop ((i start :- :fixnum) (acc 0 :- :fixnum))
        (if (fx< i end)
          (let ((d (fx- (##char->integer (##string-ref str i)) 48)))
            (if (and (fx>= d 0) (fx<= d 9))
              (loop (fx+ i 1) (fx+ (fx* acc 10) d))
              (string->number (substring str start end))))
          acc))
      (string->number (substring str start end)))))

(def (string->ip4-address (addr : :string))
  => IP4Address
  (IP4Address (parse-ip4-address addr)))

(def (parse-ip4-address (str : :string))
  => :u8vector
  (let ((len (string-length str)))
    (unless (and (fx>= len 7) (fx<= len 15))
      (raise-bad-argument string->ip4-address "ip4 address string" str))
    (let ((out (make-u8vector 4)))
      (let loop ((i 0 :- :fixnum) (octet 0 :- :fixnum) (val 0 :- :fixnum) (digits 0 :- :fixnum) (overflow? #f :- :boolean))
        (if (fx< i len)
          (let ((c (##char->integer (##string-ref str i))))
            (cond
             ((and (fx>= c 48) (fx<= c 57))
              (let ((d (fx+ digits 1)))
                (if (fx<= d 3)
                  (loop (fx+ i 1) octet (fx+ (fx* val 10) (fx- c 48)) d overflow?)
                  (raise-bad-argument string->ip4-address "ip4 address string" str))))
             ((fx= c 46) ; #\.
              (if (and (fx> digits 0) (fx< octet 3))
                (if (fx< val 256)
                  (begin
                    (##u8vector-set! out octet val)
                    (loop (fx+ i 1) (fx+ octet 1) 0 0 overflow?))
                  (loop (fx+ i 1) (fx+ octet 1) 0 0 #t))
                (raise-bad-argument string->ip4-address "ip4 address string" str)))
             (else
              (raise-bad-argument string->ip4-address "ip4 address string" str))))
          (cond
           ((not (and (fx= octet 3) (fx> digits 0)))
            (raise-bad-argument string->ip4-address "ip4 address string" str))
           ((or overflow? (fx>= val 256))
            (raise-bad-argument string->ip4-address "not an 4 octet string" str))
           (else
            (##u8vector-set! out 3 val)
            out)))))))

(def (string->ip6-address (addr : :string))
  => IP6Address
  (IP6Address (parse-ip6-address addr)))

;; see RFC4291
(def (parse-ip6-address (str : :string))
  => :u8vector
  (def result (make-u8vector 16 0))

  (defrule (fail! ctx what irritant ...)
    (raise-bad-argument ctx (string-append "ip6 address string: " what) str irritant ...))

  (def (parse-trailing rest leading)
    (let loop ((rest rest) (byte 0) (octets 0) (bytes []) (have-colon? #t))
      (def (consume rest octet-expr)
        (let (octet octet-expr)
          (case octets
            ((0 2)
             (loop rest octet (fx+ octets 1) bytes #f))
            ((1 3)
             (loop rest 0 (fx+ octets 1)
                   (cons (fxior octet (fxarithmetic-shift-left byte 4))
                         bytes)
                   #f))
            (else
             (fail! string->ip6-address "too many bits in octet")))))

      (def (finish!)
        (let (bytes (if (fx= (fxand octets 1) 1) (cons byte bytes) bytes))
          (let fini ((rest bytes) (i 15))
            (match rest
              ([byte . rest]
               (u8vector-set! result i byte)
               (fini rest (fx- i 1)))
              (else result)))))

      (let (len (length bytes))
        (if (fx< len (fx- 16 leading))
          (match rest
            ([hd . rest]
             (case hd
               ((#\:)
                (if have-colon?
                  (fail! string->ip6-address "too many colons")
                  (case octets
                    ((1 2)
                     (loop rest 0 0 (cons* byte 0 bytes) #t))
                    ((3)
                     (let* ((byte+1 (car bytes))
                            (byte+0 (fxarithmetic-shift-right byte+1 4))
                            (byte+1 (fxior (fxarithmetic-shift-left (fxand byte+1 #x0f) 4)
                                           byte)))
                       (loop rest 0 0 (cons* byte+1 byte+0 (cdr bytes)) #t)))
                    ((4)
                     (loop rest 0 0 bytes #t))
                    (else
                     (BUG string->ip6-address "unexpected number of octets" octets)))))
               ((#\0 #\1 #\2 #\3 #\4 #\5 #\6 #\7 #\8 #\9)
                (consume rest (fx- (char->integer hd) 48)))
               ((#\A #\B #\C #\D #\E #\F)
                (consume rest (fx+ 10 (fx- (char->integer hd) 65))))
               ((#\a #\b #\c #\d #\e #\f)
                (consume rest (fx+ 10 (fx- (char->integer hd) 97))))
               (else
                (fail! string->ip6-address "bad character" hd))))
            (else
             (finish!)))
          (match rest
            ([] (finish!))
            (else
             (fail! string->ip6-address "too many octets")))))))

  (def (parse-leading rest)
    (let loop ((rest rest) (i 0) (byte 0) (octets 0) (have-colon? #f))
      (def (consume rest octet-expr)
        (let (octet octet-expr)
          (case octets
            ((0 2)
             (loop rest i octet (fx+ octets 1) #f))
            ((1)
             (let (byte (fxior octet (fxarithmetic-shift-left byte 4)))
               (u8vector-set! result (fx+ i 1) byte)
               (loop rest i 0 (fx+ octets 1) #f)))
            ((3)
             (let (byte (fxior octet (fxarithmetic-shift-left byte 4)))
               (u8vector-set! result i (u8vector-ref result (fx+ i 1)))
               (u8vector-set! result (fx+ i 1) byte)
               (loop rest (fx+ i 2) 0 (fx+ octets 1) #f)))
            (else
             (fail! string->ip6-address "too many bits in octet")))))

      (def (finish!)
        (case octets
          ((0 2 4)
           (void))
          ((1)
           (u8vector-set! result (fx+ i 1) byte))
          ((3)
           (u8vector-set! result i (u8vector-ref result (fx+ i 1)))
           (u8vector-set! result (fx+ i 1) byte))
          (else
           (BUG string->ip6-address "too many octets" octets str))))

      (if (fx< i 16)
        (match rest
          ([hd . rest]
           (case hd
             ((#\:)
              (cond
               (have-colon?
                (parse-trailing rest i))
               ((fx= 0 i octets)
                (match rest
                  (['#\: . rest]
                   (parse-trailing rest 0))
                  (else
                   (fail! string->ip6-address "bad starting colon"))))
               (else
                (case octets
                  ((1)
                   (u8vector-set! result (fx+ i 1) byte)
                   (loop rest (fx+ i 2) 0 0 #t))
                  ((2)
                   (loop rest (fx+ i 2) 0 0 #t))
                  ((3)
                   (let* ((byte+1 (u8vector-ref result (fx+ i 1)))
                          (byte+0 (fxarithmetic-shift-right byte+1 4))
                          (byte+1 (fxior (fxarithmetic-shift-left (fxand byte+1 #x0f) 4)
                                         byte)))
                     (u8vector-set! result i byte+0)
                     (u8vector-set! result (fx+ i 1) byte+1)
                     (loop rest (fx+ i 2) 0 0 #t)))
                  ((4)
                   (loop rest i 0 0 #t))
                  (else
                   (BUG ip6->string "unexpected number of octets" octets str hd))))))
             ((#\0 #\1 #\2 #\3 #\4 #\5 #\6 #\7 #\8 #\9)
              (consume rest (fx- (char->integer hd) 48)))
             ((#\A #\B #\C #\D #\E #\F)
              (consume rest (fx+ 10 (fx- (char->integer hd) 65))))
             ((#\a #\b #\c #\d #\e #\f)
              (consume rest (fx+ 10 (fx- (char->integer hd) 97))))
             (else
              (fail! string->ip6-address "bad character" hd))))
          (else
           (finish!)
           result))
        (match rest
          ([]
           (finish!)
           result)
          (else
           (fail! string->ip6-address "too many octets"))))))

  (parse-leading (string->list str)))

(def (string->inet4-address (addr : :string))
  => InetAddress
  (cond
   ((string-rindex addr #\:)
    => (lambda (x)
         (let* ((host (substring addr 0 x))
                (port (parse-port-substring addr (fx1+ x) (string-length addr))))
           (cond
            ((not (inet-port? port))
             (raise-bad-argument string->inet-address "bad port" addr port))
            (else
             (let (host (string->ip4-address host))
               (InetAddress host port)))))))
   (else
    (raise-bad-argument string->inet-address "missing port designator" addr))))

(def (string->inet6-address (addr : :string))
  => InetAddress
  (cond
   ((string-rindex addr #\:)
    => (lambda (x)
         (let* ((host (substring addr 0 x))
                (port (parse-port-substring addr (fx1+ x) (string-length addr))))
           (cond
            ((not (inet-port? port))
             (raise-bad-argument string->inet-address "bad port" addr port))
            (else
             (let (host (string->ip6-address host))
               (InetAddress host port)))))))
   (else
    (raise-bad-argument string->inet-address "missing port designator" addr))))

(def (string->dns-address (addr : :string))
  => DNSAddress
  (cond
   ((string-rindex addr #\:)
    => (lambda (x)
         (let* ((host (substring addr 0 x))
                (port (parse-port-substring addr (fx1+ x) (string-length addr))))
           (cond
            ((not (inet-port? port))
             (raise-bad-argument string->inet-address "bad port" addr port))
            ((dns-host-string? host)
             (DNSAddress host port))
            (else
             (raise-bad-argument string->inet-address "bad host" addr host))))))
   (else
    (raise-bad-argument string->inet-address "missing port designator" addr))))

;; canonical address format:
;; domain:<address-string>
(def domain-table
  (let ((ht (make-hash-table-string)))
    (hash-put! ht "ip4"   __string->ip4-address)
    (hash-put! ht "ip6"   __string->ip6-address)
    (hash-put! ht "inet4" __string->inet4-address)
    (hash-put! ht "inet6" __string->inet6-address)
    (hash-put! ht "dns"   __string->dns-address)
    (hash-put! ht "unix"  make-UnixAddress)
    ht))

(def (string->address (addr : :string))
  => Address
  (: (cond
      ((string-index addr #\:)
       => (lambda (x)
            (let* ((domain (substring addr 0 x))
                   (body (substring addr (fx1+ x) (string-length addr))))
              (cond
               ((hash-get domain-table domain)
                => (cut <> body))
               (else
                (raise-bad-argument string->address "unknown domain" addr))))))
      (else
       (raise-bad-argument string->address "not a canonical address" addr)))
     Address))

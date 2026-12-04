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
    (and (fx> n 0) (fx<= n 5)
         (let loop ((i start :- :fixnum) (acc 0 :- :fixnum))
           (if (fx< i end)
             (let ((d (fx- (##char->integer (##string-ref str i)) 48)))
               (and (fx>= d 0) (fx<= d 9)
                    (loop (fx+ i 1) (fx+ (fx* acc 10) d))))
             acc)))))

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
              ;; Reject ambiguous octal-style leading zeros (e.g. "01.2.3.4", "00.0.0.0").
              (when (and (fx> digits 0) (fx= val 0))
                (raise-bad-argument string->ip4-address "ip4 address leading zero octet" str))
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
  (defrule (fail! ctx what irritant ...)
    (raise-bad-argument ctx (string-append "ip6 address string: " what) str irritant ...))

  (def (hex-digit c)
    (let ((code (char->integer c)))
      (cond
       ((and (fx>= code 48) (fx<= code 57)) (fx- code 48))
       ((and (fx>= code 65) (fx<= code 70)) (fx- code 55))
       ((and (fx>= code 97) (fx<= code 102)) (fx- code 87))
       (else #f))))

  (let* ((len (string-length str))
         (result (make-u8vector 16 0)))
    (when (fx= len 0)
      (fail! string->ip6-address "empty address"))
    ;; Handle optional leading "::"
    (let* ((start-pos
            (if (char=? (string-ref str 0) #\:)
              (if (and (fx>= len 2) (char=? (string-ref str 1) #\:))
                2
                (fail! string->ip6-address "bad starting colon"))
              0))
           (init-compress (if (fx= start-pos 2) 0 #f)))
      (if (fx= start-pos len)
        result ;; "::"
        (let loop ((i start-pos)
                   (groups (make-vector 8 0))
                   (ngroups 0)
                   (compress-at init-compress))
          (cond
           ((fx= i len)
            (if compress-at
              (if (fx>= ngroups 8)
                (fail! string->ip6-address "too many octets")
                (let ((tail-count (fx- ngroups compress-at)))
                  (let lp1 ((k 0))
                    (when (fx< k compress-at)
                      (let ((g (vector-ref groups k))
                            (o (fxarithmetic-shift-left k 1)))
                        (u8vector-set! result o (fxarithmetic-shift-right g 8))
                        (u8vector-set! result (fx+ o 1) (fxand g #xff)))
                      (lp1 (fx+ k 1))))
                  (let ((tail-base (fx- 8 tail-count)))
                    (let lp2 ((k 0))
                      (when (fx< k tail-count)
                        (let ((g (vector-ref groups (fx+ compress-at k)))
                              (o (fxarithmetic-shift-left (fx+ tail-base k) 1)))
                          (u8vector-set! result o (fxarithmetic-shift-right g 8))
                          (u8vector-set! result (fx+ o 1) (fxand g #xff)))
                        (lp2 (fx+ k 1)))))
                  result))
              (if (fx= ngroups 8)
                (begin
                  (let lp ((k 0))
                    (when (fx< k 8)
                      (let ((g (vector-ref groups k))
                            (o (fxarithmetic-shift-left k 1)))
                        (u8vector-set! result o (fxarithmetic-shift-right g 8))
                        (u8vector-set! result (fx+ o 1) (fxand g #xff)))
                      (lp (fx+ k 1))))
                  result)
                (fail! string->ip6-address "too few octets"))))
           ((char=? (string-ref str i) #\:)
            ;; Immediately follows a single ':' delimiter -> "::"
            (fail! string->ip6-address "too many colons"))
           ((fx>= ngroups 8)
            (fail! string->ip6-address "too many octets"))
           (else
            ;; Parse 1..4 hex digits for one 16-bit hextet
            (let dloop ((j i) (val 0) (digits 0))
              (if (fx< j len)
                (let* ((c (string-ref str j))
                       (d (hex-digit c)))
                  (cond
                   (d
                    (if (fx>= digits 4)
                      (fail! string->ip6-address "too many bits in octet")
                      (dloop (fx+ j 1) (fxior (fxarithmetic-shift-left val 4) d) (fx+ digits 1))))
                   ((char=? c #\:)
                    (when (fx= digits 0)
                      (fail! string->ip6-address "empty group"))
                    (vector-set! groups ngroups val)
                    (let ((next-ng (fx+ ngroups 1))
                          (after (fx+ j 1)))
                      (cond
                       ((fx= after len)
                        (fail! string->ip6-address "bad trailing colon"))
                       ((char=? (string-ref str after) #\:)
                        (when compress-at
                          (fail! string->ip6-address "too many colons"))
                        (let ((after2 (fx+ after 1)))
                          (when (and (fx< after2 len) (char=? (string-ref str after2) #\:))
                            (fail! string->ip6-address "too many colons"))
                          (loop after2 groups next-ng next-ng)))
                       (else
                        (loop after groups next-ng compress-at)))))
                   ((and (char=? c #\.) (fx<= ngroups 6))
                    ;; Embedded dotted-quad IPv4 suffix (RFC 4291 section 2.2.3)
                    (let ((v4 (parse-ip4-address (substring str i len))))
                      (vector-set! groups ngroups
                                   (fxior (fxarithmetic-shift-left (u8vector-ref v4 0) 8)
                                          (u8vector-ref v4 1)))
                      (vector-set! groups (fx+ ngroups 1)
                                   (fxior (fxarithmetic-shift-left (u8vector-ref v4 2) 8)
                                          (u8vector-ref v4 3)))
                      (loop len groups (fx+ ngroups 2) compress-at)))
                   (else
                    (fail! string->ip6-address "bad character" c))))
                (begin
                  (when (fx= digits 0)
                    (fail! string->ip6-address "empty group"))
                  (vector-set! groups ngroups val)
                  (loop len groups (fx+ ngroups 1) compress-at)))))))))))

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

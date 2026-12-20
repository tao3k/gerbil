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

(def (string->ip4-address (addr : :string))
  => IP4Address
  (IP4Address (parse-ip4-address addr)))

(def (parse-ip4-address (str : :string))
  => :u8vector
  (match (pregexp-match ip4-address-rx str)
    ([_ . octets]
     (let (octets (map string->number octets))
       (unless (andmap (cut fx< <> 256) octets)
         (raise-bad-argument string->ip4-address "not an 4 octet string" str))
       (apply u8vector octets)))
    (else
     (raise-bad-argument string->ip4-address "ip4 address string" str))))

(def (string->ip6-address (addr : :string))
  => IP6Address
  (IP6Address (parse-ip6-address addr)))

(def ip6-group-rx (pregexp "^[0-9a-fA-F]{1,4}$"))
(def ip6-compression-rx (pregexp "::"))

;; RFC 4291: eight 16-bit groups, with at most one run elided by "::".
;; A final dotted quad occupies two groups.
(def (parse-ip6-address (str : :string))
  => :u8vector
  (def (invalid)
    (raise-bad-argument string->ip6-address "IPv6 address literal" str))
  (def (words part)
    (cond
     ((string-empty? part) [])
     ((or (string-prefix? ":" part) (string-suffix? ":" part)) (invalid))
     (else
      (map (lambda (word)
             (unless (pregexp-match ip6-group-rx word) (invalid))
             (string->number word 16))
           (string-split part #\:)))))
  (when (or (string-empty? str) (fx> (string-length str) 45)) (invalid))
  (let* ((hex (if (string-index str #\.)
                (let* ((colon (or (string-rindex str #\:) (invalid)))
                       (start (fx1+ colon))
                       (ip (parse-ip4-address (substring str start (string-length str)))))
                  (def (pair-at i)
                    (number->string (fx+ (fxarithmetic-shift-left (u8vector-ref ip i) 8)
                                         (u8vector-ref ip (fx1+ i))) 16))
                  (string-append (substring str 0 start) (pair-at 0) ":" (pair-at 2)))
                str))
         (split (alet (positions (pregexp-match-positions ip6-compression-rx hex))
                  (caar positions)))
         (left (words (if split (substring hex 0 split) hex)))
         (right (if split (words (substring hex (fx+ split 2) (string-length hex))) []))
         (gap (fx- 8 (length left) (length right))))
    (unless (if split (fxpositive? gap) (fxzero? gap)) (invalid))
    (let (bytes (make-u8vector 16 0))
      (def (write-words! groups start)
        (let loop ((rest groups) (i start))
          (unless (null? rest)
            (let (word (car rest))
              (u8vector-set! bytes i (fxarithmetic-shift-right word 8))
              (u8vector-set! bytes (fx1+ i) (fxand word 255)))
            (loop (cdr rest) (fx+ i 2)))))
      (write-words! left 0)
      (write-words! right (fx- 16 (fx* 2 (length right))))
      bytes)))

(def (string->inet4-address (addr : :string))
  => InetAddress
  (cond
   ((string-rindex addr #\:)
    => (lambda (x)
         (let* ((host (substring addr 0 x))
                (port (substring addr (fx1+ x) (string-length addr)))
                (port (string->number port)))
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
                (port (substring addr (fx1+ x)(string-length addr)))
                (port (string->number port)))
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
                (port (substring addr (fx1+ x) (string-length addr)))
                (port (string->number port)))
           (cond
            ((not (inet-port? port))
             (raise-bad-argument string->inet-address "bad port" addr port))
            ((pregexp-match dns-host-rx host)
             (DNSAddress host port))
            (else
             (raise-bad-argument string->inet-address "bad host" addr host))))))
   (else
    (raise-bad-argument string->inet-address "missing port designator" addr))))

;; canonical address format:
;; domain:<address-string>
(definstance AddressParsers (Table :string (Fn (:string) Address)))

(def domain-table
  (:> AddressParsers
      (plist->hash-table-string
       ["ip4"   __string->ip4-address
        "ip6"   __string->ip6-address
        "inet4" __string->inet4-address
        "inet6" __string->inet6-address
        "dns"   __string->dns-address
        "unix"  make-UnixAddress])))

(def (string->address (addr : :string))
  => Address
  (cond
   ((string-index addr #\:)
    => (lambda (x)
         (let (domain (substring addr 0 x))
           (cond
            ((domain-table.ref domain #f)
             => (lambda (parse)
                  (parse (substring addr (fx1+ x) (string-length addr)))))
            (else
             (raise-bad-argument string->address "unknown domain" addr))))))
   (else
    (raise-bad-argument string->address "not a canonical address" addr))))

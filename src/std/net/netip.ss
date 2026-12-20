;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Numeric IP prefixes and address scope
(import :std/error
        :std/string/stringer
        :std/text/pregexp
        ./address/types
        ./address/parser
        ./address/stringer)
(export (struct-out IPPrefix)
        string->ip-prefix
        ip-prefix->string
        ip-prefix-size
        ip-prefix-contains?
        ip-prefix-overlaps?
        private-ip-prefixes
        ip-scope
        ip-private?
        ip-multicast?
        ip-loopback?
        ip-unspecified?
        ip-public?)

(defstruct IPPrefix
  ((address :- IPAddress)
   (bits    :- :fixnum))
  transparent: #t
  final: #t
  constructor: :init!)

(defmethod {:init! IPPrefix}
  (lambda (self (address : IPAddress) (bits : :fixnum))
    (unless (and (or (IP4Address? address) (IP6Address? address))
                 (fx<= 0 bits (fx* 8 (u8vector-length address.bytes))))
      (raise-bad-argument IPPrefix "IPv4 or IPv6 address and valid prefix length" address bits))
    (set! self.address address)
    (set! self.bits bits)))

(def cidr-rx (pregexp "^([^/]+)/(0|[1-9][0-9]{0,2})$"))

(def (string->ip-prefix (text : :string))
  => IPPrefix
  (match (pregexp-match cidr-rx text)
    ([_ host bits]
     (IPPrefix (if (string-index host #\:) (string->ip6-address host) (string->ip4-address host))
               (string->number bits)))
    (else (raise-bad-argument string->ip-prefix "numeric IP address/prefix length" text))))

(def (ip-prefix->string (prefix : IPPrefix))
  => :string
  (string-append (to-string prefix.address) "/" (number->string prefix.bits)))

(def (ip-prefix-size (prefix : IPPrefix))
  => :integer
  (arithmetic-shift 1 (fx- (fx* 8 (u8vector-length prefix.address.bytes)) prefix.bits)))

;; Compare leading bytes and then the high bits of the partial byte.
(def (ip-prefix-contains? (prefix  : IPPrefix)
                          (address : IPAddress))
  => :boolean
  (let ((a prefix.address.bytes) (b address.bytes))
    (and (fx= (u8vector-length a) (u8vector-length b))
         (let loop ((i 0) (bits prefix.bits))
           (cond
            ((fxzero? bits) #t)
            ((fx>= bits 8)
             (and (fx= (u8vector-ref a i) (u8vector-ref b i))
                  (loop (fx1+ i) (fx- bits 8))))
            (else
             (fxzero? (fxarithmetic-shift-right
                       (fxxor (u8vector-ref a i) (u8vector-ref b i))
                       (fx- 8 bits)))))))))

(def (ip-prefix-overlaps? (a : IPPrefix)
                          (b : IPPrefix))
  => :boolean
  (if (fx<= a.bits b.bits)
    (ip-prefix-contains? a b.address)
    (ip-prefix-contains? b a.address)))

(def private-ip-prefixes
  (map string->ip-prefix '("10.0.0.0/8" "172.16.0.0/12" "192.168.0.0/16" "fc00::/7")))
(def multicast-prefixes (map string->ip-prefix '("224.0.0.0/4" "ff00::/8")))
(def loopback-prefix (IPPrefix localhost4 8))
(def mapped-prefix (string->ip-prefix "::ffff:0:0/96"))

(def (in-prefixes? (address : IPAddress)
                   (ranges  : :list))
  => :boolean
  (ormap (cut ip-prefix-contains? <> address) ranges))

;; Mapped IPv4 addresses retain their IPv6 width for CIDR membership, but
;; describe the embedded IPv4 destination for address classification.
(def (scope-address (address : IPAddress))
  => IPAddress
  (if (ip-prefix-contains? mapped-prefix address)
    (IP4Address (subu8vector address.bytes 12 16))
    address))

(def (ip-private? (address : IPAddress))
  => :boolean
  (in-prefixes? (scope-address address) private-ip-prefixes))

(def (ip-loopback? (address : IPAddress))
  => :boolean
  (let (ip (scope-address address))
    (or (equal? ip localhost6) (ip-prefix-contains? loopback-prefix ip))))

(def (ip-unspecified? (address : IPAddress))
  => :boolean
  (let (ip (scope-address address))
    (or (equal? ip inaddr-any4) (equal? ip inaddr-any6))))

(def (ip-multicast? (address : IPAddress))
  => :boolean
  (in-prefixes? (scope-address address) multicast-prefixes))

;; More specific ranges precede their enclosing ranges. Public is a
;; candidate for direct dialing; reachability is observed independently.
(def scope-prefixes
  (map (lambda (entry)
         (cons (car entry) (map string->ip-prefix (cdr entry))))
       '((shared "100.64.0.0/10")
         (link-local "169.254.0.0/16" "fe80::/10")
         (documentation "192.0.2.0/24" "198.51.100.0/24" "203.0.113.0/24" "2001:db8::/32" "3fff::/20")
         (benchmark "198.18.0.0/15" "2001:2::/48")
         (translation "64:ff9b::/96" "64:ff9b:1::/48")
         (public "192.0.0.9/32" "192.0.0.10/32")
         (reserved "0.0.0.0/8" "192.0.0.0/24" "192.88.99.0/24" "240.0.0.0/4" "2001::/23")
         (public "0.0.0.0/0" "2000::/3"))))

(def (ip-scope (address : IPAddress))
  => (:- :symbol)
  (let (ip (scope-address address))
    (cond
     ((or (equal? ip inaddr-any4) (equal? ip inaddr-any6)) 'unspecified)
     ((or (equal? ip localhost6) (ip-prefix-contains? loopback-prefix ip)) 'loopback)
     ((in-prefixes? ip private-ip-prefixes) 'private)
     ((in-prefixes? ip multicast-prefixes) 'multicast)
     ((find (lambda (entry) (in-prefixes? ip (cdr entry))) scope-prefixes) => car)
     (else 'reserved))))

(def (ip-public? (address : IPAddress))
  => :boolean
  (eq? (ip-scope address) 'public))

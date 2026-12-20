;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Semantic address codec and host registration validation
(import ../util
        (only-in :std/list/list delete-duplicates/hash)
        :std/error
        :std/string/utf8
        :std/vector/u8vector
        :std/net/address/types
        :std/ensemble/address
        :std/ensemble/ucan/did
        ./interface)
(export address-codec-version
        address-kind-inet4
        address-kind-inet6
        address-kind-unix
        address-kind-dns
        address-kind-scope
        normalize-address-book-limits
        normalize-host-did
        encode-host-address
        decode-host-address
        host-registration-encoded-size
        normalize-host-registration/normalized-limits
        normalize-host-registration
        admit-normalized-dynamic-host-registration
        admit-dynamic-host-registration
        normalized-host-registration-semantic=?
        host-registration-semantic=?)

(def address-codec-version 1)
(def address-kind-inet4   1)
(def address-kind-inet6   2)
(def address-kind-unix    3)
(def address-kind-dns     4)
(def address-kind-scope   5)

(defrule (valid-port? expr)
  (let (port expr)
    (and (fixnum? port) (fx<= 1 port 65535))))

(def (check-text! (value       : :string)
                  (maximum     : :fixnum)
                  (description : :string))
  => :fixnum
  (check-host-text! value maximum check-text! description))

;; Validate cross-field policy relationships and return a fresh policy snapshot.
(def (normalize-address-book-limits (limits : AddressBookLimits))
  => AddressBookLimits
  (unless (fx<= limits.default-name-limit limits.maximum-name-limit)
    (raise-bad-argument normalize-address-book-limits
                        "default name limit no greater than maximum name limit"
                        limits.default-name-limit limits.maximum-name-limit))
  (AddressBookLimits
   maximum-lifetime:           limits.maximum-lifetime
   allowed-future-skew:        limits.allowed-future-skew
   maximum-addresses:          limits.maximum-addresses
   maximum-aliases:            limits.maximum-aliases
   maximum-alias-bytes:        limits.maximum-alias-bytes
   maximum-dns-name-bytes:     limits.maximum-dns-name-bytes
   maximum-did-bytes:          limits.maximum-did-bytes
   maximum-registration-bytes: limits.maximum-registration-bytes
   default-name-limit:         limits.default-name-limit
   maximum-name-limit:         limits.maximum-name-limit))

;; Normalize a bounded Ed25519 DID, preserving decoder exceptions.
(def (normalize-host-did (did    : :string)
                         (limits : AddressBookLimits := (AddressBookLimits)))
  => :string
  (when (fx> (string-utf8-length did) limits.maximum-did-bytes)
    (raise-bad-argument normalize-host-did "bounded DID" did))
  (let (canonical (normalize-did did))
    (when (fx> (string-utf8-length canonical) limits.maximum-did-bytes)
      (raise-bad-argument normalize-host-did "bounded canonical DID" canonical))
    canonical))

;; Encode one supported dial endpoint without runtime caches or object identity.
(def (encode-host-address (address : Address)
                           (limits  : AddressBookLimits := (AddressBookLimits)))
  => :u8vector
  (let (result
        (cond
         ((InetAddress? address)
          (using (address :- InetAddress)
            (unless (valid-port? address.port)
              (raise-bad-argument encode-host-address "internet port in 1..65535" address.port))
            (using (net address.net :- IPAddress)
              (let* ((size (cond
                           ((IP4Address? net) 4)
                           ((IP6Address? net) 16)
                           (else
                            (raise-bad-argument encode-host-address
                                                "Inet4 or Inet6 endpoint" address))))
                     (kind (if (fx= size 4) address-kind-inet4 address-kind-inet6))
                     (result (make-u8vector (fx+ 4 size))))
                (u8vector-set! result 0 address-codec-version)
                (u8vector-set! result 1 kind)
                (&u8vector-uint-set!/be result 2 address.port 2)
                (subu8vector-move! net.bytes 0 size result 4)
                result))))
         ((UnixAddress? address)
          (using (address :- UnixAddress)
            (let* ((size (check-text! address.path 107
                                      "nonempty Unix path of at most 107 UTF-8 bytes"))
                   (payload (string->utf8 address.path))
                   (result (make-u8vector (fx+ 2 size))))
              (u8vector-set! result 0 address-codec-version)
              (u8vector-set! result 1 address-kind-unix)
              (subu8vector-move! payload 0 size result 2)
              result)))
         ((DNSAddress? address)
          (using (address :- DNSAddress)
            (unless (valid-port? address.port)
              (raise-bad-argument encode-host-address "DNS port in 1..65535" address.port))
            (let* ((size (check-text! address.host
                                      limits.maximum-dns-name-bytes
                                      "nonempty bounded DNS name"))
                   (payload (string->utf8 address.host))
                   (result (make-u8vector (fx+ 4 size))))
              (u8vector-set! result 0 address-codec-version)
              (u8vector-set! result 1 address-kind-dns)
              (&u8vector-uint-set!/be result 2 address.port 2)
              (subu8vector-move! payload 0 size result 4)
              result)))
         ((ScopedAddress? address)
          (using (address :- ScopedAddress)
            (let* ((size (check-text! address.scope limits.maximum-dns-name-bytes
                                      "bounded routing scope name"))
                   (endpoint (encode-host-address address.address limits))
                   (end (u8vector-length endpoint))
                   (total (+ 6 size end)))
              (unless (and (<= size #xffffffff) (<= total limits.maximum-registration-bytes))
                (raise-bad-argument encode-host-address "bounded scoped address" total))
              (let ((result (make-u8vector total))
                    (scope (string->utf8 (string-downcase address.scope))))
                (u8vector-set! result 0 address-codec-version)
                (u8vector-set! result 1 address-kind-scope)
                (&u8vector-uint-set!/be result 2 size 4)
                (subu8vector-move! scope 0 size result 6)
                (subu8vector-move! endpoint 0 end result (fx+ 6 size))
                result))))
         (else
          (raise-bad-argument encode-host-address
                              "Inet4, Inet6, filesystem Unix, DNS or scoped endpoint" address))))
    (when (fx> (u8vector-length result) limits.maximum-registration-bytes)
      (raise-bad-argument encode-host-address "address within encoded byte limit"
                          (u8vector-length result) limits.maximum-registration-bytes))
    result))

(def (decode-text (bytes   : :u8vector)
                  (start   : :fixnum)
                  (maximum : :fixnum)
                  (label   : :string)
                  (end     : :fixnum := (u8vector-length bytes)))
  => :string
  (let* ((payload (subu8vector bytes start end))
         (text (with-catch
                  (lambda (error)
                    (raise-bad-argument decode-text "strict UTF-8 payload" label error))
                  (lambda () (utf8->string payload)))))
    ;; Gambit's 3/4-byte decoder can accept malformed continuation bytes
    ;; (e.g. E1 00 80). Retain this guard until the underlying decoder is fixed.
    (unless (equal? (string->utf8 text) payload)
      (raise-bad-argument decode-text "strict UTF-8 payload" label))
    (check-text! text maximum label)
    text))

;; Decode one exact, bounded version-1 endpoint representation.
(def (decode-host-address (bytes  : :u8vector)
                          (limits : AddressBookLimits := (AddressBookLimits)))
  => Address
  (let (length (u8vector-length bytes))
    (when (or (fx< length 2)
              (fx> length limits.maximum-registration-bytes))
      (raise-bad-argument decode-host-address "bounded address encoding" length))
    (unless (fx= (u8vector-ref bytes 0) address-codec-version)
      (raise-bad-argument decode-host-address "address codec version 1"
                          (u8vector-ref bytes 0)))
    (let (kind (u8vector-ref bytes 1))
      (cond
       ((fx= kind address-kind-inet4)
        (unless (fx= length 8)
          (raise-bad-argument decode-host-address "exact Inet4 encoding length" length))
        (let (port (&u8vector-uint-ref/be bytes 2 2))
          (unless (valid-port? port)
            (raise-bad-argument decode-host-address "internet port in 1..65535" port))
          (InetAddress (IP4Address (subu8vector bytes 4 8)) port)))
       ((fx= kind address-kind-inet6)
        (unless (fx= length 20)
          (raise-bad-argument decode-host-address "exact Inet6 encoding length" length))
        (let (port (&u8vector-uint-ref/be bytes 2 2))
          (unless (valid-port? port)
            (raise-bad-argument decode-host-address "internet port in 1..65535" port))
          (InetAddress (IP6Address (subu8vector bytes 4 20)) port)))
        ((fx= kind address-kind-unix)
         (UnixAddress (decode-text bytes 2 107
                                   "nonempty Unix path of at most 107 UTF-8 bytes")))
       ((fx= kind address-kind-dns)
        (when (fx< length 5)
          (raise-bad-argument decode-host-address "nonempty DNS encoding" length))
        (let (port (&u8vector-uint-ref/be bytes 2 2))
          (unless (valid-port? port)
            (raise-bad-argument decode-host-address "DNS port in 1..65535" port))
           (DNSAddress (decode-text bytes 4
                                    limits.maximum-dns-name-bytes
                                    "nonempty bounded DNS name")
                      port)))
       ((fx= kind address-kind-scope)
        (when (fx< length 9)
          (raise-bad-argument decode-host-address "truncated scoped address" length))
        (let (size (&u8vector-uint-ref/be bytes 2 4))
          (unless (<= 1 size (min limits.maximum-dns-name-bytes (fx- length 8)))
            (raise-bad-argument decode-host-address "bounded routing scope length" size))
          (let (start (fx+ 6 size))
            (when (fx= (u8vector-ref bytes (fx1+ start)) address-kind-scope)
              (raise-bad-argument decode-host-address "nested scoped address"))
            (ScopedAddress (decode-text bytes 6 limits.maximum-dns-name-bytes "routing scope" start)
                           (decode-host-address (subu8vector bytes start length) limits)))))
       (else
        (raise-bad-argument decode-host-address "known address kind" kind))))))

(def (normalize-aliases (aliases :~ (list-of? string?) :- :list)
                        (limits  :  AddressBookLimits))
  => :list
  (when (fx> (length aliases) limits.maximum-aliases)
    (raise-bad-argument normalize-host-registration "bounded alias count"
                        (length aliases) limits.maximum-aliases))
  (for-each
   (lambda ((alias :- :string))
     (check-text! alias limits.maximum-alias-bytes
                  "nonempty bounded alias"))
   aliases)
  (list-sort string<? (delete-duplicates/hash aliases)))

(def (host-registration-encoded-size (registration : HostRegistration)
                                     (limits       : AddressBookLimits := (AddressBookLimits)))
  => :fixnum
  (fx+ 13
     (string-utf8-length registration.host)
     (if registration.issued-at 16 0)
     (foldl (lambda ((address :- Address) (size :- :fixnum))
              (fx+ size 4 (u8vector-length (encode-host-address address limits))))
            0 registration.addresses)
     (foldl (lambda ((alias :- :string) (size :- :fixnum))
              (fx+ size 4 (string-utf8-length alias)))
            0 registration.aliases)))

;; Normalize a registration under limits already validated by its owner.
(def (normalize-host-registration/normalized-limits
      (registration : HostRegistration)
      (limits       : AddressBookLimits))
  => HostRegistration
  (let* ((host (normalize-host-did registration.host limits))
         (address-count (length registration.addresses)))
    (when (fx> address-count limits.maximum-addresses)
      (raise-bad-argument normalize-host-registration "bounded address count"
                          address-count limits.maximum-addresses))
    (let* ((addresses
            (map (lambda ((address :- Address))
                   (decode-host-address (encode-host-address address limits) limits))
                 registration.addresses))
           (aliases (normalize-aliases registration.aliases limits))
           (issued-at registration.issued-at)
           (expire registration.expire))
      (cond
       ((and (not issued-at) (not expire))
        (when (and (null? addresses) (pair? aliases))
          (raise-bad-argument normalize-host-registration
                              "empty static address set has no aliases" aliases)))
       ((and issued-at expire)
        (unless (and (nonnegative-sint64? issued-at)
                     (nonnegative-sint64? expire)
                     (< issued-at expire)
                     (<= (- expire issued-at) limits.maximum-lifetime)
                     (<= (+ issued-at limits.maximum-lifetime)
                         #x7fffffffffffffff))
          (raise-bad-argument normalize-host-registration
                              "bounded dynamic timestamp interval" issued-at expire
                              limits.maximum-lifetime))
        (when (null? addresses)
          (raise-bad-argument normalize-host-registration
                              "dynamic registration with at least one address")))
       (else
        (raise-bad-argument normalize-host-registration
                            "both timestamps absent or both present" issued-at expire)))
      (let (result
            (HostRegistration host: host addresses: addresses aliases: aliases
                              issued-at: issued-at expire: expire))
        (when (fx> (host-registration-encoded-size result limits)
                   limits.maximum-registration-bytes)
          (raise-bad-argument normalize-host-registration
                              "registration within encoded byte limit"
                              (host-registration-encoded-size result limits)
                              limits.maximum-registration-bytes))
        result))))

;; Validate policy and registration shape, returning an independent snapshot.
(def (normalize-host-registration (registration : HostRegistration)
                                   (limits       : AddressBookLimits := (AddressBookLimits)))
  => HostRegistration
  (using (limits (normalize-address-book-limits limits) :- AddressBookLimits)
    (normalize-host-registration/normalized-limits registration limits)))

;; Admit an already normalized dynamic record against one captured wall time and
;; the storage owner's effective time (max of wall time and reclamation floor).
(def (admit-normalized-dynamic-host-registration
      (registration  : HostRegistration)
      (limits        : AddressBookLimits)
      (wall-now      : :integer)
      (effective-now : :integer))
  => HostRegistration
  (unless (and (nonnegative-sint64? wall-now)
               (nonnegative-sint64? effective-now)
               (>= effective-now wall-now))
    (raise-bad-argument admit-normalized-dynamic-host-registration
                        "nonnegative signed-64 effective time no earlier than wall time"
                        wall-now effective-now))
  (unless registration.issued-at
    (raise-bad-argument admit-normalized-dynamic-host-registration
                        "dynamic registration" registration))
  (unless (> registration.expire effective-now)
    (raise-bad-argument admit-normalized-dynamic-host-registration
                        "unexpired registration"
                        registration.expire effective-now))
  (unless (<= registration.issued-at (+ wall-now limits.allowed-future-skew))
    (raise-bad-argument admit-normalized-dynamic-host-registration
                        "issuance within future skew"
                        registration.issued-at wall-now limits.allowed-future-skew))
  registration)

;; Normalize and admit an untrusted dynamic registration.
(def (admit-dynamic-host-registration (registration  : HostRegistration)
                                       (limits        : AddressBookLimits)
                                       (wall-now      : :integer)
                                       (effective-now : :integer))
  => HostRegistration
  (using ((limits (normalize-address-book-limits limits) :- AddressBookLimits)
          (result (normalize-host-registration/normalized-limits registration limits)
                  :- HostRegistration))
    (admit-normalized-dynamic-host-registration
     result limits wall-now effective-now)))

;; Compare registrations already normalized under the supplied limits.
(def (normalized-host-registration-semantic=?
      (left   : HostRegistration)
      (right  : HostRegistration)
      (limits : AddressBookLimits))
  => :boolean
  (and (string=? left.host right.host)
       (equal? left.aliases right.aliases)
       (equal? left.issued-at right.issued-at)
       (equal? left.expire right.expire)
       (equal? (map (lambda ((address :- Address))
                      (encode-host-address address limits))
                    left.addresses)
               (map (lambda ((address :- Address))
                      (encode-host-address address limits))
                    right.addresses))))

;; Compare normalized fields and ordered semantic endpoint encodings. DNS caches
;; are absent from the encoding and therefore cannot affect equality.
(def (host-registration-semantic=? (left   : HostRegistration)
                                    (right  : HostRegistration)
                                    (limits : AddressBookLimits := (AddressBookLimits)))
  => :boolean
  (using ((limits (normalize-address-book-limits limits) :- AddressBookLimits)
          (normalized-left
           (normalize-host-registration/normalized-limits left limits)
           :- HostRegistration)
          (normalized-right
           (normalize-host-registration/normalized-limits right limits)
           :- HostRegistration))
    (normalized-host-registration-semantic=?
     normalized-left normalized-right limits)))

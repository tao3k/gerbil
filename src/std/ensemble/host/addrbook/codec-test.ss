;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Address book value and semantic codec tests
(import :std/test
        :std/error
        :std/net/address/types
        :std/ensemble/address
        ./interface
        ./codec)
(export addrbook-codec-test)

(def test-did
  "did:key:u7QG0we2qQbcUezEnguPAkDNCNxlPEH-cLRXWVCYdokueLA")

(def other-test-did
  "did:key:z6MkhaXgBZDvotDkL5257faiztiGiC2QtKLGpbnnEGta2doK")

(defstruct (UnknownAddress Address) ()
  final: #t)

(def (registration (addresses : :list)
                   aliases: (aliases : :list := [])
                   issued-at: (issued-at :? :integer := #f)
                   expire: (expire :? :integer := #f))
  => HostRegistration
  (HostRegistration host: test-did addresses: addresses aliases: aliases
                    issued-at: issued-at expire: expire))

(def (round-trip (address : Address))
  => Address
  (decode-host-address (encode-host-address address)))

(def addrbook-codec-test
  (test-suite "address book values and codec"
    (test-case "limits and canonical DID normalization"
      (using (limits (AddressBookLimits) : AddressBookLimits)
        (check limits.maximum-lifetime => 3600)
        (check limits.allowed-future-skew => 60)
        (check limits.maximum-addresses => 16)
        (check limits.maximum-aliases => 64)
        (check limits.maximum-alias-bytes => 256)
        (check limits.maximum-dns-name-bytes => 1024)
        (check limits.maximum-did-bytes => 1024)
        (check limits.maximum-registration-bytes => 32768)
        (check limits.default-name-limit => 64)
        (check limits.maximum-name-limit => 128))
      (check (normalize-host-did test-did) => test-did)
      (def normalized-other-did (normalize-host-did other-test-did))
      (check (string-prefix? "did:key:u" normalized-other-did) => #t)
      (check (normalize-host-registration
              (HostRegistration host: other-test-did
                                 addresses: [(UnixAddress "tmp/host")]))
             ? (lambda (value)
                  (using (value : HostRegistration)
                    (string=? value.host normalized-other-did))))
      (for-each
       (lambda (did)
         (check-exception (normalize-host-did did) ContractViolation?)
         (check-exception
          (normalize-host-registration
           (HostRegistration host: did addresses: [(UnixAddress "tmp/host")]))
          ContractViolation?))
       [(string-append test-did "==ignored")
        "did:web:example.com" "did:key:z0" "did:key:uA"
        ;; Same decoded bytes as test-did, but nonzero Base64url pad bits.
        "did:key:u7QG0we2qQbcUezEnguPAkDNCNxlPEH-cLRXWVCYdokueLB"])
      (check-exception
       (normalize-host-did test-did (AddressBookLimits maximum-did-bytes: 10))
       ContractViolation?)
      (check-exception
       (normalize-address-book-limits
        (AddressBookLimits default-name-limit: 2 maximum-name-limit: 1))
       ContractViolation?))

    (test-case "endpoint round trips and ordered values"
      (def inet4 (InetAddress (IP4Address #u8(127 0 0 1)) 8080))
      (def inet6 (InetAddress (IP6Address #u8(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1)) 443))
      (def unix (UnixAddress "tmp/ensemble-λ"))
      (def dns (DNSAddress "Odd_host:syntax-λ" 8443))
      (check (round-trip inet4) => inet4)
      (check (round-trip inet6) => inet6)
      (check (round-trip unix) => unix)
      (check (round-trip dns) => dns)
      (def normalized
        (normalize-host-registration
         (registration [dns inet4 unix inet6] aliases: ["service"])))
      (def encoded-addresses
        (using (normalized : HostRegistration)
          (map encode-host-address normalized.addresses)))
      (check encoded-addresses => (map encode-host-address [dns inet4 unix inet6]))
      (check (host-registration-semantic=?
              normalized
              (registration [inet4 dns unix inet6] aliases: ["service"]))
             => #f))

    (test-case "a scope wraps one complete endpoint and participates in registration equality"
      (def unix (UnixAddress "/s"))
      (def scoped (ScopedAddress "VPN" unix))
      (def bytes #u8(1 5 0 0 0 3 118 112 110 1 3 47 115))
      (check (encode-host-address unix) => #u8(1 3 47 115))
      (check (encode-host-address scoped) => bytes)
      (check (decode-host-address bytes) => scoped)
      (for-each
        (lambda (endpoint)
          (let (route (ScopedAddress "oak.vyzo.internal" endpoint))
            (check (round-trip route) => route)))
        [(InetAddress localhost4 8443) (InetAddress localhost6 8443) (DNSAddress "web" 443)])
      (check (host-registration-semantic=? (registration [scoped])
                                           (registration [(ScopedAddress "public" unix)]))
             => #f)
      (let (limits (AddressBookLimits maximum-dns-name-bytes: 2))
        (check-exception (encode-host-address scoped limits) ContractViolation?)
        (check-exception (decode-host-address bytes limits) ContractViolation?))
      (for-each
        (lambda (bad)
          (check-exception (decode-host-address bad) ContractViolation?))
        [#u8(1 5) #u8(1 5 0 0 0 0 1 3 115) #u8(1 5 255 255 255 255 65 1 3)
         #u8(1 5 0 0 0 1 33 1 3 115) #u8(1 5 0 0 0 1 97 1 5)
         #u8(1 5 0 0 0 1 97 2 3 115)]))

    (test-case "DNS cache is not semantic state"
      (def left-dns (DNSAddress "example.invalid" 443))
      (def right-dns (DNSAddress "example.invalid" 443))
      (using (left-dns : DNSAddress)
        (set! left-dns.resolved
          [(InetAddress (IP4Address #u8(192 0 2 1)) 443)]))
      (def left (registration [left-dns] aliases: ["svc" "svc"]
                              issued-at: 100 expire: 200))
      (def right (registration [right-dns] aliases: ["svc"]
                               issued-at: 100 expire: 200))
      (check (host-registration-semantic=? left right) => #t)
      (def normalized-limits
        (normalize-address-book-limits (AddressBookLimits)))
      (def normalized-left
        (normalize-host-registration/normalized-limits left normalized-limits))
      (def normalized-right
        (normalize-host-registration/normalized-limits right normalized-limits))
      (check (normalized-host-registration-semantic=?
              normalized-left normalized-right normalized-limits)
             => #t)
      (check (DNSAddress-resolved (round-trip left-dns)) => []))

    (test-case "alias normalization and independent snapshots"
      (def bytes #u8(127 0 0 1))
      (def alias (string-copy "beta"))
      (def source-addresses [(InetAddress (IP4Address bytes) 80)])
      (def source-aliases [alias "Alpha" "beta"])
      (def normalized
        (normalize-host-registration
         (registration source-addresses aliases: source-aliases)))
      (using (normalized : HostRegistration)
        (check normalized.aliases => ["Alpha" "beta"])
        (u8vector-set! bytes 0 10)
        (set-car! source-addresses (UnixAddress "tmp/replaced"))
        (set-car! source-aliases "replaced")
        (check (encode-host-address (car normalized.addresses))
               => #u8(1 1 0 80 127 0 0 1))
        (check normalized.aliases => ["Alpha" "beta"]))
      (check (host-registration-semantic=?
              normalized
              (registration [(InetAddress (IP4Address #u8(127 0 0 1)) 80)]
                            aliases: ["beta" "Alpha"]))
             => #t)
      (check (host-registration-semantic=?
              normalized
              (registration [(InetAddress (IP4Address #u8(127 0 0 1)) 80)]
                            aliases: ["alpha" "beta"]))
             => #f)
      (def other
        (normalize-host-registration
         (HostRegistration host: other-test-did
                           addresses: [(UnixAddress "tmp/other")]
                           aliases: ["beta"])))
      (using ((other : HostRegistration)
              (normalized : HostRegistration))
        (check other.aliases => ["beta"])
        (check (string=? other.host normalized.host) => #f)))

    (test-case "static and dynamic structure"
      (def endpoint (UnixAddress "tmp/host"))
      (check (normalize-host-registration (registration [endpoint])) ? HostRegistration?)
      (check (normalize-host-registration
              (registration [endpoint] issued-at: 10 expire: 20))
             ? HostRegistration?)
      (check-exception (normalize-host-registration
                        (registration [endpoint] issued-at: 10)) ContractViolation?)
      (check-exception (normalize-host-registration
                        (registration [endpoint] expire: 20)) ContractViolation?)
      (check-exception (normalize-host-registration
                        (registration [] aliases: ["orphan"])) ContractViolation?)
      (check-exception (normalize-host-registration
                        (registration [] issued-at: 10 expire: 20)) ContractViolation?))

    (test-case "dynamic admission boundaries"
      (def endpoint (UnixAddress "tmp/host"))
      (def limits (AddressBookLimits maximum-lifetime: 100 allowed-future-skew: 60))
      (def normalized-limits (normalize-address-book-limits limits))
      (def normalized-registration
        (normalize-host-registration/normalized-limits
         (registration [endpoint] issued-at: 160 expire: 161)
         normalized-limits))
      (check (eq? (admit-normalized-dynamic-host-registration
                   normalized-registration normalized-limits 100 100)
                  normalized-registration)
             => #t)
      (check (admit-dynamic-host-registration
              (registration [endpoint] issued-at: 160 expire: 161)
              limits 100 100)
             ? HostRegistration?)
      (check (admit-dynamic-host-registration
              (registration [endpoint] issued-at: 1 expire: 101)
              limits 100 100)
             ? HostRegistration?)
      (check-exception
       (admit-dynamic-host-registration
        (registration [endpoint] issued-at: 100 expire: 200)
        limits 100 200)
       ContractViolation?)
      (check-exception
       (admit-dynamic-host-registration
        (registration [endpoint] issued-at: 161 expire: 162)
        limits 100 100)
       ContractViolation?)
      (check-exception
       (admit-dynamic-host-registration
        (registration [endpoint] issued-at: 1 expire: 102)
        limits 100 100)
       ContractViolation?)
      (check-exception
       (normalize-host-registration
        (registration [endpoint] issued-at: #x7fffffffffffffff
                      expire: #x8000000000000000))
       ContractViolation?)
      (check-exception
       (normalize-host-registration
        (registration [endpoint] issued-at: #x7ffffffffffffff0
                      expire: #x7ffffffffffffff1))
       ContractViolation?))

    (test-case "codec rejects malformed and unsupported values"
      (for-each
       (lambda ((address : Address))
         (check-exception (encode-host-address address) ContractViolation?))
       [(IP4Address #u8(127 0 0 1))
        !NullAddress
        (Address 'base)
        (UnknownAddress 'unknown)
        (InetAddress (IP4Address #u8(127 0 0 1)) 0)
        (DNSAddress "" 80)
        (UnixAddress "")])
      (check-exception (encode-host-address (UnixAddress (make-string 108 #\a)))
                       ContractViolation?)
      (for-each
       (lambda ((bytes : :u8vector))
          (check-exception (decode-host-address bytes) ContractViolation?))
       [#u8()
        #u8(2 1 0 80 127 0 0 1)
        #u8(1 99)
        #u8(1 1 0 80 127 0 0)
        #u8(1 1 0 80 127 0 0 1 0)
        #u8(1 2 0 80 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0)
         #u8(1 3 #xc0 #x80)
         #u8(1 3 #xe1 0 #x80)
         #u8(1 3 #xf1 #x80 0 #x80)
         #u8(1 4 0 80 #xe1 #x80 0)
         #u8(1 4 0 80 #xf1 0 #x80 #x80)
        #u8(1 4 0 0 #x61)]))

    (test-case "count, text, DNS, and record bounds"
      (def endpoint (UnixAddress "tmp/host"))
      (def endpoint-size (u8vector-length (encode-host-address endpoint)))
      (check (decode-host-address
              (encode-host-address
               endpoint (AddressBookLimits maximum-registration-bytes: endpoint-size))
              (AddressBookLimits maximum-registration-bytes: endpoint-size))
             => endpoint)
      (check-exception
       (encode-host-address
        endpoint (AddressBookLimits maximum-registration-bytes: (fx- endpoint-size 1)))
       ContractViolation?)
      (check-exception
       (normalize-host-registration
        (registration [endpoint endpoint])
        (AddressBookLimits maximum-addresses: 1))
       ContractViolation?)
      (check-exception
       (normalize-host-registration
        (registration [endpoint] aliases: ["a" "b"])
        (AddressBookLimits maximum-aliases: 1))
       ContractViolation?)
      (check-exception
       (normalize-host-registration
        (registration [endpoint] aliases: ["λλ"])
        (AddressBookLimits maximum-alias-bytes: 3))
       ContractViolation?)
      (check-exception
       (normalize-host-registration (registration [endpoint] aliases: [""]))
       ContractViolation?)
      (check-exception
       (encode-host-address (DNSAddress "λλ" 80)
                             (AddressBookLimits maximum-dns-name-bytes: 3))
       ContractViolation?)
      (def static (normalize-host-registration (registration [endpoint] aliases: ["service"])))
      (def static-size
        (+ 13 (string-length test-did)
           4 (u8vector-length (encode-host-address endpoint))
           4 (string-length "service")))
      (def dynamic
        (normalize-host-registration
         (registration [endpoint] aliases: ["service"] issued-at: 10 expire: 20)))
      (check (host-registration-encoded-size static) => static-size)
      (check (host-registration-encoded-size dynamic) => (+ static-size 16))
      (check (normalize-host-registration
              (registration [endpoint] aliases: ["service"])
              (AddressBookLimits maximum-registration-bytes: static-size))
             ? HostRegistration?)
      (check-exception
       (normalize-host-registration
        (registration [endpoint] aliases: ["service"])
        (AddressBookLimits maximum-registration-bytes: (fx- static-size 1)))
       ContractViolation?))))

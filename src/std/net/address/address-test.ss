(import :std/test
        :std/error
        :std/serde/marshal
        :std/serde/unmarshal
        :std/string/stringer
        :std/text/pregexp
        ./types
        ./serde
        ./parser
        ./stringer
        ./resolver)

(export ip-address-test
        address-test)

(def (maybe-make-IP4Address o)
  (if (IP4Address? o) o (IP4Address o)))

(def (maybe-make-IP6Address o)
  (if (IP6Address? o) o (IP6Address o)))

(def (test-ip4<->string str ip)
  (test-ip<->string str ip string->ip4-address ip4-address->string
                    maybe-make-IP4Address))

(def (test-ip6<->string str ip)
  (test-ip<->string str ip string->ip6-address ip6-address->string
                    maybe-make-IP6Address))

(def (test-ip6<-string str ip)
  (test-ip<-string str ip string->ip6-address
                   maybe-make-IP6Address))

(def (test-ip<->string str ip to-ip to-str make)
  (test-ip<-string str ip to-ip make)
  (test-ip->string str ip to-str make))

(def (test-ip<-string str ip to-ip make)
  (check (to-ip str) => (make ip)))

(def (test-ip->string str ip to-str make)
  (check (to-str (make ip)) => str))

(def (test-address<->string str)
  (check (address->string (string->address str)) => str))

(def ip-address-test
  (test-suite "IP address to string conversion"
    (test-case "IPv4"
      (test-ip4<->string "0.0.0.0" inaddr-any4)
      (test-ip4<->string "127.0.0.1" localhost4)
      (test-ip4<->string "192.168.1.1" #u8(192 168 1 1))
      (check-exception
       (string->ip4-address "192.279.302.543")
       contract-violation-error?)
      (check-exception
       (string->ip4-address "192..168.1.1")
       contract-violation-error?)
      (check-exception
       (string->ip4-address "192.168.1.1.2")
       contract-violation-error?)
      (check-exception
       (string->ip4-address "192.168.1")
       contract-violation-error?))
    (test-case "IPv6"
      (test-ip6<->string "::" inaddr-any6)
      (test-ip6<->string "::1" localhost6)
      (test-ip6<->string "f::1"
                         #u8(0 15 0 0 0 0 0 0 0 0 0 0 0 0 0 1))
      (test-ip6<->string "ff::1"
                         #u8(0 255 0 0 0 0 0 0 0 0 0 0 0 0 0 1))
      (test-ip6<->string "fff::1"
                         #u8(15 255 0 0 0 0 0 0 0 0 0 0 0 0 0 1))
      (test-ip6<->string "ffff::1"
                         #u8(255 255 0 0 0 0 0 0 0 0 0 0 0 0 0 1))
      (test-ip6<->string "f::"
                         #u8(0 15 0 0 0 0 0 0 0 0 0 0 0 0 0 0))
      (test-ip6<->string "ff::"
                         #u8(0 255 0 0 0 0 0 0 0 0 0 0 0 0 0 0))
      (test-ip6<->string "fff::"
                         #u8(15 255 0 0 0 0 0 0 0 0 0 0 0 0 0 0))
      (test-ip6<->string "ffff::"
                         #u8(255 255 0 0 0 0 0 0 0 0 0 0 0 0 0 0))
      (test-ip6<-string "2001:DB8:0:0:8:800:200C:417A"
                        #u8(#x20 #x01 #xd #xb8 0 0 0 0 0 #x8 #x8 0 #x20 #xc #x41 #x7a))
      (test-ip6<-string "2001:db8:0:0:8:800:200c:417a"
                        #u8(#x20 #x01 #xd #xb8 0 0 0 0 0 #x8 #x8 0 #x20 #xc #x41 #x7a))
      (test-ip6<-string "2001:DB8::8:800:200C:417A"
                        #u8(#x20 #x01 #xd #xb8 0 0 0 0 0 #x8 #x8 0 #x20 #xc #x41 #x7a))
      (test-ip6<->string "2001:db8::8:800:200c:417a"
                         #u8(#x20 #x01 #xd #xb8 0 0 0 0 0 #x8 #x8 0 #x20 #xc #x41 #x7a))
      (check-exception
       (string->ip6-address "randomjunk:DB8::8:800:200C:417A")
       contract-violation-error?)
      (check-exception
       (string->ip6-address ":::DB8::8:800:200C:417A")
       contract-violation-error?)
      (check-exception
       (string->ip6-address "::DB8:::8:800:200C:417A")
       contract-violation-error?)
      (check-exception
       (string->ip6-address "DB8::8:800::200C:417A")
       contract-violation-error?)
      (check-exception
       (string->ip6-address "0:0:0:0:0:0:0:0:0")
       contract-violation-error?)
      (check-exception
       (string->ip6-address "0:0:0:0::0:0:0:0:0")
       contract-violation-error?)
      ;; M24: RFC 4291 exact 16-bit hextet & embedded IPv4 parsing
      (test-ip6<-string "::ffff:7f00:1"
                        #u8(0 0 0 0 0 0 0 0 0 0 #xff #xff #x7f 0 0 1))
      (test-ip6<-string "::ffff:127.0.0.1"
                        #u8(0 0 0 0 0 0 0 0 0 0 #xff #xff #x7f 0 0 1))
      (test-ip6<->string "::1:2"
                         #u8(0 0 0 0 0 0 0 0 0 0 0 0 0 1 0 2))
      (test-ip6<->string "::12:34"
                         #u8(0 0 0 0 0 0 0 0 0 0 0 0 0 #x12 0 #x34))
      (test-ip6<->string "::123"
                         #u8(0 0 0 0 0 0 0 0 0 0 0 0 0 0 #x01 #x23))
      (check-exception (string->ip6-address "") contract-violation-error?)
      (check-exception (string->ip6-address "1:2") contract-violation-error?)
      (check-exception (string->ip6-address ":1::2") contract-violation-error?)
      (check-exception (string->ip6-address "1::2:") contract-violation-error?)
      (check-exception (string->ip6-address "1:2:3:4::5:6:7:8") contract-violation-error?))))

(def address-test
  (test-suite "address to string round trip conversion"
    (test-case "ip4"
      (test-address<->string "ip4:127.0.0.1"))
    (test-case "ip6"
      (test-address<->string "ip6:::1"))
    (test-case "inet4"
      (test-address<->string "inet4:127.0.0.1:8080"))
    (test-case "inet6"
      (test-address<->string "inet6:::1:8080"))
    (test-case "unix"
      (test-address<->string "unix:/tmp/a/b/c"))
    (test-case "dns"
      (test-address<->string "dns:localhost:8080")
      (test-address<->string "dns:www.google.com:80"))
    (test-case "zero-regex IPv4/DNS parity and IPv6 fail! irritant regression"
      (for-each
        (lambda (s)
          (check (ip4-address-dotted-quad? s) => (and (pregexp-match ip4-address-rx s) #t)))
        '("" "0.0.0.0" "127.0.0.1" "255.255.255.255" "999.999.999.999"
          "1.2.3" "1.2.3.4.5" "1..2.3" "1234.1.1.1" "1.2.3." ".1.2.3" "a.b.c.d"))
      (for-each
        (lambda (s)
          (check (dns-host-string? s) => (and (pregexp-match dns-host-rx s) #t)))
        '("" "a" "localhost" "www.example.com" "a-1.b-2.c3"
          "-bad" "bad-" "a.-b" "a-.b" "a..b" ".a" "a." "bad_host" "host:80"))
      ;; Verify IPv6 parse failure records the input string irritant (not #<procedure string>)
      (let ((err (with-catch values (lambda () (string->ip6-address "randomjunk:DB8::1")))))
        (check (ContractViolation? err) => #t)
        (check (and (member "randomjunk:DB8::1" (Error-irritants err)) #t) => #t)
        (check (and (memq string (Error-irritants err)) #t) => #f)))
    (test-case "M22: all-non-zero IPv6 stringer, DNSAddress equality/hash, and serde untaint"
      ;; All-non-zero IPv6 must not emit trailing ':'
      (test-ip6<->string "2001:db8:1:2:3:4:5:6"
                         #u8(#x20 #x01 #x0d #xb8 #x00 #x01 #x00 #x02 #x00 #x03 #x00 #x04 #x00 #x05 #x00 #x06))
      ;; DNSAddress equality & equal?-hash compare (host port) and ignore .resolved cache
      (let ((a (DNSAddress "example.com" 443))
            (b (DNSAddress "example.com" 443)))
        (set! (DNSAddress-resolved a) (list (InetAddress localhost4 443)))
        (check (equal? a b) => #t)
        (check (equal?-hash a) => (equal?-hash b))
        ;; Deserialization untaint clears untrusted cached resolutions
        (let* ((bytes (marshal a))
               (rt (unmarshal bytes)))
          (check (DNSAddress? rt) => #t)
          (check (equal? rt b) => #t)
          (check (DNSAddress-resolved rt) => [])))
      ;; M26: InetAddress v4/v6 serde roundtrip and strict decimal port parsing
      (let* ((i4 (InetAddress localhost4 8080))
             (i6 (InetAddress localhost6 9090)))
        (check (unmarshal (marshal i4)) => i4)
        (check (unmarshal (marshal i6)) => i6))
      (check (parse-port-substring "#x50" 0 4) => #f)
      (check (parse-port-substring "8080" 0 4) => 8080))))

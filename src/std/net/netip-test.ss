;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/error
        :std/test
        ./address/types
        ./address/parser
        ./netip)
(export netip-test)

(def netip-test
  (test-suite "Numeric IP prefixes and scope"
    (test-case "CIDR membership, width and overlap"
      (let* ((base (string->ip4-address "172.31.255.255"))
             (prefix (IPPrefix base 12)))
        (check (IPPrefix-bits prefix) => 12)
        (check (ip-prefix-size prefix) => (expt 2 20))
        (check (ip-prefix->string prefix) => "172.31.255.255/12")
        (check (ip-prefix-contains? prefix (string->ip4-address "172.16.0.0")) => #t)
        (check (ip-prefix-contains? prefix (string->ip4-address "172.32.0.0")) => #f)
        (check (ip-prefix-overlaps? prefix (string->ip-prefix "172.25.0.0/16")) => #t)
        (check (ip-prefix-overlaps? prefix (string->ip-prefix "172.32.0.0/16")) => #f))
      (for-each
        (lambda (ip width)
          (let loop ((bits 0))
            (let (p (IPPrefix ip bits))
              (check (ip-prefix-contains? p ip) => #t)
              (check (ip-prefix-size p) => (expt 2 (- width bits)))
              (when (< bits width) (loop (fx1+ bits))))))
        [localhost4 localhost6] [32 128])
      (check (ip-prefix-contains? (IPPrefix localhost4 0) localhost6) => #f)
      (check (ip-prefix-contains? (string->ip-prefix "fc00::/7") (string->ip6-address "fd01::")) => #t)
      (check (ip-prefix-contains? (string->ip-prefix "fc00::/7") (string->ip6-address "fe00::")) => #f)
      (for-each
        (lambda (text)
          (check-exception (string->ip-prefix text) ContractViolation?))
        ["127.0.0.1/33" "::/129" "::/-1" "::/01" "::/1/2" "1:2/16" "1::2::3/48" "1:2:3:4:5:6:7:8:/64"]))
    (test-case "numeric scopes and IPv4-mapped IPv6"
      (for-each
        (lambda (text scope)
          (check (ip-scope (IPPrefix-address (string->ip-prefix text))) => scope))
        ["0.0.0.0/32" "127.255.1.2/32" "10.2.3.4/32" "100.127.255.255/32"
         "169.254.1.2/32" "224.0.0.1/32" "192.0.2.1/32" "198.18.0.1/32"
         "255.255.255.255/32" "8.8.8.8/32" "::/128" "::1/128" "fd80::/128"
         "febf::/128" "ff02::1/128" "2001:db8::1/128" "3fff::1/128"
         "64:ff9b::1/128" "2606:4700::1111/128"]
        '(unspecified loopback private shared link-local multicast documentation benchmark
          reserved public unspecified loopback private link-local multicast documentation documentation
          translation public))
      (let (ip (string->ip6-address "::ffff:127.0.0.2"))
        (check (ip-loopback? ip) => #t)
        (check (ip-prefix-contains? (IPPrefix localhost4 8) ip) => #f))
      (check (ip-prefix->string (string->ip-prefix "::abc/128")) => "::abc/128")
      (check (ip-prefix->string (string->ip-prefix "1:2:3:4:5:6:7:8/64")) => "1:2:3:4:5:6:7:8/64")
      (check (ip-private? (string->ip4-address "100.64.0.0")) => #f)
      (check (ip-multicast? (string->ip6-address "ff05::1")) => #t)
      (check (ip-unspecified? inaddr-any6) => #t)
      (check (ip-public? (string->ip6-address "2001:db8::1")) => #f))))

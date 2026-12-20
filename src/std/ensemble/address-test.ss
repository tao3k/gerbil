;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/error
        :std/format
        :std/io
        :std/net/address
        :std/test
        ./address)
(export address-test)

(def address-test
  (test-suite "scoped address conversions"
    (test-case "IP and DNS announcements inherit one bound TCP port"
      (let* ((fixed (DNSAddress "proxy.example" 443))
             (vpn (ScopedAddress "vpn.internal" (DNSAddress "worker" 0)))
             (routes [(InetAddress localhost4 0) vpn fixed])
             (bound (InetAddress localhost4 7000)))
        (check (resolve-announcement-ports routes [bound (InetAddress localhost6 7000)])
               => [bound (ScopedAddress "vpn.internal" (DNSAddress "worker" 7000)) fixed])
        (check (resolve-announcement-ports [fixed] []) => [fixed])
        (check-exception (resolve-announcement-ports routes []) ContractViolation?)
        (check-exception (resolve-announcement-ports routes [bound (InetAddress localhost6 7001)])
                         ContractViolation?)))
    (test-case "scope chain ends at an explicit whole-label root"
      (check (scope-chain "OFFICE.Home.vyzo.internal" "Vyzo.Internal")
             => ["office.home.vyzo.internal" "home.vyzo.internal" "vyzo.internal"])
      (check (scope-chain "VPN" "vpn") => ["vpn"])
      (check-exception (scope-chain "office.notvyzo.internal" "vyzo.internal") ContractViolation?)
      (check-exception (scope-chain "vyzo.internal" "home.vyzo.internal") ContractViolation?)
      (check-exception (scope-chain "office..internal" "internal") ContractViolation?)
      (check-exception (scope-chain "office.internal" "") ContractViolation?))
    (test-case "round trip through the network address API and the format reader"
      (for-each
        (lambda (endpoint)
          (let* ((route (ScopedAddress "Oak.Vyzo.Internal" (string->address endpoint)))
                 (text (string-append "scope:oak.vyzo.internal!" endpoint)))
            (check (address->string route) => text)
            (check (string->address text) => route)
            (check (read-object-from-string
                    (call-with-buffered-writer 'string (cut write-object <> route)))
                   => route)))
        ["inet4:127.0.0.1:8443" "inet6:::1:8443" "dns:web:8443" "unix:/run/a!b:c"]))
    (test-case "malformed scope and endpoint"
      (for-each
        (lambda (text)
          (check-exception (string->address text) ContractViolation?))
        ["scope:local" "scope:!unix:/run/a" "scope:a..b!unix:/run/a"
         "scope:local!" "scope:local!ip4:127.0.0.1" "scope:a!scope:b!unix:/run/a"]))))

;;; © Gerbil contributors
;;; :std/os/sockaddr: the accessors check what they copy into native memory
(import :std/test
        :std/error
        ./sockaddr)
(export sockaddr-test)

(def sockaddr-test
  (test-suite "test :std/os/sockaddr"
    (test-case "IPv4 and IPv6 addresses and ports round trip"
      (let* ((sa (sockaddr))
             (in (sockaddr::sockaddr_in sa))
             (addr (make-u8vector 4 0)))
        (sockaddr_in-port-set! in 8080)
        (sockaddr_in-addr-set! in #u8(127 0 0 1))
        (sockaddr_in-addr in addr)
        (check (sockaddr_in-port in) => 8080)
        (check addr => #u8(127 0 0 1)))
      (let* ((sa (sockaddr))
             (in6 (sockaddr::sockaddr_in6 sa))
             (bytes (make-u8vector 16 7))
             (addr (make-u8vector 16 0)))
        (sockaddr_in6-port-set! in6 65535)
        (sockaddr_in6-addr-set! in6 bytes)
        (sockaddr_in6-addr in6 addr)
        (check (sockaddr_in6-port in6) => 65535)
        (check addr => bytes)))

    (test-case "a port outside 0 to 65535 is refused, not truncated"
      (let (sa (sockaddr))
        (check-exception (sockaddr_in-port-set! (sockaddr::sockaddr_in sa) 70000) true)
        (check-exception (sockaddr_in6-port-set! (sockaddr::sockaddr_in6 sa) -1) true)))

    (test-case "an address vector must have the size of the native field"
      (let (sa (sockaddr))
        (check-exception (sockaddr_in-addr-set! (sockaddr::sockaddr_in sa) #u8(1 2 3)) true)
        (check-exception (sockaddr_in-addr (sockaddr::sockaddr_in sa) (make-u8vector 3)) true)
        (check-exception (sockaddr_in6-addr-set! (sockaddr::sockaddr_in6 sa) (make-u8vector 4)) true)
        (check-exception (sockaddr_in6-addr (sockaddr::sockaddr_in6 sa) (make-u8vector 17)) true)))

    (test-case "a unix path fits in sun_path"
      (let* ((sa (sockaddr))
             (un (sockaddr::sockaddr_un sa))
             (size (sockaddr_un-path-size)))
        (check (and (fx>= size 92) (fx<= size 108)) => #t)
        (sockaddr_un-path-set! un (make-u8vector size 97))
        (let (path (make-u8vector size 0))
          (sockaddr_un-path un path)
          (check path => (make-u8vector size 97)))
        ;; Reusing the address for a shorter path clears the previous suffix.
        (sockaddr_un-path-set! un #u8(98))
        (let (path (make-u8vector size 0))
          (sockaddr_un-path un path)
          (check (u8vector-ref path 0) => 98)
          (check (subu8vector path 1 size) => (make-u8vector (fx1- size) 0)))
        (check-exception (sockaddr_un-path-set! un (make-u8vector (fx1+ size) 97)) true)
        (check-exception (sockaddr_un-path un (make-u8vector (fx1+ size))) true)))))

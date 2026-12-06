;;; -*- Gerbil -*-
;;; © vyzo
;;; sockaddr to address conversion
(import :std/error
        :std/os/socket
        :std/os/sockaddr
        :std/net/address/types)
(export #t)

(def (address->socket-domain (addr : Address))
  (case addr.domain
    ((inet4 ip4) AF_INET)
    ((inet6 ip6) AF_INET6)
    ((unix)  AF_UNIX)
    (else
     (raise-bad-argument address->sockaddr "unexpected address domain" address: addr domain: addr.domain))))

(def (address->sockaddr (addr  : EndpointAddress))
  => sockaddr
  (let (sa (sockaddr))
    (case addr.domain
      ((inet4)
       (using (addr : InetAddress)
         (set! (sockaddr-family sa) AF_INET)
         (let (sa_in (sockaddr::sockaddr_in sa))
           (set! (sockaddr_in-port sa_in) addr.port)
           (set! (sockaddr_in-addr sa_in) addr.net.bytes))))
      ((inet6)
       (using (addr : InetAddress)
         (set! (sockaddr-family sa) AF_INET6)
         (let (sa_in6 (sockaddr::sockaddr_in6 sa))
           (set! (sockaddr_in6-port sa_in6) addr.port)
           (set! (sockaddr_in6-addr sa_in6) addr.net.bytes))))
      ((unix)
       (using (addr : UnixAddress)
         (let ((bytes (string->utf8 addr.path))
               (limit (sockaddr_un-path-max)))
           (unless (fx< (u8vector-length bytes) limit)
             (raise-bad-argument address->sockaddr
                                 "unix socket path exceeds sun_path capacity"
                                 address: addr path: addr.path max-length: (fx- limit 1)))
           (let ((blen (u8vector-length bytes)))
             (let check-nul ((i 0))
               (when (fx< i blen)
                 (when (fx= (u8vector-ref bytes i) 0)
                   (raise-bad-argument address->sockaddr
                                       "unix socket path contains NUL byte"
                                       address: addr path: addr.path))
                 (check-nul (fx1+ i)))))
           (set! (sockaddr-family sa) AF_UNIX)
           (let (sa_un (sockaddr::sockaddr_un sa))
             (set! (sockaddr_un-path sa_un) bytes)))))
      (else
       (raise-bad-argument address->sockaddr "unexpected address domain" address: addr domain: addr.domain)))
    sa))

(def (sockaddr->address (sa : sockaddr))
  => Address
  (let (family (sockaddr-family sa))
    (cond
     ((fx= family AF_INET)
      (let* ((sa_in (sockaddr::sockaddr_in sa))
             (port (sockaddr_in-port sa_in))
             (addr (make-u8vector 4)))
        (sockaddr_in-addr sa_in addr)
        (InetAddress
         (IP4Address addr)
         port)))
     ((fx= family AF_INET6)
      (let* ((sa_in6 (sockaddr::sockaddr_in6 sa))
             (port (sockaddr_in6-port sa_in6))
             (addr (make-u8vector 16)))
        (sockaddr_in6-addr sa_in6 addr)
        (InetAddress
         (IP6Address addr)
         port)))
     ((fx= family AF_UNIX)
      (let* ((sa_un (sockaddr::sockaddr_un sa))
             (limit (sockaddr_un-path-max))
             (path (make-u8vector limit 0)))
        (sockaddr_un-path sa_un path)
        (let loop ((i 0 :- :fixnum))
          (when (fx< i limit)
            (if (fx= (u8vector-ref path i) 0)
              (u8vector-shrink! path i)
              (loop (fx+ i 1)))))
        (UnixAddress
         (utf8->string path))))
     ((fx= family 0)
      !NullAddress)
     (else
       (raise-bad-argument sockaddr->address "unexpected address family" address: sa family: family)))))

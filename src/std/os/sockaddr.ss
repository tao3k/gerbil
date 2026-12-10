;;; -*- Gerbil -*-
;;; © vyzo
;;; socket address utilities
(import :std/ffi
        ./error)
(export #t)

(C-ffi-macrology)
(C-include "<sys/types.h>"
           "<sys/socket.h>"
           "<string.h>"
           "<netinet/in.h>"
           "<netinet/ip.h>"
           "<netinet/tcp.h>"
           "<arpa/inet.h>"
           "<sys/un.h>")

(def-C-struct sockaddr_in)
(def-C-struct sockaddr_in6)
(def-C-struct sockaddr_un)

(def-C-union sockaddr
  sockaddr_in
  sockaddr_in6
  sockaddr_un)

(def-C (sockaddr-family (sa : sockaddr))
  => :fixnum
  "___arg1->sa_family")

(cond-expand
 ((or darwin bsd)
  ;; Darwin/BSD sockaddr structures require sa_len to match the address family;
  ;; leaving it zero causes bind/connect/sendto to fail with EINVAL.
  (def-C (sockaddr-family-set! (sa     : sockaddr)
                               (family : :fixnum))
    => :void
    "___arg1->sa_family = ___arg2;
     switch (___arg2) {
       case AF_INET:  ___arg1->sa_len = sizeof(struct sockaddr_in); break;
       case AF_INET6: ___arg1->sa_len = sizeof(struct sockaddr_in6); break;
       case AF_UNIX:  ___arg1->sa_len = sizeof(struct sockaddr_un); break;
       default:       ___arg1->sa_len = sizeof(struct sockaddr); break;
     }"))
 (else
  (def-C (sockaddr-family-set! (sa     : sockaddr)
                               (family : :fixnum))
    => :void
    "___arg1->sa_family = ___arg2")))

(def-C (sockaddr_in-port (sa : sockaddr_in))
  => :fixnum
  "ntohs(___arg1->sin_port)")

(def-C (sockaddr_in-port-set! (sa : sockaddr_in)
                              (port : :fixnum))
  => :void
  "___arg1->sin_port = htons(___arg2)")

(def-C (sockaddr_in-addr (sa : sockaddr_in)
                         (addr : :u8vector))
  => :void
  "size_t max = sizeof(___arg1->sin_addr);
   size_t dst = (size_t)___U8VECTORSIZE(___ARG2);
   size_t n = dst < max ? dst : max;
   if (n > 0) memcpy(___arg2, &___arg1->sin_addr, n);
   if (dst > n) memset(___arg2 + n, 0, dst - n);")

(def-C (sockaddr_in-addr-set! (sa : sockaddr_in)
                              (addr : :u8vector))
  => :void
  "size_t max = sizeof(___arg1->sin_addr);
   size_t src = (size_t)___U8VECTORSIZE(___ARG2);
   size_t n = src < max ? src : max;
   memset(&___arg1->sin_addr, 0, max);
   if (n > 0) memcpy(&___arg1->sin_addr, ___arg2, n);")

(def-C (sockaddr_in6-port (sa : sockaddr_in6))
  => :fixnum
  "ntohs(___arg1->sin6_port)")

(def-C (sockaddr_in6-port-set! (sa : sockaddr_in6)
                               (port : :fixnum))
  => :void
  "___arg1->sin6_port = htons(___arg2)")

(def-C (sockaddr_in6-addr (sa : sockaddr_in6)
                          (addr : :u8vector))
  => :void
  "size_t max = sizeof(___arg1->sin6_addr);
   size_t dst = (size_t)___U8VECTORSIZE(___ARG2);
   size_t n = dst < max ? dst : max;
   if (n > 0) memcpy(___arg2, &___arg1->sin6_addr, n);
   if (dst > n) memset(___arg2 + n, 0, dst - n);")

(def-C (sockaddr_in6-addr-set! (sa : sockaddr_in6)
                               (addr : :u8vector))
  => :void
  "size_t max = sizeof(___arg1->sin6_addr);
   size_t src = (size_t)___U8VECTORSIZE(___ARG2);
   size_t n = src < max ? src : max;
   memset(&___arg1->sin6_addr, 0, max);
   if (n > 0) memcpy(&___arg1->sin6_addr, ___arg2, n);")

(def-C (sockaddr_un-path-max)
  => :fixnum
  "(int)sizeof(((struct sockaddr_un*)0)->sun_path)")

(def-C (sockaddr_un-path-max-size)
  => :fixnum
  "sizeof(((struct sockaddr_un *)0)->sun_path)")

(def-C (sockaddr_un-path (sa : sockaddr_un)
                         (addr : :u8vector))
  => :void
  "size_t max = sizeof(___arg1->sun_path);
   size_t dst = (size_t)___U8VECTORSIZE(___ARG2);
   size_t n = dst < max ? dst : max;
   if (n > 0) memcpy(___arg2, &___arg1->sun_path, n);
   if (dst > n) memset(___arg2 + n, 0, dst - n);")

(def-C (sockaddr_un-path-set! (sa : sockaddr_un)
                              (addr : :u8vector))
  => :void
  "size_t max = sizeof(___arg1->sun_path);
   size_t src = (size_t)___U8VECTORSIZE(___ARG2);
   size_t n = src < max ? src : (max > 0 ? max - 1 : 0);
   memset(&___arg1->sun_path, 0, max);
   if (n > 0) memcpy(&___arg1->sun_path, ___arg2, n);")

;;; -*- Gerbil -*-
;;; © vyzo
;;; socket address utilities
(import ./error)
(export #t)

(cond-expand
  (,(compilation-target? C)
(import :std/ffi)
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

(def-C (sockaddr-family-set! (sa     : sockaddr)
                             (family : :fixnum))
  => :void
  "___arg1->sa_family = ___arg2")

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
  "memcpy(___arg2, &___arg1->sin_addr, 4)")

(def-C (sockaddr_in-addr-set! (sa : sockaddr_in)
                              (addr : :u8vector))
  => :void
  "memcpy(&___arg1->sin_addr, ___arg2, 4)")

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
  "memcpy(___arg2, &___arg1->sin6_addr, 16)")

(def-C (sockaddr_in6-addr-set! (sa : sockaddr_in6)
                               (addr : :u8vector))
  => :void
  "memcpy(&___arg1->sin6_addr, ___arg2, 16)")

(def-C (sockaddr_un-path (sa : sockaddr_un)
                         (addr : :u8vector))
  => :void
  "memcpy(___arg2, &___arg1->sun_path, ___U8VECTORSIZE(___ARG2))")

(def-C (sockaddr_un-path-set! (sa : sockaddr_un)
                              (addr : :u8vector))
  => :void
  "memcpy(&___arg1->sun_path, ___arg2, ___U8VECTORSIZE(___ARG2))"))

  (,(compilation-target? js)
   ;; one struct for all families; bytes is the IP address, or the path of a unix socket
   (defstruct sockaddr
     ((family : :fixnum)
      (port   : :fixnum)
      (bytes  : :u8vector))
     final: #t
     constructor: :init!)
   (defmethod {:init! sockaddr}
     (lambda (self (family 0) (port 0) (bytes #u8()))
       (set! self.family family)
       (set! self.port port)
       (set! self.bytes bytes)))

   (defrule (defsockaddr-family (mixin port port-set! bytes bytes-set!) ...)
     (begin
       (begin
         (def (mixin (sa : sockaddr)) => sockaddr sa)
         (def (port (sa : sockaddr)) => :fixnum sa.port)
         (def (port-set! (sa : sockaddr) (value : :fixnum)) => :void
           (set! sa.port value))
         ;; copy them to value
         (def (bytes (sa : sockaddr) (value : :u8vector)) => :void
           (subu8vector-move! sa.bytes 0
                              (fxmin (u8vector-length sa.bytes) (u8vector-length value))
                              value 0))
         (def (bytes-set! (sa : sockaddr) (value : :u8vector)) => :void
           (set! sa.bytes (u8vector-copy value))))
       ...))
   (defsockaddr-family
     (sockaddr::sockaddr_in
      sockaddr_in-port sockaddr_in-port-set! sockaddr_in-addr sockaddr_in-addr-set!)
     (sockaddr::sockaddr_in6
      sockaddr_in6-port sockaddr_in6-port-set! sockaddr_in6-addr sockaddr_in6-addr-set!)
     (sockaddr::sockaddr_un
      sockaddr_un-port sockaddr_un-port-set! sockaddr_un-path sockaddr_un-path-set!))))

;;; -*- Gerbil -*-
;;; © vyzo
;;; socket address utilities
(import ./error)
(export (except-out #t
                    %sockaddr_in-port-set! __%sockaddr_in-port-set! @%sockaddr_in-port-set!
                    %sockaddr_in-addr __%sockaddr_in-addr @%sockaddr_in-addr
                    %sockaddr_in-addr-set! __%sockaddr_in-addr-set! @%sockaddr_in-addr-set!
                    %sockaddr_in6-port-set! __%sockaddr_in6-port-set! @%sockaddr_in6-port-set!
                    %sockaddr_in6-addr __%sockaddr_in6-addr @%sockaddr_in6-addr
                    %sockaddr_in6-addr-set! __%sockaddr_in6-addr-set! @%sockaddr_in6-addr-set!
                    %sockaddr_un-path __%sockaddr_un-path @%sockaddr_un-path
                    %sockaddr_un-path-set! __%sockaddr_un-path-set! @%sockaddr_un-path-set!
                    address-bytes? path-bytes?))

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

(cond-expand
 (darwin
  ;; def-C-union sizes sockaddr for its largest member (sockaddr_un).
  ;; On Darwin, XNU reads the address length from the syscall argument and
  ;; validates IPv4/IPv6 lengths against the exact family struct size, so
  ;; record the family struct size in sa_len for os/socket.ss.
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

(def-C (%sockaddr_in-port-set! (sa : sockaddr_in)
                                (port : :fixnum))
  => :void
  "___arg1->sin_port = htons(___arg2)")

(def-C (%sockaddr_in-addr (sa : sockaddr_in)
                           (addr : :u8vector))
  => :void
  "memcpy(___arg2, &___arg1->sin_addr, 4)")

(def-C (%sockaddr_in-addr-set! (sa : sockaddr_in)
                                (addr : :u8vector))
  => :void
  "memcpy(&___arg1->sin_addr, ___arg2, 4)")

(def-C (sockaddr_in6-port (sa : sockaddr_in6))
  => :fixnum
  "ntohs(___arg1->sin6_port)")

(def-C (%sockaddr_in6-port-set! (sa : sockaddr_in6)
                                 (port : :fixnum))
  => :void
  "___arg1->sin6_port = htons(___arg2)")

(def-C (%sockaddr_in6-addr (sa : sockaddr_in6)
                            (addr : :u8vector))
  => :void
  "memcpy(___arg2, &___arg1->sin6_addr, 16)")

(def-C (%sockaddr_in6-addr-set! (sa : sockaddr_in6)
                                 (addr : :u8vector))
  => :void
  "memcpy(&___arg1->sin6_addr, ___arg2, 16)")

;; the size of sun_path: 108 on Linux, 104 on macOS and the BSDs
(def-C (sockaddr_un-path-size)
  => :fixnum
  "sizeof(((struct sockaddr_un *)0)->sun_path)")

(def-C (%sockaddr_un-path (sa : sockaddr_un)
                           (addr : :u8vector))
  => :void
  "memcpy(___arg2, &___arg1->sun_path, ___U8VECTORSIZE(___ARG2))")

(def-C (%sockaddr_un-path-set! (sa : sockaddr_un)
                                (addr : :u8vector))
  => :void
  "{ size_t n = ___U8VECTORSIZE(___ARG2);
     memcpy(___arg1->sun_path, ___arg2, n);
     memset(___arg1->sun_path + n, 0, sizeof(___arg1->sun_path) - n); }"))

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
   ;; no native buffer here; it is the limit of a UnixAddress path
   (def (sockaddr_un-path-size) => :fixnum 108)

   ;; the families are views of the one struct
   (defalias sockaddr_in sockaddr)
   (defalias sockaddr_in6 sockaddr)
   (defalias sockaddr_un sockaddr)

   (defsockaddr-family
     (sockaddr::sockaddr_in
      sockaddr_in-port %sockaddr_in-port-set! %sockaddr_in-addr %sockaddr_in-addr-set!)
     (sockaddr::sockaddr_in6
      sockaddr_in6-port %sockaddr_in6-port-set! %sockaddr_in6-addr %sockaddr_in6-addr-set!)
     (sockaddr::sockaddr_un
      sockaddr_un-port sockaddr_un-port-set! %sockaddr_un-path %sockaddr_un-path-set!))))

;;; The checked accessors, the same on both targets, over the storage operations of each

;; the address bytes of a family: exactly as many as the native field holds
(defrule (address-bytes? size)
  (lambda (v) (and (u8vector? v) (fx= (u8vector-length v) size))))

;; a unix socket path that fits in sun_path
(defrule (path-bytes? v)
  (and (u8vector? v) (fx<= (u8vector-length v) (sockaddr_un-path-size))))

(def (sockaddr_in-port-set! (sa : sockaddr_in)
                            (port :~ (in-range-inclusive? 0 65535) :- :fixnum))
  => :void
  (%sockaddr_in-port-set! sa port))

(def (sockaddr_in-addr (sa : sockaddr_in)
                       (addr :~ (address-bytes? 4) :- :u8vector))
  => :void
  (%sockaddr_in-addr sa addr))

(def (sockaddr_in-addr-set! (sa : sockaddr_in)
                            (addr :~ (address-bytes? 4) :- :u8vector))
  => :void
  (%sockaddr_in-addr-set! sa addr))

(def (sockaddr_in6-port-set! (sa : sockaddr_in6)
                             (port :~ (in-range-inclusive? 0 65535) :- :fixnum))
  => :void
  (%sockaddr_in6-port-set! sa port))

(def (sockaddr_in6-addr (sa : sockaddr_in6)
                        (addr :~ (address-bytes? 16) :- :u8vector))
  => :void
  (%sockaddr_in6-addr sa addr))

(def (sockaddr_in6-addr-set! (sa : sockaddr_in6)
                             (addr :~ (address-bytes? 16) :- :u8vector))
  => :void
  (%sockaddr_in6-addr-set! sa addr))

(def (sockaddr_un-path (sa : sockaddr_un)
                       (addr :~ path-bytes? :- :u8vector))
  => :void
  (%sockaddr_un-path sa addr))

(def (sockaddr_un-path-set! (sa : sockaddr_un)
                            (addr :~ path-bytes? :- :u8vector))
  => :void
  (%sockaddr_un-path-set! sa addr))

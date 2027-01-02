;;; -*- Gerbil -*-
;;; © vyzo
;;; OS Socket Devices
(import :std/error
        ./error
        ./device
        ./fcntl
        ./sockaddr)
(export #t)

;; Only connect failures carry this type; socket creation/options remain OSError.
(deferror-class (SocketConnectError OSError IOError) () #f
  (lambda (self errno . args)
    (let (errno (if (fx< errno 0) (fx- errno) errno))
      (apply Error:::init! self (strerror errno) args)
      (set! (OSError-errno self) errno))))

(defraise/context (raise-socket-connect-error where errno irritants ...)
  (SocketConnectError errno irritants: [irritants ...]))

(defstruct (SocketDevice OSDevice)
  ((domain :- :fixnum)
   (type   :- :fixnum)
   (proto  :- :fixnum)
   (local  :- sockaddr)
   (remote :- sockaddr)))

(def (open-socket-device (domain    : :fixnum)
                         (type      : :fixnum)
                         (proto     : :fixnum)
                         (direction : :fixnum))
  => SocketDevice
  (let* ((type
          (cond-expand
            (linux
             (fxior type SOCK_NONBLOCK SOCK_CLOEXEC))
            (else type)))
         (fd  (do-syscall (__socket domain type proto)))
         (_
          (cond-expand
            ((not linux)
             (with-error (__close-fd fd)
               (fcntl-setfl! fd O_NONBLOCK)
               (fcntl-setfd! fd FD_CLOEXEC)))
            (else (void))))
         (raw
          (with-error (__close-fd fd)
            (__open-raw-device 'socket fd direction))))
    (SocketDevice raw fd direction domain type proto #f #f)))

(def (open-client-socket-device (domain    : :fixnum)
                                (type      : :fixnum)
                                (proto     : :fixnum := 0))
  => SocketDevice
  (open-socket-device domain type proto DIRECTION-INOUT))

(def (open-server-socket-device (domain    : :fixnum)
                                (type      : :fixnum)
                                (proto     : :fixnum := 0))
  => SocketDevice
  (open-socket-device domain type proto DIRECTION-IN))

(def (socket-device-shutdown (sock : SocketDevice) (how : :fixnum))
  => :void
  (let (dir (socket-shutdown-direction how))
    (unless (fx= (fxand sock.dir dir) 0)
      (__shutdown sock.fd how)
      (device-close sock dir))))

(def (socket-shutdown-direction (how : :fixnum))
  => :fixnum
  (cond
   ((fx= how SHUT_RD)   DIRECTION-IN)
   ((fx= how SHUT_WR)   DIRECTION-OUT)
   ((fx= how SHUT_RDWR) DIRECTION-INOUT)
   (else
    (raise-bad-argument socket-shutdown-direction "shutdown direction" how))))

(def (socket-device-bind (sock : SocketDevice) (sa : sockaddr))
  => :void
  (do-check-device-open socket-device-bind sock
    (do-syscall (__bind sock.fd sa))))

(def (socket-device-listen (sock : SocketDevice) (backlog : :fixnum))
  => :void
  (do-check-device-input socket-device-listen sock
    (do-syscall (__listen sock.fd backlog))))

(def (socket-device-accept (sock : SocketDevice))
  => :t ;; SocketDevice or :fixnum
  (do-check-device-input socket-device-accept sock
    (let* ((sa (make-sockaddr))
           (fd
            (cond-expand
              (linux
               (do-syscall (__accept4 sock.fd sa (fxior O_NONBLOCK O_CLOEXEC))
                           EAGAIN EWOULDBLOCK))
              (else
               (let (fd (do-syscall (__accept sock.fd sa)
                                    EAGAIN EWOULDBLOCK))
                 ;; Nonblocking accept returns a negative errno sentinel on EAGAIN/EWOULDBLOCK.
                 (unless (fx< fd 0)
                   (with-error (__close-fd fd)
                     (fcntl-setfl! fd O_NONBLOCK)
                     (fcntl-setfd! fd FD_CLOEXEC)))
                 fd)))))
      (if (fx< fd 0)
        fd
        (let (raw
              (with-error (__close-fd fd)
                (__open-raw-device 'socket fd DIRECTION-INOUT)))
          (SocketDevice raw fd DIRECTION-INOUT
                        sock.domain sock.type sock.proto
                        #f sa))))))

(def (socket-device-connect (sock : SocketDevice) (sa : sockaddr))
  => :fixnum
  (do-check-device-output socket-device-connect sock
    (do-syscall (__connect sock.fd sa)
                raise: raise-socket-connect-error
                EINPROGRESS EWOULDBLOCK EAGAIN)))

(def (socket-device-send (sock        : SocketDevice)
                         (input       : :u8vector)
                         (input-start : :fixnum)
                         (input-end   : :fixnum)
                         (flags       : :fixnum))
  => :fixnum
  (check-device-buffer-range! socket-device-send input input-start input-end)
  (do-check-device-output socket-device-send sock
    (do-syscall (__send sock.fd input input-start (fx- input-end input-start) flags)
                EAGAIN EWOULDBLOCK)))

(def (socket-device-recv (sock         : SocketDevice)
                         (output       : :u8vector)
                         (output-start : :fixnum)
                         (output-end   : :fixnum)
                         (flags        : :fixnum))
  => :fixnum
  (check-device-buffer-range! socket-device-recv output output-start output-end)
  (do-check-device-input socket-device-recv sock
    (do-syscall (__recv sock.fd output output-start (fx- output-end output-start) flags)
                EAGAIN EWOULDBLOCK)))

(def (socket-device-sendto (sock        : SocketDevice)
                           (input       : :u8vector)
                           (input-start : :fixnum)
                           (input-end   : :fixnum)
                           (flags       : :fixnum)
                           (peer        : sockaddr))
  => :fixnum
  (check-device-buffer-range! socket-device-sendto input input-start input-end)
  (do-check-device-output socket-device-sendto sock
    (do-syscall (__sendto sock.fd input input-start (fx- input-end input-start) flags peer)
                EAGAIN EWOULDBLOCK)))

(def (socket-device-recvfrom (sock         : SocketDevice)
                             (output       : :u8vector)
                             (output-start : :fixnum)
                             (output-end   : :fixnum)
                             (flags        : :fixnum)
                             (peer         : sockaddr))
  => :fixnum
  (check-device-buffer-range! socket-device-recvfrom output output-start output-end)
  (do-check-device-input socket-device-recvfrom sock
    (do-syscall (__recvfrom sock.fd output output-start (fx- output-end output-start) flags peer)
                EAGAIN EWOULDBLOCK)))

;; TODO sendmsg recvmsg

(def (socket-device-getpeername (sock : SocketDevice))
  => sockaddr
  (cond
   (sock.remote)
   (else
    (do-check-device-open socket-device-getpeername sock
      (let (sa (make-sockaddr))
        (do-syscall (__getpeername sock.fd sa))
        (set! sock.remote sa)
        sa)))))

(def (socket-device-getsockname (sock : SocketDevice))
  => sockaddr
  (cond
   (sock.local)
   (else
    (do-check-device-open socket-device-getsockname sock
      (let (sa (make-sockaddr))
        (do-syscall (__getsockname sock.fd sa))
        (set! sock.local sa)
        sa)))))

(cond-expand
  (,(compilation-target? C)
(import :std/ffi)
(C-ffi-macrology)
(C-include "<sys/types.h>"
           "<sys/socket.h>"
           "<netinet/in.h>"
           "<netinet/ip.h>"
           "<netinet/tcp.h>"
           "<arpa/inet.h>"
           "<sys/un.h>"
           "<errno.h>")

;; def-C-union sizes sockaddr for its largest member (sockaddr_un).
;; On Darwin, XNU takes the length from the syscall argument and checks
;; IPv4/IPv6 lengths against the exact family struct size, so pass sa_len
;; (set by sockaddr-family-set!) instead of the enclosing union size.
(C-declare #<<END-C
#ifdef __APPLE__
#define GERBIL_SOCKADDR_LEN(sa, obj) ((socklen_t)(sa)->sa_len)
#else
#define GERBIL_SOCKADDR_LEN(sa, obj) ((socklen_t)___U8VECTORSIZE(obj))
#endif

#ifdef MSG_NOSIGNAL
#define GERBIL_SEND_NOSIGNAL MSG_NOSIGNAL
#else
#define GERBIL_SEND_NOSIGNAL 0
#endif

static int gerbil_disable_sigpipe(int fd) {
#ifdef SO_NOSIGPIPE
  if (fd >= 0) {
    int one = 1;
    setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &one, sizeof(one));
  }
#endif
  return fd;
}
END-C
)

(def-C-syscall (__socket (domain :- :fixnum)
                         (type   :- :fixnum)
                         (proto  :- :fixnum))
  "gerbil_disable_sigpipe(socket(___arg1, ___arg2, ___arg3))")

(def-C-syscall (__shutdown (fd  :- :fixnum)
                           (how :- :fixnum))
  "shutdown(___arg1, ___arg2)")

(def-C-syscall (__bind (fd   :- :fixnum)
                       (addr :- sockaddr))
  "bind(___arg1, ___arg2, GERBIL_SOCKADDR_LEN(___arg2, ___ARG2))")

(def-C-syscall (__connect (fd   :- :fixnum)
                          (addr :- sockaddr))
  "connect(___arg1, ___arg2, GERBIL_SOCKADDR_LEN(___arg2, ___ARG2))")

(def-C-syscall (__listen (fd      :- :fixnum)
                         (backlog :- :fixnum))
  "listen(___arg1, ___arg2)")

(def-C-syscall (__accept (fd :- :fixnum)
                         (sa :- sockaddr))
  "({socklen_t len = (socklen_t)___U8VECTORSIZE(___ARG2); gerbil_disable_sigpipe(accept(___arg1, ___arg2, &len));})")

(cond-expand
  (linux
   (def-C-syscall (__accept4 (fd    :- :fixnum)
                             (sa    :- sockaddr)
                             (flags :- :fixnum))
     "({socklen_t len = (socklen_t)___U8VECTORSIZE(___ARG2); accept4(___arg1, ___arg2, &len, ___arg3);})")))

(def-C-syscall (__send (fd      :- :fixnum)
                       (input   :- :u8vector)
                       (start   :- :fixnum)
                       (count   :- :fixnum)
                       (flags   :- :fixnum))
  "send(___arg1, (void*)(___arg2 + ___arg3), ___arg4, (___arg5) | GERBIL_SEND_NOSIGNAL)")

(def-C-syscall (__recv (fd      :- :fixnum)
                       (ouput   :- :u8vector)
                       (start   :- :fixnum)
                       (count   :- :fixnum)
                       (flags   :- :fixnum))
  "recv(___arg1, (void*)(___arg2 + ___arg3), ___arg4, ___arg5)")

(def-C-syscall (__sendto (fd      :- :fixnum)
                         (input   :- :u8vector)
                         (start   :- :fixnum)
                         (count   :- :fixnum)
                         (flags   :- :fixnum)
                         (dest    :- sockaddr))
  "sendto(___arg1, (void*)(___arg2 + ___arg3), ___arg4, (___arg5) | GERBIL_SEND_NOSIGNAL, ___arg6, GERBIL_SOCKADDR_LEN(___arg6, ___ARG6))")

(cond-expand
 (darwin
  ;; On Darwin, recvfrom(..., count=0, ...) returns 0 with addrlen=0 immediately
  ;; when the receive buffer is empty instead of EAGAIN. Reading into a 1-byte
  ;; scratch buffer when count == 0 preserves datagram dequeue, EAGAIN, and peer
  ;; address reporting without touching the caller buffer.
  (def-C-syscall (__recvfrom (fd      :- :fixnum)
                             (input   :- :u8vector)
                             (start   :- :fixnum)
                             (count   :- :fixnum)
                             (flags   :- :fixnum)
                             (src     :- sockaddr))
    "({socklen_t len = (socklen_t)___U8VECTORSIZE(___ARG6); \
       char _scratch; \
       ssize_t _r; \
       if (___arg4 == 0) { \
         _r = recvfrom(___arg1, &_scratch, 1, ___arg5, ___arg6, &len); \
         if (_r > 0) _r = 0; \
       } else { \
         _r = recvfrom(___arg1, (void*)(___arg2 + ___arg3), ___arg4, ___arg5, ___arg6, &len); \
       } \
       _r;})"))
 (else
  (def-C-syscall (__recvfrom (fd      :- :fixnum)
                             (input   :- :u8vector)
                             (start   :- :fixnum)
                             (count   :- :fixnum)
                             (flags   :- :fixnum)
                             (src     :- sockaddr))
    "({socklen_t len = (socklen_t)___U8VECTORSIZE(___ARG6); recvfrom(___arg1, (void*)(___arg2 + ___arg3), ___arg4, ___arg5, ___arg6, &len);})")))

(def-C-syscall (__getpeername (fd      :- :fixnum)
                              (sa      :- sockaddr))
  "({socklen_t len = (socklen_t)___U8VECTORSIZE(___ARG2); getpeername(___arg1, ___arg2, &len);})")

(def-C-syscall (__getsockname (fd      :- :fixnum)
                              (sa      :- sockaddr))
  "({socklen_t len = (socklen_t)___U8VECTORSIZE(___ARG2); getsockname(___arg1, ___arg2, &len);})")

(def-C-const*
  SHUT_RD
  SHUT_WR
  SHUT_RDWR

  AF_UNIX
  AF_LOCAL
  AF_INET
  AF_AX25
  AF_IPX
  AF_APPLETALK
  AF_X25
  AF_INET6
  AF_DECnet
  AF_KEY
  AF_NETLINK
  AF_PACKET
  AF_RDS
  AF_PPPOX
  AF_LLC
  AF_IB
  AF_MPLS
  AF_CAN
  AF_TIPC
  AF_BLUETOOTH
  AF_ALG
  AF_VSOCK
  AF_KCM
  AF_XDP

  IPPROTO_IP
  IPPROTO_IPV6
  IPPROTO_TCP
  IPPROTO_UDP
  IPPROTO_SCTP
  IPPROTO_UDPLITE

  SOCK_STREAM
  SOCK_DGRAM
  SOCK_SEQPACKET
  SOCK_RAW
  SOCK_RDM

  SOCK_NONBLOCK
  SOCK_CLOEXEC))

  (,(compilation-target? js)
   (def sockets
     (##inline-host-expression
      "@host2foreign@(@foreign2host@(@1@)(@foreign2host@(@2@), @os_fs@, @foreign2host@(@3@)))"
      (include-js "socket.js") __devices (include-js "socket-proxy.js")))

   ;; These return a negative error number like system calls. The arguments and the result are
   ;; converted. When the result is a promise, only the current thread waits for it.
   (defsyntax-case defsocket-calls ()
     ((_ (proc name) ...)
      (with-syntax (((code ...)
                     (map (lambda (name)
                            (string-append "@host2scm@((...args) => @foreign2host@(@1@)."
                                           (stx-e name) "(...args))"))
                          #'(name ...))))
        #'(begin
            (def proc (##inline-host-expression code sockets))
            ...))))
   (defsocket-calls
     (js-socket-use-proxy "useProxy")
     (js-socket-socket "socket")
     (js-socket-bind "bind")
     (__listen "listen")
     (js-socket-accept "accept")
     (js-socket-connect "connect")
     (__shutdown "shutdown")
     (js-socket-getname "getname")
     (js-socket-lookup "lookup"))

   ;; for browsers, see gerbil/js/socket-proxy
   (def (use-proxy!)
     (js-socket-use-proxy (getenv "GERBIL_SOCKET_PROXY" #f)
                          (getenv "GERBIL_SOCKET_TOKEN" #f)))
   (def (__socket domain type proto)
     (use-proxy!)
     (js-socket-socket domain type proto))

   (def (__bind fd (sa : sockaddr))
     (js-socket-bind fd sa.family sa.port sa.bytes))
   (def (__connect fd (sa : sockaddr))
     (js-socket-connect fd sa.family sa.port sa.bytes))

   ;; set sa to the address, unless there is an error
   (def (__getname fd which (sa : sockaddr))
     (let (result (js-socket-getname fd which))
       (cond
        ((fixnum? result) result)
        (else
         (set! sa.family (vector-ref result 0))
         (set! sa.port (vector-ref result 1))
         (set! sa.bytes (vector-ref result 2))
         0))))
   (def (__getpeername fd sa)
     (__getname fd "remote" sa))
   (def (__getsockname fd sa)
     (__getname fd "local" sa))

   (def (__accept fd sa)
     (let (fd (js-socket-accept fd))
       (when (fx>= fd 0)
         (__getname fd "remote" sa))
       fd))
   (def (__accept4 fd sa flags)
     (__accept fd sa))

   ;; These never wait. There are no flags.
   (def (__send fd input start count flags)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).send(@scm2host@(@2@), @3@.@elems@, @scm2host@(@4@), @scm2host@(@5@)))"
      sockets fd input start count))
   (def (__recv fd output start count flags)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).recv(@scm2host@(@2@), @3@.@elems@, @scm2host@(@4@), @scm2host@(@5@)))"
      sockets fd output start count))
   (def (__sendto fd input start count flags (sa : sockaddr))
     (let ((family sa.family) (port sa.port) (bytes sa.bytes))
       (##inline-host-expression
        "@host2scm@(@foreign2host@(@1@).sendto(@scm2host@(@2@), @3@.@elems@, @scm2host@(@4@), @scm2host@(@5@), @scm2host@(@6@), @scm2host@(@7@), @8@.@elems@))"
        sockets fd input start count family port bytes)))
   (def (__recvfrom fd output start count flags sa)
     (let (result
           (##inline-host-expression
            "@host2scm@(@foreign2host@(@1@).recvfrom(@scm2host@(@2@), @3@.@elems@, @scm2host@(@4@), @scm2host@(@5@)))"
            sockets fd output start count))
       (when (fx>= result 0)
         (__getname fd "sender" sa))
       result))

   ;; => a list of u8vectors, or a string for an error
   (def (socket-lookup-host (host : :string))
     (use-proxy!)
     (let (result (js-socket-lookup host))
       (if (vector? result)
         (vector->list result)
         result)))

   ;; the numbers of linux; socket.js has them too
   (def-consts
     (SHUT_RD 0) (SHUT_WR 1) (SHUT_RDWR 2)
     (AF_UNIX 1) (AF_LOCAL 1) (AF_INET 2) (AF_INET6 10)
     (IPPROTO_IP 0) (IPPROTO_TCP 6) (IPPROTO_UDP 17) (IPPROTO_IPV6 41)
     (SOCK_STREAM 1) (SOCK_DGRAM 2) (SOCK_NONBLOCK 2048) (SOCK_CLOEXEC 524288))))

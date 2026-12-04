;;; -*- Gerbil -*-
;;; © vyzo
;;; OS Socket Devices
(import :std/ffi
        :std/error
        :std/sync/atomic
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
            (else (void)))))
    (:- (__make-os-device-from-fd
         'socket fd direction
         (lambda (raw fd dir)
           (SocketDevice raw fd dir domain type proto #f #f)))
        SocketDevice)))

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
    (unless (fx= (fxand (__device-dir sock) dir) 0)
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
    (do-syscall (__bind sock.fd sa))
    (set! sock.local #f)
    (void)))

(def (socket-device-listen (sock : SocketDevice) (backlog : :fixnum))
  => :void
  (do-check-device-input socket-device-listen sock
    (do-syscall (__listen sock.fd backlog))
    (void)))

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
        (__make-os-device-from-fd
         'socket fd DIRECTION-INOUT
         (lambda (raw fd dir)
           (SocketDevice raw fd dir
                         sock.domain sock.type sock.proto
                         #f sa)))))))

(def (socket-device-connect (sock : SocketDevice) (sa : sockaddr))
  => :fixnum
  (:- (do-check-device-output socket-device-connect sock
        ;; Invalidate cached peer/local sockaddr on connect.
        (set! sock.remote #f)
        (set! sock.local #f)
        ;; Never retry non-blocking connect(2) on EINTR: the kernel continues the
        ;; handshake asynchronously and retrying raises EALREADY (Model 56).
        (let ((r (__connect sock.fd sa)))
          (if (not (fxnegative? r))
            r
            (let ((errno (fx- r)))
              (cond
               ((fx= errno EINTR)
                (fx- EINPROGRESS))
               ((or (fx= errno EINPROGRESS) (fx= errno EWOULDBLOCK) (fx= errno EAGAIN))
                r)
               (else
                (raise-socket-connect-error __connect errno args: [sock.fd sa])))))))
      :fixnum))

(def (socket-device-send (sock        : SocketDevice)
                         (input       : :u8vector)
                         (input-start : :fixnum)
                         (input-end   : :fixnum)
                         (flags       : :fixnum))
  => :fixnum
  (check-device-buffer-range! socket-device-send input input-start input-end)
  (:- (do-check-device-output socket-device-send sock
        (do-syscall (__send sock.fd input input-start (fx- input-end input-start) flags)
                    EAGAIN EWOULDBLOCK))
      :fixnum))

(def (socket-device-recv (sock         : SocketDevice)
                         (output       : :u8vector)
                         (output-start : :fixnum)
                         (output-end   : :fixnum)
                         (flags        : :fixnum))
  => :fixnum
  (check-device-buffer-range! socket-device-recv output output-start output-end)
  (:- (do-check-device-input socket-device-recv sock
        (do-syscall (__recv sock.fd output output-start (fx- output-end output-start) flags)
                    EAGAIN EWOULDBLOCK))
      :fixnum))

(def (socket-device-sendto (sock        : SocketDevice)
                           (input       : :u8vector)
                           (input-start : :fixnum)
                           (input-end   : :fixnum)
                           (flags       : :fixnum)
                           (peer        : sockaddr))
  => :fixnum
  (check-device-buffer-range! socket-device-sendto input input-start input-end)
  (:- (do-check-device-output socket-device-sendto sock
        (do-syscall (__sendto sock.fd input input-start (fx- input-end input-start) flags peer)
                    EAGAIN EWOULDBLOCK))
      :fixnum))

(def (socket-device-recvfrom (sock         : SocketDevice)
                             (output       : :u8vector)
                             (output-start : :fixnum)
                             (output-end   : :fixnum)
                             (flags        : :fixnum)
                             (peer         : sockaddr))
  => :fixnum
  (check-device-buffer-range! socket-device-recvfrom output output-start output-end)
  (:- (do-check-device-input socket-device-recvfrom sock
        (do-syscall (__recvfrom sock.fd output output-start (fx- output-end output-start) flags peer)
                    EAGAIN EWOULDBLOCK))
      :fixnum))

;; TODO sendmsg recvmsg

(def (socket-device-getpeername (sock : SocketDevice))
  => sockaddr
  (cond
   ((struct-atomic-ref SocketDevice sock remote acquire)
    => (lambda (sa) (:- sa sockaddr)))
   (else
    (:- (do-check-device-open socket-device-getpeername sock
          (let (sa (make-sockaddr))
            (do-syscall (__getpeername sock.fd sa))
            (:- (or (struct-atomic-cas! SocketDevice sock remote #f sa acquire-release)
                    sa)
                sockaddr)))
        sockaddr))))

(def (socket-device-getsockname (sock : SocketDevice))
  => sockaddr
  (cond
   ((struct-atomic-ref SocketDevice sock local acquire)
    => (lambda (sa) (:- sa sockaddr)))
   (else
    (:- (do-check-device-open socket-device-getsockname sock
          (let (sa (make-sockaddr))
            (do-syscall (__getsockname sock.fd sa))
            (:- (or (struct-atomic-cas! SocketDevice sock local #f sa acquire-release)
                    sa)
                sockaddr)))
        sockaddr))))

(C-ffi-macrology)
(C-include "<sys/types.h>"
           "<sys/socket.h>"
           "<netinet/in.h>"
           "<netinet/ip.h>"
           "<netinet/tcp.h>"
           "<arpa/inet.h>"
           "<sys/un.h>"
           "<errno.h>"
           "<stdint.h>"
           "<string.h>")

(C-declare #<<END-C
static int64_t ffi_os_send (int fd, ___SCMOBJ buf, int64_t start, int64_t count, int flags)
{
  ___SCMOBJ ___temp;
  if (!___U8VECTORP (buf) || start < 0 || count < 0) {
    return -EINVAL;
  }
  size_t len = (size_t)U8_LEN (buf);
  if ((uint64_t)start > (uint64_t)len || (uint64_t)count > (uint64_t)(len - (size_t)start)) {
    return -EINVAL;
  }
  ssize_t r = send (fd, (const void *)(U8_DATA (buf) + (size_t)start), (size_t)count, flags);
  return (r < 0) ? (int64_t)(-errno) : (int64_t)r;
}

static int64_t ffi_os_recv (int fd, ___SCMOBJ buf, int64_t start, int64_t count, int flags)
{
  ___SCMOBJ ___temp;
  if (!___U8VECTORP (buf) || start < 0 || count < 0) {
    return -EINVAL;
  }
  size_t len = (size_t)U8_LEN (buf);
  if ((uint64_t)start > (uint64_t)len || (uint64_t)count > (uint64_t)(len - (size_t)start)) {
    return -EINVAL;
  }
  ssize_t r = recv (fd, (void *)(U8_DATA (buf) + (size_t)start), (size_t)count, flags);
  return (r < 0) ? (int64_t)(-errno) : (int64_t)r;
}
END-C
)

(def-C-syscall (__socket (domain :- :fixnum)
                         (type   :- :fixnum)
                         (proto  :- :fixnum))
  "socket(___arg1, ___arg2, ___arg3)")

(def-C-syscall (__shutdown (fd  :- :fixnum)
                           (how :- :fixnum))
  "shutdown(___arg1, ___arg2)")

(cond-expand
 ((or darwin bsd)
  ;; Darwin/BSD require the socklen_t argument to match sa_len rather than the
  ;; enclosing sockaddr union size; validate sa_len against the backing u8vector.
  (def-C-syscall (__bind (fd   :- :fixnum)
                         (addr :- sockaddr))
    "({ size_t _cap = (size_t)___U8VECTORSIZE(___ARG2);
        (_cap >= sizeof(struct sockaddr) && ___arg2->sa_len >= 2 && (size_t)___arg2->sa_len <= _cap)
          ? bind(___arg1, ___arg2, (socklen_t)___arg2->sa_len)
          : (errno = EINVAL, -1); })")

  (def-C-syscall (__connect (fd   :- :fixnum)
                            (addr :- sockaddr))
    "({ size_t _cap = (size_t)___U8VECTORSIZE(___ARG2);
        (_cap >= sizeof(struct sockaddr) && ___arg2->sa_len >= 2 && (size_t)___arg2->sa_len <= _cap)
          ? connect(___arg1, ___arg2, (socklen_t)___arg2->sa_len)
          : (errno = EINVAL, -1); })"))
 (else
  (def-C-syscall (__bind (fd   :- :fixnum)
                         (addr :- sockaddr))
    "bind(___arg1, ___arg2, (socklen_t)___U8VECTORSIZE(___ARG2))")

  (def-C-syscall (__connect (fd   :- :fixnum)
                            (addr :- sockaddr))
    "connect(___arg1, ___arg2, (socklen_t)___U8VECTORSIZE(___ARG2))")))

(def-C-syscall (__listen (fd      :- :fixnum)
                         (backlog :- :fixnum))
  "listen(___arg1, ___arg2)")

(def-C-syscall (__accept (fd :- :fixnum)
                         (sa :- sockaddr))
  "({socklen_t len = (socklen_t)___U8VECTORSIZE(___ARG2); accept(___arg1, ___arg2, &len);})")

(cond-expand
  (linux
   (def-C-syscall (__accept4 (fd    :- :fixnum)
                             (sa    :- sockaddr)
                             (flags :- :fixnum))
     "({socklen_t len = (socklen_t)___U8VECTORSIZE(___ARG2); accept4(___arg1, ___arg2, &len, ___arg3);})")))

(def-C-lambda (__send (fd : int) (input : scheme-object) (start : int64) (count : int64) (flags : int))
  => int64
  "ffi_os_send")

(def-C-lambda (__recv (fd : int) (output : scheme-object) (start : int64) (count : int64) (flags : int))
  => int64
  "ffi_os_recv")

(cond-expand
 ((or darwin bsd)
  (def-C-syscall (__sendto (fd      :- :fixnum)
                           (input   :- :u8vector)
                           (start   :- :fixnum)
                           (count   :- :fixnum)
                           (flags   :- :fixnum)
                           (dest    :- sockaddr))
    "({ ___SCMOBJ ___temp;
        size_t _blen = ___U8VECTORP(___ARG2) ? (size_t)___U8VECTORSIZE(___ARG2) : 0;
        size_t _acap = (size_t)___U8VECTORSIZE(___ARG6);
        (___U8VECTORP(___ARG2) && ___arg3 >= 0 && ___arg4 >= 0 &&
         (size_t)___arg3 <= _blen && (size_t)___arg4 <= _blen - (size_t)___arg3 &&
         _acap >= sizeof(struct sockaddr) && ___arg6->sa_len >= 2 && (size_t)___arg6->sa_len <= _acap)
          ? sendto(___arg1, (void*)(___arg2 + ___arg3), (size_t)___arg4, ___arg5, ___arg6, (socklen_t)___arg6->sa_len)
          : (errno = EINVAL, -1); })"))
 (else
  (def-C-syscall (__sendto (fd      :- :fixnum)
                           (input   :- :u8vector)
                           (start   :- :fixnum)
                           (count   :- :fixnum)
                           (flags   :- :fixnum)
                           (dest    :- sockaddr))
    "({ ___SCMOBJ ___temp;
        size_t _blen = ___U8VECTORP(___ARG2) ? (size_t)___U8VECTORSIZE(___ARG2) : 0;
        (___U8VECTORP(___ARG2) && ___arg3 >= 0 && ___arg4 >= 0 &&
         (size_t)___arg3 <= _blen && (size_t)___arg4 <= _blen - (size_t)___arg3)
          ? sendto(___arg1, (void*)(___arg2 + ___arg3), (size_t)___arg4, ___arg5, ___arg6, (socklen_t)___U8VECTORSIZE(___ARG6))
          : (errno = EINVAL, -1); })")))

(def-C-syscall (__recvfrom (fd      :- :fixnum)
                           (input   :- :u8vector)
                           (start   :- :fixnum)
                           (count   :- :fixnum)
                           (flags   :- :fixnum)
                           (src     :- sockaddr))
  "({ ___SCMOBJ ___temp;
      ssize_t _res;
      size_t _blen = ___U8VECTORP(___ARG2) ? (size_t)___U8VECTORSIZE(___ARG2) : 0;
      size_t _cap = (size_t)___U8VECTORSIZE(___ARG6);
      socklen_t len = (socklen_t)_cap;
      if (___U8VECTORP(___ARG2) && ___arg3 >= 0 && ___arg4 >= 0 &&
          (size_t)___arg3 <= _blen && (size_t)___arg4 <= _blen - (size_t)___arg3) {
        _res = recvfrom(___arg1, (void*)(___arg2 + ___arg3), (size_t)___arg4, ___arg5, ___arg6, &len);
        if (_res >= 0 && (size_t)len < _cap) {
          memset((unsigned char*)___arg6 + (size_t)len, 0, _cap - (size_t)len);
        }
      } else {
        errno = EINVAL; _res = -1;
      }
      _res; })")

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
  SOCK_CLOEXEC)

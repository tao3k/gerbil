;;; -*- Gerbil -*-
;;; © vyzo
;;; datagram sockets
(import :std/error
        :std/os/error
        :std/os/device
        :std/os/socket
        (only-in :std/os/sockopt MSG_DONTWAIT)
        :std/os/sockaddr
        :std/net/address
        :std/sync/atomic
        :std/sync/rwlock
        ./types
        ./sockaddr
        ./basic)
(export #t)

(def (datagram-socket-recvfrom (sock         : datagram-socket)
                               (peer         : :box)
                               (output       : :u8vector)
                               (output-start : :fixnum)
                               (output-end   : :fixnum)
                               (flags        : :fixnum))
  => :fixnum
  (do-with-read-lock sock.lock
    (let ((sa (sockaddr))
          (snapped-timeo sock.timeo-in)
          (deadline #f))
      (let loop ()
        => :fixnum
        (let (rd (socket-device-recvfrom sock.dev output output-start output-end flags sa))
          (if (fx< rd 0)
            (errno-case rd
              ((EWOULDBLOCK EAGAIN)
               (if (not (fx= (fxand flags MSG_DONTWAIT) 0))
                 0
                 (begin
                   (when (or (not deadline) (not (eq? sock.timeo-in snapped-timeo)))
                     (set! snapped-timeo sock.timeo-in)
                     (set! deadline (device-timeout snapped-timeo)))
                   (if (__basic-socket-wait-input!/deadline sock deadline)
                     (loop)
                     (raise-timeout datagram-socket-recvfrom "recv timeout")))))
              (else
               (raise-os-error datagram-socket-recvfrom rd)))
            (let (addr (sockaddr->address sa))
              (box-set! peer addr)
              rd)))))))

(def (datagram-socket-sendto (sock        : datagram-socket)
                             (peer        : Address)
                             (input       : :u8vector)
                             (input-start : :fixnum)
                             (input-end   : :fixnum)
                             (flags       : :fixnum))
  => :fixnum
  (let* ((ep (resolve->endpoint peer))
         (sa (address->sockaddr ep)))
    (do-with-read-lock sock.lock
      (let ((snapped-timeo sock.timeo-out)
            (deadline #f))
        (let loop ()
          => :fixnum
          (let (wr (socket-device-sendto sock.dev input input-start input-end flags sa))
            (if (fx< wr 0)
              (errno-case wr
                ((EWOULDBLOCK EAGAIN)
                 (if (not (fx= (fxand flags MSG_DONTWAIT) 0))
                   0
                   (begin
                     (when (or (not deadline) (not (eq? sock.timeo-out snapped-timeo)))
                       (set! snapped-timeo sock.timeo-out)
                       (set! deadline (device-timeout snapped-timeo)))
                     (if (__basic-socket-wait-output!/deadline sock deadline)
                       (loop)
                       (raise-timeout datagram-socket-sendto "send timeout")))))
                (else
                 (raise-os-error datagram-socket-sendto wr)))
              wr)))))))

(def (datagram-socket-connect (sock : datagram-socket)
                              (peer : Address))
  => :void
  (let* ((ep (resolve->endpoint peer))
         (sa (address->sockaddr ep)))
    (do-with-write-lock sock.lock
      (let (errno (socket-device-connect sock.dev sa))
        (when (fx< errno 0)
          (raise-os-error datagram-socket-connect errno))
        (struct-atomic-set! SocketDevice sock.dev remote #f release)
        (struct-atomic-set! SocketDevice sock.dev local #f release)
        (struct-atomic-set! basic-socket sock remote ep release)
        (struct-atomic-set! basic-socket sock local #f release)))))

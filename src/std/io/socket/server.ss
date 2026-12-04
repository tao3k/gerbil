;;; -*- Gerbil -*-
;;; © vyzo
;;; server sockets
(import :std/error
        :std/os/error
        :std/os/device
        :std/os/socket
        :std/os/sockopt
        :std/sync/rwlock
        ../interface
        ./types
        ./basic)
(export #t)

(def (server-socket-accept (sock : basic-server-socket))
  => StreamSocket
  (let ((cli
         (do-with-read-lock sock.lock
           (let ((snapped-timeo sock.timeo-in)
                 (deadline #f))
             (let loop ()
               => SocketDevice
               (let (errno-or-cli (socket-device-accept sock.dev))
                 (if (fixnum? errno-or-cli)
                   (errno-case errno-or-cli
                     ((EWOULDBLOCK EAGAIN)
                      (when (or (not deadline) (not (eq? sock.timeo-in snapped-timeo)))
                        (set! snapped-timeo sock.timeo-in)
                        (set! deadline (device-timeout snapped-timeo)))
                      (if (__basic-socket-wait-input!/deadline sock deadline)
                        (loop)
                        (raise-timeout server-socket-accept "accept timeout")))
                     (else
                      (raise-os-error server-socket-accept errno-or-cli)))
                   (: errno-or-cli SocketDevice)))))
           :- SocketDevice)))
    (using (cli :- SocketDevice)
      (let ((ok? #f))
        (:- (unwind-protect
              (begin
                (when (or (fx= cli.domain AF_INET)
                          (fx= cli.domain AF_INET6))
                  (socket-device-setsockopt cli IPPROTO_TCP.TCP_NODELAY 1))
                (let ((stream (StreamSocket (make-stream-socket cli))))
                  (set! ok? #t)
                  stream))
              (unless ok?
                (ignore-errors (device-close cli))))
            StreamSocket)))))

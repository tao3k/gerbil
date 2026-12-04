;;; -*- Gerbil -*-
;;; © vyzo
;;; basic client socket functionality
(import :std/error
        :std/os/error
        :std/os/device
        :std/os/socket
        (only-in :std/os/sockopt MSG_DONTWAIT)
        :std/sync/rwlock
        ./types
        ./basic)
(export #t)

(def (client-socket-recv (sock         : basic-client-socket)
                         (output       : :u8vector)
                         (output-start : :fixnum)
                         (output-end   : :fixnum)
                         (flags        : :fixnum))
  => :fixnum
  (do-with-read-lock sock.lock
    (let ((snapped-timeo sock.timeo-in)
          (deadline #f))
      (let loop ()
        (let (rd (socket-device-recv sock.dev output output-start output-end flags))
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
                     (raise-timeout client-socket-recv "recv timeout")))))
              (else
               (raise-os-error client-socket-recv rd)))
            rd))))))

(def (client-socket-send (sock        : basic-client-socket)
                         (input       : :u8vector)
                         (input-start : :fixnum)
                         (input-end   : :fixnum)
                         (flags       : :fixnum))
  => :fixnum
  (do-with-read-lock sock.lock
    (let ((snapped-timeo sock.timeo-out)
          (deadline #f))
      (let loop ()
        (let (wr (socket-device-send sock.dev input input-start input-end flags))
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
                     (raise-timeout client-socket-send "send timeout")))))
              (else
               (raise-os-error client-socket-send wr)))
            wr))))))

;;; -*- Gerbil -*-
;;; © vyzo
;;; SSL Server
(export #t)
(import :std/error
        :std/interface
        :std/io/interface
        :std/io/socket/types
        :std/io/socket/server
        :std/io/socket/basic
        :std/io/socket/api
        :std/os/device
        (only-in :std/os/sockopt SockOpt)
        :std/net/address/types
        :std/time/timeout
        :std/sync/rwlock
        ./interface
        ./libssl
        ./error
        ./socket)
(cond-expand
  (,(compilation-target? C)
   (import :std/ffi))
  (,(compilation-target? js)
   (import (only-in :std/crypto/evp check-pointer))))

(def (ssl-listen (addr :  InetAddress)
                 (ctx  :~ SSL_CTX? :- :foreign)
                 backlog:  (backlog  : :fixnum := default-listen-backlog)
                 sockopts: (sockopts : (AList SockOpt :t) := default-listen-sockopts))
  => ServerSocket
  (let* ((srvsock (tcp-listen addr backlog: backlog sockopts: sockopts))
         (sslsock (__ssl-socket-from-server-socket
                   (&interface-instance-object srvsock)
                   ctx)))
    (ServerSocket sslsock)))

(implement ServerSocket ssl-server-socket
  (accept
   (lambda (self)
     (let (clisock (server-socket-accept self))
       (ssl-server-upgrade clisock self.ctx)))))

(def (ssl-server-upgrade (clisock : StreamSocket)
                         (ctx      :~ SSL_CTX? :- :foreign)
                         timeout: (timeo : IOTimeout := default-connect-timeout))
  => StreamSocket
  (let* ((deadline (timeout->deadline timeo))
         (ssl (check-pointer ssl-server-upgrade (SSL_new ctx))))
    (using (sslsock (__ssl-socket-from-stream-socket
                     (&interface-instance-object clisock)
                     ssl)
                    : ssl-socket)
      (set! sslsock.timeo-in deadline)
      (set! sslsock.timeo-out deadline)
      (try
       (with-ssl-result (SSL_set_fd ssl sslsock.dev.fd sslsock.diagnostic))
       (ssl-server-handshake sslsock)
       (catch (e)
         (foreign-release! ssl)
         (clisock.close)
         (raise e)))
      (set! sslsock.timeo-in #f)
      (set! sslsock.timeo-out #f)
      (StreamSocket sslsock))))

(def (ssl-server-handshake (sock : ssl-socket))
  (do-with-read-lock sock.lock
    (let loop ()
      (do-check-device-direction ssl-server-handshake sock.dev DIRECTION-INOUT
        (let (result (SSL_accept sock.ssl sock.diagnostic))
          (cond
           ((and (fixnum? result) (fx> result 0)) (void))
           ((eq? result SSL_ERROR_WANT_READ)
            (if (__basic-socket-wait-input! sock)
              (loop)
              (raise-timeout ssl-accept "receive timeout")))
           ((eq? result SSL_ERROR_WANT_WRITE)
            (if (__basic-socket-wait-output! sock)
              (loop)
              (raise-timeout ssl-accept "send timeout")))
           (else
            (if (ssl-local-error? result)
              (raise-ssl-error ssl-accept result)
              (raise-ssl-handshake-error ssl-accept result)))))))))

;;; -*- Gerbil -*-
;;; © vyzo
;;; SSL Server
(export #t)
(import :std/error
        :std/interface
        :std/ffi
        :std/io/interface
        :std/io/socket/types
        :std/io/socket/server
        :std/io/socket/basic
        :std/io/socket/api
        :std/os/device
        :std/net/address/types
        :std/time/timeout
        :std/sync/atomic
        :std/sync/rwlock
        ./interface
        ./libssl
        ./error
        ./socket)

(def (ssl-listen (addr  : InetAddress)
                 (ctx   :~ SSL_CTX? :- :foreign)
                 backlog:  (backlog  : :fixnum := default-listen-backlog)
                 sockopts: (sockopts : :list := default-listen-sockopts))
  => ServerSocket
  (let* ((srvsock (tcp-listen addr backlog: backlog sockopts: sockopts))
         (sslsock (__ssl-socket-from-server-socket
                   (&interface-instance-object srvsock)
                   ctx)))
    (ServerSocket sslsock)))

(implement ServerSocket ssl-server-socket
  (accept
   (lambda (self)
     (let ((clisock (server-socket-accept self))
           (ok? #f))
       (using (clisock clisock : StreamSocket)
         (:- (unwind-protect
               (let ((res (ssl-server-upgrade clisock self.ctx)))
                 (set! ok? #t)
                 res)
               (unless ok?
                 (ignore-errors (clisock.close))))
             StreamSocket))))))

(def (ssl-server-upgrade (clisock : StreamSocket)
                         (ctx      :~ SSL_CTX? :- :foreign)
                         timeout: (timeo : IOTimeout := default-connect-timeout))
  => StreamSocket
  (let ((raw (&interface-instance-object clisock)))
    (when (ssl-socket? raw)
      (raise-bad-argument ssl-server-upgrade "non-SSL stream socket" clisock))
    (let* ((deadline (timeout->deadline timeo))
           (ssl (check-pointer ssl-server-upgrade (SSL_new ctx)))
           (sslsock #f)
           (ok? #f))
      (:- (unwind-protect
            (begin
              (set! sslsock (__ssl-socket-from-stream-socket raw ssl))
              (using (sslsock sslsock : ssl-socket)
                (let ((saved-in sslsock.timeo-in)
                      (saved-out sslsock.timeo-out))
                  (do-with-write-lock sslsock.lock
                    (do-check-device-direction ssl-server-upgrade sslsock.dev DIRECTION-INOUT
                      (set! sslsock.timeo-in deadline)
                      (set! sslsock.timeo-out deadline)
                      (with-ssl-result (SSL_set_fd ssl sslsock.dev.fd))))
                  (ssl-server-handshake sslsock)
                  (do-with-write-lock sslsock.lock
                    (begin
                      (set! sslsock.timeo-in (or saved-in !NoTimeout))
                      (set! sslsock.timeo-out (or saved-out !NoTimeout)))))
                (let ((res (StreamSocket sslsock)))
                  (set! ok? #t)
                  res)))
            (unless ok?
              (let ((claimed (if sslsock
                               (struct-atomic-swap! ssl-socket sslsock ssl #f acquire-release)
                               ssl)))
                (when claimed
                  (ignore-errors (foreign-release! claimed))))
              (ignore-errors (clisock.close))))
          StreamSocket))))

(def (ssl-server-handshake (sock : ssl-socket))
  (do-with-read-lock sock.lock
    (let loop ()
      (do-check-device-direction ssl-server-handshake sock.dev DIRECTION-INOUT
        (let ((ssl (struct-atomic-ref ssl-socket sock ssl acquire)))
          (do-check-ssl-open ssl-server-handshake ssl
            (let (result (do-with-lock sock.ssl-mx (SSL_accept ssl)))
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
                  (raise-ssl-handshake-error ssl-accept result)))))))))))

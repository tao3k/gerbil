;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Socket syscall and connect error regressions
(import :std/test
        :std/error
        :std/os/error
        :std/os/socket
        :std/net/address
        :std/io
        :std/io/tempfile
        :std/time/timeout)
(export socket-connect-test socket-io-test)

(def socket-connect-test
  (test-suite "source connect errors"
    (test-case "immediate Unix failure retains errno and source context"
      (call-with-temporary-directory "connect-error"
        (lambda (dir)
          (let (error (with-catch values
                         (lambda () (unix-connect (UnixAddress (path-expand "missing" dir))))))
            (check error ? SocketConnectError?)
            (check error ? OSError?)
            (check error ? IOError?)
            (check (OSError-errno error) => ENOENT)
            (check (car (Error-irritants error)) => '__connect)
            (check (Error-where error) ? string?)))))
    (test-case "asynchronous refused TCP failure retains errno"
      (let* ((listener (tcp-listen (InetAddress localhost4 0)))
             (address (ServerSocket-address listener)))
        (ServerSocket-close listener)
        (let (error (with-catch values (lambda () (tcp-connect address (IOTimeout 2)))))
          (check error ? SocketConnectError?)
          (check error ? IOError?)
          (check (OSError-errno error) => ECONNREFUSED)
          (check (car (Error-irritants error)) => 'connect)
          (check (Error-where error) ? string?))))
    (test-case "nonblocking accept pending survives until a client connects"
      (let* ((listener (tcp-listen (InetAddress localhost4 0)))
             (address (ServerSocket-address listener))
             (server (spawn (lambda () (ServerSocket-accept listener))))
             (_ (thread-sleep! 0.01))
             (client (tcp-connect address (IOTimeout 2)))
             (peer (thread-join! server)))
        (Socket-close peer)
        (Socket-close client)
        (ServerSocket-close listener)))
    (test-case "custom syscall raiser preserves EINTR and pending handling"
      (for-each
       (lambda (pending)
         (let (calls 0)
           (def (connect-result)
             (set! calls (fx+ calls 1))
             (if (fx= calls 1) (fx- EINTR) (fx- pending)))
           (check (do-syscall (connect-result) raise: raise-socket-connect-error
                    EINPROGRESS EWOULDBLOCK EAGAIN)
                  => (fx- pending))
           (check calls => 2)))
       [EINPROGRESS EWOULDBLOCK EAGAIN]))))

(def socket-io-test
  (test-suite "socket syscall IO"
    (test-case "UDP peer addresses do not depend on payload buffer size"
      (let (server (udp-socket (InetAddress localhost4 0)))
        (unwind-protect
          (let (client (udp-socket (InetAddress localhost4 0)))
            (unwind-protect
              (begin
                (Socket-set-input-timeout! server (IOTimeout 2))
                (Socket-set-input-timeout! client (IOTimeout 2))
                (for-each
                 (lambda (size)
                   (let ((input (make-u8vector (max 1 size) 42))
                         (output (make-u8vector (max 1 size) 0))
                         (peer (box #f)))
                     (check (DatagramSocket-sendto client (Socket-address server)
                              input 0 size)
                            => size)
                     (check (DatagramSocket-recvfrom server peer output 0 size) => size)
                     (check (address->string (unbox peer))
                            => (address->string (Socket-address client)))
                     (when (> size 0)
                       (check output => input))))
                 [0 1 256])
                (DatagramSocket-connect client (Socket-address server))
                (DatagramSocket-connect server (Socket-address client))
                (let (buffer (make-u8vector 3 0))
                  (check (DatagramSocket-send client '#u8(99 42 99) 1 2) => 1)
                  (check (DatagramSocket-recv server buffer 1 2) => 1)
                  (check buffer => '#u8(0 42 0))))
              (Socket-close client)))
          (Socket-close server))))
    (test-case "sending to a peer-closed TCP socket raises IOError without SIGPIPE"
      (let* ((listener (tcp-listen (InetAddress localhost4 0)))
             (address (ServerSocket-address listener)))
        (unwind-protect
          (let* ((server (spawn (lambda () (ServerSocket-accept listener))))
                 (client (tcp-connect address (IOTimeout 2)))
                 (peer (thread-join! server)))
            (unwind-protect
              (begin
                (Socket-close peer)
                (Socket-set-output-timeout! client (IOTimeout 2))
                (let ((payload (make-u8vector 4096 65)))
                  (let loop ((i 0))
                    (let ((res (with-catch values
                                 (lambda ()
                                   (StreamSocket-send client payload)
                                   #f))))
                      (cond
                       ((OSError? res)
                        (check (or (= (OSError-errno res) EPIPE)
                                   (= (OSError-errno res) ECONNRESET))
                               => #t))
                       ((< i 64)
                        (thread-sleep! 0.005)
                        (loop (+ i 1)))
                       (else
                        (check res ? OSError?)))))))
              (Socket-close client)))
          (ServerSocket-close listener))))))

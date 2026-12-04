;;; -*- Gerbil -*-
;;; Offline loopback SOCKS v4/4a/5 lifecycle, half-close, framing, and SSRF tests
(import :std/test
        :std/error
        :std/io
        :std/io/bio/cache
        :std/net/address
        (only-in :std/os/socket SHUT_WR)
        :std/sync/barrier
        ./api)
(export socks-loopback-test)

(def socks-loopback-test
  (test-suite "SOCKS loopback lifecycle and protocol tests"
    (test-case "two-phase accept+close wakes blocked accept without deadlock"
      (let* ((srv (start-socks-server! (InetAddress localhost4 0) allow-bind: #t))
             (addr (ServerSocket-address (SocksServer-sock srv))))
        (unwind-protect
          (let* ((proxy (socks-proxy addr 'SOCKS5))
                 (bound (SOCKS-bind proxy))
                 (accepter
                  (spawn/name 'socks-blocked-accept
                    (lambda ()
                      (with-catch (lambda (e) 'woke)
                        (lambda ()
                          (ServerSocket-accept bound)
                          'accepted))))))
            (thread-sleep! 0.05)
            (ServerSocket-close bound)
            (check (thread-join! accepter 2.0 'hung) => 'woke)
            ;; Closing SOCKS proxy prevents subsequent use; closing again is idempotent
            (let ((p2 (socks-proxy addr 'SOCKS5)))
              (Closer-close p2)
              (Closer-close p2)
              (check-exception (SOCKS-bind p2) Closed?)))
          (stop-socks-server! srv))))

    (test-case "coordinated bidirectional half-close drains opposite direction cleanly"
      (let* ((srv (start-socks-server! (InetAddress localhost4 0) allow-bind: #t))
             (addr (ServerSocket-address (SocksServer-sock srv))))
        (unwind-protect
          (let* ((proxy (socks-proxy addr 'SOCKS5))
                 (bound (SOCKS-bind proxy))
                 (bind-addr (ServerSocket-address bound))
                 (peer (tcp-connect (InetAddress localhost4 (InetAddress-port bind-addr))))
                 (accepted (ServerSocket-accept bound)))
            (unwind-protect
              (begin
                ;; Verify SOCKS5 BIND 2nd reply carries remote peer address
                (let ((rem (StreamSocket-peer-address accepted)))
                  (check (InetAddress-port rem) => (InetAddress-port (StreamSocket-address peer))))
                ;; Client sends request and half-closes write side (SHUT_WR);
                ;; peer reads request to EOF, then sends full response back.
                (check (StreamSocket-send accepted (string->utf8 "REQ")) => 3)
                (StreamSocket-shutdown accepted SHUT_WR)
                (let ((rbuf (make-u8vector 16)))
                  (check (StreamSocket-recv peer rbuf 0 3) => 3)
                  (check (utf8->string (subu8vector rbuf 0 3)) => "REQ")
                  (check (StreamSocket-recv peer rbuf) => 0))
                ;; Opposite direction must stay open to deliver full response.
                (check (StreamSocket-send peer (string->utf8 "RESPONSE-OK")) => 11)
                (StreamSocket-shutdown peer SHUT_WR)
                (let* ((out (read-all-from-reader (StreamSocket-reader accepted))))
                  (check (utf8->string out) => "RESPONSE-OK")))
              (begin
                (ignore-errors (StreamSocket-close peer))
                (ignore-errors (StreamSocket-close accepted)))))
          (stop-socks-server! srv))))

    (test-case "SOCKS5 fragmented DOMAINNAME reply + pipelined data and SSRF/NUL guards"
      ;; 1. Mock SOCKS5 server sends fragmented ATYP=3 reply followed by pipelined "DATA"
      (let* ((listener (tcp-listen (InetAddress localhost4 0)))
             (laddr (ServerSocket-address listener))
             (srv-th
              (spawn/name 'mock-socks5-domain
                (lambda ()
                  (let ((c (ServerSocket-accept listener)))
                    (unwind-protect
                      (let ((buf (make-u8vector 64)))
                        (StreamSocket-recv c buf 0 3)
                        (StreamSocket-send c #u8(5 0))
                        (StreamSocket-recv c buf)
                        (StreamSocket-send c #u8(5 0))
                        (thread-sleep! 0.01)
                        (let* ((dom (string->utf8 "example.com"))
                               (pkt (u8vector-append #u8(0 3)
                                                     (u8vector (u8vector-length dom))
                                                     dom
                                                     #u8(#x1f #x90)
                                                     (string->utf8 "DATA"))))
                          (StreamSocket-send c pkt)))
                      (ignore-errors (StreamSocket-close c))))))))
        (unwind-protect
          (let* ((proxy (socks-proxy laddr 'SOCKS5))
                 (sock (SOCKS-connect proxy (DNSAddress "example.com" 8080))))
            (unwind-protect
              (let ((buf (make-u8vector 4)))
                (check (StreamSocket-address sock) => (DNSAddress "example.com" 8080))
                (check (StreamSocket-recv sock buf) => 4)
                (check (utf8->string buf) => "DATA"))
              (ignore-errors (StreamSocket-close sock))))
          (begin
            (ignore-errors (ServerSocket-close listener))
            (ignore-errors (thread-join! srv-th 2.0)))))
      ;; 2. SSRF sensitive-host? blocks loopback/unspecified/link-local/IPv4-mapped + SOCKS4a NUL rejected
      (let* ((srv (start-socks-server! (InetAddress localhost4 0) allow-bind: #f))
             (addr (ServerSocket-address (SocksServer-sock srv))))
        (unwind-protect
          (begin
            (for-each
             (lambda (target)
               (let ((p (socks-proxy addr 'SOCKS5)))
                 (check-exception (SOCKS-connect p target) io-error?)))
             (list (InetAddress (IP4Address #u8(127 0 0 1)) 80)
                   (InetAddress (IP4Address #u8(0 0 0 0)) 80)
                   (InetAddress (IP4Address #u8(169 254 169 254)) 80)
                   (InetAddress (IP6Address #u8(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1)) 80)
                   (InetAddress (IP6Address #u8(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0)) 80)
                   (InetAddress (IP6Address #u8(#xfe #x80 0 0 0 0 0 0 0 0 0 0 0 0 0 1)) 80)
                   (InetAddress (IP6Address #u8(0 0 0 0 0 0 0 0 0 0 #xff #xff 127 0 0 1)) 80)))
            ;; SOCKS4a embedded NUL byte rejected client-side
            (let ((p (socks-proxy addr 'SOCKS4a)))
              (check-exception (SOCKS-connect p (DNSAddress "bad\x00;host" 80)) ContractViolation?)))
          (stop-socks-server! srv))))

    (test-case "SMP concurrent abrupt SOCKS clients, stop-socks-server!, and buffer-cache integrity"
      (let* ((vm-cores (##current-vm-processor-count))
             (cores (max 4 vm-cores))
             (nworkers (fx* 2 cores))
             (srv (start-socks-server! (InetAddress localhost4 0) allow-bind: #t))
             (addr (ServerSocket-address (SocksServer-sock srv))))
        (unwind-protect
          (let* ((bar (make-barrier (fx+ nworkers 1)))
                 (workers
                  (let mk ((i 0) (acc []))
                    (if (fx< i nworkers)
                      (mk (fx+ i 1)
                          (cons
                           (spawn/name `(smp-socks-cli ,i)
                             (lambda ()
                               (barrier-post! bar)
                               (barrier-wait! bar)
                               (ignore-errors
                                (let ((c (tcp-connect addr)))
                                  (unwind-protect
                                    (case (fxmodulo i 3)
                                      ((0) (StreamSocket-send c #u8(99 0 0)))
                                      ((1) (void))
                                      (else (StreamSocket-send c #u8(5 1))))
                                    (ignore-errors (StreamSocket-close c)))))
                               'ok))
                           acc))
                      acc))))
            (barrier-post! bar)
            (barrier-wait! bar)
            (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)
            (let* ((socks (socks-proxy addr 'SOCKS5))
                   (bound (SOCKS-bind socks))
                   (cbar (make-barrier (fx+ nworkers 1)))
                   (closers
                    (let mk ((i 0) (acc []))
                      (if (fx< i nworkers)
                        (mk (fx+ i 1)
                            (cons
                             (spawn/name `(smp-socks-close ,i)
                               (lambda ()
                                 (barrier-post! cbar)
                                 (barrier-wait! cbar)
                                 (ignore-errors (ServerSocket-close bound))
                                 'ok))
                             acc))
                        acc))))
              (barrier-post! cbar)
              (barrier-wait! cbar)
              (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) closers)))
          (stop-socks-server! srv))
        (let ((seen (make-hash-table-eq))
              (bufs []))
          (unwind-protect
            (let lp ((i 0))
              (when (fx< i 32)
                (let ((b (buffer-cache.get default-buffer-size)))
                  (check (hash-key? seen b) => #f)
                  (hash-put! seen b #t)
                  (set! bufs (cons b bufs))
                  (lp (fx+ i 1)))))
            (for-each (lambda (b) (buffer-cache.put! b)) bufs)))))))

;;; -*- Gerbil -*-
;;; © vyzo
;;; SOCKS v4/4a/5 server
(import :std/error
        :std/io
        :std/io/bio/buffer
        :std/log
        :std/net/address
        :std/net/address/types
        (only-in :std/os/socket SHUT_WR)
        :std/sync/threads
        :std/time/timeout)
(export start-socks-server! stop-socks-server!
        (struct-out SocksServer))

(deflogger log name: "/net/socks")

(def default-connect-timeout (IOTimeout 3))
(def default-handshake-timeout (IOTimeout 10))
(def default-bind-timeout (IOTimeout 30))
(def proxy-io-timeout (IOTimeout 30))

(defstruct socks-server-state
  ((mx      :- :mutex)
   (closed? :- :boolean)
   (sockets :- HashTable)
   (workers :- HashTable))
  final: #t)

(def (make-socks-state)
  (make-socks-server-state (make-mutex 'socks-server)
                           #f
                           (make-hash-table-eq)
                           (make-hash-table-eq)))

(def (socks-state-register-socket! (state :- socks-server-state) (sock : Closer))
  => :void
  (let ((rejected?
         (do-with-lock state.mx
           (if state.closed?
             #t
             (begin
               (hash-put! state.sockets sock #t)
               #f)))))
    (when rejected?
      (ignore-errors (Closer-close sock))
      (raise-io-closed socks-server "SOCKS server stopped"))))

(def (socks-state-unregister-socket! (state :- socks-server-state) (sock : Closer))
  => :void
  (do-with-lock state.mx
    (hash-remove! state.sockets sock))
  #!void)

(def (socks-state-spawn! (state :- socks-server-state) name thunk)
  (let ((th #f))
    (do-with-lock state.mx
      (unless state.closed?
        (set! th
          (spawn/name name
            (lambda ()
              (unwind-protect
                (thunk)
                (do-with-lock state.mx
                  (hash-remove! state.workers (current-thread)))))))
        (hash-put! state.workers th #t)))
    th))

(defstruct SocksServer
  ((sock   : ServerSocket)
   (thread : :thread)
   (state  : socks-server-state)))

(def (start-socks-server! (addr : InetAddress)
                          allow-bind: (allow-bind? #f))
  => SocksServer
  (let* ((sock (tcp-listen addr))
         (state (make-socks-state))
         (thread
          (spawn/name 'socks-server (cut socks-server sock state allow-bind?))))
    (SocksServer sock thread state)))

(def (stop-socks-server! (server : SocksServer))
  => :void
  (using (state server.state :- socks-server-state)
    (let ((sockets [])
          (workers []))
      (do-with-lock state.mx
        (set! state.closed? #t)
        (set! sockets (hash-keys state.sockets))
        (hash-clear! state.sockets)
        (set! workers (hash-keys state.workers)))
      (ignore-errors (server.sock.close))
      (for-each (lambda (s) (ignore-errors (Closer-close s))) sockets)
      (let ((deadline (+ (##current-time-point) 2.0)))
        (ignore-errors (thread-join! server.thread (max 0.0 (- deadline (##current-time-point))) 'timeout))
        (for-each
         (lambda (th)
           (let ((rem (- deadline (##current-time-point))))
             (when (> rem 0.0)
               (ignore-errors (thread-join! th rem 'timeout)))))
         workers))))
  #!void)

(def (socks-server (sock : ServerSocket) (state :- socks-server-state) allow-bind?)
  (def (loop)
    (let ((cli (sock.accept))
          (handed-off? #f))
      (unwind-protect
        (when (socks-state-spawn! state 'socks-request-handler
                (cut socks-request-handler cli state allow-bind?))
          (set! handed-off? #t))
        (unless handed-off?
          (ignore-errors (StreamSocket-close cli))))
      (when handed-off?
        (loop))))

  (let again ()
    (try
     (loop)
     (catch (Closed? e)
       #!void)
     (catch (e)
       (when (terminated-thread-exception? e)
         (raise e))
       (log.debug "error accepting connection"
                  exception: (exception->string e))
       (unless (do-with-lock state.mx state.closed?)
         (thread-sleep! 0.01)
         (again))))))

(def (socks-request-handler (sock : StreamSocket) (state :- socks-server-state) allow-bind?)
  (let ((reader #f)
        (writer #f)
        (handed-off? #f)
        (registered? #f))
    (unwind-protect
      (try
       (socks-state-register-socket! state sock)
       (set! registered? #t)
       (sock.set-input-timeout! default-handshake-timeout)
       (sock.set-output-timeout! default-handshake-timeout)
       (set! reader (open-buffered-reader (sock.reader) 384))
       (set! writer (open-buffered-writer (sock.writer) 384))
       (let* ((rd (:- reader BufferedReader))
              (wr (:- writer BufferedWriter))
              (vn (BufferedReader-read-u8! rd))
              (proxy-sock
               (case vn
                 ((4)
                  (socks4-request-handler sock state rd wr allow-bind?))
                 ((5)
                  (socks5-request-handler sock state rd wr allow-bind?))
                 (else
                  (log.debug "SOCKS request for unknown protocol version"
                             peer: (sock.peer-address)
                             version: vn)
                  #f))))
         (when proxy-sock
           (set! handed-off? #t)
           (socks-proxy-pump state sock (:- proxy-sock StreamSocket) rd wr)))
       (catch (e)
         (void)))
      (unless handed-off?
        (when reader (ignore-errors (buffer-detach! reader)))
        (when writer (ignore-errors (buffer-detach! writer)))
        (when registered?
          (socks-state-unregister-socket! state sock))
        (ignore-errors (sock.close))))))

(def (socks4-skip-userid! (reader : BufferedReader))
  => :void
  (let lp ((rd 0))
    (if (fx< rd 255)
      (unless (fx= (reader.read-u8!) 0)
        (lp (fx+ rd 1)))
      (raise-io-error socks4-skip-userid! "userid too long"))))

(def (socks4a-host? (host : :u8vector))
  => :boolean
  (and (fx= (u8vector-length host) 4)
       (fx= (u8vector-ref host 0) 0)
       (fx= (u8vector-ref host 1) 0)
       (fx= (u8vector-ref host 2) 0)
       (not (fx= (u8vector-ref host 3) 0))))

(def (socks4-request-handler (sock   : StreamSocket)
                             (state  :- socks-server-state)
                             (reader : BufferedReader)
                             (writer : BufferedWriter)
                             allow-bind?)
  (def (reject! msg e)
    (log.debug msg
               peer: (sock.peer-address)
               exception: (exception->string e))
    (ignore-errors
     (writer.write-u8 0)
     (writer.write-u8 91)
     (writer.write '#u8(0 0 0 0 0 0))
     (writer.flush))
    (raise e))

  (let (cmd (reader.read-u8!))
    (case cmd
      ((1)                            ; CONNECT
       (try
        (socks4-connect sock state reader writer)
        (catch (e)
          (reject! "SOCKS4 connect failed" e))))
      ((2)                            ; BIND
       (if allow-bind?
         (try
          (socks4-bind sock state reader writer)
          (catch (e)
            (reject! "SOCKS4 bind failed" e)))
         (begin
           (reject! "SOCKS4 bind request rejected"
                    (IOError "binding request rejected")))))
      (else
       (reject! "SOCKS4 request with unknown command"
                (IOError "unknown command"))))))

(def (socks4-connect (sock   : StreamSocket)
                     (state  :- socks-server-state)
                     (reader : BufferedReader)
                     (writer : BufferedWriter))
  (let* ((port (reader.read-u16))
         (host (make-u8vector 4))
         (_ (reader.read host 0 4 4)))

    (def (accept! host port)
      (writer.write-u8 0)
      (writer.write-u8 90)
      (writer.write-u16 port)
      (writer.write host)
      (writer.flush))

    (socks4-skip-userid! reader)
    (cond
     ((socks4a-host? host)              ; SOCKS4a: 0.0.0.x (x != 0)
      (let lp ((bytes []) (rd 0))       ; read DOMAINNAME
        (if (fx< rd 255)
          (let (next (reader.read-u8!))
            (if (fx= next 0)
              (begin
                (when (null? bytes)
                  (raise-io-error socks4-connect "empty domain name"))
                (let* ((host (list->u8vector (reverse! bytes)))
                       (host (utf8->string host))
                       (resolved (resolve->endpoint (DNSAddress host port)))
                       (resolved-net (InetAddress-net resolved)))
                  (unless (IP4Address? resolved-net)
                    (raise-io-error socks4-connect "SOCKS4a target is not IPv4" host))
                  (when (sensitive-host? resolved-net)
                    (raise-io-error socks4-connect "attempt to connect to local host"))
                  (using (proxy-sock (tcp-connect resolved default-connect-timeout) : StreamSocket)
                    (with-catch
                     (lambda (e)
                       (socks-state-unregister-socket! state proxy-sock)
                       (ignore-errors (proxy-sock.close))
                       (raise e))
                     (lambda ()
                       (socks-state-register-socket! state proxy-sock)
                       (let* ((peer-address (proxy-sock.peer-address))
                              (host (IPAddress-bytes (InetAddress-net peer-address)))
                              (port (InetAddress-port peer-address)))
                         (accept! host port))
                       proxy-sock)))))
              (lp (cons next bytes) (fx+ rd 1))))
          (raise-io-error socks4-connect "domain name too long"))))
     ((sensitive-host? host)
      (raise-io-error socks4-connect "attempt to connect to local host"))
     (else
      (using (proxy-sock (tcp-connect (InetAddress (IP4Address host) port) default-connect-timeout) : StreamSocket)
        (with-catch
         (lambda (e)
           (socks-state-unregister-socket! state proxy-sock)
           (ignore-errors (proxy-sock.close))
           (raise e))
         (lambda ()
           (socks-state-register-socket! state proxy-sock)
           (accept! host port)
           proxy-sock)))))))

(def (socks-drain-reader-to-writer! (reader : BufferedReader) (out : StreamSocket))
  => :void
  (let ((avail (reader.available)))
    (when (fx> avail 0)
      (let* ((buf (make-u8vector avail))
             (rd (reader.read buf 0 avail avail)))
        (when (fx> rd 0)
          (using (wr (out.writer) : Writer)
            (wr.write buf 0 rd))))))
  #!void)

(def (socks-proxy-pump (state   :- socks-server-state)
                       (in      : StreamSocket)
                       (out     : StreamSocket)
                       (reader  : BufferedReader)
                       (writer  : BufferedWriter))
  ;; Forward any pipelined bytes buffered in reader to out before detaching,
  ;; and always detach both BIO wrappers so buffer-cache buffers never leak.
  (let ((prep-ok? #f))
    (unwind-protect
      (begin
        (in.set-input-timeout! proxy-io-timeout)
        (in.set-output-timeout! proxy-io-timeout)
        (out.set-input-timeout! proxy-io-timeout)
        (out.set-output-timeout! proxy-io-timeout)
        (unwind-protect
          (socks-drain-reader-to-writer! reader out)
          (unwind-protect
            (ignore-errors (buffer-detach! reader))
            (ignore-errors (buffer-detach! writer))))
        (set! prep-ok? #t))
      (unless prep-ok?
        (socks-state-unregister-socket! state in)
        (socks-state-unregister-socket! state out)
        (ignore-errors (in.close))
        (ignore-errors (out.close)))))
  (let ((pump-mx (make-mutex 'socks-proxy-pump))
        (remaining 2))
    (def (pump-direction! (src : StreamSocket) (dst : StreamSocket))
      (let ((ok? #f))
        (unwind-protect
          (try
           (io-copy! (src.reader) (dst.writer))
           (set! ok? #t)
           (catch (e)
             (log.debug "proxy io error"
                        error: (error-message e))))
          (let ((close-both?
                 (do-with-lock pump-mx
                   (set! remaining (fx- remaining 1))
                   (or (not ok?) (fx= remaining 0)))))
            (if close-both?
              (begin
                (socks-state-unregister-socket! state in)
                (socks-state-unregister-socket! state out)
                (ignore-errors (in.close))
                (ignore-errors (out.close)))
              ;; Normal EOF: half-close write side of dst so the sibling direction
              ;; can finish draining cleanly instead of killing it mid-flight.
              (ignore-errors (dst.shutdown SHUT_WR)))))))
    (if (socks-state-spawn! state 'socks-proxy-io (cut pump-direction! out in))
      (pump-direction! in out)
      (begin
        (socks-state-unregister-socket! state in)
        (socks-state-unregister-socket! state out)
        (ignore-errors (in.close))
        (ignore-errors (out.close))))))

(def (socks4-bind (sock   : StreamSocket)
                  (state  :- socks-server-state)
                  (reader : BufferedReader)
                  (writer : BufferedWriter))
  (def (accept! host port)
    (writer.write-u8 0)
    (writer.write-u8 90)
    (writer.write-u16 port)
    (writer.write host)
    (writer.flush))

  (let* ((port (reader.read-u16))
         (host (make-u8vector 4))
         (_ (reader.read host 0 4 4)))
    (socks4-skip-userid! reader)
    (cond
     ((not (fx= port 0))
      (raise-io-error socks4-bind "bad port binding" port))
     ((not (equal? host (IPAddress-bytes inaddr-any4)))
      (raise-io-error socks4-bind "bad host binding" host))
     (else
      (using (srv-sock (tcp-listen (InetAddress inaddr-any4 0) backlog: 1) : ServerSocket)
        (unwind-protect
          (begin
            (socks-state-register-socket! state srv-sock)
            (srv-sock.set-input-timeout! default-bind-timeout)
            (let* ((binding-address (srv-sock.address))
                   (host (IPAddress-bytes (InetAddress-net binding-address)))
                   (port (InetAddress-port  binding-address)))
              (accept! host port))
            (using (proxy-sock (srv-sock.accept) : StreamSocket)
              (with-catch
               (lambda (e)
                 (socks-state-unregister-socket! state proxy-sock)
                 (ignore-errors (proxy-sock.close))
                 (raise e))
               (lambda ()
                 (socks-state-register-socket! state proxy-sock)
                 (let* ((binding-address (proxy-sock.peer-address))
                        (host (IPAddress-bytes (InetAddress-net binding-address)))
                        (port (InetAddress-port binding-address)))
                   (accept! host port)
                   proxy-sock)))))
          (begin
            (socks-state-unregister-socket! state srv-sock)
            (ignore-errors (srv-sock.close)))))))))

(def (socks5-request-handler (sock   : StreamSocket)
                             (state  :- socks-server-state)
                             (reader : BufferedReader)
                             (writer : BufferedWriter)
                             allow-bind?)
  (def (reject! msg e)
    (log.debug msg
               peer: (sock.peer-address)
               exception: (exception->string e))
    (ignore-errors
     (writer.write-u8 5)
     (writer.write-u8 1)
     (writer.write '#u8(0 1 0 0 0 0 0 0))
     (writer.flush))
    (raise e))

  (socks5-handshake sock reader writer)
  (let (vn (reader.read-u8!))
    (unless (fx= vn 5)
      (raise-io-error socks5-request-handler "bad socks protocol version"  vn)))
  (let (cmd (reader.read-u8!))
    (case cmd
      ((1)                              ; CONNECT
       (try
        (socks5-connect sock state reader writer)
        (catch (e)
          (reject! "SOCKS5 connect failed" e))))
      ((2)                              ; BIND
       (if allow-bind?
         (try
          (socks5-bind sock state reader writer)
          (catch (e)
            (reject! "SOCKS5 bind failed" e)))
         (begin
           (reject! "SOCKS5 bind request rejected"
                    (IOError "SOCKS5 bind request rejected")))))
      (else
       (reject! "SOCKS5 request with unknown command"
                (IOError "SOCKS5 request with unknown command"))))))

(def (socks5-handshake (sock   : StreamSocket)
                       (reader : BufferedReader)
                       (writer : BufferedWriter))
  (let (methods (reader.read-u8!))
    (let lp ((i 0) (accept? #f))
      (cond
       ((fx< i methods)
        (let (method (reader.read-u8!))
          (lp (fx+ i 1) (or accept? (fx= method 0)))))
       (accept?
        (writer.write-u8 5)
        (writer.write-u8 0)
        (writer.flush))
       (else
        (writer.write-u8 5)
        (writer.write-u8 #xff)
        (writer.flush)
        (raise-io-error socks5-handshake "no acceptable authentication method"))))))

(def (socks5-connect (sock   : StreamSocket)
                     (state  :- socks-server-state)
                     (reader : BufferedReader)
                     (writer : BufferedWriter))
  (def (accept! host port)
    (writer.write-u8 5)
    (writer.write-u8 0)
    (writer.write-u8 0)
    (writer.write-u8
     (if (fx= (u8vector-length host) 4) 1 4))
    (writer.write host)
    (writer.write-u16 port)
    (writer.flush))

  (let* ((_ (reader.read-u8!))          ; RSV
         (atyp (reader.read-u8!)))      ; ATYP
    (case atyp
      ((1)                              ; IPv4
       (let* ((host (make-u8vector 4))
              (_ (reader.read host 0 4 4))
              (_ (when (sensitive-host? host)
                   (raise-io-error socks5-connect "attempt to connect to local host")))
              (port (reader.read-u16))
              (proxy-sock (tcp-connect (InetAddress (IP4Address host) port) default-connect-timeout)))
         (with-catch
          (lambda (e)
            (socks-state-unregister-socket! state proxy-sock)
            (ignore-errors (StreamSocket-close proxy-sock))
            (raise e))
          (lambda ()
            (socks-state-register-socket! state proxy-sock)
            (accept! host port)
            proxy-sock))))
      ((3)                              ; DOMAINNAME
       (let* ((len (reader.read-u8!))
              (_ (when (fx= len 0)
                   (raise-io-error socks5-connect "empty domain name")))
              (host (make-u8vector len))
              (_ (reader.read host 0 len len))
              (host (utf8->string host))
              (port (reader.read-u16))
              (resolved (resolve->endpoint (DNSAddress host port))))
         (when (sensitive-host? (InetAddress-net resolved))
           (raise-io-error socks5-connect "attempt to connect to local host"))
         (using (proxy-sock (tcp-connect resolved default-connect-timeout) :- StreamSocket)
           (with-catch
            (lambda (e)
              (socks-state-unregister-socket! state proxy-sock)
              (ignore-errors (proxy-sock.close))
              (raise e))
            (lambda ()
              (socks-state-register-socket! state proxy-sock)
              (let* ((peer-address (proxy-sock.peer-address))
                     (host (IPAddress-bytes (InetAddress-net peer-address)))
                     (port (InetAddress-port peer-address)))
                (accept! host port)
                proxy-sock))))))
      ((4)                              ; IPv6
       (let* ((host (make-u8vector 16))
              (_ (reader.read host 0 16 16))
              (_ (when (sensitive-host? host)
                   (raise-io-error socks5-connect "attempt to connect to local host")))
              (port (reader.read-u16))
              (proxy-sock (tcp-connect (InetAddress (IP6Address host) port) default-connect-timeout)))
         (with-catch
          (lambda (e)
            (socks-state-unregister-socket! state proxy-sock)
            (ignore-errors (StreamSocket-close proxy-sock))
            (raise e))
          (lambda ()
            (socks-state-register-socket! state proxy-sock)
            (accept! host port)
            proxy-sock))))
      (else
       (raise-io-error socks5-connect "unknown address type" atyp)))))

(def (socks5-bind (sock   : StreamSocket)
                  (state  :- socks-server-state)
                  (reader : BufferedReader)
                  (writer : BufferedWriter))
  (def (accept! host port)
    (writer.write-u8 5)
    (writer.write-u8 0)
    (writer.write-u8 0)
    (writer.write-u8
     (if (fx= (u8vector-length host) 4) 1 4))
    (writer.write host)
    (writer.write-u16 port)
    (writer.flush))

  (def (listen! host)
    (using (srv-sock (tcp-listen (InetAddress host 0) backlog: 1)
                     : ServerSocket)
      (unwind-protect
        (begin
          (socks-state-register-socket! state srv-sock)
          (srv-sock.set-input-timeout! default-bind-timeout)
          (let* ((binding-address (srv-sock.address))
                 (host (IPAddress-bytes (InetAddress-net binding-address)))
                 (port (InetAddress-port binding-address)))
            (accept! host port))
          (using (proxy-sock (srv-sock.accept) : StreamSocket)
            (with-catch
             (lambda (e)
               (socks-state-unregister-socket! state proxy-sock)
               (ignore-errors (proxy-sock.close))
               (raise e))
             (lambda ()
               (socks-state-register-socket! state proxy-sock)
               (let* ((peer-address (proxy-sock.peer-address))
                      (host (IPAddress-bytes (InetAddress-net peer-address)))
                      (port (InetAddress-port peer-address)))
                 (accept! host port))
               proxy-sock))))
        (begin
          (socks-state-unregister-socket! state srv-sock)
          (ignore-errors (srv-sock.close))))))

  (def (check! host port expected-host)
    (unless (equal? host expected-host)
      (raise-io-error socks5-bind "bad host binding" host))
    (unless (equal? port 0)
      (raise-io-error socks5-bind "bad port binding" port)))

  (let* ((_ (reader.read-u8!))          ; RSV
         (atyp (reader.read-u8!)))      ; ATYP
    (case atyp
      ((1)                              ; IPv4
       (let* ((host (make-u8vector 4 0))
              (_ (reader.read host 0 4 4))
              (port (reader.read-u16)))
         (check! host port (IPAddress-bytes inaddr-any4))
         (listen! inaddr-any4)))
      ((4)                              ; IPv6
       (let* ((host (make-u8vector 16 0))
              (_ (reader.read host 0 16 16))
              (port (reader.read-u16)))
         (check! host port (IPAddress-bytes inaddr-any6))
         (listen! inaddr-any6)))
      (else
       (raise-io-error socks5-bind "bad binding" atyp)))))

(def (ipv4-mapped-ipv6? (ip : :u8vector))
  => :boolean
  (and (fx= (u8vector-length ip) 16)
       (fx= (u8vector-ref ip 10) #xff)
       (fx= (u8vector-ref ip 11) #xff)
       (let lp ((i 0))
         (or (fx= i 10)
             (and (fx= (u8vector-ref ip i) 0)
                  (lp (fx+ i 1)))))))

(def (ipv4-compat-ipv6? (ip : :u8vector))
  => :boolean
  (and (fx= (u8vector-length ip) 16)
       (let lp ((i 0))
         (or (fx= i 12)
             (and (fx= (u8vector-ref ip i) 0)
                  (lp (fx+ i 1)))))))

(def (nat64-wk-ipv6? (ip : :u8vector))
  => :boolean
  (and (fx= (u8vector-length ip) 16)
       (fx= (u8vector-ref ip 0) #x00)
       (fx= (u8vector-ref ip 1) #x64)
       (fx= (u8vector-ref ip 2) #xff)
       (fx= (u8vector-ref ip 3) #x9b)
       (let lp ((i 4))
         (or (fx= i 12)
             (and (fx= (u8vector-ref ip i) 0)
                  (lp (fx+ i 1)))))))

(def (sensitive-host? ip)
  (cond
   ((IPAddress? ip)
    (sensitive-host? (IPAddress-bytes ip)))
   ((ip4-u8vector? ip)
    (let ((b0 (u8vector-ref ip 0))
          (b1 (u8vector-ref ip 1)))
      (or (fx= b0 127)                              ; 127.0.0.0/8 loopback
          (fx= b0 0)                                ; 0.0.0.0/8 unspecified
          (fx= b0 10)                               ; 10.0.0.0/8 RFC 1918
          (and (fx= b0 172) (fx>= b1 16) (fx<= b1 31))  ; 172.16.0.0/12 RFC 1918
          (and (fx= b0 192) (fx= b1 168))           ; 192.168.0.0/16 RFC 1918
          (and (fx= b0 100) (fx>= b1 64) (fx<= b1 127)) ; 100.64.0.0/10 CGNAT RFC 6598
          (and (fx= b0 169) (fx= b1 254))           ; 169.254.0.0/16 link-local / cloud metadata
          (fx>= b0 224))))                          ; 224.0.0.0/4 multicast & 240.0.0.0/4 reserved
   ((ip6-u8vector? ip)
    (let ((b0 (u8vector-ref ip 0))
          (b1 (u8vector-ref ip 1)))
      (or (equal? ip (IPAddress-bytes localhost6))
          (equal? ip (IPAddress-bytes inaddr-any6))
          ;; fc00::/7 unique local addresses (ULA)
          (fx= (fxand b0 #xfe) #xfc)
          ;; fe80::/10 link-local
          (and (fx= b0 #xfe) (fx= (fxand b1 #xc0) #x80))
          ;; fec0::/10 deprecated site-local
          (and (fx= b0 #xfe) (fx= (fxand b1 #xc0) #xc0))
          ;; ff00::/8 multicast
          (fx= b0 #xff)
          ;; 100::/64 discard-only (RFC 6666)
          (and (fx= b0 #x01) (fx= b1 0)
               (let lp ((i 2)) (or (fx= i 8) (and (fx= (u8vector-ref ip i) 0) (lp (fx+ i 1))))))
          ;; ::ffff:a.b.c.d IPv4-mapped IPv6
          (and (ipv4-mapped-ipv6? ip)
               (sensitive-host? (subu8vector ip 12 16)))
          ;; ::a.b.c.d deprecated IPv4-compatible IPv6
          (and (ipv4-compat-ipv6? ip)
               (sensitive-host? (subu8vector ip 12 16)))
          ;; 64:ff9b::a.b.c.d NAT64 well-known prefix (RFC 6052)
          (and (nat64-wk-ipv6? ip)
               (sensitive-host? (subu8vector ip 12 16))))))
   (else
    (BUG "unexpected ip" ip))))

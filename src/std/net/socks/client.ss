;;; -*- Gerbil -*-
;;; © vyzo
;;; SOCKS v4/4a/5 client functionality
(import :std/error
        :std/io
        :std/io/bio/buffer
        :std/io/socket/types
        (only-in :std/os/socket AF_INET AF_INET6)
        :std/os/sockopt
        :std/net/address
        :std/net/address/types
        :std/sync/atomic
        :std/time/timeout
        ./interface)
(export socks4-open
        socks4a-open
        socks5-open)

;;; SOCKS5; RFC-1928
;;  Handshake:
;;   client -> server:
;;   +----+----------+----------+
;;   |VER | NMETHODS | METHODS  |
;;   +----+----------+----------+
;;   | 1  |    1     | 1 to 255 |
;;   +----+----------+----------+
;;   server -> client
;;   +----+--------+
;;   |VER | METHOD |
;;   +----+--------+
;;   | 1  |   1    |
;;   +----+--------+
;;
;; VER = X'05'
;; Methods:
;;  o  X'00' NO AUTHENTICATION REQUIRED
;;  o  X'01' GSSAPI
;;  o  X'02' USERNAME/PASSWORD
;;  o  X'03' to X'7F' IANA ASSIGNED
;;  o  X'80' to X'FE' RESERVED FOR PRIVATE METHODS
;;  o  X'FF' NO ACCEPTABLE METHODS
;;
;; Request:
;;   +----+-----+-------+------+----------+----------+
;;   |VER | CMD |  RSV  | ATYP | DST.ADDR | DST.PORT |
;;   +----+-----+-------+------+----------+----------+
;;   | 1  |  1  | X'00' |  1   | Variable |    2     |
;;   +----+-----+-------+------+----------+----------+
;; Fields:
;;   o  VER    protocol version: X'05'
;;   o  CMD
;;   o  CONNECT X'01'
;;   o  BIND X'02'
;;   o  UDP ASSOCIATE X'03'
;;   o  RSV    RESERVED
;;   o  ATYP   address type of following address
;;   o  IP V4 address: X'01'
;;   o  DOMAINNAME: X'03'
;;   o  IP V6 address: X'04'
;;   o  DST.ADDR       desired destination address
;;   o  DST.PORT desired destination port in network octet order
;; ATYP:
;;   o  X'01'  IPv4       -- 4 octets
;;   o  X'03'  DOMAINNAME -- length in first byte, no NUL terminator
;;   o  X'04'  IPv6       -- 16 octets
;;
;; Reply:
;;   +----+-----+-------+------+----------+----------+
;;   |VER | REP |  RSV  | ATYP | BND.ADDR | BND.PORT |
;;   +----+-----+-------+------+----------+----------+
;;   | 1  |  1  | X'00' |  1   | Variable |    2     |
;;   +----+-----+-------+------+----------+----------+
;; Fields:
;;   o  VER    protocol version: X'05'
;;   o  REP    Reply field:
;;      o  X'00' succeeded
;;      o  X'01' general SOCKS server failure
;;      o  X'02' connection not allowed by ruleset
;;      o  X'03' Network unreachable
;;      o  X'04' Host unreachable
;;      o  X'05' Connection refused
;;      o  X'06' TTL expired
;;      o  X'07' Command not supported
;;      o  X'08' Address type not supported
;;      o  X'09' to X'FF' unassigned
;;   o  RSV    RESERVED
;;   o  ATYP   address type of following address
;;      o  IP V4 address: X'01'
;;      o  DOMAINNAME: X'03'
;;      o  IP V6 address: X'04'
;;   o  BND.ADDR       server bound address
;;   o  BND.PORT       server bound port in network octet order

;;; SOCKS4
;; Request:
;;   +----+----+----+----+----+----+----+----+----+----+....+----+
;;   | VN | CD | DSTPORT |      DSTIP        | USERID       |NULL|
;;   +----+----+----+----+----+----+----+----+----+----+....+----+
;;  VN = 4
;;  CD = 1  CONNECT
;;       2  BIND
;;
;; Reply:
;;   +----+----+----+----+----+----+----+----+
;;   | VN | CD | DSTPORT |      DSTIP        |
;;   +----+----+----+----+----+----+----+----+
;;  VN = 0
;;  CD:
;;   90: request granted
;;   91: request rejected or failed
;;   92: request rejected becasue SOCKS server cannot connect to
;;   identd on the client
;;   93: request rejected because the client program and identd
;;   report different user-ids.
;;
;; SOCKS4a
;;  DSTIP = 0.0.0.x
;;  Following the NULL byte of user id, domain name (NULL-terminated)
;;

(defstruct socks-proxy
  ((sock     :- :t)
   (address  :  Address)
   (protocol :  :symbol)))
(defstruct (socks4-proxy socks-proxy) () final: #t
  constructor: :init!)
(defstruct (socks4a-proxy socks-proxy) () final: #t
  constructor: :init!)
(defstruct (socks5-proxy socks-proxy) ()  final: #t
  constructor: :init!)

;; Two-phase lifecycle for proxy ServerSocket (open -> accepting -> accepted | closed)
;; so concurrent close() always interrupts a blocked accept() without closing an
;; already handed-off StreamSocket.
(defstruct socks-server-socket
  ((sock  :- :t)
   (mx    :- :mutex)
   (state :- :symbol)))
(defstruct (socks4-server-socket socks-server-socket) () final: #t)
(defstruct (socks5-server-socket socks-server-socket) () final: #t)

(def (make-socks4-server-socket* (sock : StreamSocket))
  (make-socks4-server-socket sock (make-mutex 'socks-server-socket) 'open))

(def (make-socks5-server-socket* (sock : StreamSocket))
  (make-socks5-server-socket sock (make-mutex 'socks-server-socket) 'open))

(def (socks-proxy-claim-socket! (self : socks-proxy) who)
  => StreamSocket
  (let ((sock (struct-atomic-swap! socks-proxy self sock #f acquire-release)))
    (unless sock
      (raise-io-closed who "proxy socket already consumed or closed"))
    (:- sock StreamSocket)))

(defmethod {:init! socks4-proxy}
  (cut socks-proxy-init! <> <> <> 'SOCKS4))

(defmethod {:init! socks4a-proxy}
  (cut socks-proxy-init! <> <> <> 'SOCKS4a))

(defmethod {:init! socks5-proxy}
  (cut socks-proxy-init! <> <> <> 'SOCKS5))

(defmethod {protocol socks-proxy}
  &socks-proxy-protocol
  interface: SOCKS)

(defmethod {proxy-address socks-proxy}
  &socks-proxy-address
  interface: SOCKS)

(defmethod {close socks-proxy}
  (lambda (self)
    (let ((sock (struct-atomic-swap! socks-proxy self sock #f acquire-release)))
      (when sock
        (ignore-errors (StreamSocket-close (:- sock StreamSocket)))))
    #!void)
  interface: Closer)

(defrule (defconnect-method proxy-type connect-e)
  (defmethod {connect proxy-type}
    (lambda (self (address : Address))
      (let ((sock (socks-proxy-claim-socket! self 'connect)))
        (:-
         (try
          (let (bind-address (connect-e sock address))
            (using (bsock (&interface-instance-object sock) : basic-socket)
              (set! bsock.local bind-address)
              (set! bsock.remote address)))
          sock
          (catch (e)
            (ignore-errors (StreamSocket-close sock))
            (raise e)))
         StreamSocket)))
    interface: SOCKS))

(defconnect-method socks4-proxy socks4-connect)
(defconnect-method socks4a-proxy socks4a-connect)
(defconnect-method socks5-proxy socks5-connect)

(defrule (defbind-method proxy-type bind-e make-server-socket)
  (defmethod {bind proxy-type}
    (lambda (self maybe-address)
      (let ((sock (socks-proxy-claim-socket! self 'bind)))
        (:-
         (try
          (let (bind-address (bind-e sock maybe-address))
            (using (bsock (&interface-instance-object sock) : basic-socket)
              (set! bsock.local bind-address)))
          (ServerSocket (make-server-socket sock))
          (catch (e)
            (ignore-errors (StreamSocket-close sock))
            (raise e)))
         ServerSocket)))
    interface: SOCKS))

(defbind-method socks4-proxy socks4-bind make-socks4-server-socket*)
(defbind-method socks4a-proxy socks4-bind make-socks4-server-socket*)
(defbind-method socks5-proxy socks5-bind make-socks5-server-socket*)

(defmethod {close socks-server-socket}
  (lambda (self)
    (let ((sock
           (do-with-lock self.mx
             (case self.state
               ((open accepting)
                (let ((s self.sock))
                  (set! self.state 'closed)
                  (set! self.sock #f)
                  s))
               (else #f)))))
      (when sock
        (ignore-errors (StreamSocket-close (:- sock StreamSocket)))))
    #!void)
  interface: Closer)

(defsyntax (defserver-dispatch-method stx)
  (syntax-case stx ()
    ((_ (method arg ...) Interface)
     (with-syntax ((self (syntax-local-introduce 'self))
                   (iface-method
                    (syntax-local-introduce
                     (make-symbol (symbol->string (stx-e #'Interface)) "-" (symbol->string (stx-e #'method))))))
       #'(defmethod {method socks-server-socket}
           (lambda (self arg ...)
             (let ((sock
                    (do-with-lock (&socks-server-socket-mx self)
                      (and (or (eq? (&socks-server-socket-state self) 'open)
                               (eq? (&socks-server-socket-state self) 'accepting))
                           (&socks-server-socket-sock self)))))
               (unless sock
                 (raise-io-closed method "proxy server socket closed"))
               (iface-method (:- sock StreamSocket) arg ...)))
           interface: Interface)))))

(defserver-dispatch-method (domain) Socket)
(defserver-dispatch-method (address) Socket)
(defserver-dispatch-method (getsockopt option) Socket)
(defserver-dispatch-method (setsockopt option val) Socket)
(defserver-dispatch-method (set-input-timeout! timeo) NetworkTimeout)
(defserver-dispatch-method (set-output-timeout! timeo) NetworkTimeout)

(defmethod {peer-address socks-server-socket}
  (lambda (self)
    (raise-unsupported-method peer-address Socket::peer-address))
  interface: Socket)

(defrule (defserver-accept-method server-type receive-e)
  (defmethod {accept server-type}
    (lambda (self)
      (let ((sock
             (do-with-lock (&socks-server-socket-mx self)
               (case (&socks-server-socket-state self)
                 ((open)
                  (set! (&socks-server-socket-state self) 'accepting)
                  (&socks-server-socket-sock self))
                 ((closed)
                  (raise-io-closed accept "proxy server socket closed"))
                 (else
                  (raise-context-error accept "proxy client has already accepted a connection"))))))
        (let ((returned? #f)
              (accepted-sock #f))
          (:- (with-catch
               (lambda (e)
                 (unless returned?
                   (let ((to-close
                          (do-with-lock (&socks-server-socket-mx self)
                            (let ((s (&socks-server-socket-sock self)))
                              (set! (&socks-server-socket-state self) 'closed)
                              (set! (&socks-server-socket-sock self) #f)
                              s))))
                     (cond
                      (to-close
                       (ignore-errors (StreamSocket-close (:- to-close StreamSocket))))
                      (accepted-sock
                       (ignore-errors (StreamSocket-close (:- accepted-sock StreamSocket)))))))
                 (raise e))
               (lambda ()
                 (let* ((s (:- sock StreamSocket))
                        (peer-address (receive-e s))
                        (accepted?
                         (do-with-lock (&socks-server-socket-mx self)
                           (if (eq? (&socks-server-socket-state self) 'accepting)
                             (begin
                               (set! (&socks-server-socket-state self) 'accepted)
                               (set! (&socks-server-socket-sock self) #f)
                               (set! accepted-sock s)
                               #t)
                             #f))))
                   (unless accepted?
                     (ignore-errors (StreamSocket-close s))
                     (raise-io-closed accept "proxy server socket closed"))
                   (using (bsock (&interface-instance-object s) : basic-socket)
                     (set! bsock.remote peer-address))
                   (set! returned? #t)
                   s)))
              StreamSocket))))
    interface: ServerSocket))

(defserver-accept-method socks4-server-socket socks4-recv-reply)
(defserver-accept-method socks5-server-socket socks5-recv-reply)

(def (socks-proxy-init! (self    :- socks-proxy)
                        (sock    : StreamSocket)
                        (address : Address)
                        (proto   : :symbol))
  (set! self.sock sock)
  (set! self.address address)
  (set! self.protocol proto))

(def (socks-open (proxy : Address) (handshake : :procedure))
  (let (sock (stream-connect proxy))
    (with-catch
     (lambda (e)
       (ignore-errors (StreamSocket-close sock))
       (raise e))
     (lambda ()
       (handshake sock)
       sock))))

(def (socks4-open (proxy : Address))
  (let (sock (socks-open proxy void))
    (SOCKS (make-socks4-proxy sock proxy))))

(def (socks4a-open (proxy : Address))
  (let (sock (socks-open proxy void))
    (SOCKS (make-socks4a-proxy sock proxy))))

;; TODO support authentication
(def (socks5-open (proxy : Address))
  (let (sock (socks-open proxy socks5-handshake))
    (SOCKS (make-socks5-proxy sock proxy))))

(def (socks-recv-exact! (sock : StreamSocket)
                        (buf  : :u8vector)
                        (start : :fixnum)
                        (end   : :fixnum))
  => :void
  (let loop ((off start))
    (when (fx< off end)
      (let ((rd (sock.recv buf off end)))
        (when (fx<= rd 0)
          (raise-premature-end-of-input socks-recv-exact! (fx- end off)))
        (loop (fx+ off rd))))))

(def (socks-send-all! (sock  : StreamSocket)
                      (buf   : :u8vector)
                      (start : :fixnum)
                      (end   : :fixnum))
  => :void
  (let loop ((off start))
    (when (fx< off end)
      (let ((wr (sock.send buf off end)))
        (when (fx<= wr 0)
          (raise-io-error socks-send-all! "short socket write" (fx- end off)))
        (loop (fx+ off wr))))))

(def (socks5-handshake (sock : StreamSocket))
  (socks-send-all! sock '#u8(5 1 0) 0 3)
  (let ((response (make-u8vector 2 0)))
    (socks-recv-exact! sock response 0 2)
    (unless (fx= (u8vector-ref response 0) 5)
      (raise-io-error socks5-handshake "bad protocol version" (u8vector-ref response 0)))
    (unless (fx= (u8vector-ref response 1) 0)
      (raise-io-error socks5-handshake "handshake failed" (u8vector-ref response 1)))))

(def (socks4-connect (sock : StreamSocket) (address : Address))
  => Address
  (socks-connect sock socks4-send-request socks4-recv-reply (resolve->endpoint address) #f))

(def (socks4a-connect (sock : StreamSocket) (address : Address))
  => Address
  (socks-connect sock socks4-send-request socks4-recv-reply address #t))

(def (socks5-connect (sock : StreamSocket) (address : Address))
  => Address
  (socks-connect sock socks5-send-request socks5-recv-reply address))

(def (socks4-bind (sock : StreamSocket) (address :? Address))
  => Address
  (socks-bind sock socks4-send-request socks4-recv-reply address))

(def (socks5-bind (sock : StreamSocket) (address :? Address))
  => Address
  (socks-bind sock socks5-send-request socks5-recv-reply address))

(def (address-host (addr : Address))
  (cond
   ((InetAddress? addr)
    (IPAddress-bytes (InetAddress-net addr)))
   ((DNSAddress? addr)
    (DNSAddress-host addr))
   (else
    (raise-contract-violation address-host "unsupported address type" addr))))

(def (address-port (addr : Address))
  (cond
   ((InetAddress? addr)
    (InetAddress-port addr))
   ((DNSAddress? addr)
    (DNSAddress-port addr))
   (else
    (raise-contract-violation address-host "unsupported address type" addr))))

(defrule (socks-connect sock-in send-request recv-reply address-in
                        arg ...)
  (let ((sock sock-in)
        (address address-in))
    (send-request sock #x01
                  (address-host address)
                  (address-port address)
                  arg ...)
    (recv-reply sock)))

(defrule (socks-bind sock-in send-request recv-reply maybe-address-in)
  (let ((sock sock-in)
        (maybe-address maybe-address-in))
    (if maybe-address
      (send-request sock #x02
                    (address-host maybe-address)
                    (address-port maybe-address))
      (using (sock : StreamSocket)
        (let (domain (sock.domain))
          (cond
           ((fx= domain AF_INET)
            (send-request sock #x02 (IPAddress-bytes inaddr-any4) 0))
           ((fx= domain AF_INET6)
            (send-request sock #x02 (IPAddress-bytes inaddr-any6) 0))
           (else
            (raise-contract-violation socks-bind "unusupported socket domain" domain))))))
    (recv-reply sock)))

(def (socks4-send-request (sock : StreamSocket) cmd host port (4a? #f))
  (using (pkt (open-buffered-writer (sock.writer) 384) :- BufferedWriter)
    (unwind-protect
      (begin
        (pkt.write-u8 #x04)             ; VERSION
        (pkt.write-u8 cmd)              ; CMD
        (pkt.write-u16 port)            ; PORT
        (cond
         ((and 4a? (string? host))
          (let* ((fqdn (string->utf8 host))
                 (len (u8vector-length fqdn)))
            (when (or (fx= len 0) (fx> len 255))
              (raise-bad-argument socks4-send-request "bad domain name length" host len))
            (let lp ((i 0))
              (when (fx< i len)
                (when (fx= (u8vector-ref fqdn i) 0)
                  (raise-bad-argument socks4-send-request "domain name contains NUL byte" host))
                (lp (fx+ i 1))))
            (pkt.write '#u8(0 0 0 1))   ; SOCKS4a bit
            (pkt.write-u8 0)            ; userid NULL terminator
            (pkt.write fqdn)            ; hostname
            (pkt.write-u8 0)))          ; hostname NULL terminator
         ((ip4-u8vector? host)
          (pkt.write host)              ; host ip4
          (pkt.write-u8 0))             ; userid NULL terminator
         (else
          (raise-bad-argument socks4-send-request "bad host address" host)))
        (pkt.flush))
      (ignore-errors (buffer-detach! pkt)))))

(def (socks4-recv-reply (sock : StreamSocket))
  => Address
  (let ((msg (make-u8vector 8 0)))
    (socks-recv-exact! sock msg 0 8)
    (let (vn (u8vector-ref msg 0))
      (unless (fx= vn 0)
        (raise-io-error socks4-recv-reply "version mismatch" vn)))
    (let (res (u8vector-ref msg 1))
      (unless (fx= res 90)
        (raise-io-error socks4-recv-reply "request rejected" res)))
    (InetAddress (IP4Address (subu8vector msg 4 8))
                 (fxior (fxarithmetic-shift (u8vector-ref msg 2) 8)
                        (u8vector-ref msg 3)))))

(def (socks5-send-request (sock : StreamSocket) cmd host port)
  (using (pkt (open-buffered-writer (sock.writer) 384) :- BufferedWriter)
    (unwind-protect
      (begin
        (pkt.write-u8 5)                ; VER
        (pkt.write-u8 cmd)              ; CMD
        (pkt.write-u8 0)                ; RSV
        (cond
         ((string? host)
          (pkt.write-u8 3) ; ATYP: DOMAINNAME
          (let* ((fqdn (string->utf8 host))
                 (len (u8vector-length fqdn)))
            (when (or (fx= len 0) (fx> len 255))
              (raise-bad-argument socks5-send-request "domain name: invalid length" host len))
            (pkt.write-u8 len)
            (pkt.write fqdn)))
         ((ip4-u8vector? host)
          (pkt.write-u8 1) ; ATYP: IPv4
          (pkt.write host))
         ((ip6-u8vector? host)
          (pkt.write-u8 4) ; ATYP: IPv6
          (pkt.write host))
         (else
          (raise-bad-argument socks5-send-request "host address; ip4, ip6, or domain name" host)))
        (pkt.write-u16 port)
        (pkt.flush))
      (ignore-errors (buffer-detach! pkt)))))

(def (socks5-recv-reply (sock : StreamSocket))
  => Address
  ;; Read exact 4-byte RFC 1928 header first so neither fragmented replies nor
  ;; pipelined application data corrupt framing.
  (let ((hdr (make-u8vector 4 0)))
    (socks-recv-exact! sock hdr 0 4)
    (let ((vn (u8vector-ref hdr 0)))
      (unless (fx= vn 5)
        (raise-io-error socks5-recv-reply "version mismatch" vn)))
    (let ((res (u8vector-ref hdr 1)))
      (unless (fx= res 0)
        (raise-io-error socks5-recv-reply "request failed" (socks5-reply-text res) res)))
    (let ((atyp (u8vector-ref hdr 3)))
      (case atyp
        ((1)                            ; IPv4: 4 bytes addr + 2 bytes port
         (let ((body (make-u8vector 6 0)))
           (socks-recv-exact! sock body 0 6)
           (let ((host (subu8vector body 0 4))
                 (port (fxior (fxarithmetic-shift (u8vector-ref body 4) 8)
                              (u8vector-ref body 5))))
             (InetAddress (IP4Address host) port))))
        ((3)                            ; DOMAINNAME: 1-byte len + len bytes + 2 bytes port (no NUL)
         (let ((len-buf (make-u8vector 1 0)))
           (socks-recv-exact! sock len-buf 0 1)
           (let* ((dlen (u8vector-ref len-buf 0))
                  (body (make-u8vector (fx+ dlen 2) 0)))
             (socks-recv-exact! sock body 0 (fx+ dlen 2))
             (let ((host (subu8vector body 0 dlen))
                   (port (fxior (fxarithmetic-shift (u8vector-ref body dlen) 8)
                                (u8vector-ref body (fx+ dlen 1)))))
               (DNSAddress (utf8->string host) port)))))
        ((4)                            ; IPv6: 16 bytes addr + 2 bytes port
         (let ((body (make-u8vector 18 0)))
           (socks-recv-exact! sock body 0 18)
           (let ((host (subu8vector body 0 16))
                 (port (fxior (fxarithmetic-shift (u8vector-ref body 16) 8)
                              (u8vector-ref body 17))))
             (InetAddress (IP6Address host) port))))
        (else
         (raise-io-error socks5-recv-reply "unknown address type" atyp))))))

(def (socks5-reply-text res)
  (hash-ref +socks5-reply-text+ res "unknown response"))

(def +socks5-reply-text+
  (hash-eqv
   (0 "succeeded")
   (1 "general SOCKS server failure")
   (2 "connection not allowed by ruleset")
   (3 "Network unreachable")
   (4 "Host unreachable")
   (5 "Connection refused")
   (6 "TTL expired")
   (7 "Command not supported")
   (8 "Address type not supported")))

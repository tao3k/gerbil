;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Outgoing application streams over the real authenticated Network
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/interface
          :std/io/interface
          :std/time/time
          :std/time/timeout
          :std/sync/channel
          :std/net/address
          :std/ensemble/keystore/interface
          :std/ensemble/keystore/memory
          (prefix-in :std/ensemble/network net/)
          (prefix-in :std/ensemble/ucan/interface ucan/)
          (prefix-in :std/ensemble/ucan/ext ucan/)
          (only-in :std/ensemble/ucan/context open-capability-context)
          ./api)
  (export network-test)

  (def application-protocol "/application/stream")

  (defclass test-monitor
    ((streams :- Channel := (make-channel))
     (gate    :- Channel := (make-channel))
     (hold?   :  :boolean := #f))
    final: #t)

  (implement net/NetworkMonitor test-monitor
    (allow-connection? (lambda (self peer direction) #t))
    (on-open-connection (lambda (self connection) (void)))
    (on-close-connection (lambda (self connection) (void)))
    (allow-stream? (lambda (self peer protocol direction) #t))
    (on-open-stream
     (lambda (self stream)
       (channel-put self.streams stream)
       (when self.hold? (channel-get self.gate))
       (void)))
    (on-close-stream (lambda (self stream) (void))))

  (def (await-network (predicate : :procedure))
    => :void
    (let (deadline (+ (##current-time-point) 5))
      (let loop ()
        (unless (predicate)
          (when (> (##current-time-point) deadline)
            (error "Host network test observation timed out"))
          (thread-sleep! .001)
          (loop)))))

  (def (take-stream (monitor : test-monitor))
    => net/Stream
    (let (stream #f)
      (await-network (lambda () (set! stream (channel-try-get monitor.streams #f)) stream))
      stream))

  (def (stream-interests (host : Host))
    => :list
    (let ((self (interface-instance-object host)) (opening 0) (live 0))
      (do-with-lock (slot-ref self 'mutex)
        (hash-for-each
         (lambda (_ activity)
           (set! opening (+ opening (slot-ref activity 'opening-streams)))
           (set! live (+ live (slot-ref activity 'user-streams))))
         (slot-ref self 'activity)))
      [opening live]))

  (def (peer-keepalives (host : Host)
                        (peer : :string))
    => :fixnum
    (let (self (interface-instance-object host))
      (do-with-lock (slot-ref self 'mutex)
        (let (record (hash-get (slot-ref self 'senders) peer))
          (if record (hash-length (slot-ref record 'keepalives)) 0)))))

  (def (kept-connection (host : Host)
                        (peer : :string))
    => :t
    (let (self (interface-instance-object host))
      (do-with-lock (slot-ref self 'mutex)
        (let (record (hash-get (slot-ref self 'senders) peer))
          (and record (slot-ref record 'keepalive-connection))))))

  ;; A low-level peer exposes unexpected actor-stream opens directly. Storage,
  ;; authorization, connection readiness and renewal policy are all real.
  (def (call-with-network (proc : :procedure))
    => :void
    (using (store (make-memory-keystore #u8(1 2 3)) : Keystore)
      (unwind-protect
        (using ((client-context (open-capability-context ":memory:" store) : ucan/CapabilityContext)
                (server-context (open-capability-context ":memory:" store) : ucan/CapabilityContext))
          (unwind-protect
              ;; Generate principals after opening contexts so neither context
              ;; automatically trusts the remote principal as an unrestricted root.
              (let ((a (store.generate-key!)) (b (store.generate-key!)))
                (ucan/CapabilityContext-add-root! client-context a)
                (ucan/CapabilityContext-add-root! server-context b)
                (let (expire (+ (current-time-seconds) 7200))
                  (for-each
                   (lambda (protocol)
                     (ucan/CapabilityContext-add-input-anchor!
                      server-context
                      (ucan/CapabilityContext-grant! client-context ucan/DELEGATE a b protocol expire)))
                   ["/network" application-protocol])
                  (ucan/CapabilityContext-add-input-anchor!
                   client-context
                   (ucan/CapabilityContext-grant! server-context ucan/DELEGATE b a "/network" expire)))
                (using ((monitor (test-monitor) : test-monitor)
                        (server (net/new-network b server-context (net/NetworkMonitor monitor)) : net/Network))
                  (unwind-protect
                    (let (address (net/Network-listen! server (InetAddress localhost4 0)))
                      (using (host (new-host a client-context resolver-config: #f
                                            config: (normalize-host-config
                                                     (HostConfig memory-budget: (expt 2 28))
                                                     max-connections: 8 max-streams: 16)) : Host)
                        (unwind-protect
                          (begin
                            (using (resolver (host.resolver) : Resolver)
                              (resolver.add-host! b [address]))
                            (proc host server monitor a b))
                          (begin
                            (channel-close monitor.gate)
                            (host.close)))))
                    (net/Network-close server))))
              (begin
                (ucan/CapabilityContext-close client-context)
                (ucan/CapabilityContext-close server-context))))
        (store.close)))
    (void))

  (def network-test
    (test-suite "Host network control and application streams"
      (test-case "keepalive handles are independent and need no actor stream or repeated lookup"
        (call-with-network
         (lambda ((host : Host) server (monitor : test-monitor) a b)
           (using ((control (host.network-control) : NetworkControl)
                   (first (control.ensure-connection! b) : Closer)
                   (resolver (host.resolver) : Resolver))
             (resolver.add-host! b [])
             (using (second (control.ensure-connection! b) : Closer)
               (check (peer-keepalives host b) => 2)
               (check (control.peers) => [b])
               (check (length (control.connections)) => 1)
               (check (channel-try-get monitor.streams #f) => #f)
               (first.close)
               (first.close)
               (check (peer-keepalives host b) => 1)
               (using (stream (control.open-stream! b application-protocol) : Stream)
                 (take-stream monitor)
                 (stream.close))
               (second.close)
               (check (peer-keepalives host b) => 0)
               (check (control.peers) => [b]))))))

      (test-case "concurrent keepalive requests share readiness and one connection"
        (call-with-network
         (lambda ((host : Host) server (monitor : test-monitor) a b)
           (using (control (host.network-control) : NetworkControl)
             (let (workers (map (lambda (_)
                                 (spawn-thread
                                  (lambda () (with-catch values (lambda () (control.ensure-connection! b))))))
                               (iota 6)))
               (unwind-protect
                 (let (handles (map (lambda (worker) (thread-join! worker 8 'ensure-timeout)) workers))
                   (for-each (lambda (handle) (check (Closer? handle) => #t)) handles)
                   (check (peer-keepalives host b) => 6)
                   (check (length (control.connections)) => 1)
                   (check (channel-try-get monitor.streams #f) => #f)
                   (for-each (lambda ((handle : Closer)) (handle.close)) handles)
                   (check (peer-keepalives host b) => 0))
                 (begin
                   (host.close)
                   (for-each (lambda (worker) (thread-join! worker 5 'cleanup-timeout)) workers))))))))

      (test-case "keepalive survives transport loss and shutdown invalidates the handle"
        (call-with-network
         (lambda ((host : Host) server (monitor : test-monitor) a b)
           (using ((control (host.network-control) : NetworkControl)
                   (handle (control.ensure-connection! b) : Closer))
             (let (first (kept-connection host b))
               (await-network (lambda () (pair? (net/Network-connections server))))
               (net/Connection-close (car (net/Network-connections server)))
               (await-network
                (lambda ()
                  (let (next (kept-connection host b)) (and next (not (eq? first next))))))
               (check (peer-keepalives host b) => 1)
               (check (channel-try-get monitor.streams #f) => #f)
               (using (stream (control.open-stream! b application-protocol) : Stream)
                 (take-stream monitor)
                 (stream.close))
               (host.close)
               (check (slot-ref (interface-instance-object handle) 'closed?) => #t)
               (handle.close)
               (handle.close)
               (check-exception (control.ensure-connection! b) Closed?))))))

      (test-case "failed initial keepalive requests leave no retained interest"
        (call-with-network
         (lambda ((host : Host) server monitor a b)
           (using ((control (host.network-control) : NetworkControl)
                   (resolver (host.resolver) : Resolver))
             (resolver.add-host! b [])
             (check-exception (control.ensure-connection! b) Error?)
             (check (peer-keepalives host b) => 0)
             (check (kept-connection host b) => #f)
             (check (control.peers) => [])))))

      (test-case "cached control and nested metadata retain their ownership boundaries"
        (call-with-network
         (lambda ((host : Host) server monitor a b)
           (using (control (host.network-control) : NetworkControl)
             (check (eq? control (host.network-control)) => #t)
             (check (eq? (interface-instance-object (Network control))
                         (interface-instance-object control)) => #t)
             (check (eq? (interface-instance-object (Closer host))
                         (interface-instance-object host)) => #t)
             (check (eq? (interface-instance-object (Closer server))
                         (interface-instance-object server)) => #t)
             (check (control.host) => a)
             (check (control.peers) => [])
             (check (control.streams) => [])
             (check (control.listening) => [])
             (check-exception (Closer control) interface-cast-error?)
             (check-exception (net/Network control) interface-cast-error?)
             (using (stream (control.open-stream! b application-protocol) : Stream)
               (def incoming (take-stream monitor))
               (for-each
                (lambda (owned)
                  (check (eq? (interface-instance-object (Closer owned))
                              (interface-instance-object owned)) => #t))
                [stream incoming (net/Stream-connection incoming)
                 (stream.reader) (stream.writer)
                 (net/Stream-reader incoming) (net/Stream-writer incoming)])
               (for-each
                (lambda (timed)
                  (check (eq? (interface-instance-object (NetworkTimeout timed))
                              (interface-instance-object timed)) => #t))
                [stream incoming (net/Stream-connection incoming)])
               (using ((connection (stream.connection) : Connection)
                       (network (connection.network) : Network))
                 (check (connection.peer) => b)
                 (check (connection.direction) => net/DIRECTION-OUT)
                 (check (Address? (connection.address)) => #t)
                 (check (Address? (connection.peer-address)) => #t)
                 (check (network.host) => a)
                 (check (network.peers) => [b])
                 (check (length (control.connections)) => 1)
                 (check (length (network.connections)) => 1)
                 (using (snapshot (car (network.streams)) : StreamInfo)
                   (check snapshot.peer => b)
                   (check snapshot.id => (stream.id))
                   (check snapshot.protocol => application-protocol)
                   (check snapshot.direction => net/DIRECTION-OUT))
                 (check-exception (NetworkControl network) interface-cast-error?)
                 (check-exception (Closer network) interface-cast-error?)
                 (check-exception (Closer connection) interface-cast-error?)
                 (check-exception (net/Connection connection) interface-cast-error?)
                 (check-exception (net/Stream stream) interface-cast-error?)
                 (check (stream.protocol) => application-protocol)
                 (check (stream.direction) => net/DIRECTION-OUT)
                 (check (stream.id) => (net/Stream-id incoming))
                 (check (stream.expire) => (connection.expire))
                 (stream.close)
                 (stream.close)
                 (await-network (lambda () (equal? (stream-interests host) [0 0])))
                 (check (network.streams) => [])
                 (check (connection.peer) => b)
                 (check (stream.protocol) => application-protocol)))))))

      (test-case "stream IO and timeouts operate on the application stream only"
        (call-with-network
         (lambda ((host : Host) server monitor a b)
           (using ((control (host.network-control) : NetworkControl)
                   (stream (control.open-stream! b application-protocol) : Stream))
             (def incoming (take-stream monitor))
             (def bytes (make-u8vector 4))
             (using (timed (NetworkTimeout stream) : NetworkTimeout)
               (timed.set-input-timeout! (timeout->deadline 2))
               (timed.set-output-timeout! (timeout->deadline 2)))
             (net/Stream-set-input-timeout! incoming (timeout->deadline 2))
             (net/Stream-set-output-timeout! incoming (timeout->deadline 2))
             (check (Writer-write (stream.writer) #u8(1 2 3 4)) => 4)
             (check (Reader-read (net/Stream-reader incoming) bytes 0 4 4) => 4)
             (check bytes => #u8(1 2 3 4))
             (check (Writer-write (net/Stream-writer incoming) #u8(5 6 7 8)) => 4)
             (check (Reader-read (stream.reader) bytes 0 4 4) => 4)
             (check bytes => #u8(5 6 7 8))
             (using (closer (Closer (stream.reader)) : Closer)
               (closer.close))
             (await-network (lambda () (equal? (stream-interests host) [0 0])))
             (check (control.peers) => [b])
             (check-exception (stream.set-input-timeout! (timeout->deadline 1)) Closed?)))))

      (test-case "connection reuse needs no address record and each stream owns one interest"
        (call-with-network
         (lambda ((host : Host) server monitor a b)
           (using ((control (host.network-control) : NetworkControl)
                   (resolver (host.resolver) : Resolver)
                   (first (control.open-stream! b application-protocol) : Stream))
             (take-stream monitor)
             (resolver.add-host! b [])
             (using (second (control.open-stream! b application-protocol) : Stream)
               (take-stream monitor)
               (check (stream-interests host) => [0 2])
               (check (length (control.connections)) => 1)
               (first.close)
               (await-network (lambda () (equal? (stream-interests host) [0 1])))
               (second.close)
               (await-network (lambda () (equal? (stream-interests host) [0 0]))))))))

      (test-case "reserved protocol and failed authorization leave no stream interest"
        (call-with-network
         (lambda ((host : Host) server monitor a b)
           (using (control (host.network-control) : NetworkControl)
             (check-exception (control.open-stream! b proto:/ensemble/actor) ContractViolation?)
             (check (control.peers) => [])
             (check-exception (control.open-stream! b "/denied") io-error?)
             (check (stream-interests host) => [0 0])
             (using (stream (control.open-stream! b application-protocol) : Stream)
               (take-stream monitor)
               (stream.close))))))

      (test-case "Host close invalidates retained stream IO and control operations"
        (call-with-network
         (lambda ((host : Host) server monitor a b)
           (using ((control (host.network-control) : NetworkControl)
                   (stream (control.open-stream! b application-protocol) : Stream)
                   (connection (stream.connection) : Connection)
                   (network (connection.network) : Network))
             (take-stream monitor)
             (host.close)
             (check (eq? control (host.network-control)) => #t)
             (check (control.host) => a)
             (check (connection.peer) => b)
             (check (network.host) => a)
             (check-exception (control.peers) Closed?)
             (check-exception (network.connections) Closed?)
             (check-exception (network.streams) Closed?)
             (check-exception (control.open-stream! b application-protocol) Closed?)
             (check-exception (Writer-write (stream.writer) #u8(1)) io-error?)
             (stream.close)))))

      (test-case "shutdown during stream admission releases the pending-open interest"
        (call-with-network
         (lambda ((host : Host) server (monitor : test-monitor) a b)
           (set! monitor.hold? #t)
           (using (control (host.network-control) : NetworkControl)
             (let (worker (spawn-thread
                           (lambda ()
                             (with-catch values
                               (lambda () (control.open-stream! b application-protocol))))))
               (unwind-protect
                 (begin
                   (take-stream monitor)
                   (check (stream-interests host) => [1 0])
                   ;; The remote open callback is held: neither direction is
                   ;; admitted yet, even though a Stream object already exists.
                   (check (control.streams) => [])
                   (check (net/Network-streams server) => [])
                   (host.close)
                   (check (thread-join! worker 5 'open-timeout) ? io-error?)
                   (check (stream-interests host) => [0 0]))
                 (begin
                   (channel-close monitor.gate)
                   (host.close)
                   (check (thread-join! worker 5 'cleanup-timeout) ? io-error?))))))))))
 ))

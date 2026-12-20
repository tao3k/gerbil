;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Incoming application streams and Host-owned callback lifecycle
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
          (only-in :std/actor current-actor-host)
          (only-in :gerbil/runtime/thread actor-thread?)
          :std/ensemble/keystore/interface
          :std/ensemble/keystore/memory
          (prefix-in :std/ensemble/network/interface net/)
          (prefix-in :std/ensemble/ucan/interface ucan/)
          (prefix-in :std/ensemble/ucan/ext ucan/)
          (only-in :std/ensemble/ucan/context open-capability-context)
          ./api)
  (export handler-test)

  (def handler-protocol "/application/handler")

  (defclass test-handler
    ((events       :- Channel := (make-channel))
     (gate         :- Channel := (make-channel))
     (mode         :  :symbol := 'handoff)
     (notify-mode  :  :symbol := 'return)
     (control      :? NetworkControl := #f))
    final: #t)

  (def (test-handle-stream! (self   : test-handler)
                           (stream : Stream))
    => :void
    (channel-put self.events
      ['stream stream (current-host) (current-actor-host) (actor-thread? (current-thread))])
    (case self.mode
      ((hold) (channel-get self.gate))
      ((fail) (channel-get self.gate) (error "test stream handler failure"))
      ((close-hold) (stream.close) (channel-get self.gate))
      ((read)
       (channel-put self.events
         ['read (with-catch values
                  (lambda () (Reader-read (stream.reader) (make-u8vector 1) 0 1 1)))]))
      ((close-host)
       (channel-put self.events ['close (with-catch values (lambda () (Host-close (current-host))))])))
    (void))

  (def (test-handler-notify (self  : test-handler)
                            (event : :symbol))
    => :void
    ;; Reentrant facade access proves notifications do not hold the Host mutex.
    (when self.control (self.control.remove-stream-handler! "/absent"))
    (channel-put self.events [event (current-host)])
    (case self.notify-mode
      ((hold) (channel-get self.gate))
      ((fail) (error "test notification failure")))
    (void))

  (implement StreamHandler test-handler
    (handle-stream! test-handle-stream!)
    (on-expire (lambda (self) (test-handler-notify self 'expire)))
    (on-remove (lambda (self) (test-handler-notify self 'remove))))

  (def (handler-event (handler : test-handler))
    => :list
    (or (channel-get handler.events 5 #f)
        (error "Missing handler event")))

  (def (await-handlers (host : Host)
                       (count : :fixnum := 0))
    => :void
    (let ((self (interface-instance-object host)) (deadline (+ (##current-time-point) 5)))
      (let loop ()
        (unless (do-with-lock (slot-ref self 'mutex)
                  (= (hash-length (slot-ref self 'handler-tasks)) count))
          (when (> (##current-time-point) deadline) (error "Handler tasks did not settle"))
          (thread-sleep! .001)
          (loop)))))

  ;; Both sides are public Hosts with real authorization. Contexts are opened
  ;; before key generation so the peer is not automatically an unrestricted root.
  (def (call-with-handlers (proc : :procedure))
    => :void
    (using (store (make-memory-keystore #u8(1 2 3)) : Keystore)
      (unwind-protect
        (using ((ca (open-capability-context ":memory:" store) : ucan/CapabilityContext)
                (cb (open-capability-context ":memory:" store) : ucan/CapabilityContext))
          (unwind-protect
            (let ((a (store.generate-key!)) (b (store.generate-key!))
                  (config (normalize-host-config (HostConfig memory-budget: (expt 2 28))
                                                  max-connections: 8 max-streams: 16)))
              (ucan/CapabilityContext-add-root! ca a)
              (ucan/CapabilityContext-add-root! cb b)
              (let (expire (+ (current-time-seconds) 7200))
                (for-each
                 (lambda (protocol)
                   (ucan/CapabilityContext-add-input-anchor!
                    cb (ucan/CapabilityContext-grant! ca ucan/DELEGATE a b protocol expire)))
                 ["/network" handler-protocol])
                (ucan/CapabilityContext-add-input-anchor!
                 ca (ucan/CapabilityContext-grant! cb ucan/DELEGATE b a "/network" expire)))
              (using (server (new-host b cb config: config resolver-config: #f
                                      listen: [(InetAddress localhost4 0)]) : Host)
                (unwind-protect
                  (using (client (new-host a ca config: config resolver-config: #f) : Host)
                    (unwind-protect
                      (begin
                        (using ((resolver (client.resolver) : Resolver)
                                (control (server.network-control) : NetworkControl))
                          (resolver.add-host! b (control.listening)))
                        (proc client server a b))
                      (client.close)))
                  (server.close))))
            (begin (ucan/CapabilityContext-close ca) (ucan/CapabilityContext-close cb))))
        (store.close)))
    (void))

  (def handler-test
    (test-suite "Host incoming stream handlers"
      (test-case "registration rejects duplicates, actor transport and past deadlines"
        (call-with-handlers
         (lambda ((client : Host) (server : Host) a b)
           (using ((control (server.network-control) : NetworkControl)
                   (handler (test-handler control: control) : test-handler))
             (control.add-stream-handler! handler-protocol (StreamHandler handler))
             (check-exception (control.add-stream-handler! handler-protocol (StreamHandler handler))
                              ContractViolation?)
             (check-exception (control.add-stream-handler! proto:/ensemble/actor (StreamHandler handler))
                              ContractViolation?)
             (check-exception (control.add-stream-handler! "/past" (StreamHandler handler)
                                                          expire: (current-time-seconds))
                              ContractViolation?)
             (check (control.remove-stream-handler! handler-protocol) => #t)
             (check (handler-event handler) => ['remove server])
             (check (control.remove-stream-handler! handler-protocol) => #f)
             (await-handlers server)
             (check (channel-try-get handler.events #f) => #f)))))

      (test-case "dispatch uses public streams and fresh actors with the owning Host"
        (call-with-handlers
         (lambda ((client : Host) (server : Host) a b)
           (using ((control (server.network-control) : NetworkControl)
                   (out (client.network-control) : NetworkControl)
                   (handler (test-handler) : test-handler))
             (control.add-stream-handler! handler-protocol (StreamHandler handler))
             (using (stream (out.open-stream! b handler-protocol) : Stream)
               (let (event (handler-event handler))
                 (check (car event) => 'stream)
                 (check (list-tail event 2) => [server (server.actor-host) #t])
                 (using ((incoming (cadr event) : Stream)
                         (conn (incoming.connection) : Connection)
                         (net (conn.network) : Network))
                   (check (incoming.direction) => net/DIRECTION-IN)
                   (check (conn.peer) => a)
                   (check-exception (net/Stream incoming) interface-cast-error?)
                   (check-exception (NetworkControl net) interface-cast-error?)
                   ;; Normal return permits handoff; the stream remains usable.
                   (await-handlers server)
                   (incoming.set-input-timeout! (timeout->deadline 2))
                   (stream.set-input-timeout! (timeout->deadline 2))
                   (let (bytes (make-u8vector 3))
                     (check (Writer-write (stream.writer) #u8(1 2 3)) => 3)
                     (check (Reader-read (incoming.reader) bytes 0 3 3) => 3)
                     (check bytes => #u8(1 2 3))
                     (check (Writer-write (incoming.writer) #u8(4 5 6)) => 3)
                     (check (Reader-read (stream.reader) bytes 0 3 3) => 3)
                     (check bytes => #u8(4 5 6)))
                   (incoming.close)
                   (stream.close))))))))

      (test-case "missing handler and denied authority never dispatch"
        (call-with-handlers
         (lambda ((client : Host) (server : Host) a b)
           (using ((control (server.network-control) : NetworkControl)
                   (out (client.network-control) : NetworkControl)
                   (handler (test-handler) : test-handler))
             (check-exception (out.open-stream! b handler-protocol) io-error?)
             (control.add-stream-handler! "/denied" (StreamHandler handler) one-shot: #t)
             (check-exception (out.open-stream! b "/denied") io-error?)
             (check (channel-try-get handler.events #f) => #f)
             ;; Failed authorization leaves the one-shot registration available.
             (check (control.remove-stream-handler! "/denied") => #t)
             (check (handler-event handler) => ['remove server])
             (await-handlers server)))))

      (test-case "one-shot admission consumes atomically and preserves the winning stream"
        (call-with-handlers
         (lambda ((client : Host) (server : Host) a b)
           (using ((control (server.network-control) : NetworkControl)
                   (out (client.network-control) : NetworkControl)
                   (handler (test-handler mode: 'hold) : test-handler)
                   (fresh (test-handler) : test-handler))
             (let ((start (make-channel)) (workers []))
               (unwind-protect
                 (begin
                   (control.add-stream-handler! handler-protocol (StreamHandler handler) one-shot: #t)
                   (let (monitor (slot-ref (interface-instance-object server) 'monitor))
                     (check (net/NetworkMonitor-allow-stream? monitor a handler-protocol net/DIRECTION-IN) => #t)
                     (set! workers
                       (map (lambda (_)
                              (spawn-thread
                               (lambda ()
                                 (channel-get start)
                                 (with-catch values (lambda () (out.open-stream! b handler-protocol))))))
                            (iota 4)))
                     (channel-close start)
                     (let* ((results (map (lambda (worker) (thread-join! worker 10)) workers))
                            (streams (filter Stream? results)))
                       (check (length streams) => 1)
                       (check (length (filter io-error? results)) => 3)
                       (using ((stream (car streams) : Stream)
                               (incoming (cadr (handler-event handler)) : Stream))
                         ;; The callback remains blocked: consumption is at admission,
                         ;; not on callback return or completion of the download.
                         (check (control.remove-stream-handler! handler-protocol) => #f)
                         (check (net/NetworkMonitor-allow-stream? monitor a handler-protocol net/DIRECTION-IN) => #f)
                         ;; An open that passed the advisory check before consumption
                         ;; must still fail the definitive admission callback.
                         (check-exception
                          (net/NetworkMonitor-on-open-stream
                           monitor (slot-ref (interface-instance-object incoming) 'backend))
                          io-error?)
                         (check-exception (out.open-stream! b handler-protocol) io-error?)
                         (check (channel-try-get handler.events #f) => #f)
                         (stream.set-input-timeout! (timeout->deadline 2))
                         (check (Writer-write (incoming.writer) #u8(42)) => 1)
                         (let (bytes (make-u8vector 1))
                           (check (Reader-read (stream.reader) bytes 0 1 1) => 1)
                           (check bytes => #u8(42)))
                         ;; Completion of the old callback cannot remove a replacement.
                         (control.add-stream-handler! handler-protocol (StreamHandler fresh))
                         (incoming.close)
                         (stream.close)))))
                 (begin
                   (channel-close start)
                   (channel-close handler.gate)
                   (for-each (lambda (worker) (thread-join! worker 10)) workers))))
             (await-handlers server)
             (using (stream (out.open-stream! b handler-protocol) : Stream)
               (using (incoming (cadr (handler-event fresh)) : Stream)
                 (incoming.close) (stream.close)))
             (server.close)
             (check (handler-event fresh) => ['remove server])
             ;; Consumed registrations get neither removal nor shutdown notification.
             (check (channel-try-get handler.events #f) => #f)))))

      (test-case "removal preserves active streams and callbacks may overlap replacement"
        (call-with-handlers
         (lambda ((client : Host) (server : Host) a b)
           (using ((control (server.network-control) : NetworkControl)
                   (out (client.network-control) : NetworkControl)
                   (old (test-handler mode: 'hold notify-mode: 'hold) : test-handler)
                   (fresh (test-handler) : test-handler))
             (unwind-protect
               (begin
                 (control.add-stream-handler! handler-protocol (StreamHandler old))
                 (using (stream (out.open-stream! b handler-protocol) : Stream)
                   (using (incoming (cadr (handler-event old)) : Stream)
                     (let (monitor (slot-ref (interface-instance-object server) 'monitor))
                       (check (net/NetworkMonitor-allow-stream? monitor a handler-protocol net/DIRECTION-IN) => #t)
                       (check (control.remove-stream-handler! handler-protocol) => #t)
                       ;; The advisory check is not a reservation: removal wins
                       ;; before the definitive open callback acquires the lock.
                       (check-exception
                        (net/NetworkMonitor-on-open-stream
                         monitor (slot-ref (interface-instance-object incoming) 'backend))
                        io-error?))
                     (check (handler-event old) => ['remove server])
                     (check-exception (out.open-stream! b handler-protocol) io-error?)
                     (control.add-stream-handler! handler-protocol (StreamHandler fresh))
                     (using (second (out.open-stream! b handler-protocol) : Stream)
                       (using (received (cadr (handler-event fresh)) : Stream)
                         (received.close) (second.close)))
                     (incoming.set-input-timeout! (timeout->deadline 2))
                     (check (Writer-write (stream.writer) #u8(42)) => 1)
                     (let (bytes (make-u8vector 1))
                       (check (Reader-read (incoming.reader) bytes 0 1 1) => 1)
                       (check bytes => #u8(42)))
                     (incoming.close) (stream.close))))
               (channel-close old.gate))
             (await-handlers server)
             (check (channel-try-get old.events #f) => #f)))))

      (test-case "expiration fires once and cannot remove a subsequent registration"
        (call-with-handlers
         (lambda ((client : Host) (server : Host) a b)
           (using ((control (server.network-control) : NetworkControl)
                   (out (client.network-control) : NetworkControl)
                   (old (test-handler notify-mode: 'hold control: control) : test-handler)
                   (fresh (test-handler) : test-handler))
             (unwind-protect
               (begin
                 (control.add-stream-handler! handler-protocol (StreamHandler old)
                                              expire: (+ (current-time-seconds) 1)
                                              one-shot: #t)
                 (check (handler-event old) => ['expire server])
                 (check (control.remove-stream-handler! handler-protocol) => #f)
                 (check-exception (out.open-stream! b handler-protocol) io-error?)
                 (control.add-stream-handler! handler-protocol (StreamHandler fresh))
                 (using (stream (out.open-stream! b handler-protocol) : Stream)
                   (using (incoming (cadr (handler-event fresh)) : Stream)
                     (incoming.close) (stream.close))))
               (channel-close old.gate))
             (await-handlers server)
             (check (control.remove-stream-handler! handler-protocol) => #t)
             (check (handler-event fresh) => ['remove server])
             (check (channel-try-get old.events #f) => #f)))))

      (test-case "handler exceptions close their stream and notification errors are isolated"
        (call-with-handlers
         (lambda ((client : Host) (server : Host) a b)
           (using ((control (server.network-control) : NetworkControl)
                   (out (client.network-control) : NetworkControl)
                   (handler (test-handler mode: 'fail notify-mode: 'fail) : test-handler))
             (unwind-protect
               (begin
                 (control.add-stream-handler! handler-protocol (StreamHandler handler))
                 (using (stream (out.open-stream! b handler-protocol) : Stream)
                   (using (incoming (cadr (handler-event handler)) : Stream)
                     (channel-put handler.gate #t)
                     (await-handlers server)
                     (check-exception (incoming.set-input-timeout! (timeout->deadline 1)) Closed?)
                     (stream.close)))
                 (check (control.remove-stream-handler! handler-protocol) => #t)
                 (check (handler-event handler) => ['remove server])
                 (await-handlers server)
                 (control.add-stream-handler! handler-protocol (StreamHandler handler))
                 (server.close)
                 (check (handler-event handler) => ['remove server]))
               (channel-close handler.gate))))))

      (test-case "shutdown unblocks stream IO and joins notification callbacks"
        (call-with-handlers
         (lambda ((client : Host) (server : Host) a b)
           (using ((control (server.network-control) : NetworkControl)
                   (out (client.network-control) : NetworkControl)
                   (handler (test-handler mode: 'read notify-mode: 'hold) : test-handler))
             (unwind-protect
               (begin
                 (control.add-stream-handler! handler-protocol (StreamHandler handler))
                 (using (stream (out.open-stream! b handler-protocol) : Stream)
                   (handler-event handler)
                   (let ((done (make-channel)) (closer #f))
                     (unwind-protect
                       (begin
                         (set! closer (spawn-thread
                                        (lambda ()
                                          (server.close)
                                          (channel-put done #t))))
                         ;; Network closure and the notification run independently.
                         (let ((first (handler-event handler)) (second (handler-event handler)))
                           (let ((read (if (eq? (car first) 'read) first second))
                                 (remove (if (eq? (car first) 'remove) first second)))
                             (check (car read) => 'read)
                             (check (io-error? (cadr read)) => #t)
                             (check remove => ['remove server])))
                         (check (channel-try-get done #f) => #f)
                         (channel-close handler.gate)
                         (check (channel-get done 5 #f) => #t)
                         (check-exception (control.add-stream-handler! handler-protocol (StreamHandler handler)) Closed?)
                         (check-exception (control.remove-stream-handler! handler-protocol) Closed?))
                       (begin
                         (channel-close handler.gate)
                         (when closer (thread-join! closer)))))))
               (channel-close handler.gate))))))

      (test-case "closed streams retain callback capacity until workers finish"
        (call-with-handlers
         (lambda ((client : Host) (server : Host) a b)
           (using ((control (server.network-control) : NetworkControl)
                   (out (client.network-control) : NetworkControl)
                   (handler (test-handler mode: 'close-hold) : test-handler))
             (unwind-protect
               (begin
                 (control.add-stream-handler! handler-protocol (StreamHandler handler))
                 (let (limit (slot-ref (slot-ref (interface-instance-object server) 'config) 'inbound-streams))
                   (for-each
                    (lambda (_)
                      ;; The handler can close before ACCEPT, or just after it.
                      (let (result (with-catch values (lambda () (out.open-stream! b handler-protocol))))
                        (check (or (Stream? result) (io-error? result)) => #t)
                        (handler-event handler)
                        (when (Stream? result) (Stream-close result))))
                    (iota limit))
                   (await-handlers server limit)
                   (check-exception (out.open-stream! b handler-protocol) io-error?)
                   (check (channel-try-get handler.events #f) => #f)
                   (check (control.remove-stream-handler! handler-protocol) => #t)
                   (check (handler-event handler) => ['remove server])
                   (await-handlers server limit)
                   (control.add-stream-handler! handler-protocol (StreamHandler handler) one-shot: #t)
                   (check-exception (out.open-stream! b handler-protocol) io-error?)
                   ;; Capacity rejection must not consume the registration.
                   (check-exception
                    (control.add-stream-handler! handler-protocol (StreamHandler handler))
                    ContractViolation?)))
               (channel-close handler.gate))
             (await-handlers server)
             (set! handler.mode 'handoff)
             (using (stream (out.open-stream! b handler-protocol) : Stream)
               (using (incoming (cadr (handler-event handler)) : Stream)
                 (incoming.close) (stream.close)))
             (check (control.remove-stream-handler! handler-protocol) => #f)))))

      (test-case "handler cannot synchronously close its owning Host"
        (call-with-handlers
         (lambda ((client : Host) (server : Host) a b)
           (using ((control (server.network-control) : NetworkControl)
                   (out (client.network-control) : NetworkControl)
                   (handler (test-handler mode: 'close-host) : test-handler))
             (control.add-stream-handler! handler-protocol (StreamHandler handler))
             (using (stream (out.open-stream! b handler-protocol) : Stream)
               (handler-event handler)
               (let (event (handler-event handler))
                 (check (car event) => 'close)
                 (check (ContractViolation? (cadr event)) => #t))
               (check (control.peers) => [a])
               (stream.close)))))))))
 (else
  (export)))

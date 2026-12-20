;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; One-shot downloads with real Host streams and capability grants
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/interface
          :std/io
          :std/crypto/random
          :std/encoding/base64
          :std/serde/marshal
          :std/serde/unmarshal
          :std/sync/channel
          :std/struct/queue
          :std/time/time
          :std/net/address
          :std/ensemble/keystore/interface
          :std/ensemble/keystore/memory
          (prefix-in :std/ensemble/ucan/interface ucan/)
          (prefix-in :std/ensemble/ucan/ext ucan/)
          (only-in :std/ensemble/ucan/context open-capability-context)
          :std/ensemble/host/api
          (only-in :std/ensemble/host/base local-host host-activity)
          (only-in :std/ensemble/network/connection NetworkConnection)
          ./data)
  (export data-test)

  (defclass data-source
    ((reader :- Reader)
     (closed :- Channel := (make-channel))
     (reads  :  :fixnum := 0)
     (closes :  :fixnum := 0)
     (fail?  :  :boolean := #f))
    final: #t)

  (implement
   (Closer
    (data-source
     (close
      (lambda (self)
        (self.reader.close)
        (set! self.closes (fx1+ self.closes))
        (channel-put self.closed self.closes)))))
   (Reader
    (data-source
     (read
      (lambda (self buffer start end need)
        (when (and self.fail? (fx> self.reads 0))
          (error "test download source failure"))
        (set! self.reads (fx1+ self.reads))
        (self.reader.read buffer start end need))))))

  (def (test-source (bytes : :u8vector)
                    fail: (fail? : :boolean := #f))
    => data-source
    (data-source reader: (Reader (open-buffered-reader bytes)) fail?: fail?))

  (def (check-source-closed (source : data-source))
    => :void
    (check (channel-get source.closed 5 #f) => 1)
    (check source.closes => 1))

  ;; Observe automatic retirement before Reader.close can mask a leak by aborting.
  ;; Keep the connection alive and check both Network ownership and Host interest.
  (def (await-data-retirement (host : Host)
                              (peer : :string))
    => :void
    (using ((self (interface-instance-object host) : local-host)
            (connection (interface-instance-object
                         (do-with-lock self.mutex (hash-ref self.connections peer)))
                        : NetworkConnection))
      (let (deadline (+ (##current-time-point) 5))
        (let loop ()
          (unless
              (and (do-with-lock connection.parent.mx
                     (and (not connection.parent.closed?)
                          (null? connection.openings)
                          (queue-empty? connection.parent.scheduler.streams)))
                   (do-with-lock self.mutex
                     (using (activity (hash-ref self.activity connection.this) : host-activity)
                       (and (fxzero? activity.user-streams)
                            (fxzero? activity.opening-streams)
                            (fxzero? (hash-length self.handler-tasks))))))
            (when (> (##current-time-point) deadline)
              (error "Download stream did not retire after FIN"))
            (thread-sleep! .001)
            (loop))))))

  ;; No ambient /tmp/data authority: the download must use the returned grant.
  (def (call-with-data-hosts (proc : :procedure))
    => :void
    (using (store (make-memory-keystore #u8(1 2 3)) : Keystore)
      (unwind-protect
        (using ((ca (open-capability-context ":memory:" store) : ucan/CapabilityContext)
                (cb (open-capability-context ":memory:" store) : ucan/CapabilityContext))
          (unwind-protect
            (let ((a (store.generate-key!)) (b (store.generate-key!))
                  (config (normalize-host-config (HostConfig memory-budget: (expt 2 28))
                                                  max-connections: 8 max-streams: 16))
                  (expire (+ (current-time-seconds) 7200)))
              (ucan/CapabilityContext-add-root! ca a)
              (ucan/CapabilityContext-add-root! cb b)
              (ucan/CapabilityContext-add-input-anchor!
               cb (ucan/CapabilityContext-grant! ca ucan/DELEGATE a b "/network" expire))
              (ucan/CapabilityContext-add-input-anchor!
               ca (ucan/CapabilityContext-grant! cb ucan/DELEGATE b a "/network" expire))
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

  (def data-test
    (test-suite "One-shot data downloads"
      (test-case "serialized tickets deliver plain and zlib streams exactly once"
        (call-with-data-hosts
         (lambda ((client : Host) (server : Host) a b)
           (let (payload (random-bytes (* 4 default-buffer-size)))
             (for-each
              (lambda (encoding)
                (using ((source (test-source payload) : data-source)
                        (transfer (serve-data! server a (Reader source)
                                              (+ (current-time-seconds) 120) encoding: encoding) : DataTransfer)
                        (copy (unmarshal (marshal transfer)) : DataTransfer)
                        (out (client.network-control) : NetworkControl)
                        (control (server.network-control) : NetworkControl))
                  (check copy.protocol => transfer.protocol)
                  (check copy.encoding => encoding)
                  (check copy.token.audience => a)
                  (check copy.token.protocol => copy.protocol)
                  (check (string-prefix? "/tmp/data/" copy.protocol) => #t)
                  (check (base64-decoded-length copy.protocol 10 (string-length copy.protocol)
                                                padding: #f urlsafe: #t) => 32)
                  (check (string-length copy.protocol) => 53)
                  (check-exception (out.open-stream! b copy.protocol) io-error?)
                  (using (reader (open-data-reader client b copy) : Reader)
                    (unwind-protect
                      (begin
                        (check (read-all-from-reader reader) => payload)
                        (await-data-retirement client b)
                        (await-data-retirement server a))
                      (reader.close)))
                  (check-source-closed source)
                  (check (control.remove-stream-handler! copy.protocol) => #f)
                  (check-exception (open-data-reader client b copy) io-error?)
                  (check source.closes => 1)))
              '(none zlib))))))

      (test-case "empty downloads finish gracefully with either encoding"
        (call-with-data-hosts
         (lambda ((client : Host) (server : Host) a b)
           (for-each
            (lambda (encoding)
              (using ((source (test-source #u8()) : data-source)
                      (transfer (serve-data! server a (Reader source)
                                            (+ (current-time-seconds) 120) encoding: encoding) : DataTransfer)
                      (reader (open-data-reader client b transfer) : Reader))
                (unwind-protect
                  (begin
                    (check (read-all-from-reader reader) => #u8())
                    (await-data-retirement client b)
                    (await-data-retirement server a))
                  (reader.close))
                (check-source-closed source)))
            '(none zlib)))))

      (test-case "expiration, removal and Host shutdown close unclaimed sources"
        (call-with-data-hosts
         (lambda ((client : Host) (server : Host) a b)
           (using ((expired (test-source #u8(1)) : data-source)
                   (removed (test-source #u8(2)) : data-source)
                   (shutdown (test-source #u8(3)) : data-source)
                   (control (server.network-control) : NetworkControl)
                   (first (serve-data! server a (Reader expired) (+ (current-time-seconds) 1)) : DataTransfer)
                   (second (serve-data! server a (Reader removed) (+ (current-time-seconds) 120)) : DataTransfer))
             (serve-data! server a (Reader shutdown) (+ (current-time-seconds) 120))
             (check (control.remove-stream-handler! second.protocol) => #t)
             (check-source-closed removed)
             (check-source-closed expired)
             (check-exception (open-data-reader client b first) io-error?)
             (server.close)
             (check-source-closed shutdown)
             (check expired.closes => 1)
             (check removed.closes => 1)))))

      (test-case "failed publication closes the source"
        (call-with-data-hosts
         (lambda ((client : Host) (server : Host) a b)
           (using (source (test-source #u8(1)) : data-source)
             (check-exception (serve-data! server a (Reader source) (- (current-time-seconds) 1))
                              ContractViolation?)
             (check-source-closed source)))))

      (test-case "source failures abort rather than deliver successful EOF"
        (call-with-data-hosts
         (lambda ((client : Host) (server : Host) a b)
           (for-each
            (lambda (encoding)
              (using ((source (test-source (random-bytes (* 2 default-buffer-size)) fail: #t) : data-source)
                      (transfer (serve-data! server a (Reader source)
                                            (+ (current-time-seconds) 120) encoding: encoding) : DataTransfer))
                ;; Failure may win before stream open finishes or during reading.
                (check-exception
                 (using (reader (open-data-reader client b transfer) : Reader)
                   (unwind-protect
                     (read-all-from-reader reader)
                     (reader.close)))
                 io-error?)
                (check-source-closed source)
                (check-exception (open-data-reader client b transfer) io-error?)))
            '(none zlib)))))

      (test-case "closing the client reader cancels a backpressured download"
        (call-with-data-hosts
         (lambda ((client : Host) (server : Host) a b)
           (let (payload (random-bytes (expt 2 22)))
             (for-each
              (lambda (encoding)
                (using ((source (test-source payload) : data-source)
                        (transfer (serve-data! server a (Reader source)
                                              (+ (current-time-seconds) 120) encoding: encoding) : DataTransfer)
                        (reader (open-data-reader client b transfer) : Reader))
                  (unwind-protect
                    (check (reader.read (make-u8vector 1) 0 1 1) => 1)
                    (reader.close))
                  (check-source-closed source)
                  (check-exception (open-data-reader client b transfer) io-error?)))
              '(none zlib)))))))))
 (else
  (export)))

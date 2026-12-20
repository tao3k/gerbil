;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Logger RPCs and capability-scoped downloads over real Host connections
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/interface
          :std/actor
          :std/io
          :std/sync/threads
          :std/time/time
          (only-in :std/log deflogger current-log-sinks CRITICAL ERROR WARN INFO DEBUG VERBOSE)
          :std/net/address
          (only-in :std/encoding/zlib compress-gz)
          :std/ensemble/keystore/interface
          :std/ensemble/keystore/memory
          (prefix-in :std/ensemble/ucan/interface ucan/)
          (prefix-in :std/ensemble/ucan/ext ucan/)
          (only-in :std/ensemble/ucan/context open-capability-context)
          :std/ensemble/host/api
          (only-in :std/ensemble/host/proto proto:/ensemble/host)
          :std/ensemble/svc/proto/data
          ../logger
          (only-in ./proto !SearchNext))
  (export download-test)

  (def (write-bytes (path  : :string)
                    (bytes : :u8vector))
    => :void
    (call-with-file-writer path (lambda ((writer : Writer)) (writer.write bytes)))
    (void))

  (def (call-with-logger-hosts (directory : :string)
                               (proc      : :procedure)
                               ttl: (ttl : :integer := 60)
                               search: (search : LogSearchConfig := (LogSearchConfig))
                               stream: (stream-config : LogStreamConfig := (LogStreamConfig)))
    => :void
    (using (store (make-memory-keystore #u8(1 2 3)) : Keystore)
      (unwind-protect
        (using ((ca (open-capability-context ":memory:" store) : ucan/CapabilityContext)
                (cb (open-capability-context ":memory:" store) : ucan/CapabilityContext))
          (unwind-protect
            (let ((a (store.generate-key!)) (b (store.generate-key!))
                  (expire (+ (current-time-seconds) 7200))
                  (config (normalize-host-config (HostConfig memory-budget: (expt 2 28))
                                                  max-connections: 8 max-streams: 16)))
              (ucan/CapabilityContext-add-root! ca a)
              (ucan/CapabilityContext-add-root! cb b)
              (for-each
               (lambda (protocol)
                 (ucan/CapabilityContext-add-input-anchor!
                  cb (ucan/CapabilityContext-grant! ca ucan/DELEGATE a b protocol expire)))
               ["/network" "/ensemble/actor" proto:/sys/logger proto:/actor/control])
              (for-each
               (lambda (protocol)
                 (ucan/CapabilityContext-add-input-anchor!
                  ca (ucan/CapabilityContext-grant! cb ucan/DELEGATE b a protocol expire)))
               ["/network" "/ensemble/actor"])
              (using (server (new-host b cb config: config resolver-config: #f
                                      listen: [(InetAddress localhost4 0)]) : Host)
                (unwind-protect
                  (using (client (new-host a ca config: config resolver-config: #f) : Host)
                    (unwind-protect
                      (using ((resolver (client.resolver) : Resolver)
                              (control (server.network-control) : NetworkControl)
                              (supervisor (server.supervisor) : Supervisor))
                        (resolver.add-host! b (control.listening))
                        (supervisor.start!
                         (new-logger-params
                          (LoggerConfig download-ttl: ttl search: search stream: stream-config
                                        file: (LogFileConfig directory: "." file: "test.log"))
                          directory: directory on-error: void))
                        (thread-join!/error
                         (spawn/name 'logger-download-client
                           logger-download-client-thread client server proc a b)))
                      (client.close)))
                  (server.close))))
            (ucan/CapabilityContext-close ca)
            (ucan/CapabilityContext-close cb)))
        (store.close)))
    (void))

  (def (logger-download-client-thread (client : Host)
                                      (server : Host)
                                      (proc   : :procedure)
                                      (a      : :string)
                                      (b      : :string))
    => :void
    (call-with-host client
      (lambda ()
        (register-actor!)
        (proc client server (new-logger (Handle b actor:/sys/logger)) a b)))
    (void))

  (deflogger stream-log name: "/test/logger-stream/worker" level: VERBOSE)
  (deflogger quiet-log name: "/test/logger-stream/quiet" level: VERBOSE)
  (deflogger other-log name: "/test/logger-other" level: VERBOSE)

  (def (stream-sinks)
    => :list
    (filter (cut string-prefix? "/system/log/stream/" <>) (current-log-sinks)))

  (def (wait-for-stream-state (predicate : :procedure))
    => :void
    (let (deadline (+ (##current-time-point) 5))
      (let loop ()
        (unless (predicate)
          (when (> (##current-time-point) deadline)
            (error "log stream state did not settle"))
          (thread-sleep! .01)
          (loop)))))

  (def download-test
    (test-suite "Logger downloads"
      (test-case "remote file tail follows a worker through append, rotation and idle disconnect"
        (call-with-temporary-directory "logger-file-follow-"
          (lambda (dir)
            (call-with-logger-hosts dir
              (lambda ((client : Host) (server : Host) (logger : Logger) a b)
                (let (path (path-expand "test.log" dir))
                  (logger.set-level! ERROR)
                  ;; Leave a long prefix outside the requested tail.
                  (call-with-output-file [path: path append: #t]
                    (lambda (port) (display (make-string 10000 #\x) port) (newline port)
                                   (display "first\nsecond\n" port)))
                  (check-exception (logger.follow-log "../test.log" 1) ActorError?)
                  (using ((ticket (logger.follow-log "test.log" 2) : DataTransfer)
                          (reader (open-buffered-reader (open-data-reader client b ticket)) : BufferedReader))
                    (unwind-protect!
                      (begin
                        (check (reader.read-line-utf8) => "first")
                        (check (reader.read-line-utf8) => "second")
                        (call-with-output-file [path: path append: #t]
                          (lambda (port) (display "third\n" port)))
                        (check (reader.read-line-utf8) => "third")
                        (rename-file path (string-append path "~1"))
                        (write-bytes path (string->utf8 "replacement\n"))
                        (check (reader.read-line-utf8) => "replacement"))
                      (reader.close)))
                  ;; With capacity one a fresh ticket proves the idle follow
                  ;; released its reservation after the peer closed the stream.
                  (wait-for-stream-state
                   (lambda ()
                     (try (logger.follow-log "test.log" 0)
                          (catch (ActorError? _) #f))))))
              stream: (LogStreamConfig max-streams: 1)))))

      (test-case "remote live stream filters records and closes an idle subscription"
        (call-with-temporary-directory "logger-stream-"
          (lambda (dir)
            (call-with-logger-hosts dir
              (lambda ((client : Host) (server : Host) (logger : Logger) a b)
                (logger.set-level! VERBOSE)
                (using ((ticket (logger.stream "/system/log/stream/test" ERROR [["/test/logger-stream/*" . DEBUG]
                                                       ["/test/logger-stream/quiet" . ERROR]]) : DataTransfer)
                        (control (client.network-control) : NetworkControl))
                  (check ticket.live => #t)
                  (check ticket.encoding => 'none)
                  (check ticket.token.audience => a)
                  (check-exception (control.open-stream! b ticket.protocol) io-error?)
                  (using (reader (open-buffered-reader (open-data-reader client b ticket)) : BufferedReader)
                    (unwind-protect!
                      (begin
                        (wait-for-stream-state (lambda () (= (length (stream-sinks)) 1)))
                        (check-exception (open-data-reader client b ticket) io-error?)
                        (check-exception (logger.stream "/system/log/stream/test" INFO) ActorError?)
                        (logger.set-level! ERROR)
                        (stream-log.debug "ignored-system-level")
                        (logger.set-level! VERBOSE)
                        (logger.set-source-level! "/test/logger-stream/worker" ERROR)
                        (stream-log.debug "ignored-source-level")
                        (logger.set-source-level! "/test/logger-stream/worker" VERBOSE)
                        (other-log.info "ignored-default")
                        (quiet-log.warn "ignored-exact")
                        (stream-log.debug "kept-subsystem")
                        (quiet-log.error "kept-exact")
                        (other-log.error "kept-default")
                        (check (reader.read-line-utf8) ? (cut string-contains <> "kept-subsystem"))
                        (check (reader.read-line-utf8) ? (cut string-contains <> "kept-exact"))
                        (check (reader.read-line-utf8) ? (cut string-contains <> "kept-default")))
                      (reader.close)))
                  ;; No new records are needed to observe the client's close.
                  (wait-for-stream-state (lambda () (null? (stream-sinks))))
                  (check (logger.stream "/system/log/stream/test" INFO) ? DataTransfer?)
                  (check (logger.status) ? LoggerStatus?)))
              stream: (LogStreamConfig max-streams: 1)))))

      (test-case "named streams support inspection, dynamic levels, removal and name reuse"
        (call-with-temporary-directory "logger-stream-name-"
          (lambda (dir)
            (call-with-logger-hosts dir
              (lambda ((client : Host) (server : Host) (logger : Logger) a b)
                (logger.set-level! VERBOSE)
                (check-exception (logger.stream sink:/system/log/rotate ERROR) ActorError?)
                (using (ticket (logger.stream "admin-tail" ERROR) : DataTransfer)
                  (check-exception (logger.stream "admin-tail" ERROR) ActorError?)
                  (check-exception (logger.attach-sink! (LoggerSinkConfig name: "admin-tail")) ActorError?)
                  (logger.set-sink-level! "admin-tail" WARN)
                  (using ((status (logger.status) : LoggerStatus)
                          (sink (find (lambda ((entry :- LoggerSinkStatus))
                                        (string=? entry.name "admin-tail")) status.sinks) : LoggerSinkStatus))
                    (check sink.state => 'starting)
                    (check sink.level => WARN)
                    (check sink.required => #f))
                  (using (reader (open-buffered-reader (open-data-reader client b ticket)) : BufferedReader)
                    (unwind-protect!
                      (begin
                        (wait-for-stream-state (lambda () (member "admin-tail" (logger.sinks))))
                        (logger.set-sink-level! "admin-tail" DEBUG)
                        (using ((status (logger.status) : LoggerStatus)
                                (sink (find (lambda ((entry :- LoggerSinkStatus))
                                              (string=? entry.name "admin-tail")) status.sinks) : LoggerSinkStatus))
                          (check sink.state => 'running)
                          (check sink.level => DEBUG))
                        (other-log.debug "enabled-dynamically")
                        (check (reader.read-line-utf8) ? (cut string-contains <> "enabled-dynamically"))
                        (logger.set-sink-level! "admin-tail" ERROR)
                        (other-log.debug "disabled-dynamically")
                        (other-log.error "still-enabled")
                        (check (reader.read-line-utf8) ? (cut string-contains <> "still-enabled"))
                        (check-exception (logger.stream "admin-tail" ERROR) ActorError?)
                        (logger.remove-sink! "admin-tail")
                        (check (member "admin-tail" (logger.sinks)) => #f))
                      (reader.close))))
                ;; Removal must release the reservation before replying. Old local
                ;; retirement messages cannot remove a new incarnation by name.
                (for-each
                 (lambda (_)
                   (using ((ticket (logger.stream "admin-tail" ERROR) : DataTransfer)
                           (reader (open-data-reader client b ticket) : Reader))
                     (unwind-protect!
                       (begin
                         (wait-for-stream-state (lambda () (member "admin-tail" (logger.sinks))))
                         (logger.remove-sink! "admin-tail"))
                       (reader.close))))
                 '(1 2 3))
                (using (ticket (logger.stream "admin-tail" ERROR) : DataTransfer)
                  (logger.remove-sink! "admin-tail")
                  (check-exception (open-data-reader client b ticket) io-error?))
                (using (status (logger.status) : LoggerStatus)
                  (check (map (lambda ((sink :- LoggerSinkStatus)) sink.name) status.sinks)
                         => [sink:/system/log/rotate])))))))

      (test-case "unclaimed live tickets expire and release capacity without attaching sinks"
        (call-with-temporary-directory "logger-stream-expiry-"
          (lambda (dir)
            (call-with-logger-hosts dir
              (lambda ((client : Host) (server : Host) (logger : Logger) a b)
                (using (ticket (logger.stream "/system/log/stream/test" INFO) : DataTransfer)
                  (check (stream-sinks) => [])
                  (check-exception (logger.stream "/system/log/stream/test" INFO) ActorError?)
                  (thread-sleep! (seconds->time (+ ticket.token.expire 1)))
                  (check-exception (open-data-reader client b ticket) io-error?)
                  (check (logger.stream "/system/log/stream/test" INFO) ? DataTransfer?)))
              stream: (LogStreamConfig ttl: 2 max-streams: 1)))))

      (test-case "active live streams end when their grant expires"
        (call-with-temporary-directory "logger-stream-active-expiry-"
          (lambda (dir)
            (call-with-logger-hosts dir
              (lambda ((client : Host) (server : Host) (logger : Logger) a b)
                (using ((ticket (logger.stream "/system/log/stream/test" ERROR) : DataTransfer)
                        (reader (open-data-reader client b ticket) : Reader))
                  (unwind-protect!
                    (begin
                      (wait-for-stream-state (lambda () (pair? (stream-sinks))))
                      (thread-sleep! (seconds->time (+ ticket.token.expire 1)))
                      (wait-for-stream-state (lambda () (null? (stream-sinks))))
                      (check (logger.status) ? LoggerStatus?))
                    (reader.close))))
              stream: (LogStreamConfig ttl: 3)))))

      (test-case "service shutdown cancels idle live streams and pending tickets"
        (call-with-temporary-directory "logger-stream-stop-"
          (lambda (dir)
            (call-with-logger-hosts dir
              (lambda ((client : Host) (server : Host) (logger : Logger) a b)
                (using ((active (logger.stream "/system/log/stream/test" ERROR) : DataTransfer)
                        (pending (logger.stream "/system/log/stream/pending" ERROR) : DataTransfer)
                        (reader (open-data-reader client b active) : Reader)
                        (supervisor (server.supervisor) : Supervisor))
                  (unwind-protect!
                    (begin
                      (wait-for-stream-state (lambda () (pair? (stream-sinks))))
                      (check (supervisor.stop! actor:/sys/logger) => #t)
                      (check (stream-sinks) => [])
                      (check-exception (open-data-reader client b pending) io-error?)
                      (check-exception (reader.read (make-u8vector 1)) io-error?))
                    (reader.close))))))))

      (test-case "a stalled remote consumer is detached while the Logger remains usable"
        (call-with-temporary-directory "logger-stream-overflow-"
          (lambda (dir)
            (call-with-logger-hosts dir
              (lambda ((client : Host) (server : Host) (logger : Logger) a b)
                ;; Keep the test's bulk traffic out of the rotating file sink.
                (logger.set-sink-level! sink:/system/log/rotate CRITICAL)
                (using ((ticket (logger.stream "/system/log/stream/test" ERROR) : DataTransfer)
                        (reader (open-data-reader client b ticket) : Reader))
                  (unwind-protect!
                    (begin
                      (wait-for-stream-state (lambda () (pair? (stream-sinks))))
                      (let (payload (make-string 1048576 #\x))
                        (for-each (lambda (_) (stream-log.error payload)) '(1 2 3 4 5 6 7 8)))
                      (wait-for-stream-state (lambda () (null? (stream-sinks))))
                      (check (logger.status) ? LoggerStatus?)
                      (check (logger.stream "/system/log/stream/test" ERROR) ? DataTransfer?))
                    (reader.close))))
              stream: (LogStreamConfig buffer: 1 max-streams: 1)))))

      (test-case "remote inventory and snapshots compress plain logs but preserve gzip archives"
        (call-with-temporary-directory "logger-download-"
          (lambda (dir)
            (let ((plain #u8(1 2 3 4 5))
                  (gzip (compress-gz #u8(6 7 8 9)))
                  (active (path-expand "test.log" dir))
                  (archive (path-expand "test.log~1.gz" dir)))
              (write-bytes active plain)
              (write-bytes archive gzip)
              (call-with-logger-hosts dir
                (lambda ((client : Host) (server : Host) (logger : Logger) a b)
                  (let (inventory (logger.list-logs))
                    (check (map (lambda ((file :- LogFile)) file.name) inventory)
                           => ["test.log" "test.log~1.gz"]))
                  (using ((first (logger.get-log "test.log") : LogDownload)
                          (second (logger.get-log "test.log~1.gz") : LogDownload)
                          (out (client.network-control) : NetworkControl))
                    (check first.name => "test.log")
                    (check first.size => (u8vector-length plain))
                    (check first.compression => 'none)
                    (check first.transfer.encoding => 'zlib)
                    (check second.size => (u8vector-length gzip))
                    (check second.compression => 'gzip)
                    (check second.transfer.encoding => 'none)
                    (check first.transfer.token.audience => a)
                    (check second.transfer.token.audience => a)
                    (check (<= first.transfer.token.expire (+ (current-time-seconds) 60)) => #t)
                    ;; Preserve the opened inode and its captured length despite
                    ;; appending, rotation, retention, and pathname reuse.
                    (call-with-output-file [path: active append: #t]
                      (lambda (port) (write-u8 42 port)))
                    (rename-file active (path-expand "retired" dir))
                    (delete-file (path-expand "retired" dir))
                    (write-bytes active #u8(99))
                    (delete-file archive)
                    ;; A missing grant must not consume the one-shot handler.
                    (check-exception (out.open-stream! b first.transfer.protocol) io-error?)
                    (for-each
                     (lambda ((download :- LogDownload) bytes)
                       (using (reader (open-data-reader client b download.transfer) : Reader)
                         (unwind-protect!
                           (check (read-all-from-reader reader) => bytes)
                           (reader.close)))
                       (check-exception (open-data-reader client b download.transfer) io-error?))
                     [first second] [plain gzip]))))))))

      (test-case "remote regex pages preserve snapshots and can continue from another actor on the same Host"
        (call-with-temporary-directory "logger-search-remote-"
          (lambda (dir)
            (let (path (path-expand "test.log" dir))
              (write-bytes path (string->utf8 "INFO ignored\nERROR λ\nWARN τέλος\n"))
              (call-with-logger-hosts dir
                (lambda ((client : Host) (server : Host) (logger : Logger) a b)
                  (using (first (logger.search-logs "^(ERROR|WARN) ") : LogSearchPage)
                    (check (length first.matches) => 1)
                    (check first.cursor.peer.host => b)
                    (check first.cursor.token.audience => a)
                    (check first.cursor.token.subject => b)
                    (check (> first.cursor.token.expire
                              (+ (current-time-seconds) default-reply-timeout)) => #t)
                    (check-exception (logger.search-logs ".") ActorError?)
                    ;; Neither knowing the protocol nor tampering with a signed
                    ;; grant allows advancing the child actor's cursor.
                    (let (reply (->> first.cursor.peer (!SearchNext) first.cursor.token.protocol timeout: 5))
                      (check (!Error-code reply) => actor-error-auth-required)
                      (check (!Error-protocol reply) => proto:/ensemble/host))
                    (using ((context (server.capability-context) : CapabilityContext)
                            (bad (struct-copy first.cursor.token) : ucan/Token))
                      (check-exception
                       (logger.search-next
                        (LogSearchCursor peer: first.cursor.peer
                                         token: (context.grant! ucan/DELEGATE b first.cursor.peer.host
                                                 first.cursor.token.protocol first.cursor.token.expire)))
                       ActorError?)
                      (set! bad.expire (+ bad.expire 60))
                      (check-exception
                       (logger.search-next (LogSearchCursor peer: first.cursor.peer token: bad))
                       ActorError?))
                    (using (match (car first.matches) : LogMatch)
                      (check match.name => "test.log")
                      (check match.line => 2)
                      (check match.text => "ERROR λ"))
                    (rename-file path (path-expand "retired" dir))
                    (delete-file (path-expand "retired" dir))
                    (write-bytes path (string->utf8 "ERROR replacement\n"))
                    (using (second
                            (thread-join!/error
                             (spawn/name 'logger-search-second-client
                               (lambda ()
                                 (call-with-host client
                                   (lambda ()
                                     (register-actor!)
                                     (logger.search-next first.cursor)))))) : LogSearchPage)
                      (check (length second.matches) => 1)
                      (using (match (car second.matches) : LogMatch)
                        (check match.line => 3)
                        (check match.text => "WARN τέλος"))
                      (logger.close-search! second.cursor)
                      (check-exception (logger.search-next second.cursor) ActorError?)))
                  (using (page (logger.search-logs "absent") : LogSearchPage)
                    (check page.matches => [])
                    (check page.cursor => #f))
                  (check-exception (logger.search-logs "[") ActorError?)
                  (check (logger.status) ? LoggerStatus?))
                search: (LogSearchConfig page-matches: 1 max-searches: 1))))))

      (test-case "cursor actors serialize requests and allow unlimited search capacity"
        (call-with-temporary-directory "logger-search-concurrent-"
          (lambda (dir)
            (write-bytes (path-expand "test.log" dir) (string->utf8 "one\ntwo\nthree\nfour\n"))
            (call-with-logger-hosts dir
              (lambda ((client : Host) (server : Host) (logger : Logger) a b)
                (using ((first (logger.search-logs ".") : LogSearchPage)
                        (other (logger.search-logs ".") : LogSearchPage))
                  (let (workers
                        (map (lambda (_)
                               (spawn/name 'logger-search-concurrent
                                 (lambda ()
                                   (register-actor!)
                                   (logger.search-next first.cursor)))) [1 2]))
                    (let (lines
                          (map (lambda (worker)
                                 (using (page (thread-join!/error worker) : LogSearchPage)
                                   (using (match (car page.matches) : LogMatch) match.line))) workers))
                      (check (or (equal? lines [2 3]) (equal? lines [3 2])) => #t)))
                  (logger.close-search! first.cursor)
                  (logger.close-search! other.cursor)))
              search: (LogSearchConfig page-matches: 1 max-searches: 0)))))

      (test-case "grant expiry retires the search actor and releases capacity"
        (call-with-temporary-directory "logger-search-expiry-"
          (lambda (dir)
            (write-bytes (path-expand "test.log" dir) (string->utf8 "one\ntwo\n"))
            (call-with-logger-hosts dir
              (lambda ((client : Host) (server : Host) (logger : Logger) a b)
                (using ((page (logger.search-logs ".") : LogSearchPage)
                        (actors (server.actor-host) : ActorHost)
                        (peer (actors.lookup page.cursor.peer.actor) : LocalActor))
                  (thread-sleep! (seconds->time (+ page.cursor.token.expire .1)))
                  (check (thread-join! peer.thread 1 'still-running) ? void?)
                  (check-exception (logger.search-next page.cursor) ActorError?)
                  (check (logger.search-logs "absent") ? LogSearchPage?)))
              search: (LogSearchConfig ttl: 2 page-matches: 1 max-searches: 1)))))

      (test-case "Logger shutdown joins cursor actors and retires their handles"
        (call-with-temporary-directory "logger-search-shutdown-"
          (lambda (dir)
            (write-bytes (path-expand "test.log" dir) (string->utf8 "one\ntwo\n"))
            (call-with-logger-hosts dir
              (lambda ((client : Host) (server : Host) (logger : Logger) a b)
                (using ((page (logger.search-logs ".") : LogSearchPage)
                        (actors (server.actor-host) : ActorHost)
                        (peer (actors.lookup page.cursor.peer.actor) : LocalActor)
                        (supervisor (server.supervisor) : Supervisor))
                  (check (supervisor.stop! actor:/sys/logger) => #t)
                  (check (thread-join! peer.thread 0 'still-running) ? void?)
                  (check-exception (logger.search-next page.cursor) ActorError?)))
              search: (LogSearchConfig page-matches: 1)))))

      (test-case "bad selections report actor errors without stopping the service"
        (call-with-temporary-directory "logger-download-"
          (lambda (dir)
            (call-with-logger-hosts dir
              (lambda ((client : Host) (server : Host) (logger : Logger) a b)
                (for-each
                 (lambda (name) (check-exception (logger.get-log name) ActorError?))
                 ["../secret" "/etc/passwd" "unrelated" "test.log~missing"])
                (check-exception (logger.list-logs "missing") ActorError?)
                (using (status (logger.status) : LoggerStatus)
                  (check status.state => 'running))
                (check (length (logger.list-logs)) => 1))))))

      (test-case "unclaimed downloads expire according to Logger configuration"
        (call-with-temporary-directory "logger-download-"
          (lambda (dir)
            (call-with-logger-hosts dir
              (lambda ((client : Host) (server : Host) (logger : Logger) a b)
                (using ((download (logger.get-log "test.log") : LogDownload)
                        (control (server.network-control) : NetworkControl))
                  (thread-sleep! (seconds->time (+ download.transfer.token.expire 1)))
                  (check-exception (open-data-reader client b download.transfer) io-error?)
                  (check (control.remove-stream-handler! download.transfer.protocol) => #f)))
              ttl: 3)))))))
 (else (export)))

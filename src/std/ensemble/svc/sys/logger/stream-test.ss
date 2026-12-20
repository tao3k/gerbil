;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        :std/actor
        :std/error
        :std/interface
        :std/log/interface
        :std/log/level
        :std/list/walist
        :std/time/precise
        :std/sync/channel
        :std/sync/threads
        :std/format
        :std/serde/marshal
        :std/serde/unmarshal
        (only-in ./interface LogStreamConfig LoggerConfig)
        (only-in ./proto !Stream)
        ./stream)
(export stream-test)

(def stream-test
  (test-suite "Logger stream sinks"
    (test-case "configuration and filters survive format and wire serialization"
      (using (config (read-object-from-string (format "%s" (LoggerConfig))) : LoggerConfig)
        (check config.stream.ttl => 300)
        (check config.stream.buffer => 256)
        (check config.stream.max-streams => 16))
      (let (request (!Stream name: "tail" level: INFO sources: [["/app/*" . DEBUG] ["/app/db" . WARN]]))
        (for-each
         (lambda ((copy : !Stream))
           (check copy.name => "tail")
           (check copy.level => INFO)
           (check copy.sources => [["/app/*" . DEBUG] ["/app/db" . WARN]]))
         [(read-object-from-string (format "%s" request)) (unmarshal (marshal request))]))
      (check-exception (LogStreamConfig buffer: 0) ContractViolation?)
      (check-exception (!Stream name: "tail" level: INFO sources: [["/app" . "DEBUG"]]) ContractViolation?))

    (test-case "exact sources override first matching subsystem and default"
      (thread-join!/error
       (spawn/name 'logger-stream-filter-test
         (lambda ()
           (using ((entry (logger-stream name: "tail" owner: (actor-local-peer) default: WARN level: VERBOSE
                                         sources: [["/app/*" . DEBUG] ["/app/db" . ERROR]
                                                   ["/app/nested/*" . VERBOSE]]
                                         records: (make-channel 2)) : logger-stream)
                   (sink (LogSink entry) : LogSink)
                   (logger (Logger sink) : Logger))
             (check (logger.level) => VERBOSE)
             (logger.set-level! INFO)
             (check (logger.level) => VERBOSE)
             (check entry.default => INFO)
             (check (logger-stream-source-level entry "/app/db") => ERROR)
             (check (logger-stream-source-level entry "/app/worker") => DEBUG)
             (check (logger-stream-source-level entry "/app/nested/job") => DEBUG)
             (check (logger-stream-source-level entry "/application/job") => INFO)
             (check (logger-stream-source-level entry "/app") => INFO)
             (sink.start!)
             (sink.start!)
             (check entry.state => 'pending))))))

    (test-case "overflow stops admission once without blocking or growing the queue"
      (thread-join!/error
       (spawn/name 'logger-stream-overflow-test
         (lambda ()
           (using ((entry (logger-stream name: "tail" owner: (actor-local-peer) default: INFO level: INFO
                                         sources: [] records: (make-channel 1) state: 'active) : logger-stream)
                   (sink (LogSink entry) : LogSink))
             (let ((record (Record (current-time-coarse) INFO "/test" "kept" (wanullq)))
                   (ignored (Record (current-time-coarse) DEBUG "/test" "ignored" (wanullq))))
               (sink.log ignored)
               (check (channel-try-get entry.records 'empty) => 'empty)
               (sink.log record)
               (sink.log record)
               (check entry.state => 'stopping)
               (using (event (<- protocol: proto:logger/stream timeout: 1 (_ @message)) : !LoggerStreamStop)
                 (check event.stream => entry)
                 (check event.reason => 'overflow))
               (sink.log record)
               (sink.stop!)
               (check (channel-try-get entry.records) => record)
               (check (channel-try-get entry.records 'empty) => 'empty)
               (check-exception (<- protocol: proto:logger/stream timeout: .01 (_ @message)) Timeout?)))))))))

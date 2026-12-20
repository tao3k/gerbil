;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Borrowed Logger administration facade
(import :std/actor
        (only-in :std/ensemble/client/interface service-request)
        :std/interface
        :std/time/time
        (only-in :std/ensemble/svc/proto/data DataTransfer)
        ./interface
        ./proto)
(export new-logger)

(defclass logger-client
  ((peer    : Peer)
   (timeout : :real))
  final: #t)

;; Handle calls use the current ActorHost and its ordinary capability checks.
(def (new-logger (peer : Peer)
                 timeout: (timeout : :real := default-reply-timeout))
  => Logger
  (Logger (logger-client peer: peer timeout: timeout)))

(defcall-actor (call-logger (self    : logger-client)
                           (request : :t)
                           (protocol : :string := proto:/sys/logger))
  (service-request self.peer request protocol timeout: self.timeout)
  error: "logger request failed")

(defcall-actor (call-logger-search (self    : logger-client)
                                  (cursor  : LogSearchCursor)
                                  (request : :t))
  (if (time-seconds-before? cursor.token.expire)
    (let ((reply-protocol (actor-next-interaction-protocol!))
          (deadline (min cursor.token.expire (+ (##current-time-point) self.timeout))))
      (send-message!
       (Envelope source: (actor-local-peer) dest: cursor.peer
                 message: request protocol: cursor.token.protocol
                 auth: (Auth auth: cursor.token)
                 continue: (Continue protocol: reply-protocol)
                 expire: (exact (ceiling deadline))))
      (<- protocol: reply-protocol
          timeout: (seconds->time deadline)
          (_ @message)))
    (!Error "search cursor expired"))
  error: "logger search request failed")

(implement Logger logger-client
  (stream (lambda (self name level sources)
            (: (call-logger self (!Stream name: name level: level sources: sources)) DataTransfer)))
  (list-logs (lambda (self sink) (: (call-logger self (!ListLogs sink: sink)) :list)))
  (get-log (lambda (self name sink)
             (: (call-logger self (!GetLog name: name sink: sink)) LogDownload)))
  (follow-log
   (lambda (self name lines sink)
     (: (call-logger self (!FollowLog name: name lines: lines sink: sink)) DataTransfer)))
  (search-logs (lambda (self pattern sink)
                 (: (call-logger self (!SearchLogs pattern: pattern sink: sink)) LogSearchPage)))
  (search-next (lambda (self cursor)
                 (: (call-logger-search self cursor (!SearchNext)) LogSearchPage)))
  (close-search! (lambda (self cursor)
                   (: (call-logger-search self cursor (!SearchClose)) :void)))
  (status (lambda (self) (: (call-logger self (!Status) proto:/actor/control) LoggerStatus)))
  (level (lambda (self) (: (call-logger self (!GetLevel)) :fixnum)))
  (set-level! (lambda (self level) (: (call-logger self (!SetLevel level: level)) :void)))
  (sources (lambda (self) (: (call-logger self (!GetSources)) :list)))
  (set-source-level! (lambda (self name level)
                      (: (call-logger self (!SetSourceLevel name: name level: level)) :void)))
  (sinks (lambda (self) (: (call-logger self (!GetSinks)) :list)))
  (set-sink-level! (lambda (self name level)
                    (: (call-logger self (!SetSinkLevel name: name level: level)) :void)))
  (attach-sink! (lambda (self config) (: (call-logger self (!AttachSink config: config)) :void)))
  (remove-sink! (lambda (self name) (: (call-logger self (!RemoveSink name: name)) :void))))

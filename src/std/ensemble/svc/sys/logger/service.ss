;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Logger lifecycle; sink start/stop remains ordered by the system logger
(import :std/error
        :std/interface
        :std/actor
        :std/log
        (only-in :std/log/system system-log-lovel)
        :std/hash/types
        :std/sync/channel
        :std/sync/completion
        :std/sync/threads
        :std/ensemble/svc/util
        :std/time/time
        :std/ensemble/host/interface
        :std/ensemble/svc/proto/data
        :std/ensemble/host/util
        :std/ensemble/host/supervisor/interface
        :std/ensemble/server/config
        (except-in ./interface Logger)
        ./proto
        ./files
        ./search
        ./stream)
(export new-logger-params
        logger-exit-on-error
        call-with-application-log-files
        new-logger-file-sink)

(deflogger log name: "/ensemble/svc/sys/logger")
(def proto:logger/events "/sys/logger/events/local")
(def logger-owner-mutex (make-mutex 'logger-service))
(def logger-owner #f)

(defstruct logger-request
  ((request :? Envelope := #f)))

(defclass (logger-sink logger-request)
  ((config  :  LoggerSinkConfig)
   (sink    :  LogSink)
   (events  :  Channel)
   (monitor :? :thread := #f)
   (state   :~ (one-of starting running failed) := 'starting)
   (failure :? :string := #f))
  final: #t)

(definstance AppLogFiles (Table :string LogFiles))

(defclass logger-service
  ((peer         : LocalActor)
   (ready        : Completion)
   (factories    : :list)
   (on-error     : :procedure)
   (download-ttl : :fixnum)
   (search       : LogSearchConfig)
   (searches     : :list := [])
   (stream       : LogStreamConfig)
   (streams      : :list := [])
   (sinks        : HashTable := (make-hash-table))
   (app-files    :- AppLogFiles := (:> AppLogFiles (make-hash-table-string)))
   (monitors     : :list := [])
   (policies     : :list := []))
  final: #t)

;; Local-only messages: neither worker identities nor runtime sinks have a wire reader.
(defstruct !ApplicationLogFiles
  ((name  : :string)
   (files :? LogFiles)))

(defcall-actor (application-log-files! (owner : LocalActor) (name : :string) (files :? LogFiles))
  (->> owner (!ApplicationLogFiles name files) proto:logger/events)
  error: "application log registration failed")

;; The application owns sink startup, writes, failure policy and shutdown.
(def (call-with-application-log-files (name : :string) (sink : LogFiles) (proc : :procedure))
  (let (thread (do-with-lock logger-owner-mutex logger-owner))
    (unless thread
      (raise-context-error call-with-application-log-files "no Logger service is running"))
    (let (owner (LocalActor thread))
      (application-log-files! owner name sink)
      (unwind-protect! (proc) (application-log-files! owner name #f)))))

(defclass !LoggerEvent
  ((sink  : logger-sink)
   (event : :list))
  final: #t)
(defclass !LoggerPolicyDone
  ((thread : :thread))
  final: #t)

;; Fatal reporting bypasses the system logger and its failed sink.
(def (logger-exit-on-error (exception : :t))
  => :void
  (using (console (console-log-sink) : LogSink)
    (deflogger-macros console "/ensemble/svc/sys/logger")
    (console.critical "logger service failed" exception: (exception->string exception)))
  (exit 1))

(def (logger-reply! (request : Envelope)
                    (result  : :t))
  => :void
  (try (send-reply! result request)
       (catch (e)
         (log.debug "logger reply refused" exception: (exception->string e)))))

(def (logger-finish-request! (entry  : logger-request)
                             (result : :t))
  => :void
  (when entry.request
    (logger-reply! entry.request result)
    (set! entry.request #f)))

;; One lightweight actor bridges a sink's channel into the service mailbox.
;; A terminal event ends the bridge; only the system logger stops the sink.
(def (logger-events-thread (owner : LocalActor)
                           (entry : logger-sink))
  => :void
  (let loop ()
    (let (event (channel-get entry.events))
      (-> owner (!LoggerEvent sink: entry event: event) proto:logger/events)
      (match event
        ([type . _]
         (unless (memq type '(startup-error error shutdown)) (loop)))))))

;; Hooks may alert through other actors without blocking inspection or restart.
;; Their lifetime is owned: hooks must return, and service shutdown joins them.
(def (logger-error! (self      : logger-service)
                    (exception : :t))
  => :void
  (let (worker (spawn/name 'logger/on-error logger-policy-thread self exception))
    (set! self.policies (cons worker self.policies))))

(def (logger-policy-thread (self      : logger-service)
                           (exception : :t))
  => :void
  (try (self.on-error exception)
       (catch (e) (logger-exit-on-error e)))
  (-> self.peer (!LoggerPolicyDone thread: (current-thread)) proto:logger/events))

(def (logger-find-stream (self : logger-service)
                         (name : :string))
  => (Maybe logger-stream)
  (find (lambda ((entry :- logger-stream)) (and (not entry.path) (string=? entry.name name))) self.streams))

(def (logger-check-sink-name! (self : logger-service)
                              (name : :string))
  => :void
  (for-each (lambda ((entry :- logger-stream))
              (when (completion-ready? entry.done) (logger-retire-stream! self entry)))
            self.streams)
  (when (or (hash-key? self.sinks name)
            (hash-key? self.app-files name)
            (logger-find-stream self name)
            (member name (current-log-sinks)))
    (raise-contract-violation logger-check-sink-name! "log sink name is already in use" name)))

(def (logger-attach! (self    : logger-service)
                     (request :? Envelope)
                     (config  : LoggerSinkConfig))
  => :void
  (logger-check-sink-name! self config.name)
  (let (factory (assoc config.kind self.factories))
    (unless factory
      (raise-bad-argument logger-attach! "configured log sink kind" config.kind))
    (let (events (make-channel))
      (using (sink ((cdr factory) config.name config.options events) : LogSink)
        (using (entry (logger-sink config: config sink: sink events: events request: request) : logger-sink)
          (hash-put! self.sinks config.name entry)
          (set! entry.monitor (spawn/name 'logger/events logger-events-thread self.peer entry))
          (set! self.monitors (cons entry self.monitors))
          (add-system-sink! sink))))))

(def (logger-status (self : logger-service))
  => LoggerStatus
  (let (sinks
        (map (lambda ((entry :- logger-sink))
               (LoggerSinkStatus name: entry.config.name level: (entry.sink.level)
                                 required: entry.config.required state: entry.state
                                 exception: entry.failure))
             (hash-values self.sinks)))
    (LoggerStatus
     state: (cond
             ((not (completion-ready? self.ready)) 'starting)
             ((find (lambda ((sink :- LoggerSinkStatus))
                      (and sink.required (not (eq? sink.state 'running)))) sinks) 'failed)
             (else 'running))
     sinks: (append sinks
                    (filter-map
                     (lambda ((entry :- logger-stream))
                       (do-with-lock entry.mutex
                         (and (not entry.path) (memq entry.state '(pending active))
                              (LoggerSinkStatus name: entry.name level: entry.default required: #f
                                                state: (if (eq? entry.state 'pending) 'starting 'running)))))
                     self.streams)))))

(def (logger-files (self : logger-service)
                   (sink : :string))
  => LogFiles
  (or (hash-get self.app-files sink)
      (using (entry (hash-ref self.sinks sink) : logger-sink)
        (LogFiles entry.sink))))

;; The Host has already authenticated remote source handles. Local callers use
;; this Host's DID. The actor request never chooses another download audience.
(def (logger-get-log (self    : logger-service)
                     (request : Envelope)
                     (name    : :string)
                     (sink    : :string))
  => LogDownload
  (using ((host (current-host) : Host)
          (control (host.network-control) : NetworkControl)
          (files (logger-files self sink) : LogFiles))
    (let ((client (request-source-host request (control.host)))
          (expire (+ (current-time-seconds) self.download-ttl)))
      (using (source (files.open-log name) : LogSource)
        ;; serve-data! takes ownership on entry, including publication failure.
        (LogDownload name: name size: source.size compression: source.compression
                     transfer: (serve-data! host client source.reader expire
                                encoding: (if (eq? source.compression 'none) 'zlib 'none)))))))

(def (logger-remove! (self : logger-service)
                     (name : :string))
  => :void
  (when (string=? name sink:/system/log/rotate)
    (raise-contract-violation logger-remove! "cannot remove the primary log sink" name))
  (cond
   ((logger-find-stream self name)
    => (lambda ((entry :- logger-stream))
         (using ((host (current-host) : Host)
                 (control (host.network-control) : NetworkControl))
           (logger-stream-stop! entry control))
         (logger-retire-stream! self entry)))
   (else
    (using (entry (hash-ref self.sinks name) : logger-sink)
      (remove-system-sink! name)
      (hash-remove! self.sinks name)
      (logger-finish-request! entry (!Error "log sink removed"))))))

(def (logger-set-sink-level! (self  : logger-service)
                             (name  : :string)
                             (level : :fixnum))
  => :void
  (cond
   ((logger-find-stream self name)
    => (lambda ((entry :- logger-stream))
         (using (sink (LogSink entry) : LogSink) (sink.set-level! level))))
   (else (set-sink-log-level! name level))))

(def (logger-start-search! (self    : logger-service)
                          (request : Envelope)
                          (pattern : :string)
                          (sink    : :string))
  => :void
  (when (and (fxpositive? self.search.max-searches)
             (>= (length self.searches) self.search.max-searches))
    (raise-io-error logger-start-search! "log search capacity exhausted"))
  (set! self.searches
    (cons (spawn/name 'logger/search logger-search-thread
            self.peer (logger-files self sink) pattern self.search request)
          self.searches)))

(def (logger-retire-search! (self   : logger-service)
                           (worker : :thread))
  => :void
  (unwind-protect!
    (join-worker! worker log.error "error joining log search")
    (set! self.searches (remq1 worker self.searches))))

(def (logger-start-stream! (self    : logger-service)
                           (request : Envelope)
                           (name    : :string)
                           (level   : :fixnum)
                           (sources : :list)
                           (path :? :string := #f)
                           (lines : :fixnum := 0))
  => DataTransfer
  (unless path (logger-check-sink-name! self name))
  (when (>= (length self.streams) self.stream.max-streams)
    (raise-io-error logger-start-stream! "log stream capacity exhausted"))
  (using ((host (current-host) : Host)
          (control (host.network-control) : NetworkControl)
          (entry (logger-stream owner: self.peer name: name path: path lines: lines default: level sources: sources
                                level: (foldl (lambda (rule limit) (max (cdr rule) limit)) level sources)
                                records: (make-channel self.stream.buffer)) : logger-stream))
    (let ((client (request-source-host request (control.host)))
          (expire (+ (current-time-seconds) self.stream.ttl)))
      (using (transfer (publish-data! host client (StreamHandler entry) expire live: #t) : DataTransfer)
        (set! entry.protocol transfer.protocol)
        (set! self.streams (cons entry self.streams))
        (log.debug "log stream published" sink: entry.name)
        transfer))))

(def (logger-retire-stream! (self  : logger-service)
                            (entry : logger-stream))
  => :void
  (when entry.thread
    (join-worker! entry.thread log.debug "error joining log stream"))
  (set! self.streams (remq1 entry self.streams)))

;; Request failures are actor replies, not failures of the service thread.
(defrule (logger-control body ...)
  (try body ...
       (catch (e)
         (log.debug "logger request failed" exception: (exception->string e))
         (--> (!Error (exception->string e))))))

(def (logger-event! (self    : logger-service)
                    (message : !LoggerEvent))
  => :void
  (using (entry message.sink : logger-sink)
    (let* ((event message.event)
           (terminal? (memq (car event) '(startup-error error shutdown))))
      (when terminal?
        (thread-join!/error entry.monitor)
        (set! self.monitors (remq1 entry self.monitors)))
      ;; A removed incarnation can finish after its replacement was requested.
      (when (eq? entry (hash-get self.sinks entry.config.name))
        (match event
          (['startup _]
           (set! entry.state 'running)
           (logger-finish-request! entry (!OK (void)))
           (unless (completion-ready? self.ready)
             (when (andmap (lambda ((sink :- logger-sink)) (eq? sink.state 'running))
                           (hash-values self.sinks))
               (completion-post! self.ready (void)))))
          (['startup-error _ exception] (logger-sink-error! self entry exception))
          (['error _ exception] (logger-sink-error! self entry exception))
          (['shutdown _]
           (logger-sink-error! self entry (IOError "log sink shut down unexpectedly")))
          (else (raise-bad-argument logger-event! "log sink lifecycle event" event)))))))

(def (logger-sink-error! (self      : logger-service)
                         (entry     : logger-sink)
                         (exception : :t))
  => :void
  (remove-system-sink! entry.config.name)
  (set! entry.state 'failed)
  (set! entry.failure (exception->string exception))
  (logger-finish-request! entry (!Error entry.failure))
  (if (completion-ready? self.ready)
    (if entry.config.required
      (logger-error! self exception)
      (using (console (console-log-sink) : LogSink)
        (deflogger-macros console "/ensemble/svc/sys/logger")
        (console.error "log sink failed" sink: entry.config.name exception: entry.failure)))
    (raise exception)))

(def (logger-loop (self : logger-service))
  => :void
  (let/cc done
    (while #t
      (<- protocol: proto:/sys/logger
          ((!Stream name: name level: level sources: sources)
           (logger-control (--> (!OK (logger-start-stream! self @envelope name level sources)))))
          ((!ListLogs sink: sink)
           (logger-control
            (using (files (logger-files self sink) : LogFiles)
              (--> (!OK (files.list-logs))))))
          ((!GetLog name: name sink: sink)
           (logger-control (--> (!OK (logger-get-log self @envelope name sink)))))
          ((!FollowLog name: name lines: lines sink: sink)
           (logger-control
            (using (files (ActiveLogFile (logger-files self sink)) : ActiveLogFile)
              (--> (!OK (logger-start-stream! self @envelope sink INFO [] (files.active-path name) lines))))))
          ((!SearchLogs pattern: pattern sink: sink)
           (logger-control (logger-start-search! self @envelope pattern sink)))
          ((!GetLevel)
           (logger-control (--> (!OK (system-log-lovel)))))
          ((!SetLevel level: level)
           (logger-control
            (set-system-log-level! level)
            (--> (!OK (void)))))
          ((!GetSources)
           (logger-control (--> (!OK (current-log-sources)))))
          ((!SetSourceLevel name: name level: level)
           (logger-control
            (set-source-log-level! name level)
            (--> (!OK (void)))))
          ((!GetSinks)
           (logger-control (--> (!OK (append (hash-keys self.app-files) (current-log-sinks))))))
          ((!SetSinkLevel name: name level: level)
           (logger-control
            (logger-set-sink-level! self name level)
            (--> (!OK (void)))))
          ((!AttachSink config: config)
           (logger-control (logger-attach! self @envelope config)))
          ((!RemoveSink name: name)
           (logger-control
            (logger-remove! self name)
            (--> (!OK (void)))))
          protocol: proto:logger/events
          ((!ApplicationLogFiles name files)
           (logger-control
            (if files
              (begin
                (logger-check-sink-name! self name)
                (hash-put! self.app-files name files))
              (hash-remove! self.app-files name))
            (--> (!OK (void)))))
          ((? !LoggerEvent?) (logger-event! self @message))
          ((!LoggerPolicyDone thread: thread)
           (thread-join!/error thread)
           (set! self.policies (remq1 thread self.policies)))
          protocol: proto:logger/search
          ((!LoggerSearchDone thread: thread)
           (logger-retire-search! self thread))
          protocol: proto:logger/stream
          ((!LoggerStreamStop stream: entry reason: reason)
           ;; A completed subscription's notification must not remove a reused name.
           (when (memq entry self.streams)
             (using (entry :- logger-stream)
               (when (eq? reason 'overflow)
                 (log.warn "log stream buffer exhausted" sink: entry.name))
               (using ((host (current-host) : Host)
                       (control (host.network-control) : NetworkControl))
                 (logger-stream-stop! entry control))
               (logger-retire-stream! self entry))))
          ((!LoggerStreamDone stream: entry)
           (logger-retire-stream! self entry))
          protocol: proto:/actor/control
          ,(@status
           (logger-control (--> (!OK (logger-status self)))))
          ,(@ping)
          ,(@shutdown (done (void)))
          ,@(@unexpected log.warn)))))

;; Only owned sinks are removed. Existing process sinks and source loggers remain
;; usable; the Server decides when to shut down the process and other services.
(def (logger-cleanup! (self : logger-service))
  => :void
  (with-first-error (attempt failed? failure)
    (unless (null? self.streams)
      (using ((host (current-host) : Host)
              (control (host.network-control) : NetworkControl))
        (for-each (lambda ((entry :- logger-stream))
                    (attempt (lambda () (logger-stream-stop! entry control)))) self.streams)))
    (for-each
     (lambda ((worker :- :thread))
       (try
        (unless (thread-dead? worker)
          (shutdown-actor (LocalActor worker)))
        (catch (e)
          (log.error "error stopping log search" exception: (exception->string e)))
        (finally
         (logger-retire-search! self worker))))
     self.searches)
    (hash-for-each
     (lambda (name (entry :- logger-sink))
       (logger-finish-request! entry (!Error "logger service shutting down"))
       (attempt (lambda () (remove-system-sink! name))))
     self.sinks)
    (for-each (lambda ((entry :- logger-sink))
                (attempt (lambda () (thread-join!/error entry.monitor)))) self.monitors)
    (for-each (lambda ((worker :- :thread))
                (attempt (lambda () (thread-join!/error worker)))) self.policies)
    (when failed? (raise failure))))

(def (logger-thread (ready     : Completion)
                    (config    : LoggerConfig)
                    (directory : :string)
                    (factories : :list)
                    (on-error  : :procedure))
  => :void
  (do-with-lock logger-owner-mutex
    (when logger-owner
      (raise-contract-violation logger-thread "a Logger service already owns the process logger"))
    (set! logger-owner (current-thread)))
  (using (self (logger-service peer: (actor-local-peer) ready: ready
                              factories: factories on-error: on-error
                              download-ttl: config.download-ttl search: config.search
                              stream: config.stream) : logger-service)
    (try
     (create-directory* directory)
     (parameterize ((current-directory directory)
                    (current-log-directory (path-expand config.file.directory directory)))
       (logger-attach! self #f
         (LoggerSinkConfig name: sink:/system/log/rotate options: config.file required: #t))
       (for-each (lambda ((sink :- LoggerSinkConfig)) (logger-attach! self #f sink)) config.sinks)
       (set-system-log-level! config.level)
       (logger-loop self))
     (catch (e)
       (unless (completion-ready? ready) (completion-error! ready e))
       (logger-error! self e)
       (raise e))
     (finally
      (unwind-protect!
        (logger-cleanup! self)
        (do-with-lock logger-owner-mutex (set! logger-owner #f)))))))

;; The supervisor reserves/registers actor:/sys/logger and owns the actor thread.
;; Factories are an alist of kind -> (lambda (name options events) => LogSink).
;; Each sink emits startup or startup-error, then error or shutdown on its channel.
(def (new-logger-params (config : LoggerConfig := (LoggerConfig))
                        directory: (directory : :string := (service-directory actor:/sys/logger))
                        factories: (factories : :list := [])
                        on-error: (on-error : :procedure := logger-exit-on-error))
  => ActorParams
  (let ((directory (path-expand directory))
        (factories (cons (cons 'rotate new-logger-file-sink) factories)))
    (ActorParams name: actor:/sys/logger restart: 'temporary
                 run: (lambda (ready) (logger-thread ready config directory factories on-error)))))

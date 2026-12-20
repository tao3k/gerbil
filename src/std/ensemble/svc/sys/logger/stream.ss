;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Bounded live-log sinks owned by one-shot Host streams
(import :std/actor
        :std/error
        :std/interface
        :std/io
        :std/log
        :std/log/format
        :std/sync/channel
        :std/sync/completion
        :std/sync/threads
        :std/ensemble/svc/util
        :std/ensemble/host/interface
        (only-in ./files follow-log-file!))
(export #t)

(deflogger log name: "/ensemble/svc/sys/logger")
(def proto:logger/stream "/sys/logger/stream/local")

(defclass logger-stream
  ((owner    :  LocalActor)
   (name     :  :string)
   (path     :? :string := #f)
   (lines    :  :fixnum := 0)
   (level    :  :fixnum)
   (default  :  :fixnum)
   (sources  :  (List (Pair :string :fixnum)))
   (records  :  Channel)
   (mutex    :  :mutex := (make-mutex 'logger-stream))
   (state    :~ (one-of pending active stopping done) := 'pending)
   (protocol :? :string := #f)
   (stream   :? Stream := #f)
   (thread   :? :thread := #f)
   (done     :  Completion := (make-completion 'logger-stream)))
  final: #t)

(defclass !LoggerStreamStop
  ((stream : logger-stream)
   (reason :~ (one-of overflow disconnect removed)))
  final: #t)
(defclass !LoggerStreamDone
  ((stream : logger-stream))
  final: #t)

;; Exact sources take precedence. Subsystem rules use std/log's trailing /*
;; convention and first-match ordering; unmatched sources use the default level.
(def (logger-stream-source-level (self   : logger-stream)
                                (source : :string))
  => (:- :fixnum)
  (cond
   ((assoc source self.sources) => cdr)
   ((find (lambda (rule)
            (let (name (car rule))
              (and (string-suffix? "/*" name)
                   (string-prefix? (substring name 0 (fx1- (string-length name))) source))))
          self.sources) => cdr)
   (else self.default)))

;; Change the default while retaining explicit source overrides. System dispatch
;; uses the largest threshold so it does not suppress a more verbose override.
(def (logger-stream-update-level! (self  : logger-stream)
                                  (level : :fixnum))
  => :void
  (do-with-lock self.mutex
    (set! self.default level)
    (set! self.level
      (foldl (lambda (rule limit) (max (cdr rule) limit)) level self.sources))))

;; Dispatch must never wait for network IO or queue space. One stop notification
;; suffices; subsequent records are discarded until ordered sink removal runs.
(def (logger-stream-request-stop! (self   : logger-stream)
                                  (reason : :symbol))
  => :void
  (when (do-with-lock self.mutex
          (and (eq? self.state 'active)
               (begin (set! self.state 'stopping) #t)))
    (-> self.owner (!LoggerStreamStop stream: self reason: reason) proto:logger/stream)))

(def (logger-stream-log (self   : logger-stream)
                        (record : Record))
  => :void
  (when (do-with-lock self.mutex
          (and (eq? self.state 'active)
               (fx<= record.level (logger-stream-source-level self record.source))
               (not (channel-try-put self.records record))))
    (logger-stream-request-stop! self 'overflow)))

(def (logger-stream-finish! (self : logger-stream))
  => :void
  (do-with-lock self.mutex (set! self.state 'done))
  (completion-post! self.done (void))
  (-> self.owner (!LoggerStreamDone stream: self) proto:logger/stream))

;; Watching the unused request direction detects disconnects even with no logs.
;; Any input, EOF or IO error ends this read-only subscription.
(def (logger-stream-watch-thread (self   : logger-stream)
                                 (stream : Stream))
  => :void
  (try
   (call-with-buffered-reader (stream.reader)
     (lambda ((reader : BufferedReader)) (reader.read-u8)))
   (catch (_) (void))
   (finally (logger-stream-request-stop! self 'disconnect))))

(def (logger-stream-handle! (self   : logger-stream)
                           (stream : Stream))
  => :void
  (if (do-with-lock self.mutex
        (and (eq? self.state 'pending)
             (begin
               (set! self.state 'active)
               (set! self.stream stream)
               (set! self.thread (current-thread))
               ;; Serialize attachment with cancellation: removal must follow add.
               (unless self.path (add-system-sink! (LogSink self)))
               #t)))
    (try
     (log.info "log stream started" sink: self.name)
     (using (writer (open-buffered-writer (stream.writer)) : BufferedWriter)
       (let (watcher (spawn/name 'logger/stream-watch logger-stream-watch-thread self stream))
         (unwind-protect!
           (if self.path
             (follow-log-file! self.path self.lines writer self.records)
             (let loop ()
               (let (record (channel-get self.records))
                 (unless (eof-object? record)
                   (format-log-line writer record)
                   (writer.flush)
                   (loop)))))
           ;; Abort before buffer cleanup so a stalled peer cannot hold shutdown.
           (stream.close)
           (ignore-errors (writer.close))
           (thread-join!/error watcher))))
     (catch (e)
       (log.debug "log stream ended" sink: self.name exception: (exception->string e)))
     (finally
      (unless self.path (remove-system-sink! self.name))
      (do-with-lock self.mutex (channel-close self.records))
      (stream.close)
      (logger-stream-finish! self)
      (log.info "log stream stopped" sink: self.name)))
    (stream.close)))

(def (logger-stream-remove! (self : logger-stream))
  => :void
  (when (do-with-lock self.mutex
          (and (eq? self.state 'pending)
               (begin (set! self.state 'stopping) #t)))
    (channel-close self.records)
    (logger-stream-finish! self)))

;; Service-owned cancellation also covers unclaimed tickets. Stream.close wakes
;; both the writer and disconnect watcher; joining never runs in system dispatch.
(def (logger-stream-stop! (self    : logger-stream)
                         (control : NetworkControl))
  => :void
  (when self.protocol (control.remove-stream-handler! self.protocol))
  (logger-stream-remove! self)
  (unless self.path (remove-system-sink! self.name))
  (using (stream (do-with-lock self.mutex
                  (unless (eq? self.state 'done) (set! self.state 'stopping))
                  (channel-close self.records)
                  self.stream) :? Stream)
    (when stream (stream.close)))
  (completion-wait! self.done)
  (when self.thread
    (join-worker! self.thread log.debug "error joining log stream")))

(implement Logger logger-stream
  (name (lambda (self) self.name))
  (level (lambda (self) (:- (do-with-lock self.mutex self.level) :fixnum)))
  (set-level! __logger-stream-update-level!)
  (log __logger-stream-log))

(implement LogSink logger-stream
  (start! void)
  (stop! (lambda (self) (logger-stream-request-stop! self 'removed))))

(implement StreamHandler logger-stream
  (handle-stream! __logger-stream-handle!)
  (on-expire __logger-stream-remove!)
  (on-remove __logger-stream-remove!))

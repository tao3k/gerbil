;;; -*- Gerbil -*-
;;; © vyzo
;;; system logger
(import :gerbil/runtime/thread
        :std/error
        ./interface
        ./level
        ./macros
        ./console
        ./proto)
(export SystemLogger
        system-logger
        get-user-logger
        add-system-sink!
        remove-system-sink!
        set-system-log-level!
        system-log-lovel
        set-source-log-level!
        set-sink-log-level!
        current-log-sources
        current-log-sinks
        system-logger-thread)

(definstance LoggerTable (Table :string Logger))
(definstance LogSinkTable (Table :string LogSink))

(defclass SystemLogger
  ((mx      :- :mutex)
   (thread  :- :thread)
   (level   :- :fixnum)
   (sources :- LoggerTable)
   (sinks   :- LogSinkTable))
  final: #t)

(def __system
  (delay-atomic
   (begin
     (force std/log/level#__default-log-levels!)
     (let* ((sys
             (SystemLogger
              mx:      (make-mutex 'logger)
              level:   (default-log-level)
              sources: (:> LoggerTable (make-hash-table-string))
              sinks:   (:> LogSinkTable (make-hash-table-string))))
            (thread
             (spawn-thread (cut with-exception-stack-trace
                                (cut system-logger-thread sys))
                           '/system/log
                           (system-thread-group))))
       (set! (SystemLogger-thread sys)
         thread)
       ;; TODO log unhandled actor exceptions
       sys))))

(def (system-logger) => SystemLogger
  (:- (force __system) SystemLogger))

(def (get-user-logger (name : :string)
                      (new  : :procedure))
  => Logger
  (let (sys (system-logger))
    (do-with-lock sys.mx :- Logger
      (cond
       ((sys.sources.ref name #f))
       (else
        (let (logger (Logger (new sys.thread)))
          (sys.sources.set! name logger)
          (thread-send sys.thread (!UPDATE:add-source logger))
          logger))))))

;; Reserve the name and queue startup. The logger starts the sink before dispatch
;; can reach it; a preceding removal finishes stopping the old sink first.
(def (add-system-sink! (sink : LogSink))
  (let (sys (system-logger))
    (do-with-lock sys.mx
      (let (name (sink.name))
        (unless (sys.sinks.ref name #f)
          (sys.sinks.set! name sink)
          (thread-send sys.thread (!UPDATE:add-sink sink)))))))

;; Dispatch updates are ordered with records. The logger removes the sink before
;; stopping it, so earlier records drain and later records cannot reach it.
;; Returns after queuing removal; stopping belongs to the logger thread.
(def (remove-system-sink! (name : :string))
  => :void
  (using (sys (system-logger) :- SystemLogger)
    (do-with-lock sys.mx
      (when (hash-key? sys.sinks name)
        (hash-remove! sys.sinks name)
        (thread-send sys.thread (!UPDATE:remove-sink name))))))

;; dynamic log options
(def (set-system-log-level! (level : :fixnum))
  (let (sys (system-logger))
    (do-with-lock sys.mx
      (let (current sys.level)
        (unless (fx= current level)
          (set! sys.level level)
          (thread-send sys.thread (!UPDATE:set-system-level level)))))))

(def (system-log-lovel)
  => :fixnum
  (let (sys (system-logger))
    (do-with-lock sys.mx :- :fixnum sys.level)))

(def (set-source-log-level! (source : :string)
                            (level  : :fixnum))
  (let (sys (system-logger))
    (do-with-lock sys.mx
      (cond
       ((sys.sources.ref source #f)
        => (lambda (log)
             (log.set-level! level)))
       (else
        (raise-context-error set-subsystem-log-level! "unknown subsystem" source))))))

(def (set-sink-log-level! (sink  : :string)
                          (level : :fixnum))
  (let (sys (system-logger))
    (do-with-lock sys.mx
      (cond
       ((sys.sinks.ref sink #f)
        => (lambda (log)
             (log.set-level! level)))
       (else
        (raise-context-error set-sink-log-level! "unknown sink" sink))))))

(def (current-log-sources)
  => (List :string)
  (let (sys (system-logger))
    (do-with-lock sys.mx :- (List :string)
      (hash-keys sys.sources))))

(def (current-log-sinks)
  => (List :string)
  (let (sys (system-logger))
    (do-with-lock sys.mx :- (List :string)
      (hash-keys sys.sinks))))

;; the system logger thread
(def (system-logger-thread (sys :- SystemLogger))
  (mutex-lock! sys.mx)
  (let ((level   sys.level)
        (sources (hash-copy sys.sources))
        (sinks   (hash-copy sys.sinks)))
    (mutex-unlock! sys.mx)
    (let/cc exit
      (let (console (console-log-sink))
        (deflogger-macros console "/system/log")
        (def (stop-sink! (sink :- LogSink))
          (try (sink.stop!)
               (catch (e)
                 (console.error "failed to stop log sink"
                                sink: (sink.name) exception: (exception->string e)))))
        (console.info "starting system logger")
        (while #t
          (let (msg (thread-receive))
            (cond
             ((Record? msg)
              (using (msg : Record)
                (when (fx<= msg.level level)
                  (cond
                   ((sources.ref msg.source #f)
                    => (lambda (source)
                         (when (fx<= msg.level (source.level))
                           (sinks.for-each
                            (lambda (name (sink :- LogSink))
                              (when (fx<= msg.level (sink.level))
                                (sink.log msg)))))))
                   (else
                    (console.warn "unknown record source" source: msg.source))))))
             ((!STOP? msg)
              (console.info "stopping system logger")
              (sinks.for-each (lambda (name (sink :- LogSink)) (stop-sink! sink)))
              (exit (!STOP-how msg)))
             ((!UPDATE? msg)
              (match msg
                ((!UPDATE:add-sink sink)
                 (using (sink :- LogSink)
                   (let (name (sink.name))
                     (try
                      (sink.start!)
                      (sinks.set! name sink)
                      (catch (e)
                        (console.error "error starting log sink"
                                       sink: name exception: (exception->string e)))))))
                ((!UPDATE:remove-sink name)
                 (cond
                  ((sinks.ref name #f)
                   => (lambda ((sink :- LogSink))
                        (sinks.delete! name)
                        (stop-sink! sink)))))
                ((!UPDATE:add-source source)
                 (do-with-lock sys.mx
                   (using (source :- Logger)
                     (sources.set! (source.name) source))))
                ((!UPDATE:set-system-level system-level)
                 (do-with-lock sys.mx
                   (set! level system-level)))
                (else
                 (console.warn "unexpected system update message" message: msg))))
             (else
              (console.warn "unexpected message" message: msg)))))))))

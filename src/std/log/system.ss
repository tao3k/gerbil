;;; -*- Gerbil -*-
;;; © vyzo
;;; system logger
(import :gerbil/runtime/thread
        (only-in :gerbil/runtime/util __cow-cell-load __cow-cell-store!)
        :std/hash/types
        :std/error
        ./interface
        ./level
        ./macros
        ./console
        ./proto)
(export #t)

;; Immutable CoW snapshot of `SystemLogger` level and source/sink string tables.
;; Published tables are never mutated in place; writers serialize under `sys.mx`.
(defstruct %SystemLogSnap
  ((level   :- :fixnum)
   (sources :- HashTable)
   (sinks   :- HashTable))
  final: #t)

(defclass SystemLogger
  ((mx        :- :mutex)
   (thread    :- :thread)
   (level     :- :fixnum)
   (sources   :- HashTable)
   (sinks     :- HashTable)
   (snap-cell :- :vector))
  final: #t)

(defrule (%system-log-snapshot sys)
  (:- (__cow-cell-load (SystemLogger-snap-cell sys)) %SystemLogSnap))

(def __system
  (delay-atomic
   (begin
     (force std/log/level#__default-log-levels!)
     (let* ((lvl (default-log-level))
            (sources (make-hash-table-string))
            (sinks (make-hash-table-string))
            (sys
             (SystemLogger
              mx:        (make-mutex 'logger)
              level:     lvl
              sources:   sources
              sinks:     sinks
              snap-cell: (vector (%SystemLogSnap lvl sources sinks))))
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
  (using (sys (system-logger) :- SystemLogger)
    (cond
     ((hash-get (&%SystemLogSnap-sources (%system-log-snapshot sys)) name)
      => (lambda (existing) (:- existing Logger)))
     (else
      (do-with-lock sys.mx :- Logger
        (cond
         ((hash-get sys.sources name)
          => (lambda (existing) (:- existing Logger)))
         (else
          (let* ((logger (Logger (new sys.thread)))
                 (next-sources (hash-copy sys.sources)))
            (hash-put! next-sources name logger)
            (set! sys.sources next-sources)
            (__cow-cell-store! sys.snap-cell
                               (%SystemLogSnap sys.level next-sources sys.sinks))
            (thread-send sys.thread (!UPDATE:add-source logger))
            logger))))))))

(def (add-system-sink! (sink : LogSink))
  (using (sys (system-logger) :- SystemLogger)
    (do-with-lock sys.mx
      (let (name (sink.name))
        (unless (hash-key? sys.sinks name)
          (let ((next-sinks (hash-copy sys.sinks)))
            (hash-put! next-sinks name sink)
            (set! sys.sinks next-sinks)
            (__cow-cell-store! sys.snap-cell
                               (%SystemLogSnap sys.level sys.sources next-sinks))
            (thread-send sys.thread (!UPDATE:add-sink sink))))))))

;; dynamic log options
(def (set-system-log-level! (level : :fixnum))
  (using (sys (system-logger) :- SystemLogger)
    (do-with-lock sys.mx
      (let (current sys.level)
        (unless (fx= current level)
          (set! sys.level level)
          (__cow-cell-store! sys.snap-cell
                             (%SystemLogSnap level sys.sources sys.sinks))
          (thread-send sys.thread (!UPDATE:set-system-level level)))))))

(def (system-log-level) => :fixnum
  (using (sys (system-logger) :- SystemLogger)
    (:- (&%SystemLogSnap-level (%system-log-snapshot sys)) :fixnum)))

(defalias system-log-lovel system-log-level)

(def (set-source-log-level! (source : :string)
                            (level  : :fixnum))
  (using (sys (system-logger) :- SystemLogger)
    (cond
     ((hash-get (&%SystemLogSnap-sources (%system-log-snapshot sys)) source)
      => (lambda ((log :- Logger))
           (log.set-level! level)))
     (else
      (raise-context-error set-subsystem-log-level! "unknown subsystem" source)))))

(def (set-sink-log-level! (sink  : :string)
                          (level : :fixnum))
  (using (sys (system-logger) :- SystemLogger)
    (cond
     ((hash-get (&%SystemLogSnap-sinks (%system-log-snapshot sys)) sink)
      => (lambda ((log :- LogSink))
           (log.set-level! level)))
     (else
      (raise-context-error set-sink-log-level! "unknown sink" sink)))))

(def (current-log-sources) => :list
  (using (sys (system-logger) :- SystemLogger)
    (:- (hash-keys (&%SystemLogSnap-sources (%system-log-snapshot sys))) :list)))

(def (current-log-sinks) => :list
  (using (sys (system-logger) :- SystemLogger)
    (:- (hash-keys (&%SystemLogSnap-sinks (%system-log-snapshot sys))) :list)))

;; the system logger thread
(def (system-logger-thread (sys :- SystemLogger))
  (let* ((snap (%system-log-snapshot sys))
         (level (&%SystemLogSnap-level snap))
         (sources (hash-copy (&%SystemLogSnap-sources snap)))
         (sinks (hash-copy (&%SystemLogSnap-sinks snap))))
    (let/cc exit
      (using (console (console-log-sink) :- LogSink)
        (deflogger-macros console "/system/log")
        (console.info "starting system logger")
        (while #t
          (let (msg (thread-receive))
            (cond
             ((Record? msg)
              (using (msg : Record)
                (when (fx<= msg.level level)
                  (cond
                   ((hash-get sources msg.source)
                    => (lambda ((source :- Logger))
                         (when (fx<= msg.level (source.level))
                           (hash-for-each
                            (lambda (name (sink :- LogSink))
                              (when (fx<= msg.level (sink.level))
                                (try
                                 (sink.log msg)
                                 (catch (e)
                                   (unless (eq? sink console)
                                     (ignore-errors
                                      (console.error "log sink failed"
                                                     sink: name error: e)))))))
                            sinks))))
                   (else
                    (console.warn "unknown record source" source: msg.source))))))
             ((!STOP? msg)
              (console.info "stopping system logger")
              (hash-for-each
                  (lambda (name (sink :- LogSink))
                    (try (sink.stop!)
                         (catch (e)
                           (console.error "failed to stop log sink"
                                          sink: (sink.name) error: e))))
                sinks)
              (exit (!STOP-how msg)))
             ((!UPDATE? msg)
              (match msg
                ((!UPDATE:add-sink sink)
                 (using (sink :- LogSink)
                   (hash-put! sinks (sink.name) sink)))
                ((!UPDATE:add-source source)
                 (using (source :- Logger)
                   (hash-put! sources (source.name) source)))
                ((!UPDATE:set-system-level system-level)
                 (set! level system-level))
                (else
                 (console.warn "unexpected system update message" message: msg))))
             (else
              (console.warn "unexpected message" message: msg)))))))))

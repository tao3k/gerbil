;;; -*- Gerbil -*-
;;; system logger lifecycle regressions
(import :std/interface
        :std/io
        :std/actor/message
        :std/list/walist
        :std/log
        :std/sync/channel
        :std/test
        :std/time/precise
        ./format
        (only-in ./system system-log-lovel))
(export system-test)

(def early-source "/std/log/system-test/early")
(def late-source "/std/log/system-test/late")
(def capture-channel (make-channel 4))

(defclass (capture-sink BasicLogger) () final: #t)
(defmethod {log capture-sink}
  (lambda (self record)
    (when (or (string=? (Record-source record) early-source)
              (string=? (Record-source record) late-source))
      (channel-try-put capture-channel record)))
  interface: Logger)
(defmethod {start! capture-sink} void interface: LogSink)
(defmethod {stop! capture-sink} void interface: LogSink)
(@implement Logger capture-sink)
(@implement LogSink capture-sink)

(def test-sink
  (LogSink
   (capture-sink name: "/std/log/system-test/capture"
                 level: VERBOSE)))

(def (channel-get/bounded channel seconds default)
  (let ((deadline (+ (##current-time-point) seconds))
        (absent (gensym)))
    (let loop ()
      (let (value (channel-try-get channel absent))
        (cond
         ((not (eq? value absent)) value)
         ((>= (##current-time-point) deadline) default)
         (else
          (thread-sleep! .01)
          (loop)))))))

(def (make-record level source message)
  (Record (current-time-coarse) level source message (wanull)))

(defclass (ordered-sink BasicLogger)
  ((events     :  Channel)
   (start-gate :? Channel := #f)
   (fail-start :  :boolean := #f)
   (fail-stop  :  :boolean := #f))
  final: #t)

(defmethod {log ordered-sink}
  (lambda (self (record : Record))
    (when (string=? record.source late-source)
      (channel-put self.events ['record record.msg])))
  interface: Logger)
(defmethod {start! ordered-sink}
  (lambda (self)
    (channel-put self.events ['start])
    (when self.start-gate (channel-get self.start-gate))
    (when self.fail-start (error "test sink start failure")))
  interface: LogSink)
(defmethod {stop! ordered-sink}
  (lambda (self)
    (channel-put self.events ['stop])
    (when self.fail-stop (error "test sink stop failure")))
  interface: LogSink)
(@implement Logger ordered-sink)
(@implement LogSink ordered-sink)

(def system-test
  (test-suite "system logger lifecycle"
    (test-case "queued removal stops the old sink before dispatch to its replacement"
      (for-each
       (lambda (fail-stop)
         (let ((events (make-channel))
               (name "/std/log/system-test/ordered")
               (level (system-log-lovel)))
           (using ((source (get-logger late-source INFO) : Logger)
                   (first (LogSink (ordered-sink name: name level: VERBOSE
                                                 events: events fail-stop: fail-stop)) : LogSink)
                   (second (LogSink (ordered-sink name: name level: VERBOSE
                                                  events: events)) : LogSink))
             (try
              (set-system-log-level! VERBOSE)
              (add-system-sink! first)
              (source.log (make-record INFO late-source "first"))
              (remove-system-sink! name)
              ;; Repeated removal is harmless; no record reaches the removed sink.
              (remove-system-sink! name)
              (source.log (make-record INFO late-source "discarded"))
              (add-system-sink! second)
              (source.log (make-record INFO late-source "second"))
              (remove-system-sink! name)
              (check (member name (current-log-sinks)) => #f)
              (check (channel-get events 5 'timeout) => '(start))
              (check (channel-get events 5 'timeout) => '(record "first"))
              (check (channel-get events 5 'timeout) => '(stop))
              (check (channel-get events 5 'timeout) => '(start))
              (check (channel-get events 5 'timeout) => '(record "second"))
              (check (channel-get events 5 'timeout) => '(stop))
              (check (channel-try-get events 'empty) => 'empty)
              (finally
               (remove-system-sink! name)
               (set-system-log-level! level))))))
       '(#f #t)))

    (test-case "startup failure does not remove a queued replacement or kill dispatch"
      (let ((events (make-channel))
            (gate (make-channel))
            (name "/std/log/system-test/start-failure")
            (level (system-log-lovel)))
        (using ((source (get-logger late-source INFO) : Logger)
                (failed (LogSink (ordered-sink name: name level: VERBOSE events: events
                                               start-gate: gate fail-start: #t)) : LogSink)
                (replacement (LogSink (ordered-sink name: name level: VERBOSE events: events)) : LogSink))
          (try
           (set-system-log-level! VERBOSE)
           (add-system-sink! failed)
           (check (channel-get events 5 'timeout) => '(start))
           (source.log (make-record INFO late-source "discarded"))
           (remove-system-sink! name)
           (add-system-sink! replacement)
           (source.log (make-record INFO late-source "replacement"))
           (channel-put gate 'continue)
           (check (channel-get events 5 'timeout) => '(start))
           (check (channel-get events 5 'timeout) => '(record "replacement"))
           (check (member name (current-log-sinks)) ? pair?)
           (remove-system-sink! name)
           (check (channel-get events 5 'timeout) => '(stop))
           (check (channel-try-get events 'empty) => 'empty)
           (finally
            (channel-put gate 'continue)
            (remove-system-sink! name)
            (set-system-log-level! level))))))

    (test-case "log formatting writes LocalActor sources without scanning actor state"
      (let ((worker (spawn/name 'resolver-response void))
            (now (current-time-coarse)))
        (check (thread-join! worker 5 'timeout) ? void?)
        (using (writer (open-buffered-writer #f) : BufferedWriter)
          (unwind-protect!
            (begin
              (format-log-line writer
                (Record now DEBUG "/ensemble/resolver" "query"
                        (wacollect source: (LocalActor worker))))
              (check (get-memory-output-string-utf8 writer)
                     => (string-append
                         (number->string (CoarseTime-seconds now)) "."
                         (number->string (CoarseTime-useconds now))
                         " DEBUG /ensemble/resolver query ((source: . #{std/actor/message#LocalActor::t thread: #{thread::t name: resolver-response}}))\n")))
            (writer.close)))))
    (test-case "late sources are registered with the running logger"
      (let ((system-level (system-log-lovel))
            (missing (gensym)))
        (try
         (begin
           (set-system-log-level! VERBOSE)
           (let (early (get-logger early-source INFO))
             (add-system-sink! test-sink)
             (Logger-log early
                         (make-record INFO early-source "early-ready"))
             (let (record (channel-get/bounded capture-channel 4 missing))
               (check (eq? record missing) => #f)
               (check (Record-source record) => early-source)
               (check (Record-level record) => INFO)
               (check (Record-msg record) => "early-ready")))
           (let (late (get-logger late-source INFO))
             (check-eq? (get-logger late-source INFO) late)
             (Logger-log late
                         (make-record DEBUG late-source "filtered-debug"))
             (Logger-log late
                         (make-record INFO late-source "late-info"))
             (let (record (channel-get/bounded capture-channel 4 missing))
               (check (eq? record missing) => #f)
               (check (Record-source record) => late-source)
               (check (Record-level record) => INFO)
               (check (Record-msg record) => "late-info"))
             (check-eq? (channel-get/bounded capture-channel .1 missing)
                        missing)))
         (finally
          (set-system-log-level! system-level)))))
    (test-case "source and sink registries compare names by content"
      (let* ((name "/std/log/system-test/levels")
             (logger (get-logger name INFO))
             (sink-name (LogSink-name test-sink))
             (old-level (LogSink-level test-sink)))
        (add-system-sink! test-sink)
        (try
         (begin
           (check-eq? (get-logger (string-copy name) INFO) logger)
           (set-source-log-level! (string-copy name) DEBUG)
           (set-sink-log-level! (string-copy sink-name) WARN)
           (check (Logger-level logger) => DEBUG)
           (check (LogSink-level test-sink) => WARN)
           (check (member name (current-log-sources)) ? pair?)
           (check (member sink-name (current-log-sinks)) ? pair?))
         (finally
          (set-sink-log-level! sink-name old-level)))))))

;;; -*- Gerbil -*-
;;; system logger lifecycle regressions
(import :std/error
        :std/interface
        :std/iter
        :std/io
        :std/io/tempfile
        :std/list/walist
        :std/log
        ./compress
        ./rotate
        ./format
        :std/sync/barrier
        :std/sync/channel
        :std/test
        :std/time/precise
        (only-in ./system
                 system-log-lovel
                 system-log-level
                 current-log-sources
                 system-logger
                 SystemLogger-snap-cell
                 SystemLogger-sources
                 SystemLogger-level
                 %SystemLogSnap-sources))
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

(def system-test
  (test-suite "system logger lifecycle"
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
          (set-system-log-level! system-level))))
    (test-case "SMP LogRotateSink concurrent log, start!, and idempotent stop!"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* 2 cores))
             (tmpdir (make-temporary-file-name "log-rotate-smp")))
        (unwind-protect
          (let ((sink (new-log-rotate-sink
                       (LogRotateOpt
                        name: "/std/log/rotate-smp"
                        dir: tmpdir
                        file: "smp.log"
                        flush: 0.02))))
            ;; Calling stop! before start! must be a safe no-op (never thread-join! #f)
            (LogSink-stop! sink)
            (LogSink-start! sink)
            (let* ((bar (make-barrier (fx+ nworkers 1)))
                   (workers
                    (let mk ((i 0) (acc []))
                      (if (fx< i nworkers)
                        (mk (fx+ i 1)
                            (cons
                             (spawn/name `(smp-logrot-w ,i)
                               (lambda ()
                                 (barrier-post! bar)
                                 (barrier-wait! bar)
                                 (let lp ((k 0))
                                   (when (fx< k 64)
                                     (cond
                                      ((and (fx= i 0) (fx= k 32))
                                       (LogSink-stop! sink))
                                      ((and (fx= i 1) (fx= k 48))
                                       (LogSink-start! sink))
                                      (else
                                       (Logger-log sink
                                                   (make-record INFO "/std/log/rotate-smp" "msg"))))
                                     (lp (fx+ k 1))))
                                 'ok))
                             acc))
                        acc))))
              (barrier-post! bar)
              (barrier-wait! bar)
              (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers))
            ;; Double stop! must be idempotent
            (LogSink-stop! sink)
            (LogSink-stop! sink))
          (when (file-exists? tmpdir)
            (delete-file-or-directory tmpdir #t))))
      ;; Concurrent set-default-log-levels! / user-log-level / default-log-level storm
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* 2 cores))
             (bar (make-barrier (fx+ nworkers 1)))
             (workers
              (let mk ((i 0) (acc []))
                (if (fx< i nworkers)
                  (mk (fx+ i 1)
                      (cons
                       (spawn/name `(smp-log-level ,i)
                         (lambda ()
                           (barrier-post! bar)
                           (barrier-wait! bar)
                           (let lp ((k 0))
                             (when (fx< k 80)
                               (if (fx= (fxmodulo i 2) 0)
                                 (set-default-log-levels!
                                  (if (fx= (fxmodulo k 2) 0)
                                    "INFO,/smp/test:DEBUG,/smp/sub/*:WARN"
                                    "WARN,/smp/test:INFO,/smp/sub/*:ERROR"))
                                 (begin
                                   (check (fixnum? (default-log-level)) => #t)
                                   (check (fixnum? (user-log-level "/smp/test")) => #t)
                                   (check (fixnum? (user-log-level "/smp/sub/worker")) => #t)))
                               (lp (fx+ k 1))))
                           'ok))
                       acc))
                  acc))))
        (barrier-post! bar)
        (barrier-wait! bar)
        (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)))

    (test-case "compress-gzip injection safety, LogRotate identity compressor, and SMP start/stop soak"
      ;; 1. compress-gzip must NOT invoke a shell (handles spaces & metacharacters safely)
      (let* ((pid (number->string (##os-getpid)))
             (dir (string-append "/tmp/gerbil-gzip-log-" pid))
             (canary (path-expand "pwned" dir))
             (weird (path-expand (string-append "a b; touch " canary ".log") dir)))
        (create-directory* dir)
        (unwind-protect
          (begin
            (call-with-output-file weird (lambda (p) (display "hello gzip\n" p)))
            (let ((gz (compress-gzip weird)))
              (check (file-exists? gz) => #t)
              (check (file-exists? canary) => #f)))
          (when (file-exists? dir)
            (ignore-errors (delete-file-or-directory dir #t)))))
      ;; 2. LogRotateSink identity compressor preserves rotated file + same-second uniqueness + SMP start/stop
      (let ((dir (string-append "/tmp/gerbil-rotate-log-" (number->string (##os-getpid)))))
        (create-directory* dir)
        (unwind-protect
          (let* ((opt (LogRotateOpt dir: dir file: "app.log" size: 32 backlog: 100000
                                    flush: 0.02 compress: identity))
                 (sink (new-log-rotate-sink opt)))
            (unwind-protect
              (begin
                (LogSink-start! sink)
                ;; Emit records rapidly within the same second to trigger multiple rotations
                (for (i (in-range 12))
                  (Logger-log sink
                    (Record (current-time-coarse) INFO "/test/rot"
                            (string-append "payload-record-number-" (number->string i))
                            (wanull))))
                (thread-sleep! 0.08)
                ;; Concurrent start!/stop! overlap storm
                (let* ((bar (make-barrier 5))
                       (workers
                        (for/collect (i (in-range 4))
                          (spawn (lambda ()
                                   (barrier-post! bar)
                                   (barrier-wait! bar)
                                   (for (k (in-range 6))
                                     (if (fx= (fxand (fx+ i k) 1) 0)
                                       (LogSink-start! sink)
                                       (LogSink-stop! sink)))
                                   'ok)))))
                  (barrier-post! bar)
                  (barrier-wait! bar)
                  (for-each (lambda (th) (check (thread-join! th 10.0) => 'ok)) workers))
                (LogSink-stop! sink)
                ;; Rotated files must exist and NOT have been deleted by identity compressor!
                (let ((rotated (filter (lambda (f) (string-prefix? "app.log~" f))
                                       (directory-files dir))))
                  (check (fx> (length rotated) 0) => #t)))
              (ignore-errors (LogSink-stop! sink))))
          (when (file-exists? dir)
            (ignore-errors (delete-file-or-directory dir #t)))))
      ;; 3. Microsecond formatting must zero-pad to 6 digits (%06d)
      (let* ((out (open-buffered-writer #f))
             (rec (Record (CoarseTime 1700000000 42) INFO "/test/fmt" "hi" (wanull))))
        (format-log-line out rec)
        (let ((s (utf8->string (get-memory-output-u8vector out))))
          (check (and (string-contains s "1700000000.000042") #t) => #t)))))
    (test-case "wait-free CoW system logger snapshot immutability and 12-thread stress"
      (let* ((saved-level (system-log-level))
             (sys (system-logger))
             (snap0 (vector-ref (SystemLogger-snap-cell sys) 0))
             (src0 (%SystemLogSnap-sources snap0))
             (base-len (hash-length src0))
             (nthreads 12)
             (bar (make-barrier (fx1+ nthreads))))
        (try
         (let ((seed (get-logger "/std/log/system-test/cow-seed" INFO)))
           ;; Pinned snapshot source table remains untouched across new registrations.
           (check (hash-length src0) => base-len)
           (check (hash-get src0 "/std/log/system-test/cow-seed") => #f)
           (check (eq? (SystemLogger-sources sys)
                       (%SystemLogSnap-sources (vector-ref (SystemLogger-snap-cell sys) 0)))
                  => #t)
           (let ((workers
                  (for/collect (tid (in-range nthreads))
                    (spawn
                      (lambda ()
                        (barrier-post! bar)
                        (barrier-wait! bar)
                        (cond
                         ((fx= tid 0)
                          (for (k (in-range 20))
                            (set-system-log-level! (if (fxzero? (fxand k 1)) INFO VERBOSE))))
                         ((fx< tid 3)
                          (for (k (in-range 10))
                            (let ((nm (string-append "/std/log/system-test/cow-"
                                                     (number->string tid) "-"
                                                     (number->string k))))
                              (check (Logger? (get-logger nm INFO)) => #t))))
                         (else
                          (for (k (in-range 300))
                            (check (fixnum? (system-log-level)) => #t)
                            (check-eq? (get-logger "/std/log/system-test/cow-seed" INFO) seed)
                            (when (fxzero? (fxmodulo k 100))
                              (check (pair? (current-log-sources)) => #t)))))
                        'ok)))))
             (barrier-post! bar)
             (barrier-wait! bar)
             (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) workers))
           (check (fx= (SystemLogger-level sys) (system-log-level)) => #t)
           (check (eq? (SystemLogger-sources sys)
                       (%SystemLogSnap-sources (vector-ref (SystemLogger-snap-cell sys) 0)))
                  => #t))
         (finally
          (set-system-log-level! saved-level)))))))

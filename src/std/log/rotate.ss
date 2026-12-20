;;; -*- Gerbil -*-
;;; © vyzo
;;; file system rotating loger
(import :std/error
        :std/interface
        :std/io
        :std/time/time
        :std/struct/queue
        :std/os/fcntl
        :std/sync/channel
        ./interface
        ./proto
        ./level
        ./macros
        ./console
        ./format
        ./compress)
(export (struct-out LogRotateOpt)
        new-log-rotate-sink)

(defclass LogRotateOpt
  ((name            : :string    := "/system/log/rotate")
   (level           : :fixnum    := INFO)
   (dir             : :string    := (log-directory)) ; log directory
   (file            : :string    := "gerbil.log")    ; log base file name
   (size            : :integer   := (expt 2 22))     ; log file size rotation trigger
   (backlog         : :integer   := (expt 2 24))     ; aggregate backlog size
   (flush           : :flonum    := 0.1)             ; log flush interval, seconds
   (compress        : (Fn (:string) :string) := compress-gzip)   ; file compressor procedure lambda (path) => path
   (compress-suffix : :string    := ".gz")           ; compressor output suffix; empty for identity
   (write           : :procedure := format-log-line) ; record write procedure: lambda (BufferedWriter Record) => :fixnum
   (accept          : :procedure := accept-all)      ; record filter procedure: lambda (Record) => :boolean
   )
  final: #t)

(defstruct BacklogFile
  ((path : :string)
   (size : :integer))
  final: #t)

(definstance BacklogQueue (QueueOf BacklogFile))

(defclass (LogRotateSink BasicLogger)
  ((opt      :- LogRotateOpt)
   (events   :? Channel := #f)
   (thread   :- :thread)
   (path     :- :string)
   (size     :- :fixnum)
   (backlog  :- :integer)
   (backlogq :- BacklogQueue)
   (file     :- Writer)
   (buffer   :- BufferedWriter))
  final: #t)

;; The optional caller-owned channel receives (startup name), (error name exn),
;; and (shutdown name). Use an unbounded channel and keep it open until the sink stops;
;; the sink does not close it. Startup failure emits (startup-error name exn)
;; instead of startup/shutdown, and raises.
;; A background error stops the sink and emits only error; an explicit stop emits shutdown.
;; The owning logger service decides how to respond to the failure.
(def (new-log-rotate-sink (opt : LogRotateOpt := (LogRotateOpt))
                         events: (events :? Channel := #f))
  => LogSink
  (LogSink
   (LogRotateSink
    name: opt.name
    level: opt.level
    opt: opt
    events: events)))

(def (log-rotate-notify! (self  : LogRotateSink)
                        (event : :t))
  => :void
  (when self.events
    (channel-put self.events event)))

(def (accept-all _) #t)

(defmethod {start! LogRotateSink}
  (lambda (self)
    (unless self.thread
      (try
       {self.__start}
       (set! self.thread
         (spawn-thread (lambda () {self.__background})
                       'system/log/rotate))
       (catch (error)
         (log-rotate-notify! self ['startup-error self.name error])
         (raise error)))))
  interface: LogSink)

(defmethod {stop! LogRotateSink}
  (lambda (self)
    (when self.thread
      (thread-send self.thread !STOP!)
      (unwind-protect!
        (thread-join! self.thread)
        (set! self.thread #f))))
  interface: LogSink)

(defmethod {log LogRotateSink}
  (lambda (self record)
    (when self.thread
      (when (self.opt.accept record)
        (thread-send self.thread record))))
  interface: Logger)

(defmethod {__start LogRotateSink}
  (lambda (self)
    (let* ((path (path-expand self.opt.file self.opt.dir))
           (dir (path-directory path))
           (prefix (string-append (path-strip-directory path) "~"))
           (backlogq (BacklogQueue)))
      (unless (file-exists? dir)
        (create-directory* dir))
      (let* ((files (filter-map
                     (lambda (name)
                       (and (string-prefix? prefix name)
                            (let* ((file (path-expand name dir))
                                   (info (file-info file))
                                   (time (time->seconds (file-info-creation-time info))))
                              (cons time (BacklogFile file (file-info-size info))))))
                     (directory-files dir)))
             (files (list-sort (lambda ((a :- :pair) (b :- :pair))
                                 (fl< (car a) (car b)))
                               files)))
        (set! self.backlog
          (foldl (lambda ((file :- :pair) total)
                   (let (entry (cdr file) :- BacklogFile)
                     (enqueue! backlogq entry)
                     (+ total entry.size)))
                 0 files))
        (set! self.backlogq backlogq))
      (set! self.path path)
      {self.__prepare})))

(defmethod {__prepare LogRotateSink}
  (lambda (self)
    (let* ((path self.path)
           (exists? (file-exists? path))
           (size
            (if exists?
              (file-info-size (file-info path))
              0))
           (_ (unless exists?
                (create-directory* (path-directory path))))
           (file
            (open-file-writer path flags: (if exists? O_APPEND O_CREAT)))
           (buffer
            (open-buffered-writer file)))
      (set! self.size size)
      (set! self.file file)
      (set! self.buffer buffer))))

(defmethod {__rotate LogRotateSink}
  (lambda (self)
    {self.__close}
    (let* ((next-file       (path-with-timestamp self.path self.opt.compress-suffix))
           (_               (move-file self.path next-file))
           (compressed-file (self.opt.compress next-file))
           (compressed-size (file-info-size (file-info compressed-file)))
           (backlog         (+ compressed-size self.backlog)))
      ;; remove the file if the compressor didn't
      (when (and (not (string=? next-file compressed-file))
                 (file-exists? next-file))
        (delete-file next-file))
      ;; adjust the backlog
      (enqueue! self.backlogq (BacklogFile compressed-file compressed-size))
      (let loop ((backlog backlog))
        (if (and (> backlog self.opt.backlog)
                 (non-empty-queue? self.backlogq))
          (let (entry (dequeue! self.backlogq))
            (delete-file entry.path)
            (loop (- backlog entry.size)))
          (set! self.backlog backlog)))
      ;; prepare the output file
      {self.__prepare})))

(defmethod {__close LogRotateSink}
  (lambda (self)
    (when self.buffer
      (ignore-errors (self.buffer.close)))
    (set! self.buffer #f)
    (set! self.file #f)))

(defmethod {__background LogRotateSink}
  (lambda (self)
    (try
     (let/cc exit
       (log-rotate-notify! self ['startup self.name])
       (while #t
         (let (next (thread-receive self.opt.flush #f))
           (match next
             ((? Record? record)
              (let (wr (self.opt.write self.buffer record))
                (set! self.size (+ self.size wr))
                (when (> self.size self.opt.size)
                  {self.__rotate})))
             (#f
              (self.buffer.flush))
             ((!STOP)
              (log-rotate-notify! self ['shutdown self.name])
              (exit 'STOP))
             (else
              (void))))))
     (catch (error)
       (log-rotate-notify! self ['error self.name error])
       (using (console (console-log-sink) :- LogSink)
         (deflogger-macros console "/system/log/rotate")
         (console.error "log sink failed" sink: self.name exception: (exception->string error))))
     (finally
      {self.__close}))))

(@implement Logger LogRotateSink)
(@implement LogSink LogRotateSink)

(def (path-with-timestamp (path            : :string)
                          (compress-suffix : :string))
  => :string
  ;; A sink owns its log path; avoid both raw and compressed archives from earlier rotations.
  (let (base (string-append path "~" (number->string (current-time-seconds))))
    (let loop ((next base :- :string) (suffix 0 :- :fixnum))
      => :string
      (if (or (file-exists? next)
              (file-exists? (string-append next compress-suffix)))
        (let (suffix (fx1+ suffix))
          (loop (string-append base "." (number->string suffix)) suffix))
        next))))

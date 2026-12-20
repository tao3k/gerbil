;;; -*- Gerbil -*-
;;; © vyzo
;;; file system rotating loger
(import :std/error
        :std/interface
        :std/io
        :std/time/precise
        :std/struct/queue
        :std/os/fcntl
        ./interface
        ./proto
        ./level
        ./format
        ./compress)
(export (struct-out LogRotateOpt)
        new-log-rotate-sink)

(defclass LogRotateOpt
  ((name     : :string    := "/app/filesystem")
   (level    : :fixnum    := INFO)
   (dir      : :string    := (log-directory)) ; log directory
   (file     : :string    := "gerbil.log")    ; log base file name
   (size     : :integer   := (expt 2 22))     ; log file size rotation trigger
   (backlog  : :integer   := (expt 2 24))     ; aggregate backlog size
   (flush    : :flonum    := 0.1)             ; log flush interval, seconds
   (compress : (Fn (:string) :string) := compress-gzip)
   (write    : :procedure := format-log-line) ; record write procedure: lambda (BufferedWriter Record) => :fixnum
   (accept   : :procedure := accept-all)      ; record filter procedure: lambda (Record) => :boolean
   )
  final: #t)

(defstruct BacklogFile
  ((path : :string)
   (size : :integer))
  final: #t)

(definstance BacklogQueue (QueueOf BacklogFile))

(defclass (LogRotateSink BasicLogger)
  ((opt      :- LogRotateOpt)
   (thread   :- :thread)
   (path     :- :string)
   (size     :- :fixnum)
   (backlog  :- :integer)
   (backlogq :- BacklogQueue)
   (file     :- Writer)
   (buffer   :- BufferedWriter))
  final: #t)

(def (new-log-rotate-sink (opt : LogRotateOpt := (LogRotateOpt)))
  => LogSink
  (LogSink
   (LogRotateSink
    name: opt.name
    level: opt.level
    opt: opt)))

(def (accept-all _) #t)

(defmethod {start! LogRotateSink}
  (lambda (self)
    (unless self.thread
      {self.__start}
      (set! self.thread
        (spawn-thread (lambda () {self.__background})
                      'system/log/rotate))))
  interface: LogSink)

(defmethod {stop! LogRotateSink}
  (lambda (self)
    (when self.thread
      (thread-send self.thread !STOP!))
    (unwind-protect!
      (thread-join! self.thread)
      (set! self.thread #f)))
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
    (let* ((next-file       (path-with-timestamp self.path))
           (_               (move-file self.path next-file))
           (compressed-file (self.opt.compress next-file))
           (compressed-size (file-info-size (file-info compressed-file)))
           (backlog         (+ compressed-size self.backlog)))
      ;; remove the file if the compressor didn't
      (when (file-exists? next-file)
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
    (unwind-protect
      (self.buffer.close)
      (set! self.buffer #f)
      (set! self.file #f))))

(defmethod {__background LogRotateSink}
  (lambda (self)
    (let/cc exit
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
             {self.__close}
             (exit 'STOP))
            (else
             (void))))))))

(@implement Logger LogRotateSink)
(@implement LogSink LogRotateSink)

(def (path-with-timestamp (path : :string))
  (string-append path "~" (number->string (CoarseTime-seconds (current-time-coarse)))))

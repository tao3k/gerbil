;;; -*- Gerbil -*-
;;; © vyzo
;;; file system rotating loger
(import :gerbil/runtime/util
        :std/error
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
   (compress : :procedure := compress-gzip)   ; file compressor procedure lambda (path) => path
   (write    : :procedure := format-log-line) ; record write procedure: lambda (BufferedWriter Record) => :fixnum
   (accept   : :procedure := accept-all)      ; record filter procedure: lambda (Record) => :boolean
   )
  final: #t)

(defclass (LogRotateSink BasicLogger)
  ((opt        :- LogRotateOpt)
   (mx         :- :mutex)
   (thread-box :- :vector)
   (path       :- :string)
   (size       :- :integer)
   (backlog    :- :integer)
   (backlogq   :- Queue)
   (file       :- Writer)
   (buffer     :- BufferedWriter))
  final: #t)

(def (new-log-rotate-sink (opt : LogRotateOpt := (LogRotateOpt)))
  => LogSink
  (LogSink
   (LogRotateSink
    name: opt.name
    level: opt.level
    opt: opt
    mx: (make-mutex 'log-rotate)
    thread-box: (vector #f #f)
    size: 0
    backlog: 0
    backlogq: (make-Queue))))

(def __rotate-seq (vector 0))

(def (accept-all _) #t)

(defmethod {start! LogRotateSink}
  (lambda (self)
    (do-with-lock self.mx
      (unless (__atomic-slot-load self.thread-box 0 (__memory-order-code acquire))
        {self.__start}
        (let ((th (make-thread (lambda () {self.__background})
                               'system/log/rotate)))
          (__atomic-slot-exchange! self.thread-box 0 th (__memory-order-code sequentially-consistent))
          (__atomic-slot-exchange! self.thread-box 1 #t (__memory-order-code sequentially-consistent))
          (try
           (thread-start! th)
           (catch (e)
             (__atomic-slot-exchange! self.thread-box 1 #f (__memory-order-code sequentially-consistent))
             (__atomic-slot-cas! self.thread-box 0 th #f (__memory-order-code sequentially-consistent))
             {self.__close}
             (raise e)))))))
  interface: LogSink)

(defmethod {stop! LogRotateSink}
  (lambda (self)
    ;; Keep stop!/start! serialized across !STOP! + thread-join! and keep
    ;; thread-box[0] populated until thread-join! confirms exit so an interrupted
    ;; stop! cannot let a subsequent start! spawn a duplicate worker (Model 61).
    (do-with-lock self.mx
      (let ((th (__atomic-slot-load self.thread-box 0 (__memory-order-code acquire))))
        (when th
          (when (eq? (current-thread) th)
            (raise-context-error LogRotateSink-stop! "Cannot stop LogRotateSink from its background thread"))
          (__atomic-slot-exchange! self.thread-box 1 #f (__memory-order-code sequentially-consistent))
          (ignore-errors (thread-send th !STOP!))
          (ignore-errors (thread-join! th))
          (let ((st (thread-state th)))
            (when (or (thread-state-normally-terminated? st)
                      (thread-state-abnormally-terminated? st))
              (__atomic-slot-cas! self.thread-box 0 th #f (__memory-order-code sequentially-consistent))))))))
  interface: LogSink)

(defmethod {log LogRotateSink}
  (lambda (self record)
    (let ((th (__atomic-slot-load self.thread-box 0 (__memory-order-code acquire))))
      (when (and th
                 (__atomic-slot-load self.thread-box 1 (__memory-order-code acquire))
                 (self.opt.accept record))
        (ignore-errors (thread-send th record)))))
  interface: Logger)

(defmethod {__start LogRotateSink}
  (lambda (self)
    ;; prepare the log dir
    (unless (file-exists? self.opt.dir)
      (create-directory* self.opt.dir))
    ;; reset and rebuild the backlog index from disk
    (set! self.backlog 0)
    (set! self.backlogq (make-Queue))
    (let* ((target (or self.path (path-expand self.opt.file self.opt.dir)))
           (scan-dir (path-directory target))
           (_ (unless (file-exists? scan-dir)
                (create-directory* scan-dir)))
           (prefix (string-append (path-strip-directory target) "~"))
           (files  (directory-files scan-dir))
           (files  (filter-map
                    (lambda (fname)
                      (and (string-prefix? prefix fname)
                           (let ((full (path-expand fname scan-dir)))
                             (with-catch
                              (lambda (_) #f)
                              (lambda () (cons full (file-info full)))))))
                    files))
           (files (list-sort
                   (lambda ((a :- :pair) (b :- :pair))
                     (let ((tma (file-info-creation-time (cdr a)))
                           (tmb (file-info-creation-time (cdr b))))
                       (fl< (time->seconds tma)
                            (time->seconds tmb))))
                   files)))
      (for-each
        (lambda ((p :- :pair))
          (let ((file (car p))
                (size (file-info-size (cdr p))))
            (set! self.backlog (+ self.backlog size))
            (enqueue! self.backlogq (cons file size))))
        files)
      ;; prepare the output file
      {self.__prepare})))

(defmethod {__prepare LogRotateSink}
  (lambda (self)
    (let* ((path (or self.path (path-expand self.opt.file self.opt.dir)))
           (_ (create-directory* (path-directory path)))
           (file (open-file-writer path flags: (fxior O_CREAT O_APPEND))))
      (try
       (let ((size (with-catch (lambda (_) 0) (lambda () (file-info-size (file-info path)))))
             (buffer (open-buffered-writer file)))
         (set! self.path path)
         (set! self.size size)
         (set! self.file file)
         (set! self.buffer buffer))
       (catch (e)
         (ignore-errors (Closer-close file))
         (raise e))))))

(defmethod {__rotate LogRotateSink}
  (lambda (self)
    {self.__close}
    (try
     (let* ((next-file       (path-with-timestamp self.path))
            (_               (move-file self.path next-file))
            (compressed-file (with-catch (lambda (_) next-file)
                                         (lambda () (self.opt.compress next-file))))
            (compressed-size (with-catch (lambda (_) 0)
                                         (lambda () (file-info-size (file-info compressed-file)))))
            (backlog         (+ compressed-size self.backlog)))
       ;; remove the uncompressed source only if the compressor produced a different file
       (unless (equal? compressed-file next-file)
         (when (file-exists? next-file)
           (ignore-errors (delete-file next-file))))
       ;; adjust the backlog (including uncompressed next-file if compression failed)
       (enqueue! self.backlogq (cons compressed-file compressed-size))
       (let loop ((backlog backlog))
         (if (and (> backlog self.opt.backlog)
                  (non-empty-queue? self.backlogq))
           (with ([file . size] (dequeue! self.backlogq))
             (ignore-errors (delete-file file))
             (loop (- backlog size)))
           (set! self.backlog backlog))))
     (finally
      ;; always re-prepare the active output file even if rotation/compression failed
      (unless self.buffer
        {self.__prepare})))))

(defmethod {__close LogRotateSink}
  (lambda (self)
    (let ((buf self.buffer))
      (set! self.buffer #f)
      (set! self.file #f)
      (when buf
        (ignore-errors (Closer-close buf))))))

(defmethod {__background LogRotateSink}
  (lambda (self)
    (let ((me (current-thread))
          (flush-interval (if (and (flonum? self.opt.flush) (fl> self.opt.flush 0.0))
                            self.opt.flush
                            0.1)))
      (unwind-protect
        (let/cc exit
          (let ((next-flush (fl+ (##current-time-point) flush-interval)))
            (while #t
              (let* ((now (##current-time-point))
                     (wait (flmax 0.001 (fl- next-flush now)))
                     (next (thread-receive wait #f)))
                (match next
                  ((? Record? record)
                   (try
                    (unless self.buffer
                      {self.__prepare})
                    (let (wr (self.opt.write self.buffer record))
                      (set! self.size (+ self.size wr))
                      (when (> self.size self.opt.size)
                        {self.__rotate}))
                    (when (fl>= (##current-time-point) next-flush)
                      (when self.buffer
                        (self.buffer.flush))
                      (set! next-flush (fl+ (##current-time-point) flush-interval)))
                    (catch (_) (void))))
                  (#f
                   (try
                    (when self.buffer
                      (self.buffer.flush))
                    (catch (_) (void)))
                   (set! next-flush (fl+ (##current-time-point) flush-interval)))
                  ((!STOP)
                   {self.__close}
                   (exit 'STOP))
                  (else
                   (void)))))))
        (unwind-protect
          ;; Close BEFORE clearing thread-box[0] so a concurrent start! cannot
          ;; open a new self.buffer before this worker finishes closing (Model 52).
          {self.__close}
          (__atomic-slot-cas! self.thread-box 0 me #f (__memory-order-code sequentially-consistent)))))))

(@implement Logger LogRotateSink)
(@implement LogSink LogRotateSink)

(def (path-with-timestamp (path : :string))
  (let* ((ts (current-time-coarse))
         (seq (__atomic-fx-fetch-add! __rotate-seq 0 1 (__memory-order-code relaxed))))
    (string-append path "~"
                   (number->string (CoarseTime-seconds ts))
                   "." (number->string (CoarseTime-useconds ts))
                   "." (number->string seq))))

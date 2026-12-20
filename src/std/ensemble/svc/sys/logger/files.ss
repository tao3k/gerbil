;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; File inventory and bounded snapshots for the rotating Logger sink
(import :std/error
        :std/interface
        :std/io
        :std/io/bio/cache
        :std/log/interface
        :std/log/rotate
        :std/log/compress
        :std/sync/channel
        (only-in :std/os/error OSError? OSError-errno ENOENT)
        (only-in :std/os/fcntl O_NOFOLLOW O_NONBLOCK)
        (only-in :std/os/file SEEK_SET SEEK_END SEEK_CUR)
        (only-in :std/ensemble/host/util defdelegate)
        (only-in ./interface LogFileConfig LogFile))
(export (interface-out LogFiles)
        (struct-out LogSource)
        (interface-out ActiveLogFile)
        new-application-log-files
        follow-log-file!
        new-logger-file-sink)

;; Internal capability of a file-backed sink; unrelated sinks need not implement it.
(defclass LogSource
  ((reader      :  Reader)
   (size        :  :integer)
   (compression :~ (one-of none gzip)))
  final: #t)

(interface LogFiles
  (list-logs) => :list
  (open-log (name : :string)) => LogSource)

(interface ActiveLogFile
  (active-path (name : :string)) => :string)

(defclass log-directory
  ((directory :- :string)
   (file      :- :string)
   (pending   :? :string := #f)))

(defclass (logger-file-sink log-directory)
  ((backend :- LogSink))
  constructor: :init!
  final: #t)

(defmethod {:init! logger-file-sink}
  (lambda (self (name    : :string)
                (options : LogFileConfig)
                (events  : Channel))
    (let* ((directory (path-expand options.directory))
           (path (path-expand options.file directory)))
      (set! self.directory (path-directory path))
      (set! self.file (path-strip-directory path))
      (set! self.backend
        (new-log-rotate-sink
         (LogRotateOpt name: name level: options.level
                       dir: directory file: options.file
                       size: options.size backlog: options.backlog flush: (inexact options.flush)
                       compress: (case options.compression
                                   ((gzip) (lambda (path) (logger-file-compress self path)))
                                   ((none) values))
                       compress-suffix: (case options.compression ((gzip) ".gz") ((none) "")))
         events: events)))))

(def (new-logger-file-sink (name    : :string)
                           (options : LogFileConfig)
                           (events  : Channel))
  => LogSink
  (LogSink (logger-file-sink name options events)))

;; Mark output before gzip creates it. Clear only after success: a failed output
;; remains unavailable. This does not change rotation, flushing, or sink lifecycle.
(def (logger-file-compress (self : logger-file-sink)
                           (path : :string))
  => :string
  (set! self.pending (string-append path ".gz"))
  (begin0 (compress-gzip path)
    (set! self.pending #f)))

(def (logger-file-name? (self : log-directory)
                        (name : :string))
  => :boolean
  (and (string=? name (path-strip-directory name))
       (or (string=? name self.file)
           (string-prefix? (string-append self.file "~") name))))

(def (logger-file-compression (self : log-directory)
                              (name : :string))
  => :symbol
  (if (and (not (string=? name self.file)) (string-suffix? ".gz" name)) 'gzip 'none))

;; Inventory is an observation. Retention may remove a file before a later open;
;; skip entries disappearing during enumeration, but propagate other IO failures.
(def (logger-file-info (self : log-directory)
                       (name : :string))
  => (Maybe LogFile)
  (and (logger-file-name? self name)
       (try
        (let* ((path (path-expand name self.directory))
               (info (file-info path #f)))
          (and (eq? (file-info-type info) 'regular)
               (not (equal? path self.pending))
               (LogFile name: name size: (file-info-size info)
                        modified: (time->seconds (file-info-last-modification-time info))
                        active: (string=? name self.file)
                        compression: (logger-file-compression self name))))
        (catch (e)
          (if (no-such-file-or-directory-exception? e) #f (raise e))))))

(def (logger-list-logs (self : log-directory))
  => :list
  (filter-map (lambda ((name :- :string)) (logger-file-info self name))
              (list-sort string<? (directory-files self.directory))))

;; Open first, then check compression state and capture the descriptor's length.
;; Completed archives have unique names and are never rewritten. Holding the file
;; open survives rotation and unlink; delimiting excludes later active-file appends.
(def (logger-open-log (self : log-directory)
                      (name : :string))
  => LogSource
  (unless (logger-file-name? self name)
    (raise-bad-argument logger-open-log "log file name in this sink" name))
  (let (path (path-expand name self.directory))
    (unless (eq? (file-info-type (file-info path #f)) 'regular)
      (raise-io-error logger-open-log "not a regular log file" name))
    (using (reader (open-file-reader path flags: O_NOFOLLOW) : Reader)
      (let (transferred? #f)
        (unwind-protect!
          (begin
            (when (equal? path self.pending)
              (raise-io-error logger-open-log "log compression is not complete" name))
            (using (seeker (Seeker reader) : Seeker)
              (let (size (seeker.seek 0 SEEK_END))
                (seeker.seek 0 SEEK_SET)
                (begin0
                  (LogSource reader: (delimit-reader reader size) size: size
                             compression: (logger-file-compression self name))
                  (set! transferred? #t)))))
          (unless transferred? (reader.close)))))))

(defdelegate (self : logger-file-sink) self.backend file-sink
  (name () :string)
  (level () :fixnum)
  (set-level! ((level : :fixnum)) :void)
  (log ((record : Record)) :void)
  (start! () :t)
  (stop! () :t))

;; Register each base separately so the wrapper remains downcastable.
(implement Logger logger-file-sink
  (name __file-sink-name)
  (level __file-sink-level)
  (set-level! __file-sink-set-level!)
  (log __file-sink-log))

(implement LogSink logger-file-sink
  (start! __file-sink-start!)
  (stop! __file-sink-stop!))

;; A worker can publish its directory without opening a second rotating sink.
(def (new-application-log-files (directory : :string)
                                (file      : :string))
  => LogFiles
  (LogFiles (log-directory directory: (path-expand directory) file: file)))

(implement ActiveLogFile log-directory
  (active-path
   (lambda (self name)
     (unless (string=? name self.file)
       (raise-bad-argument ActiveLogFile.active-path "active log filename" name))
     (path-expand self.file self.directory))))

;; Work backward in blocks so tailing a large log needs one buffer. A final
;; newline terminates the last line and does not introduce another empty line.
(def (tail-offset (reader : Reader) (seeker : Seeker) (lines : :fixnum) (buf : :u8vector))
  => (:- :integer)
  (let (end (seeker.seek 0 SEEK_END))
    (if (fxzero? lines) end
      (let scan ((right end) (left lines))
        (let* ((start (max 0 (- right (u8vector-length buf))))
               (count (- right start)))
          (seeker.seek start SEEK_SET)
          (reader.read buf 0 count count)
          (let loop ((i (fx1- count)) (left left))
            (cond
             ((fxnegative? i) (if (zero? start) 0 (scan start left)))
             ((and (fx= (u8vector-ref buf i) 10) (< (+ start i 1) end))
              (if (fx= left 1) (+ start i 1) (loop (fx1- i) (fx1- left))))
             (else (loop (fx1- i) left)))))))))

(def (active-info (path : :string))
  (try (let (info (file-info path #f))
         (unless (eq? (file-info-type info) 'regular)
           (raise-io-error follow-log-file! "expected a regular log file" path))
         info)
       (catch (e)
         (if (no-such-file-or-directory-exception? e) #f (raise e)))))

(def (same-log-file? a b)
  (and a b (= (file-info-device a) (file-info-device b))
       (= (file-info-inode a) (file-info-inode b))))

;; At rotation the old inode is still readable. Drain it once more after
;; observing the replacement to include writes between the last EOF and rename.
(def (follow-open-log! (path   : :string)
                       (info   : :t)
                       (reader : Reader)
                       (seeker : Seeker)
                       (writer : BufferedWriter)
                       (cancel : Channel)
                       (buf    : :u8vector))
  => :void
  (let loop ((pos (seeker.seek 0 SEEK_CUR)))
    (unless (channel-closed? cancel)
      (let (end (+ pos (io-copy! reader writer buf)))
        (writer.flush)
        (unless (channel-get cancel .25)
          (let (next (active-info path))
            (cond
             ((not next) (loop end))
             ((same-log-file? info next)
              (loop (if (< (file-info-size next) end) (seeker.seek 0 SEEK_SET) end)))
             (else (io-copy! reader writer buf) (writer.flush)))))))))

(def (follow-log-file! (path   : :string)
                       (lines  : :fixnum)
                       (writer : BufferedWriter)
                       (cancel : Channel))
  => :void
  (let (buf (buffer-cache.get 8192))
    (unwind-protect!
      (let open ((initial? #t))
        (unless (channel-closed? cancel)
          (let* ((info (active-info path))
                 (source (and info
                              (try (open-file-reader path flags: (fxior O_NOFOLLOW O_NONBLOCK))
                                   (catch (OSError? e)
                                     (if (fx= (OSError-errno e) ENOENT) #f (raise e)))))))
            (cond
             (source
              (using ((reader source : Reader) (seeker (Seeker reader) : Seeker))
                (let (opened?
                      (unwind-protect!
                        (and (same-log-file? info (active-info path))
                             (begin
                               (when initial? (seeker.seek (tail-offset reader seeker lines buf) SEEK_SET))
                               (follow-open-log! path info reader seeker writer cancel buf)
                               #t))
                        (reader.close)))
                  (open (and initial? (not opened?))))))
             ((not (channel-get cancel .25)) (open initial?))))))
      (buffer-cache.put! buf))))

(implement LogFiles log-directory
  (list-logs __logger-list-logs)
  (open-log __logger-open-log))

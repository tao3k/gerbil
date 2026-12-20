;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Debug-shell log downloads, cursors, and cancellable live output
(import (only-in :gerbil/runtime/thread spawn-thread)
        :std/error
        :std/io
        :std/io/bio/cache
        :std/sync/threads
        :std/encoding/zlib
        :std/ensemble/host/interface
        :std/ensemble/svc/proto/data
        :std/ensemble/svc/sys/logger/interface)
(export ReplLogs
        repl-cat-log
        repl-tail-log
        repl-follow-log!
        repl-follow-log
        repl-stream-logs!
        repl-stop-logs!
        repl-search-logs!
        repl-search-next!
        repl-close-search!)

(defclass ReplLogs
  ((logger :  Logger)
   (host   :  Host)
   (output :  :port)
   (reader :? Reader := #f)
   (worker :? :thread := #f)
   (cursor :? LogSearchCursor := #f))
  final: #t)

;; Both wire compression and stored gzip archives are decoded. The returned
;; reader owns the stream; closing it also releases a live subscription.
(def (repl-open-log (self : ReplLogs)
                    (name : :string)
                    (sink : :string))
  => BufferedReader
  (using ((download (self.logger.get-log name sink) : LogDownload)
          (source (open-data-reader self.host download.transfer.token.issuer download.transfer) : Reader))
    (let (transferred? #f)
      (unwind-protect!
        (begin0
          (open-buffered-reader
           (if (eq? download.compression 'gzip) (open-inflate-reader source) source))
          (set! transferred? #t))
        (unless transferred? (source.close))))))

(def (repl-cat-log (self : ReplLogs)
                   (name : :string)
                   (sink : :string))
  => :void
  (using ((reader (repl-open-log self name sink) : BufferedReader)
          (writer (open-buffered-writer self.output) : BufferedWriter))
    (unwind-protect!
      (begin (io-copy! reader writer) (writer.flush))
      (reader.close))))

;; Keep only the last N lines of the finite snapshot, including compressed logs.
(def (repl-tail-log (self : ReplLogs)
                    (name : :string)
                    (count :~ search-limit? :- :fixnum)
                    (sink : :string))
  => :void
  (using (reader (repl-open-log self name sink) : BufferedReader)
    (unwind-protect!
      (let ((lines (make-vector count)) (index 0) (size 0))
        (let loop ()
          (let (line (if (fxzero? count) #!eof (reader.read-line-utf8)))
            (unless (eof-object? line)
              (vector-set! lines index line)
              (set! index (fxmodulo (fx1+ index) count))
              (set! size (fxmin count (fx1+ size)))
              (loop))))
        (let loop ((i 0))
          (when (fx< i size)
            (display (string-append (vector-ref lines (fxmodulo (fx+ (if (fx= size count) index 0) i) count))
                                   "\n") self.output)
            (loop (fx1+ i))))
        (force-output self.output))
      (reader.close))))

;; Starting a new subscription retires the old one. The reader is opened in the
;; caller's actor context; the worker copies the stream to the output port. No actor RPC is hidden
;; in the worker, and stop closes IO before joining it.
(def (repl-stream-logs! (self : ReplLogs)
                        (name : :string)
                        (level : :fixnum)
                        (sources : :list))
  => :void
  (repl-stop-logs! self)
  (repl-start-transfer! self (self.logger.stream name level sources)))

(def (repl-follow-log! (self : ReplLogs) (name : :string) (lines : :fixnum) (sink : :string))
  => :void
  (repl-stop-logs! self)
  (repl-start-transfer! self (self.logger.follow-log name lines sink)))

(def (repl-start-transfer! (self : ReplLogs) (ticket : DataTransfer))
  => :void
  (using (source (open-data-reader self.host ticket.token.issuer ticket) : Reader)
    (set! self.reader source)
    (set! self.worker (spawn-thread (cut repl-log-thread self source)))
    (void)))

(def (repl-follow-log (self : ReplLogs) (name : :string) (lines : :fixnum) (sink : :string))
  => :void
  (using ((ticket (self.logger.follow-log name lines sink) : DataTransfer)
          (source (open-data-reader self.host ticket.token.issuer ticket) : Reader))
    (unwind-protect (copy-log-output source self.output) (source.close))))

;; Flush each received chunk, including a partial line. Synchronous callers
;; get IO errors directly. The interactive worker reports them at the prompt.
(def (copy-log-output (source : Reader) (port : :port))
  => :void
  (with-buffered-writer (writer port)
    (let (buf (buffer-cache.get 4096))
      (unwind-protect
        (let loop ()
          (let (count (source.read buf))
            (when (fxpositive? count)
              (writer.write buf 0 count)
              (writer.flush)
              (loop))))
        (buffer-cache.put! buf)))))

(def (repl-log-thread (self : ReplLogs) (source : Reader))
  => :void
  (try (copy-log-output source self.output)
       (catch (e)
         (when self.reader
           (display (string-append "log stream failed: " (exception->string e) "\n") self.output)))
       (finally (source.close))))

(def (repl-stop-logs! (self : ReplLogs))
  => :void
  (let ((reader self.reader) (worker self.worker))
    (set! self.reader #f)
    (set! self.worker #f)
    (unwind-protect!
      (when reader (using (reader :- Reader) (reader.close)))
      (when worker (thread-join!/error worker)))))

(def (repl-search-logs! (self : ReplLogs)
                       (pattern : :string)
                       (sink : :string))
  => LogSearchPage
  (repl-close-search! self)
  (using (page (self.logger.search-logs pattern sink) : LogSearchPage)
    (set! self.cursor page.cursor)
    page))

(def (repl-search-next! (self : ReplLogs))
  => LogSearchPage
  (unless self.cursor
    (raise-context-error repl-search-next! "no active log search"))
  (using (page (self.logger.search-next self.cursor) : LogSearchPage)
    (set! self.cursor page.cursor)
    page))

(def (repl-close-search! (self : ReplLogs))
  => :void
  (let (cursor self.cursor)
    (set! self.cursor #f)
    (when cursor (self.logger.close-search! cursor))))

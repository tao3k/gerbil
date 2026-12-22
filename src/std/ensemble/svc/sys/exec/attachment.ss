;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Raw IO streams for one attachment. Only the stdout reverse direction owns
;;; the attachment lifetime, so stdin FIN can deliver EOF independently.
(import :std/actor
        :std/error
        :std/interface
        :std/io
        (only-in :std/list/list push!)
        :std/time/time
        (only-in :std/os/error with-error)
        :std/log
        :std/sync/completion
        :std/ensemble/host/interface
        :std/ensemble/svc/util
        (only-in :std/ensemble/ucan/interface DELEGATE)
        ./interface
        ./proto
        ./output)
(export (struct-out attachment)
        (struct-out input-source)
        (struct-out !Disconnected)
        proto:exec/local
        input-thread close-input-source! open-attachment! close-attachment!)

(deflogger log name: "/ensemble/svc/sys/exec")
(def proto:exec/local "/sys/exec/local")
(defstruct !Disconnected ((id : :string)) final: #t)

;; A single pump serializes writes across attachments. A write already accepted
;; by the pipe may complete after detach. Only the latest pending stream is kept.
(defclass input-source
  ((mutex   :- :mutex := (make-mutex 'exec-input))
   (ready   :  Completion := (make-completion))
   (stream  :? Stream := #f)
   (closed  :  :boolean := #f))
  final: #t)

(def (set-input! (source : input-source) (stream :? Stream))
  (do-with-lock source.mutex
    (set! source.stream stream)
    (completion-try-post! source.ready (void))))

(def (close-input-source! (source : input-source))
  (do-with-lock source.mutex
    (set! source.closed #t)
    (completion-try-post! source.ready (void))))

(def (input-thread (source : input-source) (writer : Writer))
  (let loop ()
    (let (next
          (do-with-lock source.mutex
            (cond (source.closed #f)
                  (source.stream)
                  (else
                   (when (completion-ready? source.ready)
                     (set! source.ready (make-completion)))
                   source.ready))))
      (cond
       ((Completion? next) (completion-wait! next) (loop))
       (next
        (using (stream next : Stream)
          (try
           (io-copy! (stream.reader) writer)
           (do-with-lock source.mutex
             (when (eq? stream source.stream) (writer.close)))
           (catch (e) (log.debug "execution stdin ended" exception: (exception->string e))))
          (do-with-lock source.mutex
            (when (eq? stream source.stream) (set! source.stream #f)))
          (loop)))))))

(defclass attachment
  ((id      : :string)
   (owner   : Peer)
   (input   : input-source)
   (output  : Reader)
   (errors  :? Reader)
   (control : NetworkControl)
   (mutex   :- :mutex := (make-mutex 'exec-attachment))
   (closed  : :boolean := #f)
   (paths   : List := [])
   (streams : List := [])
   (workers : List := []))
  final: #t)

(def (notify-disconnect (self : attachment))
  (-> self.owner (!Disconnected self.id) proto:exec/local))

(def (output-thread (self : attachment) (stream : Stream) (source : Reader))
  (try
   (using (writer (stream.writer) : Writer)
     (io-copy! source writer)
     (writer.close))
   (catch (e)
     (log.debug "execution output stream ended" exception: (exception->string e))
     (unless self.closed (stream.close) (notify-disconnect self)))))

(def (lease-thread (self : attachment) (stream : Stream))
  ;; FIN, reset and loss of the network connection all release the lease.
  (try
   (using (reader (stream.reader) : Reader)
     (reader.read (make-u8vector 1)))
   (catch (e) (log.debug "execution attachment ended" exception: (exception->string e))))
  (unless self.closed (notify-disconnect self)))

(defclass attachment-handler
  ((io   : attachment)
   (kind :~ (one-of stdin stdout stderr)))
  final: #t)

(implement StreamHandler attachment-handler
  (handle-stream!
   (lambda (self stream)
     (using (io self.io : attachment)
       (do-with-lock io.mutex
         (if io.closed
           (stream.close)
           (begin
             (set! io.streams (cons stream io.streams))
             (case self.kind
               ((stdin) (set-input! io.input stream))
               (else
                (when (eq? self.kind 'stdout)
                  (push! (spawn-thread (cut lease-thread io stream) 'exec-lease) io.workers))
                (push! (spawn-thread
                        (cut output-thread io stream (if (eq? self.kind 'stdout) io.output io.errors))
                        'exec-output)
                       io.workers)))))))
     (void)))
  (on-expire
   (lambda (self) (notify-disconnect self.io)))
  (on-remove
   (lambda (self) (notify-disconnect self.io))))

(def (close-attachment! (io : attachment))
  (do-with-lock io.mutex
    (set! io.closed #t)
    (set-input! io.input #f))
  (for-each (cut io.control.remove-stream-handler! <>) io.paths)
  (io.output.close)
  (when io.errors (io.errors.close))
  (for-each (lambda ((stream : Stream)) (stream.close)) io.streams)
  (join-workers! io.workers log.debug "error joining execution IO"))

(def (open-attachment! (control : NetworkControl) (context : CapabilityContext)
                       (client : :string) (expire : :integer) (input : input-source)
                       (out : replay) (err :? replay) (resume :? ExecutionPosition))
  => (Values attachment AttachmentTicket)
  (let* ((id (actor-next-interaction-protocol!))
         (token (context.grant! DELEGATE client (control.host) id expire)))
    (using ((stdout (open-replay-reader out (and resume resume.stdout)) : replay-reader)
            (stderr (and err (open-replay-reader err (and resume resume.stderr))) :? replay-reader)
            (io (attachment id: id owner: (actor-local-peer) input: input control: control
                            output: (Reader stdout) errors: (and stderr (Reader stderr)))
                : attachment))
      (def position (ExecutionPosition stdout: stdout.offset stderr: (if stderr stderr.offset 0)))
      (with-error (close-attachment! io)
        (for-each
         (lambda (kind)
           (let (path (string-append id "/" (symbol->string kind)))
             (control.add-stream-handler! path
               (StreamHandler (attachment-handler io: io kind: kind))
               expire: (min expire (+ 30 (current-time-seconds))) one-shot: #t)
             (push! path io.paths)))
         (if err '(stdin stdout stderr) '(stdin stdout)))
        (values io (AttachmentTicket token: token start: position terminal: (not err)))))))

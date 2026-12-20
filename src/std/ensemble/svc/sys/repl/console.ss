;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Bounded Scheme port bridges over plain Host streams
(import :std/error
        :std/io
        :std/log
        :std/sync/completion
        :std/ensemble/host/interface
        :std/ensemble/svc/util)
(export (struct-out console)
        new-console
        console-start!
        console-close!
        console-port)

(deflogger log name: "/ensemble/svc/sys/repl")

(defstruct console-pipe
  ((input  : :port)
   (output : :port))
  final: #t)

(defclass console
  ((server       : :boolean)
   (stdin        : console-pipe)
   (stdout       : console-pipe)
   (stderr       : console-pipe)
   (stream       :? Stream := #f)
   (error-stream :? Stream := #f)
   (workers      : :list := [])
   (closed       : :boolean := #f)
   (stdio-ready  : Completion := (make-completion))
   (stderr-ready : Completion := (make-completion))
   (ready        : Completion := (make-completion)))
  final: #t)

;; Ports support Scheme character IO while the BIO adapters copy their bytes.
(def (open-console-pipe (capacity : :fixnum))
  => console-pipe
  (let-values (((input output)
                (open-u8vector-pipe
                 [direction: 'input capacity: capacity
                  char-encoding: 'UTF-8 buffering: #f])))
    (console-pipe input output)))

(def (new-console (server   : :boolean)
                  (capacity : :fixnum))
  => console
  (console server: server
           stdin: (open-console-pipe capacity)
           stdout: (open-console-pipe capacity)
           stderr: (open-console-pipe capacity)))

;; The application's port: server stdin is readable, stdout/stderr writable;
;; the client gets the opposite directions.
(def (console-port (self  : console)
                   (index :~ (one-of 0 1 2) :- :fixnum))
  => :port
  (case index
    ((0) (if self.server self.stdin.input self.stdin.output))
    ((1) (if self.server self.stdout.output self.stdout.input))
    (else (if self.server self.stderr.output self.stderr.input))))

;; io-copy! borrows its copy buffer from the cache. Closing the destination
;; propagates EOF. A network Reader belongs to the console: closing it here
;; would abort the duplex stream, including its still-active output direction.
(def (console-copy-thread (self          : console)
                          (reader        : Reader)
                          (writer        : Writer)
                          (close-reader? : :boolean)
                          (disconnected  : :procedure))
  => :void
  (try
   (unwind-protect!
     (io-copy! reader writer)
     (when close-reader? (reader.close))
     (writer.close))
   (catch (e)
     (unless self.closed
       (log.debug "console IO failed" exception: (exception->string e))
       (disconnected)))))

;; stdin/stdout share a duplex stream; stderr has its own plain byte stream.
;; Admission completions are separate so opening the first stream does not wait
;; for the second. Evaluation starts after both streams have been attached.
(def (console-start! (self         : console)
                     (stream       : Stream)
                     (stderr?      : :boolean)
                     (disconnected : :procedure))
  => :void
  (when self.closed
    (stream.close)
    (raise-io-closed console-start! "console closed"))
  (def (start (reader : Reader) (writer : Writer) (close-reader? : :boolean))
    (set! self.workers
      (cons (spawn-thread (cut console-copy-thread self reader writer close-reader? disconnected)
                          'repl-console)
            self.workers)))
  (def (send (pipe : console-pipe))
    (start (open-input-port-buffered-reader pipe.input) (stream.writer) #t))
  (def (receive (pipe : console-pipe))
    (start (stream.reader) (open-output-port-buffered-writer pipe.output) #f))
  (if stderr?
    (begin
      (set! self.error-stream stream)
      (if self.server (send self.stderr) (receive self.stderr))
      (completion-post! self.stderr-ready (void)))
    (begin
      (set! self.stream stream)
      (if self.server
        (begin (send self.stdout) (receive self.stdin))
        (begin (send self.stdin) (receive self.stdout)))
      (completion-post! self.stdio-ready (void))))
  (when (and self.stream self.error-stream)
    (completion-post! self.ready (void))))

;; Close ports and streams before joining, releasing bounded-pipe and network
;; waits. Pending admission handlers are woken even if shutdown races attachment.
(def (console-close! (self : console))
  => :void
  (unless self.closed
    (set! self.closed #t)
    (for-each
     (lambda ((pipe :- console-pipe))
       (ignore-errors (close-port pipe.input))
       (ignore-errors (close-port pipe.output)))
     [self.stdin self.stdout self.stderr])
    (when self.stream (ignore-errors (self.stream.close)))
    (when self.error-stream (ignore-errors (self.error-stream.close)))
    (for-each
     (lambda ((ready :- Completion))
       (unless (completion-ready? ready)
         (completion-error! ready (Error "console closed"))))
     [self.ready self.stdio-ready self.stderr-ready])
    (join-workers! self.workers log.debug "error joining console pump")
    (set! self.workers [])))

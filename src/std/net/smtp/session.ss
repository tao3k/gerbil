;;; -*- Gerbil -*-
;;; © gerbil contributors
;;; SMTP transport and reply framing
(import :std/error
        :std/interface
        :std/io
        :std/io/bio/buffer
        :std/net/address
        :std/os/sockopt
        :std/time/timeout
        ./interface
        ./data)
(export (struct-out session)
        session-put-socket!
        session-close!
        session-read-all
        session-read-lines
        send-command
        smtp-check-line
        smtp-expect)

(defstruct session
  ((sock   :- StreamSocket)
   (reader :- BufferedReader)
   (writer :- BufferedWriter)
   (this   :- SMTP)))

(def (session-put-socket! (self : session) (sock : StreamSocket))
  => :void
  (let ((old-reader self.reader)
        (old-writer self.writer)
        (new-reader #f)
        (new-writer #f)
        (ok? #f))
    (unwind-protect
      (begin
        (set! new-reader (open-buffered-reader (sock.reader)))
        (set! new-writer (smtp-data-writer (open-buffered-writer (sock.writer))))
        ;; Swap all transport fields and commit flag uninterruptibly so an async
        ;; interrupt cannot publish a closed socket alongside old buffers (Model 66).
        (let ()
          (declare (not interrupts-enabled))
          (set! self.sock sock)
          (set! self.reader new-reader)
          (set! self.writer new-writer)
          (set! ok? #t)))
      (if ok?
        (unwind-protect
          (when old-reader (ignore-errors (buffer-detach! old-reader)))
          (when old-writer (ignore-errors (buffer-detach! old-writer))))
        (unwind-protect
          (ignore-errors (Socket-close sock))
          (unwind-protect
            (when new-reader (ignore-errors (Closer-close new-reader)))
            (when new-writer (ignore-errors (Closer-close new-writer)))))))))

(def (session-close! (self : session))
  => :void
  ;; Close the transport socket first so aborted/unflushed writers cannot block
  ;; on I/O, then close reader/writer via Closer-close so cached 32KB buffers
  ;; always return to buffer-cache even when residual unread input exists.
  (unwind-protect
    (ignore-errors (Socket-close self.sock))
    (unwind-protect
      (ignore-errors (Closer-close self.reader))
      (ignore-errors (Closer-close self.writer))))
  #!void)

(defmethod {socket session}
  (lambda (self) self.sock)
  interface: SMTP)
(defmethod {reader session}
  (lambda (self) self.reader)
  interface: SMTP)
(defmethod {writer session}
  (lambda (self) self.writer)
  interface: SMTP)

(defmethod {close session}
  (lambda (self) (session-close! self))
  interface: Closer)

(defrule (defsocket-forward iface method proc (arg ...))
  (defmethod {method session}
    (lambda (self arg ...) (proc self.sock arg ...))
    interface: iface))

(defsocket-forward Socket domain Socket-domain ())
(defsocket-forward Socket address Socket-address ())
(defsocket-forward Socket peer-address Socket-peer-address ())
(defsocket-forward Socket getsockopt Socket-getsockopt (opt))
(defsocket-forward Socket setsockopt Socket-setsockopt (opt value))
(defsocket-forward NetworkTimeout set-input-timeout! Socket-set-input-timeout! (timeo))
(defsocket-forward NetworkTimeout set-output-timeout! Socket-set-output-timeout! (timeo))

(@implement Socket session)

;; Commands are single lines; permit one existing trailing CRLF for callers
;; of the low-level API, but reject embedded line breaks before writing.
(def (smtp-check-line (text : :string)) => :void
  (when (or (string-index text #\return)
            (string-index text #\newline)
            (string-index text #\nul))
    (raise-bad-argument smtp-check-line "SMTP command without CR, LF, or NUL" text)))

(def (send-command (self : session)
                   (cmd :~ (lambda (x) (or (string? x) (u8vector? x)))))
  => :void
  (let* ((bytes (if (string? cmd) (string->utf8 cmd) cmd))
         (len (u8vector-length bytes))
         (end (if (and (fx>= len 2)
                       (fx= (u8vector-ref bytes (fx- len 2)) 13)
                       (fx= (u8vector-ref bytes (fx- len 1)) 10))
                (fx- len 2) len)))
    (let loop ((i 0))
      (when (fx< i end)
        (let ((b (u8vector-ref bytes i)))
          (when (or (fx= b 13) (fx= b 10) (fx= b 0))
            (raise-bad-argument send-command "single SMTP command line without CR, LF, or NUL" cmd)))
        (loop (fx+ i 1))))
    (self.writer.write bytes 0 end)
    (self.writer.write-string-utf8 "\r\n")
    (self.writer.flush)))

(defmethod {send-command session}
  (lambda (self cmd) (send-command self cmd))
  interface: SMTP)

;; Read through the final status line, independently of TCP packet boundaries.
(def (session-read-lines (self : session))
  => :list
  (let loop ((code #f) (lines []) (count 0))
    (when (fx>= count 1000)
      (raise-io-error session-read-lines "Too many SMTP reply lines"))
    (let (wire (self.reader.read-line-utf8 '(#\return #\newline) #t 513))
      (when (eof-object? wire)
        (raise-io-error session-read-lines "Unexpected EOF in SMTP reply"))
      (unless (and (fx<= 5 (string-length wire) 512)
                   (string-suffix? "\r\n" wire))
        (raise-io-error session-read-lines "Unterminated or overlong SMTP reply" wire))
      (let (line (substring wire 0 (fx- (string-length wire) 2)))
        (unless (and (fx<= 3 (string-length line) 510)
                     (char<=? #\2 (string-ref line 0) #\5)
                     (char<=? #\0 (string-ref line 1) #\9)
                     (char<=? #\0 (string-ref line 2) #\9)
                     (or (fx= (string-length line) 3)
                         (memv (string-ref line 3) '(#\space #\-))))
          (raise-io-error session-read-lines "Malformed SMTP reply" line))
        (let (next-code (substring line 0 3))
          (when (and code (not (equal? code next-code)))
            (raise-io-error session-read-lines "Inconsistent SMTP reply codes" code next-code))
          (let (lines (cons line lines))
            (if (and (fx> (string-length line) 3) (char=? (string-ref line 3) #\-))
              (loop next-code lines (fx+ count 1))
              (reverse lines))))))))

(defmethod {read-lines session}
  (lambda (self) (session-read-lines self))
  interface: SMTP)

(def (session-read-all (self : session))
  => :u8vector
  (string->utf8
   (string-append (string-join (session-read-lines self) "\r\n") "\r\n")))

(defmethod {read-all session}
  (lambda (self) (session-read-all self))
  interface: SMTP)

(def (smtp-expect (reply : :list) (code : :string))
  => :list
  (unless (and (pair? reply)
               (string-prefix? code (car reply)))
    (raise-io-error smtp-expect "Unexpected SMTP response" code reply))
  reply)

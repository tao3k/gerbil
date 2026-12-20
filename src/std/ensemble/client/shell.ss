;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Interactive local terminal for a remote Exec PTY
(import :std/error
        :std/io
        :std/io/bio/cache
        :std/log
        :std/os/device
        :std/os/file
        :std/os/fcntl
        :std/os/pty
        :std/sync/channel
        :std/sync/threads
        :std/ensemble/svc/sys/exec/interface)
(export start-shell
        attach-shell
        (struct-out ShellResult))

(deflogger log name: "/ensemble/client/shell")

(defstruct shell-worker-failure
  ((worker    : :symbol)
   (exception : :t))
  final: #t)

(defclass ShellResult
  ((exit     :? ExecutionExit)
   (position :  ExecutionPosition))
  final: #t)

(def (call-with-shell-tty (path : :string)
                          (proc : :procedure))
  (using (dev (open-file-device path (fxior O_RDWR O_NOCTTY) 0 noatime: #f) : FileDevice)
    ;; Restore any nested raw mode before releasing its descriptor.
    (unwind-protect
      (let-values (((rows columns) (terminal-size dev.fd)))
        (proc dev rows columns))
      (device-close dev))))

(def (start-shell (exec    : Exec)
                  (program : :string := "/bin/sh")
                  arguments: (arguments :~ (list-of? string?) :- :list := [])
                  directory: (directory :? :string := #f)
                  term: (term :? :string := (getenv "TERM" #f))
                  tty: (path : :string := "/dev/tty")
                  on-disconnect: (policy :~ (one-of stop detach) := 'stop))
  => Execution
  (: (call-with-shell-tty path
       (lambda (_ rows columns)
         (exec.execute (ExecParams program: program arguments: arguments directory: directory
                                   terminal: #t term: term rows: rows columns: columns
                                   on-disconnect: policy))))
     Execution))

;; Ordinary input goes to the PTY in spans. Only a comma at the beginning
;; of a line switches to local command input, which may span terminal reads.
(def (copy-shell-input! (input    : Reader)
                        (output   : Writer)
                        (terminal : Writer)
                        (events   : Channel))
  => :symbol
  (let ((buffer (buffer-cache.get default-buffer-size))
        (name (make-string 32))
        (pos 0)
        (end 0))
    (def (available?)
      (when (fx= pos end)
        (set! pos 0)
        (set! end (input.read buffer)))
      (fx< pos end))

    (def (read-command)
      (let loop ((n 0) (first? #t))
        (if (not (available?))
          'eof
          (let (byte (u8vector-ref buffer pos))
            (set! pos (fx1+ pos))
            (cond
             ((and first? (fx= byte 44))
              (output.write buffer (fx1- pos) pos)
              'quoted)
             (else
              (when first? (terminal.write #u8(44)))
              (case byte
                ((10 13)
                 (terminal.write #u8(13 10))
                 (let (command (substring name 0 n))
                   (cond
                    ((member command '("detach" "q" "quit")) 'detach)
                    (else
                     (channel-put events
                       (cond
                        ((member command '("?" "help")) 'help)
                        ((equal? command "status") 'status)
                        (else 'unknown-command)))
                     (if (fx= byte 13) 'cr 'bol)))))
                ((3)
                 (terminal.write #u8(94 67 13 10))
                 'bol)
                ((8 127)
                 (when (fx> n 0) (terminal.write #u8(8 32 8)))
                 (loop (fxmax 0 (fx1- n)) #f))
                (else
                 (cond
                  ((fx= n (string-length name))
                   (terminal.write #u8(7))
                   (loop n #f))
                  (else
                   (string-set! name n (integer->char byte))
                   (when (fx<= 32 byte 126)
                     (terminal.write buffer (fx1- pos) pos))
                   (loop (fx1+ n) #f)))))))))))

    (unwind-protect!
      (let copy ((state 'bol))
        (cond
         ((not (available?)) 'eof)
         ((and (eq? state 'cr) (fx= (u8vector-ref buffer pos) 10))
          (set! pos (fx1+ pos))
          (copy 'bol))
         (else
          (let scan ((i pos) (bol? (memq state '(bol cr))))
            (cond
             ((fx= i end)
              (output.write buffer pos end)
              (set! pos end)
              (copy (if bol? 'bol 'text)))
             (else
              (let (byte (u8vector-ref buffer i))
                (cond
                 ((and bol? (fx= byte 44))
                  (when (fx< pos i) (output.write buffer pos i))
                  (set! pos (fx1+ i))
                  (let (command (read-command))
                    (case command
                      ((detach eof) command)
                      (else (copy command)))))
                 (else
                  (scan (fx1+ i) (or (fx= byte 13) (fx= byte 10))))))))))))
      (buffer-cache.put! buffer))))

(def (shell-input-thread (events   : Channel)
                         (input    : Reader)
                         (terminal : Writer)
                         (output   : Writer)
                         (escapes? : :boolean))
  (cond
   ((not escapes?)
    (io-copy! input output)
    (output.close))
   ((eq? (copy-shell-input! input output terminal events) 'detach)
    (channel-put events 'detach))
   (else (output.close))))

(def (shell-output-thread (events : Channel)
                          (input  : Reader)
                          (output : Writer))
  (io-copy! input output)
  (channel-put events 'finished))

;; Keep RPCs in the caller's registered actor. Sample local dimensions during
;; idle waits so an embedded client can keep its own process-wide SIGWINCH handler.
(def (interact (job    : Execution)
               (io     : ExecutionIO)
               (tty    : Writer)
               (dev    : FileDevice)
               (events : Channel)
               (rows   : :fixnum)
               (cols   : :fixnum))
  => :symbol
  (io.resize rows cols)
  (let loop ((rows rows) (cols cols))
    (let (event (channel-get events .25 'resize))
      (case event
        ((resize)
         (let-values (((height width) (terminal-size dev.fd)))
           (unless (and (fx= rows height) (fx= cols width))
             (io.resize height width))
           (loop height width)))
        ((help status unknown-command)
         (tty.write
          (string->utf8
           (case event
             ((help) ",help (,?)  ,status  ,detach (,q or ,quit)  ,, sends a comma\r\n")
             ((status)
              (using (info (job.status) : ExecutionInfo)
                (string-append "Execution " info.id " PID " (number->string info.pid)
                               (if info.finished " exited\r\n" " running\r\n"))))
             (else "Unknown shell command. Type ,help for commands.\r\n"))))
         (loop rows cols))
        ((finished) 'finished)
        ((detach) 'detach)
        (else
         (using (failure event : shell-worker-failure)
           (log.debug "shell IO failed" worker: failure.worker
                      exception: (exception->string failure.exception))
           (raise failure.exception)))))))

(def (shell-session (job      : Execution)
                    (dev      : FileDevice)
                    (rows     : :fixnum)
                    (cols     : :fixnum)
                    (resume   :? ExecutionPosition)
                    (escapes? : :boolean))
  => ShellResult
  (using ((io (job.attach resume: resume) : ExecutionIO)
          (terminal (InputOutputFileIO dev: dev) : InputOutputFileIO)
          (tty (Writer terminal) : Writer)
          (out (open-output-count-writer tty) : Writer)
          (start (io.start) : ExecutionPosition))
    (def events (make-channel))
    (def workers [])
    (def exit #f)
    ;; Report through the event loop. Once detached or finished, the owner
    ;; can close both directions without logging the resulting IO errors.
    (def (start-worker! name thunk)
      (let (worker (spawn-thread
                    (lambda ()
                      (try (thunk)
                           (catch (e) (channel-put events (shell-worker-failure name e)))))
                    name))
        (set! workers (cons worker workers))))
    (unwind-protect
      (let (event
            (call-with-terminal-raw-mode dev.fd
              (lambda ()
                (start-worker! 'shell-output
                  (cut shell-output-thread events (io.stdout) out))
                (start-worker! 'shell-input
                  (cut shell-input-thread events (Reader terminal) tty (io.stdin) escapes?))
                (interact job io tty dev events rows cols))))
        (if (eq? event 'detach)
          (job.detach)
          (set! exit (job.wait))))
      (unwind-protect!
        (io.close)
        (device-close dev)
        (for-each thread-join!/error workers)))
    (ShellResult exit: exit
                 position: (ExecutionPosition stdout: (+ start.stdout (get-io-count out))))))

(def (attach-shell (job : Execution)
                   tty: (path : :string := "/dev/tty")
                   resume: (resume :? ExecutionPosition := #f)
                   escapes: (escapes? : :boolean := #t))
  => ShellResult
  (using (info (job.status) : ExecutionInfo)
    (unless info.terminal
      (raise-contract-violation attach-shell "execution requires a terminal" info.id)))
  (: (call-with-shell-tty path
       (lambda (dev rows cols)
         (shell-session job dev rows cols resume escapes?)))
     ShellResult))

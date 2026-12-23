;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Drive a local PTY through the shell frontend and a separate Server PTY.
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/actor
          :std/error
          :std/io
          :std/os/device
          :std/os/fcntl
          :std/os/file
          :std/os/pty
          :std/sync/threads
          :std/test
          :std/time/timeout
          :std/ensemble/svc/sys/exec
          (only-in "../svc/sys/exec-test" with-exec-server)
          ./shell)
  (export shell-test)

  ;; Consume through the marker, leaving any subsequent prompt in the PTY.
  (def (expect (dev : FileDevice) (marker : :string))
    (let ((deadline (timeout->deadline 8))
          (byte (make-u8vector 1)))
      (let loop ((seen ""))
        (when (>= (##current-time-point) (__abs-timeout deadline))
          (error "timed out waiting for terminal output" marker seen))
        (let (n (device-read dev byte 0 1))
          (cond
           ((fxnegative? n) (device-wait-input! dev deadline) (loop seen))
           ((fxzero? n) (error "unexpected terminal EOF" marker))
           (else
            (let (seen (string-append seen (string (integer->char (u8vector-ref byte 0)))))
              (unless (string-suffix? marker seen)
                (loop (if (fx> (string-length seen) 1024) (substring seen 512) seen))))))))))

  (def (check-cooked (master : FileDevice) (slave : FileDevice))
    ;; ICRNL and canonical input are restored on the local slave.
    (check (device-write master #u8(13) 0 1) => 1)
    (expect slave "\n"))

  (def (exercise-shell (exec : Exec) (master : FileDevice) (slave : FileDevice))
    (let ((path (string-append "/dev/fd/" (number->string slave.fd)))
          (shell (if (file-exists? "/bin/bash") "/bin/bash --noprofile --norc" "/bin/sh")))
      (fcntl-setfl! slave.fd O_NONBLOCK)
      (using ((job (start-shell exec tty: path term: "xterm"
                     arguments: ["-c" (string-append "printf 'READY\\n'; exec " shell " -i")])
                   : Execution)
              (info (job.status) : ExecutionInfo)
              (keyboard (Writer (OutputFileIO dev: master)) : Writer))
        (def worker #f)
        (def (type text) (keyboard.write (string->utf8 text)))
        (def (attach resume escapes?)
          (set! worker
            (spawn/name 'shell-test-client
              (lambda ()
                (register-actor!)
                (attach-shell job tty: path resume: resume escapes: escapes?)))))
        (unwind-protect!
          (begin
            (check info.program => "/bin/sh")
            (attach #f #t)
            (expect master "READY\r\n")
            (type "PS1='PROMPT>'; printf 'env=%s/%s\\n' \"$TERM\" \"$SHELL_CHECK\"; stty size\r")
            (expect master "env=dumb/config\r\n")
            (expect master "25 90\r\n")
            (expect master "PROMPT>")
            (type "sh -c 'echo INT-READY; exec sleep 60'\r")
            (expect master "\r\nINT-READY\r\n")
            (keyboard.write #u8(3))
            (expect master "PROMPT>")
            (type "printf 'status=%s\\n' \"$?\"\r")
            (expect master "status=130\r\n")
            (expect master "PROMPT>")
            ;; Block in sh's builtin read rather than exec'ing sleep after printing
            ;; STOP-READY: on Darwin, XNU can drop SIGTSTP arriving during execve().
            (type "sh -c 'echo STOP-READY; read _'\r")
            (expect master "\r\nSTOP-READY\r\n")
            (keyboard.write #u8(26))
            (expect master "PROMPT>")
            (type "fg\r")
            (expect master "read _")
            (keyboard.write #u8(3))
            (expect master "PROMPT>")
            (type "echo QUOTE-READY; read x; printf 'quoted=%s\\n' \"$x\"\r")
            (expect master "\r\nQUOTE-READY\r\n")
            ;; All commands run locally while the same remote read is pending.
            (type ",?\r\n")
            (expect master ",, sends a comma\r\n")
            (type ",statx")
            (expect master ",statx")
            (keyboard.write #u8(127))
            (type "us\n")
            (expect master (string-append "Execution " info.id " PID "
                                          (number->string info.pid) " running\r\n"))
            (type ",typo\r")
            (expect master "Type ,help for commands.\r\n")
            (type ",q")
            (keyboard.write #u8(3))
            (type ",,ok,still-remote\r")
            (expect master "quoted=,ok,still-remote\r\n")
            (expect master "PROMPT>")
            (type ",detach\r")
            (using (detached (thread-join!/error worker 8) : ShellResult)
              (check detached.exit => #f)
              (check-cooked master slave)
              (attach detached.position #f))
            ;; Commands before this handshake must also work if typed just as
            ;; raw mode is being entered. Wait for remote output before resizing.
            (type "printf 'pid=%s\\n' \"$$\"\r")
            (expect master (string-append "pid=" (number->string info.pid) "\r\n"))
            (expect master "PROMPT>")
            (terminal-resize! master.fd 40 100)
            (type "while [ \"$(stty size)\" != '40 100' ]; do sleep .1; done; stty size\r")
            (expect master "\r\n40 100\r\n")
            (expect master "PROMPT>")
            (type "echo LITERAL-READY; read x; printf 'literal=%s\\n' \"$x\"\r")
            (expect master "\r\nLITERAL-READY\r\n")
            (type ",detach\r")
            (expect master "literal=,detach\r\n")
            (type "exit 23\r")
            (using (result (thread-join!/error worker 8) : ShellResult)
              (check result.exit.code => 23))
            (check-cooked master slave))
          (job.stop)
          (when worker (ignore-errors (thread-join!/error worker 8)))))))

  (def (exercise-failure (exec : Exec) (master : FileDevice) (slave : FileDevice))
    (let (path (string-append "/dev/fd/" (number->string slave.fd)))
      (fcntl-setfl! slave.fd O_NONBLOCK)
      (using (job (start-shell exec "/bin/sh" tty: path
                    arguments: ["-c" "printf 'ACTIVE\\n'; exec sleep 60"])
                  : Execution)
        (let (worker (spawn/name 'shell-failure-client
                       (lambda ()
                         (register-actor!)
                         (with-catch identity (cut attach-shell job tty: path)))))
          (unwind-protect!
            (begin
              (expect master "ACTIVE\r\n")
              ;; Release the streams from a second actor during raw-mode IO.
              (job.detach)
              (check (thread-join!/error worker 5) ? exception?)
              (check-cooked master slave))
            (job.stop)
            (job.wait timeout: 5)
            (thread-join!/error worker 5))))
      (using ((job (start-shell exec "/bin/sh" tty: path
                     arguments: ["-c" "printf 'FINAL\\n'; exit 17"])
                   : Execution)
              (exit (job.wait timeout: 5) : ExecutionExit)
              (replay (attach-shell job tty: path) : ShellResult))
        (check exit.code => 17)
        (check replay.exit.code => 17)
        (expect master "FINAL\r\n")
        (check-cooked master slave))))

  (def (call-with-local-pty exec proc)
    (let-values (((master slave) (open-pty rows: 25 columns: 90)))
      (unwind-protect!
        (proc exec master slave)
        (device-close master)
        (device-close slave))))

  (def shell-test
    (test-suite "Interactive Ensemble shell"
      (test-case "local terminal restoration on stream loss and replay after process exit"
        (call-with-temporary-directory "shell-failure-"
          (lambda (root)
            (with-exec-server root
              (lambda (exec) (call-with-local-pty exec exercise-failure))))))
      (test-case "remote PTY job control, resize, detach, resume, and local terminal restoration"
        (call-with-temporary-directory "shell-service-"
          (lambda (root)
            (with-exec-server root
              (lambda (exec) (call-with-local-pty exec exercise-shell))
              (ExecConfig environment: ["TERM=dumb" "SHELL_CHECK=config"] grace: .1))))))))
 (else (export)))

;;; -*- Gerbil -*-
;;; © vyzo
;;; OS advisory file locking
(import :std/error
        :std/ffi
        :std/time/timeout
        ./device
        ./error
        ./fcntl
        (only-in ./file FileDevice O_RDONLY O_WRONLY __open))
(export flock flock/block
        open-input-file/lock
        open-output-file/lock
        open-file/lock
        LOCK_SH LOCK_EX LOCK_UN)

(def (flock (dev : OSDevice) (op : :fixnum))
  => (Maybe :fixnum)
  (let ((res (do-check-device-open flock dev
               (flock-fd dev.fd op))))
    (and res (:- res :fixnum))))

;; Poll cooperatively instead of blocking an OS thread.
(def (flock/block (dev   : OSDevice)
                  (op    : :fixnum)
                  (timeo : :t := !NoTimeout))
  => :void
  ;; Recheck the device on every attempt: it can be closed during a sleep.
  (flock-poll (lambda () (flock dev op)) op timeo dev))

(def (flock-fd (fd : :fixnum) (op : :fixnum))
  => (Maybe :fixnum)
  (let (result
        (do-syscall (__flock-syscall fd (fxior op LOCK_NB))
                    EAGAIN EWOULDBLOCK))
    (if (fxnegative? result) #f result)))

(def (flock-fd/block (fd     : :fixnum)
                     (op     : :fixnum)
                     (timeo  : :t)
                     (target : :t))
  => :void
  (flock-poll (lambda () (flock-fd fd op)) op timeo target))

(def (flock-poll (try-lock : :procedure)
                 (op       : :fixnum)
                 (timeo    : :t)
                 (target   : :t))
  => :void
  (let (deadline (timeout->abs-timeout timeo #f))
    (let loop ((backoff 0.001))
      (unless (try-lock)
        (let (now (##current-time-point))
          (when (and deadline (>= now deadline))
            (raise-timeout flock/block
              "deadline for flock operation exceeded"
              target op))
          (let ((delay (* backoff (+ 0.5 (random-real)))))
            (thread-sleep!
             (if deadline
               (min delay (max 0.0 (- deadline now)))
               delay)))
          (loop (min 0.05 (* backoff 2.0))))))))

(def (open-input-file/lock (path  : :string)
                           (timeo : :t := !NoTimeout)
                           op:    (op    : :fixnum := LOCK_SH)
                           flags: (flags : :fixnum := O_RDONLY))
  => FileDevice
  (open-file/lock path op timeo
                  direction: DIRECTION-IN
                  flags: flags
                  mode: 0))

(def (open-output-file/lock (path  : :string)
                            (timeo : :t := !NoTimeout)
                            op:    (op    : :fixnum := LOCK_EX)
                            flags: (flags : :fixnum := (fxior O_WRONLY O_CREAT))
                            mode:  (mode  : :fixnum := #o600))
  => FileDevice
  (open-file/lock path op timeo
                  direction: DIRECTION-OUT
                  flags: flags
                  mode: mode))

(def (open-file/lock (path  : :string)
                     (op    : :fixnum)
                     (timeo : :t := !NoTimeout)
                     direction: (direction : :fixnum)
                     flags:     (flags     : :fixnum)
                     mode:      (mode      : :fixnum))
  => FileDevice
  (let ((fd (open/lock path op timeo flags: flags mode: mode)))
    (:- (__make-os-device-from-fd 'file-lock fd direction
                                  (lambda (raw fd dir) (FileDevice raw fd dir path)))
        FileDevice)))

(def (open/lock (path  : :string)
                (op    : :fixnum)
                (timeo : :t := !NoTimeout)
                flags: (flags : :fixnum)
                mode:  (mode  : :fixnum))
  => :fixnum
  (when (string-index path #\nul)
    (raise-bad-argument open/lock "path without embedded NUL byte" path))
  (let* ((open-flags (fxand (fxior flags O_NONBLOCK O_CLOEXEC) (fxnot O_TRUNC)))
         ;; Opening must not modify existing contents before we own the lock.
         (fd (do-syscall
              (__open (string->c-string path) open-flags mode))))
    (with-error (__close-fd fd)
      (when (fx= O_NONBLOCK 0)
        (fcntl-setfl! fd O_NONBLOCK))
      (when (fx= O_CLOEXEC 0)
        (fcntl-setfd! fd FD_CLOEXEC))
      (flock-fd/block fd op timeo fd)
      (unless (fxzero? (fxand flags O_TRUNC))
        (do-syscall (__ftruncate-zero fd)))
      fd)))

(C-ffi-macrology)
(C-include "<errno.h>"
           "<fcntl.h>"
           "<sys/file.h>"
           "<unistd.h>")

(def-C-syscall (__flock-syscall (fd :- :fixnum) (op :- :fixnum))
  "flock(___arg1, ___arg2)")

(def-C-syscall (__ftruncate-zero (fd :- :fixnum))
  "ftruncate(___arg1, 0)")

(def-C-const*
  LOCK_SH
  LOCK_EX
  LOCK_UN
  LOCK_NB)

;;; -*- Gerbil -*-
;;; © vyzo
;;; OS pipe devices
(import :std/error
        :std/ffi
        ./device
        ./error
        ./fcntl
        ./file)
(export pipe)

(def (pipe (direction : :symbol := 'inout)
           (closeonexec : :boolean := #t))
  => :values
  (unless (memq direction '(in out inout none))
    (raise-bad-argument pipe "direction: in, out, inout, or none" direction))
  (let* ((fds (make-pipe_fds))
         (_ (cond-expand
              (linux
               (do-syscall (__pipe-syscall fds (if closeonexec O_CLOEXEC 0))))
              (else
               (do-syscall (__pipe-syscall fds)))))
         (ifd (pipe_fds-ref fds 0))
         (ofd (pipe_fds-ref fds 1))
         (iraw #f)
         (oraw #f)
         (idev #f)
         (odev #f)
         (committed? #f))
    (def (open-raw-in!)
      (declare (not interrupts-enabled))
      (set! iraw (__open-raw-device 'pipe ifd DIRECTION-IN)))
    (def (open-raw-out!)
      (declare (not interrupts-enabled))
      (set! oraw (__open-raw-device 'pipe ofd DIRECTION-OUT)))
    (def (wrap-in!)
      (let ((dev (FileDevice iraw ifd DIRECTION-IN "pipe")))
        (declare (not interrupts-enabled))
        (set! idev dev)
        (set! iraw #f)))
    (def (wrap-out!)
      (let ((dev (FileDevice oraw ofd DIRECTION-OUT "pipe")))
        (declare (not interrupts-enabled))
        (set! odev dev)
        (set! oraw #f)))
    ;; Close via device-close or close-port whenever a Gambit raw-device port
    ;; owns the fd so GC finalization can never double-close a reused fd (Model 56).
    (unwind-protect
      (begin
        (cond-expand
          ((not linux)
           ;; TODO: Use creation-time CLOEXEC where available; this fallback
           ;; can leak descriptors across concurrent fork/exec on SMP runtimes.
           (when closeonexec
             (fcntl-setfd! ifd FD_CLOEXEC)
             (fcntl-setfd! ofd FD_CLOEXEC))))
        (begin0
          (case direction
            ((in)
             (fcntl-setfl! ifd O_NONBLOCK)
             (open-raw-in!)
             (wrap-in!)
             (values idev ofd))
            ((out)
             (fcntl-setfl! ofd O_NONBLOCK)
             (open-raw-out!)
             (wrap-out!)
             (values ifd odev))
            ((inout)
             (fcntl-setfl! ifd O_NONBLOCK)
             (fcntl-setfl! ofd O_NONBLOCK)
             (open-raw-in!)
             (wrap-in!)
             (open-raw-out!)
             (wrap-out!)
             (values idev odev))
            (else
             (values ifd ofd)))
          (set! committed? #t)))
      (unless committed?
        (ignore-errors
         (cond
          (idev (device-close idev))
          (iraw (close-port iraw))
          (else (__close-fd ifd))))
        (ignore-errors
         (cond
          (odev (device-close odev))
          (oraw (close-port oraw))
          (else (__close-fd ofd))))))))

(C-ffi-macrology)
(C-include "<errno.h>"
           "<fcntl.h>"
           "<unistd.h>")
(C-declare "struct pipe_fds { int fd[2]; };")

(def-C-struct pipe_fds)

(def-C (pipe_fds-ref (fds : pipe_fds) (index : :fixnum))
  => :fixnum
  "((___arg2 >= 0 && ___arg2 < 2) ? ___arg1->fd[___arg2] : -1)")

(cond-expand
  (linux
   ;; Set CLOEXEC on both ends atomically with descriptor creation.
   (def-C-syscall (__pipe-syscall (fds :- pipe_fds) (flags :- :fixnum))
     "pipe2(___arg1->fd, ___arg2)"))
  (else
   (def-C-syscall (__pipe-syscall (fds :- pipe_fds))
     "pipe(___arg1->fd)")))

;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; OS errors
(import :std/ffi
        :std/error)
(export #t)

(deferror-class OSError (errno) os-error?)

(defrule (raise-os-error where errno irritants ...)
  (abort!
   (let* ((errno errno)
          (errno (if (fx< errno 0) (fx- errno) errno))
          (err (OSError (strerror errno)
                        where: (exception-context where)
                        irritants: [primitive: 'where irritants ...])))
     (set! (OSError-errno err) errno)
     (raise err))))

(defsyntax-case check-os-error ()
  ((_ (prim arg ...) errno: get-errno)
   (with-syntax (((val ...) (gentemps #'(arg ...))))
     #'(let ((val arg) ...)
         (let (r (prim val ...))
           (if (not (fxnegative? r)) r
               (raise-os-error prim (get-errno r) args: [val ...]))))))
  ((_ expr)
   #'(check-os-error expr errno: ##fx-)))

(defsyntax-case do-try-syscall ()
  ((_ (prim arg ...)
      errno: get-errno
      result: result
      error: error?
      eqv: eqv
      raise: raise-error
      ERRNO ...)
   (with-identifier (r '$r)
     (with-syntax (((val ...) (gentemps #'(arg ...))))
       #'(let ((val arg) ...)
           (let loop ()
             (let (r (prim val ...))
               (if (not (error? r)) r
                   (let (errno (get-errno r))
                     (cond
                      ((eqv errno EINTR)
                       (loop))
                      ((or (eqv errno ERRNO) ...)
                       (result r))
                      (else
                       (raise-error prim errno args: [val ...])))))))))))
  ((_ expr errno: get-errno result: result error: error? eqv: eqv ERRNO ...)
   #'(do-try-syscall expr errno: get-errno result: result error: error? eqv: eqv
       raise: raise-os-error ERRNO ...))
  )

;; A source-specific raiser shares argument evaluation, EINTR and pending rules.
(defrules do-syscall ()
  ((_ expr raise: raise-error ERRNO ...)
   (: (do-try-syscall expr
        errno: fx-
        result: (lambda (r) r)
        error: fxnegative?
        eqv: fx=
        raise: raise-error
        ERRNO ...)
      :fixnum))
  ((_ expr ERRNO ...)
   (do-syscall expr raise: raise-os-error ERRNO ...)))

(defrule (do-syscall64 expr ERRNO ...)
  (: (do-try-syscall expr
       errno: -
       result: (lambda (r) r)
       error: negative?
       eqv: =
       ERRNO ...)
     :integer))

(defrule (with-error cleanup body rest ...)
  (let ((committed? #f))
    (unwind-protect
      (begin0 (begin body rest ...)
        (set! committed? #t))
      (unless committed?
        cleanup))))

(defrules errno-case (else)
  ((_ r ((errcase ...) expr ...) ... (else rest ...))
   (let (errno (fx- r))
     (cond
      ((or (fx= errno errcase) ...)
       expr ...)
      ...
      (else rest ...)))))

(C-ffi-macrology)
(C-include "<errno.h>"
           "<stdio.h>"
           "<string.h>")

(C-declare #<<END-C
static __thread char ffi_strerror_buf[256];

static char *ffi_strerror(int errnum)
{
#if defined(__GLIBC__) && !((_POSIX_C_SOURCE >= 200112L) && !_GNU_SOURCE)
  char *msg = strerror_r(errnum, ffi_strerror_buf, sizeof(ffi_strerror_buf));
  if (msg) {
    return msg;
  }
#else
  if (strerror_r(errnum, ffi_strerror_buf, sizeof(ffi_strerror_buf)) == 0) {
    ffi_strerror_buf[sizeof(ffi_strerror_buf) - 1] = 0;
    return ffi_strerror_buf;
  }
#endif
  snprintf(ffi_strerror_buf, sizeof(ffi_strerror_buf), "Unknown error %d", errnum);
  return ffi_strerror_buf;
}
END-C
)

(def-C (__errno)
  => :fixnum
  "errno")

(def-C-lambda (strerror (errno : int))
  => char-string
  "ffi_strerror")

(def-C-const*
  E2BIG
  EACCES
  EAGAIN
  EBADF
  EBUSY
  ECHILD
  ECONNABORTED
  ECONNREFUSED
  ECONNRESET
  EHOSTUNREACH
  ENETUNREACH
  ENETDOWN
  ETIMEDOUT
  EDOM
  EEXIST
  EFAULT
  EFBIG
  EINPROGRESS
  EINTR
  EINVAL
  EIO
  EISDIR
  EMFILE
  EMLINK
  ENFILE
  ENODEV
  ENOENT
  ENOEXEC
  ENOMEM
  ENOSPC
  ENOTBLK
  ENOTDIR
  ENOTTY
  ENXIO
  EPERM
  EPIPE
  ERANGE
  EROFS
  ESPIPE
  ESRCH
  ETXTBSY
  EWOULDBLOCK
  EXDEV)

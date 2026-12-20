;;; -*- Gerbil -*-
;;; © vyzo
;;; OS File Devices
(import :std/error
        :std/ffi
        ./error
        ./device
        ./fcntl)
(export #t)

(defstruct (FileDevice OSDevice)
  ((path :- :string))
  print: (path))

(def (open-file-device (path  : :string)
                       (flags : :fixnum)
                       (mode  : :fixnum)
                       noatime: (noatime? : :boolean := #t))
  => FileDevice
  (let* ((flags
          (cond-expand
            (linux (fxior flags O_NONBLOCK O_CLOEXEC (if noatime? O_NOATIME 0)))
            (else flags)))
         (fd (do-syscall (__open (string->c-string path) flags mode)))
         (_
          (cond-expand
            ((not linux)
             (with-error (__close-fd fd)
               (fcntl-setfl! fd O_NONBLOCK)
               (fcntl-setfd! fd FD_CLOEXEC)))
            (else (void))))
         (dir (file-raw-device-direction flags))
         (raw
          (with-error (__close-fd fd)
            (__open-raw-device 'file fd dir))))
    (FileDevice raw fd dir path)))

(def (file-device-seek (dev : FileDevice) (pos : :integer) (whence : :fixnum))
  => :integer
  (do-check-device-open file-device-seek dev
    (: (do-syscall64 (__lseek dev.fd pos whence))
       :integer)))

(def (file-device-sync (dev : FileDevice))
  => :fixnum
  (do-check-device-open file-device-sync dev
    (do-syscall (__fsync dev.fd))))

;; Process-wide directory changes, unlike Gambit's thread-local current-directory.
(def (chdir (path : :string))
  => :fixnum
  (do-syscall (__chdir-syscall path)))

(def (fchdir (fd : :fixnum))
  => :fixnum
  (do-syscall (__fchdir-syscall fd)))

(def (file-accessible? (path : :string)
                       (mode : :fixnum))
  => :boolean
  (fxzero? (__access-syscall path mode)))

(def (file-raw-device-direction (flags : :fixnum))
  => :fixnum
  (let (dir (fxand flags #b11))
    (cond
     ((fx= dir O_RDWR)
      DIRECTION-INOUT)
     ((fx= dir O_RDONLY)
      DIRECTION-IN)
     ((fx= dir O_WRONLY)
      DIRECTION-OUT)
     (else
      (raise-bad-argument file-raw-device-direction "direction control flags" flags)))))

(C-ffi-macrology)
(C-include "<sys/types.h>"
           "<unistd.h>"
           "<fcntl.h>"
           "<errno.h>")

(cond-expand
  (linux
   (C-include "<linux/stat.h>" "<sys/syscall.h>")
   (C-declare #<<END-C
static int gerbil_same_mount(const char *first, const char *second)
{
#if defined(SYS_statx) && defined(STATX_MNT_ID)
  struct statx a, b;
  if (syscall(SYS_statx, AT_FDCWD, first, AT_SYMLINK_NOFOLLOW, STATX_MNT_ID, &a) < 0 ||
      syscall(SYS_statx, AT_FDCWD, second, AT_SYMLINK_NOFOLLOW, STATX_MNT_ID, &b) < 0)
    return -errno;
  if ((a.stx_mask & b.stx_mask & STATX_MNT_ID) != 0)
    return a.stx_mnt_id == b.stx_mnt_id;
#endif
  return -ENOTSUP;
}
END-C
   ))
  ((or darwin freebsd openbsd netbsd)
   (C-include "<sys/param.h>" "<sys/mount.h>" "<string.h>")
   (C-declare #<<END-C
#ifdef __NetBSD__
#include <sys/statvfs.h>
#define gerbil_statfs statvfs
#else
#define gerbil_statfs statfs
#endif
static int gerbil_same_mount(const char *first, const char *second)
{
  struct gerbil_statfs a, b;
  if (gerbil_statfs(first, &a) < 0 || gerbil_statfs(second, &b) < 0)
    return -errno;
  return strcmp(a.f_mntonname, b.f_mntonname) == 0;
}
END-C
   ))
  (else
   (C-declare "static int gerbil_same_mount(const char *a, const char *b) { return -ENOTSUP; }")))

(def-C-lambda same-mount-syscall (nonnull-UTF-8-string nonnull-UTF-8-string) int "gerbil_same_mount")

;; Compare mount instances, including bind mounts on the same device.
;; Callers traversing physical directories should skip symbolic links.
(def (same-file-mount? (first : :string) (second : :string))
  => :boolean
  (not (fxzero? (do-syscall (same-mount-syscall first second)))))

(def-C-const*
  O_RDONLY
  O_WRONLY
  O_RDWR
  F_OK
  R_OK
  W_OK
  X_OK
  SEEK_SET
  SEEK_CUR
  SEEK_END)

(cond-expand
  (linux
   (def-C-const*
     SEEK_DATA
     SEEK_HOLE)))

(def-C-syscall (__open (path  :- :u8vector)
                       (flags :- :fixnum)
                       (mode  :- :fixnum))
  "open(___arg1, ___arg2, ___arg3)")

(def-C-lambda (__lseek (fd     : int)
                  (offset : int64)
                  (whence : int))
  => int64
  "___result = ({off_t _r = lseek(___arg1, ___arg2, ___arg3); (_r<0) ? (-errno) : _r;});")

(def-C-syscall (__fsync (fd :- :fixnum))
  "fsync(___arg1)")

(def-C-lambda (__chdir-syscall (path : nonnull-UTF-8-string))
  => int
  "___result = chdir(___arg1) < 0 ? -errno : 0;")

(def-C-syscall (__fchdir-syscall (fd :- :fixnum))
  "fchdir(___arg1)")

(def-C-lambda (__access-syscall (path : nonnull-UTF-8-string)
                              (mode : int))
  => int
  "___result = access(___arg1, ___arg2) < 0 ? -errno : 0;")

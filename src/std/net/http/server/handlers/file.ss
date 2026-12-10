;;; -*- Gerbil -*-
;;; © vyzo
;;; file handlers
(import :std/error
        :std/interface
        :std/io
        :std/io/bio/cache
        :std/net/mime/file
        :std/os/error
        :std/sync/atomic
        ../interface
        ../status
        ./empty)
(export new-file-handler
        new-caching-file-handler
        http-resolve-realpath)

(def cache-threshold 32768)

;; Direct POSIX stat(2) probe preserving nanosecond mtime (st_mtimespec/st_mtim)
;; plus (is_reg, size, ino, dev) in a single syscall without allocating Gambit
;; `file-info` / `time` structures or truncating mtime to 1-second granularity.
(cond-expand
  (,(compilation-target? C)
   (import :std/ffi)
   (C-ffi-macrology)
   (C-include "<errno.h>" "<stdint.h>" "<string.h>" "<sys/stat.h>")
   (C-declare
    #<<END-C
static int ffi_http_file_stat(const char *path, ___SCMOBJ out_s64) {
  struct stat st;
  if (stat(path, &st) != 0) {
    int err = errno;
    if (err == ENOENT || err == ENOTDIR) {
      return 1;
    }
    return -err;
  }
  int64_t fields[6];
  fields[0] = S_ISREG(st.st_mode) ? 1 : 0;
  fields[1] = (int64_t)st.st_size;
  fields[2] = (int64_t)st.st_ino;
  fields[3] = (int64_t)st.st_dev;
#if defined(__APPLE__) || defined(__FreeBSD__) || defined(__OpenBSD__) || defined(__NetBSD__) || defined(__DragonFly__)
  fields[4] = (int64_t)st.st_mtimespec.tv_sec;
  fields[5] = (int64_t)st.st_mtimespec.tv_nsec;
#elif defined(__linux__) || (defined(_POSIX_C_SOURCE) && _POSIX_C_SOURCE >= 200809L)
  fields[4] = (int64_t)st.st_mtim.tv_sec;
  fields[5] = (int64_t)st.st_mtim.tv_nsec;
#else
  fields[4] = (int64_t)st.st_mtime;
  fields[5] = -1;
#endif
  memcpy(___BODY_AS(out_s64, ___tS64VECTOR), fields, sizeof(fields));
  return 0;
}

static int ffi_http_realpath(const char *path, ___SCMOBJ out) {
  char *resolved = realpath(path, NULL);
  if (!resolved) {
    int err = errno;
    if (err == ENOENT || err == ENOTDIR) {
      return 0;
    }
    return -1;
  }
  size_t len = strlen(resolved);
  size_t cap = (size_t)U8_LEN(out);
  if (len <= cap) {
    memcpy(U8_DATA(out), resolved, len);
  }
  free(resolved);
  return (int)len;
}
END-C
   )
   (def-C-lambda (__ffi-http-file-stat (path : UTF-8-string) (out : scheme-object))
     => int
     "ffi_http_file_stat")
   (def-C-lambda (__ffi-http-realpath (path : UTF-8-string) (out : scheme-object))
     => int
     "ffi_http_realpath"))
  (else
   (syntax-error "unsupported target")))

;; Resolve all symlinks (intermediate and final) via POSIX realpath(3).
;; Returns: canonical UTF-8 path string, #f on ENOENT/ENOTDIR, or 'error on EACCES/ELOOP/NUL.
(def (http-resolve-realpath (path : :string))
  (if (string-index path #\nul)
    'error
    (let* ((buf (make-u8vector 4096))
           (rc (__ffi-http-realpath path buf)))
      (cond
       ((fx= rc 0) #f)
       ((fx< rc 0) 'error)
       ((fx<= rc 4096) (utf8->string buf 0 rc))
       (else
        (let* ((buf2 (make-u8vector rc))
               (rc2 (__ffi-http-realpath path buf2)))
          (cond
           ((fx= rc2 0) #f)
           ((or (fx< rc2 0) (fx> rc2 rc)) 'error)
           (else (utf8->string buf2 0 rc2)))))))))

;; Immutable cached file snapshot published atomically on `caching-file-handler.entry`.
;; Pairing bytes with full filesystem identity (mtime-sec, mtime-nsec, size, ino, dev)
;; and read-ts inside one immutable struct eliminates split-field tearing, 1-second
;; racily-clean staleness, and mutex contention on cache hits (Model 31).
(defstruct %FileCacheEntry
  ((bytes      :- :u8vector)
   (mtime-sec  :- :integer)
   (mtime-nsec :- :integer)
   (size       :- :fixnum)
   (ino        :- :integer)
   (dev        :- :integer)
   (read-ts    :- :flonum))
  final: #t)

(defstruct file-handler
  ((path :- :string)))

(defstruct (caching-file-handler file-handler)
  ((entry :- :t)))

(def (new-file-handler (path : :string))
  => RequestHandler
  (RequestHandler
   (make-file-handler path)))

(def (new-caching-file-handler (path : :string))
  => RequestHandler
  (RequestHandler
   (make-caching-file-handler path #f)))

;; Monotonic CoW publish: only install `cand` if the slot is empty or holds an
;; older snapshot (lexicographically smaller (mtime-sec, mtime-nsec), or equal
;; mtime with earlier read-ts). Prevents a slow miss reader from overwriting a
;; fresher concurrent snapshot.
(def (%file-cache-publish! (self :- caching-file-handler)
                           (cand :- %FileCacheEntry))
  => :void
  (let ((c-sec  cand.mtime-sec)
        (c-nsec cand.mtime-nsec)
        (c-ts   cand.read-ts))
    (let loop ((cur (struct-atomic-ref caching-file-handler self entry acquire)))
      (when (or (not cur)
                (using (e cur :- %FileCacheEntry)
                  (let ((e-sec  e.mtime-sec)
                        (e-nsec e.mtime-nsec))
                    (or (< e-sec c-sec)
                        (and (= e-sec c-sec)
                             (or (< e-nsec c-nsec)
                                 (and (= e-nsec c-nsec)
                                      (fl< e.read-ts c-ts))))))))
        (let ((prev (struct-atomic-cas! caching-file-handler self entry cur cand acquire-release)))
          (unless (eq? prev cur)
            (loop prev))))))
  (void))

;; Timestamp-bounded CAS invalidation: clears any cached entry read at or before
;; `obs-ts` without clobbering a fresher snapshot published after a concurrent
;; file recreation.
(def (%file-cache-invalidate! (self :- caching-file-handler)
                              (obs-ts :- :flonum))
  => :void
  (let loop ((cur (struct-atomic-ref caching-file-handler self entry acquire)))
    (when (and cur
               (using (c cur :- %FileCacheEntry)
                 (fl<= c.read-ts obs-ts)))
      (let ((prev (struct-atomic-cas! caching-file-handler self entry cur #f acquire-release)))
        (unless (eq? prev cur)
          (loop prev)))))
  (void))

;; Returns populated 6-element s64vector `#(is-reg size ino dev mtime-sec mtime-nsec)`,
;; or `#f` when ENOENT / ENOTDIR. Raises OSError for other stat failures.
(def (try-file-stat (path : :string))
  (let* ((resolved
          (if (and (fx> (string-length path) 0)
                   (char=? (string-ref path 0) #\/))
            path
            (path-expand path)))
         (st (make-s64vector 6 0))
         (rc (__ffi-http-file-stat resolved st)))
    (cond
     ((fx= rc 0) st)
     ((fx= rc 1) #f)
     (else
      (raise-os-error try-file-stat rc path)))))

(def (content-type (path : :string))
  => :pair
  (cons "Content-Type" (mime-file-type path)))

(def +enotdir-message+ (strerror ENOTDIR))

(def (file-not-found-error? e)
  (or (no-such-file-or-directory-exception? e)
      (and (OSError? e)
           (let ((errno (OSError-errno e)))
             (or (eqv? errno ENOENT)
                 (eqv? errno ENOTDIR))))
      (and (os-exception? e)
           (let ((code (os-exception-code e)))
             (and (fixnum? code)
                  (equal? (err-code->string code) +enotdir-message+))))))

(def (stream-file! (path : :string) (req : Request) (res : ResponseHandler))
  => :void
  (let ((reader
         (with-catch
          (lambda (e) (if (file-not-found-error? e) #f (raise e)))
          (lambda () (open-file-reader path)))))
    (if reader
      (using (reader reader : Reader)
        (unwind-protect
          (using (writer (res.begin! OK [(content-type path)]) : Writer)
            (unwind-protect
              (let (buffer (buffer-cache.get default-buffer-size))
                (unwind-protect
                  (io-copy! reader writer buffer)
                  (buffer-cache.put! buffer)))
              (ignore-errors (writer.close))))
          (ignore-errors (reader.close))))
      (using (handler Not-Found-handler : RequestHandler)
        (handler.handle-request! req res))))
  #!void)

(def (try-read-file-u8vector (path : :string))
  (with-catch
   (lambda (e) (if (file-not-found-error? e) #f (raise e)))
   (lambda () (read-file-u8vector path))))

;; TODO handle ranges
(implement RequestHandler
  (file-handler
   (handle-request!
    (lambda (self req res)
      (let (st (try-file-stat self.path))
        (if st
          (let ((is-reg (s64vector-ref st 0))
                (size   (s64vector-ref st 1)))
            (cond
             ((not (= is-reg 1))
              (using (handler Forbidden-handler : RequestHandler)
                (handler.handle-request! req res)))
             ((> size cache-threshold)
              (stream-file! self.path req res))
             (else
              (let (content (try-read-file-u8vector self.path))
                (if content
                  (res.write! OK [(content-type self.path)] (:- content :u8vector))
                  (using (handler Not-Found-handler : RequestHandler)
                    (handler.handle-request! req res)))))))
          (using (handler Not-Found-handler : RequestHandler)
            (handler.handle-request! req res)))))))
  (caching-file-handler
   (handle-request!
    (lambda (self req res)
      (let (st (try-file-stat self.path))
        (if st
          (let ((is-reg     (s64vector-ref st 0))
                (size       (s64vector-ref st 1))
                (ino        (s64vector-ref st 2))
                (dev        (s64vector-ref st 3))
                (mtime-sec  (s64vector-ref st 4))
                (mtime-nsec (s64vector-ref st 5)))
            (cond
             ((not (= is-reg 1))
              (%file-cache-invalidate! self (##current-time-point))
              (using (handler Forbidden-handler : RequestHandler)
                (handler.handle-request! req res)))
             ((> size cache-threshold)
              ;; don't cache
              (%file-cache-invalidate! self (##current-time-point))
              (stream-file! self.path req res))
             (else
              (let ((cur (struct-atomic-ref caching-file-handler self entry acquire)))
                (if (and cur
                         (using (c cur :- %FileCacheEntry)
                           (and (= mtime-sec c.mtime-sec)
                                (= mtime-nsec c.mtime-nsec)
                                (= size c.size)
                                (= ino c.ino)
                                (= dev c.dev)
                                (if (>= mtime-nsec 0)
                                  (fl< (fl+ (exact->inexact mtime-sec)
                                            (fl* 1e-9 (exact->inexact mtime-nsec)))
                                       c.read-ts)
                                  (fl<= (fl+ (exact->inexact mtime-sec) 1.0)
                                        c.read-ts)))))
                  (using (c cur :- %FileCacheEntry)
                    (res.write! OK [(content-type self.path)] c.bytes))
                  (let* ((now (:- (##current-time-point) :flonum))
                         (content (try-read-file-u8vector self.path)))
                    (if content
                      (let* ((bytes (:- content :u8vector))
                             (blen (u8vector-length bytes)))
                        (cond
                         ((fx> blen cache-threshold)
                          (%file-cache-invalidate! self now))
                         ((= blen size)
                          (%file-cache-publish!
                           self
                           (%FileCacheEntry bytes mtime-sec mtime-nsec blen ino dev now))))
                        (res.write! OK [(content-type self.path)] bytes))
                      (begin
                        (%file-cache-invalidate! self now)
                        (using (handler Not-Found-handler : RequestHandler)
                          (handler.handle-request! req res))))))))))
          (begin
            (%file-cache-invalidate! self (##current-time-point))
            (using (handler Not-Found-handler : RequestHandler)
              (handler.handle-request! req res)))))))))

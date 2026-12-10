;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; ContentAddressedStore Core: Native POSIX/APFS/SIMD FFI, Sharded Blob &
;;; ActionManifest Store, Zero-Copy Materialization, and Lease-Protected LRU GC
;;;

(import :std/build-config
        :std/crypto/libcrypto
        :std/encoding/hex
        :std/error
        :std/ffi
        :std/misc/ports
        :std/os/pid
        :std/sync/atomic
        (only-in :gerbil/compiler/base
                 parse-any-compiled-object-filename
                 list-compiled-object-files
                 has-higher-compiled-object?
                 delete-all-compiled-objects!
                 module-commit-lock-path
                 register-module-commit-lock-hook!
                 with-module-commit-lock!))
(export
  ;; Native POSIX/APFS/SIMD FFI primitives (shared with cas/stat-index)
  ffi-cas-chmod
  ffi-cas-link
  ffi-cas-clonefile
  ffi-cas-is-executable
  ffi-cas-stat-sig
  ffi-cas-u8-s64-ref
  ffi-cas-find-ascii
  ffi-cas-scan-markers
  ffi-cas-flock-try-open
  ffi-cas-flock-close
  ;; Constants, errors & core structs
  +cas-manifest-magic+
  +cas-shards+
  CasDigestMismatchError CasDigestMismatchError?
  CasMissingBlobError CasMissingBlobError?
  raise-cas-digest-mismatch
  raise-cas-missing-blob
  CasManifest CasManifest?
  CasManifest-action-key
  CasManifest-outputs
  CasManifest-meta
  CasShard CasShard?
  CasShard-mx
  CasShard-blob-set
  CasShard-man-cache
  CasShard-dir-set
  CasLease CasLease?
  CasStore CasStore?
  CasStore-root
  CasStore-blobs-dir
  CasStore-manifests-dir
  CasStore-tmp-dir
  CasStore-remote-store
  CasStore-write-through?
  CasStore-remote-hits-box
  CasStore-remote-pushes-box
  ;; Helpers
  cas-valid-hex-key?
  cas-shard-for
  cas-next-tmp-path
  cas-ensure-dir-sharded!
  cas-safe-unlink!
  cas-collect-files-under
  cas-sha256-bytes
  cas-sha256-file
  ;; Public Store API
  cas-disabled-by-env?
  default-cas-dir
  cas-auto-gc-max-bytes
  cas-maybe-auto-gc!
  open-cas-store
  cas-store-root
  cas-store-remote
  cas-blob-path
  cas-manifest-path
  cas-has-blob?
  cas-put-bytes!
  cas-put-file!
  cas-get-bytes
  cas-entry-inline?
  cas-entry-bytes
  cas-publish-manifest!
  cas-lookup-manifest-local
  cas-lookup-manifest
  cas-materialize-file!
  cas-materialize-entry!
  cas-materialize-manifest!
  cas-acquire-lease!
  cas-lease-pin!
  cas-release-lease!
  cas-with-lease
  cas-gc!
  cas-stats
  cas-with-module-commit-lock!
  cas-validate-manifest-outputs!
  ;; Extension hooks for acyclic submodules (cas/remote, cas/stat-index)
  cas-register-lease-idle-hook!
  cas-register-remote-hooks!
  cas-register-l1-digest-hook!)


;; Acyclic extension hooks registered at load time by `:std/make/cas/remote`
;; and `:std/make/cas/stat-index` so `:std/make/cas/store` has zero circular deps.
(def +cas-on-lease-idle-hook+ #f)
(def +cas-http-remote?-hook+ #f)
(def +cas-http-url?-hook+ #f)
(def +cas-make-http-remote-hook+ #f)
(def +cas-push-manifest-hook+ #f)
(def +cas-pull-manifest-hook+ #f)
(def +cas-l1-digest-matches?-hook+ #f)
(def +cas-l1-record-digest!-hook+ #f)

(def (cas-register-lease-idle-hook! fn)
  (set! +cas-on-lease-idle-hook+ fn))

(def (cas-register-remote-hooks! remote?-fn url?-fn make-http-fn push-fn pull-fn)
  (set! +cas-http-remote?-hook+ remote?-fn)
  (set! +cas-http-url?-hook+ url?-fn)
  (set! +cas-make-http-remote-hook+ make-http-fn)
  (set! +cas-push-manifest-hook+ push-fn)
  (set! +cas-pull-manifest-hook+ pull-fn))

(def (cas-register-l1-digest-hook! matches?-fn record!-fn)
  (set! +cas-l1-digest-matches?-hook+ matches?-fn)
  (set! +cas-l1-record-digest!-hook+ record!-fn))

;;;----------------------------------------------------------------------------
;;; Native POSIX/APFS Materialization, Nanosecond Stat & SIMD Marker Scanner

(C-ffi-macrology)
(C-include "<errno.h>"
           "<fcntl.h>"
           "<stdint.h>"
           "<string.h>"
           "<sys/file.h>"
           "<sys/stat.h>"
           "<unistd.h>")
(cond-expand
  (config-have-zlib
   (C-include "<zlib.h>")
   (C-declare "#define GERBIL_CAS_HAVE_ZLIB 1"))
  (else))
(C-declare #<<END-C
#ifdef __APPLE__
#include <sys/clonefile.h>
#endif

static int ffi_cas_chmod(const char *path, int mode)
{
  return (chmod(path, (mode_t)mode) == 0) ? 0 : -errno;
}

static int ffi_cas_link(const char *src, const char *dst)
{
  return (link(src, dst) == 0) ? 0 : -errno;
}

static int ffi_cas_clonefile(const char *src, const char *dst)
{
#ifdef __APPLE__
  return (clonefile(src, dst, 0) == 0) ? 0 : -errno;
#else
  (void)src;
  (void)dst;
  return -ENOTSUP;
#endif
}

static int ffi_cas_is_executable(const char *path)
{
  struct stat st;
  if (stat(path, &st) != 0) {
    return 0;
  }
  return (st.st_mode & 0111) ? 1 : 0;
}

/* Kernel-reclaimed non-blocking POSIX flock(2) for short-scoped per-module
 * commit serialization (O_CLOEXEC ensures forked children never inherit the
 * lock FD, and SIGKILL causes the OS kernel to close the FD and release LOCK_EX
 * immediately with zero stale lockfile leaks). Returns fd >= 0 on success,
 * -EWOULDBLOCK/-EAGAIN if currently contended, or -errno on other error. */
static int ffi_cas_flock_try_open(const char *path)
{
  int fd = open(path, O_CREAT | O_RDWR | O_CLOEXEC, 0644);
  if (fd < 0) {
    return -errno;
  }
  if (flock(fd, LOCK_EX | LOCK_NB) != 0) {
    int err = errno;
    close(fd);
    return (err == EAGAIN || err == EWOULDBLOCK) ? -11 : -err;
  }
  return fd;
}

static int ffi_cas_flock_close(int fd)
{
  if (fd < 0) return 0;
  (void)flock(fd, LOCK_UN);
  return (close(fd) == 0) ? 0 : -errno;
}

/* Write exact 7-tuple (dev, ino, size, mt_sec, mt_nsec, ct_sec, ct_nsec)
 * into a 56-byte u8vector so stat-cache verification detects inode swaps and
 * nanosecond edits without allocating intermediate Scheme objects. */
static int ffi_cas_stat_sig(const char *path, ___SCMOBJ out_u8)
{
  struct stat st;
  int64_t fields[7];
  if (U8_LEN(out_u8) < 56) {
    return -EINVAL;
  }
  if (stat(path, &st) != 0) {
    return -errno;
  }
  fields[0] = (int64_t)st.st_dev;
  fields[1] = (int64_t)st.st_ino;
  fields[2] = (int64_t)st.st_size;
#ifdef __APPLE__
  fields[3] = (int64_t)st.st_mtimespec.tv_sec;
  fields[4] = (int64_t)st.st_mtimespec.tv_nsec;
  fields[5] = (int64_t)st.st_ctimespec.tv_sec;
  fields[6] = (int64_t)st.st_ctimespec.tv_nsec;
#else
  fields[3] = (int64_t)st.st_mtim.tv_sec;
  fields[4] = (int64_t)st.st_mtim.tv_nsec;
  fields[5] = (int64_t)st.st_ctim.tv_sec;
  fields[6] = (int64_t)st.st_ctim.tv_nsec;
#endif
  memcpy(U8_DATA(out_u8), fields, sizeof(fields));
  return 0;
}

static int64_t ffi_cas_u8_s64_ref(___SCMOBJ bv, int idx)
{
  int64_t v = 0;
  if (idx < 0 || (size_t)((idx + 1) * 8) > (size_t)U8_LEN(bv)) {
    return 0;
  }
  memcpy(&v, U8_DATA(bv) + (size_t)(idx * 8), sizeof(v));
  return v;
}

static const unsigned char *ffi_cas_memmem(const unsigned char *hay, size_t hlen,
                                           const char *needle, size_t nlen)
{
  if (nlen == 0) return hay;
  if (nlen > hlen) return NULL;
#if defined(__APPLE__) || defined(_GNU_SOURCE)
  return (const unsigned char *)memmem(hay, hlen, needle, nlen);
#else
  const unsigned char *end = hay + (hlen - nlen + 1);
  const unsigned char *p = hay;
  while (p < end) {
    p = (const unsigned char *)memchr(p, (unsigned char)needle[0], (size_t)(end - p));
    if (!p) return NULL;
    if (memcmp(p, needle, nlen) == 0) return p;
    p++;
  }
  return NULL;
#endif
}

static int64_t ffi_cas_find_ascii(___SCMOBJ bv, const char *needle, int64_t start)
{
  size_t n = (size_t)U8_LEN(bv);
  size_t m = strlen(needle);
  if (start < 0 || (size_t)start + m > n) {
    return -1;
  }
  const unsigned char *base = U8_DATA(bv);
  const unsigned char *hit = ffi_cas_memmem(base + (size_t)start, n - (size_t)start, needle, m);
  return hit ? (int64_t)(hit - base) : -1;
}

static int ffi_cas_has_any_io(const unsigned char *buf, size_t len)
{
  static const char *const io_needles[] = {
    "open-input-file", "call-with-input-file", "read-file-string",
    "read-file-u8vector", "read-file-lines", "directory-files",
    "open-process", "getenv", "current-time"
  };
  for (size_t i = 0; i < sizeof(io_needles) / sizeof(io_needles[0]); i++) {
    if (ffi_cas_memmem(buf, len, io_needles[i], strlen(io_needles[i])) != NULL) {
      return 1;
    }
  }
  return 0;
}

/* Native libc SIMD marker scanner (100% equivalent to Scheme oracle):
 *   mode 0: C-FFI forms ((##)c-declare, (##)c-initialize, (##)c-define, (##)c-lambda)
 *   mode 1: Stage-0 .ss hermeticity (syntax marker AND io marker; short-circuits!)
 *   mode 2: Stage-0 phi>0 .scm hermeticity (io marker only)
 *   mode 3: legacy C-include check (#include or c-declare)
 */
static int ffi_cas_scan_markers(___SCMOBJ bv, int mode)
{
  const unsigned char *buf = U8_DATA(bv);
  size_t len = (size_t)U8_LEN(bv);
  if (mode == 0) {
    const unsigned char *p = buf;
    const unsigned char *end = buf + len;
    while (p < end) {
      p = (const unsigned char *)memchr(p, '(', (size_t)(end - p));
      if (!p) return 0;
      size_t rem = (size_t)(end - p);
      if (rem >= 9) {
        const unsigned char *q = p + 1;
        size_t qrem = rem - 1;
        if (qrem >= 2 && q[0] == '#' && q[1] == '#') {
          q += 2;
          qrem -= 2;
        }
        if (qrem >= 8 && q[0] == 'c' && q[1] == '-') {
          if ((qrem >= 9 && memcmp(q + 2, "declare", 7) == 0) ||
              (qrem >= 12 && memcmp(q + 2, "initialize", 10) == 0) ||
              (qrem >= 8 && memcmp(q + 2, "define", 6) == 0) ||
              (qrem >= 8 && memcmp(q + 2, "lambda", 6) == 0)) {
            return 1;
          }
        }
      }
      p++;
    }
    return 0;
  } else if (mode == 1) {
    static const char *const syn_needles[] = {
      "begin-syntax", "defsyntax", "defmacro", "define-syntax"
    };
    int has_syn = 0;
    for (size_t i = 0; i < 4; i++) {
      if (ffi_cas_memmem(buf, len, syn_needles[i], strlen(syn_needles[i])) != NULL) {
        has_syn = 1;
        break;
      }
    }
    if (!has_syn) return 0;
    return ffi_cas_has_any_io(buf, len) ? 1 : 0;
  } else if (mode == 2) {
    return ffi_cas_has_any_io(buf, len);
  } else if (mode == 3) {
    if (ffi_cas_memmem(buf, len, "#include", 8) != NULL) return 1;
    if (ffi_cas_memmem(buf, len, "c-declare", 9) != NULL) return 1;
    return 0;
  }
  return 0;
}

/* Transparent zlib-1 ("GCZ1") blob & manifest compression helpers:
 *   Header (12 bytes): 'G' 'C' 'Z' '1' + uint64_t little-endian raw_len
 *   Payload:           zlib compress2(..., Z_BEST_SPEED) stream
 * Cap raw_len sanity check at 512 MiB so a corrupt header never triggers OOM.
 */
#define CAS_GCZ1_HEADER_LEN 12u
#define CAS_GCZ1_MAX_RAW_LEN ((uint64_t)512u * 1024u * 1024u)

static int ffi_cas_zlib_available(void)
{
#ifdef GERBIL_CAS_HAVE_ZLIB
  return 1;
#else
  return 0;
#endif
}

static int64_t ffi_cas_decode_gcz1_header(const unsigned char *hdr, size_t n)
{
  if (n < CAS_GCZ1_HEADER_LEN) return -1;
  if (hdr[0] != 'G' || hdr[1] != 'C' || hdr[2] != 'Z' || hdr[3] != '1') return -1;
  uint64_t raw_len = 0;
  for (int i = 0; i < 8; i++) {
    raw_len |= ((uint64_t)hdr[4 + i]) << (i * 8);
  }
  if (raw_len > CAS_GCZ1_MAX_RAW_LEN) return -1;
  return (int64_t)raw_len;
}

static int64_t ffi_cas_gcz1_raw_len(___SCMOBJ bv)
{
  return ffi_cas_decode_gcz1_header(U8_DATA(bv), (size_t)U8_LEN(bv));
}

static int64_t ffi_cas_file_gcz1_raw_len(const char *path)
{
  int fd = open(path, O_RDONLY);
  if (fd < 0) return -1;
  unsigned char hdr[CAS_GCZ1_HEADER_LEN];
  ssize_t rd = read(fd, hdr, sizeof(hdr));
  close(fd);
  if (rd < (ssize_t)CAS_GCZ1_HEADER_LEN) return -1;
  return ffi_cas_decode_gcz1_header(hdr, (size_t)rd);
}

static int64_t ffi_cas_compress_into(___SCMOBJ src_bv, ___SCMOBJ dst_bv)
{
#ifdef GERBIL_CAS_HAVE_ZLIB
  size_t src_len = (size_t)U8_LEN(src_bv);
  size_t dst_cap = (size_t)U8_LEN(dst_bv);
  if (dst_cap <= CAS_GCZ1_HEADER_LEN) return 0;
  unsigned char *dst = U8_DATA(dst_bv);
  uLongf out_len = (uLongf)(dst_cap - CAS_GCZ1_HEADER_LEN);
  int rc = compress2(dst + CAS_GCZ1_HEADER_LEN, &out_len,
                     (const Bytef *)U8_DATA(src_bv), (uLong)src_len,
                     Z_BEST_SPEED);
  if (rc == Z_BUF_ERROR) return 0;
  if (rc != Z_OK) return -1;
  dst[0] = 'G';
  dst[1] = 'C';
  dst[2] = 'Z';
  dst[3] = '1';
  uint64_t rl = (uint64_t)src_len;
  for (int i = 0; i < 8; i++) {
    dst[4 + i] = (unsigned char)((rl >> (i * 8)) & 0xFFu);
  }
  return (int64_t)(CAS_GCZ1_HEADER_LEN + (size_t)out_len);
#else
  (void)src_bv;
  (void)dst_bv;
  return 0;
#endif
}

static int64_t ffi_cas_decompress_into(___SCMOBJ src_bv, ___SCMOBJ dst_bv)
{
#ifdef GERBIL_CAS_HAVE_ZLIB
  size_t src_len = (size_t)U8_LEN(src_bv);
  int64_t expect = ffi_cas_decode_gcz1_header(U8_DATA(src_bv), src_len);
  if (expect < 0) return -1;
  if ((size_t)U8_LEN(dst_bv) < (size_t)expect) return -2;
  uLongf out_len = (uLongf)expect;
  int rc = uncompress((Bytef *)U8_DATA(dst_bv), &out_len,
                      (const Bytef *)(U8_DATA(src_bv) + CAS_GCZ1_HEADER_LEN),
                      (uLong)(src_len - CAS_GCZ1_HEADER_LEN));
  if (rc != Z_OK || (int64_t)out_len != expect) return -3;
  return expect;
#else
  (void)src_bv;
  (void)dst_bv;
  return -4;
#endif
}
END-C
)

(def-C-lambda ffi-cas-chmod (char-string int) int "ffi_cas_chmod")
(def-C-lambda ffi-cas-link (char-string char-string) int "ffi_cas_link")
(def-C-lambda ffi-cas-clonefile (char-string char-string) int "ffi_cas_clonefile")
(def-C-lambda ffi-cas-is-executable (char-string) int "ffi_cas_is_executable")
(def-C-lambda ffi-cas-stat-sig (char-string scheme-object) int "ffi_cas_stat_sig")
(def-C-lambda ffi-cas-u8-s64-ref (scheme-object int) int64 "ffi_cas_u8_s64_ref")
(def-C-lambda ffi-cas-find-ascii (scheme-object char-string int64) int64 "ffi_cas_find_ascii")
(def-C-lambda ffi-cas-scan-markers (scheme-object int) int "ffi_cas_scan_markers")
(def-C-lambda ffi-cas-zlib-available () int "ffi_cas_zlib_available")
(def-C-lambda ffi-cas-gcz1-raw-len (scheme-object) int64 "ffi_cas_gcz1_raw_len")
(def-C-lambda ffi-cas-file-gcz1-raw-len (char-string) int64 "ffi_cas_file_gcz1_raw_len")
(def-C-lambda ffi-cas-compress-into (scheme-object scheme-object) int64 "ffi_cas_compress_into")
(def-C-lambda ffi-cas-decompress-into (scheme-object scheme-object) int64 "ffi_cas_decompress_into")
(def-C-lambda ffi-cas-flock-try-open (char-string) int "ffi_cas_flock_try_open")
(def-C-lambda ffi-cas-flock-close (int) int "ffi_cas_flock_close")

;; Cooperative non-blocking POSIX flock(2) wrapper for short-scoped per-module
;; commits (never blocks an SMP OS carrier thread inside C; kernel reclaims on SIGKILL).
(def (cas-with-module-commit-lock! (lock-path : :string) thunk)
  (let ((dir (path-directory lock-path)))
    (when (and (string? dir) (fx> (string-length dir) 0) (not (file-exists? dir)))
      (with-catch void (lambda () (create-directory* dir)))))
  (let loop ((backoff 0.001) (retries 0))
    (let ((fd (ffi-cas-flock-try-open lock-path)))
      (cond
       ((fx>= fd 0)
        (unwind-protect
          (thunk)
          (ffi-cas-flock-close fd)))
       ((fx= fd -11)
        ;; Contended (EAGAIN/EWOULDBLOCK): yield cooperatively to Gambit scheduler
        (thread-sleep! backoff)
        (loop (min 0.02 (* backoff 1.5)) (fx+ retries 1)))
       (else
        ;; Best-effort fallback if filesystem doesn't support flock (e.g. ENOTSUP)
        (thunk))))))

(register-module-commit-lock-hook! cas-with-module-commit-lock!)

;;;----------------------------------------------------------------------------
;;; Constants, Errors & Data Structures

(def +cas-manifest-magic+ 'gerbil-cas-manifest-v1)
(def +cas-shards+ 16)
(def +cas-shard-mask+ (fx- +cas-shards+ 1))
(def +cas-small-file-threshold+ 65536)
(def +cas-compress-threshold+ 4096)
(def +cas-compress-max-file-bytes+ (* 32 1024 1024))
(def +cas-inline-blob-max-bytes+ 2048)
(def +cas-tmp-seq+ (make-atomic-fxbox 0))
(def +cas-lease-seq+ (make-atomic-fxbox 0))

(deferror-class (CasDigestMismatchError Error) () cas-digest-mismatch-error?)
(deferror-class (CasMissingBlobError Error) () cas-missing-blob-error?)

(def (raise-cas-digest-mismatch where expected actual)
  (raise
   (CasDigestMismatchError
    (string-append "CAS digest mismatch: expected " expected ", got " actual)
    where: where
    irritants: (list expected actual))))

(def (raise-cas-missing-blob where digest)
  (raise
   (CasMissingBlobError
    (string-append "CAS blob missing: " digest)
    where: where
    irritants: (list digest))))

;; outputs: list of #(rel-path blob-digest size exec?)
(defstruct CasManifest (action-key outputs meta)
  final: #t)

(defstruct CasShard
  (mx         ; per-shard mutex protecting hot presence caches & subdir creation
   blob-set   ; hash-table-string: digest -> #t (known committed blobs)
   man-cache  ; hash-table-string: action-key -> CasManifest
   dir-set)   ; hash-table-string: fanout dir -> #t
  final: #t)

(defstruct CasLease
  (id         ; unique fixnum
   released?  ; atomic-fxbox (0=active, 1=released)
   pinned)    ; list of pinned blob-digests / action-keys (protected by store.lease-mx)
  final: #t)

(defstruct CasStore
  (root               ; canonical root directory
   blobs-dir          ; <root>/blobs
   manifests-dir      ; <root>/manifests
   tmp-dir            ; <root>/tmp
   shards             ; vector of +cas-shards+ CasShard
   lease-mx           ; mutex protecting active leases table & GC coordination
   leases             ; hash-table: lease-id -> CasLease
   active-leases      ; atomic-fxbox: count of live leases
   puts-box           ; atomic-fxbox
   hits-box           ; atomic-fxbox
   mat-box            ; atomic-fxbox (materializations)
   clone-box          ; atomic-fxbox (APFS clonefile hits)
   link-box           ; atomic-fxbox (hardlink hits)
   copy-box           ; atomic-fxbox (copy fallbacks)
   gc-blobs-box       ; atomic-fxbox
   gc-bytes-box       ; atomic-fxbox
   remote-store; #f or backing remote CasStore (read-through/write-through mirror)
   write-through?     ; boolean (#t pushes committed manifests to remote-store automatically)
   remote-hits-box    ; atomic-fxbox (transparent read-through pulls from remote-store)
   remote-pushes-box) ; atomic-fxbox (transparent write-through pushes to remote-store)
  final: #t)

;;;----------------------------------------------------------------------------
;;; Helpers & Sharding

(def (cas-valid-hex-key? s)
  (and (string? s)
       (fx>= (string-length s) 4)
       (let ((n (string-length s)))
         (let loop ((i 0))
           (if (fx= i n)
             #t
             (let ((c (string-ref s i)))
               (if (or (and (char>=? c #\0) (char<=? c #\9))
                       (and (char>=? c #\a) (char<=? c #\f))
                       (and (char>=? c #\A) (char<=? c #\F)))
                 (loop (fx+ i 1))
                 #f)))))))

(def (cas-shard-for (store :- CasStore) (key : :string))
  (vector-ref (CasStore-shards store)
              (fxand (string=?-hash key) +cas-shard-mask+)))

(def (cas-ensure-dir-sharded! (store :- CasStore) (shard :- CasShard) dir)
  (let ((known? (with-lock (CasShard-mx shard)
                  (lambda () (hash-get (CasShard-dir-set shard) dir)))))
    (unless known?
      (unless (file-exists? dir)
        (with-catch
         (lambda (exn)
           (unless (file-exists? dir)
             (raise exn)))
         (lambda () (create-directory* dir))))
      (with-lock (CasShard-mx shard)
        (lambda () (hash-put! (CasShard-dir-set shard) dir #t))))))

(def (cas-blob-path (store :- CasStore) (digest : :string))
  (unless (cas-valid-hex-key? digest)
    (raise-bad-argument cas-blob-path "valid hex digest" digest))
  (let ((fan (substring digest 0 2)))
    (path-expand digest (path-expand fan (CasStore-blobs-dir store)))))

(def (cas-manifest-path (store :- CasStore) (action-key : :string))
  (unless (cas-valid-hex-key? action-key)
    (raise-bad-argument cas-manifest-path "valid hex action key" action-key))
  (let ((fan (substring action-key 0 2)))
    (path-expand (string-append action-key ".sexp")
                 (path-expand fan (CasStore-manifests-dir store)))))

(def (cas-next-tmp-path (dir : :string) (tag : :string))
  (let ((seq (atomic-fxbox-fetch-add! +cas-tmp-seq+ 1 (memory-order relaxed))))
    (path-expand
     (string-append "." tag ".tmp." (number->string (getpid)) "." (number->string seq))
     dir)))

;; (`inv_ZeroOpenSslCtxLeak`): direct native OpenSSL `libcrypto` SHA-256
;; without importing `:std/io` or `:std/crypto/digest`, always releasing `EVP_MD_CTX`
;; inside `unwind-protect` on normal return and error paths.
(def (cas-sha256-bytes (bytes : :u8vector))
  (let ((ctx (EVP_MD_CTX_new)))
    (unless ctx
      (error "cas-sha256-bytes: EVP_MD_CTX_new failed"))
    (unwind-protect
      (let ((out (make-u8vector 32)))
        (unless (fx= (EVP_DigestInit ctx (EVP_sha256)) 1)
          (error "cas-sha256-bytes: EVP_DigestInit failed"))
        (let ((len (u8vector-length bytes)))
          (when (fx> len 0)
            (unless (fx= (EVP_DigestUpdate ctx bytes 0 len) 1)
              (error "cas-sha256-bytes: EVP_DigestUpdate failed"))))
        (unless (fx= (EVP_DigestFinal ctx out) 1)
          (error "cas-sha256-bytes: EVP_DigestFinal failed"))
        out)
      (foreign-release! ctx))))

(def (cas-sha256-file path size)
  (if (fx<= size +cas-small-file-threshold+)
    (hex-encode (cas-sha256-bytes (read-file-u8vector path)))
    (let ((ctx (EVP_MD_CTX_new)))
      (unless ctx
        (error "cas-sha256-file: EVP_MD_CTX_new failed" path))
      (unwind-protect
        (begin
          (unless (fx= (EVP_DigestInit ctx (EVP_sha256)) 1)
            (error "cas-sha256-file: EVP_DigestInit failed" path))
          (let ((buf (make-u8vector +cas-small-file-threshold+))
                (out (make-u8vector 32)))
            (call-with-input-file [path: path]
              (lambda (port)
                (let loop ()
                  (let ((rd (read-subu8vector buf 0 +cas-small-file-threshold+ port)))
                    (when (fx> rd 0)
                      (unless (fx= (EVP_DigestUpdate ctx buf 0 rd) 1)
                        (error "cas-sha256-file: EVP_DigestUpdate failed" path))
                      (loop))))))
            (unless (fx= (EVP_DigestFinal ctx out) 1)
              (error "cas-sha256-file: EVP_DigestFinal failed" path))
            (hex-encode out)))
        (foreign-release! ctx)))))

(def (cas-safe-unlink! path)
  (when (file-exists? path)
    (with-catch
     (lambda (exn)
       (unless (no-such-file-or-directory-exception? exn)
         (raise exn)))
     (lambda () (delete-file path)))))

;;;----------------------------------------------------------------------------
;;; Store Initialization

(def (cas-disabled-by-env?)
  (let ((v (getenv "GERBIL_NO_CAS" #f)))
    (and (string? v)
         (let ((s (string-downcase v)))
           (and (member s '("1" "t" "true" "yes")) #t)))))

(def (default-cas-dir (override #f))
  (or (and (string? override) (fx> (string-length override) 0) override)
      (let ((env-dir (getenv "GERBIL_CAS_DIR" #f)))
        (and (string? env-dir) (fx> (string-length env-dir) 0) env-dir))
      (path-expand "cas" (gerbil-path))))

(def +cas-default-auto-gc-max-mb+ 512)
(def +cas-auto-gc-active+ (make-atomic-fxbox 0))
(def +cas-unleased-publish-seq+ (make-atomic-fxbox 0))

;; Soft-cap LRU auto-GC threshold in bytes.
;; Controlled by `GERBIL_CAS_MAX_MB` (`0` disables auto-GC; default 512 MiB).
(def (cas-auto-gc-max-bytes)
  (let* ((v (getenv "GERBIL_CAS_MAX_MB" #f))
         (n (and (string? v) (string->number v))))
    (cond
     ((and (integer? n) (<= n 0)) #f)
     ((and (integer? n) (> n 0)) (* n 1024 1024))
     (else (* +cas-default-auto-gc-max-mb+ 1024 1024)))))

;; Evict oldest regular files directly inside a flat cache directory (e.g. `gxtest-expand`)
;; until total bytes <= cap-bytes.
(def (cas-gc-flat-dir! dir cap-bytes (max-age-sec #f))
  (when (and (string? dir) (file-exists? dir)
             (eq? (file-info-type (file-info dir #f)) 'directory))
    (let ((now (time->seconds (current-time)))
          (files '()))
      (for-each
       (lambda (fname)
         (let ((fp (path-expand fname dir)))
           (with-catch
            (lambda (exn)
              (unless (no-such-file-or-directory-exception? exn)
                (raise exn)))
            (lambda ()
              (let ((fi (file-info fp #f)))
                (when (eq? (file-info-type fi) 'regular)
                  (set! files (cons (vector fp
                                            fname
                                            (file-info-size fi)
                                            (time->seconds (file-info-last-modification-time fi)))
                                    files))))))))
       (directory-files dir))
      (let* ((sorted (list-sort (lambda (a b) (< (vector-ref a 3) (vector-ref b 3))) files))
             (total (foldl (lambda (f acc) (+ acc (vector-ref f 2))) 0 sorted))
             (freed 0))
        (for-each
         (lambda (f)
           (let ((over? (and cap-bytes (> (- total freed) cap-bytes)))
                 (old? (and max-age-sec (> (- now (vector-ref f 3)) max-age-sec))))
             (when (or over? old?)
               (cas-safe-unlink! (vector-ref f 0))
               (set! freed (+ freed (vector-ref f 2))))))
         sorted)
        (values freed (- total freed))))))

;; Best-effort lease-safe soft-cap LRU GC so long-running structural code evolution
;; self-cleans cold manifests, blobs, snapshots, stat-cache, and sibling gxtest-expand.
(def (cas-maybe-auto-gc! (store :- CasStore) max-bytes: (max-bytes_ #f))
  (let ((limit (if max-bytes_ max-bytes_ (cas-auto-gc-max-bytes))))
    (and limit
         (> limit 0)
         (fx= (atomic-fxbox-ref (CasStore-active-leases store) (memory-order acquire)) 0)
         (fx= (atomic-fxbox-compare-and-swap! +cas-auto-gc-active+ 0 1 (memory-order acquire-release)) 0)
         (unwind-protect
           (with-catch
            (lambda (_) #f)
            (lambda ()
              (let ((res (cas-gc! store max-bytes: limit respect-any-lease?: #t)))
                ;; Keep sibling `<gerbil-path>/cache/gxtest-expand` bounded (64 MiB LRU)
                ;; when running auto-GC on the default `<gerbil-path>/cas` store.
                (let* ((gp (gerbil-path))
                       (def-root (and (string? gp) (fx> (string-length gp) 0)
                                      (path-strip-trailing-directory-separator (path-expand "cas" gp))))
                       (st-root (path-strip-trailing-directory-separator (path-expand (CasStore-root store)))))
                  (when (and def-root (string=? st-root def-root))
                    (cas-gc-flat-dir! (path-expand "cache/gxtest-expand" gp) (* 64 1024 1024))))
                res)))
           (atomic-fxbox-set! +cas-auto-gc-active+ 0 (memory-order release))))))

(def (open-cas-store (root #f)
                     remote: (remote #f)
                     write-through?: (write-through? #f)
                     auth-token: (auth-token #f))
  (let* ((base (path-expand (default-cas-dir root)))
         (blobs-dir (path-expand "blobs" base))
         (manifests-dir (path-expand "manifests" base))
         (tmp-dir (path-expand "tmp" base))
         (shards (make-vector +cas-shards+))
         (rem (cond
               ((not remote) #f)
               ((CasStore? remote) remote)
               ((and +cas-http-remote?-hook+ (+cas-http-remote?-hook+ remote)) remote)
               ((and +cas-http-url?-hook+ (+cas-http-url?-hook+ remote))
                (+cas-make-http-remote-hook+ remote auth-token: auth-token))
               ((string? remote)
                (let ((rbase (path-expand remote)))
                  (if (string=? rbase base) #f (open-cas-store rbase))))
               (else
                (raise-bad-argument open-cas-store "CasStore, CasHttpRemote, URL, directory path, or #f" remote)))))
    (create-directory* blobs-dir)
    (create-directory* manifests-dir)
    (create-directory* tmp-dir)
    (let loop ((i 0))
      (when (fx< i +cas-shards+)
        (vector-set! shards i
                     (CasShard (make-mutex 'std/make/cas/shard)
                               (make-hash-table-string)
                               (make-hash-table-string)
                               (make-hash-table-string)))
        (loop (fx+ i 1))))
    (CasStore base blobs-dir manifests-dir tmp-dir shards
              (make-mutex 'std/make/cas/lease)
              (make-hash-table)
              (make-atomic-fxbox 0)
              (make-atomic-fxbox 0)
              (make-atomic-fxbox 0)
              (make-atomic-fxbox 0)
              (make-atomic-fxbox 0)
              (make-atomic-fxbox 0)
              (make-atomic-fxbox 0)
              (make-atomic-fxbox 0)
              (make-atomic-fxbox 0)
              rem
              (and rem write-through? #t)
              (make-atomic-fxbox 0)
              (make-atomic-fxbox 0))))

(def (cas-store-root (store :- CasStore))
  (CasStore-root store))

(def (cas-store-remote (store :- CasStore))
  (CasStore-remote-store store))

;;;----------------------------------------------------------------------------
;;; Leases (inv_LeaseProtectedGC)

(def (cas-acquire-lease! (store :- CasStore))
  (let* ((id (atomic-fxbox-fetch-add! +cas-lease-seq+ 1 (memory-order relaxed)))
         (lease (CasLease id (make-atomic-fxbox 0) '())))
    (atomic-fxbox-fetch-add! (CasStore-active-leases store) 1 (memory-order acquire-release))
    (with-lock (CasStore-lease-mx store)
      (lambda ()
        (hash-put! (CasStore-leases store) id lease)))
    lease))

(def (cas-lease-pin! (store :- CasStore) (lease :- CasLease) (key : :string))
  (with-lock (CasStore-lease-mx store)
    (lambda ()
      (when (fx= (atomic-fxbox-ref (CasLease-released? lease) (memory-order acquire)) 0)
        (set! (CasLease-pinned lease) (cons key (CasLease-pinned lease)))))))

(def (cas-release-lease! (store :- CasStore) (lease :- CasLease))
  (when (fx= (atomic-fxbox-compare-and-swap! (CasLease-released? lease) 0 1 (memory-order acquire-release)) 0)
    (with-lock (CasStore-lease-mx store)
      (lambda ()
        (hash-remove! (CasStore-leases store) (CasLease-id lease))
        (set! (CasLease-pinned lease) '())))
    (let ((rem (fx- (atomic-fxbox-fetch-sub! (CasStore-active-leases store) 1 (memory-order acquire-release)) 1)))
      (when (fx<= rem 0)
        (when +cas-on-lease-idle-hook+
          (+cas-on-lease-idle-hook+ store))
        (when (fx> (atomic-fxbox-ref (CasStore-puts-box store) (memory-order acquire)) 0)
          (cas-maybe-auto-gc! store))))))

(def (cas-with-lease (store :- CasStore) proc)
  (let ((lease (cas-acquire-lease! store)))
    (unwind-protect
      (proc lease)
      (cas-release-lease! store lease))))

;;;----------------------------------------------------------------------------
;;; Transparent zlib-1 ("GCZ1") Compression & Inline Small-Blob Helpers

(def (cas-compress-bytes (bytes : :u8vector))
  (let ((raw-len (u8vector-length bytes)))
    (if (and (fx= (ffi-cas-zlib-available) 1)
             (fx>= raw-len +cas-compress-threshold+))
      (let ((cap (min (fx- raw-len 1024)
                      (fxquotient (fx* raw-len 85) 100))))
        (if (fx<= cap 12)
          (values #f 0)
          (let* ((dst (make-u8vector cap))
                 (clen (ffi-cas-compress-into bytes dst)))
            (if (> clen 0)
              (values dst clen)
              (values #f 0)))))
      (values #f 0))))

(def (cas-write-bytes-maybe-compressed! (path : :string) (bytes : :u8vector))
  (let-values (((comp clen) (cas-compress-bytes bytes)))
    (call-with-output-file path
      (lambda (port)
        (if comp
          (write-subu8vector comp 0 clen port)
          (write-subu8vector bytes 0 (u8vector-length bytes) port))))))

;; Decode raw on-disk bytes. Returns (values decoded-u8-or-#f was-gcz1?).
(def (cas-decode-bytes (raw : :u8vector))
  (let ((raw-len (ffi-cas-gcz1-raw-len raw)))
    (if (< raw-len 0)
      (values raw #f)
      (let* ((out (make-u8vector raw-len))
             (rc (ffi-cas-decompress-into raw out)))
        (if (= rc raw-len)
          (values out #t)
          (values #f #t))))))

(def (cas-read-manifest-sexp (mp : :string))
  (with-catch
   (lambda (exn)
     (if (or (no-such-file-or-directory-exception? exn)
             (datum-parsing-exception? exn))
       #f
       (raise exn)))
   (lambda ()
     (let ((raw (read-file-u8vector mp)))
       (let-values (((decoded _gcz?) (cas-decode-bytes raw)))
         (and decoded
              (call-with-input-string (utf8->string decoded) read)))))))

(def (cas-entry-inline? entry)
  (and (vector? entry)
       (fx= (vector-length entry) 5)
       (u8vector? (vector-ref entry 4))))

;;;----------------------------------------------------------------------------
;;; Atomic Blob Put / Get (inv_NoTornRead + inv_ContentDigestBinding + inv_CasImmutableNoCorruption)

(def (cas-has-blob? (store :- CasStore) (digest : :string))
  (let* ((sh (cas-shard-for store digest))
         (cached (with-lock (CasShard-mx sh)
                   (lambda () (hash-get (CasShard-blob-set sh) digest)))))
    (if cached
      #t
      (let ((bp (cas-blob-path store digest)))
        (if (file-exists? bp)
          (begin
            (with-lock (CasShard-mx sh)
              (lambda () (hash-put! (CasShard-blob-set sh) digest #t)))
            #t)
          #f)))))

;; Atomically commit raw u8vector bytes into CAS. Returns hex SHA-256 digest.
(def (cas-put-bytes! (store :- CasStore)
                     (bytes : :u8vector)
                     expected-digest: (expected-digest #f)
                     executable?: (executable? #f)
                     lease: (lease #f))
  (let ((digest (hex-encode (cas-sha256-bytes bytes))))
    (when (and expected-digest (not (string=? expected-digest digest)))
      (raise-cas-digest-mismatch 'cas-put-bytes! expected-digest digest))
    (when lease (cas-lease-pin! store lease digest))
    (if (cas-has-blob? store digest)
      (begin
        (atomic-fxbox-fetch-add! (CasStore-hits-box store) 1 (memory-order relaxed))
        digest)
      (let* ((sh (cas-shard-for store digest))
             (bp (cas-blob-path store digest))
             (fan-dir (path-directory bp))
             (tmp (cas-next-tmp-path (CasStore-tmp-dir store) "blob"))
             (mode (if executable? #o555 #o444))
             (committed? #f))
        (cas-ensure-dir-sharded! store sh fan-dir)
        (unwind-protect
          (begin
            (cas-write-bytes-maybe-compressed! tmp bytes)
            (ffi-cas-chmod tmp mode)
            (rename-file tmp bp #t)
            (set! committed? #t)
            (with-lock (CasShard-mx sh)
              (lambda () (hash-put! (CasShard-blob-set sh) digest #t)))
            (atomic-fxbox-fetch-add! (CasStore-puts-box store) 1 (memory-order relaxed))
            digest)
          (unless committed?
            (cas-safe-unlink! tmp)))))))

;; Atomically stream/stage a source file into CAS. Returns (values digest size exec?).
(def (cas-put-file! (store :- CasStore)
                    (src-path : :string)
                    expected-digest: (expected-digest #f)
                    executable?: (executable? #f)
                    lease: (lease #f))
  (let* ((info (file-info src-path #t))
         (sz (file-info-size info))
         (exec? (or executable? (fx= (ffi-cas-is-executable src-path) 1))))
    (if (and (fx= (ffi-cas-zlib-available) 1)
             (fx>= sz +cas-compress-threshold+)
             (<= sz +cas-compress-max-file-bytes+))
      ;; Single-pass read -> SHA-256 -> zlib-1 compress -> atomic commit (zero double-read/TOCTOU).
      (let* ((raw (read-file-u8vector src-path))
             (rsz (u8vector-length raw))
             (digest (cas-put-bytes! store raw
                                     expected-digest: expected-digest
                                     executable?: exec?
                                     lease: lease)))
        (values digest rsz exec?))
      (let ((digest (cas-sha256-file src-path sz)))
        (when (and expected-digest (not (string=? expected-digest digest)))
          (raise-cas-digest-mismatch 'cas-put-file! expected-digest digest))
        (when lease (cas-lease-pin! store lease digest))
        (if (cas-has-blob? store digest)
          (begin
            (atomic-fxbox-fetch-add! (CasStore-hits-box store) 1 (memory-order relaxed))
            (values digest sz exec?))
          (let* ((sh (cas-shard-for store digest))
                 (bp (cas-blob-path store digest))
                 (fan-dir (path-directory bp))
                 (tmp (cas-next-tmp-path (CasStore-tmp-dir store) "blob"))
                 (mode (if exec? #o555 #o444))
                 (committed? #f))
            (cas-ensure-dir-sharded! store sh fan-dir)
            (unwind-protect
              (begin
                ;; Try zero-copy clonefile into tmp first, else copy-file.
                (unless (fx= (ffi-cas-clonefile src-path tmp) 0)
                  (copy-file src-path tmp))
                ;; Re-verify staged tmp content digest if src could have raced!
                (let ((staged-digest (cas-sha256-file tmp sz)))
                  (unless (string=? staged-digest digest)
                    (raise-cas-digest-mismatch 'cas-put-file! digest staged-digest)))
                (ffi-cas-chmod tmp mode)
                (rename-file tmp bp #t)
                (set! committed? #t)
                (with-lock (CasShard-mx sh)
                  (lambda () (hash-put! (CasShard-blob-set sh) digest #t)))
                (atomic-fxbox-fetch-add! (CasStore-puts-box store) 1 (memory-order relaxed))
                (values digest sz exec?))
              (unless committed?
                (cas-safe-unlink! tmp)))))))))

(def (cas-get-bytes (store :- CasStore)
                    (digest : :string)
                    verify?: (verify? #t))
  (let ((bp (cas-blob-path store digest)))
    (unless (file-exists? bp)
      (raise-cas-missing-blob 'cas-get-bytes digest))
    (let ((raw (read-file-u8vector bp)))
      (let-values (((bytes _gcz?) (cas-decode-bytes raw)))
        (if (not bytes)
          (if verify?
            (raise-cas-digest-mismatch 'cas-get-bytes digest "corrupt-gcz1")
            raw)
          (begin
            (when verify?
              (let ((actual (hex-encode (cas-sha256-bytes bytes))))
                (unless (string=? actual digest)
                  (raise-cas-digest-mismatch 'cas-get-bytes digest actual))))
            bytes))))))

(def (cas-entry-bytes (store :- CasStore) entry verify?: (verify? #t))
  (if (cas-entry-inline? entry)
    (let ((dig (vector-ref entry 1))
          (bytes (vector-ref entry 4)))
      (when verify?
        (let ((actual (hex-encode (cas-sha256-bytes bytes))))
          (unless (string=? actual dig)
            (raise-cas-digest-mismatch 'cas-entry-bytes dig actual))))
      bytes)
    (cas-get-bytes store (vector-ref entry 1) verify?: verify?)))

;;;----------------------------------------------------------------------------
;;; Atomic ActionManifest Publish & Lookup (inv_NoDanglingManifest)

;; (`inv_NoCasPollution`): Fail-closed publish gate rejecting any non-canonical
;; high-numbered Gambit object (`.o2`, `.o3`, ...) or duplicate object stem in
;; a CAS manifest so dirty incremental directories can never poison shared CAS.
(def (cas-validate-manifest-outputs! outputs)
  (let ((seen-obj-stems (make-hash-table-string)))
    (for-each
      (lambda (item)
        (let ((rel (cond
                    ((vector? item) (vector-ref item 0))
                    ((pair? item) (car item))
                    (else #f))))
          (when (string? rel)
            (let-values (((stem n) (parse-any-compiled-object-filename (path-strip-directory rel))))
              (when n
                (when (fx>= n 2)
                  (error "CAS publish gate rejected non-canonical high-numbered object (.o2+)" rel))
                (let* ((dir (path-directory rel))
                       (key (if (and (string? dir) (fx> (string-length dir) 0) (not (string=? dir ".")))
                              (path-expand stem dir)
                              stem)))
                  (when (hash-get seen-obj-stems key)
                    (error "CAS publish gate rejected duplicate compiled object stem" rel))
                  (hash-put! seen-obj-stems key #t)))))))
      outputs)))

;; outputs: list of either:
;;   - (rel-path . src-file-path)           -> inlined if <= 2 KiB, else staged into CAS
;;   - (rel-path . u8vector)                -> inlined if <= 2 KiB, else committed into CAS
;;   - #(rel-path digest size exec?)        -> pre-committed blob (verified present in CAS!)
;;   - #(rel-path digest size exec? bytes)  -> inline small blob (SHA-256 verified!)
(def (cas-publish-manifest! (store :- CasStore)
                            (action-key : :string)
                            outputs
                            meta: (meta '())
                            lease: (lease #f)
                            write-through?: (write-through? #t))
  (unless (cas-valid-hex-key? action-key)
    (raise-bad-argument cas-publish-manifest! "valid hex action key" action-key))
  (cas-validate-manifest-outputs! outputs)
  (when lease (cas-lease-pin! store lease action-key))
;; Phase 1 (CRITICAL invariant): Commit & verify EVERY output blob BEFORE publishing manifest!
  (let ((entries
         (map
          (lambda (item)
            (cond
             ((and (vector? item) (fx= (vector-length item) 4))
              (let ((dig (vector-ref item 1)))
                (unless (cas-has-blob? store dig)
                  (raise-cas-missing-blob 'cas-publish-manifest! dig))
                (when lease (cas-lease-pin! store lease dig))
                item))
             ((cas-entry-inline? item)
              (let* ((dig (vector-ref item 1))
                     (bytes (vector-ref item 4))
                     (actual (hex-encode (cas-sha256-bytes bytes))))
                (unless (string=? actual dig)
                  (raise-cas-digest-mismatch 'cas-publish-manifest! dig actual))
                item))
             ((and (pair? item) (string? (car item)) (u8vector? (cdr item)))
              (let* ((bytes (cdr item))
                     (sz (u8vector-length bytes))
                     (dig (hex-encode (cas-sha256-bytes bytes))))
                (if (fx<= sz +cas-inline-blob-max-bytes+)
                  (vector (car item) dig sz #f bytes)
                  (begin
                    (cas-put-bytes! store bytes expected-digest: dig lease: lease)
                    (vector (car item) dig sz #f)))))
             ((and (pair? item) (string? (car item)) (string? (cdr item)))
              (let* ((src (cdr item))
                     (info (file-info src #t))
                     (sz (file-info-size info))
                     (exec? (fx= (ffi-cas-is-executable src) 1)))
                (if (fx<= sz +cas-inline-blob-max-bytes+)
                  (let* ((bytes (read-file-u8vector src))
                         (rsz (u8vector-length bytes))
                         (dig (hex-encode (cas-sha256-bytes bytes))))
                    (vector (car item) dig rsz exec? bytes))
                  (let-values (((dig fsz fexec?) (cas-put-file! store src lease: lease)))
                    (vector (car item) dig fsz fexec?)))))
             (else
              (raise-bad-argument cas-publish-manifest!
                                  "(rel-path . src-path|u8vector) or #(rel-path digest size exec? [bytes])"
                                  item))))
          outputs)))
    ;; Phase 2: Stage manifest atomically via tmp.<pid>.<seq> + rename-file (zlib-1 if >= 4 KiB).
    (let* ((sh (cas-shard-for store action-key))
           (mp (cas-manifest-path store action-key))
           (fan-dir (path-directory mp))
           (tmp (cas-next-tmp-path (CasStore-tmp-dir store) "man"))
           (manifest (CasManifest action-key entries meta))
           (payload (string->utf8
                     (call-with-output-string
                      (lambda (port)
                        (write (list +cas-manifest-magic+ action-key entries meta) port)
                        (newline port)))))
           (committed? #f))
      (cas-ensure-dir-sharded! store sh fan-dir)
      (unwind-protect
        (begin
          (cas-write-bytes-maybe-compressed! tmp payload)
          (ffi-cas-chmod tmp #o444)
          (rename-file tmp mp #t)
          (set! committed? #t)
          (with-lock (CasShard-mx sh)
            (lambda () (hash-put! (CasShard-man-cache sh) action-key manifest)))
;; optional write-through push to configured remote mirror AFTER local commit!
          (when (and write-through?
                     (CasStore-write-through? store)
                     (CasStore-remote-store store))
            (when +cas-push-manifest-hook+
              (let-values (((did? _n) (+cas-push-manifest-hook+ store (CasStore-remote-store store) action-key)))
                (when did?
                  (atomic-fxbox-fetch-add! (CasStore-remote-pushes-box store) 1 (memory-order relaxed))))))
          manifest)
        (unless committed?
          (cas-safe-unlink! tmp))
        (when (and committed?
                   (not lease)
                   (fx= (atomic-fxbox-ref (CasStore-active-leases store) (memory-order acquire)) 0)
                   (fx= (fxand (atomic-fxbox-fetch-add! +cas-unleased-publish-seq+ 1 (memory-order relaxed)) 31) 31))
          (cas-maybe-auto-gc! store))))))

(def (cas-lookup-manifest-local (store :- CasStore)
                                (action-key : :string)
                                lease: (lease #f))
  (unless (cas-valid-hex-key? action-key)
    (raise-bad-argument cas-lookup-manifest "valid hex action key" action-key))
  (when lease (cas-lease-pin! store lease action-key))
  (let* ((sh (cas-shard-for store action-key))
         (cached (with-lock (CasShard-mx sh)
                   (lambda () (hash-get (CasShard-man-cache sh) action-key))))
         (man
          (or cached
              (let ((mp (cas-manifest-path store action-key)))
                (if (not (file-exists? mp))
                  #f
                  (let ((data (cas-read-manifest-sexp mp)))
                    (if (and (pair? data)
                             (eq? (car data) +cas-manifest-magic+)
                             (fx= (length data) 4))
                      (let ((m (CasManifest (cadr data) (caddr data) (cadddr data))))
                        (with-lock (CasShard-mx sh)
                          (lambda () (hash-put! (CasShard-man-cache sh) action-key m)))
                        m)
                      #f)))))))
    (if (not man)
      #f
      ;; Verify every referenced blob is present and pin under lease (zero dangling manifests!).
      (let loop ((outs (CasManifest-outputs man)))
        (if (null? outs)
          (begin
            (atomic-fxbox-fetch-add! (CasStore-hits-box store) 1 (memory-order relaxed))
            man)
          (let* ((entry (car outs))
                 (dig (vector-ref entry 1)))
            (if (cas-entry-inline? entry)
              (if (string=? (hex-encode (cas-sha256-bytes (vector-ref entry 4))) dig)
                (loop (cdr outs))
                #f)
              (begin
                (when lease (cas-lease-pin! store lease dig))
                (if (cas-has-blob? store dig)
                  (loop (cdr outs))
                  #f)))))))))

;; (`inv_ReadThroughVerifiesBeforeLocalCommit`, `inv_TamperedRemoteNeverPoisonsLocal`):
;; Looks up `action-key` in local CAS; on local miss, if `remote-store` is configured,
;; transparently pulls & SHA-256-verifies all blobs into local CAS before publishing manifest!
(def (cas-lookup-manifest (store :- CasStore)
                          (action-key : :string)
                          lease: (lease #f))
  (or (cas-lookup-manifest-local store action-key lease: lease)
      (let ((remote (CasStore-remote-store store)))
        (if (not remote)
          #f
          (and +cas-pull-manifest-hook+
               (let-values (((pulled? _n) (+cas-pull-manifest-hook+ store remote action-key lease: lease)))
            (if pulled?
                (begin
                  (atomic-fxbox-fetch-add! (CasStore-remote-hits-box store) 1 (memory-order relaxed))
                  (cas-lookup-manifest-local store action-key lease: lease))
                #f)))))))

;;;----------------------------------------------------------------------------
;;; Zero-Copy Materialization (clonefile -> read-only hardlink -> copy, atomic tmp+rename)

;; Materialize a CAS blob into `dst-path` without ever mutating an existing hardlink target.
;; Mode: 'auto (clonefile -> hardlink -> copy), 'hardlink, or 'copy.
;; (`inv_WritableClonedStageNeverHardlinksCasBlob`): when `writable?` is `#t`,
;; materialize as writable (0644/0755) via APFS COW `clonefile(2)` or `copy-file`,
;; strictly skipping `link(2)` so persistent `.bundle-obj` stages never share an inode
;; with an immutable CAS blob or trigger EACCES on later incremental overwrites.
(def (cas-materialize-file! (store :- CasStore)
                            (digest : :string)
                            (dst-path : :string)
                            executable?: (executable? #f)
                            mode: (mode 'auto)
                            verify?: (verify? #f)
                            writable?: (writable? #f))
  (let ((bp (cas-blob-path store digest)))
    (unless (file-exists? bp)
      (raise-cas-missing-blob 'cas-materialize-file! digest))
    (let* ((gcz-len (ffi-cas-file-gcz1-raw-len bp))
           (compressed? (>= gcz-len 0)))
      (when (and verify? (not compressed?))
        (let* ((sz (file-info-size (file-info bp #t)))
               (actual (cas-sha256-file bp sz)))
          (unless (string=? actual digest)
            (raise-cas-digest-mismatch 'cas-materialize-file! digest actual))))
      (when (file-exists? bp)
        ;; Lightly refresh hot blob mtime (at most once per 60s) so actively reused
        ;; modules stay warm while deleted/renamed historical structures age out in LRU GC.
        (with-catch void
          (lambda ()
            (let ((now (time->seconds (current-time)))
                  (mt (time->seconds (file-info-last-modification-time (file-info bp #t)))))
              (when (> (- now mt) 60.0)
                (file-last-access-and-modification-times-set! bp))))))
      (let* ((dst-dir (path-directory dst-path))
             (_ (when (and (> (string-length dst-dir) 0) (not (file-exists? dst-dir)))
                  (with-catch
                   (lambda (exn)
                     (unless (file-exists? dst-dir) (raise exn)))
                   (lambda () (create-directory* dst-dir)))))
             (tmp (cas-next-tmp-path (if (> (string-length dst-dir) 0) dst-dir ".") "mat"))
             (fmode (if writable?
                      (if executable? #o755 #o644)
                      (if executable? #o555 #o444)))
             (done? #f))
        (unwind-protect
          (begin
            (cond
             (compressed?
              (let ((raw (read-file-u8vector bp)))
                (let-values (((decoded _gcz?) (cas-decode-bytes raw)))
                  (unless decoded
                    (raise-cas-digest-mismatch 'cas-materialize-file! digest "corrupt-gcz1"))
                  (when verify?
                    (let ((actual (hex-encode (cas-sha256-bytes decoded))))
                      (unless (string=? actual digest)
                        (raise-cas-digest-mismatch 'cas-materialize-file! digest actual))))
                  (call-with-output-file tmp
                    (lambda (port)
                      (write-subu8vector decoded 0 (u8vector-length decoded) port)))
                  (ffi-cas-chmod tmp fmode)
                  (atomic-fxbox-fetch-add! (CasStore-copy-box store) 1 (memory-order relaxed)))))
             ((and (eq? mode 'auto) (fx= (ffi-cas-clonefile bp tmp) 0))
              (ffi-cas-chmod tmp fmode)
              (atomic-fxbox-fetch-add! (CasStore-clone-box store) 1 (memory-order relaxed)))
             ((and (not writable?)
                   (or (eq? mode 'auto) (eq? mode 'hardlink))
                   (fx= (ffi-cas-link bp tmp) 0))
              ;; Blob is already read-only (0444/0555); do NOT chmod a hardlinked inode to writable!
              (atomic-fxbox-fetch-add! (CasStore-link-box store) 1 (memory-order relaxed)))
             (else
              (copy-file bp tmp)
              (ffi-cas-chmod tmp fmode)
              (atomic-fxbox-fetch-add! (CasStore-copy-box store) 1 (memory-order relaxed))))
            ;; Atomic rename replaces any existing dst inode cleanly (zero in-place CAS corruption!).
            (rename-file tmp dst-path #t)
            (set! done? #t)
            (atomic-fxbox-fetch-add! (CasStore-mat-box store) 1 (memory-order relaxed))
            dst-path)
          (unless done?
            (cas-safe-unlink! tmp)))))))

;; Materialize either a 5-vector inline output entry or a 4-vector blob-backed entry.
(def (cas-materialize-entry! (store :- CasStore)
                             entry
                             (dst-path : :string)
                             executable?: (executable?_ 'entry)
                             mode: (mode 'auto)
                             verify?: (verify? #f)
                             writable?: (writable? #f))
  (let ((exec? (if (eq? executable?_ 'entry)
                 (vector-ref entry 3)
                 (and executable?_ #t))))
    (if (cas-entry-inline? entry)
      (let ((dig (vector-ref entry 1))
            (bytes (vector-ref entry 4)))
        (when verify?
          (let ((actual (hex-encode (cas-sha256-bytes bytes))))
            (unless (string=? actual dig)
              (raise-cas-digest-mismatch 'cas-materialize-entry! dig actual))))
        (let* ((dst-dir (path-directory dst-path))
               (_ (when (and (> (string-length dst-dir) 0) (not (file-exists? dst-dir)))
                    (with-catch
                     (lambda (exn)
                       (unless (file-exists? dst-dir) (raise exn)))
                     (lambda () (create-directory* dst-dir)))))
               (tmp (cas-next-tmp-path (if (> (string-length dst-dir) 0) dst-dir ".") "mat"))
               (fmode (if writable?
                        (if exec? #o755 #o644)
                        (if exec? #o555 #o444)))
               (done? #f))
          (unwind-protect
            (begin
              (call-with-output-file tmp
                (lambda (port)
                  (write-subu8vector bytes 0 (u8vector-length bytes) port)))
              (ffi-cas-chmod tmp fmode)
              (rename-file tmp dst-path #t)
              (set! done? #t)
              (atomic-fxbox-fetch-add! (CasStore-mat-box store) 1 (memory-order relaxed))
              dst-path)
            (unless done?
              (cas-safe-unlink! tmp)))))
      (cas-materialize-file! store (vector-ref entry 1) dst-path
                             executable?: exec?
                             mode: mode verify?: verify? writable?: writable?))))

;; Classify manifest entry for strict causal materialization order:
;;   0 = sources/metadata/phase .scm / .ssxi.ss (written FIRST)
;;   1 = compiled .o1 native objects (written SECOND, after .scm)
;;   2 = .ssi / .ssib commit markers (written LAST)
(def (cas-entry-causal-rank rel)
  (let ((base (path-strip-directory rel)))
    (cond
     ((or (string-suffix? ".ssi" base) (string-suffix? ".ssib" base)) 2)
     ((let-values (((_s n) (parse-any-compiled-object-filename base))) (and n #t)) 1)
     (else 0))))

;; Materialize all outputs of a CasManifest into `target-dir` under an active lease,
;; with per-module kernel-reclaimed `flock(2)`, fail-closed L2 pre-purge of higher `.o2+`
;; (and shadowed standalone `.oN` on `.scm`-only manifests), trustable L1 digest-skip
;; calibration, and strict causal write order (`scm -> .o1 -> .ssi`) + post-verify.
(def (cas-materialize-manifest! (store :- CasStore)
                                (manifest :- CasManifest)
                                (target-dir : :string)
                                mode: (mode 'auto)
                                verify?: (verify? #f))
  (cas-with-lease
   store
   (lambda (lease)
     (cas-lease-pin! store lease (CasManifest-action-key manifest))
     (let ((outs (CasManifest-outputs manifest))
           (groups (make-hash-table-string))
           (result-tbl (make-hash-table-string)))
       (for-each
        (lambda (entry)
          (unless (cas-entry-inline? entry)
            (cas-lease-pin! store lease (vector-ref entry 1)))
          (let* ((rel (vector-ref entry 0))
                 (dst (path-expand rel target-dir))
                 (lpath (module-commit-lock-path dst)))
            (hash-put! groups lpath (cons (cons dst entry) (or (hash-get groups lpath) '())))))
        outs)
       ;; Acquire per-module locks in canonical sorted order (deadlock-free!)
       (let ((lock-paths (list-sort string<? (hash-keys groups)))
             (l1-match? +cas-l1-digest-matches?-hook+)
             (l1-rec! +cas-l1-record-digest!-hook+))
         (for-each
          (lambda (lpath)
            (let* ((items (reverse (hash-get groups lpath)))
                   (ordered (list-sort
                             (lambda (a b)
                               (let ((ra (cas-entry-causal-rank (vector-ref (cdr a) 0)))
                                     (rb (cas-entry-causal-rank (vector-ref (cdr b) 0))))
                                 (if (fx= ra rb)
                                   (string<? (vector-ref (cdr a) 0) (vector-ref (cdr b) 0))
                                   (fx< ra rb))))
                             items)))
              (with-module-commit-lock! lpath
                (lambda ()
                  ;; Index `.o1` and `.scm` stems in this module group
                  (let ((obj-bases (make-hash-table-string))
                        (scm-bases (make-hash-table-string))
                        (tainted-bases (make-hash-table-string))
                        (scm-matched-bases (make-hash-table-string)))
                    (for-each
                     (lambda (it)
                       (let* ((dst (car it))
                              (rel (vector-ref (cdr it) 0))
                              (base-name (path-strip-directory dst)))
                         (let-values (((stem n) (parse-any-compiled-object-filename base-name)))
                           (if n
                             (let ((abs-base (path-expand stem (path-directory dst))))
                               (hash-put! obj-bases abs-base (cons n (cdr it))))
                             (when (string-suffix? ".scm" base-name)
                               (let ((abs-base (path-strip-extension dst)))
                                 (hash-put! scm-bases abs-base (cdr it))))))))
                     ordered)
                    ;; L2 Pre-Purge strictly BEFORE writing (fail-closed):
                    ;;   1) If ANY `.o2+` exists for an `.o1` stem -> tainted! Purge ALL `.o<digits>`
                    ;;      (including `.o1`!) so a tainted `.o1` can never survive a crash or fool rt-cutoff?.
                    ;;   2) For `.scm` stems WITHOUT a corresponding `.o1` in this manifest (Zero-C / bundle),
                    ;;      purge ALL standalone `.o<digits>`.
                    (hash-for-each
                     (lambda (abs-base n-entry)
                       (let* ((n (car n-entry))
                              (scm-entry (hash-get scm-bases abs-base))
                              (scm-path (string-append abs-base ".scm"))
                              (scm-ok? (or (not scm-entry)
                                           (and l1-match?
                                                (not verify?)
                                                (l1-match? store scm-path (vector-ref scm-entry 1))))))
                         (when scm-ok?
                           (hash-put! scm-matched-bases abs-base #t))
                         (if (or (has-higher-compiled-object? abs-base)
                                 (not scm-ok?))
                           (begin
                             (hash-put! tainted-bases abs-base #t)
                             (delete-all-compiled-objects! abs-base #f))
                           (delete-all-compiled-objects! abs-base n))))
                     obj-bases)
                    (hash-for-each
                     (lambda (abs-base _scm-entry)
                       (unless (hash-get obj-bases abs-base)
                         (delete-all-compiled-objects! abs-base #f)))
                     scm-bases)
                    ;; Strict Causal Materialization (scm -> .o1 -> .ssi):
                    (for-each
                     (lambda (it)
                       (let* ((dst (car it))
                              (entry (cdr it))
                              (rel (vector-ref entry 0))
                              (dig (vector-ref entry 1))
                              (base-name (path-strip-directory dst)))
                         (let-values (((stem n) (parse-any-compiled-object-filename base-name)))
                           (let* ((abs-base (and n (path-expand stem (path-directory dst))))
                                  (tainted? (and abs-base (hash-get tainted-bases abs-base)))
                                  (l1-skip? (and (not verify?)
                                                 (not tainted?)
                                                 l1-match?
                                                 (l1-match? store dst dig))))
                             (if l1-skip?
                               (begin
                                 ;; Preserve causal mtime monotonicity when L1 skips `.o1` write!
                                 (when (and abs-base (file-exists? (string-append abs-base ".scm")))
                                   (let ((scm-p (string-append abs-base ".scm")))
                                     (when (with-catch (lambda (_) #f)
                                             (lambda ()
                                               (> (time->seconds (file-info-last-modification-time (file-info scm-p #t)))
                                                  (time->seconds (file-info-last-modification-time (file-info dst #t))))))
                                       (with-catch void (lambda () (file-last-access-and-modification-times-set! dst))))))
                                 (hash-put! result-tbl rel dst))
                               (begin
                                 (cas-materialize-entry! store entry dst mode: mode verify?: verify?)
                                 (when l1-rec!
                                   (l1-rec! store dst dig))
                                 (hash-put! result-tbl rel dst)))))))
                     ordered)
                    ;; Post-Verify: ensure no `.o2+` remains for any stem in this group
                    (hash-for-each
                     (lambda (abs-base n-entry)
                       (when (has-higher-compiled-object? abs-base)
                         (delete-all-compiled-objects! abs-base (car n-entry))))
                     obj-bases))))))
          lock-paths))
       (map (lambda (entry) (hash-ref result-tbl (vector-ref entry 0))) outs)))))

;;;----------------------------------------------------------------------------
;;; Lease-Protected LRU Garbage Collector (inv_LeaseProtectedGC)

(def (cas-collect-files-under root)
  (let ((acc '()))
    (when (file-exists? root)
      (for-each
       (lambda (sub)
         (let ((sub-path (path-expand sub root)))
           (when (and (file-exists? sub-path)
                      (eq? (file-info-type (file-info sub-path #f)) 'directory))
             (for-each
              (lambda (fname)
                (let ((fp (path-expand fname sub-path)))
                  (with-catch
                   (lambda (exn)
                     (unless (no-such-file-or-directory-exception? exn)
                       (raise exn)))
                   (lambda ()
                     (let ((fi (file-info fp #f)))
                       (when (eq? (file-info-type fi) 'regular)
                         (set! acc (cons (vector fp
                                                 fname
                                                 (file-info-size fi)
                                                 (time->seconds (file-info-last-modification-time fi)))
                                         acc))))))))
              (directory-files sub-path)))))
       (directory-files root)))
    acc))

;; Reclaim unleased CAS blobs & manifests oldest-mtime-first until total bytes <= max-bytes
;; (and/or remove entries older than max-age-sec). NEVER deletes any entry while any active
;; lease pins it (or when active-leases > 0 and respect-any-lease? is #t).
;; Returns (list reclaimed-blobs: N reclaimed-bytes: B remaining-bytes: R).
(def (cas-gc! (store :- CasStore)
              max-bytes: (max-bytes #f)
              max-age-sec: (max-age-sec #f)
              respect-any-lease?: (respect-any-lease? #t))
  (let* ((now (time->seconds (current-time)))
         (pinned-set (make-hash-table-string))
         (any-active? #f))
    (with-lock (CasStore-lease-mx store)
      (lambda ()
        (set! any-active? (fx> (atomic-fxbox-ref (CasStore-active-leases store) (memory-order acquire)) 0))
        (hash-for-each
         (lambda (_id lease)
           (for-each
            (lambda (k) (hash-put! pinned-set k #t))
            (CasLease-pinned lease)))
         (CasStore-leases store))))
    (if (and respect-any-lease? any-active?)
;; Strict safety: active lease present -> defer sweep cleanly!
      (list reclaimed-blobs: 0 reclaimed-bytes: 0 deferred-by-lease?: #t)
      (let* ((blobs (list-sort (lambda (a b) (< (vector-ref a 3) (vector-ref b 3)))
                               (cas-collect-files-under (CasStore-blobs-dir store))))
             (total-bytes (foldl (lambda (b acc) (+ acc (vector-ref b 2))) 0 blobs))
             (reclaimed-blobs 0)
             (reclaimed-bytes 0)
             (deleted-digests (make-hash-table-string)))
        (for-each
         (lambda (b)
           (let* ((fp (vector-ref b 0))
                  (dig (vector-ref b 1))
                  (sz (vector-ref b 2))
                  (mt (vector-ref b 3))
                  (over-budget? (and max-bytes (> (- total-bytes reclaimed-bytes) max-bytes)))
                  (too-old? (and max-age-sec (> (- now mt) max-age-sec))))
             (when (and (or over-budget? too-old?)
                        (not (hash-get pinned-set dig)))
               ;; Re-check lease table right before unlink!
               (let ((still-pinned?
                      (with-lock (CasStore-lease-mx store)
                        (lambda ()
                          (and respect-any-lease?
                               (fx> (atomic-fxbox-ref (CasStore-active-leases store) (memory-order acquire)) 0))))))
                 (unless still-pinned?
                   (let ((sh (cas-shard-for store dig)))
                     (with-lock (CasShard-mx sh)
                       (lambda () (hash-remove! (CasShard-blob-set sh) dig))))
                   (cas-safe-unlink! fp)
                   (hash-put! deleted-digests dig #t)
                   (set! reclaimed-blobs (fx+ reclaimed-blobs 1))
                   (set! reclaimed-bytes (+ reclaimed-bytes sz)))))))
         blobs)
        ;; Also sweep any manifest referencing a reclaimed blob (preserving inv_NoDanglingManifest!)
        ;; or exceeding max-age-sec / remaining budget for inline-only manifests.
        (let* ((manifests (list-sort (lambda (a b) (< (vector-ref a 3) (vector-ref b 3)))
                                     (cas-collect-files-under (CasStore-manifests-dir store))))
               (man-bytes (foldl (lambda (m acc) (+ acc (vector-ref m 2))) 0 manifests))
               (man-freed 0)
               (man-budget (and max-bytes (min max-bytes (max 1 (quotient max-bytes 4))))))
          (for-each
           (lambda (m)
             (let* ((mp (vector-ref m 0))
                    (fname (vector-ref m 1))
                    (msz (vector-ref m 2))
                    (mt (vector-ref m 3))
                    (akey (if (and (> (string-length fname) 5)
                                   (string=? (substring fname (- (string-length fname) 5) (string-length fname)) ".sexp"))
                            (substring fname 0 (- (string-length fname) 5))
                            fname)))
               (unless (hash-get pinned-set akey)
                 (let* ((too-old? (and max-age-sec (> (- now mt) max-age-sec)))
                        (over-man? (and man-budget (> (- man-bytes man-freed) man-budget)))
                        (dangling?
                         (and (fx> reclaimed-blobs 0)
                              (let ((data (cas-read-manifest-sexp mp)))
                                (or (not (and (pair? data)
                                              (eq? (car data) +cas-manifest-magic+)
                                              (fx= (length data) 4)))
                                    (ormap (lambda (e)
                                             (and (not (cas-entry-inline? e))
                                                  (hash-get deleted-digests (vector-ref e 1))))
                                           (caddr data)))))))
                   (when (or dangling? too-old? over-man?)
                     (let ((sh (cas-shard-for store akey)))
                       (with-lock (CasShard-mx sh)
                         (lambda () (hash-remove! (CasShard-man-cache sh) akey))))
                     (cas-safe-unlink! mp)
                     (set! man-freed (+ man-freed msz)))))))
           manifests)
          ;; Keep auxiliary CAS metadata stores (`pkg-snapshots/` and `stat-cache/`)
          ;; bounded proportionally under the same LRU GC policy.
          (let ((aux-cap (and max-bytes (min max-bytes (max 1 (quotient max-bytes 10)))))
                (aux-freed 0))
            (for-each
             (lambda (sub)
               (let ((sdir (path-expand sub (CasStore-root store))))
                 (when (and (file-exists? sdir)
                            (eq? (file-info-type (file-info sdir #f)) 'directory))
                   (let-values (((f1 _r1) (cas-gc-flat-dir! sdir aux-cap max-age-sec)))
                     (set! aux-freed (+ aux-freed f1)))
                   (let* ((sharded (list-sort (lambda (a b) (< (vector-ref a 3) (vector-ref b 3)))
                                              (cas-collect-files-under sdir)))
                          (stot (foldl (lambda (x acc) (+ acc (vector-ref x 2))) 0 sharded))
                          (sfreed 0))
                     (for-each
                      (lambda (x)
                        (when (or (and aux-cap (> (- stot sfreed) aux-cap))
                                  (and max-age-sec (> (- now (vector-ref x 3)) max-age-sec)))
                          (cas-safe-unlink! (vector-ref x 0))
                          (set! sfreed (+ sfreed (vector-ref x 2)))))
                      sharded)
                     (set! aux-freed (+ aux-freed sfreed))))))
             '("pkg-snapshots" "stat-cache"))
            (atomic-fxbox-fetch-add! (CasStore-gc-blobs-box store) reclaimed-blobs (memory-order relaxed))
            (atomic-fxbox-fetch-add! (CasStore-gc-bytes-box store) (+ reclaimed-bytes man-freed aux-freed) (memory-order relaxed))
            (list reclaimed-blobs: reclaimed-blobs
                  reclaimed-bytes: (+ reclaimed-bytes man-freed aux-freed)
                  remaining-bytes: (- total-bytes reclaimed-bytes)
                  deferred-by-lease?: #f)))))))


(def (cas-stats (store :- CasStore))
  (list root: (CasStore-root store)
        active-leases: (atomic-fxbox-ref (CasStore-active-leases store) (memory-order acquire))
        puts: (atomic-fxbox-ref (CasStore-puts-box store) (memory-order acquire))
        hits: (atomic-fxbox-ref (CasStore-hits-box store) (memory-order acquire))
        materializations: (atomic-fxbox-ref (CasStore-mat-box store) (memory-order acquire))
        clonefile-hits: (atomic-fxbox-ref (CasStore-clone-box store) (memory-order acquire))
        hardlink-hits: (atomic-fxbox-ref (CasStore-link-box store) (memory-order acquire))
        copy-fallbacks: (atomic-fxbox-ref (CasStore-copy-box store) (memory-order acquire))
        gc-reclaimed-blobs: (atomic-fxbox-ref (CasStore-gc-blobs-box store) (memory-order acquire))
        gc-reclaimed-bytes: (atomic-fxbox-ref (CasStore-gc-bytes-box store) (memory-order acquire))
        remote-hits: (atomic-fxbox-ref (CasStore-remote-hits-box store) (memory-order acquire))
        remote-pushes: (atomic-fxbox-ref (CasStore-remote-pushes-box store) (memory-order acquire))))


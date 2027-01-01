;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Typed Generational Content-Addressed Store:
;;;   - Two-Generation Manifest Tiers (`nursery` for ephemeral drafts,
;;;     `tenured` for promoted / multi-worktree / clean package artifacts)
;;;   - Deduplicated Immutable Blob Store (`blobs/<2hex>/<sha256>`) + <=2 KiB Inline
;;;   - Native `def-C-lambda` Zero-Copy Materialization (`clonefile` / `link` / copy)
;;;   - OS-Level Cross-Process PID Leases + Fail-Open Eviction + Worktree-Rooted Bucket GC

(import :std/error
        :std/misc/ports
        :std/string/misc
        :std/string/path
        :std/sync/atomic
        :std/sync/mutex-guard
        ./toolchain)
(export
  ffi-cas-chmod
  ffi-cas-link
  ffi-cas-clonefile
  ffi-cas-is-executable
  ffi-cas-stat-sig
  ffi-cas-touch-now
  ffi-cas-u8-s64-ref
  ffi-cas-scan-markers
  ffi-cas-pid-alive
  ffi-cas-phys-memory
  cas-physical-memory
  cas-call-with-build-lock
  cas-touch-file-now!
  +cas-manifest-magic+
  +cas-inline-max-bytes+
  CasDigestMismatchError CasDigestMismatchError?
  CasMissingBlobError CasMissingBlobError?
  CasConflictMarkerError CasConflictMarkerError?
  raise-cas-conflict-marker
  CasManifest CasManifest?
  CasManifest-action-key
  CasManifest-outputs
  CasManifest-meta
  CasManifest-tier
  CasLease CasLease?
  CasStore CasStore?
  CasStore-root
  cas-store-observe-clock!
  cas-store-clock-skewed?
  cas-store-mark-clock-skewed!
  cas-store-stat-sig-trustable?
  cas-mode
  cas-refresh-mode?
  cas-disabled-by-env?
  default-cas-dir
  open-cas-store
  cas-store-root
  cas-valid-hex-key?
  cas-blob-path
  cas-manifest-path
  cas-has-blob?
  cas-evict-blob!
  cas-evict-manifest!
  cas-quarantine-toolchain-scope!
  cas-quarantine-workspace-scope!
  cas-record-toolchain-fault!
  cas-reset-toolchain-faults!
  cas-quarantine-grace-seconds
  cas-purge-quarantine!
  cas-gc-min-age-seconds
  cas-put-bytes!
  cas-put-file!
  cas-get-bytes
  cas-entry-inline?
  cas-entry-bytes
  cas-publish-manifest!
  cas-lookup-manifest
  cas-promote-manifest!
  cas-materialize-file!
  cas-materialize-entry!
  cas-verify-manifest-entries!
  cas-materialize-manifest!
  cas-atomic-place-file!
  cas-acquire-lease!
  cas-lease-pin!
  cas-lease-pin-many!
  cas-release-lease!
  cas-with-lease
  cas-prune-dead-leases!
  cas-prune-dead-tmp!
  cas-worktree-root-path
  cas-register-worktree-roots!
  cas-prune-dead-worktree-roots!
  cas-gc-incremental!
  cas-gc!
  cas-stats)

;;;----------------------------------------------------------------------------
;;; Typed C FFI Primitives (`def-C-lambda`)

(cond-expand
  (,(compilation-target? C)
   (import :std/ffi)
   (C-ffi-macrology)
   (C-include "<errno.h>"
              "<fcntl.h>"
              "<signal.h>"
              "<stdint.h>"
              "<string.h>"
              "<sys/stat.h>"
              "<unistd.h>")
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
  if (stat(path, &st) != 0) return 0;
  return (st.st_mode & 0111) ? 1 : 0;
}

static int ffi_cas_touch_now(const char *path)
{
  return (utimensat(AT_FDCWD, path, NULL, 0) == 0) ? 0 : -errno;
}

static int ffi_cas_stat_sig(const char *path, ___SCMOBJ out_u8)
{
  struct stat st;
  int64_t fields[7];
  if (U8_LEN(out_u8) < 56) return -EINVAL;
  if (stat(path, &st) != 0) return -errno;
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
  if (idx < 0 || (size_t)((idx + 1) * 8) > (size_t)U8_LEN(bv)) return 0;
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

static int ffi_cas_has_any_io(const unsigned char *buf, size_t len)
{
  static const char *const io_needles[] = {
    "open-input-file", "call-with-input-file", "read-file-string",
    "read-file-u8vector", "read-file-lines", "directory-files",
    "open-process", "run-process", "getenv", "get-environment-variable",
    "os-environ", "current-time", "this-source-file", "this-source-directory"
  };
  for (size_t i = 0; i < sizeof(io_needles) / sizeof(io_needles[0]); i++) {
    if (ffi_cas_memmem(buf, len, io_needles[i], strlen(io_needles[i])) != NULL) {
      return 1;
    }
  }
  return 0;
}

static int ffi_cas_scan_markers(___SCMOBJ bv, int mode)
{
  const unsigned char *buf = U8_DATA(bv);
  size_t len = (size_t)U8_LEN(bv);
  if (mode == 0) {
    static const char *const c_needles[] = {
      "(c-declare", "(##c-declare", "(C-declare", "(C-include",
      "(c-initialize", "(##c-initialize", "(C-initialize",
      "(c-define", "(##c-define", "(c-lambda", "(##c-lambda",
      "(##meta-info", "(meta-info"
    };
    for (size_t i = 0; i < sizeof(c_needles) / sizeof(c_needles[0]); i++) {
      if (ffi_cas_memmem(buf, len, c_needles[i], strlen(c_needles[i])) != NULL) {
        return 1;
      }
    }
    return 0;
  } else if (mode == 1) {
    static const char *const always_nh[] = {
      "this-source-file", "this-source-directory", "def-C-header", ":std/C/import"
    };
    for (size_t i = 0; i < sizeof(always_nh) / sizeof(always_nh[0]); i++) {
      if (ffi_cas_memmem(buf, len, always_nh[i], strlen(always_nh[i])) != NULL) {
        return 1;
      }
    }
    static const char *const syn_needles[] = {
      "begin-syntax", "defsyntax", "defmacro", "define-syntax", "for-syntax"
    };
    int has_syn = 0;
    for (size_t i = 0; i < sizeof(syn_needles) / sizeof(syn_needles[0]); i++) {
      if (ffi_cas_memmem(buf, len, syn_needles[i], strlen(syn_needles[i])) != NULL) {
        has_syn = 1;
        break;
      }
    }
    if (!has_syn) return 0;
    return ffi_cas_has_any_io(buf, len);
  } else if (mode == 2) {
    return ffi_cas_has_any_io(buf, len);
  } else if (mode == 3) {
    /* Line-leading Git merge-conflict markers: <<<<<<< , =======, >>>>>>> */
    for (size_t i = 0; i < len; i++) {
      if (i == 0 || buf[i - 1] == '\n') {
        size_t rem = len - i;
        if ((rem >= 8 && memcmp(buf + i, "<<<<<<< ", 8) == 0) ||
            (rem >= 8 && memcmp(buf + i, ">>>>>>> ", 8) == 0) ||
            (rem >= 7 && memcmp(buf + i, "=======", 7) == 0 &&
             (rem == 7 || buf[i + 7] == '\n' || buf[i + 7] == '\r' || buf[i + 7] == ' '))) {
          return 1;
        }
      }
    }
    return 0;
  }
  return 0;
}

static int ffi_cas_pid_alive(int pid)
{
  if (pid <= 0) return 0;
#ifdef _WIN32
  return 1;
#else
  if (kill((pid_t)pid, 0) == 0) return 1;
  return (errno == EPERM) ? 1 : 0;
#endif
}

static int64_t ffi_cas_phys_memory(void)
{
#if defined(_SC_PHYS_PAGES) && defined(_SC_PAGESIZE)
  long pages = sysconf(_SC_PHYS_PAGES);
  long psize = sysconf(_SC_PAGESIZE);
  if (pages > 0 && psize > 0) {
    return (int64_t)pages * (int64_t)psize;
  }
#endif
  return 0;
}
END-C
   )

   (def-C-lambda (ffi-cas-chmod (path : UTF-8-string) (mode : int)) => int
     "ffi_cas_chmod")
   (def-C-lambda (ffi-cas-link (src : UTF-8-string) (dst : UTF-8-string)) => int
     "ffi_cas_link")
   (def-C-lambda (ffi-cas-clonefile (src : UTF-8-string) (dst : UTF-8-string)) => int
     "ffi_cas_clonefile")
   (def-C-lambda (ffi-cas-is-executable (path : UTF-8-string)) => int
     "ffi_cas_is_executable")
   (def-C-lambda (ffi-cas-stat-sig (path : UTF-8-string) (out : scheme-object)) => int
     "ffi_cas_stat_sig")
   (def-C-lambda (ffi-cas-touch-now (path : UTF-8-string)) => int
     "ffi_cas_touch_now")
   (def-C-lambda (ffi-cas-u8-s64-ref (bv : scheme-object) (idx : int)) => int64
     "ffi_cas_u8_s64_ref")
   (def-C-lambda (ffi-cas-scan-markers (bv : scheme-object) (mode : int)) => int
     "ffi_cas_scan_markers")
   (def-C-lambda (ffi-cas-pid-alive (pid : int)) => int
     "ffi_cas_pid_alive")
   (def-C-lambda (ffi-cas-phys-memory) => int64
     "ffi_cas_phys_memory")))

(def (cas-physical-memory)
  => (Maybe :integer)
  (let (mem (ffi-cas-phys-memory))
    (and (> mem 0) mem)))

;; Native POSIX `flock` build directory lock (zero `/bin/sh` + `lockf` fork overhead).
;; Re-entrant for nested same-thread calls on the same canonical lock path while
;; preserving strict mutual exclusion across distinct threads and OS processes.
(def current-held-build-locks (make-parameter '()))

(def (cas-call-with-build-lock (directory   : :string)
                               (build       : :procedure)
                               (timeout-sec : :integer := 0))
  (let* ((lock-dir   (path-expand ".make" (path-expand directory)))
         (lock-file  (path-expand "lock" lock-dir))
         (owner-file (path-expand "lock.owner" lock-dir)))
    (create-directory* lock-dir)
    (let* ((norm-lock (with-catch (lambda (_) lock-file)
                        (lambda () (path-normalize lock-file))))
           (held      (current-held-build-locks)))
      (if (member norm-lock held)
        (build)
        (let ((acquired? #f))
          (with-catch
           (lambda (e)
             (if acquired?
               (raise e)
               (let (owner-pid (with-catch (lambda (_) #f)
                                 (lambda ()
                                   (and (file-exists? owner-file)
                                        (let (ln (call-with-input-file owner-file read-line))
                                          (and (string? ln) (not (string-empty? ln)) ln))))))
                 (error "Cannot acquire build directory lock"
                        directory
                        1
                        owner-pid: owner-pid
                        hint: "set GERBIL_BUILD_LOCK_TIMEOUT=60 or use an isolated libdir"))))
           (lambda ()
             (cas-with-file-lock lock-file
               (lambda ()
                 (set! acquired? #t)
                 (with-catch void
                   (lambda ()
                     (call-with-output-file owner-file
                       (lambda (p) (display (cas-getpid) p) (newline p)))))
                 (unwind-protect
                   (parameterize ((current-held-build-locks (cons norm-lock held)))
                     (build))
                   (with-catch void (lambda () (when (file-exists? owner-file) (delete-file owner-file))))))
               timeout-sec))))))))

;;;----------------------------------------------------------------------------
;;; Constants, Errors & Typed Structs

(def +cas-manifest-magic+ 'gerbil-cas-manifest)
(def +cas-shards+ 16)
(def +cas-shard-mask+ 15)
(def +cas-inline-max-bytes+ 2048)
(def +cas-default-nursery-max-mb+ 128)
(def +cas-default-tenured-max-mb+ 512)
(def +cas-tmp-seq+       (make-padded-atomic-fxbox 0))
(def +cas-lease-seq+     (make-padded-atomic-fxbox 0))
(def +cas-gc-cursor+     (make-padded-atomic-fxbox 0))
(def +cas-publish-ticks+ (make-padded-atomic-fxbox 0))

(deferror-class CasDigestMismatchError ())
(deferror-class CasMissingBlobError ())
(deferror-class CasConflictMarkerError ())

(def (raise-cas-conflict-marker where (srcpath : :string))
  (raise (CasConflictMarkerError "Unresolved git merge-conflict markers in source file"
                                 where: where
                                 irritants: [srcpath])))

(def (raise-cas-digest-mismatch where (expected : :string) (actual : :string))
  (raise (CasDigestMismatchError "CAS SHA-256 digest mismatch"
                                 where: where
                                 irritants: [expected actual])))

(def (raise-cas-missing-blob where (digest : :string))
  (raise (CasMissingBlobError "CAS referenced blob missing"
                              where: where
                              irritants: [digest])))

(defstruct CasManifest
  ((action-key :- :string)
   (outputs    :- List)     ; vector #(rel-path digest size exec? [inline-u8vector])
   (meta       :- List)
   (tier       :- :symbol)) ; 'nursery | 'tenured
  transparent: #t final: #t)

(defstruct CasShard
  ((mx        :- :mutex)
   (blob-set  :- HashTable)
   (blob-sigs :- HashTable)
   (man-cache :- HashTable)
   (dir-set   :- HashTable))
  final: #t)

(defstruct CasLease
  ((id      :- :fixnum)
   (pinned  :- HashTable)
   (mx      :- :mutex)
   (os-path :? :string))
  final: #t)

(defstruct CasStore
  ((root              :- :string)
   (blobs-dir         :- :string)
   (nursery-dir       :- :string)
   (tenured-dir       :- :string)
   (roots-dir         :- :string)
   (leases-dir        :- :string)
   (quarantine-dir    :- :string)
   (tmp-dir           :- :string)
   (shards            :- :vector)
   (lease-mx          :- :mutex)
   (leases            :- HashTable)
   (active-leases     :- AtomicFxBox)
   (tc-fault-mx       :- :mutex)
   (tc-faults         :- HashTable)
   (clock-mx          :- :mutex)
   (clock-hwm         :- :box)
   (clock-skewed?     :- :box)
   (hits-box          :- AtomicFxBox)
   (promotions-box    :- AtomicFxBox)
   (put-box           :- AtomicFxBox)
   (dedup-box         :- AtomicFxBox)
   (mat-box           :- AtomicFxBox)
   (clone-box         :- AtomicFxBox)
   (link-box          :- AtomicFxBox)
   (copy-box          :- AtomicFxBox)
   (heals-box         :- AtomicFxBox)
   (drifts-box        :- AtomicFxBox)
   (quarantines-box   :- AtomicFxBox)
   (nursery-max-bytes :- :integer)
   (tenured-max-bytes :- :integer))
  final: #t)

;;;----------------------------------------------------------------------------
;;; Store Initialization & Sharding Helpers

(def (cas-mode)
  => :symbol
  (let (v (getenv "GERBIL_CAS" #f))
    (cond
     ((not v) 'on)
     ((member (string-downcase v) '("0" "false" "no" "off")) 'off)
     ((member (string-downcase v) '("refresh" "recompute" "verify")) 'refresh)
     (else 'on))))

(def (cas-refresh-mode?)
  => :boolean
  (eq? (cas-mode) 'refresh))

(def (cas-disabled-by-env?)
  => :boolean
  (eq? (cas-mode) 'off))

(def (cas-touch-file-now! (path : :string))
  => :void
  (ffi-cas-touch-now path)
  (void))

(def (writable-dir? (dir : :string))
  => :boolean
  (:- (with-catch
       (lambda (_) #f)
       (lambda ()
         (create-directory* dir)
         (let (probe (path-expand (string-append ".probe." (number->string (cas-getpid))) dir))
           (write-file-string probe "")
           (delete-file probe)
           #t)))
      :boolean))

(def (default-cas-dir (override :? :string := #f))
  => :string
  (cond
   ((and override (not (string-empty? override)))
    (create-directory* override)
    (path-normalize override))
   ((getenv "GERBIL_CAS_DIR" #f)
    => (lambda (d)
         (when (string-empty? d)
           (error "GERBIL_CAS_DIR is empty"))
         (create-directory* d)
         (path-normalize d)))
   ((getenv "XDG_CACHE_HOME" #f)
    => (lambda (xdg)
         (if (string-empty? xdg)
           (let (global-dir (path-expand "~/.gerbil/cas"))
             (create-directory* global-dir)
             (path-normalize global-dir))
           (let (d (path-expand "gerbil/cas" xdg))
             (create-directory* d)
             (path-normalize d)))))
   (else
    (let (global-dir (path-expand "~/.gerbil/cas"))
      (if (writable-dir? global-dir)
        (path-normalize global-dir)
        (let (local-dir (path-expand "cas" (gerbil-path)))
          (create-directory* local-dir)
          (path-normalize local-dir)))))))

(def (env-mb-bytes (var : :string) (default-mb : :integer))
  => :integer
  (let* ((raw (getenv var #f))
         (n (and raw (string->number raw))))
    (: (* (if (and n (exact-integer? n) (> n 0)) n default-mb) 1024 1024)
       :integer)))

(def +open-stores-mx+ (make-mutex 'cas-open-stores))
(def +open-stores+ (make-hash-table))

(def (open-cas-store (root-override :? :string := #f))
  => CasStore
  (let (root (default-cas-dir root-override))
    (:- (with-deferred-mutex +open-stores-mx+
          (or (hash-get +open-stores+ root)
              (let* ((blobs-dir      (path-expand "blobs" root))
                     (nursery-dir    (path-expand "manifests/nursery" root))
                     (tenured-dir    (path-expand "manifests/tenured" root))
                     (roots-dir      (path-expand "roots" root))
                     (leases-dir     (path-expand "leases" root))
                     (quarantine-dir (path-expand "quarantine" root))
                     (tmp-dir        (path-expand "tmp" root))
                     (shards         (make-vector +cas-shards+ #f)))
                (for-each create-directory* [blobs-dir nursery-dir tenured-dir roots-dir leases-dir quarantine-dir tmp-dir])
                (let lp ((i 0 :- :fixnum))
                  (when (fx< i +cas-shards+)
                    (vector-set! shards i
                                 (CasShard (make-mutex 'cas-shard)
                                           (make-hash-table)
                                           (make-hash-table)
                                           (make-hash-table)
                                           (make-hash-table)))
                    (lp (fx1+ i))))
                (let (st (CasStore root blobs-dir nursery-dir tenured-dir roots-dir leases-dir quarantine-dir tmp-dir
                                   shards (make-mutex 'cas-leases) (make-hash-table-eq)
                                   (make-padded-atomic-fxbox 0)
                                   (make-mutex 'cas-tc-faults) (make-hash-table)
                                   (make-mutex 'cas-clock)
                                   (box (time->seconds (current-time)))
                                   (box #f)
                                   (make-padded-atomic-fxbox 0) (make-padded-atomic-fxbox 0)
                                   (make-padded-atomic-fxbox 0) (make-padded-atomic-fxbox 0)
                                   (make-padded-atomic-fxbox 0) (make-padded-atomic-fxbox 0)
                                   (make-padded-atomic-fxbox 0) (make-padded-atomic-fxbox 0)
                                   (make-padded-atomic-fxbox 0) (make-padded-atomic-fxbox 0)
                                   (make-padded-atomic-fxbox 0)
                                   (env-mb-bytes "GERBIL_CAS_NURSERY_MB" +cas-default-nursery-max-mb+)
                                   (env-mb-bytes "GERBIL_CAS_TENURED_MB" +cas-default-tenured-max-mb+)))
                  (hash-put! +open-stores+ root st)
                  st))))
        CasStore)))

(def (cas-store-root (store : CasStore))
  => :string
  store.root)

(def (hex-nibble (ch : :char))
  => (Maybe :fixnum)
  (cond
   ((and (char>=? ch #\0) (char<=? ch #\9))
    (fx- (char->integer ch) (char->integer #\0)))
   ((and (char>=? ch #\a) (char<=? ch #\f))
    (fx+ 10 (fx- (char->integer ch) (char->integer #\a))))
   (else #f)))

(def (cas-valid-hex-key? (s : :string))
  => :boolean
  (let (len (string-length s))
    (:- (and (fx= len 64)
             (let lp ((i 0 :- :fixnum))
               (or (fx= i len)
                   (and (hex-nibble (string-ref s i))
                        (lp (fx1+ i))))))
        :boolean)))

(def (cas-shard-for (store : CasStore) (key : :string))
  => CasShard
  (let (idx (fxand (or (hex-nibble (string-ref key 0)) 0) +cas-shard-mask+))
    (:- (vector-ref store.shards idx) CasShard)))

(def (ensure-shard-dir! (sh : CasShard) (dir : :string))
  => :void
  (unless (with-deferred-mutex sh.mx (hash-get sh.dir-set dir))
    (create-directory* dir)
    (with-deferred-mutex sh.mx (hash-put! sh.dir-set dir #t)))
  (void))

(def (cas-blob-path (store : CasStore) (digest : :string))
  => :string
  (path-expand digest (path-expand (substring digest 0 2) store.blobs-dir)))

(def (cas-manifest-path (store      : CasStore)
                        (action-key : :string)
                        (tier       : :symbol := 'tenured))
  => :string
  (let (base (if (eq? tier 'nursery) store.nursery-dir store.tenured-dir))
    (path-expand (string-append action-key ".sexp")
                 (path-expand (substring action-key 0 2) base))))

(def (next-tmp-path (dir : :string) (tag : :string))
  => :string
  (let (seq (atomic-fxbox-fetch-add! +cas-tmp-seq+ 1 'relaxed))
    (path-expand (string-append "." tag "." (number->string (cas-getpid)) "." (number->string seq) ".tmp")
                 dir)))

(def (safe-unlink! (path : :string))
  => :void
  (when (file-exists? path)
    (with-catch void (lambda () (delete-file path))))
  (void))

;;;----------------------------------------------------------------------------
;;; OS-Level Cross-Process Lease Management

(def (write-os-lease-file! (tmp-dir : :string) (lease : CasLease) (keys : List))
  => :void
  (when lease.os-path
    (with-catch void
      (lambda ()
        (let ((tmp   (next-tmp-path tmp-dir "lease"))
              (done? #f))
          (unwind-protect
            (begin
              (call-with-output-file tmp
                (lambda (port)
                  (write (list 'gerbil-cas-lease
                               pid: (cas-getpid)
                               id: lease.id
                               updated: (time->seconds (current-time))
                               pins: keys)
                         port)
                  (newline port)))
              (rename-file tmp lease.os-path #t)
              (set! done? #t))
            (unless done? (safe-unlink! tmp)))))))
  (void))

(def (cas-acquire-lease! (store : CasStore))
  => CasLease
  (let* ((id      (atomic-fxbox+/fetch! +cas-lease-seq+ 1 'relaxed))
         (os-path (path-expand (string-append (number->string (cas-getpid)) "."
                                              (number->string id) ".lease")
                               store.leases-dir))
         (lease   (CasLease id (make-hash-table) (make-mutex 'cas-lease) os-path)))
    (with-deferred-mutex store.lease-mx
      (hash-put! store.leases id lease)
      (atomic-fxbox+/fetch! store.active-leases 1 'release))
    (write-os-lease-file! store.tmp-dir lease '())
    lease))

(def (append-os-lease-pins! (lease : CasLease) (added-keys : List))
  => :boolean
  (:- (and lease.os-path
           (pair? added-keys)
           (file-exists? lease.os-path)
           (with-catch
            (lambda (_) #f)
            (lambda ()
              (let (port (open-output-file [path: lease.os-path append: #t create: #f]))
                (unwind-protect
                  (begin
                    (write (cons 'pin added-keys) port)
                    (newline port)
                    (force-output port))
                  (close-port port))
                #t))))
      :boolean))

(def (cas-lease-pin-many! (lease :? CasLease) (new-keys : List)
                          store: (store :? CasStore := #f))
  => :void
  (when (and lease (pair? new-keys))
    (using (l lease :- CasLease)
      (with-deferred-mutex l.mx
        (let (added '())
          (for-each
            (lambda (k)
              (when (and (string? k) (not (hash-key? l.pinned k)))
                (hash-put! l.pinned k #t)
                (set! added (cons k added))))
            new-keys)
          (when (and (pair? added) l.os-path)
            ;; Self-heal missing/unappendable lease file by rewriting the full
            ;; header + all pinned keys atomically (never creating a headerless file).
            (unless (append-os-lease-pins! l (reverse added))
              (let (tmp-dir (if store
                              (using (st store :- CasStore) st.tmp-dir)
                              (path-directory l.os-path)))
                (write-os-lease-file! tmp-dir l (hash-keys l.pinned)))))))))
  (void))

(def (cas-lease-pin! (lease :? CasLease) (key : :string)
                     store: (store :? CasStore := #f))
  => :void
  (cas-lease-pin-many! lease [key] store: store))

(def (cas-release-lease! (store : CasStore) (lease : CasLease))
  => :void
  (with-deferred-mutex store.lease-mx
    (when (hash-key? store.leases lease.id)
      (hash-remove! store.leases lease.id)
      (atomic-fxbox-/fetch! store.active-leases 1 'release)))
  (when lease.os-path
    (safe-unlink! lease.os-path))
  (void))

(def current-cas-lease-binding (make-parameter #f))

(def (cas-with-lease (store : CasStore) (proc : :procedure))
  (let (existing (current-cas-lease-binding))
    (if (and (pair? existing)
             (string? (car existing))
             (string=? (: (car existing) :string) store.root)
             (CasLease? (cdr existing)))
      (proc (: (cdr existing) CasLease))
      (let (lease (cas-acquire-lease! store))
        (unwind-protect
          (parameterize ((current-cas-lease-binding (cons store.root lease)))
            (proc lease))
          (cas-release-lease! store lease))))))

;;;----------------------------------------------------------------------------
;;; Scoped Atomic Self-Healing & Quarantine Helpers (L0..L3 Blast-Radius Ladder)

(def +cas-default-l2-fault-threshold+ 3)
(def +cas-default-quarantine-grace-sec+ 300)
(def +cas-default-gc-min-age-sec+ 60)

(def (quarantine-move-path! (store : CasStore) (src : :string) (label : :string))
  => :boolean
  (if (not (file-exists? src))
    #f
    (let* ((seq (atomic-fxbox-fetch-add! +cas-tmp-seq+ 1 'relaxed))
           (dst (path-expand (string-append label "." (number->string (cas-getpid)) "." (number->string seq))
                             store.quarantine-dir)))
      (create-directory* store.quarantine-dir)
      (:- (with-catch
           (lambda (_)
             (safe-unlink! src)
             #f)
           (lambda ()
             (rename-file src dst #t)
             (cas-touch-file-now! dst)
             (atomic-fxbox-fetch-add! store.quarantines-box 1 'relaxed)
             #t))
          :boolean))))

;; L0 Artifact Scope: atomically quarantine ONLY the single suspect blob, leaving
;; all sibling blobs, other toolchains, and open reader inodes untouched.
(def (cas-evict-blob! (store : CasStore) (digest : :string))
  => :void
  (when (cas-valid-hex-key? digest)
    (using (sh (cas-shard-for store digest) :- CasShard)
      (with-deferred-mutex sh.mx
        (hash-remove! sh.blob-set digest)
        (hash-remove! sh.blob-sigs digest)))
    (quarantine-move-path! store (cas-blob-path store digest)
                           (string-append "l0-blob-" digest))
    (atomic-fxbox-fetch-add! store.heals-box 1 'relaxed))
  (void))

;; L0 Artifact Scope: atomically quarantine ONLY the single suspect manifest.
(def (cas-evict-manifest! (store : CasStore) (action-key : :string))
  => :void
  (when (cas-valid-hex-key? action-key)
    (using (sh (cas-shard-for store action-key) :- CasShard)
      (with-deferred-mutex sh.mx (hash-remove! sh.man-cache action-key)))
    (quarantine-move-path! store (cas-manifest-path store action-key 'nursery)
                           (string-append "l0-man-n-" action-key))
    (quarantine-move-path! store (cas-manifest-path store action-key 'tenured)
                           (string-append "l0-man-t-" action-key))
    (atomic-fxbox-fetch-add! store.heals-box 1 'relaxed))
  (void))

;; L2 Toolchain Scope: serialize via per-toolchain flock, advance epoch strictly
;; monotonically FIRST, and THEN atomically quarantine ONLY the specified toolchain's
;; native PCH/GCH and ThinLTO caches (`toolchains/<abi-key>/{pch,thinlto}`), leaving
;; every other toolchain scope completely untouched.
(def +tc-scope-lock-mx+ (make-mutex 'cas-tc-scope-lock))

(def (with-toolchain-scope-lock (scope-dir : :string) (thunk : :procedure))
  (create-directory* scope-dir)
  (with-lock +tc-scope-lock-mx+
    (lambda ()
      (cas-with-file-lock (path-expand "scope.lock" scope-dir) thunk))))

(def (cas-quarantine-toolchain-scope! (store   : CasStore)
                                      (abi-key : :string)
                                      reason: (reason : :symbol := 'l2-escalation))
  => :fixnum
  (let* ((scope-dir  (cas-toolchain-scope-dir store.root abi-key))
         (tag-prefix (string-append "l2-tc-" (substring abi-key 0 (fxmin 12 (string-length abi-key))) "-"))
         (pch-dir    (path-expand "pch" scope-dir))
         (lto-dir    (path-expand "thinlto" scope-dir)))
    (:- (with-toolchain-scope-lock scope-dir
          (lambda ()
            ;; Phase 1: Advance epoch monotonically BEFORE moving PCH/ThinLTO so no peer
            ;; can publish a manifest tagged with the stale epoch against quarantined state.
            (let* ((prev-ep (cas-toolchain-epoch store.root abi-key))
                   (next-ep (fx1+ prev-ep))
                   (ep-path (path-expand "epoch" scope-dir))
                   (tmp     (next-tmp-path scope-dir "ep"))
                   (done?   #f))
              (with-catch void
                (lambda ()
                  (unwind-protect
                    (begin
                      (call-with-output-file tmp
                        (lambda (port)
                          (write next-ep port)
                          (newline port)))
                      (rename-file tmp ep-path #t)
                      (set! done? #t))
                    (unless done? (safe-unlink! tmp)))))
              ;; Phase 2: Move ONLY the previous epoch's PCH/ThinLTO caches (plus any
              ;; legacy unversioned directory when no next-epoch subdir exists) to
              ;; quarantine so builders on `next-ep` never race with quarantine renames.
              (let ((moved 0)
                    (prev-tag (string-append "e" (number->string prev-ep)))
                    (next-tag (string-append "e" (number->string next-ep))))
                (for-each
                  (lambda (base-dir suffix)
                    (let ((ep-dir   (path-expand prev-tag base-dir))
                          (next-dir (path-expand next-tag base-dir)))
                      (cond
                       ((file-exists? ep-dir)
                        (when (quarantine-move-path! store ep-dir
                                                     (string-append tag-prefix prev-tag "-" suffix))
                          (set! moved (fx1+ moved))))
                       ((and (file-exists? base-dir) (not (file-exists? next-dir)))
                        (when (quarantine-move-path! store base-dir
                                                     (string-append tag-prefix suffix))
                          (set! moved (fx1+ moved)))))))
                  [pch-dir lto-dir]
                  '("pch" "thinlto"))
                (with-deferred-mutex store.tc-fault-mx
                  (hash-put! store.tc-faults abi-key 0))
                (cas-reset-toolchain-cache!)
                (atomic-fxbox-fetch-add! store.heals-box 1 'relaxed)
                moved))))
        :fixnum)))

;; Record an L0 fault on `abi-key`; if consecutive faults reach the L2 threshold,
;; automatically escalate ONLY that toolchain scope to L2 atomic quarantine.
(def (cas-record-toolchain-fault! (store     : CasStore)
                                  (abi-key   : :string)
                                  threshold: (threshold :? :fixnum := #f))
  => :boolean
  (let* ((env-raw (getenv "GERBIL_CAS_L2_THRESHOLD" #f))
         (env-n   (and env-raw (string->number env-raw)))
         (limit   (or threshold
                      (and env-n (fixnum? env-n) (fx> env-n 0) (: env-n :fixnum))
                      +cas-default-l2-fault-threshold+))
         (count
          (with-deferred-mutex store.tc-fault-mx
            (let (next (fx1+ (: (or (hash-get store.tc-faults abi-key) 0) :fixnum)))
              (hash-put! store.tc-faults abi-key next)
              next))))
    (if (fx>= count limit)
      (begin
        (cas-quarantine-toolchain-scope! store abi-key reason: 'l2-threshold)
        #t)
      #f)))

(def (cas-reset-toolchain-faults! (store : CasStore) (abi-key : :string))
  => :void
  (with-deferred-mutex store.tc-fault-mx
    (when (hash-key? store.tc-faults abi-key)
      (hash-put! store.tc-faults abi-key 0)))
  (void))

;; L3 Workspace Scope: atomically isolate ONLY the caller workspace's local
;; stat-index/ledger file without ever touching shared `$CAS_ROOT` or peer workspaces.
(def (cas-quarantine-workspace-scope! (stat-index-path : :string))
  => :boolean
  (if (not (file-exists? stat-index-path))
    #f
    (let* ((seq (atomic-fxbox-fetch-add! +cas-tmp-seq+ 1 'relaxed))
           (dst (string-append stat-index-path ".quarantine."
                               (number->string (cas-getpid)) "."
                               (number->string seq))))
      (:- (with-catch
           (lambda (_)
             (safe-unlink! stat-index-path)
             #t)
           (lambda ()
             (rename-file stat-index-path dst #t)
             #t))
          :boolean))))

(def (extract-quarantine-hex-key (fname : :string))
  => (Maybe :string)
  (let (len (string-length fname))
    (cond
     ((and (string-prefix? "l0-blob-" fname) (fx>= len 72))
      (let (k (substring fname 8 72))
        (and (cas-valid-hex-key? k) k)))
     ((and (or (string-prefix? "l0-man-n-" fname)
               (string-prefix? "l0-man-t-" fname))
           (fx>= len 73))
      (let (k (substring fname 9 73))
        (and (cas-valid-hex-key? k) k)))
     (else #f))))

;; Resolve quarantine grace window from GERBIL_CAS_QUARANTINE_GRACE_SEC (seconds),
;; falling back to +cas-default-quarantine-grace-sec+ when unset or invalid.
(def (cas-quarantine-grace-seconds)
  => :integer
  (let (v (getenv "GERBIL_CAS_QUARANTINE_GRACE_SEC" #f))
    (if (and v (not (string-empty? v)))
      (let (n (string->number v))
        (if (and (exact-integer? n) (>= n 0))
          n
          +cas-default-quarantine-grace-sec+))
      +cas-default-quarantine-grace-sec+)))

;; Deferred Lease-Aware Quarantine Purge: physically deletes quarantined entries
;; ONLY after `grace-seconds` have elapsed AND no live OS PID lease pins the entry.
(def (cas-purge-quarantine! (store : CasStore)
                            grace-seconds: (grace-seconds : :integer := (cas-quarantine-grace-seconds)))
  => :fixnum
  (if (not (file-exists? store.quarantine-dir))
    0
    (let-values (((os-pins _live _dead) (cas-prune-dead-leases! store)))
      (let ((now    (time->seconds (current-time)))
            (pinned (make-hash-table))
            (purged 0))
        (hash-for-each (lambda (k _) (hash-put! pinned k #t)) os-pins)
        (with-deferred-mutex store.lease-mx
          (hash-for-each
            (lambda (_id raw-lease)
              (using (l raw-lease :- CasLease)
                (with-deferred-mutex l.mx
                  (hash-for-each (lambda (k _) (hash-put! pinned k #t)) l.pinned))))
            store.leases))
        (for-each
          (lambda (fname)
            (let* ((fp  (path-expand fname store.quarantine-dir))
                   (key (extract-quarantine-hex-key fname)))
              (unless (and key (hash-get pinned key))
                (with-catch void
                  (lambda ()
                    (let* ((fi (file-info fp #f))
                           (mt (time->seconds (file-info-last-modification-time fi))))
                      (when (and (>= grace-seconds 0)
                                 (>= (- now mt) grace-seconds))
                        (delete-file-or-directory fp #t)
                        (set! purged (fx1+ purged)))))))))
          (directory-files [path: store.quarantine-dir ignore-hidden: 'dot-and-dot-dot]))
        purged))))

;;;----------------------------------------------------------------------------
;;; Blob Read / Write

(def (cas-entry-inline? entry)
  => :boolean
  (:- (and (vector? entry) (fx= (vector-length entry) 5) (u8vector? (vector-ref entry 4)))
      :boolean))

(def (cas-has-blob? (store : CasStore) (digest : :string))
  => :boolean
  (if (not (cas-valid-hex-key? digest))
    #f
    (using (sh (cas-shard-for store digest) :- CasShard)
      (let (bp (cas-blob-path store digest))
        (if (file-exists? bp)
          (begin
            (with-deferred-mutex sh.mx (hash-put! sh.blob-set digest #t))
            #t)
          (begin
            (with-deferred-mutex sh.mx (hash-remove! sh.blob-set digest))
            #f))))))

(def (refresh-blob-stat-sig! (store : CasStore) (digest : :string) (bp : :string))
  => :void
  (using (sh (cas-shard-for store digest) :- CasShard)
    (let (sig (make-u8vector 56 0))
      (let (trust? (and (= (ffi-cas-stat-sig bp sig) 0)
                        (cas-store-stat-sig-trustable? store sig)))
        (with-deferred-mutex sh.mx
          (if trust?
            (hash-put! sh.blob-sigs digest sig)
            (hash-remove! sh.blob-sigs digest))))))
  (void))

(def (blob-intact-stat-cached? (store : CasStore) (digest : :string) (bp : :string))
  => :boolean
  (using (sh (cas-shard-for store digest) :- CasShard)
    (let* ((cur-sig (make-u8vector 56 0))
           (has-sig (= (ffi-cas-stat-sig bp cur-sig) 0))
           (trust?  (and has-sig (cas-store-stat-sig-trustable? store cur-sig)))
           (cached  (and trust? (with-deferred-mutex sh.mx (hash-get sh.blob-sigs digest)))))
      (cond
       ((and trust? (u8vector? cached) (equal? cached cur-sig))
        #t)
       (else
        (let (actual (cas-sha256-hex-file bp))
          (if (and (string? actual) (string=? actual digest))
            (begin
              (when trust?
                (with-deferred-mutex sh.mx (hash-put! sh.blob-sigs digest cur-sig)))
              #t)
            #f)))))))

(def (put-bytes-with-digest! (store       : CasStore)
                             (bytes       : :u8vector)
                             (dig         : :string)
                             (executable? : :boolean)
                             (lease       :? CasLease))
  => :string
  (let ((expected (u8vector-length bytes)))
    (when lease
      (cas-lease-pin! lease dig store: store))
    (let* ((bp       (cas-blob-path store dig))
           (present? (cas-has-blob? store dig))
           (dedup-ok?
            (and present?
                 (with-catch
                  (lambda (_) #f)
                  (lambda () (= (file-info-size (file-info bp #t)) expected)))
                 (blob-intact-stat-cached? store dig bp))))
      (if dedup-ok?
        (let* ((now (time->seconds (current-time)))
               (mt  (with-catch (lambda (_) now)
                      (lambda () (time->seconds (file-info-last-modification-time (file-info bp #t))))))
               (future-mt? (< (- now mt) -1.0)))
          ;; Refresh mtime on hot deduplicated blobs so LRU & birth-grace stay current,
          ;; and update `sh.blob-sigs` so the touch does not invalidate our cached sig.
          (with-catch void
            (lambda ()
              (when (or (> (- now mt) 30.0) future-mt?)
                (cas-touch-file-now! bp)
                (refresh-blob-stat-sig! store dig bp))))
          (atomic-fxbox-fetch-add! store.dedup-box 1 'relaxed)
          dig)
        (begin
          (when present?
            ;; Existing blob file is truncated, size-corrupted, or bit-flipped:
            ;; quarantine atomically before rewriting fresh verified bytes.
            (cas-evict-blob! store dig))
          (using (sh (cas-shard-for store dig) :- CasShard)
            (let* ((fan-dir (path-directory bp))
                   (tmp (next-tmp-path store.tmp-dir "blob"))
                   (done? #f))
              (ensure-shard-dir! sh fan-dir)
              (:- (unwind-protect
                    (begin
                      (call-with-output-file tmp
                        (lambda (port) (write-subu8vector bytes 0 expected port)))
                      (ffi-cas-chmod tmp (if executable? #o555 #o444))
                      (rename-file tmp bp #t)
                      (set! done? #t)
                      (let (sig (make-u8vector 56 0))
                        (let (ok-sig? (= (ffi-cas-stat-sig bp sig) 0))
                          (with-deferred-mutex sh.mx
                            (hash-put! sh.blob-set dig #t)
                            (when (and ok-sig? (cas-store-stat-sig-trustable? store sig))
                              (hash-put! sh.blob-sigs dig sig)))))
                      (atomic-fxbox-fetch-add! store.put-box 1 'relaxed)
                      dig)
                    (unless done? (safe-unlink! tmp)))
                  :string))))))))

(def (cas-put-bytes! (store : CasStore)
                     (bytes : :u8vector)
                     executable?: (executable? : :boolean := #f)
                     expected-digest: (expected-digest :? :string := #f)
                     lease: (lease :? CasLease := #f))
  => :string
  (let (dig (cas-sha256-hex-bytes bytes))
    (when (and expected-digest (not (string=? dig expected-digest)))
      (raise-cas-digest-mismatch 'cas-put-bytes! expected-digest dig))
    (put-bytes-with-digest! store bytes dig executable? lease)))

(def (cas-put-file! (store    : CasStore)
                    (src-path : :string)
                    lease: (lease :? CasLease := #f))
  (let* ((bytes (read-file-u8vector src-path))
         (sz (u8vector-length bytes))
         (exec? (= (ffi-cas-is-executable src-path) 1))
         (dig (cas-put-bytes! store bytes executable?: exec? lease: lease)))
    (values dig sz exec?)))

(def (cas-get-bytes (store  : CasStore)
                    (digest : :string)
                    verify?: (verify? : :boolean := #t))
  => :u8vector
  (let (bp (cas-blob-path store digest))
    (unless (file-exists? bp)
      (raise-cas-missing-blob 'cas-get-bytes digest))
    (let (bv (read-file-u8vector bp))
      (when verify?
        (let (actual (cas-sha256-hex-bytes bv))
          (unless (string=? actual digest)
            (cas-evict-blob! store digest)
            (raise-cas-digest-mismatch 'cas-get-bytes digest actual))))
      bv)))

(def (cas-entry-bytes (store : CasStore)
                      entry
                      verify?: (verify? : :boolean := #t))
  => :u8vector
  (if (cas-entry-inline? entry)
    (let ((dig (: (vector-ref entry 1) :string))
          (bv  (: (vector-ref entry 4) :u8vector)))
      (when verify?
        (let (actual (cas-sha256-hex-bytes bv))
          (unless (string=? actual dig)
            (raise-cas-digest-mismatch 'cas-entry-bytes dig actual))))
      bv)
    (cas-get-bytes store (: (vector-ref entry 1) :string) verify?: verify?)))

;;;----------------------------------------------------------------------------
;;; Generational Manifest Publish, Lookup & Nursery -> Tenured Promotion

(def (cas-publish-manifest! (store      : CasStore)
                            (action-key : :string)
                            (outputs    : List)
                            meta:  (meta  : List := '())
                            tier:  (tier  : :symbol := 'nursery)
                            lease: (lease :? CasLease := #f)
                            detect-drift?: (detect-drift? : :boolean := #f))
  => CasManifest
  (unless (cas-valid-hex-key? action-key)
    (error "invalid CAS hex action key" action-key))
  (let* ((pin-keys (list action-key))
         (pending-puts '())
         (entries
          (map
           (lambda (item)
             (cond
              ((and (vector? item) (fx= (vector-length item) 4))
               (let (dig (: (vector-ref item 1) :string))
                 (unless (cas-has-blob? store dig)
                   (raise-cas-missing-blob 'cas-publish-manifest! dig))
                 (set! pin-keys (cons dig pin-keys))
                 item))
              ((cas-entry-inline? item)
               (let ((dig    (: (vector-ref item 1) :string))
                     (actual (cas-sha256-hex-bytes (: (vector-ref item 4) :u8vector))))
                 (unless (string=? actual dig)
                   (raise-cas-digest-mismatch 'cas-publish-manifest! dig actual))
                 item))
              ((and (pair? item) (string? (car item)) (u8vector? (cdr item)))
               (let* ((bv  (: (cdr item) :u8vector))
                      (sz  (u8vector-length bv))
                      (dig (cas-sha256-hex-bytes bv)))
                 (if (fx<= sz +cas-inline-max-bytes+)
                   (vector (car item) dig sz #f bv)
                   (begin
                     (set! pin-keys (cons dig pin-keys))
                     (set! pending-puts (cons (vector bv dig #f) pending-puts))
                     (vector (car item) dig sz #f)))))
              ((and (pair? item) (string? (car item)) (string? (cdr item)))
               (let* ((src   (: (cdr item) :string))
                      (bv    (read-file-u8vector src))
                      (sz    (u8vector-length bv))
                      (exec? (= (ffi-cas-is-executable src) 1))
                      (dig   (cas-sha256-hex-bytes bv)))
                 (if (fx<= sz +cas-inline-max-bytes+)
                   (vector (car item) dig sz exec? bv)
                   (begin
                     (set! pin-keys (cons dig pin-keys))
                     (set! pending-puts (cons (vector bv dig exec?) pending-puts))
                     (vector (car item) dig sz exec?)))))
              (else
               (error "invalid CAS output descriptor" item))))
           outputs)))
    ;; Pin action-key and all external blob digests in one batched O(1) lease append
    ;; strictly BEFORE writing blobs or manifest to disk.
    (cas-lease-pin-many! lease (reverse pin-keys) store: store)
    (for-each
      (lambda (spec)
        (put-bytes-with-digest! store
                                (: (vector-ref spec 0) :u8vector)
                                (: (vector-ref spec 1) :string)
                                (: (vector-ref spec 2) :boolean)
                                #f))
      (reverse pending-puts))
    (using (sh (cas-shard-for store action-key) :- CasShard)
      (let* ((eff-tier (if (file-exists? (cas-manifest-path store action-key 'tenured))
                         'tenured
                         tier))
             (mp      (cas-manifest-path store action-key eff-tier))
             (fan-dir (path-directory mp))
             (tmp     (next-tmp-path store.tmp-dir "man"))
             (man     (CasManifest action-key entries meta eff-tier))
             (done?   #f))
        (when detect-drift?
          (let (prev (or (read-manifest-file (cas-manifest-path store action-key 'tenured) 'tenured)
                         (read-manifest-file (cas-manifest-path store action-key 'nursery) 'nursery)))
            (when (CasManifest? prev)
              (using (pm prev :- CasManifest)
                (let ((old-pairs (map (lambda (e) (cons (vector-ref e 0) (vector-ref e 1))) pm.outputs))
                      (new-pairs (map (lambda (e) (cons (vector-ref e 0) (vector-ref e 1))) entries)))
                  (unless (equal? old-pairs new-pairs)
                    (atomic-fxbox-fetch-add! store.drifts-box 1 'relaxed)
                    (with-catch void
                      (lambda ()
                        (parameterize ((current-output-port (current-error-port)))
                          (displayln "[cas] drift detected and repaired for "
                                     (substring action-key 0 12)))))))))))
        (ensure-shard-dir! sh fan-dir)
        (:- (unwind-protect
              (begin
                (call-with-output-file tmp
                  (lambda (port)
                    (write (list +cas-manifest-magic+ action-key entries meta) port)
                    (newline port)))
                (ffi-cas-chmod tmp #o444)
                (rename-file tmp mp #t)
                (set! done? #t)
                (when (eq? eff-tier 'tenured)
                  (safe-unlink! (cas-manifest-path store action-key 'nursery)))
                (let ((sig (make-u8vector 56 0)))
                  (let (trust? (and (= (ffi-cas-stat-sig mp sig) 0)
                                    (cas-store-stat-sig-trustable? store sig)))
                    (with-deferred-mutex sh.mx
                      (if trust?
                        (hash-put! sh.man-cache action-key (cons sig man))
                        (hash-remove! sh.man-cache action-key)))))
                (let (tick (atomic-fxbox+/fetch! +cas-publish-ticks+ 1 'relaxed))
                  (when (and (fx= (fxand tick 31) 0)
                             (fx= (atomic-fxbox-ref store.active-leases 'acquire) 0))
                    (with-catch void (lambda () (cas-gc-incremental! store buckets: 2)))))
                man)
              (unless done? (safe-unlink! tmp)))
            CasManifest)))))

(def (read-manifest-file (mp : :string) (tier : :symbol))
  => (Maybe CasManifest)
  (:- (and (file-exists? mp)
           (with-catch
            (lambda (_) #f)
            (lambda ()
              (let (d (call-with-input-file mp read))
                (and (pair? d)
                     (eq? (car d) +cas-manifest-magic+)
                     (fx= (length d) 4)
                     (CasManifest (: (cadr d) :string)
                                  (: (caddr d) List)
                                  (: (cadddr d) List)
                                  tier))))))
      (Maybe CasManifest)))

(def (cas-promote-manifest! (store : CasStore) (action-key : :string))
  => :boolean
  (using (sh (cas-shard-for store action-key) :- CasShard)
    (let ((np (cas-manifest-path store action-key 'nursery))
          (tp (cas-manifest-path store action-key 'tenured)))
      (cond
       ((file-exists? tp) #t)
       ((file-exists? np)
        (ensure-shard-dir! sh (path-directory tp))
        (:- (with-catch
             (lambda (_) (file-exists? tp))
             (lambda ()
               (rename-file np tp #t)
               (atomic-fxbox-fetch-add! store.promotions-box 1 'relaxed)
               (let ((sig (make-u8vector 56 0)))
                 (let (trust? (and (= (ffi-cas-stat-sig tp sig) 0)
                                   (cas-store-stat-sig-trustable? store sig)))
                   (with-deferred-mutex sh.mx
                     (let* ((cached (hash-get sh.man-cache action-key))
                            (m      (and (pair? cached) (cdr cached))))
                       (if (and trust? (CasManifest? m))
                         (using (cm m :- CasManifest)
                           (hash-put! sh.man-cache action-key
                                      (cons sig (CasManifest cm.action-key cm.outputs cm.meta 'tenured))))
                         (hash-remove! sh.man-cache action-key))))))
               #t))
            :boolean))
       (else #f)))))

(def (cas-lookup-manifest (store      : CasStore)
                          (action-key : :string)
                          lease: (lease :? CasLease := #f)
                          promote-on-hit?: (promote? : :boolean := #t))
  => (Maybe CasManifest)
  (if (not (cas-valid-hex-key? action-key))
    #f
    (using (sh (cas-shard-for store action-key) :- CasShard)
      (let* ((tp     (cas-manifest-path store action-key 'tenured))
             (np     (cas-manifest-path store action-key 'nursery))
             (cached (with-deferred-mutex sh.mx (hash-get sh.man-cache action-key)))
             (cache-hit
              (and (pair? cached)
                   (u8vector? (car cached))
                   (CasManifest? (cdr cached))
                   (using (cm (cdr cached) :- CasManifest)
                     (let* ((mp (if (eq? cm.tier 'nursery) np tp))
                            (shadowed? (and (eq? cm.tier 'nursery) (file-exists? tp)))
                            (cur-sig (make-u8vector 56 0)))
                       (and (not shadowed?)
                            (= (ffi-cas-stat-sig mp cur-sig) 0)
                            (cas-store-stat-sig-trustable? store cur-sig)
                            (equal? (car cached) cur-sig)
                            cm)))))
             (found
              (or cache-hit
                  (let (tm (read-manifest-file tp 'tenured))
                    (if (CasManifest? tm)
                      (let (sig (make-u8vector 56 0))
                        (when (and (= (ffi-cas-stat-sig tp sig) 0)
                                   (cas-store-stat-sig-trustable? store sig))
                          (with-deferred-mutex sh.mx
                            (hash-put! sh.man-cache action-key (cons sig tm))))
                        tm)
                      (let (nm (read-manifest-file np 'nursery))
                        (if (CasManifest? nm)
                          (let (sig (make-u8vector 56 0))
                            (when (and (= (ffi-cas-stat-sig np sig) 0)
                                       (cas-store-stat-sig-trustable? store sig))
                              (with-deferred-mutex sh.mx
                                (hash-put! sh.man-cache action-key (cons sig nm))))
                            nm)
                          #f)))))))
        (if (not (CasManifest? found))
          (begin
            ;; Evict corrupt/unparseable manifest files left on disk.
            (when (or (file-exists? tp) (file-exists? np))
              (cas-evict-manifest! store action-key))
            #f)
          (using (man found :- CasManifest)
            (let (ext-digs
                  (filter-map (lambda (e)
                                (and (not (cas-entry-inline? e))
                                     (: (vector-ref e 1) :string)))
                              man.outputs))
              (cas-lease-pin-many! lease (cons action-key ext-digs) store: store))
            (:- (let lp ((outs man.outputs :- List))
                  (if (null? outs)
                    (begin
                      (atomic-fxbox-fetch-add! store.hits-box 1 'relaxed)
                      (when (and promote? (eq? man.tier 'nursery))
                        (cas-promote-manifest! store action-key))
                      man)
                    (let* ((entry (car outs))
                           (dig (: (vector-ref entry 1) :string)))
                      (if (cas-entry-inline? entry)
                        (if (string=? (cas-sha256-hex-bytes (: (vector-ref entry 4) :u8vector)) dig)
                          (lp (cdr outs))
                          (begin
                            (cas-evict-manifest! store action-key)
                            #f))
                        (if (cas-has-blob? store dig)
                          (lp (cdr outs))
                          (begin
                            (cas-evict-manifest! store action-key)
                            #f))))))
                (Maybe CasManifest))))))))

;;;----------------------------------------------------------------------------
;;; Zero-Copy Atomic Materialization (APFS clonefile -> read-only link -> copy)

;; Monotonic clock high-water mark for `CasStore` in-memory stat-sig caches
;; (`sh.blob-sigs` and `sh.man-cache`). On any backward wall-clock jump
;; (`now < cur-hwm - 1.0`), clears all shard stat-sig & manifest caches and
;; latches `clock-skewed? = #t` so every subsequent blob read performs full
;; SHA-256 verification and every manifest lookup reloads from disk.
(def (cas-store-clear-shard-caches! (store : CasStore))
  => :void
  (let lp ((i 0 :- :fixnum))
    (when (fx< i +cas-shards+)
      (using (sh (vector-ref store.shards i) :- CasShard)
        (with-deferred-mutex sh.mx
          (hash-clear! sh.blob-sigs)
          (hash-clear! sh.man-cache)))
      (lp (fx1+ i))))
  (void))

(def (cas-store-clock-skewed? (store : CasStore))
  => :boolean
  (:- (and (unbox store.clock-skewed?) #t) :boolean))

(def (cas-store-mark-clock-skewed! (store : CasStore))
  => :void
  (let (newly-skewed?
        (with-deferred-mutex store.clock-mx
          (if (unbox store.clock-skewed?)
            #f
            (begin
              (set-box! store.clock-skewed? #t)
              #t))))
    (when newly-skewed?
      (cas-store-clear-shard-caches! store)))
  (void))

(def (cas-store-observe-clock! (store : CasStore)
                               (now   : :flonum := (time->seconds (current-time))))
  => :boolean
  (let (newly-skewed?
        (with-deferred-mutex store.clock-mx
          (let ((hwm (: (unbox store.clock-hwm) :flonum))
                (already? (unbox store.clock-skewed?)))
            (cond
             ((< now (- hwm 1.0))
              (set-box! store.clock-skewed? #t)
              (not already?))
             (else
              (when (> now hwm)
                (set-box! store.clock-hwm now))
              #f)))))
    (when newly-skewed?
      (cas-store-clear-shard-caches! store))
    (not (unbox store.clock-skewed?))))

(def (cas-store-stat-sig-trustable? (store : CasStore) (sig : :u8vector))
  => :boolean
  (let (now (time->seconds (current-time)))
    (:- (and (cas-store-observe-clock! store now)
             (fx= (u8vector-length sig) 56)
             (let* ((mt-sec  (ffi-cas-u8-s64-ref sig 3))
                    (mt-nsec (ffi-cas-u8-s64-ref sig 4))
                    (ct-sec  (ffi-cas-u8-s64-ref sig 5))
                    (ct-nsec (ffi-cas-u8-s64-ref sig 6))
                    (max-sec (max mt-sec ct-sec)))
               (if (and (= mt-nsec 0) (= ct-nsec 0))
                 (>= (- now max-sec) 1.1)
                 (<= max-sec (+ now 1.0)))))
        :boolean)))

(def (cas-verify-blob-stat-cached! (store  : CasStore)
                                   (digest : :string)
                                   (bp     : :string))
  => :void
  (using (sh (cas-shard-for store digest) :- CasShard)
    (let* ((cur-sig (make-u8vector 56 0))
           (has-sig (= (ffi-cas-stat-sig bp cur-sig) 0))
           (trust?  (and has-sig (cas-store-stat-sig-trustable? store cur-sig)))
           (cached  (and trust? (with-deferred-mutex sh.mx (hash-get sh.blob-sigs digest)))))
      (unless (and trust? (u8vector? cached) (equal? cached cur-sig))
        (let (actual (or (cas-sha256-hex-file bp) ""))
          (unless (string=? actual digest)
            (cas-evict-blob! store digest)
            (raise-cas-digest-mismatch 'cas-materialize-file! digest actual))
          (when trust?
            (with-deferred-mutex sh.mx (hash-put! sh.blob-sigs digest cur-sig)))))))
  (void))

;; Two-phase pre-verification gate: verifies ALL inline and external output blobs
;; of `manifest` BEFORE mutating any file in the target workspace (zero torn writes).
(def (cas-verify-manifest-entries! (store    : CasStore)
                                   (manifest : CasManifest))
  => :void
  (for-each
    (lambda (entry)
      (let (dig (: (vector-ref entry 1) :string))
        (if (cas-entry-inline? entry)
          (let (actual (cas-sha256-hex-bytes (: (vector-ref entry 4) :u8vector)))
            (unless (string=? actual dig)
              (raise-cas-digest-mismatch 'cas-verify-manifest-entries! dig actual)))
          (let (bp (cas-blob-path store dig))
            (unless (file-exists? bp)
              (raise-cas-missing-blob 'cas-verify-manifest-entries! dig))
            (cas-verify-blob-stat-cached! store dig bp)))))
    manifest.outputs)
  (void))

(def (cas-materialize-file! (store    : CasStore)
                            (digest   : :string)
                            (dst-path : :string)
                            executable?: (executable? : :boolean := #f)
                            writable?:   (writable?   : :boolean := #t)
                            verify?:     (verify?     : :boolean := #t))
  => :string
  (let (bp (cas-blob-path store digest))
    (unless (file-exists? bp)
      (raise-cas-missing-blob 'cas-materialize-file! digest))
    (when verify?
      (cas-verify-blob-stat-cached! store digest bp))
    (with-catch void
      (lambda ()
        (let ((now (time->seconds (current-time)))
              (mt  (time->seconds (file-info-last-modification-time (file-info bp #t)))))
          (when (> (- now mt) 60.0)
            (cas-touch-file-now! bp)
            (refresh-blob-stat-sig! store digest bp)))))
    (let* ((dst-dir (path-directory dst-path))
           (_ (when (and (fx> (string-length dst-dir) 0) (not (file-exists? dst-dir)))
                (create-directory* dst-dir)))
           (tmp (next-tmp-path (if (fx> (string-length dst-dir) 0) dst-dir ".") "mat"))
           (fmode (if writable?
                    (if executable? #o755 #o644)
                    (if executable? #o555 #o444)))
           (done? #f))
      (:- (unwind-protect
            (begin
              (cond
               ((= (ffi-cas-clonefile bp tmp) 0)
                (ffi-cas-chmod tmp fmode)
                (atomic-fxbox-fetch-add! store.clone-box 1 'relaxed))
               ((and (not writable?)
                     (= (ffi-cas-is-executable bp) (if executable? 1 0))
                     (= (ffi-cas-link bp tmp) 0))
                (atomic-fxbox-fetch-add! store.link-box 1 'relaxed))
               (else
                (copy-file bp tmp)
                (ffi-cas-chmod tmp fmode)
                (atomic-fxbox-fetch-add! store.copy-box 1 'relaxed)))
              (rename-file tmp dst-path #t)
              (set! done? #t)
              (atomic-fxbox-fetch-add! store.mat-box 1 'relaxed)
              dst-path)
            (unless done? (safe-unlink! tmp)))
          :string))))

(def (cas-materialize-entry! (store    : CasStore)
                             entry
                             (dst-path : :string)
                             executable?: (executable?_ 'entry)
                             writable?:   (writable? : :boolean := #t)
                             verify?:     (verify?   : :boolean := #t))
  => :string
  (let (exec? (if (eq? executable?_ 'entry)
                (and (vector-ref entry 3) #t)
                (and executable?_ #t)))
    (if (cas-entry-inline? entry)
      (let ((dig (: (vector-ref entry 1) :string))
            (bv  (: (vector-ref entry 4) :u8vector)))
        (when verify?
          (let (actual (cas-sha256-hex-bytes bv))
            (unless (string=? actual dig)
              (raise-cas-digest-mismatch 'cas-materialize-entry! dig actual))))
        (let* ((dst-dir (path-directory dst-path))
               (_ (when (and (fx> (string-length dst-dir) 0) (not (file-exists? dst-dir)))
                    (create-directory* dst-dir)))
               (tmp (next-tmp-path (if (fx> (string-length dst-dir) 0) dst-dir ".") "mat"))
               (fmode (if writable?
                        (if exec? #o755 #o644)
                        (if exec? #o555 #o444)))
               (done? #f))
          (:- (unwind-protect
                (begin
                  (call-with-output-file tmp
                    (lambda (port) (write-subu8vector bv 0 (u8vector-length bv) port)))
                  (ffi-cas-chmod tmp fmode)
                  (rename-file tmp dst-path #t)
                  (set! done? #t)
                  (atomic-fxbox-fetch-add! store.mat-box 1 'relaxed)
                  dst-path)
                (unless done? (safe-unlink! tmp)))
              :string)))
      (cas-materialize-file! store (: (vector-ref entry 1) :string) dst-path
                             executable?: exec?
                             writable?: writable?
                             verify?: verify?))))

;; Atomically move `src-path` to `dst-path`, falling back cleanly across mountpoints
;; (`EXDEV`) via same-directory temporary copy/clone + atomic `rename(2)`.
(def (cas-atomic-place-file! (src-path : :string)
                             (dst-path : :string)
                             executable?: (executable? : :boolean := #f))
  => :string
  (let (dst-dir (path-directory dst-path))
    (when (and (fx> (string-length dst-dir) 0) (not (file-exists? dst-dir)))
      (create-directory* dst-dir))
    (if (with-catch
         (lambda (_) #f)
         (lambda ()
           (rename-file src-path dst-path #t)
           #t))
      dst-path
      (let ((tmp   (next-tmp-path (if (fx> (string-length dst-dir) 0) dst-dir ".") "place"))
            (fmode (if executable? #o755 #o644))
            (done? #f))
        (:- (unwind-protect
              (begin
                (unless (= (ffi-cas-clonefile src-path tmp) 0)
                  (copy-file src-path tmp))
                (ffi-cas-chmod tmp fmode)
                (rename-file tmp dst-path #t)
                (set! done? #t)
                (safe-unlink! src-path)
                dst-path)
              (unless done? (safe-unlink! tmp)))
            :string)))))

(def (cas-materialize-manifest! (store      : CasStore)
                                (manifest   : CasManifest)
                                (target-dir : :string)
                                writable?: (writable? : :boolean := #t)
                                verify?:   (verify?   : :boolean := #t))
  => List
  (:- (cas-with-lease
       store
       (lambda (lease)
         (cas-lease-pin-many!
          lease
          (cons manifest.action-key
                (filter-map (lambda (entry)
                              (and (not (cas-entry-inline? entry))
                                   (: (vector-ref entry 1) :string)))
                            manifest.outputs))
          store: store)
         (map
          (lambda (entry)
            (cas-materialize-entry! store entry
                                    (path-expand (: (vector-ref entry 0) :string) target-dir)
                                    writable?: writable?
                                    verify?: verify?))
          manifest.outputs)))
      List))

;;;----------------------------------------------------------------------------
;;; Multi-Agent Worktree GC Roots & Incremental Generational Garbage Collector

(def (cas-worktree-root-path (store : CasStore) (libdir : :string))
  => :string
  (let* ((norm-lib (path-normalize libdir))
         (root-id  (substring (cas-sha256-hex-string norm-lib) 0 32)))
    (path-expand (string-append root-id ".sexp") store.roots-dir)))

(def (cas-register-worktree-roots! (store           : CasStore)
                                   (libdir          : :string)
                                   (projection-file : :string)
                                   (action-keys     : List)
                                   (blob-digests    : List))
  => :void
  (let* ((norm-lib  (path-normalize libdir))
         (root-path (cas-worktree-root-path store libdir))
         (tmp       (next-tmp-path store.tmp-dir "root"))
         (done?     #f))
    (for-each (lambda (k)
                (when (and (string? k) (cas-valid-hex-key? k))
                  (cas-promote-manifest! store k)))
              action-keys)
    (unwind-protect
      (begin
        (call-with-output-file tmp
          (lambda (port)
            (write (list 'gerbil-cas-root
                         libdir: norm-lib
                         projection: (path-expand projection-file)
                         updated: (time->seconds (current-time))
                         actions: action-keys
                         blobs: blob-digests)
                   port)
            (newline port)))
        (rename-file tmp root-path #t)
        (set! done? #t))
      (unless done? (safe-unlink! tmp))))
  (void))

(def (plist-find-key (plist : List) (key : :keyword))
  (let lp ((xs plist :- List))
    (if (and (pair? xs) (pair? (cdr xs)))
      (if (eq? (car xs) key) (cadr xs) (lp (cddr xs)))
      #f)))

(def (extract-lease-filename-pid (fname : :string))
  => (Maybe :fixnum)
  (:- (let (parts (string-split fname #\.))
        (and (pair? parts)
             (let (n (string->number (car parts)))
               (and (fixnum? n) (fx> n 0) (: n :fixnum)))))
      (Maybe :fixnum)))

(def (cas-prune-dead-leases! (store : CasStore))
  (let ((pinned-keys    (make-hash-table))
        (live-count     0)
        (reclaimed-dead 0))
    (def (reap! lp)
      (safe-unlink! lp)
      (set! reclaimed-dead (fx1+ reclaimed-dead)))
    (def (reap-if-pid-dead! lp fname)
      (let (fpid (extract-lease-filename-pid fname))
        (if (and fpid (= (ffi-cas-pid-alive fpid) 1))
          (set! live-count (fx1+ live-count))
          (reap! lp))))
    (when (file-exists? store.leases-dir)
      (for-each
        (lambda (fname)
          (when (string-suffix? ".lease" fname)
            (let (lp (path-expand fname store.leases-dir))
              (with-catch
               (lambda (_) (when (file-exists? lp) (reap-if-pid-dead! lp fname)))
               (lambda ()
                 (call-with-input-file lp
                   (lambda (port)
                     (match (read port)
                       (['gerbil-cas-lease . plist]
                        (let ((pid  (plist-find-key plist pid:))
                              (pins (or (plist-find-key plist pins:) '())))
                          (if (and (fixnum? pid) (= (ffi-cas-pid-alive pid) 1))
                            (begin
                              (set! live-count (fx1+ live-count))
                              (for-each (lambda (k) (when (string? k) (hash-put! pinned-keys k #t)))
                                        pins)
                              ;; Read any subsequent O(1) appended `(pin k1 k2 ...)` entries;
                              ;; gracefully tolerate a truncated trailing line after an abrupt crash.
                              (with-catch void
                                (lambda ()
                                  (let rlp ()
                                    (let (form (read port))
                                      (unless (eof-object? form)
                                        (when (and (pair? form) (eq? (car form) 'pin))
                                          (for-each
                                            (lambda (k) (when (string? k) (hash-put! pinned-keys k #t)))
                                            (cdr form)))
                                        (rlp)))))))
                            (reap! lp))))
                       (else (reap-if-pid-dead! lp fname))))))))))
        (directory-files [path: store.leases-dir ignore-hidden: 'dot-and-dot-dot])))
    (values pinned-keys live-count reclaimed-dead)))

;; Structurally validate any CAS staging entry inside `store.tmp-dir` of the form:
;;   `.<tag>.<positive-pid>.<rest>` (e.g. `.blob.12345.1.tmp`, `.dynpc.12345.foo.9`)
;; without a hardcoded tag allowlist so every staging directory/file is reaped
;; cleanly after a SIGKILL/OOM crash.
(def (valid-tmp-tag? (tag : :string))
  => :boolean
  (let (len (string-length tag))
    (:- (and (fx> len 0)
             (let lp ((i 0 :- :fixnum))
               (or (fx= i len)
                   (let (c (string-ref tag i))
                     (and (or (char-alphabetic? c) (char-numeric? c)
                              (char=? c #\-) (char=? c #\_))
                          (lp (fx1+ i)))))))
        :boolean)))

(def (extract-tmp-entry-pid (fname : :string))
  => (Maybe :fixnum)
  (:- (and (string-prefix? "." fname)
           (let (parts (string-split fname #\.))
             ;; leading dot produces ("" tag pid ...)
             (and (pair? parts)
                  (pair? (cdr parts))
                  (pair? (cddr parts))
                  (let* ((tag (cadr parts))
                         (raw (caddr parts))
                         (n   (and (valid-tmp-tag? tag)
                                   (string->number raw))))
                    (and (fixnum? n) (fx> n 0) (: n :fixnum))))))
      (Maybe :fixnum)))

;; Reclaim orphaned staging files/directories in `store.tmp-dir` left behind by
;; crashed (SIGKILL/OOM) agents whose OS PID is no longer alive.
(def (cas-prune-dead-tmp! (store : CasStore))
  => :fixnum
  (if (not (file-exists? store.tmp-dir))
    0
    (let ((reaped 0)
          (my-pid (cas-getpid)))
      (for-each
        (lambda (fname)
          (let (pid (extract-tmp-entry-pid fname))
            (when (and pid (not (fx= pid my-pid)) (= (ffi-cas-pid-alive pid) 0))
              (with-catch void
                (lambda ()
                  (delete-file-or-directory (path-expand fname store.tmp-dir) #t)
                  (set! reaped (fx1+ reaped)))))))
        (directory-files [path: store.tmp-dir ignore-hidden: 'dot-and-dot-dot]))
      reaped)))

;; Transitively pin all non-inline output blobs of manifest `m`, and when `m`
;; is a two-level FFI index manifest carrying `leaf: fk`, transitively pin the
;; leaf manifest `fk` and all of `fk`'s non-inline output blobs as well.
(def (pin-manifest-closure! (store          : CasStore)
                            (m              : CasManifest)
                            (pinned-actions : HashTable)
                            (pinned-blobs   : HashTable))
  => :void
  (using (man m :- CasManifest)
    (for-each
      (lambda (e)
        (unless (cas-entry-inline? e)
          (hash-put! pinned-blobs (: (vector-ref e 1) :string) #t)))
      man.outputs)
    (let (leaf (and (list? man.meta) (plist-find-key man.meta leaf:)))
      (when (and (string? leaf)
                 (cas-valid-hex-key? (: leaf :string))
                 (not (hash-get pinned-actions leaf)))
        (hash-put! pinned-actions leaf #t)
        (let (lm (or (read-manifest-file (cas-manifest-path store (: leaf :string) 'tenured) 'tenured)
                     (read-manifest-file (cas-manifest-path store (: leaf :string) 'nursery) 'nursery)))
          (when (CasManifest? lm)
            (pin-manifest-closure! store (: lm CasManifest) pinned-actions pinned-blobs))))))
  (void))

(def (prune-dead-worktree-roots/live-count! (store : CasStore))
  (let ((pinned-actions (make-hash-table))
        (pinned-blobs   (make-hash-table))
        (live-os-leases 0))
    (when (file-exists? store.roots-dir)
      (for-each
        (lambda (fname)
          (let (rp (path-expand fname store.roots-dir))
            (with-catch
             (lambda (_) (safe-unlink! rp))
             (lambda ()
               (let (d (call-with-input-file rp read))
                 (if (and (pair? d) (eq? (car d) 'gerbil-cas-root))
                   (let* ((plist (cdr d))
                          (proj  (plist-find-key plist projection:))
                          (acts  (or (plist-find-key plist actions:) '()))
                          (blobs (or (plist-find-key plist blobs:) '())))
                     (if (and (string? proj) (file-exists? proj))
                       (begin
                         (for-each (lambda (k) (hash-put! pinned-actions k #t)) acts)
                         (for-each (lambda (b) (hash-put! pinned-blobs b #t)) blobs))
                       (safe-unlink! rp)))
                   (safe-unlink! rp)))))))
        (directory-files [path: store.roots-dir ignore-hidden: 'dot-and-dot-dot])))
    ;; Merge all live cross-process OS leases (and reclaim dead-PID leases).
    (let-values (((os-pins live _dead) (cas-prune-dead-leases! store)))
      (set! live-os-leases live)
      (hash-for-each
        (lambda (k _)
          (hash-put! pinned-actions k #t)
          (hash-put! pinned-blobs k #t))
        os-pins))
    ;; Merge current-process in-memory leases.
    (with-deferred-mutex store.lease-mx
      (hash-for-each
        (lambda (_id raw-lease)
          (using (l raw-lease :- CasLease)
            (with-deferred-mutex l.mx
              (hash-for-each
                (lambda (k _)
                  (hash-put! pinned-actions k #t)
                  (hash-put! pinned-blobs k #t))
                l.pinned))))
        store.leases))
    ;; Transitively pin all non-inline output blobs and two-level FFI leaf manifests
    ;; referenced by every pinned manifest (snapshot keys first so transitive additions
    ;; do not mutate the hash table while iterating).
    (for-each
      (lambda (akey)
        (when (and (string? akey) (cas-valid-hex-key? akey))
          (let (m (or (read-manifest-file (cas-manifest-path store akey 'tenured) 'tenured)
                      (read-manifest-file (cas-manifest-path store akey 'nursery) 'nursery)))
            (when (CasManifest? m)
              (pin-manifest-closure! store (: m CasManifest) pinned-actions pinned-blobs)))))
      (hash-keys pinned-actions))
    (values pinned-actions pinned-blobs live-os-leases)))

(def (cas-prune-dead-worktree-roots! (store : CasStore))
  (let-values (((pinned-actions pinned-blobs _live) (prune-dead-worktree-roots/live-count! store)))
    (values pinned-actions pinned-blobs)))

(def (byte->2hex (b : :fixnum))
  => :string
  (let (s (number->string (fxand b #xff) 16))
    (if (fx= (string-length s) 1) (string-append "0" s) s)))

(def (collect-bucket-files (base-dir : :string) (bucket : :string))
  => List
  (let (dir (path-expand bucket base-dir))
    (if (not (and (file-exists? dir) (eq? (file-info-type (file-info dir #f)) 'directory)))
      '()
      (let (acc '())
        (for-each
          (lambda (fname)
            (let (fp (path-expand fname dir))
              (with-catch void
                (lambda ()
                  (let (fi (file-info fp #f))
                    (when (eq? (file-info-type fi) 'regular)
                      (set! acc (cons (vector fp fname
                                              (file-info-size fi)
                                              (time->seconds (file-info-last-modification-time fi)))
                                      acc))))))))
          (directory-files [path: dir ignore-hidden: 'dot-and-dot-dot]))
        acc))))

;; Resolve GC birth-grace window from GERBIL_CAS_GC_MIN_AGE_SEC (seconds).
;; Protects freshly written cross-process in-flight blobs/manifests (and entries
;; whose mtime appears in the future under NTP backward clock jumps) from premature GC.
(def (cas-gc-min-age-seconds)
  => :integer
  (let (v (getenv "GERBIL_CAS_GC_MIN_AGE_SEC" #f))
    (if (and v (not (string-empty? v)))
      (let (n (string->number v))
        (if (and (exact-integer? n) (>= n 0))
          n
          +cas-default-gc-min-age-sec+))
      +cas-default-gc-min-age-sec+)))

(def (cas-gc-incremental! (store : CasStore)
                          buckets:           (buckets      : :fixnum := 4)
                          nursery-max-bytes: (nursery-cap_ :? :integer := #f)
                          tenured-max-bytes: (tenured-cap_ :? :integer := #f)
                          min-age:           (min-age      : :integer := (cas-gc-min-age-seconds)))
  => List
  (if (fx> (atomic-fxbox-ref store.active-leases 'acquire) 0)
    [reclaimed-manifests: 0 reclaimed-blobs: 0 reclaimed-bytes: 0 deferred?: #t]
    (let-values (((pinned-actions pinned-blobs live-os-leases)
                  (prune-dead-worktree-roots/live-count! store)))
      (let ((full? (fx>= buckets 256)))
        (if (and (not full?) (fx> live-os-leases 0))
          ;; Symmetric cross-process deferral for background incremental sweeps while
          ;; any peer OS agent holds an active build lease.
          [reclaimed-manifests: 0 reclaimed-blobs: 0 reclaimed-bytes: 0 deferred?: #t]
          (let* ((now         (time->seconds (current-time)))
                 (aged?       (lambda (mt) (or (<= min-age 0) (>= (- now mt) min-age))))
                 (nursery-cap (or nursery-cap_ store.nursery-max-bytes))
                 (tenured-cap (or tenured-cap_ store.tenured-max-bytes))
                 (cnt         (fxmin 256 (fxmax 1 buckets)))
             (start       (if full? 0 (fxand (atomic-fxbox-fetch-add! +cas-gc-cursor+ cnt 'relaxed) 255)))
             (bucket-names
              (let lp ((i 0 :- :fixnum) (acc '() :- List))
                (if (fx= i cnt)
                  (reverse acc)
                  (lp (fx1+ i) (cons (byte->2hex (fxand (fx+ start i) 255)) acc)))))
             (n-man-budget (if (<= nursery-cap 0) 0 (max 4096 (quotient (* nursery-cap cnt) (* 256 4)))))
             (t-man-budget (if (<= tenured-cap 0) 0 (max 4096 (quotient (* tenured-cap cnt) (* 256 4)))))
             (blob-budget  (if (<= (+ nursery-cap tenured-cap) 0) 0 (max 16384 (quotient (* (+ nursery-cap tenured-cap) cnt) 256))))
             (reclaimed-mans  0)
             (reclaimed-blobs 0)
             (reclaimed-bytes 0))
        ;; Step 1a: Evict oldest unpinned nursery manifests exceeding nursery budget
        (let* ((n-mans  (list-sort (lambda (a b) (< (vector-ref a 3) (vector-ref b 3)))
                                   (apply append (map (cut collect-bucket-files store.nursery-dir <>) bucket-names))))
               (n-total (foldl (lambda (v acc) (+ acc (vector-ref v 2))) 0 n-mans))
               (n-freed 0))
          (for-each
            (lambda (v)
              (let* ((fp    (: (vector-ref v 0) :string))
                     (fname (: (vector-ref v 1) :string))
                     (sz    (: (vector-ref v 2) :integer))
                     (mt    (vector-ref v 3))
                     (akey  (path-strip-extension fname)))
                (when (and (> (- n-total n-freed) n-man-budget)
                           (aged? mt)
                           (not (hash-get pinned-actions akey)))
                  (using (sh (cas-shard-for store akey) :- CasShard)
                    (with-deferred-mutex sh.mx (hash-remove! sh.man-cache akey)))
                  (safe-unlink! fp)
                  (set! n-freed (+ n-freed sz))
                  (set! reclaimed-mans (fx1+ reclaimed-mans))
                  (set! reclaimed-bytes (+ reclaimed-bytes sz)))))
            n-mans))
        ;; Step 1b: Evict oldest unpinned tenured manifests (including inline-only
        ;; manifests with zero external blobs) exceeding tenured manifest budget.
        (let* ((t-mans  (list-sort (lambda (a b) (< (vector-ref a 3) (vector-ref b 3)))
                                   (apply append (map (cut collect-bucket-files store.tenured-dir <>) bucket-names))))
               (t-total (foldl (lambda (v acc) (+ acc (vector-ref v 2))) 0 t-mans))
               (t-freed 0))
          (for-each
            (lambda (v)
              (let* ((fp    (: (vector-ref v 0) :string))
                     (fname (: (vector-ref v 1) :string))
                     (sz    (: (vector-ref v 2) :integer))
                     (mt    (vector-ref v 3))
                     (akey  (path-strip-extension fname)))
                (when (and (> (- t-total t-freed) t-man-budget)
                           (aged? mt)
                           (not (hash-get pinned-actions akey)))
                  (using (sh (cas-shard-for store akey) :- CasShard)
                    (with-deferred-mutex sh.mx (hash-remove! sh.man-cache akey)))
                  (safe-unlink! fp)
                  (set! t-freed (+ t-freed sz))
                  (set! reclaimed-mans (fx1+ reclaimed-mans))
                  (set! reclaimed-bytes (+ reclaimed-bytes sz)))))
            t-mans))
        ;; Step 2: Evict oldest unpinned blobs exceeding blob budget
        (let* ((blobs         (list-sort (lambda (a b) (< (vector-ref a 3) (vector-ref b 3)))
                                         (apply append (map (cut collect-bucket-files store.blobs-dir <>) bucket-names))))
               (b-total       (foldl (lambda (v acc) (+ acc (vector-ref v 2))) 0 blobs))
               (b-freed       0)
               (deleted-blobs (make-hash-table)))
          ;; When over blob budget with birth-grace active, transitively pin every blob
          ;; referenced by any young (birth-grace) manifest across all buckets so GC never
          ;; deletes an older deduplicated blob out from under a freshly published manifest.
          (when (and (> b-total blob-budget) (> min-age 0))
            (let ((all-buckets
                   (let lp ((i 0 :- :fixnum) (acc '() :- List))
                     (if (fx= i 256) (reverse acc)
                         (lp (fx1+ i) (cons (byte->2hex i) acc))))))
              (for-each
                (lambda (mdir tier)
                  (for-each
                    (lambda (bname)
                      (for-each
                        (lambda (v)
                          (let ((mp (: (vector-ref v 0) :string))
                                (mt (vector-ref v 3)))
                            (unless (aged? mt)
                              (let (m (read-manifest-file mp tier))
                                (when (CasManifest? m)
                                  (pin-manifest-closure! store (: m CasManifest) pinned-actions pinned-blobs))))))
                        (collect-bucket-files mdir bname)))
                    all-buckets))
                [store.nursery-dir store.tenured-dir]
                '(nursery tenured))))
          (for-each
            (lambda (v)
              (let* ((fp  (: (vector-ref v 0) :string))
                     (dig (: (vector-ref v 1) :string))
                     (sz  (: (vector-ref v 2) :integer))
                     (mt  (vector-ref v 3)))
                (when (and (> (- b-total b-freed) blob-budget)
                           (aged? mt)
                           (not (hash-get pinned-blobs dig)))
                  (using (sh (cas-shard-for store dig) :- CasShard)
                    (with-deferred-mutex sh.mx
                      (hash-remove! sh.blob-set dig)
                      (hash-remove! sh.blob-sigs dig)))
                  (safe-unlink! fp)
                  (hash-put! deleted-blobs dig #t)
                  (set! b-freed (+ b-freed sz))
                  (set! reclaimed-blobs (fx1+ reclaimed-blobs))
                  (set! reclaimed-bytes (+ reclaimed-bytes sz)))))
            blobs)
          ;; Step 3: Sweep dangling manifests referencing reclaimed/missing blobs
          (when (or full? (fx> reclaimed-blobs 0))
            (let (scan-buckets
                  (if full?
                    bucket-names
                    (let lp ((i 0 :- :fixnum) (acc '() :- List))
                      (if (fx= i 256) (reverse acc)
                          (lp (fx1+ i) (cons (byte->2hex i) acc))))))
              (for-each
                (lambda (mdir tier)
                  (for-each
                    (lambda (bname)
                      (for-each
                        (lambda (v)
                          (let* ((mp    (: (vector-ref v 0) :string))
                                 (fname (: (vector-ref v 1) :string))
                                 (sz    (: (vector-ref v 2) :integer))
                                 (mt    (vector-ref v 3))
                                 (akey  (path-strip-extension fname)))
                            (when (and (aged? mt)
                                       (not (hash-get pinned-actions akey)))
                              (let (m (read-manifest-file mp tier))
                                (when (or (not m)
                                          (using (man m :- CasManifest)
                                            (ormap (lambda (e)
                                                     (and (not (cas-entry-inline? e))
                                                          (let (d (: (vector-ref e 1) :string))
                                                            (or (hash-get deleted-blobs d)
                                                                (not (file-exists? (cas-blob-path store d)))))))
                                                   man.outputs)))
                                  (using (sh (cas-shard-for store akey) :- CasShard)
                                    (with-deferred-mutex sh.mx (hash-remove! sh.man-cache akey)))
                                  (safe-unlink! mp)
                                  (set! reclaimed-mans (fx1+ reclaimed-mans))
                                  (set! reclaimed-bytes (+ reclaimed-bytes sz)))))))
                        (collect-bucket-files mdir bname)))
                    scan-buckets))
                [store.nursery-dir store.tenured-dir]
                '(nursery tenured)))))
        (when full?
          (cas-purge-quarantine! store)
          (cas-prune-dead-tmp! store))
        [reclaimed-manifests: reclaimed-mans
         reclaimed-blobs: reclaimed-blobs
         reclaimed-bytes: reclaimed-bytes
         deferred?: #f]))))))

(def (cas-gc! (store : CasStore)
              nursery-max-bytes: (nursery-cap :? :integer := #f)
              tenured-max-bytes: (tenured-cap :? :integer := #f)
              min-age:           (min-age     : :integer := (cas-gc-min-age-seconds)))
  => List
  (cas-gc-incremental! store
                       buckets: 256
                       nursery-max-bytes: nursery-cap
                       tenured-max-bytes: tenured-cap
                       min-age: min-age))

(def (cas-stats (store : CasStore))
  => List
  [hits:         (atomic-fxbox-ref store.hits-box 'relaxed)
   promotions:   (atomic-fxbox-ref store.promotions-box 'relaxed)
   puts:         (atomic-fxbox-ref store.put-box 'relaxed)
   dedups:       (atomic-fxbox-ref store.dedup-box 'relaxed)
   materialized: (atomic-fxbox-ref store.mat-box 'relaxed)
   clones:       (atomic-fxbox-ref store.clone-box 'relaxed)
   hardlinks:    (atomic-fxbox-ref store.link-box 'relaxed)
   copies:       (atomic-fxbox-ref store.copy-box 'relaxed)
   heals:        (atomic-fxbox-ref store.heals-box 'relaxed)
   drifts:       (atomic-fxbox-ref store.drifts-box 'relaxed)
   quarantines:  (atomic-fxbox-ref store.quarantines-box 'relaxed)])

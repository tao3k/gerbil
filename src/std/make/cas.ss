;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; ContentAddressedStore: Atomic Content-Addressed Build/Test Artifact Store
;;; with APFS clonefile / Read-Only Hardlink Materialization & Lease-Protected LRU GC
;;;
;;; Implements Model 35 (cas_atomic_commit_and_gc.qnt):
;;;   - inv_NoTornRead:             All blob and manifest writes stage via tmp.<pid>.<seq> + POSIX rename(2)
;;;   - inv_ContentDigestBinding:   SHA-256 computed/verified over exact staged bytes before commit
;;;   - inv_NoDanglingManifest:     All output blobs committed & verified BEFORE manifest publish
;;;   - inv_CasImmutableNoCorruption: Blobs chmod 0444/0555; materialization uses APFS clonefile(2)
;;;                                   -> read-only link(2) -> copy-file, always staged via tmp+rename
;;;   - inv_LeaseProtectedGC:       Epoch/reader leases atomically pin blobs & manifests against LRU GC
;;;
;;; SMP Scaling Design:
;;;   - 16-shard lock-striped hot metadata cache (`+cas-shards+`, mask derived via `fx-`)
;;;   - Lock-free `atomic-fxbox` stats & lease/sequence counters
;;;   - Zero hardcoded host paths (defaults to `(path-expand "cache/cas" (gerbil-path))`)

(import (only-in :gerbil/compiler parse-cc-depfile)
        :std/crypto/libcrypto
        :std/encoding/hex
        :std/error
        :std/ffi
        :std/misc/ports
        :std/os/pid
        :std/sync/atomic
        :std/sync/nursery)
(export
  CasDigestMismatchError CasDigestMismatchError?
  CasMissingBlobError CasMissingBlobError?
  CasManifest CasManifest?
  CasManifest-action-key
  CasManifest-outputs
  CasManifest-meta
  CasHttpRemote CasHttpRemote?
  make-cas-http-remote
  CasHttpRemote-base-url
  CasStore CasStore?
  CasLease CasLease?
  open-cas-store
  cas-store-root
  cas-store-remote
  cas-blob-path
  cas-manifest-path
  cas-has-blob?
  cas-put-bytes!
  cas-put-file!
  cas-get-bytes
  cas-publish-manifest!
  cas-lookup-manifest
  cas-materialize-file!
  cas-materialize-manifest!
  cas-acquire-lease!
  cas-lease-pin!
  cas-release-lease!
  cas-with-lease
  cas-list-manifests
  cas-push-manifest!
  cas-pull-manifest!
  cas-sync-push!
  cas-sync-pull!
  cas-gc!
  cas-stats
  cas-sha256-bytes
  cas-sha256-file
  cas-extract-c-linker-info
  cas-scm-has-c-include?
  cas-scm-has-c-ffi?
  cas-parse-cc-depfile
  cas-default-exe-abi-sig
  cas-make-exe-obj-cache-hook
  cas-stage0-non-hermetic?
  cas-make-stage0-cache-hook
  cas-make-bundle-link-cache-hook)

;;;----------------------------------------------------------------------------
;;; Native POSIX/APFS Materialization Primitives (clonefile, link, chmod)

(C-ffi-macrology)
(C-include "<errno.h>"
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
  if (stat(path, &st) != 0) {
    return 0;
  }
  return (st.st_mode & 0111) ? 1 : 0;
}
END-C
)

(def-C-lambda ffi-cas-chmod (char-string int) int "ffi_cas_chmod")
(def-C-lambda ffi-cas-link (char-string char-string) int "ffi_cas_link")
(def-C-lambda ffi-cas-clonefile (char-string char-string) int "ffi_cas_clonefile")
(def-C-lambda ffi-cas-is-executable (char-string) int "ffi_cas_is_executable")

;;;----------------------------------------------------------------------------
;;; Constants, Errors & Data Structures

(def +cas-manifest-magic+ 'gerbil-cas-manifest-v1)
(def +cas-shards+ 16)
(def +cas-shard-mask+ (fx- +cas-shards+ 1))
(def +cas-small-file-threshold+ 65536)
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

;; Zero-trust HTTP/1.1 REST Remote CAS endpoint (Model 43):
;;   HEAD/GET/PUT <base-url>/cas/blobs/<digest>
;;   HEAD/GET/PUT <base-url>/cas/manifests/<action-key>
;;   GET          <base-url>/cas/manifests
(defstruct CasHttpRemote (base-url headers)
  final: #t)

(def (cas-http-url? s)
  (and (string? s)
       (or (string-prefix? "http://" s)
           (string-prefix? "https://" s))))

(def (cas-strip-trailing-slash s)
  (let ((n (string-length s)))
    (if (and (fx> n 0) (char=? (string-ref s (fx- n 1)) #\/))
      (substring s 0 (fx- n 1))
      s)))

(def (make-cas-http-remote (base-url : :string)
                           headers: (headers '())
                           auth-token: (auth-token #f))
  (unless (cas-http-url? base-url)
    (raise-bad-argument make-cas-http-remote "http:// or https:// URL" base-url))
  (let ((hdrs (if (and (string? auth-token) (fx> (string-length auth-token) 0))
                (cons (cons "Authorization" (string-append "Bearer " auth-token)) headers)
                headers)))
    (CasHttpRemote (cas-strip-trailing-slash base-url) hdrs)))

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
   remote-store       ; #f or backing remote CasStore (Model 42 read-through/write-through mirror)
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

;; Model 60 (`inv_ZeroOpenSslCtxLeak`): direct native OpenSSL `libcrypto` SHA-256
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

(def (open-cas-store (root #f)
                     remote: (remote #f)
                     write-through?: (write-through? #f)
                     auth-token: (auth-token #f))
  (let* ((base (path-expand (or root (path-expand "cache/cas" (gerbil-path)))))
         (blobs-dir (path-expand "blobs" base))
         (manifests-dir (path-expand "manifests" base))
         (tmp-dir (path-expand "tmp" base))
         (shards (make-vector +cas-shards+))
         (rem (cond
               ((not remote) #f)
               ((CasStore? remote) remote)
               ((CasHttpRemote? remote) remote)
               ((cas-http-url? remote) (make-cas-http-remote remote auth-token: auth-token))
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
;;; Leases (Model 35 inv_LeaseProtectedGC)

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
    (atomic-fxbox-fetch-sub! (CasStore-active-leases store) 1 (memory-order acquire-release))))

(def (cas-with-lease (store :- CasStore) proc)
  (let ((lease (cas-acquire-lease! store)))
    (unwind-protect
      (proc lease)
      (cas-release-lease! store lease))))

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
            (call-with-output-file tmp
              (lambda (port)
                (write-subu8vector bytes 0 (u8vector-length bytes) port)))
            (ffi-cas-chmod tmp mode)
            (rename-file tmp bp)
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
         (exec? (or executable? (fx= (ffi-cas-is-executable src-path) 1)))
         (digest (cas-sha256-file src-path sz)))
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
            (rename-file tmp bp)
            (set! committed? #t)
            (with-lock (CasShard-mx sh)
              (lambda () (hash-put! (CasShard-blob-set sh) digest #t)))
            (atomic-fxbox-fetch-add! (CasStore-puts-box store) 1 (memory-order relaxed))
            (values digest sz exec?))
          (unless committed?
            (cas-safe-unlink! tmp)))))))

(def (cas-get-bytes (store :- CasStore)
                    (digest : :string)
                    verify?: (verify? #t))
  (let ((bp (cas-blob-path store digest)))
    (unless (file-exists? bp)
      (raise-cas-missing-blob 'cas-get-bytes digest))
    (let ((bytes (read-file-u8vector bp)))
      (when verify?
        (let ((actual (hex-encode (cas-sha256-bytes bytes))))
          (unless (string=? actual digest)
            (raise-cas-digest-mismatch 'cas-get-bytes digest actual))))
      bytes)))

;;;----------------------------------------------------------------------------
;;; Atomic ActionManifest Publish & Lookup (inv_NoDanglingManifest)

;; outputs: list of either:
;;   - (rel-path . src-file-path)  -> staged & committed into CAS automatically
;;   - #(rel-path digest size exec?) -> pre-committed blob (verified present in CAS!)
(def (cas-publish-manifest! (store :- CasStore)
                            (action-key : :string)
                            outputs
                            meta: (meta '())
                            lease: (lease #f)
                            write-through?: (write-through? #t))
  (unless (cas-valid-hex-key? action-key)
    (raise-bad-argument cas-publish-manifest! "valid hex action key" action-key))
  (when lease (cas-lease-pin! store lease action-key))
  ;; Phase 1 (CRITICAL Model 35 invariant): Commit & verify EVERY output blob BEFORE publishing manifest!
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
             ((and (pair? item) (string? (car item)) (string? (cdr item)))
              (let-values (((dig sz exec?) (cas-put-file! store (cdr item) lease: lease)))
                (vector (car item) dig sz exec?)))
             (else
              (raise-bad-argument cas-publish-manifest!
                                  "(rel-path . src-path) or #(rel-path digest size exec?)"
                                  item))))
          outputs)))
    ;; Phase 2: Stage manifest atomically via tmp.<pid>.<seq> + rename-file.
    (let* ((sh (cas-shard-for store action-key))
           (mp (cas-manifest-path store action-key))
           (fan-dir (path-directory mp))
           (tmp (cas-next-tmp-path (CasStore-tmp-dir store) "man"))
           (manifest (CasManifest action-key entries meta))
           (committed? #f))
      (cas-ensure-dir-sharded! store sh fan-dir)
      (unwind-protect
        (begin
          (call-with-output-file tmp
            (lambda (port)
              (write (list +cas-manifest-magic+ action-key entries meta) port)
              (newline port)))
          (ffi-cas-chmod tmp #o444)
          (rename-file tmp mp)
          (set! committed? #t)
          (with-lock (CasShard-mx sh)
            (lambda () (hash-put! (CasShard-man-cache sh) action-key manifest)))
          ;; Model 42 optional write-through push to configured remote mirror AFTER local commit!
          (when (and write-through?
                     (CasStore-write-through? store)
                     (CasStore-remote-store store))
            (let-values (((did? _n) (cas-push-manifest! store (CasStore-remote-store store) action-key)))
              (when did?
                (atomic-fxbox-fetch-add! (CasStore-remote-pushes-box store) 1 (memory-order relaxed)))))
          manifest)
        (unless committed?
          (cas-safe-unlink! tmp))))))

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
                  (let ((data (with-catch
                               (lambda (exn)
                                 (if (no-such-file-or-directory-exception? exn)
                                   #f
                                   (raise exn)))
                               (lambda () (call-with-input-file mp read)))))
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
          (let ((dig (vector-ref (car outs) 1)))
            (when lease (cas-lease-pin! store lease dig))
            (if (cas-has-blob? store dig)
              (loop (cdr outs))
              #f)))))))

;; Model 42 (`inv_ReadThroughVerifiesBeforeLocalCommit`, `inv_TamperedRemoteNeverPoisonsLocal`):
;; Looks up `action-key` in local CAS; on local miss, if `remote-store` is configured,
;; transparently pulls & SHA-256-verifies all blobs into local CAS before publishing manifest!
(def (cas-lookup-manifest (store :- CasStore)
                          (action-key : :string)
                          lease: (lease #f))
  (or (cas-lookup-manifest-local store action-key lease: lease)
      (let ((remote (CasStore-remote-store store)))
        (if (not remote)
          #f
          (let-values (((pulled? _n) (cas-pull-manifest! store remote action-key lease: lease)))
            (if pulled?
              (begin
                (atomic-fxbox-fetch-add! (CasStore-remote-hits-box store) 1 (memory-order relaxed))
                (cas-lookup-manifest-local store action-key lease: lease))
              #f))))))

;;;----------------------------------------------------------------------------
;;; Zero-Copy Materialization (clonefile -> read-only hardlink -> copy, atomic tmp+rename)

;; Materialize a CAS blob into `dst-path` without ever mutating an existing hardlink target.
;; Mode: 'auto (clonefile -> hardlink -> copy), 'hardlink, or 'copy.
;; Model 71 (`inv_WritableClonedStageNeverHardlinksCasBlob`): when `writable?` is `#t`,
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
    (when verify?
      (let* ((sz (file-info-size (file-info bp #t)))
             (actual (cas-sha256-file bp sz)))
        (unless (string=? actual digest)
          (raise-cas-digest-mismatch 'cas-materialize-file! digest actual))))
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
          (rename-file tmp dst-path)
          (set! done? #t)
          (atomic-fxbox-fetch-add! (CasStore-mat-box store) 1 (memory-order relaxed))
          dst-path)
        (unless done?
          (cas-safe-unlink! tmp))))))

;; Materialize all outputs of a CasManifest into `target-dir` under an active lease.
(def (cas-materialize-manifest! (store :- CasStore)
                                (manifest :- CasManifest)
                                (target-dir : :string)
                                mode: (mode 'auto)
                                verify?: (verify? #f))
  (cas-with-lease
   store
   (lambda (lease)
     (cas-lease-pin! store lease (CasManifest-action-key manifest))
     (for-each
      (lambda (entry)
        (cas-lease-pin! store lease (vector-ref entry 1)))
      (CasManifest-outputs manifest))
     (map
      (lambda (entry)
        (let ((rel (vector-ref entry 0))
              (dig (vector-ref entry 1))
              (exec? (vector-ref entry 3)))
          (cas-materialize-file! store dig (path-expand rel target-dir)
                                 executable?: exec? mode: mode verify?: verify?)))
      (CasManifest-outputs manifest)))))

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
      ;; Strict Model 35 safety: active lease present -> defer sweep cleanly!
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
        ;; Also sweep any manifest referencing a reclaimed blob (preserving inv_NoDanglingManifest!).
        (when (fx> reclaimed-blobs 0)
          (for-each
           (lambda (m)
             (let* ((mp (vector-ref m 0))
                    (fname (vector-ref m 1))
                    (akey (if (and (> (string-length fname) 5)
                                   (string=? (substring fname (- (string-length fname) 5) (string-length fname)) ".sexp"))
                            (substring fname 0 (- (string-length fname) 5))
                            fname)))
               (unless (hash-get pinned-set akey)
                 (let ((data (with-catch
                              (lambda (exn)
                                (if (no-such-file-or-directory-exception? exn) #f (raise exn)))
                              (lambda () (call-with-input-file mp read)))))
                   (when (and (pair? data) (eq? (car data) +cas-manifest-magic+) (fx= (length data) 4))
                     (let ((outs (caddr data)))
                       (when (ormap (lambda (e) (hash-get deleted-digests (vector-ref e 1))) outs)
                         (let ((sh (cas-shard-for store akey)))
                           (with-lock (CasShard-mx sh)
                             (lambda () (hash-remove! (CasShard-man-cache sh) akey))))
                         (cas-safe-unlink! mp))))))))
           (cas-collect-files-under (CasStore-manifests-dir store))))
        (atomic-fxbox-fetch-add! (CasStore-gc-blobs-box store) reclaimed-blobs (memory-order relaxed))
        (atomic-fxbox-fetch-add! (CasStore-gc-bytes-box store) reclaimed-bytes (memory-order relaxed))
        (list reclaimed-blobs: reclaimed-blobs
              reclaimed-bytes: reclaimed-bytes
              remaining-bytes: (- total-bytes reclaimed-bytes)
              deferred-by-lease?: #f)))))

;;;----------------------------------------------------------------------------
;;; Zero-Trust Shared / Remote Binary Cache Synchronization (Model 41)
;;;   - inv_RemotePushBlobsBeforeManifest:       All blobs verified & committed BEFORE manifest write
;;;   - inv_RemotePullVerifiesEveryBlobDigest:   Every pulled blob re-hashes SHA-256 before local commit
;;;   - inv_RemotePullAtomicManifestLast:        Local manifest published ONLY after all blobs succeed
;;;   - inv_RemoteGcRespectsLocalMaterialization: Local store holds independent atomic blob copies

(def (cas-list-manifests (store :- CasStore))
  (let ((acc '()))
    (for-each
     (lambda (m)
       (let ((fname (vector-ref m 1)))
         (when (and (> (string-length fname) 5)
                    (string=? (substring fname (- (string-length fname) 5) (string-length fname)) ".sexp"))
           (let ((akey (substring fname 0 (- (string-length fname) 5))))
             (when (cas-valid-hex-key? akey)
               (set! acc (cons akey acc)))))))
     (cas-collect-files-under (CasStore-manifests-dir store)))
    (list-sort string<? acc)))

(def (cas-copy-verified-blob! (src :- CasStore)
                              (dst :- CasStore)
                              (dig : :string)
                              executable?: (exec? #f)
                              lease: (lease #f))
  (if (cas-has-blob? dst dig)
    #f
    (let* ((bytes (cas-get-bytes src dig verify?: #t))
           (actual (cas-put-bytes! dst bytes executable?: exec? lease: lease)))
      (unless (string=? actual dig)
        (raise-cas-digest-mismatch 'cas-copy-verified-blob! dig actual))
      #t)))

(def (cas-transfer-manifest! (src :- CasStore)
                             (dst :- CasStore)
                             (action-key : :string)
                             lease: (dst-lease #f))
  (if (cas-lookup-manifest-local dst action-key lease: dst-lease)
    (values #f 0)
    (cas-with-lease
     src
     (lambda (src-lease)
       (let ((man (cas-lookup-manifest-local src action-key lease: src-lease)))
         (if (not man)
           (values #f 0)
           (let ((copied 0))
             ;; Phase 1 (Model 41/42): Verify SHA-256 & commit EVERY blob to dst BEFORE manifest!
             (for-each
              (lambda (entry)
                (let ((dig (vector-ref entry 1))
                      (exec? (vector-ref entry 3)))
                  (when (cas-copy-verified-blob! src dst dig executable?: exec? lease: dst-lease)
                    (set! copied (fx+ copied 1)))))
              (CasManifest-outputs man))
             ;; Phase 2 (Model 41/42): Atomically publish manifest LAST (write-through?: #f)!
             (cas-publish-manifest! dst action-key
                                    (CasManifest-outputs man)
                                    meta: (CasManifest-meta man)
                                    lease: dst-lease
                                    write-through?: #f)
             (values #t copied))))))))

(def (cas-ensure-store store-or-dir)
  (if (CasStore? store-or-dir)
    store-or-dir
    (open-cas-store store-or-dir)))

(def (cas-ensure-remote remote-or-dir (auth-token #f))
  (cond
   ((CasHttpRemote? remote-or-dir) remote-or-dir)
   ((cas-http-url? remote-or-dir) (make-cas-http-remote remote-or-dir auth-token: auth-token))
   (else (cas-ensure-store remote-or-dir))))

;;;----------------------------------------------------------------------------
;;; Zero-Trust HTTP/1.1 REST Remote CAS Client (Model 43)
;;;   - inv_HttpPushBlobsBeforeManifest:          HEAD/PUT all blobs BEFORE PUT manifest
;;;   - inv_HttpPullVerifiesSha256NoPoison:       Re-hash SHA-256 locally on every GET blob
;;;   - inv_LocalNoDanglingManifestAfterHttpPull: Publish local manifest ONLY after all blobs verified

;; Model 60 (`inv_LocalCasNeverLoadsHttp`, `inv_HttpLazyInitAtMostOnce`):
;; Load `:std/net/http/client` strictly on first `CasHttpRemote` operation via
;; native Gerbil `load-module`, serialized by `+cas-http-client-mx+` so local-only
;; CAS startup pays zero HTTP/TLS/`:std/io` import cost and concurrent remote sync
;; workers initialize the dispatch table at most once.
(def +cas-http-client-mx+ (make-mutex 'std/make/cas/http-client))
(def +cas-http-client-ops+ #f)

(def (cas-ensure-http-client!)
  (with-lock +cas-http-client-mx+
    (lambda ()
      (or +cas-http-client-ops+
          (begin
            (load-module "std/net/http/client")
            (let ((ops
                   (vector
                    (##global-var-ref (##make-global-var 'std/net/http/client/methods#http-get))
                    (##global-var-ref (##make-global-var 'std/net/http/client/methods#http-head))
                    (##global-var-ref (##make-global-var 'std/net/http/client/methods#http-put))
                    (##global-var-ref (##make-global-var 'std/net/http/client/request#Request-status))
                    (##global-var-ref (##make-global-var 'std/net/http/client/request#Request-content))
                    (##global-var-ref (##make-global-var 'std/net/http/client/request#Request-close)))))
              (set! +cas-http-client-ops+ ops)
              ops))))))

(def (cas-http-get url headers: (headers '()))
  ((vector-ref (cas-ensure-http-client!) 0) url headers: headers))

(def (cas-http-head url headers: (headers '()))
  ((vector-ref (cas-ensure-http-client!) 1) url headers: headers))

(def (cas-http-put url headers: (headers '()) body: (body #f))
  ((vector-ref (cas-ensure-http-client!) 2) url headers: headers body: body))

(def (cas-http-request-status req)
  ((vector-ref (cas-ensure-http-client!) 3) req))

(def (cas-http-request-content req)
  ((vector-ref (cas-ensure-http-client!) 4) req))

(def (cas-http-request-close req)
  ((vector-ref (cas-ensure-http-client!) 5) req))

(def (cas-http-ok-write-status? st)
  (or (fx= st 200) (fx= st 201) (fx= st 204)))

(def (cas-http-head-present? (rem :- CasHttpRemote) url)
  (let ((req (cas-http-head url headers: (CasHttpRemote-headers rem))))
    (unwind-protect
      (fx= (cas-http-request-status req) 200)
      (cas-http-request-close req))))

(def (cas-http-put-blob! (rem :- CasHttpRemote) (local :- CasStore) (dig : :string))
  (let ((url (string-append (CasHttpRemote-base-url rem) "/cas/blobs/" dig)))
    (if (cas-http-head-present? rem url)
      #f
      (let* ((bytes (cas-get-bytes local dig verify?: #t))
             (hdrs (cons '("Content-Type" . "application/octet-stream")
                         (CasHttpRemote-headers rem)))
             (req (cas-http-put url headers: hdrs body: bytes)))
        (unwind-protect
          (let ((st (cas-http-request-status req)))
            (unless (cas-http-ok-write-status? st)
              (error "HTTP CAS blob PUT failed" url st))
            #t)
          (cas-http-request-close req))))))

(def (cas-http-push-manifest! (local :- CasStore) (rem :- CasHttpRemote) (action-key : :string))
  (let ((man-url (string-append (CasHttpRemote-base-url rem) "/cas/manifests/" action-key)))
    (if (cas-http-head-present? rem man-url)
      (values #f 0)
      (cas-with-lease
       local
       (lambda (llease)
         (let ((man (cas-lookup-manifest-local local action-key lease: llease)))
           (if (not man)
             (values #f 0)
             (let ((uploaded 0))
               ;; Phase 1 (Model 43 inv_HttpPushBlobsBeforeManifest):
               ;; Upload & verify EVERY output blob BEFORE publishing manifest!
               (for-each
                (lambda (entry)
                  (let ((dig (vector-ref entry 1)))
                    (when (cas-http-put-blob! rem local dig)
                      (set! uploaded (fx+ uploaded 1)))))
                (CasManifest-outputs man))
               ;; Phase 2: PUT manifest LAST!
               (let* ((payload (string->utf8
                                (call-with-output-string
                                 (lambda (p)
                                   (write (list +cas-manifest-magic+
                                                action-key
                                                (CasManifest-outputs man)
                                                (CasManifest-meta man))
                                          p)
                                   (newline p)))))
                      (hdrs (cons '("Content-Type" . "application/octet-stream")
                                  (CasHttpRemote-headers rem)))
                      (req (cas-http-put man-url headers: hdrs body: payload)))
                 (unwind-protect
                   (let ((st (cas-http-request-status req)))
                     (unless (cas-http-ok-write-status? st)
                       (error "HTTP CAS manifest PUT failed" man-url st))
                     (values #t uploaded))
                   (cas-http-request-close req)))))))))))

(def (cas-http-pull-manifest! (local :- CasStore)
                              (rem :- CasHttpRemote)
                              (action-key : :string)
                              lease: (dst-lease #f))
  (if (cas-lookup-manifest-local local action-key lease: dst-lease)
    (values #f 0)
    (let* ((man-url (string-append (CasHttpRemote-base-url rem) "/cas/manifests/" action-key))
           (req (cas-http-get man-url headers: (CasHttpRemote-headers rem)))
           (st (cas-http-request-status req)))
      (cond
       ((fx= st 404)
        (cas-http-request-close req)
        (values #f 0))
       ((not (fx= st 200))
        (cas-http-request-close req)
        (error "HTTP CAS manifest GET failed" man-url st))
       (else
        (let* ((body (cas-http-request-content req))
               (data (call-with-input-string (utf8->string body) read)))
          (if (not (and (pair? data)
                        (eq? (car data) +cas-manifest-magic+)
                        (fx= (length data) 4)))
            (values #f 0)
            (let ((entries (caddr data))
                  (meta (cadddr data))
                  (downloaded 0))
              ;; Phase 1 (Model 43 inv_HttpPullVerifiesSha256NoPoison):
              ;; Fetch & locally SHA-256-verify EVERY blob BEFORE publishing local manifest!
              (for-each
               (lambda (entry)
                 (let ((dig (vector-ref entry 1))
                       (exec? (vector-ref entry 3)))
                   (if (cas-has-blob? local dig)
                     (when dst-lease (cas-lease-pin! local dst-lease dig))
                     (let* ((burl (string-append (CasHttpRemote-base-url rem) "/cas/blobs/" dig))
                            (breq (cas-http-get burl headers: (CasHttpRemote-headers rem)))
                            (bst (cas-http-request-status breq)))
                       (unless (fx= bst 200)
                         (cas-http-request-close breq)
                         (raise-cas-missing-blob 'cas-http-pull-manifest! dig))
                       (let ((bytes (cas-http-request-content breq)))
                         ;; Re-hashes SHA-256 locally: raises CasDigestMismatchError on ANY tamper!
                         (cas-put-bytes! local bytes
                                         expected-digest: dig
                                         executable?: exec?
                                         lease: dst-lease)
                         (set! downloaded (fx+ downloaded 1)))))))
               entries)
              ;; Phase 2 (Model 43 inv_LocalNoDanglingManifestAfterHttpPull):
              ;; Atomically publish local manifest LAST (write-through?: #f)!
              (cas-publish-manifest! local action-key entries
                                     meta: meta
                                     lease: dst-lease
                                     write-through?: #f)
              (values #t downloaded)))))))))

(def (cas-http-list-manifests (rem :- CasHttpRemote))
  (let* ((url (string-append (CasHttpRemote-base-url rem) "/cas/manifests"))
         (req (cas-http-get url headers: (CasHttpRemote-headers rem)))
         (st (cas-http-request-status req)))
    (unless (fx= st 200)
      (cas-http-request-close req)
      (error "HTTP CAS manifest list GET failed" url st))
    (let* ((body (cas-http-request-content req))
           (data (call-with-input-string (utf8->string body) read)))
      (if (list? data)
        (filter cas-valid-hex-key? data)
        '()))))

(def (cas-push-manifest! (local :- CasStore) remote-or-dir (action-key : :string))
  (let ((remote (cas-ensure-remote remote-or-dir)))
    (if (CasHttpRemote? remote)
      (cas-http-push-manifest! local remote action-key)
      (cas-with-lease
       remote
       (lambda (rlease)
         (cas-transfer-manifest! local remote action-key lease: rlease))))))

(def (cas-pull-manifest! (local :- CasStore) remote-or-dir (action-key : :string) lease: (lease #f))
  (let ((remote (cas-ensure-remote remote-or-dir)))
    (if (CasHttpRemote? remote)
      (if lease
        (cas-http-pull-manifest! local remote action-key lease: lease)
        (cas-with-lease
         local
         (lambda (llease)
           (cas-http-pull-manifest! local remote action-key lease: llease))))
      (if lease
        (cas-transfer-manifest! remote local action-key lease: lease)
        (cas-with-lease
         local
         (lambda (llease)
           (cas-transfer-manifest! remote local action-key lease: llease)))))))

;; Model 44 (`inv_ParallelPushBlobsBeforeManifest`, `inv_ParallelPullVerifiesBeforeCommit`):
;; Bounded-concurrency parallel bulk sync over `:std/sync/nursery` + lock-free atomic cursor.
(def (cas-for-each-parallel keys concurrency proc)
  (let* ((vec (list->vector keys))
         (n (vector-length vec))
         (workers (min (max 1 concurrency) n)))
    (cond
     ((fx= n 0) (void))
     ((fx= workers 1)
      (let lp ((i 0))
        (when (fx< i n)
          (proc (vector-ref vec i))
          (lp (fx+ i 1)))))
     (else
      (let ((cursor (make-atomic-fxbox 0)))
        (with-nursery
         (lambda (nur)
           (let lp ((w 0))
             (when (fx< w workers)
               (nursery-spawn/name nur 'cas-sync-worker
                 (lambda ()
                   (let loop ()
                     (let ((idx (atomic-fxbox-fetch-add! cursor 1 (memory-order relaxed))))
                       (when (fx< idx n)
                         (proc (vector-ref vec idx))
                         (loop))))))
               (lp (fx+ w 1)))))
         name: 'cas-parallel-sync))))))

(def (cas-sync-push! (local :- CasStore) remote-or-dir
                     concurrency: (concurrency 8)
                     auth-token: (auth-token #f))
  (let ((remote (cas-ensure-remote remote-or-dir auth-token))
        (keys (cas-list-manifests local))
        (pushed-box (make-atomic-fxbox 0))
        (skipped-box (make-atomic-fxbox 0))
        (blobs-box (make-atomic-fxbox 0)))
    (if (CasHttpRemote? remote)
      (cas-for-each-parallel
       keys concurrency
       (lambda (akey)
         (let-values (((did? nblobs) (cas-http-push-manifest! local remote akey)))
           (if did?
             (begin
               (atomic-fxbox-fetch-add! pushed-box 1 (memory-order relaxed))
               (atomic-fxbox-fetch-add! blobs-box nblobs (memory-order relaxed)))
             (atomic-fxbox-fetch-add! skipped-box 1 (memory-order relaxed))))))
      (cas-with-lease
       remote
       (lambda (rlease)
         (cas-for-each-parallel
          keys concurrency
          (lambda (akey)
            (let-values (((did? nblobs) (cas-transfer-manifest! local remote akey lease: rlease)))
              (if did?
                (begin
                  (atomic-fxbox-fetch-add! pushed-box 1 (memory-order relaxed))
                  (atomic-fxbox-fetch-add! blobs-box nblobs (memory-order relaxed)))
                (atomic-fxbox-fetch-add! skipped-box 1 (memory-order relaxed)))))))))
    (list pushed: (atomic-fxbox-ref pushed-box (memory-order acquire))
          skipped: (atomic-fxbox-ref skipped-box (memory-order acquire))
          blobs-transferred: (atomic-fxbox-ref blobs-box (memory-order acquire)))))

(def (cas-sync-pull! (local :- CasStore) remote-or-dir
                     concurrency: (concurrency 8)
                     auth-token: (auth-token #f))
  (let ((remote (cas-ensure-remote remote-or-dir auth-token))
        (pushed-box (make-atomic-fxbox 0))
        (skipped-box (make-atomic-fxbox 0))
        (blobs-box (make-atomic-fxbox 0)))
    (cas-with-lease
     local
     (lambda (llease)
       (let ((keys (if (CasHttpRemote? remote)
                     (cas-http-list-manifests remote)
                     (cas-list-manifests remote))))
         (cas-for-each-parallel
          keys concurrency
          (lambda (akey)
            (let-values (((did? nblobs)
                          (if (CasHttpRemote? remote)
                            (cas-http-pull-manifest! local remote akey lease: llease)
                            (cas-transfer-manifest! remote local akey lease: llease))))
              (if did?
                (begin
                  (atomic-fxbox-fetch-add! pushed-box 1 (memory-order relaxed))
                  (atomic-fxbox-fetch-add! blobs-box nblobs (memory-order relaxed)))
                (atomic-fxbox-fetch-add! skipped-box 1 (memory-order relaxed)))))))))
    (list pulled: (atomic-fxbox-ref pushed-box (memory-order acquire))
          skipped: (atomic-fxbox-ref skipped-box (memory-order acquire))
          blobs-transferred: (atomic-fxbox-ref blobs-box (memory-order acquire)))))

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

;;;----------------------------------------------------------------------------
;;; Model 42 & Model 59: Single-Source Content-Addressed Executable Object CAS
;;; (`.c` + `.o` Atomic Pair Cache with Fail-Closed C-FFI `#include` Bypass Guard)

(def (u8vector-contains-ascii? (bv : :u8vector) (needle : :string))
  (let ((n (u8vector-length bv))
        (m (string-length needle)))
    (if (fx> m n)
      #f
      (let ((b0 (char->integer (string-ref needle 0)))
            (limit (fx- n m)))
        (let lp ((i 0))
          (cond
           ((fx> i limit) #f)
           ((fx= (u8vector-ref bv i) b0)
            (let eq-lp ((j 1))
              (cond
               ((fx= j m) #t)
               ((fx= (u8vector-ref bv (fx+ i j))
                     (char->integer (string-ref needle j)))
                (eq-lp (fx1+ j)))
               (else (lp (fx1+ i))))))
           (else (lp (fx1+ i)))))))))

;; Model 59 (`inv_NoFfiIncludeModuleInCas`, `inv_ZeroStaleOrTornExeObjHit`):
;; Detect C-FFI header includes (`#include` / `c-declare`) inside emitted `.scm`
;; bytes. Kept for backward callers; Model 63 (`cas-scm-has-c-ffi?`) refines
;; classification so pure-Scheme modules mentioning `"#include"` in string literals
;; hit direct CAS while real C-FFI forms use `-MD -MF` depfile-bound CAS.
(def (cas-scm-has-c-include? (bytes : :u8vector))
  (or (u8vector-contains-ascii? bytes "#include")
      (u8vector-contains-ascii? bytes "c-declare")))

;; Model 63 (`inv_PureSchemeStringLiteralHitsDirectCas`):
;; Detect actual Gambit C-FFI forms inside emitted `.scm` bytes rather than
;; raw `"#include"` substrings in pure-Scheme string literals.
(def (cas-scm-has-c-ffi? (bytes : :u8vector))
  (or (u8vector-contains-ascii? bytes "(c-declare")
      (u8vector-contains-ascii? bytes "(##c-declare")
      (u8vector-contains-ascii? bytes "(c-initialize")
      (u8vector-contains-ascii? bytes "(##c-initialize")
      (u8vector-contains-ascii? bytes "(c-define")
      (u8vector-contains-ascii? bytes "(##c-define")
      (u8vector-contains-ascii? bytes "(c-lambda")
      (u8vector-contains-ascii? bytes "(##c-lambda")))

;; Model 63/66 (`inv_FfiCommitRequiresValidDepfileAndNoRace`, `inv_NoStaleFfiObjAfterHeaderEdit`):
;; Delegate `-MD -MF` Makefile depfile parsing to canonical `gxc#parse-cc-depfile`
;; (Rule 4d single source of truth) and sort normalized header paths deterministically.
(def (cas-parse-cc-depfile (depfile : :string) (primary-c : :string))
  (let ((headers (parse-cc-depfile depfile primary-c)))
    (and (pair? headers)
         (list-sort string<? headers))))

(def (cas-default-exe-abi-sig)
  (let* ((gsc (or (getenv "GERBIL_GSC" #f) "gsc"))
         (gcc (or (getenv "GERBIL_GCC" #f) (getenv "CC" #f) "gcc"))
         (gsc-stat
          (and (file-exists? gsc)
               (with-catch
                (lambda (e)
                  (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
                    #f
                    (raise e)))
                (lambda ()
                  (let ((fi (file-info gsc)))
                    (list (file-info-size fi)
                          (time->seconds (file-info-last-modification-time fi)))))))))
    (hex-encode
     (cas-sha256-bytes
      (string->utf8
       (call-with-output-string
        (lambda (p)
          (write (list 'gerbil-exe-obj-abi-v2
                       (gerbil-version-string)
                       (system-type-string)
                       gsc gsc-stat gcc)
                 p))))))))

;; Model 61 (`inv_BaseDigestMemoFreshness`, `inv_LinkCasKeyBindsAllLinkerInfo`):
;; Stat-validated `(abs-path, size, mtime) -> sha256-hex` memo for immutable large
;; base link files such as `libgerbil_.c` (24 MB, ~18 ms once per process, 0 ms thereafter).
(def +cas-file-sha256-memo-mx+ (make-mutex 'std/make/cas/file-sha256-memo))
(def +cas-file-sha256-memo+ (make-hash-table-string))

(def (cas-file-sha256-memo path)
  (let* ((abs (path-normalize (path-expand path)))
         (fi (file-info abs #t))
         (sz (file-info-size fi))
         (mt (time->seconds (file-info-last-modification-time fi)))
         (hit (with-lock +cas-file-sha256-memo-mx+
                (lambda ()
                  (let ((entry (hash-get +cas-file-sha256-memo+ abs)))
                    (and entry
                         (eqv? (vector-ref entry 0) sz)
                         (equal? (vector-ref entry 1) mt)
                         (vector-ref entry 2)))))))
    (or hit
        (let ((dig (cas-sha256-file abs sz)))
          (with-lock +cas-file-sha256-memo-mx+
            (lambda ()
              (hash-put! +cas-file-sha256-memo+ abs (vector sz mt dig))))
          dig))))

;; Seed `+cas-file-sha256-memo+` with an already-verified CAS blob digest right after
;; materialization + causal mtime refresh, eliminating redundant disk reads during
;; downstream Stage-0 and package bundle link hashing.
(def (cas-memo-record-file-sha256! path dig)
  (when (and (string? path) (string? dig))
    (with-catch
     (lambda (e)
       (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
         (void)
         (raise e)))
     (lambda ()
       (let* ((abs (path-normalize (path-expand path)))
              (fi (file-info abs #t))
              (sz (file-info-size fi))
              (mt (time->seconds (file-info-last-modification-time fi))))
         (with-lock +cas-file-sha256-memo-mx+
           (lambda ()
             (hash-put! +cas-file-sha256-memo+ abs (vector sz mt dig)))))))))

(def +cas-linker-info-memo-mx+ (make-mutex 'std/make/cas/linker-info-memo))
(def +cas-linker-info-memo+ (make-hash-table-string))

(def (cas-extract-c-linker-info-memo path)
  (with-catch
   (lambda (e)
     (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
       #f
       (raise e)))
   (lambda ()
     (let* ((abs (path-normalize (path-expand path)))
            (fi (file-info abs #t))
            (sz (file-info-size fi))
            (mt (time->seconds (file-info-last-modification-time fi)))
            (hit (with-lock +cas-linker-info-memo-mx+
                   (lambda ()
                     (let ((entry (hash-get +cas-linker-info-memo+ abs)))
                       (and entry
                            (eqv? (vector-ref entry 0) sz)
                            (equal? (vector-ref entry 1) mt)
                            entry))))))
       (if hit
         (vector-ref hit 2)
         (let ((dig (cas-extract-c-linker-info abs)))
           (with-lock +cas-linker-info-memo-mx+
             (lambda ()
               (hash-put! +cas-linker-info-memo+ abs (vector sz mt dig))))
           dig))))))

(def (u8vector-find-ascii-from (bv : :u8vector) (needle : :string) (start : :fixnum))
  (let ((n (u8vector-length bv))
        (m (string-length needle)))
    (if (or (fx< start 0) (fx> (fx+ start m) n))
      #f
      (let ((b0 (char->integer (string-ref needle 0)))
            (limit (fx- n m)))
        (let lp ((i start))
          (cond
           ((fx> i limit) #f)
           ((fx= (u8vector-ref bv i) b0)
            (let eq-lp ((j 1))
              (cond
               ((fx= j m) i)
               ((fx= (u8vector-ref bv (fx+ i j))
                     (char->integer (string-ref needle j)))
                (eq-lp (fx1+ j)))
               (else (lp (fx1+ i))))))
           (else (lp (fx1+ i)))))))))

(def +cas-linker-info-max-bytes+ 4194304) ; 4 MiB safety cap for `#ifdef ___LINKER_INFO` header

;; Model 61 (`inv_LinkCasKeyBindsAllLinkerInfo`, `inv_LinkCasBypassOnWarningsOrMalformed`):
;; Extract and SHA-256 hash ONLY the exact Gambit `#ifdef ___LINKER_INFO ... #else`
;; S-expression header from a generated `.c` file (stops reading immediately at `\n#else`,
;; never reading C function bodies). Returns 64-hex digest or #f fail-closed on malformed files.
(def (cas-extract-c-linker-info (path : :string))
  (with-catch
   (lambda (e)
     (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
       #f
       (raise e)))
   (lambda ()
     (let ((chunks '())
           (buf (make-u8vector 4096))
           (total 0)
           (found-else? #f)
           (valid-prefix? #t))
       (call-with-input-file [path: path]
         (lambda (port)
           (let loop ()
             (let ((rd (read-subu8vector buf 0 4096 port)))
               (when (fx> rd 0)
                 (when (fx= total 0)
                   (unless (and (fx>= rd 21)
                                (let eq-lp ((j 0))
                                  (or (fx= j 21)
                                      (and (fx= (u8vector-ref buf j)
                                                (char->integer (string-ref "#ifdef ___LINKER_INFO" j)))
                                           (eq-lp (fx1+ j))))))
                     (set! valid-prefix? #f)))
                 (when valid-prefix?
                   (let ((chunk (subu8vector buf 0 rd)))
                     (set! chunks (cons chunk chunks))
                     (set! total (fx+ total rd))
                     ;; Check current chunk (and boundary across previous chunk) for `\n#else`
                     (let ((tail (if (and (pair? (cdr chunks))
                                          (fx>= (u8vector-length (cadr chunks)) 8))
                                   (let* ((prev (cadr chunks))
                                          (plen (u8vector-length prev)))
                                     (u8vector-append (subu8vector prev (fx- plen 8) plen) chunk))
                                   (if (pair? (cdr chunks))
                                     (u8vector-append (cadr chunks) chunk)
                                     chunk))))
                       (if (u8vector-find-ascii-from tail "\n#else" 0)
                         (set! found-else? #t)
                         (when (fx< total +cas-linker-info-max-bytes+)
                           (loop)))))))))))
       (and valid-prefix?
            found-else?
            (let* ((hdr (apply u8vector-append (reverse chunks)))
                   (sexp-start (u8vector-find-ascii-from hdr "\n(" 0))
                   (else-pos (and sexp-start (u8vector-find-ascii-from hdr "\n#else" sexp-start))))
              (and sexp-start
                   else-pos
                   (fx> else-pos sexp-start)
                   (let ((slice (subu8vector hdr (fx1+ sexp-start) else-pos)))
                     (hex-encode (cas-sha256-bytes slice))))))))))

;; Single authoritative executable per-module (`.c`, `.o`) AND Merkle `___LINKER_INFO`
;; link-stub (`<bin>__exe_.o`) CAS hook shared by `:std/make` and `:std/make/compiler-graph`.
;; Model 71 (`inv_CasHitMaterializesDepfileAndCausalMtimes`):
;; Atomically synthesize a canonical GCC/Clang-compatible Makefile depfile on CAS hit
;; so downstream `gsc-depfile-headers-fresh?` and `resolve-exe-shared-stage` verify
;; header freshness cleanly without recompiling.
(def (cas-escape-dep-path s)
  (let ((out (open-output-string))
        (n (string-length s)))
    (let lp ((i 0))
      (if (fx>= i n)
        (get-output-string out)
        (let ((c (string-ref s i)))
          (cond
           ((eqv? c #\space) (write-char #\\ out) (write-char #\space out))
           ((eqv? c #\$) (write-char #\$ out) (write-char #\$ out))
           (else (write-char c out)))
          (lp (fx1+ i)))))))

(def (cas-write-cc-depfile! depfile-dest o-dest c-dest headers)
  (when (and (string? depfile-dest) (pair? headers))
    (let* ((dir (path-directory depfile-dest))
           (_ (when (and (> (string-length dir) 0) (not (file-exists? dir)))
                (with-catch
                 (lambda (exn)
                   (unless (file-exists? dir) (raise exn)))
                 (lambda () (create-directory* dir)))))
           (tmp (cas-next-tmp-path (if (> (string-length dir) 0) dir ".") "dep"))
           (done? #f))
      (unwind-protect
        (begin
          (call-with-output-file tmp
            (lambda (port)
              (display (cas-escape-dep-path o-dest) port)
              (display ": " port)
              (display (cas-escape-dep-path c-dest) port)
              (for-each
                (lambda (h)
                  (display " " port)
                  (display (cas-escape-dep-path h) port))
                headers)
              (newline port)))
          (rename-file tmp depfile-dest)
          (set! done? #t))
        (unless done?
          (cas-safe-unlink! tmp))))))

(def (cas-default-pure-headers)
  (let* ((home (or (getenv "GERBIL_BUILD_PREFIX" #f) (gerbil-home)))
         (gh (and (string? home) (path-expand "include/gambit.h" home))))
    (if (and gh (file-exists? gh))
      (list (path-normalize gh))
      '())))

;; Model 71 (`inv_DynStageNamespaceAndOptIsolation`):
;; Canonical SHA-256 of a compiler-emitted `.scm` file that normalizes ONLY the
;; non-deterministic `(define <mod>::timestamp <digits>)` header form (Model 32)
;; so unchanged modules hit CAS deterministically across clean `rm -rf lib` rebuilds.
(def (cas-scm-canonical-sha256 bytes)
  (let* ((len (u8vector-length bytes))
         (marker (string->utf8 "::timestamp"))
         (mlen (u8vector-length marker))
         (def-marker (string->utf8 "(define "))
         (dlen (u8vector-length def-marker))
         (scan-limit (fxmin len 1024))
         (pos (let outer ((i 0))
                (if (fx> (fx+ i mlen) scan-limit)
                  #f
                  (if (let inner ((j 0))
                        (cond
                         ((fx= j mlen) #t)
                         ((fx= (u8vector-ref bytes (fx+ i j)) (u8vector-ref marker j))
                          (inner (fx1+ j)))
                         (else #f)))
                    i
                    (outer (fx1+ i)))))))
    (if (not pos)
      (hex-encode (cas-sha256-bytes bytes))
      ;; Confirm preceding `(define <sym>` on the same form and `<ws><digits>)` after `::timestamp`
      (let* ((has-define?
              (let back ((i (fx- pos 1)))
                (cond
                 ((fx< i 0) #f)
                 ((let ((b (u8vector-ref bytes i)))
                    (or (fx= b 10) (fx= b 13) (fx= b 41)))
                  #f)
                 ((fx= (u8vector-ref bytes i) 40) ;; '('
                  (and (fx<= (fx+ i dlen) pos)
                       (let chk ((j 0))
                         (cond
                          ((fx= j dlen) #t)
                          ((fx= (u8vector-ref bytes (fx+ i j)) (u8vector-ref def-marker j))
                           (chk (fx1+ j)))
                          (else #f)))))
                 (else (back (fx- i 1))))))
             (after (fx+ pos mlen))
             (dstart (and has-define?
                          (let skip ((i after))
                            (if (fx>= i len)
                              #f
                              (let ((b (u8vector-ref bytes i)))
                                (if (or (fx= b 32) (fx= b 10) (fx= b 13) (fx= b 9))
                                  (skip (fx1+ i))
                                  (and (fx> i after) i)))))))
             (dend (and dstart
                        (let digits ((i dstart))
                          (if (fx>= i len)
                            #f
                            (let ((b (u8vector-ref bytes i)))
                              (cond
                               ((and (fx>= b 48) (fx<= b 57)) (digits (fx1+ i)))
                               ((and (fx> i dstart) (fx= b 41)) i)
                               (else #f))))))))
        (if (not dend)
          (hex-encode (cas-sha256-bytes bytes))
          (let* ((prefix-len dstart)
                 (suffix-len (fx- len dend))
                 (norm (make-u8vector (fx+ prefix-len 1 suffix-len))))
            (subu8vector-move! bytes 0 prefix-len norm 0)
            (u8vector-set! norm prefix-len 48) ;; ASCII '0'
            (subu8vector-move! bytes dend len norm (fx+ prefix-len 1))
            (hex-encode (cas-sha256-bytes norm))))))))

;; Stat-validated `(abs-path, size, mtime) -> #(canonical-sha256 has-c-ffi? phi-non-hermetic?)`
;; memo shared across Stage-0 CAS and Stage-1/2 CAS so large `.scm` artifacts (e.g. 35 MB
;; generated shader bundles) are read, classified, and hashed at most once per build.
(def +cas-scm-info-memo-mx+ (make-mutex 'std/make/cas/scm-info-memo))
(def +cas-scm-info-memo+ (make-hash-table-string))

(def (cas-scm-file-info-memo path)
  (let* ((abs (path-normalize (path-expand path)))
         (fi (file-info abs #t))
         (sz (file-info-size fi))
         (mt (time->seconds (file-info-last-modification-time fi)))
         (hit (with-lock +cas-scm-info-memo-mx+
                (lambda ()
                  (let ((entry (hash-get +cas-scm-info-memo+ abs)))
                    (and entry
                         (eqv? (vector-ref entry 0) sz)
                         (equal? (vector-ref entry 1) mt)
                         entry))))))
    (if hit
      (values (vector-ref hit 2) (vector-ref hit 3) (vector-ref hit 4))
      (let* ((bytes (read-file-u8vector abs))
             (dig (cas-scm-canonical-sha256 bytes))
             (ffi? (cas-scm-has-c-ffi? bytes))
             (nh? (and (cas-stage0-phi-scm-path? abs)
                       (cas-stage0-non-hermetic? bytes #f))))
        (with-lock +cas-scm-info-memo-mx+
          (lambda ()
            (hash-put! +cas-scm-info-memo+ abs (vector sz mt dig ffi? nh?))))
        (values dig ffi? nh?)))))

;; Returns a 5-element vector `#(lookup-fn commit-fn batch-lookup-fn link-lookup-fn link-commit-fn)`
;; compatible with `compile-executable-module/separate` (`exe-obj-cache:`) and
;; Model-71 unified library-stage CAS (`current-dynamic-stage-cas-hook`):
;;   - `lookup-fn`:       `(scm ref gsc-link-opts cc-sig c-dest o-dest [depfile-dest writable?]) -> boolean`
;;   - `commit-fn`:       `(scm ref gsc-link-opts cc-sig c-path o-path [depfile]) -> void`
;;   - `batch-lookup-fn`: `(entries gsc-link-opts cc-sig) -> list-of boolean`
;;   - `link-lookup-fn`:  `(base-c plan-c output-c stub-ref gsc-link-opts cc-sig o-dest) -> boolean`
;;   - `link-commit-fn`:  `(base-c plan-c output-c stub-ref gsc-link-opts cc-sig o-path) -> void`
(def (cas-make-exe-obj-cache-hook (cas :- CasStore) lease
                                  abi: (abi #f)
                                  on-hit: (on-hit! #f)
                                  on-miss: (on-miss! #f)
                                  on-bypass: (on-bypass! #f)
                                  on-link-hit: (on-link-hit! #f)
                                  on-link-miss: (on-link-miss! #f)
                                  workers: (workers 8))
  (let ((abi-sig (or abi (cas-default-exe-abi-sig))))
    (def (hash-sexp-key obj)
      (hex-encode
       (cas-sha256-bytes
        (string->utf8
         (call-with-output-string (lambda (p) (write obj p)))))))
    ;; Returns `(values ffi? key)`:
    ;;   - Pure Scheme: `(values #f direct-key)` (`gerbil-exe-obj-cas-v2`)
    ;;   - C-FFI form:  `(values #t base-key)`   (`gerbil-exe-ffi-deps-v1`)
    (def (classify-and-key scm ref gsc-link-opts cc-sig)
      (let-values (((scm-dig ffi? _nh) (cas-scm-file-info-memo scm)))
        (if ffi?
          (values #t (hash-sexp-key (list 'gerbil-exe-ffi-deps-v1
                                          abi-sig ref scm-dig
                                          gsc-link-opts cc-sig)))
          (values #f (hash-sexp-key (list 'gerbil-exe-obj-cas-v2
                                          abi-sig ref scm-dig
                                          gsc-link-opts cc-sig))))))
    (def (ffi-full-key base-k header-pairs)
      (hash-sexp-key (list 'gerbil-exe-ffi-obj-cas-v1 base-k header-pairs)))
    (def (materialize-obj-pair! man c-dest o-dest (depfile-dest #f) (writable? #f) (headers #f))
      (if (and depfile-dest (not (pair? headers)))
        (begin
          (when on-miss! (on-miss!))
          #f)
        (let* ((outs (CasManifest-outputs man))
               (c-entry (car outs))
               (o-entry (cadr outs)))
          ;; Zero-copy APFS clonefile(2) (or writable copy on non-APFS when writable?)
          (cas-materialize-file! cas (vector-ref c-entry 1) c-dest
                                 executable?: #f mode: 'auto writable?: writable?)
          (cas-materialize-file! cas (vector-ref o-entry 1) o-dest
                                 executable?: #f mode: 'auto writable?: writable?)
          (when writable?
            ;; Causal mtime refresh: mtime(scm) <= mtime(c-dest) <= mtime(o-dest)
            ;; and mtime(headers) <= mtime(o-dest).
            (file-last-access-and-modification-times-set! c-dest)
            (file-last-access-and-modification-times-set! o-dest))
          (cas-memo-record-file-sha256! o-dest (vector-ref o-entry 1))
          (when (and depfile-dest (pair? headers))
            (cas-write-cc-depfile! depfile-dest o-dest c-dest headers))
          (when on-hit! (on-hit!))
          #t)))
    (def (lookup-ffi base-k c-dest o-dest (depfile-dest #f) (writable? #f))
      (let ((deps-man (cas-lookup-manifest cas base-k lease: lease)))
        (if (not (and deps-man (fx= (length (CasManifest-outputs deps-man)) 1)))
          (begin
            (when on-bypass! (on-bypass!))
            (when on-miss! (on-miss!))
            #f)
          (let* ((deps-dig (vector-ref (car (CasManifest-outputs deps-man)) 1))
                 (deps-data (with-catch
                             (lambda (e)
                               (if (or (os-exception? e)
                                       (no-such-file-or-directory-exception? e)
                                       (datum-parsing-exception? e))
                                 #f
                                 (raise e)))
                             (lambda ()
                               (let ((bv (cas-get-bytes cas deps-dig verify?: #f)))
                                 (call-with-input-string (utf8->string bv) read)))))
                 (headers (and (pair? deps-data)
                               (eq? (car deps-data) 'gerbil-exe-ffi-deps-v1)
                               (pair? (cdr deps-data))
                               (list? (cadr deps-data))
                               (pair? (cadr deps-data))
                               (cadr deps-data))))
            (if (not headers)
              (begin
                (when on-miss! (on-miss!))
                #f)
              (let lp ((hs headers) (pairs '()))
                (if (null? hs)
                  (let* ((full-k (ffi-full-key base-k (reverse pairs)))
                         (man (cas-lookup-manifest cas full-k lease: lease)))
                    (if (and man (fx= (length (CasManifest-outputs man)) 2))
                      (materialize-obj-pair! man c-dest o-dest depfile-dest writable? headers)
                      (begin
                        (when on-miss! (on-miss!))
                        #f)))
                  (let ((h (car hs)))
                    (if (and (string? h) (file-exists? h))
                      (let ((dig (with-catch
                                  (lambda (e)
                                    (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
                                      #f
                                      (raise e)))
                                  (lambda () (cas-file-sha256-memo h)))))
                        (if dig
                          (lp (cdr hs) (cons (cons h dig) pairs))
                          (begin
                            (when on-miss! (on-miss!))
                            #f)))
                      (begin
                        (when on-miss! (on-miss!))
                        #f))))))))))
    (def (lookup-fn scm ref gsc-link-opts cc-sig c-dest o-dest (depfile-dest #f) (writable? #f))
      (let-values (((ffi? k) (classify-and-key scm ref gsc-link-opts cc-sig)))
        (if ffi?
          (lookup-ffi k c-dest o-dest depfile-dest writable?)
          (let ((man (cas-lookup-manifest cas k lease: lease)))
            (if (and man (fx= (length (CasManifest-outputs man)) 2))
              (materialize-obj-pair! man c-dest o-dest depfile-dest writable?
                                     (and depfile-dest (cas-default-pure-headers)))
              (begin
                (when on-miss! (on-miss!))
                #f))))))
    (def (commit-fn scm ref gsc-link-opts cc-sig c-path o-path (depfile #f))
      (when (and (file-exists? c-path) (file-exists? o-path))
        (let-values (((ffi? k) (classify-and-key scm ref gsc-link-opts cc-sig)))
          (if (not ffi?)
            ;; Atomic pair commit: BOTH .c and .o blobs committed before manifest publish!
            (cas-publish-manifest! cas k
                                   (list (cons "obj.c" c-path)
                                         (cons "obj.o" o-path))
                                   meta: (list kind: 'exe-obj ref: ref)
                                   lease: lease)
            ;; Model 63 (`inv_FfiCommitRequiresValidDepfileAndNoRace`):
            ;; Commit C-FFI object pair ONLY when compiler emitted a valid `-MD -MF`
            ;; depfile AND every recorded header exists with `header-mtime <= o-mtime`.
            (let ((headers (and (string? depfile)
                                (file-exists? depfile)
                                (cas-parse-cc-depfile depfile c-path))))
              (when headers
                (let ((o-mtime (time->seconds (file-info-last-modification-time (file-info o-path #t)))))
                  (let lp ((hs headers) (pairs '()))
                    (if (null? hs)
                      (let* ((full-k (ffi-full-key k (reverse pairs)))
                             (deps-bytes
                              (string->utf8
                               (call-with-output-string
                                (lambda (p)
                                  (write (list 'gerbil-exe-ffi-deps-v1 headers) p)
                                  (newline p))))))
                        ;; Publish (obj.c, obj.o) at full-k FIRST, then deps index at base-k SECOND!
                        (cas-publish-manifest! cas full-k
                                               (list (cons "obj.c" c-path)
                                                     (cons "obj.o" o-path))
                                               meta: (list kind: 'exe-ffi-obj ref: ref)
                                               lease: lease)
                        (let ((deps-dig (cas-put-bytes! cas deps-bytes lease: lease)))
                          (cas-publish-manifest! cas k
                                                 (list (vector "deps.sexp" deps-dig (u8vector-length deps-bytes) #f))
                                                 meta: (list kind: 'exe-ffi-deps ref: ref)
                                                 lease: lease)))
                      (let ((h (car hs)))
                        (when (file-exists? h)
                          (let ((h-mt (time->seconds (file-info-last-modification-time (file-info h #t)))))
                            (when (<= h-mt o-mtime)
                              (lp (cdr hs) (cons (cons h (cas-file-sha256-memo h)) pairs)))))))))))))))
    (def (batch-lookup-fn items gsc-link-opts cc-sig)
      ;; items = list of (scm c-dest o-dest ref)
      (let ((eval-one
             (lambda (it)
               (let ((scm (car it))
                     (c-dest (cadr it))
                     (o-dest (caddr it))
                     (ref (cadddr it)))
                 (lookup-fn scm ref gsc-link-opts cc-sig c-dest o-dest)))))
        (if (and (fx> workers 1) (fx> (length items) 4))
          (parallel-map eval-one items workers: (min workers (length items)))
          (map eval-one items))))
    (def (link-key-or-bypass base-c plan-c output-c stub-ref gsc-link-opts cc-sig)
      (and (string? base-c)
           (file-exists? base-c)
           (not (member "-warnings" gsc-link-opts))
           (let ((out-dig (cas-extract-c-linker-info output-c)))
             (and out-dig
                  (let lp ((rest plan-c) (acc '()))
                    (if (null? rest)
                      (let* ((base-dig (cas-file-sha256-memo base-c))
                             (key-obj (list 'gerbil-exe-link-obj-cas-v1
                                            abi-sig base-dig stub-ref
                                            gsc-link-opts cc-sig
                                            (reverse acc) out-dig)))
                        (hex-encode
                         (cas-sha256-bytes
                          (string->utf8
                           (call-with-output-string (lambda (p) (write key-obj p)))))))
                      (let ((d (cas-extract-c-linker-info (car rest))))
                        (and d (lp (cdr rest) (cons d acc))))))))))
    (def (link-lookup-fn base-c plan-c output-c stub-ref gsc-link-opts cc-sig o-dest)
      (let ((k (link-key-or-bypass base-c plan-c output-c stub-ref gsc-link-opts cc-sig)))
        (if (not k)
          (begin
            (when on-link-miss! (on-link-miss!))
            #f)
          (let ((man (cas-lookup-manifest cas k lease: lease)))
            (if (and man (fx= (length (CasManifest-outputs man)) 1))
              (let ((o-entry (car (CasManifest-outputs man))))
                (cas-materialize-file! cas (vector-ref o-entry 1) o-dest executable?: #f mode: 'auto)
                (when on-link-hit! (on-link-hit!))
                #t)
              (begin
                (when on-link-miss! (on-link-miss!))
                #f))))))
    (def (link-commit-fn base-c plan-c output-c stub-ref gsc-link-opts cc-sig o-path)
      (let ((k (link-key-or-bypass base-c plan-c output-c stub-ref gsc-link-opts cc-sig)))
        (when (and k (file-exists? o-path))
          (cas-publish-manifest! cas k
                                 (list (cons "link.o" o-path))
                                 meta: (list kind: 'exe-link-obj ref: stub-ref)
                                 lease: lease))))
    (vector lookup-fn commit-fn batch-lookup-fn link-lookup-fn link-commit-fn)))

;;;----------------------------------------------------------------------------
;;; Model 72: Unified Stage-0 Frontend Content-Addressed Cache

(def +cas-stage0-syntax-markers+
  '("begin-syntax" "defsyntax" "defmacro" "define-syntax"))

(def +cas-stage0-io-markers+
  '("open-input-file" "call-with-input-file" "read-file-string"
    "read-file-u8vector" "read-file-lines" "directory-files"
    "open-process" "getenv" "current-time"))

(def (cas-u8vector-contains-any? bv needles)
  (let lp ((ns needles))
    (and (pair? ns)
         (or (and (u8vector-find-ascii-from bv (car ns) 0) #t)
             (lp (cdr ns))))))

;; Fail-closed compile-time hermeticity check (`inv_Stage0NonHermeticAndForceBypass`):
;; - When `src-mode?` is `#t` (.ss source), flags files containing BOTH a
;;   compile-time syntax form AND a filesystem/env/time IO primitive.
;; - When `src-mode?` is `#f` (compiled `~1.scm`/`~2.scm` macro phase), flags any
;;   IO/env/time primitive since all forms execute at compile time.
(def (cas-stage0-non-hermetic? bytes (src-mode? #t))
  (and (u8vector? bytes)
       (if src-mode?
         (and (cas-u8vector-contains-any? bytes +cas-stage0-syntax-markers+)
              (cas-u8vector-contains-any? bytes +cas-stage0-io-markers+))
         (cas-u8vector-contains-any? bytes +cas-stage0-io-markers+))))

(def (cas-stage0-phi-scm-path? path)
  (and (string? path)
       (string-suffix? ".scm" path)
       (let* ((base (path-strip-extension (path-strip-directory path)))
              (ti (string-rindex base #\~)))
         (and ti
              (let ((suffix (substring base (fx1+ ti) (string-length base))))
                (and (fx> (string-length suffix) 0)
                     (let ((n (string->number suffix)))
                       (and (fixnum? n) (fx> n 0)))))))))

(def (cas-stage0-phase-scm-path? path)
  (and (string? path)
       (string-suffix? ".scm" path)
       (let* ((base (path-strip-extension (path-strip-directory path)))
              (ti (string-rindex base #\~)))
         (and ti
              (let ((suffix (substring base (fx1+ ti) (string-length base))))
                (and (fx> (string-length suffix) 0)
                     (let ((n (string->number suffix)))
                       (and (fixnum? n) (fx>= n 0)))))))))

(def (cas-safe-rel-path? rel)
  (and (string? rel)
       (fx> (string-length rel) 0)
       (not (eqv? (string-ref rel 0) #\/))
       (not (string-contains rel ".."))))

;; Returns a 2-element vector `#(stage0-lookup-fn stage0-commit-fn)` sharing the
;; caller's `CasStore` and `CasLease` (Model 72):
;;   - `stage0-lookup-fn`: `(libdir srcdir mod-id srcpath gxc-opts-sig active-tbl completed-tbl)`
;;       -> `'miss` | `(cons 'need-deps missing-ids)` | `(cons 'hit jobs)`
;;   - `stage0-commit-fn`: `(libdir srcdir mod-id srcpath gxc-opts-sig dep-ids dep-files emitted-files jobs)`
;;       -> void
(def (cas-make-stage0-cache-hook (cas :- CasStore) lease
                                 abi: (abi #f)
                                 on-hit: (on-hit! #f)
                                 on-miss: (on-miss! #f))
  (let ((abi-sig (or abi (cas-default-exe-abi-sig)))
        (dep-cache-mx (make-mutex 'std/make/cas/stage0-dep-cache))
        (dep-cache (make-hash-table-string)))
    (def (hash-sexp-key obj)
      (hex-encode
       (cas-sha256-bytes
        (string->utf8
         (call-with-output-string (lambda (p) (write obj p)))))))
    (def (invalidate-dep-cache! path)
      (when (string? path)
        (with-lock dep-cache-mx
          (lambda () (hash-remove! dep-cache path)))))
    ;; Returns canonical SHA-256 hex string, or #f if missing, unreadable, or non-hermetic phi-phase.
    ;; Memoized per-build by already-normalized path to eliminate redundant stat/realpath syscalls
    ;; across hundreds of downstream modules sharing the same dependency closure.
    (def (dep-file-digest path)
      (let ((cached (with-lock dep-cache-mx
                      (lambda () (hash-get dep-cache path)))))
        (cond
         ((string? cached) cached)
         ((eq? cached 'bad) #f)
         (else
          (let ((dig
                 (with-catch
                  (lambda (e)
                    (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
                      #f
                      (raise e)))
                  (lambda ()
                    (and (file-exists? path)
                         (let ((abs-p (path-normalize (path-expand path))))
                           (if (string-suffix? ".scm" abs-p)
                             (let-values (((d _ffi nh?) (cas-scm-file-info-memo abs-p)))
                               (and (not nh?) d))
                             (cas-file-sha256-memo abs-p))))))))
            (with-lock dep-cache-mx
              (lambda () (hash-put! dep-cache path (or dig 'bad))))
            dig)))))
    (def (base-key libdir srcdir mod-id srcpath gxc-opts-sig)
      (with-catch
       (lambda (e)
         (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
           #f
           (raise e)))
       (lambda ()
         (and (file-exists? srcpath)
              (let ((bytes (read-file-u8vector srcpath)))
                (and (not (cas-stage0-non-hermetic? bytes #t))
                     (let ((src-dig (hex-encode (cas-sha256-bytes bytes))))
                       (hash-sexp-key
                        (list 'gerbil-stage0-deps-v1
                              abi-sig libdir srcdir mod-id src-dig gxc-opts-sig)))))))))
    (def (stage0-lookup-fn libdir srcdir mod-id srcpath gxc-opts-sig active-tbl completed-tbl)
      (let ((bk (base-key libdir srcdir mod-id srcpath gxc-opts-sig)))
        (if (not bk)
          (begin (when on-miss! (on-miss!)) 'miss)
          (let ((deps-man (cas-lookup-manifest cas bk lease: lease)))
            (if (not (and deps-man (fx= (length (CasManifest-outputs deps-man)) 1)))
              (begin (when on-miss! (on-miss!)) 'miss)
              (let* ((deps-dig (vector-ref (car (CasManifest-outputs deps-man)) 1))
                     (deps-data (with-catch
                                 (lambda (e)
                                   (if (or (os-exception? e)
                                           (no-such-file-or-directory-exception? e)
                                           (datum-parsing-exception? e))
                                     #f
                                     (raise e)))
                                 (lambda ()
                                   (let ((bv (cas-get-bytes cas deps-dig verify?: #f)))
                                     (call-with-input-string (utf8->string bv) read)))))
                     (valid? (and (pair? deps-data)
                                  (eq? (car deps-data) 'gerbil-stage0-deps-v1)
                                  (fx= (length deps-data) 3)
                                  (list? (cadr deps-data))
                                  (list? (caddr deps-data)))))
                (if (not valid?)
                  (begin (when on-miss! (on-miss!)) 'miss)
                  (let* ((dep-ids (cadr deps-data))
                         (dep-files (caddr deps-data))
                         ;; Model 72 (`inv_Stage0WaitActiveDepsBeforeLookup`):
                         ;; Check active in-buildspec deps BEFORE hashing any dep file!
                         (missing
                          (if active-tbl
                            (filter (lambda (d)
                                      (and (hash-get active-tbl d)
                                           (not (and completed-tbl (hash-get completed-tbl d)))))
                                    dep-ids)
                            '())))
                    (if (pair? missing)
                      (cons 'need-deps missing)
                      (let lp ((fs dep-files) (pairs '()))
                        (if (null? fs)
                          (let* ((full-k (hash-sexp-key (list 'gerbil-stage0-out-v1 bk (reverse pairs))))
                                 (out-man (cas-lookup-manifest cas full-k lease: lease)))
                            (if (not (and out-man (fx>= (length (CasManifest-outputs out-man)) 2)))
                              (begin (when on-miss! (on-miss!)) 'miss)
                              (let* ((outs (CasManifest-outputs out-man))
                                     (jobs-entry (car outs))
                                     (file-entries (cdr outs))
                                     (jobs-data
                                      (and (equal? (vector-ref jobs-entry 0) "__stage0_jobs__.sexp")
                                           (with-catch
                                            (lambda (e)
                                              (if (or (os-exception? e)
                                                      (no-such-file-or-directory-exception? e)
                                                      (datum-parsing-exception? e))
                                                #f
                                                (raise e)))
                                            (lambda ()
                                              (let ((bv (cas-get-bytes cas (vector-ref jobs-entry 1) verify?: #f)))
                                                (call-with-input-string (utf8->string bv) read))))))
                                     (jobs (and (pair? jobs-data)
                                                (eq? (car jobs-data) 'gerbil-stage0-jobs-v1)
                                                (pair? (cdr jobs-data))
                                                (list? (cadr jobs-data))
                                                (cadr jobs-data))))
                                (if (not (and jobs
                                              (andmap (lambda (e) (cas-safe-rel-path? (vector-ref e 0)))
                                                      file-entries)))
                                  (begin (when on-miss! (on-miss!)) 'miss)
                                  (begin
                                    ;; Materialize ALL Stage-0 outputs writable with causal mtimes
                                    ;; BEFORE returning ('hit . jobs) (`inv_Stage0WritableMaterializeBeforePublishAndJobs`).
                                    (for-each
                                      (lambda (entry)
                                        (let* ((rel (vector-ref entry 0))
                                               (dig (vector-ref entry 1))
                                               (dst (path-expand rel libdir)))
                                          (cas-materialize-file! cas dig dst
                                                                 executable?: #f mode: 'auto writable?: #t)
                                          (file-last-access-and-modification-times-set! dst)
                                          (let ((ndst (path-normalize (path-expand dst))))
                                            (invalidate-dep-cache! ndst)
                                            (unless (string-suffix? ".scm" ndst)
                                              (cas-memo-record-file-sha256! ndst dig)))))
                                      file-entries)
                                    (when on-hit! (on-hit!))
                                    (cons 'hit jobs))))))
                          (let ((p (car fs)))
                            (if (string? p)
                              (let ((dig (dep-file-digest p)))
                                (if dig
                                  (lp (cdr fs) (cons (cons p dig) pairs))
                                  (begin (when on-miss! (on-miss!)) 'miss)))
                              (begin (when on-miss! (on-miss!)) 'miss))))))))))))))
    (def (stage0-commit-fn libdir srcdir mod-id srcpath gxc-opts-sig dep-ids dep-files emitted-files jobs)
      (let ((bk (base-key libdir srcdir mod-id srcpath gxc-opts-sig)))
        (when (and bk (pair? emitted-files) (list? jobs))
          (let* ((norm-lib (path-expand "" (path-normalize (path-expand libdir))))
                 (nlib-len (string-length norm-lib))
                 (job-inputs (make-hash-table)))
            (for-each
              (lambda (j)
                (when (and (list? j) (fx>= (length j) 2) (string? (cadr j)) (file-exists? (cadr j)))
                  (hash-put! job-inputs (path-normalize (path-expand (cadr j))) #t)))
              jobs)
            ;; Verify all emitted files exist under libdir, are hermetic, and were not
            ;; truncated by Model 32 `rt-cutoff?` (every non-static phase `~N.scm` must be in `jobs`).
            (let check-outs ((es emitted-files) (rel-pairs '()) (max-out-mt 0.0))
              (if (null? es)
                (when (pair? rel-pairs)
                  (let* ((src-mt (time->seconds (file-info-last-modification-time (file-info srcpath #t))))
                         (uniq-ids (let ((seen (make-hash-table-eq)) (acc '()))
                                     (for-each (lambda (d)
                                                 (when (and (symbol? d) (not (hash-get seen d)))
                                                   (hash-put! seen d #t)
                                                   (set! acc (cons d acc))))
                                               dep-ids)
                                     (list-sort (lambda (a b) (string<? (symbol->string a) (symbol->string b))) acc)))
                         (uniq-files (let ((seen (make-hash-table)) (acc '()))
                                       (for-each (lambda (f)
                                                   (when (and (string? f) (file-exists? f))
                                                     (let ((nf (path-normalize (path-expand f))))
                                                       (unless (hash-get seen nf)
                                                         (hash-put! seen nf #t)
                                                         (set! acc (cons nf acc))))))
                                                 dep-files)
                                       (list-sort string<? acc))))
                    ;; Model 72 (`inv_Stage0NoMidExpandInputRaceCommit`): refuse commit if source raced
                    (when (<= src-mt max-out-mt)
                      (let check-deps ((fs uniq-files) (pairs '()))
                        (if (null? fs)
                          (let* ((full-k (hash-sexp-key (list 'gerbil-stage0-out-v1 bk (reverse pairs))))
                                 (jobs-bytes
                                  (string->utf8
                                   (call-with-output-string
                                    (lambda (p) (write (list 'gerbil-stage0-jobs-v1 jobs) p) (newline p)))))
                                 (jobs-dig (cas-put-bytes! cas jobs-bytes lease: lease))
                                 (deps-bytes
                                  (string->utf8
                                   (call-with-output-string
                                    (lambda (p) (write (list 'gerbil-stage0-deps-v1 uniq-ids uniq-files) p) (newline p)))))
                                 (deps-dig (cas-put-bytes! cas deps-bytes lease: lease)))
                            ;; Publish outputs FIRST, deps index SECOND (zero dangling manifests!)
                            (cas-publish-manifest!
                             cas full-k
                             (cons (vector "__stage0_jobs__.sexp" jobs-dig (u8vector-length jobs-bytes) #f)
                                   (reverse rel-pairs))
                             meta: (list kind: 'stage0-out id: mod-id)
                             lease: lease)
                            (cas-publish-manifest!
                             cas bk
                             (list (vector "deps.sexp" deps-dig (u8vector-length deps-bytes) #f))
                             meta: (list kind: 'stage0-deps id: mod-id)
                             lease: lease))
                          (let ((p (car fs)))
                            (when (file-exists? p)
                              (let ((mt (time->seconds (file-info-last-modification-time (file-info p #t)))))
                                (when (<= mt max-out-mt)
                                  (let ((dig (dep-file-digest p)))
                                    (when dig
                                      (check-deps (cdr fs) (cons (cons p dig) pairs)))))))))))))
                (let ((f (car es)))
                  (when (and (string? f) (file-exists? f))
                    (let ((nf (path-normalize (path-expand f))))
                      (invalidate-dep-cache! nf)
                      (when (string-prefix? norm-lib nf)
                        (let ((rel (substring nf nlib-len (string-length nf))))
                          (when (and (cas-safe-rel-path? rel)
                                     (or (string-prefix? "static/" rel)
                                         (not (cas-stage0-phase-scm-path? nf))
                                         (hash-get job-inputs nf))
                                     (or (not (cas-stage0-phi-scm-path? nf))
                                         (let-values (((_d _f nh?) (cas-scm-file-info-memo nf)))
                                           (not nh?))))
                            (let ((mt (time->seconds (file-info-last-modification-time (file-info nf #t)))))
                              (check-outs (cdr es)
                                          (cons (cons rel nf) rel-pairs)
                                          (if (> mt max-out-mt) mt max-out-mt)))))))))))))))
    (vector stage0-lookup-fn stage0-commit-fn)))

;;;----------------------------------------------------------------------------
;;; Unified Package Bundle Link CAS (Model 73: unified_bundle_link_cas.qnt)

;; Returns a 2-element vector `#(bundle-lookup-fn bundle-commit-fn)` sharing the
;; caller's single `CasStore` and `CasLease`:
;;   - `bundle-lookup-fn`:
;;       `(libdir-tag shared? gambit-libdir dyn-cc-opts rows compiled-pairs final-ld-opts dest-path) -> boolean`
;;   - `bundle-commit-fn`:
;;       `(libdir-tag shared? gambit-libdir dyn-cc-opts rows compiled-pairs final-ld-opts bundle-path) -> void`
;; where `compiled-pairs` is an ordered list of `#(rel stage-c-path stage-o-path)`.
(def (cas-make-bundle-link-cache-hook (cas :- CasStore) lease
                                      abi: (abi #f)
                                      on-hit: (on-hit! #f)
                                      on-miss: (on-miss! #f)
                                      workers: (workers 8))
  (let ((abi-sig (or abi (cas-default-exe-abi-sig))))
    (def (hash-sexp-key obj)
      (hex-encode
       (cas-sha256-bytes
        (string->utf8
         (call-with-output-string (lambda (p) (write obj p)))))))
    (def (ld-static-lib-digests final-ld-opts)
      ;; Collect any `-L<dir>` / `-L <dir>` search dirs and digest referenced
      ;; local `.a`/`.o` archives or static `lib<name>.a` inputs.
      (let* ((l-dirs
              (let lp ((fs final-ld-opts) (acc '()))
                (cond
                 ((null? fs) (reverse acc))
                 ((and (string? (car fs)) (equal? (car fs) "-L") (pair? (cdr fs)) (string? (cadr fs)))
                  (lp (cddr fs) (cons (cadr fs) acc)))
                 ((and (string? (car fs)) (fx> (string-length (car fs)) 2) (string-prefix? "-L" (car fs)))
                  (lp (cdr fs) (cons (substring (car fs) 2 (string-length (car fs))) acc)))
                 (else (lp (cdr fs) acc)))))
             (seen (make-hash-table))
             (acc '())
             (max-mt 0.0))
        (def (record-file! p)
          (when (and (string? p) (file-exists? p) (eq? (file-type p) 'regular))
            (let ((np (path-normalize (path-expand p))))
              (unless (hash-get seen np)
                (hash-put! seen np #t)
                (let ((mt (time->seconds (file-info-last-modification-time (file-info np #t))))
                      (dig (cas-file-sha256-memo np)))
                  (when (> mt max-mt) (set! max-mt mt))
                  (set! acc (cons (cons np dig) acc)))))))
        (for-each
          (lambda (f)
            (when (string? f)
              (cond
               ((and (or (string-suffix? ".a" f) (string-suffix? ".o" f))
                     (file-exists? f))
                (record-file! f))
               ((and (fx> (string-length f) 2) (string-prefix? "-l" f))
                (let ((libname (string-append "lib" (substring f 2 (string-length f)) ".a")))
                  (for-each
                    (lambda (d)
                      (let ((cand (path-expand libname d)))
                        (when (file-exists? cand)
                          (record-file! cand))))
                    l-dirs))))))
          final-ld-opts)
        (values (reverse acc) max-mt)))
    (def (digest-compiled-entry item)
      (with-catch
       (lambda (e)
         (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
           #f
           (raise e)))
       (lambda ()
         (let ((rel (vector-ref item 0))
               (c-path (vector-ref item 1))
               (o-path (vector-ref item 2)))
           (and (file-exists? c-path)
                (file-exists? o-path)
                (let ((li-dig (cas-extract-c-linker-info-memo c-path)))
                  (and li-dig
                       (let ((o-dig (cas-file-sha256-memo o-path))
                             (c-mt (time->seconds (file-info-last-modification-time (file-info c-path #t))))
                             (o-mt (time->seconds (file-info-last-modification-time (file-info o-path #t)))))
                         (vector rel o-dig li-dig (if (> c-mt o-mt) c-mt o-mt))))))))))
    (def (compute-bundle-key libdir-tag shared? gambit-libdir dyn-cc-opts rows compiled-pairs final-ld-opts)
      (with-catch
       (lambda (e)
         (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
           (values #f 0.0)
           (raise e)))
       (lambda ()
         (let ((digested
                (if (and (fx> workers 1) (fx> (length compiled-pairs) 8))
                  (parallel-map digest-compiled-entry compiled-pairs
                                workers: (min workers (length compiled-pairs)))
                  (map digest-compiled-entry compiled-pairs))))
           (if (not (andmap vector? digested))
             (values #f 0.0)
             (let-values (((static-libs ld-mt) (ld-static-lib-digests final-ld-opts)))
               (let* ((max-mt ld-mt)
                      (obj-sigs
                       (map (lambda (v)
                              (let ((mt (vector-ref v 3)))
                                (when (> mt max-mt) (set! max-mt mt)))
                              (list (vector-ref v 0) (vector-ref v 1) (vector-ref v 2)))
                            digested)))
                 (values
                  (hash-sexp-key
                   (list 'gerbil-pkg-bundle-cas-v1
                         abi-sig libdir-tag (and shared? #t) gambit-libdir dyn-cc-opts
                         rows obj-sigs final-ld-opts static-libs))
                  max-mt))))))))
    (def (bundle-lookup-fn libdir-tag shared? gambit-libdir dyn-cc-opts rows compiled-pairs final-ld-opts dest-path)
      (let-values (((k _max-mt)
                    (compute-bundle-key libdir-tag shared? gambit-libdir dyn-cc-opts
                                        rows compiled-pairs final-ld-opts)))
        (if (not k)
          (begin (when on-miss! (on-miss!)) #f)
          (let ((man (cas-lookup-manifest cas k lease: lease)))
            (if (and man (fx= (length (CasManifest-outputs man)) 1))
              (let ((dig (vector-ref (car (CasManifest-outputs man)) 1)))
                ;; Model 73 (`inv_BundleAtomicFreshInodeWritableAndCausalMtime`):
                ;; Atomic tmp+rename to fresh writable COW inode + causal mtime stamp.
                (cas-materialize-file! cas dig dest-path
                                       executable?: #f mode: 'auto writable?: #t)
                (file-last-access-and-modification-times-set! dest-path)
                (when on-hit! (on-hit!))
                #t)
              (begin (when on-miss! (on-miss!)) #f))))))
    (def (bundle-commit-fn libdir-tag shared? gambit-libdir dyn-cc-opts rows compiled-pairs final-ld-opts bundle-path)
      (when (file-exists? bundle-path)
        (let-values (((k max-in-mt)
                      (compute-bundle-key libdir-tag shared? gambit-libdir dyn-cc-opts
                                          rows compiled-pairs final-ld-opts)))
          (when k
            (let ((out-mt (time->seconds (file-info-last-modification-time (file-info bundle-path #t)))))
              ;; Model 73 (`inv_BundleNoMidLinkInputRaceCommit`): refuse commit on mid-link race.
              (when (<= max-in-mt out-mt)
                (cas-publish-manifest! cas k
                                       (list (cons "libgerbil-bundle.o1" bundle-path))
                                       meta: (list kind: 'pkg-bundle tag: libdir-tag)
                                       lease: lease)))))))
    (vector bundle-lookup-fn bundle-commit-fn)))

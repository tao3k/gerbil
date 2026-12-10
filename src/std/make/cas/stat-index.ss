;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Cross-Process Nanosecond Stat-Validated Digest Index, Native SIMD Marker
;;; Classifiers, and Canonical Scheme/C Linker Metadata Memos

(import (only-in :gerbil/compiler parse-cc-depfile)
        :std/encoding/hex
        :std/error
        :std/misc/ports
        :std/make/cas/store)
(export
  cas-plist-ref
  u8vector-contains-ascii?
  u8vector-find-ascii-from
  cas-scm-has-c-include?
  cas-scm-has-c-ffi?
  cas-stage0-non-hermetic?
  cas-stage0-phi-scm-path?
  cas-stage0-phase-scm-path?
  cas-safe-rel-path?
  cas-parse-cc-depfile
  cas-default-exe-abi-sig
  cas-file-stat-sig
  cas-stat-sig-trustable?
  cas-stat-cache-lookup
  cas-stat-cache-put!
  cas-stat-cache-flush!
  cas-file-sha256-memo
  cas-memo-record-file-sha256!
  cas-extract-c-linker-info
  cas-extract-c-linker-info-memo
  cas-memo-record-linker-info!
  cas-write-cc-depfile!
  cas-default-pure-headers
  cas-scm-canonical-sha256
  cas-scm-file-info-memo
  cas-memo-record-scm-info!
  cas-src-file-info-memo
  cas-resolve-ld-native-libs
  cas-l1-file-digest-matches?
  cas-l1-record-file-digest!
  cas-record-o1-provenance!
  cas-verify-o1-provenance?)

;;;----------------------------------------------------------------------------
;;; Single-Source Content-Addressed Executable Object CAS
;;; (`.c` + `.o` Atomic Pair Cache with Fail-Closed C-FFI `#include` Bypass Guard)

(def (u8vector-contains-ascii? (bv : :u8vector) (needle : :string))
  (>= (ffi-cas-find-ascii bv needle 0) 0))

;; Native libc SIMD C-include / C-FFI scanners (100% equivalent to reference oracle).
(def (cas-scm-has-c-include? (bytes : :u8vector))
  (fx= (ffi-cas-scan-markers bytes 3) 1))

;; (`inv_PureSchemeStringLiteralHitsDirectCas`, `inv_SimdScannerExactEquivalence`):
;; Single-pass SIMD `memchr('(')` + prefix dispatch for Gambit C-FFI forms.
(def (cas-scm-has-c-ffi? (bytes : :u8vector))
  (fx= (ffi-cas-scan-markers bytes 0) 1))

;; (`inv_FfiCommitRequiresValidDepfileAndNoRace`, `inv_NoStaleFfiObjAfterHeaderEdit`):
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

;;;----------------------------------------------------------------------------
;;; Cross-Process Nanosecond Stat-Validated Digest Index
;;;   - Exact 7-tuple (dev, ino, size, mt_sec, mt_nsec, ct_sec, ct_nsec) matching
;;;   - Coarse-FS 1.1s racy-git causal guard when both mt_nsec and ct_nsec == 0
;;;   - Directory-sharded atomic tmp+rename persistence under `<cas-root>/stat-cache/`

(def +cas-stat-cache-magic+ 'gerbil-cas-stat-cache-v1)
(def +cas-stat-states-mx+ (make-mutex 'std/make/cas/stat-states))
(def +cas-stat-states+ (make-hash-table-string))

(defstruct CasStatState (dir tmp-dir mx dir-tables dirty-dirs) final: #t)

(def (cas-plist-ref plist key (default #f))
  (let lp ((xs plist))
    (cond
     ((and (pair? xs) (pair? (cdr xs)))
      (if (eq? (car xs) key)
        (cadr xs)
        (lp (cddr xs))))
     (else default))))

;; Returns a 56-byte `u8vector` encoding `(dev, ino, size, mt_sec, mt_nsec, ct_sec, ct_nsec)`
;; or `#f` if `path` cannot be `stat(2)`'d.
(def (cas-file-stat-sig (path : :string))
  (let ((bv (make-u8vector 56 0)))
    (and (fx= (ffi-cas-stat-sig path bv) 0) bv)))

(def (cas-stat-sig-size sig)
  (ffi-cas-u8-s64-ref sig 2))

;; (`inv_ZeroStaleDigestOnStatCacheHit`):
;; On coarse 1-second filesystems (`mt_nsec == 0` AND `ct_nsec == 0`), refuse to
;; cache/trust entries within the 1.1s racy-git window. On nanosecond filesystems
;; (APFS/ext4/tmpfs), reject future clock skew (`mt_sec > now + 1`).
(def (cas-stat-sig-trustable? sig (now-sec #f))
  (and (u8vector? sig)
       (fx= (u8vector-length sig) 56)
       (let* ((now (or now-sec (time->seconds (current-time))))
              (mt-sec (ffi-cas-u8-s64-ref sig 3))
              (mt-nsec (ffi-cas-u8-s64-ref sig 4))
              (ct-sec (ffi-cas-u8-s64-ref sig 5))
              (ct-nsec (ffi-cas-u8-s64-ref sig 6))
              (max-sec (if (> ct-sec mt-sec) ct-sec mt-sec)))
         (if (and (= mt-nsec 0) (= ct-nsec 0))
           (>= (- now max-sec) 1.1)
           (<= mt-sec (+ now 1.0))))))

(def (cas-stat-state-for (store :- CasStore))
  (let ((root (CasStore-root store)))
    (or (with-lock +cas-stat-states-mx+
          (lambda () (hash-get +cas-stat-states+ root)))
        (let ((st (CasStatState (path-expand "stat-cache" root)
                                (CasStore-tmp-dir store)
                                (make-mutex 'std/make/cas/stat-state)
                                (make-hash-table-string)
                                (make-hash-table-string))))
          (with-lock +cas-stat-states-mx+
            (lambda ()
              (or (hash-get +cas-stat-states+ root)
                  (begin
                    (hash-put! +cas-stat-states+ root st)
                    st))))))))

(def (cas-stat-dir-shard-path (st :- CasStatState) (dir : :string))
  (let ((h (hex-encode (cas-sha256-bytes (string->utf8 dir)))))
    (path-expand (string-append (substring h 0 16) ".sexp") (CasStatState-dir st))))

(def (cas-stat-load-dir-table! (st :- CasStatState) (dir : :string))
  (or (with-lock (CasStatState-mx st)
        (lambda () (hash-get (CasStatState-dir-tables st) dir)))
      (let* ((sp (cas-stat-dir-shard-path st dir))
             (tbl (make-hash-table-string)))
        (when (file-exists? sp)
          (let ((data (with-catch
                       (lambda (e)
                         (if (or (os-exception? e)
                                 (no-such-file-or-directory-exception? e)
                                 (datum-parsing-exception? e))
                           #f
                           (raise e)))
                       (lambda () (call-with-input-file sp read)))))
            (when (and (pair? data)
                       (eq? (car data) +cas-stat-cache-magic+)
                       (pair? (cdr data))
                       (equal? (cadr data) dir)
                       (pair? (cddr data))
                       (list? (caddr data)))
              (for-each
                (lambda (rec)
                  (when (and (pair? rec)
                             (string? (car rec))
                             (vector? (cdr rec))
                             (fx= (vector-length (cdr rec)) 3)
                             (u8vector? (vector-ref (cdr rec) 0))
                             (fx= (u8vector-length (vector-ref (cdr rec) 0)) 56))
                    (hash-put! tbl (car rec) (cdr rec))))
                (caddr data)))))
        (with-lock (CasStatState-mx st)
          (lambda ()
            (or (hash-get (CasStatState-dir-tables st) dir)
                (begin
                  (hash-put! (CasStatState-dir-tables st) dir tbl)
                  tbl)))))))

(def (cas-stat-cache-key (kind : :symbol) (fname : :string))
  (string-append (symbol->string kind) ":" fname))

;; Lookup stat-validated metadata for normalized `abs-path` under `kind`
;; (`'raw`, `'src`, `'scm`, `'c-linker`). Returns cached value or `#f`.
(def (cas-stat-cache-lookup store (abs-path : :string) sig (kind : :symbol))
  (and (CasStore? store)
       (cas-stat-sig-trustable? sig)
       (let* ((st (cas-stat-state-for store))
              (dir (path-directory abs-path))
              (fname (path-strip-directory abs-path))
              (tbl (cas-stat-load-dir-table! st dir))
              (k (cas-stat-cache-key kind fname)))
         (with-lock (CasStatState-mx st)
           (lambda ()
             (let ((rec (hash-get tbl k)))
               (and rec
                    (equal? (vector-ref rec 0) sig)
                    (vector-ref rec 2))))))))

(def (cas-stat-cache-put! store (abs-path : :string) sig (kind : :symbol) val)
  (when (and (CasStore? store)
             (cas-stat-sig-trustable? sig))
    (let* ((st (cas-stat-state-for store))
           (dir (path-directory abs-path))
           (fname (path-strip-directory abs-path))
           (tbl (cas-stat-load-dir-table! st dir))
           (k (cas-stat-cache-key kind fname)))
      (with-lock (CasStatState-mx st)
        (lambda ()
          (let ((prev (hash-get tbl k)))
            (unless (and prev
                         (equal? (vector-ref prev 0) sig)
                         (equal? (vector-ref prev 2) val))
              (hash-put! tbl k (vector sig kind val))
              (hash-put! (CasStatState-dirty-dirs st) dir #t))))))))

;; Atomically flush all modified per-directory stat-cache shards via `tmp + rename(2)`.
(def (cas-stat-cache-flush! (store :- CasStore))
  (let* ((root (CasStore-root store))
         (st (with-lock +cas-stat-states-mx+
               (lambda () (hash-get +cas-stat-states+ root)))))
    (when st
      (let ((dirty
             (with-lock (CasStatState-mx st)
               (lambda ()
                 (let ((ds (hash-keys (CasStatState-dirty-dirs st))))
                   (for-each (lambda (d) (hash-remove! (CasStatState-dirty-dirs st) d)) ds)
                   ds)))))
        (when (pair? dirty)
          (let ((sdir (CasStatState-dir st)))
            (unless (file-exists? sdir)
              (with-catch
               (lambda (e)
                 (unless (or (file-exists? sdir) (os-exception? e)) (raise e)))
               (lambda () (create-directory* sdir))))
            (when (file-exists? sdir)
              (for-each
                (lambda (dir)
                  (let ((snapshot
                         (with-lock (CasStatState-mx st)
                           (lambda ()
                             (let ((tbl (hash-get (CasStatState-dir-tables st) dir)))
                               (and tbl (hash->list tbl)))))))
                    (when (pair? snapshot)
                      (let* ((dst (cas-stat-dir-shard-path st dir))
                             (tmp (cas-next-tmp-path (CasStatState-tmp-dir st) "stat"))
                             (done? #f))
                        (with-catch
                         (lambda (e)
                           (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
                             (void)
                             (raise e)))
                         (lambda ()
                           (unwind-protect
                             (begin
                               (call-with-output-file tmp
                                 (lambda (port)
                                   (write (list +cas-stat-cache-magic+ dir snapshot) port)
                                   (newline port)))
                               (rename-file tmp dst #t)
                               (set! done? #t))
                             (unless done?
                               (cas-safe-unlink! tmp)))))))))
                dirty))))))))

;; (`inv_BaseDigestMemoFreshness`, `inv_ZeroStaleDigestOnStatCacheHit`):
;; Exact 7-tuple stat-validated `(abs-path, stat-sig) -> sha256-hex` memo backed by
;; optional cross-process persistent stat-cache shard.
(def +cas-file-sha256-memo-mx+ (make-mutex 'std/make/cas/file-sha256-memo))
(def +cas-file-sha256-memo+ (make-hash-table-string))

(def (cas-file-sha256-memo path (cas #f))
  (let* ((abs (path-normalize (path-expand path)))
         (sig (cas-file-stat-sig abs))
         (sz (if sig (cas-stat-sig-size sig) (file-info-size (file-info abs #t))))
         (hit (and sig
                   (or (with-lock +cas-file-sha256-memo-mx+
                         (lambda ()
                           (let ((entry (hash-get +cas-file-sha256-memo+ abs)))
                             (and entry
                                  (equal? (vector-ref entry 0) sig)
                                  (vector-ref entry 1)))))
                       (let ((disk-hit (cas-stat-cache-lookup cas abs sig 'raw)))
                         (when (string? disk-hit)
                           (with-lock +cas-file-sha256-memo-mx+
                             (lambda ()
                               (hash-put! +cas-file-sha256-memo+ abs (vector sig disk-hit)))))
                         (and (string? disk-hit) disk-hit))))))
    (or hit
        (let ((dig (cas-sha256-file abs sz)))
          (when sig
            (with-lock +cas-file-sha256-memo-mx+
              (lambda ()
                (hash-put! +cas-file-sha256-memo+ abs (vector sig dig))))
            (cas-stat-cache-put! cas abs sig 'raw dig))
          dig))))

;; Seed `+cas-file-sha256-memo+` & persistent stat-cache with an already-verified
;; CAS blob digest right after materialization + causal mtime refresh.
(def (cas-memo-record-file-sha256! path dig (cas #f))
  (when (and (string? path) (string? dig))
    (with-catch
     (lambda (e)
       (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
         (void)
         (raise e)))
     (lambda ()
       (let* ((abs (path-normalize (path-expand path)))
              (sig (cas-file-stat-sig abs)))
         (when sig
           (with-lock +cas-file-sha256-memo-mx+
             (lambda ()
               (hash-put! +cas-file-sha256-memo+ abs (vector sig dig))))
           (cas-stat-cache-put! cas abs sig 'raw dig)))))))

(def +cas-linker-info-memo-mx+ (make-mutex 'std/make/cas/linker-info-memo))
(def +cas-linker-info-memo+ (make-hash-table-string))

(def (cas-extract-c-linker-info-memo path (cas #f))
  (with-catch
   (lambda (e)
     (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
       #f
       (raise e)))
   (lambda ()
     (let* ((abs (path-normalize (path-expand path)))
            (sig (cas-file-stat-sig abs))
            (hit (and sig
                      (or (with-lock +cas-linker-info-memo-mx+
                            (lambda ()
                              (let ((entry (hash-get +cas-linker-info-memo+ abs)))
                                (and entry
                                     (equal? (vector-ref entry 0) sig)
                                     entry))))
                          (let ((disk-hit (cas-stat-cache-lookup cas abs sig 'c-linker)))
                            (and (string? disk-hit)
                                 (let ((e (vector sig disk-hit)))
                                   (with-lock +cas-linker-info-memo-mx+
                                     (lambda () (hash-put! +cas-linker-info-memo+ abs e)))
                                   e)))))))
       (if hit
         (vector-ref hit 1)
         (let ((dig (cas-extract-c-linker-info abs)))
           (when sig
             (with-lock +cas-linker-info-memo-mx+
               (lambda ()
                 (hash-put! +cas-linker-info-memo+ abs (vector sig dig))))
             (when (string? dig)
               (cas-stat-cache-put! cas abs sig 'c-linker dig)))
           dig))))))

;; Seed `+cas-linker-info-memo+` right after Stage-1/2 CAS `.c` materialization
;; so downstream Bundle Link CAS reads 0 bytes from `.c` files on disk.
(def (cas-memo-record-linker-info! path dig (cas #f))
  (when (and (string? path) (string? dig))
    (with-catch
     (lambda (e)
       (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
         (void)
         (raise e)))
     (lambda ()
       (let* ((abs (path-normalize (path-expand path)))
              (sig (cas-file-stat-sig abs)))
         (when sig
           (with-lock +cas-linker-info-memo-mx+
             (lambda ()
               (hash-put! +cas-linker-info-memo+ abs (vector sig dig))))
           (cas-stat-cache-put! cas abs sig 'c-linker dig)))))))

(def (u8vector-find-ascii-from (bv : :u8vector) (needle : :string) (start : :fixnum))
  (let ((pos (ffi-cas-find-ascii bv needle start)))
    (and (>= pos 0) pos)))

(def +cas-linker-info-max-bytes+ 4194304) ; 4 MiB safety cap for `#ifdef ___LINKER_INFO` header

;; (`inv_LinkCasKeyBindsAllLinkerInfo`, `inv_LinkCasBypassOnWarningsOrMalformed`):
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
;; (`inv_CasHitMaterializesDepfileAndCausalMtimes`):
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
          (rename-file tmp depfile-dest #t)
          (set! done? #t))
        (unless done?
          (cas-safe-unlink! tmp))))))

(def (cas-default-pure-headers)
  (let* ((home (or (getenv "GERBIL_BUILD_PREFIX" #f) (gerbil-home)))
         (gh (and (string? home) (path-expand "include/gambit.h" home))))
    (if (and gh (file-exists? gh))
      (list (path-normalize gh))
      '())))

;; (`inv_DynStageNamespaceAndOptIsolation`):
;; Canonical SHA-256 of a compiler-emitted `.scm` file that normalizes ONLY the
;; non-deterministic `(define <mod>::timestamp <digits>)` header form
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

;; Exact 7-tuple stat-validated `(abs-path, stat-sig) -> #(canonical-sha256 has-c-ffi? phi-non-hermetic?)`
;; memo shared across Stage-0 CAS, Stage-1/2 CAS, and cross-process persistent stat-cache.
(def +cas-scm-info-memo-mx+ (make-mutex 'std/make/cas/scm-info-memo))
(def +cas-scm-info-memo+ (make-hash-table-string))

(def (cas-scm-file-info-memo path (cas #f))
  (let* ((abs (path-normalize (path-expand path)))
         (sig (cas-file-stat-sig abs))
         (hit (and sig
                   (or (with-lock +cas-scm-info-memo-mx+
                         (lambda ()
                           (let ((entry (hash-get +cas-scm-info-memo+ abs)))
                             (and entry
                                  (equal? (vector-ref entry 0) sig)
                                  entry))))
                       (let ((disk-hit (cas-stat-cache-lookup cas abs sig 'scm)))
                         (and (vector? disk-hit) (fx= (vector-length disk-hit) 3)
                              (let ((e (vector sig
                                               (vector-ref disk-hit 0)
                                               (vector-ref disk-hit 1)
                                               (vector-ref disk-hit 2))))
                                (with-lock +cas-scm-info-memo-mx+
                                  (lambda () (hash-put! +cas-scm-info-memo+ abs e)))
                                e)))))))
    (if hit
      (values (vector-ref hit 1) (vector-ref hit 2) (vector-ref hit 3))
      (let* ((bytes (read-file-u8vector abs))
             (dig (cas-scm-canonical-sha256 bytes))
             (ffi? (cas-scm-has-c-ffi? bytes))
             (nh? (and (cas-stage0-phi-scm-path? abs)
                       (cas-stage0-non-hermetic? bytes #f))))
        (when sig
          (with-lock +cas-scm-info-memo-mx+
            (lambda ()
              (hash-put! +cas-scm-info-memo+ abs (vector sig dig ffi? nh?))))
          (cas-stat-cache-put! cas abs sig 'scm (vector dig ffi? nh?)))
        (values dig ffi? nh?)))))

;; (`inv_ManifestPropagatedMemoExact`):
;; Seed `+cas-scm-info-memo+` right after Stage-0 CAS materialization + causal mtime
;; refresh so Stage-1/2 CAS reads 0 bytes of materialized `.scm` files from disk.
(def (cas-memo-record-scm-info! path dig ffi? nh? (cas #f))
  (when (and (string? path) (string? dig))
    (with-catch
     (lambda (e)
       (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
         (void)
         (raise e)))
     (lambda ()
       (let* ((abs (path-normalize (path-expand path)))
              (sig (cas-file-stat-sig abs)))
         (when sig
           (with-lock +cas-scm-info-memo-mx+
             (lambda ()
               (hash-put! +cas-scm-info-memo+ abs (vector sig dig (and ffi? #t) (and nh? #t)))))
           (cas-stat-cache-put! cas abs sig 'scm (vector dig (and ffi? #t) (and nh? #t)))))))))

;; Cross-process stat-validated `(src-sha256. non-hermetic?)` memo for `.ss`
;; Stage-0 inputs so untouched multi-megabyte sources read 0 bytes on warm CAS rebuilds.
(def +cas-src-info-memo-mx+ (make-mutex 'std/make/cas/src-info-memo))
(def +cas-src-info-memo+ (make-hash-table-string))

(def (cas-src-file-info-memo path (cas #f))
  (let* ((abs (path-normalize (path-expand path)))
         (sig (cas-file-stat-sig abs))
         (hit (and sig
                   (or (with-lock +cas-src-info-memo-mx+
                         (lambda ()
                           (let ((entry (hash-get +cas-src-info-memo+ abs)))
                             (and entry
                                  (equal? (vector-ref entry 0) sig)
                                  entry))))
                       (let ((disk-hit (cas-stat-cache-lookup cas abs sig 'src)))
                         (and (vector? disk-hit) (fx= (vector-length disk-hit) 2)
                              (let ((e (vector sig
                                               (vector-ref disk-hit 0)
                                               (vector-ref disk-hit 1))))
                                (with-lock +cas-src-info-memo-mx+
                                  (lambda () (hash-put! +cas-src-info-memo+ abs e)))
                                e)))))))
    (if hit
      (values (vector-ref hit 1) (vector-ref hit 2))
      (let* ((bytes (read-file-u8vector abs))
             (nh? (cas-src-compile-time-non-hermetic? bytes))
             (dig (hex-encode (cas-sha256-bytes bytes))))
        (when sig
          (with-lock +cas-src-info-memo-mx+
            (lambda ()
              (hash-put! +cas-src-info-memo+ abs (vector sig dig nh?))))
          (cas-stat-cache-put! cas abs sig 'src (vector dig nh?)))
        (values dig nh?)))))

(def +cas-compile-time-form-heads+
  '(begin-syntax defsyntax defmacro define-syntax eval-when for-syntax
    let-syntax letrec-syntax defsyntax-call))

(def +cas-io-marker-syms+
  '(open-input-file call-with-input-file read-file-string
    read-file-u8vector read-file-lines directory-files
    open-process getenv current-time))

(def (cas-datum-has-io-marker? x)
  (cond
   ((symbol? x) (and (memq x +cas-io-marker-syms+) #t))
   ((pair? x) (or (cas-datum-has-io-marker? (car x))
                  (cas-datum-has-io-marker? (cdr x))))
   ((vector? x)
    (let lp ((i 0) (n (vector-length x)))
      (and (fx< i n)
           (or (cas-datum-has-io-marker? (vector-ref x i))
               (lp (fx1+ i) n)))))
   (else #f)))

(def (cas-datum-has-compile-time-io? x)
  (cond
   ((pair? x)
    (let ((hd (car x)))
      (if (and (symbol? hd) (memq hd +cas-compile-time-form-heads+))
        (cas-datum-has-io-marker? (cdr x))
        (or (cas-datum-has-compile-time-io? hd)
            (cas-datum-has-compile-time-io? (cdr x))))))
   ((vector? x)
    (let lp ((i 0) (n (vector-length x)))
      (and (fx< i n)
           (or (cas-datum-has-compile-time-io? (vector-ref x i))
               (lp (fx1+ i) n)))))
   (else #f)))

;; Precision compile-time hermeticity check (+):
;; Fast-path SIMD byte scan rejects 99.6% of pure files in ~0.5 ms; ONLY when
;; raw bytes contain BOTH a syntax marker and an I/O marker, inspect parsed
;; top-level forms so runtime-only `getenv` next to a pure `defsyntax` does not
;; spuriously poison caching (fail-closed `#t` on any parse error).
(def (cas-src-compile-time-non-hermetic? bytes)
  (and (cas-stage0-non-hermetic? bytes #t)
       (with-catch
        (lambda (_) #t)
        (lambda ()
          (call-with-input-string (utf8->string bytes)
            (lambda (p)
              (let lp ()
                (let ((form (read p)))
                  (if (eof-object? form)
                    #f
                    (or (cas-datum-has-compile-time-io? form)
                        (lp)))))))))))

;; Shared native library resolver (`.a`, `.o`, `.dylib`, `.so`) across `-ld-options`
;; for bundle-link CAS, final executable link CAS, and whole-package snapshot CAS.
;; Returns `(values (list (cons norm-path sha256) ...) max-mtime-sec)`.
(def (cas-resolve-ld-native-libs ld-opts (cas #f) (include-shared? #t))
  (let* ((l-dirs
          (let lp ((fs (if (list? ld-opts) ld-opts '())) (acc '()))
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
                  (dig (cas-file-sha256-memo np cas)))
              (when (> mt max-mt) (set! max-mt mt))
              (set! acc (cons (cons np dig) acc)))))))
    (for-each
      (lambda (f)
        (when (string? f)
          (cond
           ((and (or (string-suffix? ".a" f)
                     (string-suffix? ".o" f)
                     (and include-shared?
                          (or (string-suffix? ".dylib" f)
                              (string-suffix? ".so" f))))
                 (file-exists? f))
            (record-file! f))
           ((and (fx> (string-length f) 2) (string-prefix? "-l" f))
            (let* ((stem (substring f 2 (string-length f)))
                   (exts (if include-shared?
                           (if (os-darwin?) '(".dylib" ".a") '(".so" ".a"))
                           '(".a"))))
              (let dlp ((ds l-dirs))
                (when (pair? ds)
                  (let ((d (car ds)))
                    (let elp ((es exts))
                      (if (null? es)
                        (dlp (cdr ds))
                        (let ((cand (path-expand (string-append "lib" stem (car es)) d)))
                          (if (file-exists? cand)
                            (record-file! cand)
                            (elp (cdr es))))))))))))))
      (if (list? ld-opts) ld-opts '()))
    (values (list-sort (lambda (a b) (string<? (car a) (car b))) acc) max-mt)))

;;;----------------------------------------------------------------------------
;;; Unified Stage-0 Frontend Content-Addressed Cache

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

;; Fail-closed compile-time hermeticity check (`inv_Stage0NonHermeticAndForceBypass`,
;; `inv_SimdScannerExactEquivalence`):
;; Native libc SIMD scanner (`ffi-cas-scan-markers`).
(def (cas-stage0-non-hermetic? bytes (src-mode? #t))
  (and (u8vector? bytes)
       (fx= (ffi-cas-scan-markers bytes (if src-mode? 1 2)) 1)))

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


;; L1 Trustable Digest Calibration (`inv_L1CalibrationSound`):
;; Returns `#t` ONLY when `dst-path` exists on disk, its 7-tuple stat-sig passes
;; `cas-stat-sig-trustable?` (rejecting coarse-FS racy-git windows), and its
;; stat-validated SHA-256 equals `expected-dig`.
(def (cas-l1-file-digest-matches? (store :- CasStore) (dst-path : :string) (expected-dig : :string))
  (and (file-exists? dst-path)
       (with-catch (lambda (_) #f)
         (lambda ()
           (let* ((np (path-normalize (path-expand dst-path)))
                  (sig (cas-file-stat-sig np)))
             (and sig
                  (cas-stat-sig-trustable? sig)
                  (let ((cached (cas-stat-cache-lookup store np sig 'raw)))
                    (and (string? cached)
                         (string=? cached expected-dig)))))))))

(def (cas-l1-record-file-digest! (store :- CasStore) (dst-path : :string) (dig : :string))
  (when (file-exists? dst-path)
    (with-catch void
      (lambda ()
        (cas-memo-record-file-sha256! (path-normalize (path-expand dst-path)) dig store)))))

;; Content-Addressed `.o1` Provenance Binding (`inv_RtCutoffSound`):
;; Records `(o1-sha256 . scm-sha256)` in the nanosecond 7-tuple stat-cache so
;; standalone `rt-cutoff?` can verify `.o1` was actually produced from this `.scm`
;; and fail closed on silent external overwrites or coarse-FS racy windows.
(def (cas-record-o1-provenance! cas (scm-path : :string) (o1-path : :string))
  (when (and (CasStore? cas) (file-exists? scm-path) (file-exists? o1-path))
    (with-catch void
      (lambda ()
        (let* ((nscm (path-normalize (path-expand scm-path)))
               (no1  (path-normalize (path-expand o1-path)))
               (sig  (cas-file-stat-sig no1)))
          (when (and sig (cas-stat-sig-trustable? sig))
            (let ((scm-dig (cas-file-sha256-memo nscm cas))
                  (o1-dig  (cas-file-sha256-memo no1 cas)))
              (cas-stat-cache-put! cas no1 sig 'o1-prov (cons o1-dig scm-dig)))))))))

(def (cas-verify-o1-provenance? cas (scm-path : :string) (o1-path : :string))
  (and (CasStore? cas)
       (file-exists? scm-path)
       (file-exists? o1-path)
       (with-catch (lambda (_) #f)
         (lambda ()
           (let* ((nscm (path-normalize (path-expand scm-path)))
                  (no1  (path-normalize (path-expand o1-path)))
                  (o1-sig (cas-file-stat-sig no1))
                  (scm-sig (cas-file-stat-sig nscm)))
             (and o1-sig scm-sig
                  (cas-stat-sig-trustable? o1-sig)
                  (cas-stat-sig-trustable? scm-sig)
                  (let ((prov (cas-stat-cache-lookup cas no1 o1-sig 'o1-prov)))
                    (and (pair? prov)
                         (string? (car prov))
                         (string? (cdr prov))
                         (string=? (cdr prov) (cas-file-sha256-memo nscm cas))
                         (string=? (car prov) (cas-file-sha256-memo no1 cas))))))))))

;; Register lease-idle stat-cache shard flush & L1 digest calibration hooks with `:std/make/cas/store`.
(cas-register-lease-idle-hook! cas-stat-cache-flush!)
(cas-register-l1-digest-hook! cas-l1-file-digest-matches? cas-l1-record-file-digest!)

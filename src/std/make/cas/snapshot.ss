;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Whole-Package Coalesced Merkle Snapshot CAS (`:std/make/cas/snapshot`):
;;;   - Materializes an entire package's `lib/` + `libgerbil-bundle.o1` + `bin/exe`
;;;     artifacts in O(1) manifest lookup when all sources, includes, external
;;;     `GERBIL_LOADPATH` dependencies, C-FFI `.d` headers, native static/shared
;;;     libraries, and shared-`libdir` pre-existing baselines match.
;;;   - Shares the caller's single `CasStore`, `CasLease`, and nanosecond
;;;     7-tuple stat-validated digest index (`:std/make/cas/stat-index`).

(import :std/encoding/hex
        :std/error
        :std/string/path
        :std/sync/nursery
        :std/algorithm/witness
        :std/make/cas/store
        :std/make/cas/stat-index
        (only-in :gerbil/compiler/base
                 parse-any-compiled-object-filename
                 delete-all-compiled-objects!
                 module-commit-lock-path
                 with-module-commit-lock!))
(export
  cas-make-pkg-snapshot-hook
  pkg-snapshot-cas-stats
  pkg-snapshot-reset-stats!)

(def +pkg-snap-stats-mx+ (make-mutex 'std/make/cas/pkg-snap-stats))
(def +pkg-snap-hits+ 0)
(def +pkg-snap-misses+ 0)
(def +pkg-snap-publishes+ 0)
(def +pkg-snap-rollbacks+ 0)

(def (pkg-snapshot-reset-stats!)
  (with-lock +pkg-snap-stats-mx+
    (lambda ()
      (set! +pkg-snap-hits+ 0)
      (set! +pkg-snap-misses+ 0)
      (set! +pkg-snap-publishes+ 0)
      (set! +pkg-snap-rollbacks+ 0))))

(def (pkg-snapshot-cas-stats)
  (with-lock +pkg-snap-stats-mx+
    (lambda ()
      (vector +pkg-snap-hits+ +pkg-snap-misses+ +pkg-snap-publishes+ +pkg-snap-rollbacks+))))

(def (snap-inc-hit!)
  (with-lock +pkg-snap-stats-mx+ (lambda () (set! +pkg-snap-hits+ (fx1+ +pkg-snap-hits+)))))
(def (snap-inc-miss!)
  (with-lock +pkg-snap-stats-mx+ (lambda () (set! +pkg-snap-misses+ (fx1+ +pkg-snap-misses+)))))
(def (snap-inc-publish!)
  (with-lock +pkg-snap-stats-mx+ (lambda () (set! +pkg-snap-publishes+ (fx1+ +pkg-snap-publishes+)))))
(def (snap-inc-rollback!)
  (with-lock +pkg-snap-stats-mx+ (lambda () (set! +pkg-snap-rollbacks+ (fx1+ +pkg-snap-rollbacks+)))))

(def (snap-hash-sexp obj)
  (hex-encode
   (cas-sha256-bytes
    (string->utf8
     (call-with-output-string (lambda (p) (write obj p)))))))

(def +pkg-baseline-file+ ".pkg-baseline.sexp")

;; Skip syntax-phase (phi > 0) `.c` and `.d` intermediates under `.bundle-obj/`
;; when archiving a whole-package snapshot: `resolve-exe-shared-stage` only ever
;; reuses runtime `~0` stages, and bundle relinking only consumes `.o` objects.
(def (snap-redundant-bundle-intermediate? rel)
  (and (string-prefix? ".bundle-obj/" rel)
       (or (string-suffix? ".c" rel)
           (string-suffix? ".d" rel))
       (let* ((stem (substring rel 0 (- (string-length rel) 2)))
              (len (string-length stem))
              (tilde (let lp ((i (fx- len 1)))
                       (cond
                        ((fx< i 0) #f)
                        ((char=? (string-ref stem i) #\~) i)
                        ((char=? (string-ref stem i) #\/) #f)
                        (else (lp (fx- i 1)))))))
         (and tilde
              (fx< (fx+ tilde 1) len)
              (let ((n (string->number (substring stem (fx+ tilde 1) len))))
                (and (fixnum? n) (fx> n 0)))))))

(def (snap-skip-name? name)
  (or (equal? name ".make-fastpath.db")
      (string-prefix? ".make-fastpath.db." name)
      (equal? name +pkg-baseline-file+)
      (string-prefix? ".pkg-baseline.sexp." name)
      (equal? name ".bundle-base.sexp")
      (string-prefix? ".bundle-base.sexp." name)
      (string-suffix? ".tmp" name)
      (string-suffix? ".objects" name)
      (and (fx> (string-length name) 0)
           (eqv? (string-ref name 0) #\.)
           (not (equal? name ".bundle-obj")))))

;; Recursively scan a directory (`libdir` or `bindir`) and return a hash-table
;; mapping safe relative paths to `#(abs-path stat-sig)`.
(def (snap-scan-dir root-dir (recursive? #t))
  (let ((tbl (make-hash-table-string)))
    (when (and (string? root-dir) (file-exists? root-dir) (eq? (file-type root-dir) 'directory))
      (let ((norm-root (path-normalize (path-expand root-dir))))
        (let loop ((queue (list (cons "" norm-root))))
          (unless (null? queue)
            (let* ((item (car queue))
                   (rel-prefix (car item))
                   (cur-dir (cdr item))
                   (entries (with-catch (lambda (_) '())
                              (lambda () (directory-files [path: cur-dir ignore-hidden: 'dot-and-dot-dot]))))
                   (next-q (cdr queue)))
              (for-each
                (lambda (name)
                  (unless (snap-skip-name? name)
                    (let* ((full (path-expand name cur-dir))
                           (rel (if (fx= (string-length rel-prefix) 0)
                                  name
                                  (string-append rel-prefix "/" name)))
                           (ft (with-catch (lambda (_) #f) (lambda () (file-type full)))))
                      (cond
                       ((and recursive? (eq? ft 'directory))
                        (set! next-q (cons (cons rel full) next-q)))
                       ((eq? ft 'regular)
                        (when (cas-safe-rel-path? rel)
                          (let ((sig (cas-file-stat-sig full)))
                            (when sig
                              (hash-put! tbl rel (vector full sig))))))))))
                entries)
              (loop next-q))))))
    tbl))

(def (snap-baseline-file-relevant? rel)
  (or (string-suffix? ".ssi" rel)
      (string-suffix? ".ssib" rel)
      (string-suffix? ".ssxi.ss" rel)
      (string-suffix? ".ssxi.ssb" rel)
      (string-suffix? ".scm" rel)
      (string-suffix? ".o" rel)
      (string-suffix? ".c" rel)
      (let-values (((_s n) (parse-any-compiled-object-filename (path-strip-directory rel))))
        (and n #t))))

;; Capture pre-build `libdir` and `bindir` baselines.
;; (`inv_RollingBaselineExact`, `inv_CorruptStampNeverHits`, `inv_CoarseRacyWindowNeverHits`):
;; First attempts O(1) verified load of `<libdir>/.pkg-baseline.sexp` by checking
;; every recorded directory 7-tuple stat-sig and every tracked file 7-tuple stat-sig
;; under `cas-stat-sig-trustable?` (zero disk reads, zero SHA-256). Falls back
;; cleanly to full `snap-scan-dir` + `cas-file-sha256-memo` on any mismatch or corruption.
(def (snap-try-load-baseline-stamp libdir bindir workers)
  (let ((stamp-path (and (string? libdir) (path-expand +pkg-baseline-file+ libdir))))
    (and stamp-path
         (file-exists? stamp-path)
         (with-catch
          (lambda (_) #f)
          (lambda ()
            (let ((data (call-with-input-file stamp-path read)))
              (and (pair? data)
                   (eq? (car data) 'gerbil-pkg-baseline-v1)
                   (fx= (length data) 5)
                   (let* ((root-names (cadr data))
                          (dir-entries (caddr data))
                          (file-entries (cadddr data))
                          (pre-lib-sig (car (cddddr data)))
                          (now (time->seconds (current-time)))
                          (norm-lib (path-normalize (path-expand libdir)))
                          (cur-root-names
                           (list-sort string<?
                             (filter (lambda (n) (not (snap-skip-name? n)))
                                     (directory-files [path: norm-lib ignore-hidden: 'dot-and-dot-dot])))))
                     (and (list? root-names)
                          (equal? cur-root-names root-names)
                          (list? dir-entries)
                          (list? file-entries)
                          (or (eq? pre-lib-sig 'empty) (list? pre-lib-sig))
                          ;; 1. Verify EVERY subdirectory 7-tuple stat-sig (catches create/delete/rename!)
                          (let dlp ((ds dir-entries))
                            (or (null? ds)
                                (let* ((e (car ds))
                                       (rel (car e))
                                       (exp-hex (cdr e))
                                       (full (path-expand rel norm-lib))
                                       (cur-sig (cas-file-stat-sig full)))
                                  (and cur-sig
                                       (equal? (hex-encode cur-sig) exp-hex)
                                       (cas-stat-sig-trustable? cur-sig now)
                                       (dlp (cdr ds))))))
                          ;; 2. Verify EVERY tracked file 7-tuple stat-sig (pure stat(2), zero read!)
                          (let* ((check-one
                                  (lambda (e)
                                    (let* ((rel (car e))
                                           (exp-hex (cdr e))
                                           (full (path-expand rel norm-lib))
                                           (cur-sig (cas-file-stat-sig full)))
                                      (and cur-sig
                                           (equal? (hex-encode cur-sig) exp-hex)
                                           (cas-stat-sig-trustable? cur-sig now)
                                           (cons rel (vector full cur-sig))))))
                                 (checked
                                  (if (and (fx> workers 1) (fx> (length file-entries) 64))
                                    (parallel-map check-one file-entries
                                                  workers: (min workers (length file-entries)))
                                    (map check-one file-entries))))
                            (and (andmap pair? checked)
                                 (let ((lib-tbl (make-hash-table-string))
                                       (bin-tbl (if (and (string? bindir) (not (equal? bindir libdir)))
                                                  (snap-scan-dir bindir #f)
                                                  (make-hash-table-string))))
                                   (for-each
                                     (lambda (pr) (hash-put! lib-tbl (car pr) (cdr pr)))
                                     checked)
                                   (vector lib-tbl bin-tbl pre-lib-sig
                                           (vector root-names dir-entries file-entries))))))))))))))

;; Atomically persist `<libdir>/.pkg-baseline.sexp` recording compact hex-encoded
;; directory 7-tuple stats, file 7-tuple stats, and sorted `(rel . sha256)` baseline
;; list. Accepts optional `known-digs` table (`rel -> sha256`) so snapshot
;; hits NEVER re-read or re-hash already-known blobs.
(def (snap-write-baseline-stamp! libdir cas workers (known-digs #f))
  (when (and (string? libdir) (file-exists? libdir) (eq? (file-type libdir) 'directory))
    (with-catch
     (lambda (_) (void))
     (lambda ()
       (let* ((norm-lib (path-normalize (path-expand libdir)))
              (now (time->seconds (current-time)))
              (root-names '())
              (dir-entries '())
              (file-entries '())
              (rel-items '())
              (ok? #t))
         (let loop ((queue (list (cons "" norm-lib))))
           (when (and ok? (pair? queue))
             (let* ((item (car queue))
                    (rel-prefix (car item))
                    (cur-dir (cdr item))
                    (is-root? (fx= (string-length rel-prefix) 0))
                    (dsig (and (not is-root?) (cas-file-stat-sig cur-dir))))
               (if (and (not is-root?) (not (and dsig (cas-stat-sig-trustable? dsig now))))
                 (set! ok? #f)
                 (let ((entries (with-catch (lambda (_) '())
                                  (lambda () (directory-files [path: cur-dir ignore-hidden: 'dot-and-dot-dot]))))
                       (next-q (cdr queue)))
                   (unless is-root?
                     (set! dir-entries (cons (cons rel-prefix (hex-encode dsig)) dir-entries)))
                   (for-each
                     (lambda (name)
                       (when (and ok? (not (snap-skip-name? name)))
                         (when is-root?
                           (set! root-names (cons name root-names)))
                         (let* ((full (path-expand name cur-dir))
                                (rel (if is-root?
                                       name
                                       (string-append rel-prefix "/" name)))
                                (ft (with-catch (lambda (_) #f) (lambda () (file-type full)))))
                           (cond
                            ((eq? ft 'directory)
                             (set! next-q (cons (cons rel full) next-q)))
                            ((eq? ft 'regular)
                             (when (cas-safe-rel-path? rel)
                               (let ((fsig (cas-file-stat-sig full)))
                                 (if (and fsig (cas-stat-sig-trustable? fsig now))
                                   (begin
                                     (set! file-entries (cons (cons rel (hex-encode fsig)) file-entries))
                                     (when (snap-baseline-file-relevant? rel)
                                       (set! rel-items (cons (cons rel full) rel-items))))
                                   (set! ok? #f)))))))))
                     entries)
                   (loop next-q))))))
         (when ok?
           (let* ((sorted-rel (list-sort (lambda (a b) (string<? (car a) (car b))) rel-items))
                  (digest-one (lambda (pr)
                                (let ((known (and known-digs (hash-get known-digs (car pr)))))
                                  (if known
                                    (cons (car pr) known)
                                    (with-catch (lambda (_) #f)
                                      (lambda () (cons (car pr) (cas-file-sha256-memo (cdr pr) cas))))))))
                  (dig-res (if (null? sorted-rel)
                             'empty
                             (let ((r (if (and (fx> workers 1) (fx> (length sorted-rel) 8))
                                        (parallel-map digest-one sorted-rel
                                                      workers: (min workers (length sorted-rel)))
                                        (map digest-one sorted-rel))))
                               (and (andmap pair? r) r)))))
             (when dig-res
               (let* ((dest (path-expand +pkg-baseline-file+ norm-lib))
                      (tmp (path-expand
                            (string-append +pkg-baseline-file+ "." (number->string (##os-getpid)) ".tmp")
                            norm-lib)))
                 (unwind-protect
                   (begin
                     (call-with-output-file [path: tmp create: 'maybe truncate: #t]
                       (lambda (p)
                         (write (list 'gerbil-pkg-baseline-v1
                                      (list-sort string<? root-names)
                                      (list-sort (lambda (a b) (string<? (car a) (car b))) dir-entries)
                                      (list-sort (lambda (a b) (string<? (car a) (car b))) file-entries)
                                      dig-res)
                                p)
                         (newline p)))
                     (rename-file tmp dest #t))
                   (when (file-exists? tmp)
                     (with-catch void (lambda () (delete-file tmp))))))))))))))

;; O(|Delta|) incremental `.pkg-baseline.sexp` update on snapshot hit:
;; merges ONLY newly materialized `"L/"` files and their ancestor subdirectories
;; (plus any unlinked stale delta/meta paths) into the pre-verified baseline
;; tables without re-walking untouched files from prior packages in shared `libdir`.
(def (snap-write-baseline-stamp-incremental! libdir cas workers baseline plan known-digs unlinked-rels)
  (let ((raw-stamp (and (vector? baseline)
                        (fx>= (vector-length baseline) 4)
                        (vector-ref baseline 3))))
    (if (not (and (vector? raw-stamp) (fx= (vector-length raw-stamp) 3) (string? libdir)))
      (snap-write-baseline-stamp! libdir cas workers known-digs)
      (with-catch
       (lambda (_) (snap-write-baseline-stamp! libdir cas workers known-digs))
       (lambda ()
         (let* ((norm-lib (path-normalize (path-expand libdir)))
                (now (time->seconds (current-time)))
                (root-tbl (make-hash-table-string))
                (dir-tbl (make-hash-table-string))
                (file-tbl (make-hash-table-string))
                (dig-tbl (make-hash-table-string))
                (pre-sig (vector-ref baseline 2))
                (touched-files '())
                (touched-dirs (make-hash-table-string)))
           (for-each (lambda (n) (hash-put! root-tbl n #t)) (vector-ref raw-stamp 0))
           (for-each (lambda (pr) (hash-put! dir-tbl (car pr) (cdr pr))) (vector-ref raw-stamp 1))
           (for-each (lambda (pr) (hash-put! file-tbl (car pr) (cdr pr))) (vector-ref raw-stamp 2))
           (when (list? pre-sig)
             (for-each (lambda (pr) (hash-put! dig-tbl (car pr) (cdr pr))) pre-sig))
           ;; Remove any files unlinked during snapshot materialization (e.g. stale delta bundle).
           (for-each
             (lambda (urel)
               (hash-remove! file-tbl urel)
               (hash-remove! dig-tbl urel)
               (let ((slash (string-index urel #\/)))
                 (if (not slash)
                   (hash-remove! root-tbl urel)
                   (let lp ((cur (substring urel 0 slash)))
                     (hash-put! touched-dirs cur #t)
                     (let ((p (string-rindex cur #\/)))
                       (when p (lp (substring cur 0 p))))))))
             unlinked-rels)
           ;; Collect ONLY the |Delta| materialized `"L/"` files and their ancestor directories.
           (for-each
             (lambda (item)
               (let ((rel (vector-ref item 4)))
                 (when (and (string? rel)
                            (not (snap-skip-name? (path-strip-directory rel)))
                            (cas-safe-rel-path? rel))
                   (set! touched-files (cons (cons rel (vector-ref item 0)) touched-files))
                   (let ((slash (string-index rel #\/)))
                     (if (not slash)
                       (hash-put! root-tbl rel #t)
                       (begin
                         (hash-put! root-tbl (substring rel 0 slash) #t)
                         (let lp ((cur (substring rel 0 (string-rindex rel #\/))))
                           (unless (hash-get touched-dirs cur)
                             (hash-put! touched-dirs cur #t)
                             (let ((p (string-rindex cur #\/)))
                               (when p (lp (substring cur 0 p))))))))))))
             plan)
           (let* ((dir-keys (hash-keys touched-dirs))
                  (dirs-ok?
                   (let lp ((ds dir-keys))
                     (or (null? ds)
                         (let* ((drel (car ds))
                                (dfull (path-expand drel norm-lib))
                                (dsig (cas-file-stat-sig dfull)))
                           (and dsig
                                (cas-stat-sig-trustable? dsig now)
                                (begin
                                  (hash-put! dir-tbl drel (hex-encode dsig))
                                  (lp (cdr ds))))))))
                  (stat-one
                   (lambda (pr)
                     (let* ((rel (car pr))
                            (full (cdr pr))
                            (fsig (cas-file-stat-sig full)))
                       (and fsig
                            (cas-stat-sig-trustable? fsig now)
                            (cons rel (hex-encode fsig))))))
                  (file-stats
                   (and dirs-ok?
                        (if (and (fx> workers 1) (fx> (length touched-files) 32))
                          (parallel-map stat-one touched-files
                                        workers: (min workers (length touched-files)))
                          (map stat-one touched-files)))))
             (if (and file-stats (andmap pair? file-stats))
               (begin
                 (for-each
                   (lambda (pr)
                     (let ((rel (car pr)))
                       (hash-put! file-tbl rel (cdr pr))
                       (when (snap-baseline-file-relevant? rel)
                         (let ((d (and known-digs (hash-get known-digs rel))))
                           (when d
                             (hash-put! dig-tbl rel d))))))
                   file-stats)
                 (let* ((sorted-roots (list-sort string<? (hash-keys root-tbl)))
                        (sorted-dirs (list-sort (lambda (a b) (string<? (car a) (car b)))
                                                (hash->list dir-tbl)))
                        (sorted-files (list-sort (lambda (a b) (string<? (car a) (car b)))
                                                 (hash->list file-tbl)))
                        (dig-list (list-sort (lambda (a b) (string<? (car a) (car b)))
                                             (hash->list dig-tbl)))
                        (dig-res (if (null? dig-list) 'empty dig-list))
                        (dest (path-expand +pkg-baseline-file+ norm-lib))
                        (tmp (path-expand
                              (string-append +pkg-baseline-file+ "." (number->string (##os-getpid)) ".tmp")
                              norm-lib)))
                   (unwind-protect
                     (begin
                       (call-with-output-file [path: tmp create: 'maybe truncate: #t]
                         (lambda (p)
                           (write (list 'gerbil-pkg-baseline-v1
                                        sorted-roots sorted-dirs sorted-files dig-res)
                                  p)
                           (newline p)))
                       (rename-file tmp dest #t))
                     (when (file-exists? tmp)
                       (with-catch void (lambda () (delete-file tmp)))))))
               ;; Fail-closed on racy/untrustable delta: remove stale stamp so next build scans fresh.
               (let ((dest (path-expand +pkg-baseline-file+ norm-lib)))
                 (when (file-exists? dest)
                   (with-catch void (lambda () (delete-file dest)))))))))))))

(def (snap-capture-baseline libdir bindir cas workers)
  (or (snap-try-load-baseline-stamp libdir bindir workers)
      (let* ((lib-tbl (snap-scan-dir libdir #t))
             (bin-tbl (if (and (string? bindir) (not (equal? bindir libdir)))
                        (snap-scan-dir bindir #f)
                        (make-hash-table-string)))
             (rel-items
              (let ((acc '()))
                (hash-for-each
                  (lambda (rel v)
                    (when (snap-baseline-file-relevant? rel)
                      (set! acc (cons (cons rel (vector-ref v 0)) acc))))
                  lib-tbl)
                (list-sort (lambda (a b) (string<? (car a) (car b))) acc)))
             (pre-lib-sig
              (if (null? rel-items)
                'empty
                (let* ((digest-one
                        (lambda (pr)
                          (with-catch
                           (lambda (e)
                             (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
                               #f
                               (raise e)))
                           (lambda ()
                             (cons (car pr) (cas-file-sha256-memo (cdr pr) cas))))))
                       (res (if (and (fx> workers 1) (fx> (length rel-items) 8))
                              (parallel-map digest-one rel-items
                                            workers: (min workers (length rel-items)))
                              (map digest-one rel-items))))
                  (if (andmap pair? res) res #f)))))
        (if (fx= (hash-length lib-tbl) 0)
          (vector lib-tbl bin-tbl pre-lib-sig (vector '() '() '()))
          (vector lib-tbl bin-tbl pre-lib-sig)))))

(def (snap-dedupe-sorted-strings xs)
  (let ((seen (make-hash-table-string))
        (acc '()))
    (for-each
      (lambda (s)
        (when (and (string? s) (fx> (string-length s) 0))
          (let ((ns (path-normalize (path-expand s))))
            (unless (hash-get seen ns)
              (hash-put! seen ns #t)
              (set! acc (cons ns acc))))))
      xs)
    (list-sort string<? acc)))

;; Returns `(values key max-in-mt src-digs)` or `(values #f 0.0 #f)`.
(def (snap-compute-key cas abi-sig canonical-spec-sig
                       src-paths inc-paths ext-paths hdr-paths ld-opts
                       pre-lib-sig workers)
  (if (not pre-lib-sig)
    (values #f 0.0 #f)
    (with-catch
     (lambda (e)
       (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
         (values #f 0.0 #f)
         (raise e)))
     (lambda ()
       (let* ((hash-src-one
               (lambda (p)
                 (and (file-exists? p)
                      (let-values (((dig nh?) (cas-src-file-info-memo p cas)))
                        (and (not nh?)
                             (vector p dig
                                     (time->seconds
                                      (file-info-last-modification-time (file-info p #t)))))))))
              (hash-dep-one
               (lambda (p)
                 (and (file-exists? p)
                      (if (cas-stage0-phi-scm-path? p)
                        (let-values (((dig _ffi nh?) (cas-scm-file-info-memo p cas)))
                          (and (not nh?)
                               (vector p dig
                                       (time->seconds
                                        (file-info-last-modification-time (file-info p #t))))))
                        (vector p (cas-file-sha256-memo p cas)
                                (time->seconds
                                 (file-info-last-modification-time (file-info p #t))))))))
              (par-or-seq
               (lambda (fn xs)
                 (if (and (fx> workers 1) (fx> (length xs) 8))
                   (parallel-map fn xs workers: (min workers (length xs)))
                   (map fn xs))))
              (src-res (par-or-seq hash-src-one src-paths)))
         (if (not (andmap vector? src-res))
           (values #f 0.0 #f)
           (let ((inc-res (par-or-seq hash-dep-one inc-paths))
                 (ext-res (par-or-seq hash-dep-one ext-paths))
                 (hdr-res (par-or-seq hash-dep-one hdr-paths)))
             (if (not (and (andmap vector? inc-res)
                           (andmap vector? ext-res)
                           (andmap vector? hdr-res)))
               (values #f 0.0 #f)
               (let-values (((nlib-digs nlib-mt) (cas-resolve-ld-native-libs ld-opts cas #t)))
                 (let ((max-mt nlib-mt))
                   (def (extract-pairs vs)
                     (map (lambda (v)
                            (let ((mt (vector-ref v 2)))
                              (when (> mt max-mt) (set! max-mt mt)))
                            (cons (vector-ref v 0) (vector-ref v 1)))
                          vs))
                   (let* ((src-digs (extract-pairs src-res))
                          (inc-digs (extract-pairs inc-res))
                          (ext-digs (extract-pairs ext-res))
                          (hdr-digs (extract-pairs hdr-res))
                          ;; Fold component Merkle root using `:std/algorithm/witness`
                          (merkle-mix
                           (witness-tree-root-digest
                            (make-witness-tree
                             (vector (equal?-hash abi-sig)
                                     (equal?-hash canonical-spec-sig)
                                     (equal?-hash src-digs)
                                     (equal?-hash inc-digs)
                                     (equal?-hash ext-digs)
                                     (equal?-hash hdr-digs)
                                     (equal?-hash nlib-digs)
                                     (equal?-hash pre-lib-sig)))))
                          (full-key
                           (snap-hash-sexp
                            (list 'gerbil-pkg-snapshot-v1
                                  abi-sig canonical-spec-sig merkle-mix
                                  src-digs inc-digs ext-digs hdr-digs
                                  nlib-digs pre-lib-sig))))
                     (values full-key max-mt src-digs))))))))))))

(def (snap-recipe-path cas recipe-id)
  (let ((dir (path-expand "pkg-snapshots" (cas-store-root cas))))
    (unless (file-exists? dir)
      (create-directory* dir))
    (path-expand (string-append recipe-id ".sexp") dir)))

(def (snap-write-recipe-atomic! cas recipe-id data)
  (let* ((dest (snap-recipe-path cas recipe-id))
         (tmp (path-expand
               (string-append "snap-recipe-" (number->string (##os-getpid)) "-" recipe-id ".tmp")
               (CasStore-tmp-dir cas))))
    (unwind-protect
      (begin
        (call-with-output-file [path: tmp create: 'maybe truncate: #t]
          (lambda (p) (write data p) (newline p)))
        (rename-file tmp dest #t))
      (when (file-exists? tmp)
        (with-catch void (lambda () (delete-file tmp)))))))

(def (snap-read-recipe cas recipe-id)
  (let ((p (snap-recipe-path cas recipe-id)))
    (and (file-exists? p)
         (with-catch
          (lambda (e)
            (if (or (os-exception? e)
                    (no-such-file-or-directory-exception? e)
                    (datum-parsing-exception? e))
              #f
              (raise e)))
          (lambda ()
            (let ((d (call-with-input-file p read)))
              (and (pair? d)
                   (eq? (car d) 'gerbil-pkg-snapshot-recipe-v1)
                   d)))))))

;; Returns a 3-element vector `#(capture-baseline-fn probe-fn publish-fn)` sharing
;; the caller's single `CasStore` and `CasLease`:
;;   - `capture-baseline-fn`: `(libdir bindir) -> baseline`
;;   - `probe-fn`:
;;       `(recipe-id canonical-spec-sig src-paths ld-opts libdir bindir baseline)
;;         -> #f | (cons #t inc-alist)`
;;   - `publish-fn`:
;;       `(recipe-id canonical-spec-sig src-paths inc-paths inc-alist ext-paths ld-opts
;;         libdir bindir baseline pre-src-digs) -> boolean`
(def (cas-make-pkg-snapshot-hook (cas :- CasStore) lease
                                 abi: (abi #f)
                                 workers: (workers 8))
  (let ((abi-sig (or abi (cas-default-exe-abi-sig))))
    (def (capture-baseline-fn libdir bindir)
      (snap-capture-baseline libdir bindir cas workers))

    (def (probe-fn recipe-id canonical-spec-sig src-paths-in ld-opts libdir bindir baseline)
      (let* ((recipe (snap-read-recipe cas recipe-id))
             (pre-lib-sig (and (vector? baseline) (vector-ref baseline 2))))
        (if (not (and recipe pre-lib-sig))
          (begin (snap-inc-miss!) #f)
          (let* ((rec-inc (cas-plist-ref (cdr recipe) inc-paths: '()))
                 (rec-inc-alist (cas-plist-ref (cdr recipe) inc-alist: '()))
                 (rec-ssi-alist (cas-plist-ref (cdr recipe) ssi-alist: '()))
                 (rec-ext (cas-plist-ref (cdr recipe) ext-paths: '()))
                 (rec-hdr (cas-plist-ref (cdr recipe) hdr-paths: '()))
                 (src-paths (snap-dedupe-sorted-strings src-paths-in)))
            (let-values (((key _max-mt _src-digs)
                          (snap-compute-key cas abi-sig canonical-spec-sig
                                            src-paths rec-inc rec-ext rec-hdr ld-opts
                                            pre-lib-sig workers)))
              (if (not key)
                (begin (snap-inc-miss!) #f)
                (let ((man (cas-lookup-manifest cas key lease: lease)))
                  (if (not (and man (pair? (CasManifest-outputs man))))
                    (begin (snap-inc-miss!) #f)
                    (let* ((outs (CasManifest-outputs man))
;; (`inv_CorruptSnapshotRollsBackCleanly`):
                           ;; Pre-verify EVERY output path & blob exists in CAS BEFORE writing!
                           (plan
                            (let lp ((es outs) (acc '()))
                              (if (null? es)
                                (reverse acc)
                                (let* ((e (car es))
                                       (tag-rel (vector-ref e 0))
                                       (dig (vector-ref e 1)))
                                  (and (string? tag-rel)
                                       (fx> (string-length tag-rel) 2)
                                       (let* ((pfx (substring tag-rel 0 2))
                                              (rel (substring tag-rel 2 (string-length tag-rel))))
                                         (and (cas-safe-rel-path? rel)
                                              (or (cas-entry-inline? e)
                                                  (cas-has-blob? cas dig))
                                              (cond
                                               ((equal? pfx "L/")
                                                (lp (cdr es)
                                                    (cons (vector (path-expand rel libdir)
                                                                  e #f #t rel
                                                                  (equal? rel "libgerbil-bundle.o1"))
                                                          acc)))
                                               ((equal? pfx "B/")
                                                (lp (cdr es)
                                                    (cons (vector (path-expand rel bindir)
                                                                  e #f #t #f #t)
                                                          acc)))
                                               ((equal? pfx "X/")
                                                (lp (cdr es)
                                                    (cons (vector (path-expand rel bindir)
                                                                  e #t #t #f #t)
                                                          acc)))
                                               (else #f))))))))))
                      (if (not plan)
                        (begin (snap-inc-rollback!) (snap-inc-miss!) #f)
                        (let* ((written-mx (make-mutex 'std/make/cas/snap-mat))
                               (written '())
                               (failed? #f)
;; (`inv_MaterializedTimestampsMonotonic`):
                               ;; Stamp EVERY lib artifact with ONE uniform timestamp `lib-ts`
                               ;; so parallel materialization NEVER creates `mtime(provider.ssi) > mtime(consumer.ssi)`!
                               ;; Stamp `libgerbil-bundle.o1` & executables with `bin-ts = lib-ts + 2ms`
                               ;; so bundle/exe are strictly >= all module outputs!
                               (t-now (time->seconds (current-time)))
                               (lib-ts (seconds->time t-now))
                               (bin-ts (seconds->time (+ t-now 0.002)))
                               (known-digs (make-hash-table-string))
                               (plan-lib-rels (make-hash-table-string))
                               (pre-unlinked '()))
                          (when (list? pre-lib-sig)
                            (for-each (lambda (pr) (hash-put! known-digs (car pr) (cdr pr))) pre-lib-sig))
                          (for-each
                            (lambda (item)
                              (let ((rel (vector-ref item 4)))
                                (when rel
                                  (hash-put! plan-lib-rels rel #t)
                                  (hash-put! known-digs rel (vector-ref (vector-ref item 1) 1)))))
                            plan)
                          ;; Fail-closed L2 Pre-Purge BEFORE materializing snapshot outputs:
                          ;; remove any stale standalone `.o<digits>` shadowing `libgerbil-bundle.o1`
                          ;; (or higher `.o2+` shadowing a materialized `.o1`), recording unlinked rels!
                          (let ((norm-lib (path-expand "" (path-normalize (path-expand libdir))))
                                (checked-bases (make-hash-table-string)))
                            (for-each
                              (lambda (item)
                                (let ((rel (vector-ref item 4)))
                                  (when (and (string? rel)
                                             (not (string-prefix? ".bundle-obj/" rel))
                                             (not (string-prefix? "static/" rel))
                                             (string-suffix? ".scm" rel))
                                    (let* ((rel-base (path-strip-extension rel))
                                           (abs-base (path-expand rel-base norm-lib)))
                                      (unless (hash-get checked-bases abs-base)
                                        (hash-put! checked-bases abs-base #t)
                                        (let ((keep-n (and (hash-get plan-lib-rels (string-append rel-base ".o1")) 1)))
                                          (with-module-commit-lock! (module-commit-lock-path abs-base)
                                            (lambda ()
                                              (for-each
                                                (lambda (dp)
                                                  (let ((ndp (path-normalize (path-expand dp))))
                                                    (when (string-prefix? norm-lib ndp)
                                                      (set! pre-unlinked
                                                        (cons (substring ndp (string-length norm-lib) (string-length ndp))
                                                              pre-unlinked)))))
                                                (delete-all-compiled-objects! abs-base keep-n))))))))))
                              plan))
                          (def (mat-one item)
                            (let* ((dest (vector-ref item 0))
                                   (entry (vector-ref item 1))
                                   (dig (vector-ref entry 1))
                                   (exec? (vector-ref item 2))
                                   (writable? (vector-ref item 3))
                                   (rel (vector-ref item 4))
                                   (late-ts? (vector-ref item 5)))
                              (with-catch
                               (lambda (_)
                                 (with-lock written-mx (lambda () (set! failed? #t)))
                                 #f)
                               (lambda ()
                                 (cas-materialize-entry! cas entry dest
                                                         executable?: exec?
                                                         mode: 'auto
                                                         writable?: writable?)
                                 (let ((ts (if late-ts? bin-ts lib-ts)))
                                   (file-last-access-and-modification-times-set! dest ts ts))
;; (`inv_SeededStatIndexExact`): seed 7-tuple stat-index
                                 ;; ONLY for external-interface artifacts (`.ssi`/`.ssxi.ss`/`~0.scm`/`static/*.scm`)
                                 ;; so downstream external packages read 0 bytes without churning `.bundle-obj` shards!
                                 (when (and rel
                                            (not (string-prefix? ".bundle-obj/" rel))
                                            (or (string-suffix? ".ssi" rel)
                                                (string-suffix? ".ssxi.ss" rel)
                                                (string-suffix? ".scm" rel)))
                                   (cas-memo-record-file-sha256! dest dig cas))
                                 (with-lock written-mx
                                   (lambda () (set! written (cons dest written))))
                                 #t))))
                          (if (and (fx> workers 1) (fx> (length plan) 8))
                            (parallel-map mat-one plan workers: (min workers (length plan)))
                            (for-each mat-one plan))
                          (if failed?
                            (begin
                              ;; Atomic rollback on mid-materialization failure!
                              (for-each
                                (lambda (p)
                                  (when (file-exists? p)
                                    (with-catch void (lambda () (delete-file p)))))
                                written)
                              (snap-inc-rollback!)
                              (snap-inc-miss!)
                              #f)
                            (begin
                              (let ((stale-delta (path-expand "libgerbil-bundle-delta.o1" libdir))
                                    (stale-meta (path-expand ".bundle-obj/.bundle-base.sexp" libdir))
                                    (unlinked pre-unlinked))
                                (when (and (file-exists? stale-delta)
                                           (not (hash-get known-digs "libgerbil-bundle-delta.o1")))
                                  (with-catch void (lambda () (delete-file stale-delta)))
                                  (set! unlinked (cons "libgerbil-bundle-delta.o1" unlinked)))
                                (when (file-exists? stale-meta)
                                  (with-catch void (lambda () (delete-file stale-meta)))
                                  (set! unlinked (cons ".bundle-obj/.bundle-base.sexp" unlinked)))
                                (snap-write-baseline-stamp-incremental!
                                 libdir cas workers baseline plan known-digs unlinked))
                              (snap-inc-hit!)
                              (vector #t rec-inc-alist rec-ssi-alist))))))))))))))

    (def (publish-fn recipe-id canonical-spec-sig src-paths-in inc-paths-in inc-alist ssi-alist
                     ext-paths-in ld-opts libdir bindir baseline)
      (let ((pre-lib-tbl (and (vector? baseline) (vector-ref baseline 0)))
            (pre-bin-tbl (and (vector? baseline) (vector-ref baseline 1)))
            (pre-lib-sig (and (vector? baseline) (vector-ref baseline 2))))
        (and pre-lib-tbl pre-bin-tbl pre-lib-sig
             (let* ((post-lib-tbl (snap-scan-dir libdir #t))
                    (post-bin-tbl (if (and (string? bindir) (not (equal? bindir libdir)))
                                    (snap-scan-dir bindir #f)
                                    (make-hash-table-string)))
                    (out-entries '())
                    (hdr-paths-acc '())
                    (min-out-mt #f)
                    (valid-outs? #t))
               ;; Diff `libdir`: collect newly created or modified files + verify
               ;; phi-phase hermeticity + fail-closed C-FFI `.d` depfile completeness!
               (hash-for-each
                 (lambda (rel post-v)
                   (when valid-outs?
                     (let ((pre-v (hash-get pre-lib-tbl rel)))
                       (when (or (not pre-v)
                                 (not (equal? (vector-ref pre-v 1) (vector-ref post-v 1))))
                         (let* ((abs-f (vector-ref post-v 0))
                                (mt (time->seconds
                                     (file-info-last-modification-time (file-info abs-f #t)))))
                           (when (or (not min-out-mt) (< mt min-out-mt))
                             (set! min-out-mt mt))
                           ;; Check phi-phase (`~1.scm`+) hermeticity on emitted phase files
                           (when (cas-stage0-phi-scm-path? abs-f)
                             (let-values (((_d _ffi nh?) (cas-scm-file-info-memo abs-f cas)))
                               (when nh? (set! valid-outs? #f))))
                           ;; Fail-closed C-FFI header completeness on emitted `~0.scm`
                           (when (and valid-outs?
                                      (string-suffix? "~0.scm" rel)
                                      (not (string-prefix? "static/" rel)))
                             (let-values (((_d ffi? _nh) (cas-scm-file-info-memo abs-f cas)))
                               (when ffi?
                                 (let* ((stem (substring rel 0 (- (string-length rel) 4)))
                                        (d-file (path-expand
                                                 (string-append ".bundle-obj/" stem ".d")
                                                 libdir)))
                                   (if (file-exists? d-file)
                                     (let ((hdrs (cas-parse-cc-depfile
                                                  d-file
                                                  (string-append (path-strip-extension d-file) ".c"))))
                                       (if (pair? hdrs)
                                         (set! hdr-paths-acc (append hdrs hdr-paths-acc))
                                         (set! valid-outs? #f)))
                                     (set! valid-outs? #f))))))
                           ;; Also collect any `.bundle-obj/*.d` depfiles directly
                           (when (and valid-outs?
                                      (string-prefix? ".bundle-obj/" rel)
                                      (string-suffix? ".d" rel))
                             (let ((hdrs (cas-parse-cc-depfile
                                          abs-f
                                          (string-append (path-strip-extension abs-f) ".c"))))
                               (when (pair? hdrs)
                                 (set! hdr-paths-acc (append hdrs hdr-paths-acc)))))
                           (when (and valid-outs?
                                      (let-values (((_s n) (parse-any-compiled-object-filename (path-strip-directory rel))))
                                        (and n (fx>= n 2))))
                             ;; Refuse publishing non-canonical `.o2+` into package snapshot CAS!
                             (set! valid-outs? #f))
                           (when (and valid-outs?
                                      (not (snap-redundant-bundle-intermediate? rel)))
                             (set! out-entries
                               (cons (cons (string-append "L/" rel) abs-f) out-entries))))))))
                 post-lib-tbl)
               ;; Diff `bindir`: collect newly created or modified executables
               (when valid-outs?
                 (hash-for-each
                   (lambda (rel post-v)
                     (let ((pre-v (hash-get pre-bin-tbl rel)))
                       (when (or (not pre-v)
                                 (not (equal? (vector-ref pre-v 1) (vector-ref post-v 1))))
                         (let* ((abs-f (vector-ref post-v 0))
                                (exec? (fx= (ffi-cas-is-executable abs-f) 1))
                                (mt (time->seconds
                                     (file-info-last-modification-time (file-info abs-f #t)))))
                           (when (or (not min-out-mt) (< mt min-out-mt))
                             (set! min-out-mt mt))
                           (set! out-entries
                             (cons (cons (string-append (if exec? "X/" "B/") rel) abs-f)
                                   out-entries))))))
                   post-bin-tbl))
               (and valid-outs?
                    (pair? out-entries)
                    min-out-mt
                    (let ((src-paths (snap-dedupe-sorted-strings src-paths-in))
                          (inc-paths (snap-dedupe-sorted-strings inc-paths-in))
                          (ext-paths (snap-dedupe-sorted-strings ext-paths-in))
                          (hdr-paths (snap-dedupe-sorted-strings hdr-paths-acc)))
                      (let-values (((key max-in-mt _src-digs)
                                    (snap-compute-key cas abi-sig canonical-spec-sig
                                                      src-paths inc-paths ext-paths hdr-paths ld-opts
                                                      pre-lib-sig workers)))
;; (`inv_SnapshotEntriesExactAndHermetic`):
                        ;; Refuse commit on mid-build race (`max-in-mt > min-out-mt`).
                        (and key
                             (<= max-in-mt min-out-mt)
                             (let ((sorted-outs
                                    (list-sort (lambda (a b) (string<? (car a) (car b))) out-entries)))
                               ;; Publish outputs manifest FIRST, recipe index SECOND!
                               (cas-publish-manifest! cas key sorted-outs
                                                      meta: (list kind: 'pkg-snapshot
                                                                  recipe: recipe-id)
                                                      lease: lease)
                               (snap-write-recipe-atomic!
                                cas recipe-id
                                (list 'gerbil-pkg-snapshot-recipe-v1
                                      inc-paths: inc-paths
                                      inc-alist: inc-alist
                                      ssi-alist: ssi-alist
                                      ext-paths: ext-paths
                                      hdr-paths: hdr-paths))
                               (snap-write-baseline-stamp! libdir cas workers)
                               (snap-inc-publish!)
                               #t)))))))))

    (vector capture-baseline-fn probe-fn publish-fn)))

;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Unified Compiler Build-Stage CAS Hooks:
;;;   - Stage-1/2 Executable & Dynamic Library Object CAS
;;;   - Stage-0 Frontend `.ssi`/`.ssxi.ss`/`~N.scm` CAS
;;;   - Package Bundle `libgerbil-bundle.o1` Link CAS

(import :std/encoding/hex
        :std/error
        :std/sync/nursery
        :std/make/cas/store
        :std/make/cas/stat-index
        (only-in :gerbil/compiler/base
                 delete-all-compiled-objects!
                 module-commit-lock-path
                 with-module-commit-lock!))
(export
  cas-make-exe-obj-cache-hook
  cas-make-stage0-cache-hook
  cas-make-bundle-link-cache-hook)

;; Returns a 7-element vector:
;;   `#(lookup-fn commit-fn batch-lookup-fn link-lookup-fn link-commit-fn exe-link-lookup-fn exe-link-commit-fn)`
;; compatible with `compile-executable-module/separate` (`exe-obj-cache:`) and
;; Model-71 unified library-stage CAS (`current-dynamic-stage-cas-hook`):
;;   - `lookup-fn`:          `(scm ref gsc-link-opts cc-sig c-dest o-dest [depfile-dest writable?]) -> boolean`
;;   - `commit-fn`:          `(scm ref gsc-link-opts cc-sig c-path o-path [depfile]) -> void`
;;   - `batch-lookup-fn`:    `(entries gsc-link-opts cc-sig) -> list-of boolean`
;;   - `link-lookup-fn`:     `(base-c plan-c output-c stub-ref gsc-link-opts cc-sig o-dest) -> boolean`
;;   - `link-commit-fn`:     `(base-c plan-c output-c stub-ref gsc-link-opts cc-sig o-path) -> void`
;;   - `exe-link-lookup-fn`: `(gcc-path obj-paths ld-flags dest-bin) -> boolean`
;;   - `exe-link-commit-fn`: `(gcc-path obj-paths ld-flags bin-path) -> void`
(def (cas-make-exe-obj-cache-hook (cas :- CasStore) lease
                                  abi: (abi #f)
                                  on-hit: (on-hit! #f)
                                  on-miss: (on-miss! #f)
                                  on-bypass: (on-bypass! #f)
                                  on-link-hit: (on-link-hit! #f)
                                  on-link-miss: (on-link-miss! #f)
                                  on-exe-link-hit: (on-exe-link-hit! #f)
                                  on-exe-link-miss: (on-exe-link-miss! #f)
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
      (let-values (((scm-dig ffi? _nh) (cas-scm-file-info-memo scm cas)))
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
               (o-entry (cadr outs))
               (c-linker-dig (cas-plist-ref (CasManifest-meta man) c-linker-dig: #f)))
          ;; Zero-copy APFS clonefile(2) (or writable copy/decompress/inline)
          (cas-materialize-entry! cas c-entry c-dest
                                  executable?: #f mode: 'auto writable?: writable?)
          (cas-materialize-entry! cas o-entry o-dest
                                  executable?: #f mode: 'auto writable?: writable?)
          (when writable?
            ;; Causal mtime refresh: mtime(scm) <= mtime(c-dest) <= mtime(o-dest)
            ;; and mtime(headers) <= mtime(o-dest).
            (file-last-access-and-modification-times-set! c-dest)
            (file-last-access-and-modification-times-set! o-dest))
          (cas-memo-record-file-sha256! o-dest (vector-ref o-entry 1) cas)
          (when (string? c-linker-dig)
            (cas-memo-record-linker-info! c-dest c-linker-dig cas))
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
          (let* ((deps-entry (car (CasManifest-outputs deps-man)))
                 (deps-data (with-catch
                             (lambda (e)
                               (if (or (os-exception? e)
                                       (no-such-file-or-directory-exception? e)
                                       (datum-parsing-exception? e))
                                 #f
                                 (raise e)))
                             (lambda ()
                               (let ((bv (cas-entry-bytes cas deps-entry verify?: #f)))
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
                                  (lambda () (cas-file-sha256-memo h cas)))))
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
          (let ((c-linker-dig (cas-extract-c-linker-info-memo c-path cas)))
            (if (not ffi?)
              ;; Atomic pair commit: BOTH .c and .o blobs committed before manifest publish!
              (cas-publish-manifest! cas k
                                     (list (cons "obj.c" c-path)
                                           (cons "obj.o" o-path))
                                     meta: (if (string? c-linker-dig)
                                             (list kind: 'exe-obj ref: ref c-linker-dig: c-linker-dig)
                                             (list kind: 'exe-obj ref: ref))
                                     lease: lease)
;; (`inv_FfiCommitRequiresValidDepfileAndNoRace`):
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
                                                 meta: (if (string? c-linker-dig)
                                                         (list kind: 'exe-ffi-obj ref: ref c-linker-dig: c-linker-dig)
                                                         (list kind: 'exe-ffi-obj ref: ref))
                                                 lease: lease)
                          (cas-publish-manifest! cas k
                                                 (list (cons "deps.sexp" deps-bytes))
                                                 meta: (list kind: 'exe-ffi-deps ref: ref)
                                                 lease: lease))
                        (let ((h (car hs)))
                          (when (file-exists? h)
                            (let ((h-mt (time->seconds (file-info-last-modification-time (file-info h #t)))))
                              (when (<= h-mt o-mtime)
                                (lp (cdr hs) (cons (cons h (cas-file-sha256-memo h cas)) pairs))))))))))))))))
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
           (let ((out-dig (cas-extract-c-linker-info-memo output-c cas)))
             (and out-dig
                  (let lp ((rest plan-c) (acc '()))
                    (if (null? rest)
                      (let* ((base-dig (cas-file-sha256-memo base-c cas))
                             (key-obj (list 'gerbil-exe-link-obj-cas-v1
                                            abi-sig base-dig stub-ref
                                            gsc-link-opts cc-sig
                                            (reverse acc) out-dig)))
                        (hex-encode
                         (cas-sha256-bytes
                          (string->utf8
                           (call-with-output-string (lambda (p) (write key-obj p)))))))
                      (let ((d (cas-extract-c-linker-info-memo (car rest) cas)))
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
                (cas-materialize-entry! cas o-entry o-dest executable?: #f mode: 'auto)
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
;; (`inv_ExeLinkCasExactAndSound`, `inv_ExeMaterializedExecutableAndCausal`):
    ;; Final linked executable CAS keyed by gcc path, ordered object SHA-256 digests,
    ;; linker flags, and resolved static/shared native libraries (`.a`/`.o`/`.dylib`/`.so`).
    (def (exe-link-key-and-mt gcc-path obj-paths ld-flags)
      (with-catch
       (lambda (e)
         (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
           (values #f 0.0)
           (raise e)))
       (lambda ()
         (let* ((digest-one
                 (lambda (p)
                   (and (string? p) (file-exists? p)
                        (let ((np (path-normalize (path-expand p))))
                          (cons (cas-file-sha256-memo np cas)
                                (time->seconds (file-info-last-modification-time (file-info np #t))))))))
                (obj-res
                 (if (and (fx> workers 1) (fx> (length obj-paths) 8))
                   (parallel-map digest-one obj-paths workers: (min workers (length obj-paths)))
                   (map digest-one obj-paths))))
           (if (not (andmap pair? obj-res))
             (values #f 0.0)
             (let-values (((native-libs nlib-mt) (cas-resolve-ld-native-libs ld-flags cas #t)))
               (let* ((max-mt nlib-mt)
                      (obj-digs
                       (map (lambda (pr)
                              (when (> (cdr pr) max-mt) (set! max-mt (cdr pr)))
                              (car pr))
                            obj-res)))
                 (values
                  (hash-sexp-key
                   (list 'gerbil-exe-link-cas-v1
                         abi-sig gcc-path obj-digs ld-flags native-libs))
                  max-mt))))))))
    (def (exe-link-lookup-fn gcc-path obj-paths ld-flags dest-bin)
      (let-values (((k _mt) (exe-link-key-and-mt gcc-path obj-paths ld-flags)))
        (if (not k)
          (begin (when on-exe-link-miss! (on-exe-link-miss!)) #f)
          (let ((man (cas-lookup-manifest cas k lease: lease)))
            (if (and man (fx= (length (CasManifest-outputs man)) 1))
              (let ((bin-entry (car (CasManifest-outputs man))))
                (cas-materialize-entry! cas bin-entry dest-bin
                                        executable?: #t mode: 'auto writable?: #t)
                (file-last-access-and-modification-times-set! dest-bin)
                (when on-exe-link-hit! (on-exe-link-hit!))
                #t)
              (begin (when on-exe-link-miss! (on-exe-link-miss!)) #f))))))
    (def (exe-link-commit-fn gcc-path obj-paths ld-flags bin-path)
      (when (file-exists? bin-path)
        (let-values (((k max-in-mt) (exe-link-key-and-mt gcc-path obj-paths ld-flags)))
          (when k
            (let ((out-mt (time->seconds (file-info-last-modification-time (file-info bin-path #t)))))
              ;; Mid-link race guard: refuse commit if any object or native lib changed after link.
              (when (<= max-in-mt out-mt)
                (cas-publish-manifest! cas k
                                       (list (cons (path-strip-directory bin-path) bin-path))
                                       meta: (list kind: 'exe-link-bin)
                                       lease: lease)))))))
    (vector lookup-fn commit-fn batch-lookup-fn link-lookup-fn link-commit-fn
            exe-link-lookup-fn exe-link-commit-fn)))


;; Returns a 2-element vector `#(stage0-lookup-fn stage0-commit-fn)` sharing the
;; caller's `CasStore` and `CasLease`:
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
                             (let-values (((d _ffi nh?) (cas-scm-file-info-memo abs-p cas)))
                               (and (not nh?) d))
                             (cas-file-sha256-memo abs-p cas))))))))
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
              (let-values (((src-dig nh?) (cas-src-file-info-memo srcpath cas)))
                (and (not nh?)
                     (hash-sexp-key
                      (list 'gerbil-stage0-deps-v1
                            abi-sig libdir srcdir mod-id src-dig gxc-opts-sig))))))))
    (def (stage0-lookup-fn libdir srcdir mod-id srcpath gxc-opts-sig active-tbl completed-tbl)
      (let ((bk (base-key libdir srcdir mod-id srcpath gxc-opts-sig)))
        (if (not bk)
          (begin (when on-miss! (on-miss!)) 'miss)
          (let ((deps-man (cas-lookup-manifest cas bk lease: lease)))
            (if (not (and deps-man (fx= (length (CasManifest-outputs deps-man)) 1)))
              (begin (when on-miss! (on-miss!)) 'miss)
              (let* ((deps-entry (car (CasManifest-outputs deps-man)))
                     (deps-data (with-catch
                                 (lambda (e)
                                   (if (or (os-exception? e)
                                           (no-such-file-or-directory-exception? e)
                                           (datum-parsing-exception? e))
                                     #f
                                     (raise e)))
                                 (lambda ()
                                   (let ((bv (cas-entry-bytes cas deps-entry verify?: #f)))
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
;; (`inv_Stage0WaitActiveDepsBeforeLookup`):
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
                                              (let ((bv (cas-entry-bytes cas jobs-entry verify?: #f)))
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
                                  (let ((scm-meta (cas-plist-ref (CasManifest-meta out-man) scm-meta: '())))
                                    ;; Materialize ALL Stage-0 outputs writable with causal mtimes
                                    ;; BEFORE returning ('hit . jobs) (`inv_Stage0WritableMaterializeBeforePublishAndJobs`).
;; Seed both `+cas-file-sha256-memo+` (for `.ssi`/`.ssxi.ss`) and
                                    ;; `+cas-scm-info-memo+` (for `.scm`) directly from manifest metadata so
                                    ;; downstream Stage-1/2 CAS reads 0 bytes of materialized files from disk!
                                    (let ((restored-non-static-scms '()))
                                      (for-each
                                        (lambda (entry)
                                          (let* ((rel (vector-ref entry 0))
                                                 (dig (vector-ref entry 1))
                                                 (dst (path-expand rel libdir)))
                                            (cas-materialize-entry! cas entry dst
                                                                    executable?: #f mode: 'auto writable?: #t)
                                            (file-last-access-and-modification-times-set! dst)
                                            (let ((ndst (path-normalize (path-expand dst))))
                                              (invalidate-dep-cache! ndst)
                                              (if (string-suffix? ".scm" ndst)
                                                (begin
                                                  (unless (string-prefix? "static/" rel)
                                                    (set! restored-non-static-scms (cons ndst restored-non-static-scms)))
                                                  (let ((sm (and (list? scm-meta) (assoc rel scm-meta))))
                                                    (when (and sm (vector? (cdr sm)) (fx= (vector-length (cdr sm)) 3))
                                                      (let ((sv (cdr sm)))
                                                        (cas-memo-record-scm-info!
                                                         ndst
                                                         (vector-ref sv 0)
                                                         (vector-ref sv 1)
                                                         (vector-ref sv 2)
                                                         cas)))))
                                                (cas-memo-record-file-sha256! ndst dig cas)))))
                                        file-entries)
                                      ;; Zero-C / skipped-native phase hygiene: now that all Stage-0 `.scm`
                                      ;; files exist on disk, purge any stale standalone `.o<digits>` for
                                      ;; restored non-static `.scm` files without a native compile job.
                                      (when (pair? restored-non-static-scms)
                                        (let ((job-inputs (make-hash-table-string)))
                                          (for-each
                                            (lambda (j)
                                              (when (and (list? j) (fx>= (length j) 2)
                                                         (string? (cadr j)) (file-exists? (cadr j)))
                                                (hash-put! job-inputs (path-normalize (path-expand (cadr j))) #t)))
                                            jobs)
                                          (for-each
                                            (lambda (ndst)
                                              (unless (hash-get job-inputs ndst)
                                                (let ((base (path-strip-extension ndst)))
                                                  (with-module-commit-lock! (module-commit-lock-path base)
                                                    (lambda () (delete-all-compiled-objects! base #f))))))
                                            restored-non-static-scms))))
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
                 (skip-phi-native? (and (list? gxc-opts-sig)
                                        (member '(fast-meta . #f) gxc-opts-sig)
                                        #t))
                 (job-inputs (make-hash-table)))
            (for-each
              (lambda (j)
                (when (and (list? j) (fx>= (length j) 2) (string? (cadr j)) (file-exists? (cadr j)))
                  (hash-put! job-inputs (path-normalize (path-expand (cadr j))) #t)))
              jobs)
            ;; Verify all emitted files exist under libdir, are hermetic, and were not
;; truncated `rt-cutoff?` (every non-static phase `~N.scm` must be in `jobs`).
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
;; (`inv_Stage0NoMidExpandInputRaceCommit`): refuse commit if source raced
                    (when (<= src-mt max-out-mt)
                      (let check-deps ((fs uniq-files) (pairs '()))
                        (if (null? fs)
                          (let* ((full-k (hash-sexp-key (list 'gerbil-stage0-out-v1 bk (reverse pairs))))
                                 (jobs-bytes
                                  (string->utf8
                                   (call-with-output-string
                                    (lambda (p) (write (list 'gerbil-stage0-jobs-v1 jobs) p) (newline p)))))
                                 (deps-bytes
                                  (string->utf8
                                   (call-with-output-string
                                    (lambda (p) (write (list 'gerbil-stage0-deps-v1 uniq-ids uniq-files) p) (newline p))))))
;; attach precomputed canonical `(dig ffi? nh?)` metadata
                            ;; for emitted `.scm` files so warm Stage-0 hits seed Stage-1/2 memo
                            ;; with zero disk re-reads!
                            (let ((scm-meta
                                   (let sml ((ps rel-pairs) (acc '()))
                                     (if (null? ps)
                                       acc
                                       (let ((rel (caar ps))
                                             (nf  (cdar ps)))
                                         (if (string-suffix? ".scm" nf)
                                           (let-values (((sd sf sn) (cas-scm-file-info-memo nf cas)))
                                             (sml (cdr ps) (cons (cons rel (vector sd sf sn)) acc)))
                                           (sml (cdr ps) acc)))))))
                              ;; Publish outputs FIRST, deps index SECOND (zero dangling manifests!)
                              (cas-publish-manifest!
                               cas full-k
                               (cons (cons "__stage0_jobs__.sexp" jobs-bytes)
                                     (reverse rel-pairs))
                               meta: (if (pair? scm-meta)
                                       (list kind: 'stage0-out id: mod-id scm-meta: scm-meta)
                                       (list kind: 'stage0-out id: mod-id))
                               lease: lease)
                              (cas-publish-manifest!
                               cas bk
                               (list (cons "deps.sexp" deps-bytes))
                               meta: (list kind: 'stage0-deps id: mod-id)
                               lease: lease)))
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
                                         (and skip-phi-native? (cas-stage0-phi-scm-path? nf))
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
;;; Unified Package Bundle Link CAS (unified_bundle_link_cas.qnt)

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
      (cas-resolve-ld-native-libs final-ld-opts cas #t))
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
                (let ((li-dig (cas-extract-c-linker-info-memo c-path cas)))
                  (and li-dig
                       (let ((o-dig (cas-file-sha256-memo o-path cas))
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
              (let ((bundle-entry (car (CasManifest-outputs man))))
;; (`inv_BundleAtomicFreshInodeWritableAndCausalMtime`):
                ;; Atomic tmp+rename to fresh writable COW inode + causal mtime stamp.
                (cas-materialize-entry! cas bundle-entry dest-path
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
;; (`inv_BundleNoMidLinkInputRaceCommit`): refuse commit on mid-link race.
              (when (<= max-in-mt out-mt)
                (cas-publish-manifest! cas k
                                       (list (cons "libgerbil-bundle.o1" bundle-path))
                                       meta: (list kind: 'pkg-bundle tag: libdir-tag)
                                       lease: lease)))))))
    (vector bundle-lookup-fn bundle-commit-fn)))

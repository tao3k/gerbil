;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Typed Content-Addressed Build Subsystem Facade (`:std/make/cas`):
;;;   - Polyglot Native Backends: LLVM Clang (`.pch`), GCC 16+ (`.gch`), `c2mir`, `TPDE-LLVM`
;;;   - GVM Multi-Host Shard-Level `.o` CAS (`#if ... ___GAMBIT_SHARD == k`) + `-MD -MF` C-FFI
;;;   - Path-Independent Stage-0 Frontend CAS with `.ssi`/`.ssxi` Semantic Early Cutoff
;;;   - Declarative Incremental Workspace Projection Ledger (Zero `gerbil clean`)
;;;   - Generational (`Nursery` / `Tenured`) Worktree-Rooted Incremental Bucket GC

(import :std/make/cas/toolchain
        :std/make/cas/store
        :std/make/cas/stat-index
        :std/make/cas/sharding
        :std/make/cas/projection
        :std/make/cas/test-cache)
(export
  (import: :std/make/cas/toolchain)
  (import: :std/make/cas/store)
  (import: :std/make/cas/stat-index)
  (import: :std/make/cas/sharding)
  (import: :std/make/cas/projection)
  (import: :std/make/cas/test-cache)
  cas-current-track
  cas-driver-compile-dynamic-o1!
  cas-driver-compile-static-module!
  cas-driver-link-executable!
  cas-make-stage0-try-hit!
  cas-make-stage0-record!
  cas-make-reconcile-workspace!
  cas-make-clean-workspace!
  cas-make-module-deps-lookup
  cas-make-module-deps-store!
  cas-with-build-lease
  cas-current-mir-env
  cas-format-receipt)

(def (cas-report-self-heal! (where : :symbol) err)
  => :void
  (with-catch void
    (lambda ()
      (parameterize ((current-output-port (current-error-port)))
        (displayln "[cas] self-heal fallback in " where ": "
                   (if (error? err) (Error-message err) err)))))
  (void))

(def (cas-format-receipt (store : CasStore))
  => :string
  (let* ((st (cas-stats store))
         (pr (cas-projection-stats))
         (sh (cas-shard-stats))
         (s0-hits   (cadr (memq stage0-hits: pr)))
         (s0-misses (cadr (memq stage0-misses: pr)))
         (wh-hits   (cadr (memq whole-hits: sh)))
         (wh-misses (cadr (memq whole-misses: sh)))
         (sh-hits   (cadr (memq shard-hits: sh)))
         (sh-misses (cadr (memq shard-misses: sh)))
         (heals     (cadr (memq heals: st)))
         (drifts    (cadr (memq drifts: st)))
         (quars     (cadr (memq quarantines: st)))
         (pruned    (cadr (memq pruned-outputs: pr))))
    (string-append "[cas mode=" (symbol->string (cas-mode))
                   "] stage0=" (number->string s0-hits) "h/" (number->string s0-misses) "m"
                   " native=" (number->string wh-hits) "h/" (number->string wh-misses) "m"
                   " shards=" (number->string sh-hits) "h/" (number->string sh-misses) "m"
                   " heal=" (number->string heals)
                   (if (> quars 0) (string-append " quarantine=" (number->string quars)) "")
                   " drift=" (number->string drifts)
                   " pruned=" (number->string pruned))))

(def (cas-current-track)
  => :symbol
  (let ((v (getenv "GERBIL_CAS_TRACK" #f))
        (f (getenv "GERBIL_BUILD_FAST" #f)))
    (if (or (and v (member (string-downcase v) '("fast" "dev" "single-pass" "l0")))
            (and f (not (string-empty? f))
                 (not (member (string-downcase f) '("0" "false" "no" "off")))))
      'fast
      'prod)))

(def (cas-current-mir-env)
  => List
  (with-catch (lambda (_) '())
    (lambda ()
      (cas-toolchain-mir-env (cas-current-toolchain)))))

(def (with-cas-fail-open (where       : :symbol)
                         (fault-only? : :boolean)
                         (on-fault    : :procedure)
                         (thunk       : :procedure))
  (with-catch
   (lambda (e)
     (let (integrity-fault? (or (CasDigestMismatchError? e)
                                (CasMissingBlobError? e)))
       (cond
        ((CasConflictMarkerError? e) (raise e))
        ((or (not fault-only?) integrity-fault?)
         (cas-report-self-heal! where e)
         ;; Only genuine CAS integrity faults count toward L2 toolchain quarantine;
         ;; transient local workspace/OS errors fail open without poisoning peer agents.
         (when integrity-fault?
           (with-catch void
             (lambda ()
               (using (tc (cas-current-toolchain) :- CasToolchain)
                 (cas-record-toolchain-fault! (open-cas-store) tc.abi-key)))))
         (on-fault e))
        (else (raise e)))))
   thunk))

(def (cas-driver-compile-dynamic-o1! (scm-path     : :string)
                                     (o1-dest      : :string)
                                     (stem         : :string)
                                     (o1-name      : :string)
                                     (rt-opts      : List)
                                     (compile-opts : List)
                                     (srcdir       :? :string := #f)
                                     (libdir       :? :string := #f)
                                     (fallback-run :? :procedure := #f))
  => :symbol
  (:- (with-cas-fail-open 'cas-driver-compile-dynamic-o1! #t
        (lambda (e)
          (if (not fallback-run)
            (raise e)
            (let* ((dir    (path-directory o1-dest))
                   (tmp-o1 (path-expand (string-append "." o1-name "."
                                                       (number->string (cas-getpid)) "."
                                                       (number->string (random-integer 1000000)) ".tmp")
                                        dir)))
              (unwind-protect
                (begin
                  (using (tc (cas-current-toolchain) :- CasToolchain)
                    (fallback-run tc.gsc-path
                                  [(if (gerbil-runtime-smp?) ["-:p1"] []) ...
                                   rt-opts ...
                                   "-module-ref" stem
                                   "-linker-name" o1-name
                                   "-o" tmp-o1
                                   compile-opts ...
                                   scm-path]))
                  (rename-file tmp-o1 o1-dest #t))
                (when (file-exists? tmp-o1)
                  (with-catch void (lambda () (delete-file tmp-o1)))))
              'healed-fallback)))
        (lambda ()
          (let (store (open-cas-store))
            (cas-with-lease store
              (lambda (lease)
                (cas-compile-dynamic-o1-cached!
                 store scm-path o1-dest stem o1-name rt-opts compile-opts
                 track: (cas-current-track)
                 srcdir: srcdir
                 libdir: libdir
                 lease: lease
                 fallback-run: fallback-run))))))
      :symbol))

(def (cas-driver-compile-static-module! (scm-path   : :string)
                                        (c-dest     : :string)
                                        (o-dest     : :string)
                                        (ref        : :string)
                                        (gsc-c-opts : List)
                                        (cc-opts    : List)
                                        (lock-path  :? :string := #f))
  => :boolean
  (:- (with-cas-fail-open 'cas-driver-compile-static-module! #t
        (lambda (_) #f)
        (lambda ()
          (let (store (open-cas-store))
            (cas-with-lease store
              (lambda (lease)
                (cas-compile-static-module-cached!
                 store scm-path c-dest o-dest ref gsc-c-opts cc-opts
                 track: (cas-current-track)
                 lease: lease
                 lock-path: lock-path))))))
      :boolean))

(def (cas-driver-link-executable! (cc-bin     : :string)
                                  (obj-paths  : List)
                                  (link-args  : List)
                                  (dest-bin   : :string)
                                  (link-thunk : :procedure)
                                  (accepts-extra-args? : :boolean := #f))
  => :symbol
  (:- (with-cas-fail-open 'cas-driver-link-executable! #t
        (lambda (_) (link-thunk) 'healed-built)
        (lambda ()
          (let (store (open-cas-store))
            (cas-with-lease store
              (lambda (lease)
                (cas-link-executable-cached!
                 store cc-bin obj-paths link-args dest-bin link-thunk
                 accepts-extra-args?: accepts-extra-args?
                 lease: lease))))))
      :symbol))

;; Returns `['hit akey outs jobs]` on Stage-0 CAS hit, or `['miss pre-akey]` on miss
;; (binding `pre-akey` BEFORE compilation so `cas-make-stage0-record!` rejects torn
;; mid-flight edits). Raises `CasConflictMarkerError` upfront if `srcpath`
;; contains unresolved Git merge-conflict markers.
(def (cas-make-stage0-try-hit! (pkg-prefix   :? :string)
                               (mod-id       : :symbol)
                               (srcpath      : :string)
                               (srcdir       : :string)
                               (libdir       : :string)
                               (search-paths : List)
                               (import-ids   : List)
                               (extra-inputs : List)
                               (gxc-opts-sig : List))
  => List
  (let (store (open-cas-store))
    (cas-check-source-no-conflict! srcpath store)
    (:- (with-cas-fail-open 'cas-make-stage0-try-hit! #f
          (lambda (_) (list 'miss #f))
          (lambda ()
            (cas-with-lease store
              (lambda (lease)
                (let-values (((hit-key outs-or-pre jobs)
                              (cas-stage0-lookup! store pkg-prefix mod-id srcpath srcdir libdir
                                                  search-paths import-ids extra-inputs gxc-opts-sig
                                                  lease: lease)))
                  (if hit-key
                    (begin
                      (with-catch void
                        (lambda ()
                          (using (tc (cas-current-toolchain) :- CasToolchain)
                            (cas-reset-toolchain-faults! store tc.abi-key))))
                      (cas-projection-record-module!
                       libdir pkg-prefix mod-id hit-key
                       srcdir: srcdir srcpath: srcpath
                       expected-rels: (expected-module-relpaths-from-stage0
                                       mod-id libdir (: outs-or-pre List) (: jobs List)))
                      (list 'hit hit-key outs-or-pre jobs))
                    (list 'miss outs-or-pre)))))))
        List)))

(def (cas-make-stage0-record! (pkg-prefix       :? :string)
                              (mod-id           : :symbol)
                              (srcpath          : :string)
                              (srcdir           : :string)
                              (libdir           : :string)
                              (search-paths     : List)
                              (import-ids       : List)
                              (extra-inputs     : List)
                              (gxc-opts-sig     : List)
                              (emitted-outputs  : List)
                              (native-jobs      : List)
                              (expected-pre-key :? :string := #f))
  => (Maybe :string)
  (:- (with-cas-fail-open 'cas-make-stage0-record! #f
        (lambda (_) #f)
        (lambda ()
          (let (store (open-cas-store))
            (cas-with-lease store
              (lambda (lease)
                (let (akey (cas-stage0-commit! store pkg-prefix mod-id srcpath srcdir libdir
                                               search-paths import-ids extra-inputs gxc-opts-sig
                                               emitted-outputs native-jobs
                                               expected-pre-key: expected-pre-key
                                               lease: lease))
                  (when akey
                    (cas-projection-record-module!
                     libdir pkg-prefix mod-id akey
                     srcdir: srcdir srcpath: srcpath
                     expected-rels: (expected-module-relpaths-from-stage0
                                     mod-id libdir emitted-outputs native-jobs)))
                  akey))))))
      (Maybe :string)))

(def (cas-make-reconcile-workspace! (libdir                : :string)
                                    (pkg-prefix            :? :string)
                                    (active-module-entries : List)
                                    (srcdir                :? :string := #f)
                                    (authoritative-clean?  : :boolean := #f)
                                    (clean-noop?           : :boolean := #f))
  => :fixnum
  (:- (with-cas-fail-open 'cas-make-reconcile-workspace! #f
        (lambda (_) 0)
        (lambda ()
          (let (store (open-cas-store))
            (cas-projection-reconcile-buildspec! store libdir pkg-prefix active-module-entries
                                                 srcdir: srcdir
                                                 authoritative-clean?: authoritative-clean?
                                                 clean-noop?: clean-noop?))))
      :fixnum))

(def (cas-make-clean-workspace! (libdir          : :string)
                                (pkg-prefix      :? :string)
                                (cleaned-entries : List)
                                (srcdir          :? :string := #f))
  => :fixnum
  (:- (with-cas-fail-open 'cas-make-clean-workspace! #f
        (lambda (_) 0)
        (lambda ()
          (let (store (open-cas-store))
            (cas-projection-clean-modules! store libdir pkg-prefix cleaned-entries
                                           srcdir: srcdir))))
      :fixnum))

;; Recursively collect statically included files from a Gerbil source file using
;; Scheme's native reader (skipping comments/strings, recursing through nested
;; `begin`, `module`, `cond-expand`, and transitive `include` forms).
(def (collect-static-include-paths (srcfile : :string))
  => List
  (let ((visited (make-hash-table))
        (found   '()))
    (def (walk-form form (cur-dir : :string))
      (when (pair? form)
        (let (hd (car form))
          (cond
           ((and (memq hd '(include ##include))
                 (pair? (cdr form))
                 (string? (cadr form)))
            (let* ((rel  (: (cadr form) :string))
                   (full (path-expand rel cur-dir))
                   (np   (with-catch (lambda (_) full) (lambda () (path-normalize full)))))
              (unless (hash-key? visited np)
                (hash-put! visited np #t)
                (set! found (cons np found))
                (when (file-exists? np)
                  (scan-file! np)))))
           ((memq hd '(begin %#begin module begin-syntax begin-for-syntax %#begin-syntax))
            (for-each (cut walk-form <> cur-dir) (cdr form)))
           ((eq? hd '%#module)
            (when (pair? (cdr form))
              (for-each (cut walk-form <> cur-dir) (cddr form))))
           ((eq? hd 'cond-expand)
            (for-each
              (lambda (clause)
                (when (pair? clause)
                  (for-each (cut walk-form <> cur-dir) (cdr clause))))
              (cdr form)))))))
    (def (scan-file! (path : :string))
      (let (dir (path-directory path))
        (with-catch void
          (lambda ()
            (call-with-input-file path
              (lambda (port)
                (let lp ()
                  (let (form (read port))
                    (unless (eof-object? form)
                      (walk-form form dir)
                      (lp))))))))))
    (let (norm (with-catch (lambda (_) srcfile) (lambda () (path-normalize srcfile))))
      (hash-put! visited norm #t)
      (when (file-exists? norm)
        (scan-file! norm)))
    found))

;; Collect watch paths for a module's cached `ModuleDependencies` entry:
;; `gerbil.pkg` (present or absent), statically included files, macro-read
;; `files`, and every non-stdlib imported module's source (`.ss`) or `.ssi`
;; on the active search paths.
(def (collect-module-deps-watch-paths (srcfile         : :string)
                                      (srcdir          : :string)
                                      (libdir          : :string)
                                      (pkg-prefix      :? :string)
                                      (search-paths    : List)
                                      (imports         : List)
                                      (files           : List)
                                      (tc              : CasToolchain)
                                      (pure?           : :boolean := #f)
                                      (static-includes :? List := #f))
  => List
  (let* ((seen        (make-hash-table))
         (acc         '())
         (norm-srcdir (with-catch (lambda (_) srcdir) (lambda () (path-normalize srcdir))))
         (norm-libdir (with-catch (lambda (_) libdir) (lambda () (path-normalize libdir))))
         (pkg-file    (path-expand "gerbil.pkg" norm-srcdir))
         (pfx-slash   (and pkg-prefix (string-append pkg-prefix "/"))))
    (def (add! (p : :string))
      (let (np (with-catch (lambda (_) p) (lambda () (path-normalize p))))
        (unless (hash-key? seen np)
          (hash-put! seen np #t)
          (set! acc (cons np acc)))))
    ;; Watch every gerbil.pkg along srcfile's directory chain up to srcdir.
    (add! pkg-file)
    (let lp ((dir (path-strip-trailing-directory-separator
                   (path-directory (with-catch (lambda (_) srcfile)
                                     (lambda () (path-normalize srcfile)))))))
      (when (and (not (string-empty? dir)) (string-prefix? norm-srcdir dir))
        (add! (path-expand "gerbil.pkg" dir))
        (unless (string=? dir (path-strip-trailing-directory-separator norm-srcdir))
          (let (parent (path-strip-trailing-directory-separator (path-directory dir)))
            (unless (string=? parent dir)
              (lp parent))))))
    (for-each add! (or static-includes (collect-static-include-paths srcfile)))
    (for-each (lambda (f) (when (string? f) (add! f))) files)
    (unless pure?
      (for-each
        (lambda (id)
          (when (symbol? id)
            (let (rel (symbol->string id))
              (unless (string-prefix? "gerbil/" rel)
                ;; 1. In-project source under srcdir (matching package prefix or bare rel);
                ;; always watch `src-cand` (even when absent) so adding a local override
                ;; shadows any lower-precedence library and invalidates cached deps.
                (let* ((sub-rel (if (and pfx-slash (string-prefix? pfx-slash rel))
                                  (substring rel (string-length pfx-slash) (string-length rel))
                                  rel))
                       (src-cand (path-expand (string-append sub-rel ".ss") norm-srcdir)))
                  (add! src-cand)
                  (unless (file-exists? src-cand)
                    ;; 2. Search-path precedence chain: watch absent higher-precedence
                    ;; candidates up through the winning `.ssi` (including installed `:std/*`,
                    ;; which can be rebuilt in-place without changing `gerbil/core.ssi`).
                    (let lp ((rs (cons norm-libdir search-paths)))
                      (when (pair? rs)
                        (let* ((r (: (car rs) :string))
                               (ssi (path-expand (string-append rel ".ssi") r)))
                          (add! ssi)
                          (unless (file-exists? ssi)
                            (lp (cdr rs))))))))))))
        imports))
    (list-sort string<? acc)))

(def (module-deps-context-key (store        : CasStore)
                              (tc           : CasToolchain)
                              (srcdir       :? :string)
                              (libdir       :? :string)
                              (pkg-prefix   :? :string)
                              (search-paths : List))
  => :string
  (let* ((norm (lambda (p)
                 (and (string? p)
                      (with-catch (lambda (_) p) (lambda () (path-normalize p))))))
         (tc-epoch (cas-toolchain-epoch (cas-store-root store) tc.abi-key)))
    (cas-sha256-hex-string
     (call-with-output-string
      (lambda (p)
        (write (list 'gerbil-mod-deps-ctx
                     tc.abi-key
                     tc-epoch
                     (norm srcdir)
                     (norm libdir)
                     pkg-prefix
                     (map norm search-paths))
               p))))))

(def (cas-make-module-deps-lookup (srcfile      : :string)
                                  (srcdir       :? :string := #f)
                                  (libdir       :? :string := #f)
                                  (pkg-prefix   :? :string := #f)
                                  (search-paths : List := '()))
  (with-catch (lambda (_) #f)
    (lambda ()
      (let ((store (open-cas-store))
            (tc    (cas-current-toolchain)))
        (using (tc :- CasToolchain)
          (let (ctx-key (module-deps-context-key store tc srcdir libdir pkg-prefix search-paths))
            (cas-module-deps-lookup store srcfile ctx-key)))))))

(def (cas-make-module-deps-store! (srcfile         : :string)
                                  (srcdir          : :string)
                                  (libdir          : :string)
                                  (pkg-prefix      :? :string)
                                  (search-paths    : List)
                                  (mod-id          : :symbol)
                                  (imports         : List)
                                  (files           : List)
                                  (pure?           : :boolean := #f)
                                  (static-includes :? List := #f))
  => :void
  (with-catch void
    (lambda ()
      (let ((store (open-cas-store))
            (tc    (cas-current-toolchain)))
        (using (tc :- CasToolchain)
          (let ((ctx-key (module-deps-context-key store tc srcdir libdir pkg-prefix search-paths))
                (watched (collect-module-deps-watch-paths
                          srcfile srcdir libdir pkg-prefix search-paths imports files tc pure? static-includes)))
            (cas-module-deps-store! store srcfile ctx-key mod-id imports files watched))))))
  (void))

(def (cas-with-build-lease (thunk : :procedure))
  (let (store (open-cas-store))
    (cas-with-lease store
      (lambda (_lease)
        (cas-with-projection-session
          (lambda ()
            (unwind-protect
              (thunk)
              (with-catch void (lambda () (cas-stat-cache-flush! store))))))))))

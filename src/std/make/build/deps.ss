;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Build Session State, Module Identity, Dependency Timestamp Caches,
;;; Pre-Dep Import Hints, and Exact SCC Cycle Pruning (`:std/make/build/deps`).

(import :gerbil/compiler
        :gerbil/expander
        :std/sync/completion
        :std/sync/semaphore
        :std/string/path
        :std/algorithm/graph
        :std/algorithm/scc
        :std/make/build/settings
        :std/make/build/stage0-pool
        :std/make/build/fastpath)
(export
  BuildState BuildState? make-build-state
  BuildState-settings
  BuildState-libdir
  BuildState-fp-db
  BuildState-pkg-bundle-dir
  BuildState-pkg-bundle-path
  BuildState-lib-load-path
  BuildState-completions
  BuildState-pre-cached
  BuildState-stale-ids
  BuildState-workq
  BuildState-cp-weights BuildState-cp-weights-set!
  BuildState-build-worker-count
  BuildState-pipeline-parallel?
  BuildState-frontend-worker-count
  BuildState-stage0-worker-count
  BuildState-stage0-busy-mx
  BuildState-stage0-busy-count BuildState-stage0-busy-count-set!
  BuildState-source-id-mx
  BuildState-source-identities
  BuildState-dep-ts-mx
  BuildState-dep-timestamps
  BuildState-static-dep-timestamps
  BuildState-exe-skip-mx
  BuildState-exe-skip-gxc-ids
  BuildState-completed-mx
  BuildState-late-reload-mx
  BuildState-completed-ids
  BuildState-active-id-set BuildState-active-id-set-set!
  BuildState-active-pre-deps
  BuildState-active-ssi-paths
  BuildState-active-src-paths
  BuildState-libdir-first? BuildState-libdir-first?-set!
  BuildState-stage0-pool BuildState-stage0-pool-set!
  BuildState-stage0-cas-hook BuildState-stage0-cas-hook-set!
  BuildState-bundle-cas-hook BuildState-bundle-cas-hook-set!
  BuildState-pkg-snap-hook BuildState-pkg-snap-hook-set!
  BuildState-pkg-snap-baseline BuildState-pkg-snap-baseline-set!
  BuildState-pkg-snap-meta BuildState-pkg-snap-meta-set!
  BuildState-stage0-active-ids-list BuildState-stage0-active-ids-list-set!
  BuildState-stage0-non-exe-ids BuildState-stage0-non-exe-ids-set!
  BuildState-stage0-worker-load-path BuildState-stage0-worker-load-path-set!
  BuildState-stage0-abs-srcdir
  BuildState-expand-sem
  BuildState-bundle-stale? BuildState-bundle-stale?-set!
  BuildState-rebuilt-any? BuildState-rebuilt-any?-set!
  BuildState-rebuilt-bundle-any? BuildState-rebuilt-bundle-any?-set!
  BuildState-bundle-linked-in-dag? BuildState-bundle-linked-in-dag?-set!
  BuildState-built-count BuildState-built-count-set!
  bs-module-id
  bs-build?
  bs-custom-prelude-id?
  bs-build-dependent?
  bs-invalidate-dependency-timestamp!
  bs-dependency-timestamp
  bs-static-dependency-timestamp
  bs-try-dependency-timestamp
  bs-try-static-dependency-timestamp
  bs-lang-reader-dep-ids
  exe-transitive-runtime-deps
  bs-exe-direct-dep-ids
  bs-abort-build!
  bs-mark-completed!
  bs-snapshot-completed-ids
  spec-ssi-path
  spec-active-import-hints
  prune-active-pre-deps-cycles!
  bs-stage0-extra-dep-files
  bs-bounded-import-module)

(defstruct BuildState
  (settings
   libdir
   fp-db
   pkg-bundle-dir
   pkg-bundle-path
   lib-load-path
   completions
   pre-cached
   stale-ids
   workq
   cp-weights
   build-worker-count
   pipeline-parallel?
   frontend-worker-count
   stage0-worker-count
   stage0-busy-mx
   stage0-busy-count
   source-id-mx
   source-identities
   dep-ts-mx
   dep-timestamps
   static-dep-timestamps
   exe-skip-mx
   exe-skip-gxc-ids
   completed-mx
   late-reload-mx
   completed-ids
   active-id-set
   active-pre-deps
   active-ssi-paths
   active-src-paths
   libdir-first?
   stage0-pool
   stage0-cas-hook
   bundle-cas-hook
   stage0-active-ids-list
   stage0-non-exe-ids
   stage0-worker-load-path
   stage0-abs-srcdir
   expand-sem
   bundle-stale?
   rebuilt-any?
   rebuilt-bundle-any?
   bundle-linked-in-dag?
   built-count
   pkg-snap-hook
   pkg-snap-baseline
   pkg-snap-meta)
  final: #t)

(def (make-build-state settings libdir fp-db pkg-bundle-dir)
  (let* ((build-worker-count (max 1 (settings-parallelize settings)))
         (pipeline-parallel? (> build-worker-count 1))
         ;; Model 65 (`inv_TotalConcurrencyConserved`, `inv_PipelineNativeNotStarvedByFrontend`):
         ;; Cap in-process Scheme frontend workers & Gambit VPs to `ceil(N / 4)` within P-cores so
         ;; `>= 75%` of cores remain immediately available to native `gsc`+`cc` stages.
         (frontend-worker-count
          (if pipeline-parallel?
            (max 1 (min (make-host-perf-cores)
                        (quotient (fx+ build-worker-count 3) 4)))
            1))
         ;; Model 67 v3 (`inv_Stage0YieldsToNativeQueue`): Process-isolated Stage-0 workers
         ;; expand elastically up to `min(P-cores, cap)` when native queue is idle and
         ;; yield back to `frontend-worker-count` whenever native jobs are queued.
         (stage0-worker-count
          (if pipeline-parallel?
            (max 1 (min (make-host-perf-cores) build-worker-count))
            1))
         (lib-load-path
          (cons (settings-libdir settings)
                (filter (lambda (p) (not (equal? p (settings-srcdir settings))))
                        (load-path))))
         (pkg-bundle-path
          (and pkg-bundle-dir (path-expand "libgerbil-bundle.o1" pkg-bundle-dir))))
    (ensure-smp-build-runtime! frontend-worker-count)
    (BuildState
     settings
     libdir
     fp-db
     pkg-bundle-dir
     pkg-bundle-path
     lib-load-path
     (make-hash-table-eq)          ; completions
     (make-hash-table-eq)          ; pre-cached
     (make-hash-table-eq)          ; stale-ids
     (make-priority-workq)         ; workq
     (make-hash-table-eq)          ; cp-weights
     build-worker-count
     pipeline-parallel?
     frontend-worker-count
     stage0-worker-count
     (make-mutex 'std/make/stage0-busy)
     0                             ; stage0-busy-count
     (make-mutex 'make/source-id)
     (make-hash-table)             ; source-identities
     (make-mutex 'make/dep-ts)
     (make-hash-table-eq)          ; dep-timestamps
     (make-hash-table-eq)          ; static-dep-timestamps
     (make-mutex 'make/exe-skip)
     (make-hash-table-eq)          ; exe-skip-gxc-ids
     (make-mutex 'make/completed)
     (make-mutex 'make/late-reload)
     (make-hash-table-eq)          ; completed-ids
     #f                            ; active-id-set
     (make-hash-table-eq)          ; active-pre-deps
     (make-hash-table-eq)          ; active-ssi-paths
     (make-hash-table-eq)          ; active-src-paths
     #f                            ; libdir-first?
     #f                            ; stage0-pool
     #f                            ; stage0-cas-hook
     #f                            ; bundle-cas-hook
     []                            ; stage0-active-ids-list
     []                            ; stage0-non-exe-ids
     []                            ; stage0-worker-load-path
     (path-expand (settings-srcdir settings))
     (make-semaphore frontend-worker-count 'std/make/expand)
     #f                            ; bundle-stale?
     #f                            ; rebuilt-any?
     #f                            ; rebuilt-bundle-any?
     #f                            ; bundle-linked-in-dag?
     0                             ; built-count
     #f                            ; pkg-snap-hook
     #f                            ; pkg-snap-baseline
     #f)))                         ; pkg-snap-meta

(def (bs-module-id (bs :- BuildState) spec)
  (let* ((settings (BuildState-settings bs))
         (file (spec-file spec settings))
         (ext (path-extension file))
         (mx (BuildState-source-id-mx bs))
         (tbl (BuildState-source-identities bs)))
    (case ext
      ((".ss" ".ssi")
       (or (with-lock mx (lambda () (hash-get tbl file)))
           (let (id (core-read-module-id file))
             (with-lock mx
               (lambda ()
                 (or (hash-get tbl file)
                     (begin (hash-put! tbl file id) id)))))))
      (else
       (string->symbol file)))))

(def (bs-build? (bs :- BuildState) spec)
  (let ((settings (BuildState-settings bs)))
    (or (settings-force settings)
        (not (spec-outputs-complete?
              spec settings (BuildState-pkg-bundle-dir bs)
              (lambda () (set! (BuildState-bundle-stale? bs) #t))))
        (let ((inputs (spec-inputs spec settings))
              (outputs (spec-outputs spec settings))
              (fresh-outputs (spec-freshness-outputs spec settings)))
          (or (ormap (lambda (f) (not (and f (file-exists? f)))) outputs)
              (ormap
               (lambda (input)
                 (ormap (cut file-newer? input <>) fresh-outputs))
               inputs))))))

(def (bs-custom-prelude-id? (bs :- BuildState) pid)
  (and pid
       (or (hash-get (BuildState-completions bs) (module-strip-nesting pid))
           (not (string-prefix? "gerbil/" (symbol->string pid))))))

(def (bs-build-dependent? (bs :- BuildState) spec mod)
  (def fresh-outputs (spec-freshness-outputs spec (BuildState-settings bs)))
  (def (newer? in)
    (cond
     ((or (module-context? in) (prelude-context? in))
      (let* ((id (expander-context-id in))
             (ts (and id (with-catch false (lambda () (bs-dependency-timestamp bs id))))))
        (and id
             ;; Imports from this file are not external build dependencies.
             (not (eq? (module-strip-nesting id) (expander-context-id mod)))
             (if ts
               (ormap (lambda (output) (> ts (file-timestamp output))) fresh-outputs)
               #t))))
     ((module-import? in)   (newer? (module-import-source in)))
     ((module-export? in)   (newer? (module-export-context in)))
     ((import-set? in)      (newer? (import-set-source in)))
     (error "unexpected import" in)))
  (or (let (pre (core-context-prelude mod))
        (and pre
             (bs-custom-prelude-id? bs (expander-context-id pre))
             (newer? pre)))
      (ormap newer? (module-context-import mod))))

(def (bs-invalidate-dependency-timestamp! (bs :- BuildState) mod-id)
  (let ((mx (BuildState-dep-ts-mx bs))
        (dt (BuildState-dep-timestamps bs))
        (st (BuildState-static-dep-timestamps bs)))
    (with-lock mx
      (lambda ()
        (hash-remove! dt mod-id)
        (for-each
          (lambda (k)
            (when (eq? (module-strip-nesting k) mod-id)
              (hash-remove! dt k)))
          (hash-keys dt))
        (hash-remove! st mod-id)
        (for-each
          (lambda (k)
            (when (eq? (module-strip-nesting k) mod-id)
              (hash-remove! st k)))
          (hash-keys st))))))

(def (bs-dependency-timestamp (bs :- BuildState) id)
  (let* ((mx (BuildState-dep-ts-mx bs))
         (dt (BuildState-dep-timestamps bs))
         (cached (with-lock mx (lambda () (hash-get dt id)))))
    (if cached
      (if (eq? cached 'missing)
        (error "cannot find library module" id)
        cached)
      ;; Pure functional load-path resolution: zero mutation of global load-path.
      (let (ts (with-catch
                (lambda (exn)
                  (with-lock mx (lambda () (hash-put! dt id 'missing)))
                  (raise exn))
                (lambda ()
                  (library-timestamp/load-path id (BuildState-lib-load-path bs)))))
        (with-lock mx (lambda () (hash-put! dt id ts)))
        ts))))

(def (bs-static-dependency-timestamp (bs :- BuildState) id)
  (let* ((mx (BuildState-dep-ts-mx bs))
         (st (BuildState-static-dep-timestamps bs))
         (cached (with-lock mx (lambda () (hash-get st id)))))
    (if cached
      (if (eq? cached 'missing)
        (error "cannot find library module" id)
        cached)
      (let (ts (with-catch
                (lambda (exn)
                  (with-lock mx (lambda () (hash-put! st id 'missing)))
                  (raise exn))
                (lambda ()
                  (static-library-timestamp/load-path id (BuildState-lib-load-path bs)))))
        (with-lock mx (lambda () (hash-put! st id ts)))
        ts))))

(def (bs-try-dependency-timestamp (bs :- BuildState) dep-id)
  (let* ((mx (BuildState-dep-ts-mx bs))
         (dt (BuildState-dep-timestamps bs))
         (cached (with-lock mx (lambda () (hash-get dt dep-id)))))
    (if cached
      (and (not (eq? cached 'missing)) cached)
      (let (ts (with-catch false
                 (lambda () (library-timestamp/load-path dep-id (BuildState-lib-load-path bs)))))
        (with-lock mx (lambda () (hash-put! dt dep-id (or ts 'missing))))
        ts))))

(def (bs-try-static-dependency-timestamp (bs :- BuildState) dep-id)
  (let* ((mx (BuildState-dep-ts-mx bs))
         (st (BuildState-static-dep-timestamps bs))
         (cached (with-lock mx (lambda () (hash-get st dep-id)))))
    (if cached
      (and (not (eq? cached 'missing)) cached)
      (let (ts (with-catch false
                 (lambda () (static-library-timestamp/load-path dep-id (BuildState-lib-load-path bs)))))
        (with-lock mx (lambda () (hash-put! st dep-id (or ts 'missing))))
        ts))))

;; Resolve a `#lang :<reader-mod>` module plus its in-buildspec `.ssi` imports (Model 31).
(def (bs-lang-reader-dep-ids (bs :- BuildState) lang-reader-id)
  (let ((completions (BuildState-completions bs))
        (r-ssi (with-catch false
                 (lambda ()
                   (core-resolve-library-module-path/load-path
                    (library-symbol lang-reader-id) (BuildState-lib-load-path bs))))))
    (and r-ssi
         (string-suffix? ".ssi" r-ssi)
         (let (r-deps (fastpath-read-ssi-deps r-ssi))
           (and r-deps
                (let* ((r-pre (car r-deps))
                       (r-imps (filter (lambda (d)
                                         (hash-get completions (module-strip-nesting d)))
                                       (cdr r-deps))))
                  (cons lang-reader-id
                        (if (and r-pre (hash-get completions (module-strip-nesting r-pre)))
                          (cons r-pre r-imps)
                          r-imps))))))))

;; Canonical transitive runtime module dependencies for an `exe:` target (Rule 4d & Model 62).
(def (exe-transitive-runtime-deps mod self-id)
  (let ((seen (make-hash-table-eq))
        (ids []))
    (for-each
      (lambda (dep-ctx)
        (alet (dep-id (expander-context-id dep-ctx))
          (unless (or (eq? (module-strip-nesting dep-id) self-id)
                      (hash-get seen dep-id))
            (hash-put! seen dep-id #t)
            (set! ids (cons dep-id ids)))))
      (gxc#find-runtime-module-deps mod))
    ids))

(def (bs-exe-direct-dep-ids (bs :- BuildState) mod self-id)
  (let ((seen (make-hash-table-eq))
        (ids []))
    (def (add! in)
      (cond
       ((or (module-context? in) (prelude-context? in))
        (alet (dep-id (expander-context-id in))
          (unless (or (eq? (module-strip-nesting dep-id) self-id)
                      (hash-get seen dep-id))
            (hash-put! seen dep-id #t)
            (set! ids (cons dep-id ids)))))
       ((module-import? in) (add! (module-import-source in)))
       ((module-export? in) (add! (module-export-context in)))
       ((import-set? in)    (add! (import-set-source in)))))
    (alet (pre (core-context-prelude mod))
      (when (bs-custom-prelude-id? bs (expander-context-id pre))
        (add! pre)))
    (for-each add! (module-context-import mod))
    ids))

;; Abort helper (Model 29 `inv_NurseryCleanAbort`).
(def (bs-abort-build! (bs :- BuildState) err)
  (with-catch void (lambda () (workq-close! (BuildState-workq bs))))
  (hash-for-each
    (lambda (_ c) (completion-try-error! c err))
    (BuildState-completions bs)))

(def (bs-mark-completed! (bs :- BuildState) mod-id)
  (with-lock (BuildState-completed-mx bs)
    (lambda () (hash-put! (BuildState-completed-ids bs) mod-id #t))))

(def (bs-snapshot-completed-ids (bs :- BuildState))
  (with-lock (BuildState-completed-mx bs)
    (lambda () (hash-copy (BuildState-completed-ids bs)))))

(def (spec-ssi-path spec settings)
  (cond
   ((string? spec) (library-path spec ".ssi" settings))
   ((and (pair? spec) (eq? (car spec) gxc:) (pair? (cdr spec)) (string? (cadr spec)))
    (library-path (cadr spec) ".ssi" settings))
   (else #f)))

;; Lightweight top-level `(import ...)`, `(export (import: ...))`, relative string,
;; and effective module prelude scan via native `core-read-module` (`inv_LibdirFirstResolutionSound`).
(def (spec-active-import-hints file self-id active-tbl path->id)
  (let ((seen (make-hash-table-eq))
        (dir (path-directory file)))
    (def (add-if-active! dep-id)
      (when dep-id
        (let ((top (module-strip-nesting dep-id)))
          (when (and (not (eq? top self-id))
                     (hash-get active-tbl top))
            (hash-put! seen top #t)))))
    (def (add-rel-path! rel-str)
      (let ((resolved
             (or (with-catch false
                   (lambda () (core-resolve-module-path rel-str file)))
                 (let* ((cand (if (string-suffix? ".ss" rel-str)
                                rel-str
                                (string-append rel-str ".ss")))
                        (p (path-expand cand dir)))
                   (and (file-exists? p) p)))))
        (when (and resolved (file-exists? resolved))
          (add-if-active! (hash-get path->id (path-normalize resolved))))))
    (def (hint! datum)
      (cond
       ((symbol? datum)
        (let ((s (symbol->string datum)))
          (cond
           ((and (fx> (string-length s) 1) (eqv? (string-ref s 0) #\:))
            (add-if-active! (string->symbol (substring s 1 (string-length s)))))
           ((or (string-prefix? "./" s) (string-prefix? "../" s))
            (add-rel-path! s)))))
       ((string? datum) (add-rel-path! datum))
       ((pair? datum) (for-each hint! datum))))
    (def (export-hint! datum)
      (when (pair? datum)
        (if (eq? (car datum) import:)
          (for-each hint! (cdr datum))
          (for-each export-hint! datum))))
    (def (form! syntax)
      (when (stx-pair? syntax)
        (case (stx-e (stx-car syntax))
          ((import) (for-each hint! (syntax->datum (stx-cdr syntax))))
          ((export) (for-each export-hint! (syntax->datum (stx-cdr syntax))))
          ((begin) (for-each form! (syntax->list (stx-cdr syntax))))
          ((module) (for-each form! (syntax->list (stx-cdr (stx-cdr syntax)))))
          ((cond-expand)
           (for-each
             (lambda (branch)
               (when (stx-pair? branch)
                 (for-each form! (syntax->list (stx-cdr branch)))))
             (syntax->list (stx-cdr syntax)))))))
    (when (and (equal? (path-extension file) ".ss")
               (file-exists? file)
               (not (call-with-input-file file
                      (lambda (p) (eqv? (peek-char p) #\#)))))
      (let-values (((pre _id _ns body) (core-read-module file)))
        (when pre
          (hint! (if (AST? pre) (syntax->datum pre) pre)))
        (for-each form! (syntax->list body))))
    (hash-keys seen)))

;; Model 67 v5 (`inv_PreWaitGraphAcyclic`) + Model 74 (`compact-graph-scc`):
;; Break intra-SCC cycle edges via exact iterative Tarjan SCC condensation while
;; preserving 100% of cross-SCC dependencies.
(def (prune-active-pre-deps-cycles! deps-tbl)
  (let ((keys (hash-keys deps-tbl)))
    (when (pair? keys)
      (let* ((g (make-compact-graph keys (lambda (k) (hash-ref deps-tbl k '()))))
             (scc (compact-graph-scc g)))
        (unless (scc-partition-acyclic? scc)
          (let ((broken (scc-break-cycle-edges scc))
                (n (compact-graph-node-count g)))
            (let lp ((u 0))
              (when (fx< u n)
                (hash-put! deps-tbl (compact-graph-key g u) (vector-ref broken u))
                (lp (fx1+ u))))))))))

(def (bs-stage0-extra-dep-files (bs :- BuildState) spec srcpath)
  (let ((settings (BuildState-settings bs))
        (files [])
        (ids [])
        (norm-srcdir (path-expand "" (path-normalize (BuildState-stage0-abs-srcdir bs)))))
    ;; Collect any `gerbil.pkg` from srcpath's directory up to srcdir
    (let pkg-lp ((dir (path-expand "" (path-normalize (path-directory srcpath)))))
      (let ((gp (path-expand "gerbil.pkg" dir)))
        (when (file-exists? gp)
          (set! files (cons gp files))))
      (when (and (string-prefix? norm-srcdir dir)
                 (fx> (string-length dir) (string-length norm-srcdir)))
        (let ((parent (path-expand "" (path-normalize (path-directory (path-strip-trailing-directory-separator dir))))))
          (unless (equal? parent dir)
            (pkg-lp parent)))))
    ;; Collect explicit `extra-inputs` from buildspec
    (for-each
      (lambda (inp)
        (when (and (string? inp) (file-exists? inp))
          (set! files (cons inp files))))
      (spec-inputs spec settings))
    ;; Collect `#lang` reader module `.ssi` / `.ssxi.ss` / `~N.scm` if present
    (when (and (equal? (path-extension srcpath) ".ss") (file-exists? srcpath))
      (let ((lang-info (call-with-input-file srcpath port-read-lang-module)))
        (when (pair? lang-info)
          (let ((rids (or (bs-lang-reader-dep-ids bs (cdr lang-info)) [(cdr lang-info)])))
            (for-each
              (lambda (rid)
                (let ((top (module-strip-nesting rid)))
                  (set! ids (cons top ids))
                  (let ((rssi (with-catch false
                                (lambda ()
                                  (core-resolve-library-module-path/load-path
                                   (library-symbol rid) (BuildState-lib-load-path bs))))))
                    (when (and rssi (file-exists? rssi))
                      (set! files (cons rssi files))
                      (when (string-suffix? ".ssi" rssi)
                        (let* ((base (path-strip-extension rssi))
                               (ssxi (string-append base ".ssxi.ss")))
                          (when (file-exists? ssxi) (set! files (cons ssxi files)))
                          (let ((ph0 (string-append base "~0.scm")))
                            (when (file-exists? ph0) (set! files (cons ph0 files))))
                          (let lp ((k 1))
                            (let ((ph (string-append base "~" (number->string k) ".scm")))
                              (when (file-exists? ph)
                                (set! files (cons ph files))
                                (lp (fx1+ k)))))))))))
              rids)))))
    (values ids files)))

;; Model 58/65 (`inv_ExpandSemBoundedAndDeadlockFree`).
(def (bs-bounded-import-module (bs :- BuildState) file reload? eval?)
  (let ((sem (BuildState-expand-sem bs)))
    (semaphore-acquire! sem)
    (unwind-protect
      (import-module file reload? eval?)
      (semaphore-release! sem))))

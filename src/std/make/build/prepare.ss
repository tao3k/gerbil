;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Build Session Preparation (`:std/make/build/prepare`): resolves package
;;; bundle directories, validates buildspecs, prescans local staleness and
;;; invalidates stale expander caches, computes active build order, configures
;;; Stage-0 worker pools and CAS hooks, and computes critical-path LPT weights.

(import :gerbil/expander
        :std/sync/completion
        :std/sync/nursery
        :std/string/path
        :std/iter
        :std/make/build/settings
        :std/make/build/stage0-pool
        :std/make/build/fastpath
        :std/make/build/bundle
        :std/make/build/targets
        :std/make/build/deps)
(export resolve-pkg-bundle-dir
        validate-unique-buildspec!
        prepare-build-directories!
        bs-owned-manifest-path
        bs-read-owned-entries
        bs-prune-module-outputs!
        bs-prune-orphaned-entries!
        bs-save-owned-entries!
        bs-prune-orphaned-outputs!
        bs-save-owned-manifest!
        bs-prescan-and-init!
        bs-order-active-specs
        bs-populate-stage0-active-graph!
        bs-activate-stage0-and-cas!
        bs-prepare-execution-schedule!
        bs-try-pkg-snapshot-hit!
        bs-publish-pkg-snapshot!)

;; Resolve the shared package bundle directory for C builds outside
;; GERBIL_BUILD_PREFIX and outside the system `(gerbil-home)/lib`.
(def (resolve-pkg-bundle-dir settings libdir)
  (and (eq? (settings-target settings) 'C)
       (not (getenv "GERBIL_BUILD_PREFIX" #f))
       (let ((norm-lib (with-catch (lambda (_) #f)
                         (lambda () (path-expand "" (path-normalize (path-expand libdir))))))
             (home-lib (with-catch (lambda (_) #f)
                         (lambda () (path-expand "" (path-normalize (path-expand "lib" (gerbil-home))))))))
         (and norm-lib (not (equal? norm-lib home-lib)) norm-lib))))

;; Detect and report duplicate source files in a normalized buildspec up front.
(def (validate-unique-buildspec! buildspec settings)
  (let (file-counts (make-hash-table))
    (for (spec buildspec)
      (let (f (spec-file spec settings))
        (hash-put! file-counts f (+ 1 (hash-ref file-counts f 0)))))
    (let (dups (filter-map (lambda (kv) (and (> (cdr kv) 1) (car kv)))
                           (hash->list file-counts)))
      (unless (null? dups)
        (error "Duplicate files in buildspec" dups)))))

;; Create standard build output directories (`bindir`, `libdir`, `libdir/static`).
(def (prepare-build-directories! settings)
  (create-directory* (settings-bindir settings))
  (create-directory* (settings-libdir settings))
  (create-directory* (path-expand "static" (settings-libdir settings))))

;; Per-package ownership ledger (`<gerbil-path>/cache/owned/owned-<hash>.sexp`)
;; keyed by `(norm-srcdir, prefix, norm-libdir)` for automatic structural orphan
;; pruning when source modules are deleted, renamed, or moved, without placing
;; extra dotfiles into `libdir`.
(def (bs-owned-manifest-path srcdir prefix libdir)
  (let* ((norm-src (with-catch (lambda (_) srcdir)
                     (lambda () (path-normalize (path-expand srcdir)))))
         (norm-lib (with-catch (lambda (_) libdir)
                     (lambda () (path-normalize (path-expand libdir)))))
         (key-hash (number->string (equal?-hash (list norm-src (or prefix "") norm-lib)) 16))
         (gp (gerbil-path))
         (dir (if (and (string? gp) (fx> (string-length gp) 0))
                (path-expand "cache/owned" gp)
                libdir)))
    (path-expand (string-append "owned-" key-hash ".sexp") dir)))

(def (bs-spec-module-rel-and-src spec settings)
  (let ((modf
         (match spec
           ((? string? m) m)
           ([gxc: m . _] m)
           ([gsc: m . _] m)
           ([ssi: m . _] m)
           ([(or exe: static-exe: optimized-exe: optimized-static-exe:) m . _] m)
           (else #f))))
    (and modf
         (let* ((rel (prefix/ (settings-prefix settings) modf))
                (src (with-catch (lambda (_) #f)
                       (lambda () (path-normalize (path-expand (spec-file spec settings)))))))
           (and src (cons rel src))))))

(def (bs-read-owned-entries path)
  (if (and (string? path) (file-exists? path))
    (with-catch
     (lambda (_) '())
     (lambda ()
       (let ((data (call-with-input-file path read)))
         (if (and (pair? data)
                  (eq? (car data) 'gerbil-pkg-owned-v1)
                  (pair? (cdr data))
                  (list? (cadr data)))
           (cadr data)
           '()))))
    '()))

(def (bs-unlink-matching-prefix! dir base suffixes tilde-prefix?)
  (when (and (string? dir) (file-exists? dir) (eq? (file-type dir) 'directory))
    (let ((tilde (string-append base "~")))
      (for-each
        (lambda (name)
          (when (or (and tilde-prefix? (string-prefix? tilde name))
                    (ormap (lambda (sfx) (string=? name (string-append base sfx))) suffixes))
            (let ((full (path-expand name dir)))
              (with-catch void (lambda () (when (file-exists? full) (delete-file-or-directory full #t)))))))
        (with-catch (lambda (_) '())
          (lambda () (directory-files [path: dir ignore-hidden: 'dot-and-dot-dot])))))))

;; Delete all compiled & staged artifacts for an orphaned module `mod-rel` under `libdir`.
(def (bs-prune-module-outputs! libdir mod-rel)
  (let* ((lib-target (path-expand mod-rel libdir))
         (lib-dir (path-directory lib-target))
         (base (path-strip-directory lib-target))
         (stage-dir (path-expand ".bundle-obj" libdir))
         (stage-target (path-expand mod-rel stage-dir))
         (stage-parent (path-directory stage-target))
         (static-dir (path-expand "static" libdir))
         (flat (string-join (string-split mod-rel #\/) "__")))
    (bs-unlink-matching-prefix! lib-dir base '(".ssi" ".ssib" ".ssxi.ss" ".ssxi.ssb" ".scm") #t)
    (bs-unlink-matching-prefix! stage-parent base '(".c" ".o" ".d" ".opt-sig" ".ldd") #t)
    (bs-unlink-matching-prefix! static-dir flat '(".scm" ".c" ".o") #t)))

;; Shared entry-level orphan pruning & ownership persistence for both `:std/make`
;; and `:std/make/compiler-graph`. Returns `#t` if any orphaned module was pruned.
(def (bs-prune-orphaned-entries! srcdir prefix libdir current-pairs)
  (let* ((ledger-path (bs-owned-manifest-path srcdir prefix libdir))
         (prev-entries (bs-read-owned-entries ledger-path)))
    (if (null? prev-entries)
      #f
      (let ((cur-rels (make-hash-table))
            (pruned? #f))
        (for-each
          (lambda (p)
            (when (and (pair? p) (string? (car p)))
              (hash-put! cur-rels (car p) #t)))
          current-pairs)
        (for-each
          (lambda (entry)
            (when (and (pair? entry) (string? (car entry)) (string? (cdr entry)))
              (let ((rel (car entry))
                    (src (cdr entry)))
                (when (and (not (hash-get cur-rels rel))
                           (not (file-exists? src)))
                  (bs-prune-module-outputs! libdir rel)
                  (set! pruned? #t)))))
          prev-entries)
        (when pruned?
          (for-each
            (lambda (p)
              (with-catch void (lambda () (when (file-exists? p) (delete-file p)))))
            (list (path-expand ".pkg-baseline.sexp" libdir)
                  (path-expand ".bundle-obj/.bundle-base.sexp" libdir))))
        pruned?))))

(def (bs-save-owned-entries! srcdir prefix libdir current-pairs)
  (let* ((ledger-path (bs-owned-manifest-path srcdir prefix libdir))
         (merged (make-hash-table)))
    (for-each
      (lambda (entry)
        (when (and (pair? entry) (string? (car entry)) (string? (cdr entry))
                   (file-exists? (cdr entry)))
          (hash-put! merged (car entry) (cdr entry))))
      (bs-read-owned-entries ledger-path))
    (for-each
      (lambda (p)
        (when (and (pair? p) (string? (car p)) (string? (cdr p)))
          (hash-put! merged (car p) (cdr p))))
      current-pairs)
    (let* ((entries (list-sort (lambda (a b) (string<? (car a) (car b)))
                               (hash->list merged)))
           (tmp (string-append ledger-path ".tmp." (number->string (##os-getpid)))))
      (with-catch void
        (lambda ()
          (create-directory* (path-directory ledger-path))
          (unwind-protect
            (begin
              (call-with-output-file [path: tmp create: 'maybe truncate: #t]
                (lambda (p)
                  (write (list 'gerbil-pkg-owned-v1 entries) p)
                  (newline p)))
              (rename-file tmp ledger-path #t))
            (when (file-exists? tmp)
              (with-catch void (lambda () (delete-file tmp))))))))))

;; Prune any previously-built module whose source file no longer exists on disk
;; (deleted, renamed, or moved) before planning/building, ensuring stale `.ssi`
;; and `.bundle-obj/*.o` artifacts never survive structural refactors while
;; preserving live sibling targets in multi-target build scripts.
(def (bs-prune-orphaned-outputs! bs buildspec)
  (let* ((settings (BuildState-settings bs))
         (libdir (BuildState-libdir bs))
         (cur-pairs (filter-map (lambda (sp) (bs-spec-module-rel-and-src sp settings)) buildspec)))
    (when (bs-prune-orphaned-entries! (settings-srcdir settings) (settings-prefix settings) libdir cur-pairs)
      (set! (BuildState-bundle-stale? bs) #t))))

;; Atomically persist merged live `(mod-rel . abs-src-path)` ownership ledger.
(def (bs-save-owned-manifest! bs buildspec)
  (let* ((settings (BuildState-settings bs))
         (libdir (BuildState-libdir bs))
         (cur-pairs (filter-map (lambda (sp) (bs-spec-module-rel-and-src sp settings)) buildspec)))
    (bs-save-owned-entries! (settings-srcdir settings) (settings-prefix settings) libdir cur-pairs)))

;; Pre-populate module IDs, check local staleness concurrently across SMP VPs,
;; initialize the per-module completion table, and invalidate any same-process
;; cached stale expander modules. Returns `(values pre-info local-dirty-count)`.
(def (bs-prescan-and-init! bs buildspec spec-count)
  (let* ((settings (BuildState-settings bs))
         (completions (BuildState-completions bs))
         (build-worker-count (BuildState-build-worker-count bs))
         (pre-info
          (if (and (> build-worker-count 1) (> spec-count 16))
            (parallel-map
              (lambda (spec)
                (vector spec (bs-module-id bs spec) (bs-build? bs spec)))
              buildspec
              workers: (min build-worker-count spec-count))
            (map
              (lambda (spec)
                (vector spec (bs-module-id bs spec) (bs-build? bs spec)))
              buildspec)))
         (local-dirty-count
          (foldl (lambda (info acc) (if (vector-ref info 2) (fx1+ acc) acc))
                 0 pre-info)))
    (for-each
      (lambda (info)
        (let* ((spec (vector-ref info 0))
               (id (vector-ref info 1))
               (file (spec-file spec settings))
               (ext (path-extension file)))
          (hash-put! completions id (make-completion `(build ,id)))
          (when (and (member ext '(".ss" ".ssi"))
                     (core-module-cached? file))
            (let (inputs (spec-inputs spec settings))
              (if (or (settings-force settings)
                      (core-module-source-stale? file inputs))
                (begin
                  (core-invalidate-module! file)
                  (hash-put! (BuildState-stale-ids bs) id #t))
                (hash-put! (BuildState-pre-cached bs) id #t))))))
      pre-info)
    (values pre-info local-dirty-count)))

;; Determine the ordered list of `(spec . known-clean?)` pairs to execute.
;; Reuses selective planner output when available; otherwise performs single-pass
;; parallel `dependency-build-order+hints` for large/forced builds so Stage-0
;; active import hints never duplicate full-source `core-read-module` parsing.
(def (bs-order-active-specs bs buildspec active-specs local-dirty-count)
  (let ((settings (BuildState-settings bs))
        (build-worker-count (BuildState-build-worker-count bs)))
    (if active-specs
      (values active-specs #f)
      (if (or (settings-force settings) (> local-dirty-count 16))
        (let-values (((ord htbl)
                      (dependency-build-order+hints
                       buildspec
                       (lambda (sp) (bs-module-id bs sp))
                       (cut spec-file <> settings)
                       build-worker-count)))
          (values (map (lambda (s) (cons s #f)) ord) htbl))
        (values (map (lambda (s) (cons s #f)) buildspec) #f)))))

;; Populate Stage-0 active module graph metadata (`active-src-paths`,
;; `active-ssi-paths`, `active-pre-deps`, `stage0-active-ids-list`,
;; `stage0-non-exe-ids`, `stage0-worker-load-path`).
(def (bs-populate-stage0-active-graph! bs ordered-pairs pre-scanned-hints orig-load-path)
  (let ((settings (BuildState-settings bs))
        (libdir (BuildState-libdir bs))
        (build-worker-count (BuildState-build-worker-count bs))
        (act-tbl (or (BuildState-active-id-set bs) (make-hash-table-eq)))
        (p2id (make-hash-table))
        (non-exe [])
        (active-src-paths (BuildState-active-src-paths bs))
        (active-ssi-paths (BuildState-active-ssi-paths bs))
        (active-pre-deps (BuildState-active-pre-deps bs)))
    (for-each
      (lambda (pair)
        (let* ((sp (car pair))
               (id (bs-module-id bs sp))
               (f  (spec-file sp settings)))
          (unless (BuildState-active-id-set bs)
            (hash-put! act-tbl id #t))
          (unless (exe-spec? sp)
            (set! non-exe (cons id non-exe)))
          (when (file-exists? f)
            (hash-put! p2id (path-normalize f) id)
            (hash-put! active-src-paths id f))
          (alet (ssi (spec-ssi-path sp settings))
            (hash-put! active-ssi-paths id ssi))))
      ordered-pairs)
    (unless (BuildState-active-id-set bs)
      (set! (BuildState-active-id-set bs) act-tbl)
      ;; Reuse single-pass parallel `dependency-build-order+hints` when available
      ;; (zero duplicate full-source `core-read-module` parse!), else scan active
      ;; import hints in parallel across SMP workers.
      (if pre-scanned-hints
        (for-each
          (lambda (pair)
            (let* ((id (bs-module-id bs (car pair)))
                   (raw (hash-ref pre-scanned-hints id [])))
              (hash-put! active-pre-deps id
                         (filter (lambda (d)
                                   (and (not (eq? d id))
                                        (hash-get act-tbl d)))
                                 raw))))
          ordered-pairs)
        (let* ((scan-one
                (lambda (pair)
                  (let* ((sp (car pair))
                         (id (bs-module-id bs sp))
                         (f  (spec-file sp settings)))
                    (cons id (spec-active-import-hints f id act-tbl p2id)))))
               (hint-pairs
                (if (and (> build-worker-count 1) (> (length ordered-pairs) 8))
                  (parallel-map scan-one ordered-pairs
                                workers: (min build-worker-count (length ordered-pairs)))
                  (map scan-one ordered-pairs))))
          (for-each
            (lambda (hp)
              (hash-put! active-pre-deps (car hp) (cdr hp)))
            hint-pairs))))
    (set! (BuildState-stage0-active-ids-list bs) (hash-keys act-tbl))
    (set! (BuildState-stage0-non-exe-ids bs) non-exe)
    (let ((s0-src (BuildState-stage0-abs-srcdir bs)))
      (set! (BuildState-stage0-worker-load-path bs)
        (cons (path-expand libdir)
              (cons s0-src
                    (filter (lambda (p)
                              (and (not (equal? p libdir))
                                   (not (equal? p (path-expand libdir)))
                                   (not (equal? p (settings-srcdir settings)))
                                   (not (equal? p s0-src))))
                            orig-load-path)))))))

;; Decide whether to activate the process-isolated Stage-0 worker pool and
;; cross-stage CAS hooks, populate Stage-0 graph metadata, and spawn the pool.
;; Returns `(values use-stage0-pool? dyn-cas-hook)`.
(def (bs-activate-stage0-and-cas! bs ordered-pairs pre-scanned-hints orig-load-path
                                  (local-dirty-count #f))
  (let* ((settings (BuildState-settings bs))
         (pkg-bundle-dir (BuildState-pkg-bundle-dir bs))
         (raw-dirty-eligible
          (foldl (lambda (pair acc)
                   (if (and (not (cdr pair))
                            (stage0-pool-spec-eligible? (car pair)))
                     (fx1+ acc)
                     acc))
                 0 ordered-pairs))
         (dirty-eligible-count
          (if (fixnum? local-dirty-count)
            (fxmin raw-dirty-eligible
                   (fx+ local-dirty-count (hash-length (BuildState-stale-ids bs))))
            raw-dirty-eligible))
         (use-stage0-pool?
          (and (BuildState-pipeline-parallel? bs)
               (eq? (settings-target settings) 'C)
               (not (getenv "GERBIL_BUILD_PREFIX" #f))
               (not (settings-full-program-optimization settings))
               (file-exists? (gerbil-gxi))
               (fx>= dirty-eligible-count +stage0-pool-min-dirty+)))
         (use-dyn-stage-cas?
          (and (settings-cas settings)
               pkg-bundle-dir
               (eq? (settings-target settings) 'C)
               (not (getenv "GERBIL_BUILD_PREFIX" #f))
               (fx> dirty-eligible-count 0)
               (make-default-cas-dir (settings-cas-dir settings))))
         (dyn-cas-hook
          (and use-dyn-stage-cas?
               (make-ensure-exe-obj-cache! settings))))
    (bundle-cas-reset-stats!)
    (when use-dyn-stage-cas?
      (set! (BuildState-bundle-cas-hook bs)
        (make-ensure-bundle-link-cache! settings)))
    (when use-stage0-pool?
      (stage0-reset-stats!)
      (bs-populate-stage0-active-graph! bs ordered-pairs pre-scanned-hints orig-load-path)
      (let ((prewarm-ids
             (stage0-external-prewarm-ids pre-scanned-hints (BuildState-active-id-set bs))))
        (set! (BuildState-stage0-pool bs)
          (make-stage0-worker-pool (BuildState-stage0-worker-count bs)
                                   (BuildState-stage0-abs-srcdir bs)
                                   (path-expand (BuildState-libdir bs))
                                   (BuildState-stage0-worker-load-path bs)
                                   prewarm-ids)))
      (when use-dyn-stage-cas?
        (set! (BuildState-stage0-cas-hook bs)
          (make-ensure-stage0-cache! settings))))
    (values use-stage0-pool? dyn-cas-hook)))

;; Finalize active execution schedule before launching nurseries: prune any
;; residual pre-dep cycles, prioritize `libdir` in `load-path` when Stage-0 or
;; selective builds are active, ensure `active-src-paths` coverage, and compute
;; condensation critical-path LPT scheduling weights.
(def (bs-prepare-execution-schedule! bs ordered-pairs active-specs spec-count
                                     use-stage0-pool? orig-load-path)
  (let ((settings (BuildState-settings bs))
        (libdir (BuildState-libdir bs))
        (active-src-paths (BuildState-active-src-paths bs)))
    (when (or use-stage0-pool?
              (and active-specs (fx< (length active-specs) spec-count)))
      (prune-active-pre-deps-cycles! (BuildState-active-pre-deps bs))
      (set! (BuildState-libdir-first? bs) #t)
      (set-load-path! (cons libdir (filter (lambda (p) (not (equal? p libdir))) orig-load-path))))
    (for-each
      (lambda (pair)
        (let ((id (bs-module-id bs (car pair))))
          (unless (hash-get active-src-paths id)
            (let ((f (spec-file (car pair) settings)))
              (when (file-exists? f)
                (hash-put! active-src-paths id f))))))
      ordered-pairs)
    (set! (BuildState-cp-weights bs)
      (compute-critical-path-weights
        (map (lambda (pair) (bs-module-id bs (car pair))) ordered-pairs)
        active-src-paths
        (BuildState-active-pre-deps bs)))))

;;;----------------------------------------------------------------------------
;;; Whole-Package Coalesced Merkle Snapshot CAS Integration

(def (bs-spec-snapshot-eligible? spec)
  (or (string? spec)
      (and (pair? spec)
           (memq (car spec) '(gxc: exe: optimized-exe:)))))

(def (bs-pkg-snapshot-eligible? (bs :- BuildState) buildspec spec-count)
  (let ((settings (BuildState-settings bs)))
    (and (settings-cas settings)
         (BuildState-pkg-bundle-dir bs)
         (not (settings-force settings))
         (eq? (settings-target settings) 'C)
         (not (getenv "GERBIL_BUILD_PREFIX" #f))
         (not (settings-full-program-optimization settings))
         (fx> spec-count 0)
         (make-default-cas-dir (settings-cas-dir settings))
         (andmap bs-spec-snapshot-eligible? buildspec))))

(def (bs-extract-spec-ld-opts buildspec)
  (let ((acc '()))
    (for-each
      (lambda (spec)
        (when (pair? spec)
          (let lp ((xs (cdr spec)))
            (cond
             ((null? xs) (void))
             ((and (string? (car xs))
                   (equal? (car xs) "-ld-options")
                   (pair? (cdr xs))
                   (string? (cadr xs)))
              (for-each (lambda (tok)
                          (when (fx> (string-length tok) 0)
                            (set! acc (cons tok acc))))
                        (string-split (cadr xs) #\space))
              (lp (cddr xs)))
             (else (lp (cdr xs)))))))
      buildspec)
    (reverse acc)))

(def (bs-canonical-pkg-snapshot-sig (bs :- BuildState) buildspec)
  (let ((settings (BuildState-settings bs)))
    (list 'pkg-snap-spec-v2
          (settings-prefix settings)
          (settings-optimize settings)
          (settings-debug settings)
          (settings-build-release settings)
          (settings-build-optimized settings)
          (settings-fast-runtime settings)
          (enable-shared?)
          buildspec)))

(def (bs-pkg-snapshot-recipe-id (bs :- BuildState) canonical-spec-sig)
  (let* ((settings (BuildState-settings bs))
         (srcdir (path-normalize (path-expand (settings-srcdir settings))))
         (h (equal?-hash (list srcdir canonical-spec-sig))))
    (string-append "pkg-" (number->string (abs h) 16))))

;; Probe Whole-Package Coalesced Merkle Snapshot CAS before running any per-module
;; dependency graph scan, Stage-0 pool, nursery, or bundle link.
;; Captures the pre-build `libdir`/`bindir` baseline so even on a miss, `bs-publish-pkg-snapshot!`
;; diffs cleanly against pre-existing shared-`libdir` packages.
(def (bs-try-pkg-snapshot-hit! (bs :- BuildState) buildspec spec-count local-dirty-count)
  (and (fx= local-dirty-count spec-count)
       (bs-pkg-snapshot-eligible? bs buildspec spec-count)
       (let* ((settings (BuildState-settings bs))
              (snap-hook (make-ensure-pkg-snapshot-cache! settings)))
         (and snap-hook
              (let* ((libdir (BuildState-libdir bs))
                     (bindir (settings-bindir settings))
                     (baseline ((vector-ref snap-hook 0) libdir bindir))
                     (canon-sig (bs-canonical-pkg-snapshot-sig bs buildspec))
                     (recipe-id (bs-pkg-snapshot-recipe-id bs canon-sig))
                     (src-paths (map (lambda (sp) (spec-file sp settings)) buildspec))
                     (ld-opts (bs-extract-spec-ld-opts buildspec)))
                (set! (BuildState-pkg-snap-hook bs) snap-hook)
                (set! (BuildState-pkg-snap-baseline bs) baseline)
                (set! (BuildState-pkg-snap-meta bs)
                  (vector recipe-id canon-sig src-paths ld-opts))
                (let ((hit ((vector-ref snap-hook 1)
                            recipe-id canon-sig src-paths ld-opts libdir bindir baseline)))
                  (if (and (vector? hit) (fx>= (vector-length hit) 3) (vector-ref hit 0))
                    (begin
                      (fastpath-seed-includes/db! (BuildState-fp-db bs) (vector-ref hit 1))
                      (fastpath-seed-ssi/db! (BuildState-fp-db bs) libdir (vector-ref hit 2))
                      #t)
                    #f)))))))

;; Collect all transitive external `GERBIL_LOADPATH` dependency files outside
;; `libdir` and `(gerbil-home)/lib`, plus all Scheme `(include ...)` files,
;; `gerbil.pkg`, `extra-inputs`, and `#lang` reader files, then publish ONE
;; Whole-Package Coalesced Snapshot Manifest into CAS.
(def (bs-publish-pkg-snapshot! (bs :- BuildState) buildspec)
  (let ((snap-hook (BuildState-pkg-snap-hook bs))
        (baseline (BuildState-pkg-snap-baseline bs))
        (meta (BuildState-pkg-snap-meta bs)))
    (when (and snap-hook baseline meta)
      (let* ((settings (BuildState-settings bs))
             (libdir (BuildState-libdir bs))
             (bindir (settings-bindir settings))
             (fp-db (BuildState-fp-db bs))
             (norm-lib (path-expand "" (path-normalize (path-expand libdir))))
             (home-lib (with-catch (lambda (_) "")
                         (lambda ()
                           (path-expand "" (path-normalize (path-expand "lib" (gerbil-home)))))))
             (load-p (BuildState-lib-load-path bs))
             (inc-paths '())
             (inc-alist '())
             (ssi-alist '())
             (ext-paths '())
             (visited-ids (make-hash-table-eq))
             (bfs-queue '())
             (pkg-ids (make-hash-table-eq)))
        (for-each
          (lambda (sp)
            (hash-put! pkg-ids (bs-module-id bs sp) #t))
          buildspec)
        ;; 1. Collect includes, extra-dep-files (gerbil.pkg, extra-inputs, #lang),
        ;;    and direct `.ssi` import IDs for every spec in `buildspec`.
        (for-each
          (lambda (sp)
            (let ((srcf (spec-file sp settings)))
              (when (and (string? srcf) (file-exists? srcf))
                (when (equal? (path-extension srcf) ".ss")
                  (let-values (((incs lrid) (fastpath-collect-source-includes/db fp-db srcf)))
                    (when (list? incs)
                      (set! inc-alist (cons (cons srcf (cons incs lrid)) inc-alist))
                      (for-each (lambda (ip) (set! inc-paths (cons ip inc-paths))) incs))))
                (let-values (((extra-ids extra-files) (bs-stage0-extra-dep-files bs sp srcf)))
                  (for-each
                    (lambda (ef)
                      (let ((nef (path-normalize (path-expand ef))))
                        (unless (or (string-prefix? norm-lib nef)
                                    (and (fx> (string-length home-lib) 0)
                                         (string-prefix? home-lib nef)))
                          (set! ext-paths (cons nef ext-paths)))))
                    extra-files)
                  (for-each
                    (lambda (eid)
                      (unless (or (hash-get pkg-ids eid) (hash-get visited-ids eid))
                        (hash-put! visited-ids eid #t)
                        (set! bfs-queue (cons eid bfs-queue))))
                    extra-ids))
                (alet (ssi (spec-ssi-path sp settings))
                  (let ((deps (fastpath-read-ssi-deps/db fp-db ssi)))
                    (when (pair? deps)
                      (let ((nssi (path-normalize (path-expand ssi))))
                        (when (string-prefix? norm-lib nssi)
                          (set! ssi-alist
                            (cons (cons (substring nssi (string-length norm-lib) (string-length nssi)) deps)
                                  ssi-alist))))
                      (for-each
                        (lambda (did)
                          (when (and (symbol? did)
                                     (not (hash-get pkg-ids did))
                                     (not (hash-get visited-ids did)))
                            (hash-put! visited-ids did #t)
                            (set! bfs-queue (cons did bfs-queue))))
                        (cons (car deps) (cdr deps)))))))))
          buildspec)
        ;; 2. Transitive BFS over external `GERBIL_LOADPATH` modules (outside `libdir`
        ;;    and outside `(gerbil-home)/lib`) so runtime body edits in upstream
        ;;    workspace packages always invalidate downstream snapshots!
        (let bfs ((q bfs-queue))
          (unless (null? q)
            (let* ((did (car q))
                   (rest (cdr q))
                   (rssi (with-catch (lambda (_) #f)
                           (lambda ()
                             (core-resolve-library-module-path/load-path
                              (library-symbol did) load-p)))))
              (if (and rssi (file-exists? rssi))
                (let ((nrssi (path-normalize (path-expand rssi))))
                  (if (or (string-prefix? norm-lib nrssi)
                          (and (fx> (string-length home-lib) 0)
                               (string-prefix? home-lib nrssi)))
                    (bfs rest)
                    (begin
                      (set! ext-paths (cons nrssi ext-paths))
                      (when (string-suffix? ".ssi" nrssi)
                        (let* ((base (path-strip-extension nrssi))
                               (ssxi (string-append base ".ssxi.ss"))
                               (ph0 (string-append base "~0.scm")))
                          (when (file-exists? ssxi) (set! ext-paths (cons ssxi ext-paths)))
                          (when (file-exists? ph0) (set! ext-paths (cons ph0 ext-paths)))
                          (let plp ((k 1))
                            (let ((ph (string-append base "~" (number->string k) ".scm")))
                              (when (file-exists? ph)
                                (set! ext-paths (cons ph ext-paths))
                                (plp (fx1+ k)))))
                          (let* ((st-rel (string-append "static/"
                                                        (string-join (string-split (symbol->string did) #\/) "__")
                                                        ".scm")))
                            (let lp-st ((dirs load-p))
                              (when (pair? dirs)
                                (let ((cand (path-expand st-rel (car dirs))))
                                  (if (file-exists? cand)
                                    (let ((nst (path-normalize (path-expand cand))))
                                      (unless (or (string-prefix? norm-lib nst)
                                                  (and (fx> (string-length home-lib) 0)
                                                       (string-prefix? home-lib nst)))
                                        (set! ext-paths (cons nst ext-paths))))
                                    (lp-st (cdr dirs)))))))
                          (let ((sub-deps (fastpath-read-ssi-deps/db fp-db nrssi)))
                            (when (pair? sub-deps)
                              (for-each
                                (lambda (sd)
                                  (when (and (symbol? sd)
                                             (not (hash-get pkg-ids sd))
                                             (not (hash-get visited-ids sd)))
                                    (hash-put! visited-ids sd #t)
                                    (set! rest (cons sd rest))))
                                (cons (car sub-deps) (cdr sub-deps)))))))
                      (bfs rest))))
                (bfs rest)))))
        ;; 3. Publish single Whole-Package Coalesced Snapshot Manifest + recipe
        ((vector-ref snap-hook 2)
         (vector-ref meta 0)
         (vector-ref meta 1)
         (vector-ref meta 2)
         inc-paths
         inc-alist
         ssi-alist
         ext-paths
         (vector-ref meta 3)
         libdir
         bindir
         baseline)))))

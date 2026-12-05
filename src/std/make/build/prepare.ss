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
        bs-prescan-and-init!
        bs-order-active-specs
        bs-populate-stage0-active-graph!
        bs-activate-stage0-and-cas!
        bs-prepare-execution-schedule!)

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
(def (bs-activate-stage0-and-cas! bs ordered-pairs pre-scanned-hints orig-load-path)
  (let* ((settings (BuildState-settings bs))
         (pkg-bundle-dir (BuildState-pkg-bundle-dir bs))
         (dirty-eligible-count
          (foldl (lambda (pair acc)
                   (if (and (not (cdr pair))
                            (stage0-pool-spec-eligible? (car pair)))
                     (fx1+ acc)
                     acc))
                 0 ordered-pairs))
         (use-stage0-pool?
          (and (BuildState-pipeline-parallel? bs)
               (eq? (settings-target settings) 'C)
               (not (getenv "GERBIL_BUILD_PREFIX" #f))
               (not (settings-full-program-optimization settings))
               (file-exists? (gerbil-gxi))
               (fx>= dirty-eligible-count +stage0-pool-min-dirty+)))
         (use-dyn-stage-cas?
          (and pkg-bundle-dir
               (eq? (settings-target settings) 'C)
               (not (getenv "GERBIL_BUILD_PREFIX" #f))
               (fx>= dirty-eligible-count +stage0-pool-min-dirty+)
               (let ((gp (gerbil-path)))
                 (and (string? gp)
                      (fx> (string-length gp) 0)))))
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
      (set! (BuildState-stage0-pool bs)
        (make-stage0-worker-pool (BuildState-stage0-worker-count bs)))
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

;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Selective Dirty-Cone Planner, `.ssi`/Include Fastpath Inspection, and
;;; Package-Level WitnessTree NO-OP Snapshot (`:std/make/build/plan`,
;;;).

(import :std/sync/completion
        :std/sync/nursery
        :std/string/path
        :std/make/build/settings
        :std/make/build/fastpath
        :std/make/build/deps)
(export
  bs-spec-fastpath-inspect
  bs-spec-fastpath-fresh?
  bs-plan-selective-build)

;; Single source of truth for full fast-path freshness verification.
(def (bs-spec-fastpath-inspect (bs :- BuildState) spec id wait-completions? (known-clean? #f))
  (let* ((settings (BuildState-settings bs))
         (fp-db (BuildState-fp-db bs))
         (stale-ids (BuildState-stale-ids bs))
         (pre-cached (BuildState-pre-cached bs))
         (completions (BuildState-completions bs))
         (file (spec-file spec settings))
         (ext (path-extension file))
         (fast-ssi (and (not (hash-get stale-ids id))
                        (not (hash-get pre-cached id))
                        (equal? ext ".ss")
                        (or (string? spec)
                            (and (pair? spec) (eq? (car spec) gxc:)))
                        (let (modf (if (string? spec) spec (cadr spec)))
                          (library-path modf ".ssi" settings)))))
    (if (and fast-ssi
             (file-exists? fast-ssi)
             (or known-clean? (not wait-completions?) (not (bs-build? bs spec))))
      (let-values (((includes lang-reader-id) (fastpath-collect-source-includes/db fp-db file)))
        (let* ((ssi-deps (and includes (fastpath-read-ssi-deps/db fp-db fast-ssi)))
               (reader-ids (and ssi-deps
                                (if lang-reader-id
                                  (bs-lang-reader-dep-ids bs lang-reader-id)
                                  []))))
          (if (and includes ssi-deps reader-ids)
            (let ((prelude-id (car ssi-deps))
                  (dep-ids (cdr ssi-deps))
                  (fresh-outputs (spec-freshness-outputs spec settings)))
              (if (ormap (lambda (inc)
                           (ormap (cut file-newer? inc <>) fresh-outputs))
                         includes)
                (values #f #t [] includes)
                (begin
                  (when wait-completions?
                    (let ()
                      (def (wait-id! dep-id)
                        (let (dep-top (module-strip-nesting dep-id))
                          (unless (eq? dep-top id)
                            (alet (completion (hash-get completions dep-top))
                              (completion-wait! completion)))))
                      (when prelude-id (wait-id! prelude-id))
                      (for-each wait-id! reader-ids)
                      (for-each wait-id! dep-ids)))
                  (let* ((check-ids (append reader-ids dep-ids))
                         (check-ids
                          (if (and prelude-id (bs-custom-prelude-id? bs prelude-id))
                            (cons prelude-id check-ids)
                            check-ids))
                         (any-newer?
                          (ormap
                           (lambda (dep-id)
                             (let (dep-top (module-strip-nesting dep-id))
                               (and (not (eq? dep-top id))
                                    (let (ts (bs-try-dependency-timestamp bs dep-id))
                                      (if ts
                                        (ormap (lambda (output)
                                                 (> ts (file-timestamp output)))
                                               fresh-outputs)
                                        #t)))))
                           check-ids)))
                    (values (not any-newer?) #f check-ids includes)))))
            (values #f #f [] []))))
;; stat-validated `exe:` fastpath checking static includes, direct
      ;; `.ssi`/`.ssxi.ss`, AND all transitive runtime `static/*.scm` timestamps.
      (if (and (exe-spec? spec)
               (not (hash-get stale-ids id))
               (not (hash-get pre-cached id))
               (not (settings-force settings))
               (equal? ext ".ss")
               (or known-clean? (not wait-completions?) (not (bs-build? bs spec))))
        (let* ((fresh-outputs (spec-freshness-outputs spec settings))
               (exe-bin (and (pair? fresh-outputs) (car fresh-outputs)))
               (exe-deps (and exe-bin (file-exists? exe-bin)
                              (fastpath-get-exe-deps/db fp-db file exe-bin))))
          (if (not exe-deps)
            (values #f #f [] [])
            (let-values (((includes lang-reader-id) (fastpath-collect-source-includes/db fp-db file)))
              (if (not (and includes (not lang-reader-id)))
                (values #f #f [] [])
                (if (ormap (cut file-newer? <> exe-bin) includes)
                  (values #f #t [] includes)
                  (let* ((direct-ids (car exe-deps))
                         (rdep-ids (cdr exe-deps))
                         (all-ids (append direct-ids rdep-ids))
                         (bin-ts (file-timestamp exe-bin)))
                    (when wait-completions?
                      (for-each
                        (lambda (dep-id)
                          (let ((dep-top (module-strip-nesting dep-id)))
                            (unless (eq? dep-top id)
                              (alet (completion (hash-get completions dep-top))
                                (completion-wait! completion)))))
                        all-ids))
                    (let ((any-newer?
                           (or (ormap
                                 (lambda (dep-id)
                                   (let ((dep-top (module-strip-nesting dep-id)))
                                     (and (not (eq? dep-top id))
                                          (let ((ts (bs-try-dependency-timestamp bs dep-id)))
                                            (or (not ts) (> ts bin-ts))))))
                                 direct-ids)
                               (ormap
                                 (lambda (dep-id)
                                   (let ((dep-top (module-strip-nesting dep-id)))
                                     (and (not (eq? dep-top id))
                                          (let ((ts (bs-try-static-dependency-timestamp bs dep-id)))
                                            (or (not ts) (> ts bin-ts))))))
                                 rdep-ids))))
                      (values (not any-newer?) #f all-ids includes))))))))
        (values #f #f [] [])))))

(def (bs-spec-fastpath-fresh? (bs :- BuildState) spec id wait-completions? (known-clean? #f))
  (let-values (((fresh? inc-newer? _deps _incs)
                (bs-spec-fastpath-inspect bs spec id wait-completions? known-clean?)))
    (values fresh? inc-newer?)))

;; Unified stat-validated fastpath inspection:
;;   - Checks O(1) package-level WitnessTree root on 0-edit builds first;
;;   - Falls back to parallel per-spec `.ssi`/include inspection + reverse BFS dirty-cone;
;;   - Persists settled WitnessTree snapshot into `.make-fastpath.db` on verified clean runs.
;; Returns `(values active-specs zero-thread-clean?)`.
(def (bs-plan-selective-build (bs :- BuildState) pre-info spec-count local-dirty-count)
  (let* ((settings (BuildState-settings bs))
         (fp-db (BuildState-fp-db bs))
         (completions (BuildState-completions bs))
         (pkg-bundle-dir (BuildState-pkg-bundle-dir bs))
         (pkg-bundle-path (BuildState-pkg-bundle-path bs))
         (build-worker-count (BuildState-build-worker-count bs))
         (try-dep-ts (lambda (d) (bs-try-dependency-timestamp bs d)))
         (try-static-ts (lambda (d) (bs-try-static-dependency-timestamp bs d)))
         (can-selective?
          (and (not (settings-force settings))
               (fx<= local-dirty-count 32)
               (fxzero? (hash-length (BuildState-stale-ids bs)))
               (fxzero? (hash-length (BuildState-pre-cached bs)))))
         (pkg-wit-key
          (and can-selective?
               (fxzero? local-dirty-count)
               (list (path-expand (settings-srcdir settings))
                     (path-expand (settings-libdir settings))
                     (path-expand (settings-bindir settings))
                     (settings-prefix settings)
                     (settings-target settings)
                     (settings-optimize settings)
                     (settings-debug settings)
                     (settings-fast-runtime settings)
                     (map (lambda (info) (vector-ref info 1)) pre-info))))
;; (`inv_WitnessTreePkgNoopSoundAndExactDirtyCone`):
         ;; O(1) package-level WitnessTree root check on 0-edit clean builds.
         (pkg-wit-hit?
          (and pkg-wit-key
               (or (not pkg-bundle-dir)
                   (settings-fast-runtime settings)
                   (file-exists? pkg-bundle-path))
               (let ((saved (hash-get (make-fastpath-db-disk-wit fp-db) pkg-wit-key)))
                 (and saved
                      (let ((cur-root (fastpath-eval-pkg-witness-root
                                       (vector-ref saved 1)
                                       (vector-ref saved 2)
                                       try-dep-ts
                                       try-static-ts
                                       (make-fastpath-db-now fp-db)
                                       build-worker-count)))
                        (and cur-root (equal? cur-root (vector-ref saved 0))))))))
         (inspected
          (and can-selective?
               (not pkg-wit-hit?)
               (let ((eval-one
                      (lambda (info)
                        (let ((spec   (vector-ref info 0))
                              (id     (vector-ref info 1))
                              (dirty? (vector-ref info 2)))
                          (if dirty?
                            (vector spec id #t #f [] [])
                            (let-values (((fresh? _inc deps incs)
                                          (bs-spec-fastpath-inspect bs spec id #f #t)))
                              (vector spec id #f fresh? deps incs)))))))
                 (if (and (> build-worker-count 1) (> spec-count 1))
                   (parallel-map eval-one pre-info workers: (min build-worker-count spec-count))
                   (map eval-one pre-info)))))
         (active-specs
          (cond
           (pkg-wit-hit?
            (for-each
              (lambda (info)
                (let ((id (vector-ref info 1)))
                  (bs-mark-completed! bs id)
                  (completion-try-post! (hash-ref completions id) 'done)))
              pre-info)
            '())
           ((not inspected) #f)
           (else
            (let ((rev-edges (make-hash-table-eq))
                  (active-ids (make-hash-table-eq))
                  (queue []))
              (for-each
                (lambda (row)
                  (let ((id     (vector-ref row 1))
                        (dirty? (vector-ref row 2))
                        (fresh? (vector-ref row 3))
                        (deps   (vector-ref row 4)))
                    (when (or dirty? (not fresh?))
                      (unless (hash-get active-ids id)
                        (hash-put! active-ids id #t)
                        (set! queue (cons id queue))))
                    (for-each
                      (lambda (dep-id)
                        (let ((dep-top (module-strip-nesting dep-id)))
                          (when (and (not (eq? dep-top id))
                                     (hash-get completions dep-top))
                            (hash-put! rev-edges dep-top
                                       (cons id (hash-ref rev-edges dep-top []))))))
                      deps)))
                inspected)
              ;; BFS propagate dirtiness along reverse in-buildspec edges
              (let bfs ((q queue))
                (unless (null? q)
                  (let ((cur (car q))
                        (rest (cdr q)))
                    (let inner ((consumers (hash-ref rev-edges cur [])) (nq rest))
                      (cond
                       ((null? consumers) (bfs nq))
                       ((hash-get active-ids (car consumers))
                        (inner (cdr consumers) nq))
                       (else
                        (hash-put! active-ids (car consumers) #t)
                        (inner (cdr consumers) (cons (car consumers) nq))))))))
              (set! (BuildState-active-id-set bs) active-ids)
              (let ((path->id (make-hash-table))
                    (active-src-paths (BuildState-active-src-paths bs))
                    (active-ssi-paths (BuildState-active-ssi-paths bs))
                    (active-pre-deps (BuildState-active-pre-deps bs)))
                (for-each
                  (lambda (row)
                    (let* ((spec (vector-ref row 0))
                           (id   (vector-ref row 1))
                           (f    (spec-file spec settings)))
                      (when (file-exists? f)
                        (hash-put! path->id (path-normalize f) id)
                        (hash-put! active-src-paths id f))
                      (alet (ssi (spec-ssi-path spec settings))
                        (hash-put! active-ssi-paths id ssi))))
                  inspected)
                (let lp ((rows inspected) (act []))
                  (if (null? rows)
                    (reverse act)
                    (let* ((row (car rows))
                           (spec (vector-ref row 0))
                           (id   (vector-ref row 1))
                           (dirty? (vector-ref row 2))
                           (deps (vector-ref row 4)))
                      (if (hash-get active-ids id)
                        (begin
                          (let* ((ssi (hash-get active-ssi-paths id))
                                 (prior-ssi-deps
                                  (if (and dirty? ssi (file-exists? ssi))
                                    (let ((sd (fastpath-read-ssi-deps/db fp-db ssi)))
                                      (if sd (cdr sd) []))
                                    []))
                                 (raw-pre
                                  (if (or dirty? (exe-spec? spec))
                                    (append (spec-active-import-hints (spec-file spec settings) id active-ids path->id)
                                            prior-ssi-deps)
                                    deps))
                                 (pre
                                  (filter (lambda (d)
                                            (let ((top (module-strip-nesting d)))
                                              (and (not (eq? top id))
                                                   (hash-get active-ids top))))
                                          raw-pre)))
                            (hash-put! active-pre-deps id (map module-strip-nesting pre)))
                          (lp (cdr rows) (cons (cons spec (not dirty?)) act)))
                        (begin
                          (bs-mark-completed! bs id)
                          (completion-try-post! (hash-ref completions id) 'done)
                          (lp (cdr rows) act)))))))))))
         (zero-thread-clean? (and active-specs (null? active-specs))))
    ;; Persist settled WitnessTree package snapshot on verified 0-edit clean runs.
    (when (and zero-thread-clean? pkg-wit-key (not pkg-wit-hit?) inspected
               (or (not pkg-bundle-dir) (file-exists? pkg-bundle-path)))
      (let ((ext-seen (make-hash-table))
            (ext-ids []))
        (def (record-ext! kind did)
          (let ((k (cons kind did)))
            (unless (hash-get ext-seen k)
              (hash-put! ext-seen k #t)
              (set! ext-ids (cons k ext-ids)))))
        (let ((leaf-lists
               (map (lambda (row)
                      (let* ((spec (vector-ref row 0))
                             (deps (vector-ref row 4))
                             (file (spec-file spec settings))
                             (inps (spec-inputs spec settings))
                             (outs (spec-freshness-outputs spec settings))
                             (incs (vector-ref row 5))
                             (exe? (exe-spec? spec)))
                        (for-each
                          (lambda (did)
                            (let ((top (module-strip-nesting did)))
                              (unless (hash-get completions top)
                                (record-ext! 'iface did)
                                (when exe? (record-ext! 'static did)))))
                          deps)
                        (filter (lambda (p) (and (string? p) (file-exists? p)))
                                (append (list file) inps incs outs
                                        (if (and pkg-bundle-dir (file-exists? pkg-bundle-path))
                                          (let ((dp (path-expand "libgerbil-bundle-delta.o1" pkg-bundle-dir)))
                                            (if (file-exists? dp)
                                              (list pkg-bundle-path dp)
                                              (list pkg-bundle-path)))
                                          [])))))
                    inspected)))
          (let ((root (fastpath-eval-pkg-witness-root
                       leaf-lists ext-ids
                       try-dep-ts try-static-ts
                       (make-fastpath-db-now fp-db)
                       build-worker-count)))
            (when root
              (with-lock (make-fastpath-db-mx fp-db)
                (lambda ()
                  (hash-put! (make-fastpath-db-new-wit fp-db)
                             pkg-wit-key
                             (vector root leaf-lists ext-ids))
                  (set! (make-fastpath-db-dirty? fp-db) #t))))))))
    (values active-specs zero-thread-clean?)))

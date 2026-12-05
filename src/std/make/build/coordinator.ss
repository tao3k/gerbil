;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Per-Spec Build Coordinator: Dependency Completion Waiting, Stage-0 Pool
;;; Handoff, Hidden-Macro Late-Dep Re-Expansion, and Transitive Exe Freshness
;;; (`:std/make/build/coordinator`, Model 50, 62, 63, 67).

(import :gerbil/expander
        :std/sync/channel
        :std/sync/completion
        :std/string/path
        :std/iter
        :std/make/build/settings
        :std/make/build/stage0-pool
        :std/make/build/fastpath
        :std/make/build/deps
        :std/make/build/plan)
(export
  bs-run-build-coordinator!)

(def (bs-wait-for-ctx (bs :- BuildState) ctx self)
  (alet* ((id (expander-context-id ctx)) ; :<root> prelude has no id
          ;; Nested modules are built with their enclosing file.
          (id (module-strip-nesting id)))
    (unless (eq? id self)
      (alet (completion (hash-get (BuildState-completions bs) id))
        (completion-wait! completion)))))

(def (bs-consider-import (bs :- BuildState) in self)
  (cond
   ((module-context? in)  (bs-wait-for-ctx bs in self))
   ((prelude-context? in) (bs-wait-for-ctx bs in self))
   ((module-import? in)   (bs-consider-import bs (module-import-source in) self))
   ((module-export? in)   (bs-consider-import bs (module-export-context in) self))
   ((import-set? in)      (bs-consider-import bs (import-set-source in) self))
   (else (error "unexpected import" in))))

(def (bs-run-build-coordinator! (bs :- BuildState) spec (known-clean? #f))
  (let* ((settings (BuildState-settings bs))
         (fp-db (BuildState-fp-db bs))
         (completions (BuildState-completions bs))
         (stale-ids (BuildState-stale-ids bs))
         (pre-cached (BuildState-pre-cached bs))
         (workq (BuildState-workq bs))
         (cp-weights (BuildState-cp-weights bs))
         (active-id-set (BuildState-active-id-set bs))
         (active-pre-deps (BuildState-active-pre-deps bs))
         (active-ssi-paths (BuildState-active-ssi-paths bs))
         (active-src-paths (BuildState-active-src-paths bs))
         (libdir-first? (BuildState-libdir-first? bs))
         (stage0-pool (BuildState-stage0-pool bs))
         (id (bs-module-id bs spec)))
    (with-catch
     (lambda (e)
       (bs-abort-build! bs e)
       (raise e))
     (lambda ()
       (let* ((file (spec-file spec settings))
              (ext (path-extension file))
              (stale? (hash-get stale-ids id)))
         (let-values (((fresh? include-newer?) (bs-spec-fastpath-fresh? bs spec id #t known-clean?)))
           (if fresh?
             ;; All inputs, includes, #lang reader, native outputs, and post-expansion
             ;; .ssi deps are fresh: skip full macro expansion and unblock dependents.
             (begin
               (bs-mark-completed! bs id)
               (completion-try-post! (hash-ref completions id) 'done))
             (begin
               ;; If this source uses `#lang :<reader>` built in the same buildspec,
               ;; wait for `<reader>` to finish compiling BEFORE `import-module` loads it.
               (when (equal? ext ".ss")
                 (let (lang-info (call-with-input-file file port-read-lang-module))
                   (when (pair? lang-info)
                     (let (rdr-top (module-strip-nesting (cdr lang-info)))
                       (unless (eq? rdr-top id)
                         (alet (completion (hash-get completions rdr-top))
                           (completion-wait! completion)))))))
               ;; Model 50 (`inv_LibdirFirstResolutionSound`): wait for all known
               ;; in-`active-ids` dependencies BEFORE calling `import-module`.
               (when libdir-first?
                 (for-each
                   (lambda (dep-top)
                     (unless (eq? dep-top id)
                       (alet (completion (hash-get completions dep-top))
                         (completion-wait! completion))))
                   (hash-ref active-pre-deps id [])))
               ;; Model 67 (`inv_CoordHeapBounded`): eligible `gxc:` modules execute
               ;; inside bounded-heap isolated `gxi` workers; `exe:` targets wait for
               ;; all non-exe modules first.
               (cond
                ((and stage0-pool (stage0-pool-spec-eligible? spec))
                 (let ((resp-ch (make-channel))
                       (waited (make-hash-table-eq)))
                   (let retry-loop ()
                     (when (workq-put! workq (hash-ref cp-weights id 0) (vector 'stage0 (cons spec resp-ch)))
                       (let ((res (channel-get resp-ch)))
                         (cond
                          ((or (eq? res 'done) (eof-object? res))
                           (void))
                          ((and (pair? res) (eq? (car res) 'need-deps))
                           (let* ((missing (cdr res))
                                  (new-deps (filter (lambda (d) (not (hash-get waited d))) missing)))
                             (when (null? new-deps)
                               (error "Cyclic hidden dependency in Stage-0 compilation" file missing))
                             (for-each
                               (lambda (d)
                                 (hash-put! waited d #t)
                                 (alet (completion (hash-get completions d))
                                   (completion-wait! completion)))
                               new-deps)
                             (retry-loop)))
                          (else (void))))))))
                (else
                 (when (and stage0-pool (exe-spec? spec))
                   (for-each
                     (lambda (dep-top)
                       (unless (eq? dep-top id)
                         (alet (completion (hash-get completions dep-top))
                           (completion-wait! completion))))
                     (BuildState-stage0-non-exe-ids bs)))
                 (let* ((pre-done (and libdir-first? (bs-snapshot-completed-ids bs)))
                        (mod (bs-bounded-import-module bs file #f #f))
                        (expanded-id (expander-context-id mod)))
                   (when (member ext '(".ss" ".ssi"))
                     (core-module-record-extra-inputs! file (spec-inputs spec settings)))
                   (when (with-lock (BuildState-source-id-mx bs)
                           (lambda () (hash-key? (BuildState-source-identities bs) file)))
                     (unless (eq? id expanded-id)
                       (error "module identity changed between header read and expansion" file)))
                   ;; Wait for custom preludes and all discovered imports in the same buildspec.
                   (let ((discovered-deps []))
                     (def (collect-and-wait! in)
                       (cond
                        ((or (module-context? in) (prelude-context? in))
                         (alet* ((dep-id (expander-context-id in))
                                 (dep-top (module-strip-nesting dep-id)))
                           (unless (eq? dep-top expanded-id)
                             (set! discovered-deps (cons dep-top discovered-deps))
                             (alet (completion (hash-get completions dep-top))
                               (completion-wait! completion)))))
                        ((module-import? in)   (collect-and-wait! (module-import-source in)))
                        ((module-export? in)   (collect-and-wait! (module-export-context in)))
                        ((import-set? in)      (collect-and-wait! (import-set-source in)))
                        (else (error "unexpected import" in))))
                     (alet (prelude (core-context-prelude mod))
                       (collect-and-wait! prelude))
                     (for (in (module-context-import mod))
                       (collect-and-wait! in))
                     ;; Model 50 (`inv_HiddenMacroImportReexpandSound`): reload late active
                     ;; syntax phases & re-expand ONCE now that every discovered dep finished!
                     (when (and libdir-first? active-id-set pre-done)
                       (let ((late-deps
                              (filter (lambda (d)
                                        (and (hash-get active-id-set d)
                                             (not (hash-get pre-done d))))
                                      discovered-deps)))
                         (unless (null? late-deps)
                           (with-lock (BuildState-late-reload-mx bs)
                             (lambda ()
                               (for-each
                                 (lambda (d)
                                   (alet (d-ssi (hash-get active-ssi-paths d))
                                     (when (core-module-cached? d-ssi)
                                       (core-invalidate-module! d-ssi))
                                     (let ((base (path-strip-extension d-ssi))
                                           (d-str (symbol->string d)))
                                       (let ph-lp ((k 1))
                                         (let ((ph-scm (string-append base "~" (number->string k) ".scm")))
                                           (when (file-exists? ph-scm)
                                             (let* ((ph-mod (string-append d-str "~" (number->string k)))
                                                    (res (reload-module! ph-mod)))
                                               (unless (and (string? res) (equal? (path-extension res) ".scm"))
                                                 (load ph-scm)))
                                             (ph-lp (fx1+ k)))))))
                                   (alet (d-src (hash-get active-src-paths d))
                                     (when (and (equal? (path-extension d-src) ".ss")
                                                (file-exists? d-src))
                                       (when (core-module-cached? d-src)
                                         (core-invalidate-module! d-src))
                                       (import-module d-src #f #t))))
                                 late-deps)))
                           (when (member ext '(".ss" ".ssi"))
                             (core-invalidate-module! file))
                           (set! mod (bs-bounded-import-module bs file #f #f))
                           (set! expanded-id (expander-context-id mod))
                           (alet (prelude (core-context-prelude mod))
                             (bs-consider-import bs prelude expanded-id))
                           (for (in (module-context-import mod))
                             (bs-consider-import bs in expanded-id))))))
                   ;; Model 62: transitive runtime dependency & skip-gxc? check for `exe:` targets.
                   (let* ((exe? (exe-spec? spec))
                          (exe-rdeps
                           (if exe?
                             (let ((rdeps (exe-transitive-runtime-deps mod expanded-id)))
                               (for-each
                                 (lambda (dep-id)
                                   (let ((dep-top (module-strip-nesting dep-id)))
                                     (unless (eq? dep-top expanded-id)
                                       (alet (completion (hash-get completions dep-top))
                                         (completion-wait! completion)))))
                                 rdeps)
                               rdeps)
                             []))
                          (fresh-outputs (and exe? (spec-freshness-outputs spec settings)))
                          (exe-bin (and exe? (pair? fresh-outputs) (car fresh-outputs)))
                          (exe-bin-ts (and exe-bin (file-exists? exe-bin) (file-timestamp exe-bin)))
                          (exe-inc-info
                           (if (and exe? exe-bin-ts (equal? ext ".ss"))
                             (let-values (((incs rdr) (fastpath-collect-source-includes/db fp-db file)))
                               (let* ((rdr-ids (and rdr (bs-lang-reader-dep-ids bs rdr)))
                                      (inc-newer?
                                       (or (and incs
                                                (ormap (cut file-newer? <> exe-bin) incs))
                                           (and rdr
                                                (or (not rdr-ids)
                                                    (ormap
                                                      (lambda (did)
                                                        (let ((ts (bs-try-dependency-timestamp bs did)))
                                                          (or (not ts) (> ts exe-bin-ts))))
                                                      rdr-ids)))))
                                      (known? (and incs (not rdr) #t)))
                                 (cons inc-newer? known?)))
                             (cons #f #f)))
                          (exe-inc-newer? (car exe-inc-info))
                          (exe-inc-known? (cdr exe-inc-info))
                          (needs-build? (or stale? include-newer? exe-inc-newer? (bs-build? bs spec)))
                          (direct-dep-changed? (and (not needs-build?) (bs-build-dependent? bs spec mod)))
                          (trans-iface-changed?
                           (and exe?
                                (not needs-build?)
                                (not direct-dep-changed?)
                                exe-bin-ts
                                (ormap
                                  (lambda (dep-id)
                                    (let ((ts (with-catch false
                                                (lambda () (bs-dependency-timestamp bs dep-id)))))
                                      (if ts (> ts exe-bin-ts) #t)))
                                  exe-rdeps)))
                          (trans-static-changed?
                           (and exe?
                                (not needs-build?)
                                (not direct-dep-changed?)
                                (not trans-iface-changed?)
                                exe-bin-ts
                                (ormap
                                  (lambda (dep-id)
                                    (let ((ts (with-catch false
                                                (lambda () (bs-static-dependency-timestamp bs dep-id)))))
                                      (if ts (> ts exe-bin-ts) #t)))
                                  exe-rdeps)))
                          (skip-gxc?
                           (and exe?
                                trans-static-changed?
                                (not needs-build?)
                                (not direct-dep-changed?)
                                (not trans-iface-changed?)
                                exe-inc-known?
                                (not (settings-force settings))
                                (not (settings-full-program-optimization settings))
                                (not (settings-build-optimized settings))
                                (not (getenv "GERBIL_BUILD_OPTIMIZED" #f))
                                (not (memq (car spec) '(optimized-exe: optimized-static-exe:))))))
                     (if (or needs-build? direct-dep-changed? trans-iface-changed? trans-static-changed?)
                       (begin
                         (when exe?
                           (with-lock (BuildState-exe-skip-mx bs)
                             (lambda ()
                               (if skip-gxc?
                                 (hash-put! (BuildState-exe-skip-gxc-ids bs) id #t)
                                 (hash-remove! (BuildState-exe-skip-gxc-ids bs) id)))))
                         (when (and (not skip-gxc?)
                                    (fx> (hash-length stale-ids) 0)
                                    (hash-get pre-cached id)
                                    (member ext '(".ss" ".ssi")))
                           (core-invalidate-module! file))
                         (workq-put! workq (hash-ref cp-weights id 0) spec))
                       (begin
                         ;; Model 63: persist stat-validated `exe:` dependency closure.
                         (when (and exe? exe-bin exe-inc-known?)
                           (fastpath-put-exe-deps/db! fp-db file exe-bin
                                                      (bs-exe-direct-dep-ids bs mod expanded-id)
                                                      exe-rdeps))
                         (bs-mark-completed! bs id)
                         (completion-try-post! (hash-ref completions id) 'done)))))))))))))))

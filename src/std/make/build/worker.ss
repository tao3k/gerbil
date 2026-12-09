;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Stage-0 Elastic Worker Dispatch, Stage-0 CAS Probe/Commit, and Build Worker
;;; Loop (`:std/make/build/worker`).

(import :gerbil/compiler
        (only-in :gerbil/compiler/base
                 compile-executor-pending-count
                 jobserver-with-token)
        :gerbil/expander
        :std/sync/channel
        :std/sync/completion
        :std/list/list
        :std/list/list-builder
        :std/make/build/settings
        :std/make/build/stage0-pool
        :std/make/build/targets
        :std/make/build/deps)
(export
  bs-stage0-elastic-limit
  bs-stage0-acquire-elastic-slot!
  bs-stage0-release-elastic-slot!
  bs-stage0-compile-spec-once!
  bs-run-build-worker!)

;; Proportional work-conserving Stage-0 concurrency limit:
;; preserves `fe-cap` progress floor and reserves `total-cap - fe-cap` cores
;; under heavy native backlog without cliff-throttling Stage-0 to `fe-cap`
;; whenever only a few fast native jobs are queued.
(def (bs-stage0-elastic-limit total-cap fe-cap s0-cap pending-native)
  (let ((p (fxmax 0 pending-native)))
    (fxmax fe-cap (fxmin s0-cap (fx- total-cap p)))))

(def (bs-stage0-acquire-elastic-slot! (bs :- BuildState))
  (let ((mx (BuildState-stage0-busy-mx bs))
        (cv (BuildState-stage0-busy-cv bs))
        (total-cap (BuildState-build-worker-count bs))
        (floor-cap (BuildState-stage0-elastic-floor bs))
        (s0-cap (BuildState-stage0-worker-count bs)))
    (let loop ()
      (let* ((limit (bs-stage0-elastic-limit
                     total-cap floor-cap s0-cap
                     (compile-executor-pending-count)))
             (acquired?
              (let ((locked? #f))
                (unwind-protect
                  (begin
                    (mutex-lock! mx)
                    (set! locked? #t)
                    (let ((busy (BuildState-stage0-busy-count bs)))
                      (if (fx< busy limit)
                        (begin
                          (set! (BuildState-stage0-busy-count bs) (fx1+ busy))
                          #t)
                        (begin
                          (set! locked? #f)
                          (mutex-unlock! mx cv (seconds->time (+ (time->seconds (current-time)) 0.005)))
                          #f))))
                  (when locked?
                    (mutex-unlock! mx))))))
        (unless acquired?
          (loop))))))

(def (bs-stage0-release-elastic-slot! (bs :- BuildState))
  (let ((mx (BuildState-stage0-busy-mx bs))
        (cv (BuildState-stage0-busy-cv bs)))
    (with-lock mx
      (lambda ()
        (set! (BuildState-stage0-busy-count bs)
          (fxmax 0 (fx1- (BuildState-stage0-busy-count bs))))))
    (condition-variable-broadcast! cv)))

(def (bs-stage0-compile-spec-once! (bs :- BuildState) spec id worker-idx)
  (let-values (((modf gsc-opts) (stage0-spec-modf-and-opts spec)))
    (let* ((settings (BuildState-settings bs))
           (stage0-pool (BuildState-stage0-pool bs))
           (stage0-cas-hook (BuildState-stage0-cas-hook bs))
           (stage0-abs-srcdir (BuildState-stage0-abs-srcdir bs))
           (srcpath (path-expand (source-path modf ".ss" settings)))
           (norm-libdir (path-expand "" (path-normalize (path-expand (settings-libdir settings)))))
           (fast-rt? (gsc-skip-runtime-native?
                      #f
                      (or gsc-opts '())
                      (settings-target settings)
                      (settings-fast-runtime settings)))
           (gxc-opts-sig (list (settings-target settings)
                               (settings-optimize settings)
                               (settings-debug settings)
                               #t
                               gsc-opts
                               (cons 'fast-meta
                                     (not (gsc-skip-phi-native?
                                           #f
                                           (or gsc-opts '())
                                           (and (BuildState-pkg-bundle-dir bs) #t)
                                           (settings-target settings))))
                               (cons 'fast-runtime fast-rt?)))
           (gxc-opts
            [invoke-gsc: #t
             fast-runtime: (settings-fast-runtime settings)
             target: (settings-target settings)
             keep-scm: #f
             output-dir: (path-expand (settings-libdir settings))
             optimize: (settings-optimize settings)
             debug: (settings-debug settings)
             generate-ssxi: #t
             verbose: (settings-verbose>=? settings 9)
             parallel: #f
             (when/list gsc-opts [gsc-options: gsc-opts]) ...])
           (run-once! (vector-ref stage0-pool 0))
           (est-mem-mb (fxmax 128 (fxmin 512 (fxquotient (vector-ref stage0-pool 2) 4096))))
;; (`inv_Stage0HitZeroWorkerSpawnAndSingleLease`,
           ;; `inv_Stage0WaitActiveDepsBeforeLookup`, `inv_Stage0NonHermeticAndForceBypass`):
           ;; Probe unified Stage-0 CAS BEFORE acquiring/spawning any isolated `gxi` worker.
           (s0-hit
            (and stage0-cas-hook
                 (not (settings-force settings))
                 ((vector-ref stage0-cas-hook 0)
                  norm-libdir stage0-abs-srcdir id srcpath gxc-opts-sig
                  (BuildState-active-id-set bs) (bs-snapshot-completed-ids bs)))))
      (cond
       ((and (pair? s0-hit) (eq? (car s0-hit) 'need-deps))
        s0-hit)
       ((and (pair? s0-hit) (eq? (car s0-hit) 'hit))
        (message "... compile " modf)
        (for-each
          (lambda (entry)
            (gsc-submit-dynamic-file-jobs! (list-ref entry 0)
                                           (list-ref entry 1)
                                           (list-ref entry 2)
                                           (list-ref entry 3)))
          (cdr s0-hit))
        'done)
       (else
        (let loop ((boosted? #f))
          (bs-stage0-acquire-elastic-slot! bs)
          (let ((reply
                 (unwind-protect
                   (jobserver-with-token
                    worker-idx
                    (lambda ()
                      (run-once! stage0-abs-srcdir
                                 (BuildState-pkg-bundle-dir bs)
                                 (BuildState-stage0-worker-load-path bs)
                                 srcpath
                                 gxc-opts
                                 (BuildState-stage0-active-ids-list bs)
                                 (hash-keys (bs-snapshot-completed-ids bs))
                                 boosted?))
                    est-mem-mb)
                   (bs-stage0-release-elastic-slot! bs))))
            (cond
             ((and (pair? reply) (eq? (car reply) 'ok))
              (message "... compile " modf)
              (stage0-inc-runs!)
              (let ((jobs (cadr reply)))
                (for-each
                  (lambda (entry)
                    (gsc-submit-dynamic-file-jobs! (list-ref entry 0)
                                                   (list-ref entry 1)
                                                   (list-ref entry 2)
                                                   (list-ref entry 3)))
                  jobs)
                (when (and stage0-cas-hook (fx>= (length reply) 6))
                  (let-values (((extra-ids extra-files) (bs-stage0-extra-dep-files bs spec srcpath)))
                    ((vector-ref stage0-cas-hook 1)
                     norm-libdir stage0-abs-srcdir id srcpath gxc-opts-sig
                     (append (list-ref reply 3) extra-ids)
                     (append (list-ref reply 4) extra-files)
                     (list-ref reply 5)
                     jobs))))
              'done)
             ((and (pair? reply) (eq? (car reply) 'need-deps))
              (stage0-inc-need-deps!)
              (cons 'need-deps (cadr reply)))
             ((and (pair? reply) (eq? (car reply) 'err))
              (error (cadr reply)))
             (else
              (if (not boosted?)
                (begin
                  (stage0-inc-overflow-retries!)
                  (loop #t))
                (error "Stage-0 isolated worker exited abnormally" modf)))))))))))

(def (bs-run-build-worker! (bs :- BuildState) worker-idx)
  (let ((settings (BuildState-settings bs))
        (workq (BuildState-workq bs))
        (completions (BuildState-completions bs))
        (completed-mx (BuildState-completed-mx bs))
        (completed-ids (BuildState-completed-ids bs))
        (exe-skip-mx (BuildState-exe-skip-mx bs))
        (exe-skip-gxc-ids (BuildState-exe-skip-gxc-ids bs)))
    (let work-loop ()
      (let ((item (workq-get! workq)))
        (unless (eof-object? item)
          (let* ((stage0-item? (and (vector? item) (fx= (vector-length item) 2) (eq? (vector-ref item 0) 'stage0)))
                 (spec (if stage0-item? (car (vector-ref item 1)) item))
                 (resp-ch (and stage0-item? (cdr (vector-ref item 1))))
                 (id (bs-module-id bs spec)))
            (with-catch
             (lambda (e)
               (when resp-ch
                 (with-catch void (lambda () (channel-close resp-ch))))
               (bs-abort-build! bs e)
               (raise e))
             (lambda ()
               (if stage0-item?
                 (let ((res (bs-stage0-compile-spec-once! bs spec id worker-idx)))
                   (if (eq? res 'done)
                     (begin
                       (set! (BuildState-rebuilt-any? bs) #t)
                       (set! (BuildState-rebuilt-bundle-any? bs) #t)
                       (let ((srcf (spec-file spec settings)))
                         (when (core-module-cached? srcf)
                           (core-invalidate-module! srcf)))
                       (alet (ssi (spec-ssi-path spec settings))
                         (when (core-module-cached? ssi)
                           (core-invalidate-module! ssi)))
                       (bs-invalidate-dependency-timestamp! bs id)
                       (with-lock completed-mx
                         (lambda ()
                           (hash-put! completed-ids id #t)
                           (set! (BuildState-built-count bs) (fx1+ (BuildState-built-count bs)))))
                       (completion-try-post! (hash-ref completions id) 'done)
                       (channel-put resp-ch 'done))
;; Non-blocking worker release (``): return `need-deps` to
                     ;; coordinator so this worker immediately serves other specs!
                     (channel-put resp-ch res)))
                 (begin
                   (let ((run-spec
                          (lambda ()
                            (set! (BuildState-rebuilt-any? bs) #t)
                            (unless (exe-spec? spec)
                              (set! (BuildState-rebuilt-bundle-any? bs) #t))
                            (let ((skip-gxc?
                                   (and (exe-spec? spec)
                                        (with-lock exe-skip-mx
                                          (lambda () (hash-get exe-skip-gxc-ids id))))))
                              (parameterize ((current-make-exe-skip-gxc? (and skip-gxc? #t)))
                                (build spec settings))))))
                     (jobserver-with-token worker-idx run-spec))
                   (alet (ssi (spec-ssi-path spec settings))
                     (when (core-module-cached? ssi)
                       (core-invalidate-module! ssi)))
                   (bs-invalidate-dependency-timestamp! bs id)
                   (let ((check-gc?
                          (with-lock completed-mx
                            (lambda ()
                              (hash-put! completed-ids id #t)
                              (let ((cnt (fx1+ (BuildState-built-count bs))))
                                (set! (BuildState-built-count bs) cnt)
                                (fx= (fxmodulo cnt 16) 0))))))
                     (completion-try-post! (hash-ref completions id) 'done)
                     (unless (BuildState-stage0-pool bs)
                       (when (and check-gc? (make-heap-over-watermark?))
                         (##gc)))))))))
          (work-loop))))))

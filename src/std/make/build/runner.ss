;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Build Session Runner (`:std/make/build/runner`): supervises nested native
;;; `:std/sync/nursery` workers and per-spec coordinators, tears down Stage-0
;;; worker pools and load-path overrides, drains native compile jobs, and links
;;; shared package bundles inside the parallel compile DAG or synchronously.

(import :gerbil/compiler
        (only-in :gerbil/compiler/base
                 compile-executor-pending-count
                 current-dynamic-stage-cas-hook
                 jobserver-with-root)
        :gerbil/expander
        :std/sync/nursery
        :std/iter
        :std/make/build/settings
        :std/make/build/stage0-pool
        :std/make/build/bundle
        :std/make/build/targets
        :std/make/build/deps
        :std/make/build/worker
        :std/make/build/coordinator
        :std/make/build/prepare)
(export bs-run-nursery-pipeline!
        bs-teardown-stage0-session!
        bs-bundle-link-needed?
        bs-drain-compile-jobs-and-bundle-dag!
        bs-finalize-package-bundle!
        bs-execute-build-session!)

;; Nested native `:std/sync/nursery` structured concurrency (Model 29):
;; outer nursery owns build workers, inner nursery owns per-spec coordinators,
;; and `workq-close!` is guaranteed on coordinator exit so workers drain cleanly.
(def (bs-run-nursery-pipeline! bs ordered-pairs)
  (let ((settings (BuildState-settings bs)))
    (with-nursery
     (lambda (worker-nursery)
       (let ((n-workers (if (BuildState-stage0-pool bs)
                          (BuildState-stage0-worker-count bs)
                          (BuildState-frontend-worker-count bs))))
         (for (i (in-range (min n-workers (max 1 (length ordered-pairs)))))
           (nursery-spawn/name worker-nursery `(worker ,i)
             (lambda () (bs-run-build-worker! bs i)))))
       (unwind-protect
         (with-nursery
          (lambda (coord-nursery)
            (for (pair ordered-pairs)
              (let ((spec (car pair))
                    (known-clean? (cdr pair)))
                (nursery-spawn/name coord-nursery `(build ,(spec-file spec settings))
                  (lambda () (bs-run-build-coordinator! bs spec known-clean?)))))))
         (with-catch void (lambda () (workq-close! (BuildState-workq bs)))))))))

;; Shut down any active Stage-0 worker pool and restore the original load-path.
(def (bs-teardown-stage0-session! bs orig-load-path)
  (when (BuildState-stage0-pool bs)
    (let ((pool (BuildState-stage0-pool bs)))
      (set! (BuildState-stage0-pool bs) #f)
      ((vector-ref pool 1))))
  (when (BuildState-libdir-first? bs)
    (set! (BuildState-libdir-first? bs) #f)
    (set-load-path! orig-load-path)))

;; Return #t when the package bundle directory exists and requires relinking.
(def (bs-bundle-link-needed? bs)
  (and (BuildState-pkg-bundle-dir bs)
       (or (BuildState-rebuilt-bundle-any? bs)
           (BuildState-bundle-stale? bs)
           (not (file-exists? (BuildState-pkg-bundle-path bs))))))

;; Enqueue package bundle linking into the parallel compile DAG (Model 70)
;; dependent on active Stage-1/2 object jobs, then drain all pending compile jobs.
(def (bs-drain-compile-jobs-and-bundle-dag! bs)
  (let ((settings (BuildState-settings bs))
        (pkg-bundle-dir (BuildState-pkg-bundle-dir bs)))
    (when (> (settings-parallelize settings) 1)
      (when (bs-bundle-link-needed? bs)
        (let ((lib-obj-deps (active-dynamic-stage-obj-jobs pkg-bundle-dir)))
          (when (or (pair? lib-obj-deps)
                    (> (compile-executor-pending-count) 0))
            (add-compile-job!
             (lambda ()
               (build-directory-bundle! pkg-bundle-dir #f
                                        (BuildState-bundle-cas-hook bs)
                                        (settings-force settings))
               (set! (BuildState-bundle-linked-in-dag? bs) #t))
             `(link-package-bundle ,pkg-bundle-dir)
             lib-obj-deps
             0))))
      (execute-pending-compile-jobs!))))

;; Link shared package bundle synchronously if it was not already linked inside
;; the parallel compile DAG.
(def (bs-finalize-package-bundle! bs)
  (when (and (not (BuildState-bundle-linked-in-dag? bs))
             (bs-bundle-link-needed? bs))
    (let* ((settings (BuildState-settings bs))
           (bh (or (BuildState-bundle-cas-hook bs)
                   (and (eq? (settings-target settings) 'C)
                        (not (getenv "GERBIL_BUILD_PREFIX" #f))
                        (let ((gp (gerbil-path)))
                          (and (string? gp) (fx> (string-length gp) 0)))
                        (make-ensure-bundle-link-cache! settings)))))
      (build-directory-bundle! (BuildState-pkg-bundle-dir bs) #t
                               bh
                               (settings-force settings)))))

;; Execute an active build session under the dynamic-stage CAS hook and
;; jobserver root: schedule -> nursery pipeline -> teardown -> parallel DAG drain.
(def (bs-execute-build-session! bs ordered-pairs active-specs spec-count
                                use-stage0-pool? dyn-cas-hook orig-load-path)
  (parameterize ((current-dynamic-stage-cas-hook dyn-cas-hook))
    (jobserver-with-root (BuildState-build-worker-count bs)
      (lambda ()
        (unwind-protect
          (begin
            (bs-prepare-execution-schedule! bs ordered-pairs active-specs spec-count
                                            use-stage0-pool? orig-load-path)
            (bs-run-nursery-pipeline! bs ordered-pairs))
          (bs-teardown-stage0-session! bs orig-load-path))
        (bs-drain-compile-jobs-and-bundle-dag! bs)))))

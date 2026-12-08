;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Parallel SMP Build Engine (`make`, `make-build`): thin top-level orchestrator
;;; wiring build preparation (`prepare`), selective/WitnessTree planning (`plan`),
;;; and nursery-supervised execution + bundle DAG drain (`runner`).

(import :gerbil/compiler
        (only-in :gerbil/compiler/base
                 abort-pending-compile-jobs!
                 current-compile-bundle-libdir
                 current-compile-fast-runtime)
        :gerbil/expander
        :std/make/build/settings
        :std/make/build/stage0-pool
        :std/make/build/fastpath
        :std/make/build/bundle
        :std/make/build/targets
        :std/make/build/deps
        :std/make/build/plan
        :std/make/build/prepare
        :std/make/build/runner)
(export make
        make-build)

(def (make buildspec . rest)
  (def settings (apply make-settings rest))
  (def exe-cas-st (vector (make-mutex 'make/exe-cas) #f #f #f #f #f #f))
  (unwind-protect
    (parameterize ((current-make-exe-cas-state exe-cas-st))
      (with-catch
       (lambda (exn)
         (when (> (settings-parallelize settings) 1)
           (abort-pending-compile-jobs!))
         (raise exn))
       (lambda ()
         (parameterize ((current-directory (settings-srcdir settings))
                        (current-expander-compiling? #t))
           (add-load-path! (settings-srcdir settings))
           (make-build buildspec settings))
         (when (> (settings-parallelize settings) 1)
           (execute-pending-compile-jobs!)))))
    (make-release-exe-cas! exe-cas-st)))

(def (make-build buildspec-in settings)
  (let* ((libdir (settings-libdir settings))
         (_ (create-directory* libdir))
         (fp-db (load-make-fastpath-db libdir))
         (pkg-bundle-dir (resolve-pkg-bundle-dir settings libdir)))
    (parameterize ((current-compilation-target (settings-target settings))
                   (current-compile-bundle-libdir pkg-bundle-dir)
                   (current-compile-fast-runtime (settings-fast-runtime settings)))
      (def buildspec (normalize-buildspec buildspec-in))
      (validate-unique-buildspec! buildspec settings)
      (def bs (make-build-state settings libdir fp-db pkg-bundle-dir))
      (stage0-reset-stats!)
      (bundle-cas-reset-stats!)
      (prepare-build-directories! settings)
      (bs-prune-orphaned-outputs! bs buildspec)
      (let ((spec-count (length buildspec)))
        (let-values (((pre-info local-dirty-count)
                      (bs-prescan-and-init! bs buildspec spec-count)))
          (let-values (((active-specs zero-thread-clean?)
                        (bs-plan-selective-build bs pre-info spec-count local-dirty-count)))
            (unwind-protect
              (if zero-thread-clean?
                (begin
                  (save-make-fastpath-db! fp-db libdir)
                  (bs-finalize-package-bundle! bs)
                  (bs-save-owned-manifest! bs buildspec))
                (if (bs-try-pkg-snapshot-hit! bs buildspec spec-count local-dirty-count)
                  (begin
                    (save-make-fastpath-db! fp-db libdir)
                    (bs-save-owned-manifest! bs buildspec))
                  (begin
                    (let-values (((ordered-pairs pre-scanned-hints)
                                  (bs-order-active-specs bs buildspec active-specs local-dirty-count)))
                      (let ((orig-load-path (load-path)))
                        (let-values (((use-stage0-pool? dyn-cas-hook)
                                      (bs-activate-stage0-and-cas! bs ordered-pairs pre-scanned-hints orig-load-path local-dirty-count)))
                          (bs-execute-build-session! bs ordered-pairs active-specs spec-count
                                                     use-stage0-pool? dyn-cas-hook orig-load-path))))
                    (save-make-fastpath-db! fp-db libdir)
                    (bs-finalize-package-bundle! bs)
                    (bs-save-owned-manifest! bs buildspec)
                    (bs-publish-pkg-snapshot! bs buildspec))))
              (when pkg-bundle-dir
                (gsc-worker-pool-shutdown!)))))))))

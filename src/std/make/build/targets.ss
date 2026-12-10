;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Build Target Executors (`gxc:`, `gsc:`, `ssi:`, `exe:`, `static-exe:`, copy)
;;; and Lazy Scoped `:std/make/cas` Hook Management (`:std/make/build/targets`).

(import :gerbil/compiler
        (only-in :gerbil/compiler/base
                 available-perf-cores)
        :gerbil/expander
        :std/list/list
        :std/list/list-builder
        :std/list/plist
        :std/string/path
        :std/iter
        :std/make/build/settings)
(export
  current-make-exe-cas-state
  current-make-exe-skip-gxc?
  make-ensure-exe-obj-cache!
  make-ensure-stage0-cache!
  make-ensure-bundle-link-cache!
  make-ensure-pkg-snapshot-cache!
  make-release-exe-cas!
  make-clean
  build
  gxc-compile
  gsc-compile
  compile-ssi
  compile-exe-gsc-opts
  compile-exe/context
  compile-exe
  compile/static-linkage
  compile-exe/static-linkage
  make-settings-optimized
  compile-optimized-exe
  compile-optimized-exe/static-linkage
  copy-static
  copy-target
  copy-compiled)

;; Build-scoped lazy `:std/make/cas` executable object cache state:
;;   `#(mutex initialized? hook release-fn)`.
;; Never imported or opened on library-only / NO-OP builds; lazily initialized ONLY
;; when an `exe:` target compiles and held across `(execute-pending-compile-jobs!)`
;; so every deferred `compile-and-commit-obj` job commits safely under the active lease.
(def current-make-exe-cas-state (make-parameter #f))

;; (`inv_TransitiveBodyEditUsesFastSkipGxc`, `inv_DirectIfaceOrMainEditRunsFullGxc`):
;; Set to `#t` by `build-worker` ONLY when an `exe:` target needs relinking solely
;; because a transitive runtime `static/*.scm` changed (main source, includes, and
;; direct/transitive `.ssi`/`.ssxi.ss` are all fresh, and neither `force:` nor FPO
;; is active), allowing `compile-exe` to skip redundant `(gxc-compile ...)` on `main`.
(def current-make-exe-skip-gxc? (make-parameter #f))

(def (make-ensure-exe-obj-cache! settings)
  (and (settings-cas settings)
       (let ((st (current-make-exe-cas-state)))
         (and st
              (with-lock (vector-ref st 0)
                (lambda ()
                  (if (vector-ref st 1)
                    (vector-ref st 2)
                    (begin
                      (vector-set! st 1 #t)
                      (let ((hook
                             (with-catch
                              (lambda (e)
                                (if (or (os-exception? e)
                                        (no-such-file-or-directory-exception? e))
                                  #f
                                  (raise e)))
                              (lambda ()
                                (let ((cas-root (make-default-cas-dir (settings-cas-dir settings))))
                                  (and cas-root
                                       (let ((_ (import-module ':std/make/cas #f #t))
                                             (open-cas (eval 'std/make/cas/store#open-cas-store))
                                             (acq-lease (eval 'std/make/cas/store#cas-acquire-lease!))
                                             (rel-lease (eval 'std/make/cas/store#cas-release-lease!))
                                             (mk-hook (eval 'std/make/cas/hooks#cas-make-exe-obj-cache-hook))
                                             (mk-s0-hook (eval 'std/make/cas/hooks#cas-make-stage0-cache-hook))
                                             (mk-bundle-hook (eval 'std/make/cas/hooks#cas-make-bundle-link-cache-hook))
                                             (mk-snap-hook (eval 'std/make/cas/snapshot#cas-make-pkg-snapshot-hook)))
                                         (let* ((cas (open-cas cas-root))
                                                (lease (acq-lease cas))
                                                (workers (max 1 (min (settings-parallelize settings)
                                                                     (available-perf-cores))))
                                                (h (mk-hook cas lease workers: workers))
                                                (s0 (mk-s0-hook cas lease))
                                                (bh (mk-bundle-hook cas lease workers: workers))
                                                (sh (mk-snap-hook cas lease workers: workers)))
                                           (vector-set! st 3 (lambda () (rel-lease cas lease)))
                                           (vector-set! st 4 s0)
                                           (vector-set! st 5 bh)
                                           (when (fx>= (vector-length st) 7)
                                             (vector-set! st 6 sh))
                                           h))))))))
                        (vector-set! st 2 hook)
                        hook)))))))))

(def (make-ensure-stage0-cache! settings)
  (let ((st (current-make-exe-cas-state)))
    (and st
         (make-ensure-exe-obj-cache! settings)
         (vector-ref st 4))))

(def (make-ensure-bundle-link-cache! settings)
  (let ((st (current-make-exe-cas-state)))
    (and st
         (make-ensure-exe-obj-cache! settings)
         (vector-ref st 5))))

(def (make-ensure-pkg-snapshot-cache! settings)
  (let ((st (current-make-exe-cas-state)))
    (and st
         (fx>= (vector-length st) 7)
         (make-ensure-exe-obj-cache! settings)
         (vector-ref st 6))))

(def (make-release-exe-cas! st)
  (when st
    (let ((rel (with-lock (vector-ref st 0)
                 (lambda ()
                   (let ((fn (vector-ref st 3)))
                     (vector-set! st 3 #f)
                     fn)))))
      (when rel
        (rel)))))


(def (make-clean . args)
  (defvalues (positionals keywords) (separate-keyword-arguments args #t))
  (def buildspec (match positionals ([x] x) (_ (error "invalid arguments" make-clean positionals))))
  (def settings (apply make-settings keywords))
  (def libdir (settings-libdir settings))
  (def prefix (settings-prefix settings))

  (for (spec buildspec)
    ;; Thoroughly purge ALL compiled phases & objects (`.o<digits>`, `~*`, `.ssxi.ss`,
    ;; `.ssib`, `.bundle-obj`, `static/`, `.modlock`) for module/exe specs (`inv_CleanLeavesZeroResidue`)!
    (match spec
      ((? string? modf)
       (when (and (string? libdir) (file-exists? libdir))
         (clean-module-libdir-outputs! libdir (prefix/ prefix modf) #t #t)))
      ([gxc: modf . _]
       (when (and (string? libdir) (file-exists? libdir))
         (clean-module-libdir-outputs! libdir (prefix/ prefix modf) #t #t)))
      ([gsc: modf . _]
       (when (and (string? libdir) (file-exists? libdir))
         (clean-module-libdir-outputs! libdir (prefix/ prefix (path-strip-extension modf)) #t #t)))
      ([(or exe: static-exe: optimized-exe: optimized-static-exe:) modf . _]
       (when (and (string? libdir) (file-exists? libdir))
         (clean-module-libdir-outputs! libdir (prefix/ prefix modf) #t #t)))
      (_ (void)))
    (for (f (spec-outputs spec settings))
      (when (and (string? f) (file-exists? f))
        (displayln "... remove " f)
        (delete-file-or-directory f))))
  ;; Also clean bundle, fastpath, baseline, and ALL modules recorded in ownership ledgers under libdir.
  (when (and (string? libdir) (file-exists? libdir))
    (for-each
      (lambda (name)
        (when (and (string-prefix? ".pkg-owned-" name)
                   (string-suffix? ".sexp" name))
          (let ((p (path-expand name libdir)))
            (when (file-exists? p)
              (with-catch void
                (lambda ()
                  (let ((data (call-with-input-file p read)))
                    (when (and (pair? data)
                               (eq? (car data) 'gerbil-pkg-owned-v1)
                               (pair? (cdr data))
                               (list? (cadr data)))
                      (for-each
                        (lambda (entry)
                          (when (and (pair? entry) (string? (car entry)))
                            (clean-module-libdir-outputs! libdir (car entry) #t #t)))
                        (cadr data))))))
              (delete-file-or-directory p)))))
      (with-catch (lambda (_) '())
        (lambda () (directory-files [path: libdir ignore-hidden: 'dot-and-dot-dot]))))
    (for-each
      (lambda (name)
        (let ((p (path-expand name libdir)))
          (when (file-exists? p)
            (displayln "... remove " p)
            (delete-file-or-directory p #t))))
      '("libgerbil-bundle.o1"
        "libgerbil-bundle-delta.o1"
        ".bundle-obj"
        ".make-fastpath.db"
        ".pkg-baseline.sexp"))))


;; Normalize-buildspec : buildspec -> buildspec
;; Groups the gsc: and static-include: and copy: specs inside the immediately following ssi:

(def (build spec settings)
  (match spec
    ((? string? modf)
     (gxc-compile modf #f settings #t))
    ([gxc: modf [submodules: submodules . _] . opts]
     (for-each (cut build <> settings) submodules)
     (gxc-compile modf opts settings #t))
    ([gxc: modf . opts]
     (gxc-compile modf opts settings #t))
    ([gsc: modf . opts]
     (gsc-compile modf opts settings))
    ([ssi: modf . submodules]
     (for-each (cut build <> settings) submodules)
     (compile-ssi modf '() settings))
    ([exe:  modf . opts]
     (compile-exe/context modf opts settings))
    ([static-exe:  modf . opts]
     (compile-exe/static-linkage modf opts settings))
    ([optimized-exe: modf . opts]
     (compile-optimized-exe modf opts settings))
    ([optimized-static-exe: modf . opts]
     (compile-optimized-exe/static-linkage modf opts settings))
    ([static-include: file]
     (copy-target file settings)
     (copy-static file settings))
    ([copy: file]
     (copy-compiled file settings))
    (else
     (error "Bad buildspec" spec))))


(def (gxc-compile mod opts settings (invoke-gsc? #t))
  (message "... compile " mod)
  (def gsc-opts (gsc-compile-opts opts))
  (def srcpath (source-path mod ".ss" settings))
  (let (gxc-opts
        [invoke-gsc: invoke-gsc?
         fast-runtime: (settings-fast-runtime settings)
         target: (settings-target settings)
         keep-scm: (not invoke-gsc?)
         output-dir: (settings-libdir settings)
         optimize: (settings-optimize settings)
         debug: (settings-debug settings)
         generate-ssxi: #t
         verbose: (settings-verbose>=? settings 9)
         parallel: (> (settings-parallelize settings) 1)
         (when/list gsc-opts [gsc-options: gsc-opts]) ...])
      (compile-module srcpath gxc-opts)))


(def (gsc-compile mod opts settings)
  (def gsc-opts (gsc-compile-opts opts))
  (def srcpath (source-path mod ".scm" settings))
  (def libpath (gsc-libpath mod settings))
  (create-directory* libpath)
  (message "... compile foreign " mod)
  (let* ((proc (open-process [path: (gerbil-gsc)
                                    arguments: ["-o" libpath gsc-opts ... srcpath]
                                    stdout-redirection: #f]))
         (status (process-status proc)))
    (close-port proc)
    (unless (zero? status)
      (error "Compilation error; gsc exited with nonzero status" status)))
  ;; just copy to libdir/static/ with properly mangled module name
  (let (statpath (static-path mod settings))
    (when (file-exists? statpath)
      (delete-file statpath))
    (copy-file srcpath statpath)))


(def (compile-ssi mod deps settings)
  (def srcpath (source-path mod ".ssi" settings))
  (def libpath (library-path mod ".ssi" settings))
  (def prefix  (settings-prefix settings))
  (message "... copy ssi " mod)
  (create-directory* (path-directory libpath))
  (when (file-exists? libpath)
    (delete-file libpath))
  (copy-file srcpath libpath))

(def (compile-exe-gsc-opts opts)
  (match opts
    ([(? keyword?) opt . rest]
     (compile-exe-gsc-opts rest))
    (else opts)))

(def (compile-exe/context mod opts settings)
  (let* ((optimized? (or (settings-build-optimized settings)
                         (getenv "GERBIL_BUILD_OPTIMIZED" #f)))
         (compile-e (if optimized? compile-optimized-exe compile-exe))
         ;; macOS does not support statically linked executables (-static / crt0.o).
         (static-release?
          (cond-expand
           (darwin #f)
           (else (or (settings-build-release settings)
                     (getenv "GERBIL_BUILD_RELEASE" #f))))))
    (if static-release?
      (compile/static-linkage mod opts settings compile-e)
      (compile-e mod opts settings))))

(def (compile-exe mod opts settings)
  (def srcpath (source-path mod ".ss" settings))
  (def binpath (binary-path mod opts settings))
  (def gsc-opts (compile-exe-gsc-opts opts))
  (def exe-cache
    (and (not (settings-full-program-optimization settings))
         (make-ensure-exe-obj-cache! settings)))
  (def gxc-opts
    [invoke-gsc: #t
     output-file: binpath
     verbose: (settings-verbose>=? settings 9)
     debug: (settings-debug settings)
     full-program-optimization: (settings-full-program-optimization settings)
     parallel: (> (settings-parallelize settings) 1)
     (when/list exe-cache [exe-obj-cache: exe-cache]) ...
     (when/list gsc-opts [gsc-options: gsc-opts]) ...])
  (unless (and (current-make-exe-skip-gxc?)
               (not (settings-full-program-optimization settings))
               (not (settings-force settings))
               (file-exists? (static-path mod settings)))
    (gxc-compile mod gsc-opts settings #f))
  (message "... compile exe " mod " -> " binpath)
  (let* ((lp0 (load-path))
         (libdir (path-expand (settings-libdir settings))))
    (if (or (member (settings-libdir settings) lp0)
            (member libdir lp0))
      (gxc#compile-exe srcpath gxc-opts)
      (unwind-protect
        (begin
          (set-load-path! (append lp0 (list libdir)))
          (gxc#compile-exe srcpath gxc-opts))
        (set-load-path! lp0)))))

(def (compile/static-linkage mod opts settings compile-e)
  (when (member "--enable-shared" (string-split (configure-command-string) #\'))
    (error "system is configured with --enable-shared and cannot build static executables"))
  (let (static-opts (append opts '("-cc-options" "-Bstatic" "-ld-options" "-static")))
    (compile-e mod static-opts settings)))

(def (compile-exe/static-linkage mod opts settings)
  (compile/static-linkage mod opts settings compile-exe))

(def (make-settings-optimized settings)
  (def s (struct-copy settings))
  (set! (settings-full-program-optimization s) #t)
  (set! (settings-fast-runtime s) #f)
  s)

(def (compile-optimized-exe mod opts settings)
  (compile-exe mod opts (make-settings-optimized settings)))

(def (compile-optimized-exe/static-linkage mod opts settings)
  (compile/static-linkage mod opts settings compile-optimized-exe))

(def (copy-static file settings)
  (def spath (static-file-path file settings))
  (message "... copy static include " file)
  (when (file-exists? spath)
    (delete-file spath))
  (copy-file file spath))

(def (copy-target file settings)
  (let* ((libdir (settings-libdir-prefix settings))
         (srcdir (settings-srcdir settings))
         (spath (path-expand file srcdir))
         (tpath (path-expand file libdir)))
    (message "... copy static include to target directory " file)
    (create-directory* (path-directory tpath))
    (when (file-exists? tpath)
      (delete-file tpath))
    (copy-file spath tpath)))

(def (copy-compiled file settings)
  (def srcpath (source-path file #f settings))
  (def libpath (library-path file #f settings))
  (message "... copy std/" file)
  (when (file-exists? libpath)
    (delete-file libpath))
  (copy-file srcpath libpath))


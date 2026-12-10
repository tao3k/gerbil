;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Build Settings, Path/Timestamp Helpers, Spec Introspection, Shell Config,
;;; and SMP Runtime Configuration (`:std/make/build/settings`).

(import :gerbil/compiler
        (only-in :gerbil/compiler/base
                 available-build-cores
                 available-perf-cores
                 parse-any-compiled-object-filename
                 delete-all-compiled-objects!
                 module-commit-lock-path
                 with-module-commit-lock!)
        :gerbil/expander
        :std/list/list
        :std/list/list-builder
        :std/list/plist
        :std/string/path
        :std/iter)
(export
  default-gambit-gsc
  default-gerbil-gxc
  default-gerbil-gxi
  gerbil-gsc
  gerbil-gxc
  gerbil-gxi
  make-heap-over-watermark?
  make-host-perf-cores
  ensure-smp-build-runtime!
  force-outputs
  message
  prefix/
  settings settings? make-settings
  settings-srcdir settings-srcdir-set!
  settings-libdir settings-libdir-set!
  settings-bindir settings-bindir-set!
  settings-prefix settings-prefix-set!
  settings-force settings-force-set!
  settings-optimize settings-optimize-set!
  settings-debug settings-debug-set!
  settings-verbose settings-verbose-set!
  settings-build-deps settings-build-deps-set!
  settings-libdir-prefix settings-libdir-prefix-set!
  settings-parallelize settings-parallelize-set!
  settings-full-program-optimization settings-full-program-optimization-set!
  settings-build-release settings-build-release-set!
  settings-build-optimized settings-build-optimized-set!
  settings-target settings-target-set!
  settings-fast-runtime settings-fast-runtime-set!
  settings-cas settings-cas-set!
  settings-cas-dir settings-cas-dir-set!
  make-cas-disabled-by-env?
  make-default-cas-dir
  gerbil-build-cores
  settings-verbose>=?
  read-package-prefix
  spec-type
  spec-file
  spec-inputs
  spec-extra-inputs
  spec-submodules
  spec-plist
  spec-outputs
  exe-spec?
  spec-freshness-outputs
  normalize-buildspec
  gxc-outputs
  gsc-compile-opts
  gsc-libpath
  gsc-base
  gsc-c-path
  clean-module-libdir-outputs!
  source-path
  library-path
  binary-path
  static-path
  static-file-path
  file-timestamp
  library-timestamp/load-path
  static-library-timestamp/load-path
  library-timestamp
  module-strip-nesting
  library-symbol
  shell-config
  env-ldflags
  env-cppflags
  include-gambit-sharp
  pkg-config
  pkg-config-libs
  pkg-config-cflags
  ldflags
  cppflags
  append-options
  with-cons-load-path
  enable-shared?)

(def default-gambit-gsc (path-expand "~~bin/gsc"))
(def default-gerbil-gxc (path-expand "~~bin/gxc"))
(def default-gerbil-gxi (path-expand "~~bin/gxi"))

(def (gerbil-gxi)
  (or (getenv "GERBIL_GXI" #f)
      (let* ((gsc (gerbil-gsc))
             (cand (and (string? gsc) (path-expand "gxi" (path-directory gsc)))))
        (if (and cand (file-exists? cand))
          cand
          default-gerbil-gxi))))

;; Critical-Path LPT Priority Ready-Queue (`make-priority-workq`)

(extern namespace: #f
  ##cvmr
  ##get-min-heap
  ##set-min-heap!
  ##get-max-heap
  ##get-live-percent
  ##set-live-percent!
  ##process-statistics)

;; (`inv_WatermarkGcBoundsHeap`):
;; Trigger major `(##gc)` only when live heap exceeds 50% of `GAMBOPT` max-heap
;; (or 512 MB when uncapped), preventing unnecessary all-VP STW pauses on low heap.
(def (make-heap-over-watermark?)
  (let* ((ps (##process-statistics))
         (heap (max (f64vector-ref ps 15)
                    (+ (f64vector-ref ps 17) (f64vector-ref ps 19))))
         (cap (##get-max-heap))
         (limit (if (> cap 0) (* 0.5 cap) 536870912.0)))
    (> heap limit)))

;; (`inv_SelfBuildVpsWithinPCores`, `inv_SingleSourcePCoreProbeNoRedundantFork`):
;; Delegate to canonical cached `available-perf-cores` in `:gerbil/compiler/base`.
(def (make-host-perf-cores)
  (available-perf-cores))

;; Tune the Gambit SMP VM processor count and heap sizing directly in Scheme
;; when running parallel builds, monotonically scaling UP to P-cores (never
;; spawning E-core VPs that stall STW-GC barriers, and never shrinking live VPs).
(def (ensure-smp-build-runtime! cores)
  (when (and (gerbil-runtime-smp?)
             (fixnum? cores)
             (fx> cores 1))
    (let* ((target (max 1 (min cores (make-host-perf-cores))))
           (cur (##current-vm-processor-count)))
      (when (and (fx> cur 1) (fx< cur target))
        (##cvmr target))
      ;; Derive nursery floor proportionally from active SMP worker count
      ;; (8 MiB per active worker) so GC scales cleanly without hardcoding.
      (let ((min-heap (* target 8 1024 1024)))
        (when (< (##get-min-heap) min-heap)
          (##set-min-heap! min-heap)))
      (when (< (##get-live-percent) 60)
        (##set-live-percent! 60)))))

#|
TODO:

  * Allow static-include: and gsc: without a ssi:, just a gxc:
    and don't nest, just add a dependency.

  * Allow for extra-dependency: to a list of other targets (as identified by spec-file ?)
    in the plist of gxc:, etc.

  * Provide a DSL to extend the spec language, each rule being defining one
    or multiple actions, each with inputs and outputs, its backgroundability,
    is perform method.

  * Learn from the successes and failures of ASDF, Bazel, Dune, Cmake, etc.
;; |#

;;; Functions that should be better moved some library...
(def (force-outputs)
  (force-output (current-error-port))
  (force-output))

(def __output-mx (make-mutex))

(def (message . lst)
  (do-with-lock __output-mx
    (apply displayln lst)
    (force-outputs)))

(def (prefix/ prefix path)
  (if prefix
    (string-append prefix "/" path)
    path))

(def (make-cas-disabled-by-env?)
  (let ((v (getenv "GERBIL_NO_CAS" #f)))
    (and (string? v)
         (let ((s (string-downcase v)))
           (and (member s '("1" "t" "true" "yes")) #t)))))

(def (make-temp-path? path)
  (and (string? path)
       (fx> (string-length path) 0)
       (let* ((exp (path-expand path))
              (norm (if (file-exists? exp)
                      (path-normalize exp)
                      exp))
              (tmp-env (getenv "TMPDIR" #f))
              (tmp-norm (and (string? tmp-env) (fx> (string-length tmp-env) 0)
                             (let ((te (path-expand tmp-env)))
                               (path-expand "" (if (file-exists? te) (path-normalize te) te))))))
         (or (string-prefix? "/tmp/" norm)
             (string-prefix? "/private/tmp/" norm)
             (string-prefix? "/var/folders/" norm)
             (string-prefix? "/private/var/folders/" norm)
             (and tmp-norm (string-prefix? tmp-norm norm))))))

(def (make-default-cas-dir (override #f))
  (or (and (string? override) (fx> (string-length override) 0) override)
      (let ((env-dir (getenv "GERBIL_CAS_DIR" #f)))
        (and (string? env-dir) (fx> (string-length env-dir) 0) env-dir))
      (let ((gp (gerbil-path)))
        (and (string? gp) (fx> (string-length gp) 0)
             (path-expand "cas" gp)))))

;;; Settings: see details in doc/reference/make.md
(defstruct settings
  (srcdir libdir bindir prefix force optimize debug verbose build-deps
   libdir-prefix parallelize
   full-program-optimization
   build-release
   build-optimized
   target
   fast-runtime
   cas
   cas-dir)
  transparent: #t constructor: :init!)

(defmethod {:init! settings}
  (lambda (self
      srcdir: (srcdir_ #f) libdir: (libdir_ #f) bindir: (bindir_ #f)
      prefix: (prefix_ #f) force: (force? #f)
      optimize: (optimize #t) debug: (debug_ #f)
      static: (_ignore-static #t)
      target: (target 'C)
      verbose: (verbose_ #f) build-deps: (build-deps_ #f)
      parallelize: (parallelize_ #t)
      full-program-optimization: (full-program-optimization #f)
      build-release: (build-release #f)
      build-optimized: (build-optimized #f)
      fast-runtime: (fast-runtime_ #f)
      cas: (cas_ 'default)
      cas-dir: (cas-dir_ #f))

    (def gerbil-path_ (delay-atomic (gerbil-path)))
    (def srcdir (or srcdir_ (error "srcdir must be specified")))
    (def libdir (or libdir_ (path-expand "lib" (force gerbil-path_))))
    (def bindir (or bindir_ (path-expand "bin" (force gerbil-path_))))
    (def prefix (or prefix_ (read-package-prefix srcdir)))
    (def libdir-prefix (if prefix (path-expand prefix libdir) libdir))
    (def build-deps (path-expand (or build-deps_ "build-deps") srcdir))
    (def parallelize (gerbil-build-cores parallelize_))
    (def verbose
      (cond
       (verbose_)
       ((getenv "GERBIL_BUILD_VERBOSE" #f) => string->number)
       (else #f)))
    (def debug
      (cond
       (debug_)
       ((getenv "GERBIL_BUILD_DEBUG" #f) #t)
       (else #f)))
    (def fast-runtime
      (and (not build-release)
           (not build-optimized)
           (not full-program-optimization)
           (eq? target 'C)
           (gsc-resolve-fast-runtime-flag fast-runtime_)))
    (def cas-dir
      (or (and (string? cas-dir_) (fx> (string-length cas-dir_) 0) cas-dir_)
          (and (string? cas_) (fx> (string-length cas_) 0) cas_)))
    (def cas
      (if (eq? cas_ 'default)
        (and (not (make-cas-disabled-by-env?))
             ;; Avoid polluting persistent global `<gerbil-path>/cas` with
             ;; ephemeral throwaway builds under `/tmp` / `$TMPDIR` unless the
             ;; caller explicitly configured `cas-dir:` / `GERBIL_CAS_DIR` or
             ;; isolated `GERBIL_PATH` itself under a temp directory.
             (let ((env-cas (getenv "GERBIL_CAS_DIR" #f)))
               (if (or cas-dir
                       (and (string? env-cas) (fx> (string-length env-cas) 0)))
                 #t
                 (let ((def-cas (make-default-cas-dir #f)))
                   (not (and (make-temp-path? srcdir)
                             def-cas
                             (not (make-temp-path? def-cas))))))))
        (and cas_ #t)))
    (struct-instance-init!
      self
      srcdir libdir bindir prefix force? optimize debug verbose build-deps
      libdir-prefix parallelize
      full-program-optimization
      build-release
      build-optimized
      target
      fast-runtime
      cas
      cas-dir)))

(def (gerbil-build-cores (cpu-count-spec #t))
  ;; Default to true multi-core SMP build across available host cores;
  ;; GERBIL_BUILD_CORES=<n> (or explicit integer cpu-count-spec) adjusts concurrency.
  (cond
   ((integer? cpu-count-spec) cpu-count-spec)
   ((eq? cpu-count-spec #t) (available-build-cores))
   (else 0)))

(def (settings-verbose>=? settings level)
  (def verbose (settings-verbose settings))
  (and (real? level) (real? verbose) (>= verbose level)))

(def (read-package-prefix srcdir)
  (let (plist (with-catch false (lambda () (call-with-input-file (path-expand "gerbil.pkg" srcdir) read))))
    (alet (pkg (pgetq package: plist)) (and (symbol? pkg) (symbol->string pkg)))))


;;; Build item spec
(def (spec-type spec)
  (match spec
    ((? string? _) gxc:)
    ([(? keyword? type) . _] type)
    (else (error "Bad buildspec" spec))))

(def (spec-file spec settings)
  (match spec
    ((? string? modf)
     (source-path modf ".ss" settings))
    ([gxc: modf . opts]
     (source-path modf ".ss" settings))
    ([gsc: modf . opts]
     (source-path modf ".scm" settings))
    ([ssi: modf . deps]
     (source-path modf ".ssi" settings))
    ([(or exe: static-exe: optimized-exe: optimized-static-exe:)  modf . opts]
     (source-path modf ".ss" settings))
    ([static-include: file]
     (static-file-path file settings))
    ([copy: file]
     file)
    (else
     (error "Bad buildspec" spec))))

(def (spec-inputs spec settings)
  [(spec-file spec settings)
   (spec-extra-inputs spec settings) ...
   (append-map (cut spec-inputs <> settings) (spec-submodules spec)) ...])

(def (spec-extra-inputs spec settings)
  (match spec
    ([gxc: . _] (pgetq extra-inputs: (spec-plist spec) []))
    ([gsc: . _] (pgetq extra-inputs: (spec-plist spec) []))
    (_ [])))

(def (spec-submodules spec)
  (match spec
    ([gxc: . _] (pgetq submodules: (spec-plist spec) []))
    ([ssi: _ . submodules] submodules)
    (_ [])))

(def (spec-plist spec)
  (match spec
    ([(? (cut member <> '(gxc: gsc:))) _ [plist ...] . _] plist)
    (_ [])))

(def (spec-outputs spec settings)
  (match spec
    ((? string? modf) (gxc-outputs modf #f settings))
    ([gxc: modf . opts] (gxc-outputs modf opts settings))
    ([gsc: modf . opts] [(gsc-c-path modf settings)])
    ([ssi: modf . submodules] [(library-path modf ".ssi" settings)
                               (append-map (cut spec-outputs <> settings) submodules) ...])
    ([(or exe: static-exe: optimized-exe: optimized-static-exe:) modf . opts]
     [(binary-path modf opts settings)
      (static-path modf settings)])
    ([static-include: file] [(static-file-path file settings)])
    ([copy: file] [(library-path file #f settings)])
    (else (error "unknwon buildspec" spec))))

;; (`inv_NoSilentStaleExecutable`, `inv_TransitiveBodyEditUsesFastSkipGxc`):
;; Predicate identifying executable build specs whose linked binary embeds all
;; transitive runtime `static/*.scm` products.
(def (exe-spec? spec)
  (and (pair? spec)
       (memq (car spec) '(exe: static-exe: optimized-exe: optimized-static-exe:))
       #t))

;; Outputs whose mtimes always advance on compilation (Ninja restat semantics,
;; v2): gxc.ssi/.ssxi.ss and ~0.scm/static/*.scm
;; preserve mtime under early cutoff (and exe static/*.scm preserves mtime under
;; `current-make-exe-skip-gxc?`), so freshness comparisons use the pure loader
;; `.scm` for libraries and the linked binary for executables, while `spec-outputs`
;; still verifies existence of every artifact including `static/*.scm`.
(def (spec-freshness-outputs spec settings)
  (match spec
    ((? string? modf) [(library-path modf ".scm" settings)])
    ([gxc: modf . _] [(library-path modf ".scm" settings)])
    ([(or exe: static-exe: optimized-exe: optimized-static-exe:) modf . opts]
     [(binary-path modf opts settings)])
    (else (spec-outputs spec settings))))

;; (`inv_LazyCasZeroStartupOnLibOnly`, `inv_LeaseHeldAcrossDeferredCompileJobs`):

(def (file-timestamp (file : :string))
  => :flonum
  (time->seconds (file-info-last-modification-time (file-info file))))

(def (library-timestamp/load-path (id : :symbol) (dirs : :list))
  => :flonum
  (let* ((ssi (core-resolve-library-module-path/load-path (library-symbol id) dirs))
         (ts (file-timestamp ssi))
         (ssxi (string-append (path-strip-extension ssi) ".ssxi.ss")))
    (if (file-exists? ssxi)
      (let (ts2 (file-timestamp ssxi))
        (if (> ts2 ts) ts2 ts))
      ts)))

;; (`inv_NoSilentStaleExecutable`): runtime-aware library timestamp
;; for executable freshness — computes max(.ssi, .ssxi.ss, static/<mangled>.scm)
;; across `dirs` using native `gxc#static-module-name` (Rule 4d).
(def (static-library-timestamp/load-path (id : :symbol) (dirs : :list))
  => :flonum
  (let* ((ts (library-timestamp/load-path id dirs))
         (top (module-strip-nesting id))
         (names (if (eq? top id)
                  [(string-append (gxc#static-module-name id) ".scm")]
                  [(string-append (gxc#static-module-name id) ".scm")
                   (string-append (gxc#static-module-name top) ".scm")])))
    (let lp-names ((ns names) (best ts))
      (match ns
        ([scm . rest]
         (let lp-dirs ((ds dirs))
           (match ds
             ([dir . drest]
              (let ((cand (path-expand scm (path-expand "static" dir))))
                (if (file-exists? cand)
                  (let ((t (file-timestamp cand)))
                    (lp-names rest (if (> t best) t best)))
                  (lp-dirs drest))))
             (else (lp-names rest best)))))
        (else best)))))

(def (library-timestamp (id : :symbol))
  => :flonum
  (library-timestamp/load-path id (load-path)))

(def (module-strip-nesting id)
  (let (name (symbol->string id))
    (cond
     ((string-index name #\~)
      => (lambda (ix) (string->symbol (substring name 0 ix))))
     (else id))))

(def (library-symbol id)
  (make-symbol ":" (module-strip-nesting id)))


(def (normalize-buildspec buildspec)
  (def submodules '())
  (def (get-submodules)
    (begin0 (reverse submodules) (set! submodules '())))
  (def (no-submodules spec)
    (unless (null? submodules)
      (error "incompatible sequence of build specifications" (reverse (cons spec submodules)))))
  (def (push-submodule spec)
    (set! submodules (cons spec submodules)))
  (with-list-builder (c)
    ((cut for-each <> buildspec)
     (lambda (spec)
       (case (spec-type spec)
         ((gxc:) (let (s (get-submodules))
                   (if (null? s) (c spec)
                       (c
                        (match spec
                          ([gxc: name (? pair? plist) . args]
                           [gxc: name (psetq plist submodules: (append (pgetq plist submodules:) s))])
                          ([gxc: name . args]
                           [gxc: name [submodules: s] . args])
                          ((? string? spec)
                           [gxc: spec [submodules: s]]))))))
         ((exe: static-exe: optimized-exe: optimized-static-exe:) (no-submodules spec) (c spec))
         ((gsc: static-include: copy:) (push-submodule spec))
         ((ssi:) (c (append spec (get-submodules))))
         (else (error "Unrecognized spec type" spec)))))
    (no-submodules #!eof)))

(def +shell-config-cache-mx+ (make-mutex 'shell-config-cache))
(def +shell-config-cache+ (make-hash-table))

(def (shell-config cmd . args)
  (let* ((key (cons cmd args))
         (hit (with-lock +shell-config-cache-mx+
                (lambda () (hash-ref +shell-config-cache+ key #f)))))
    (if hit
      (if (eq? (car hit) 'ok)
        (cdr hit)
        (error "Error executing config script" cmd args (cdr hit)))
      (let* ((proc (open-input-process [path: cmd arguments: args]))
             (line (unwind-protect
                     (read-line proc)
                     (with-catch void (lambda () (close-port proc)))))
             (status (with-catch (lambda (_) 1) (lambda () (process-status proc)))))
        (if (zero? status)
          (begin
            (with-lock +shell-config-cache-mx+
              (lambda () (hash-put! +shell-config-cache+ key (cons 'ok line))))
            line)
          (begin
            (with-lock +shell-config-cache-mx+
              (lambda () (hash-put! +shell-config-cache+ key (cons 'err status))))
            (error "Error executing config script" cmd args status)))))))

(def (env-ldflags)
  (cond
   ((getenv "LDFLAGS" #f)
    => (lambda (flags)
         (lambda (lib)
           (string-append flags " " lib))))
   (else
    identity)))

(def (env-cppflags)
  (cond
   ((getenv "CPPFLAGS" #f)
    => (lambda (flags)
         (lambda (more)
           (if (string-empty? more)
             flags
             (string-append flags " " more)))))
   (else
    identity)))

(def (include-gambit-sharp)
  (let* ((gambit-sharp
          (path-expand "lib/_gambit#.scm"
                       (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
         (include-gambit-sharp
          (string-append "(include \"" gambit-sharp "\")")))
    (cond
     ((gerbil-runtime-smp?)
      `("-e" "(define-cond-expand-feature|enable-smp|)"
        "-e" ,include-gambit-sharp))
     (else
      `("-e" ,include-gambit-sharp)))))


(def (gxc-outputs mod opts settings)
  [(library-path mod ".ssi" settings)
   (library-path mod ".scm" settings)
   (static-path mod settings)])

;; Single source of truth for completely purging ALL compiled & staged outputs
;; of a module `mod-rel` under `libdir` (`.ssi`, `.ssib`, `.ssxi.ss`, `.ssxi.ssb`,
;; `.scm`, ALL `.o<digits>` regardless of gaps, ALL `~*` phases & objects,
;; `.bundle-obj/`, `static/`, and optional per-module `.modlock`).
;; Used by both `bs-prune-module-outputs!` (orphan pruning) and `make-clean` (`gerbil clean`).
(def (clean-module-libdir-outputs! libdir mod-rel (remove-lock? #f) (verbose? #f))
  (let* ((lib-target (path-expand mod-rel libdir))
         (lib-dir (path-directory lib-target))
         (base (path-strip-directory lib-target))
         (stage-dir (path-expand ".bundle-obj" libdir))
         (stage-target (path-expand mod-rel stage-dir))
         (stage-parent (path-directory stage-target))
         (static-dir (path-expand "static" libdir))
         (flat (string-join (string-split mod-rel #\/) "__"))
         (lock-path (module-commit-lock-path lib-target)))
    (def (unlink-dir-matches! dir stem suffixes tilde-prefix? include-obj?)
      (when (and (string? dir) (file-exists? dir) (eq? (file-type dir) 'directory))
        (let ((tilde (string-append stem "~")))
          (for-each
            (lambda (name)
              (when (or (and tilde-prefix? (string-prefix? tilde name))
                        (and include-obj?
                             (let-values (((s n) (parse-any-compiled-object-filename name)))
                               (and n (string=? s stem))))
                        (ormap (lambda (sfx) (string=? name (string-append stem sfx))) suffixes))
                (let ((full (path-expand name dir)))
                  (with-catch void
                    (lambda ()
                      (when (file-exists? full)
                        (when verbose? (displayln "... remove " full))
                        (delete-file-or-directory full #t)))))))
            (with-catch (lambda (_) '())
              (lambda () (directory-files [path: dir ignore-hidden: 'dot-and-dot-dot])))))))
    (with-module-commit-lock! lock-path
      (lambda ()
        (unlink-dir-matches! lib-dir base '(".ssi" ".ssib" ".ssxi.ss" ".ssxi.ssb" ".scm") #t #t)
        (unlink-dir-matches! stage-parent base '(".c" ".o" ".d" ".opt-sig" ".ldd") #t #f)
        (unlink-dir-matches! static-dir flat '(".scm" ".c" ".o") #f #f)))
    (let ((legacy-lock (path-expand (string-append "." base ".modlock") lib-dir)))
      (when (and remove-lock? (file-exists? legacy-lock))
        (with-catch void (lambda () (delete-file legacy-lock)))))))

(def (gsc-compile-opts opts)
  (match opts
    ([[plist ...] . rest] (listify rest))
    (_ (listify opts))))

;; TODO: split that (and more?) into many action. See :gerbil/compiler/driver

(def (gsc-libpath mod settings)
  (def libdir-prefix (settings-libdir-prefix settings))
  (cond
   ((string-rindex mod #\/) => (lambda (ix) (path-expand (substring mod 0 ix) libdir-prefix)))
   (else libdir-prefix)))

(def (gsc-base mod)
  (cond
   ((string-rindex mod #\/)
    => (lambda (ix) (substring mod (fx1+ ix) (string-length mod))))
   (else mod)))

(def (gsc-c-path modf settings)
  (def mod (path-strip-extension modf))
  (def libpath (gsc-libpath mod settings))
  (def base (gsc-base mod))
  (let lp ((n 1) (cpath #f))
    (let (next (path-expand (string-append base ".o" (number->string n))
                            libpath))
      (if (file-exists? next)
        (lp (fx1+ n) next)
        cpath))))


(def (gerbil-gsc)
  (getenv "GERBIL_GSC" default-gambit-gsc))
(def (gerbil-gxc)
  (getenv "GERBIL_GXC" default-gerbil-gxc))


(def (source-path mod ext settings)
  (path-expand (path-default-extension mod ext) (settings-srcdir settings)))

(def (library-path mod ext settings)
  (path-expand (path-force-extension mod ext) (settings-libdir-prefix settings)))

(def (binary-path mod opts settings)
  (let* ((bindir (settings-bindir settings))
         (_ (unless bindir (error "bindir must be specified")))
         (bin
          (cond
           ((pgetq bin: opts))
           ((string-rindex mod #\/)
            => (lambda (ix) (substring mod (fx1+ ix) (string-length mod))))
           (else mod)))
         (bin
          (if (string-empty? (path-extension bin))
            bin
            (path-strip-extension bin))))
    (path-expand bin bindir)))

(def (static-path mod settings)
  (let* ((libdir (settings-libdir settings))
         (staticdir (path-expand "static" libdir))
         (mod (prefix/ (settings-prefix settings) mod))
         (base (string-join (string-split mod #\/) "__"))
         (scm (path-force-extension base ".scm")))
    (path-expand scm staticdir)))

(def (static-file-path file settings)
  (let* ((libdir (settings-libdir settings))
         (staticdir (path-expand "static" libdir))
         (filename (path-strip-directory file)))
    (path-expand filename staticdir)))

;; lib: library to ask configuration for
;; args: [<arg> ...]
;;  <arg>: additionnal arguments to pass to pkg-config
(def (pkg-config lib . args)
  (apply shell-config "pkg-config" "--silence-errors" lib args))

;; calls pkg-config in order to return `ld-options`.
;;
;; libs: [<lib> ...]
;;  <lib>: library to get ld-options for
(def (pkg-config-libs . libs)
  (string-join (map (lambda (l) (pkg-config l "--libs")) libs) " "))

;; calls pkg-config in order to return `cc-options`.
;;
;; libs: [<lib> ...]
;;  <lib>: library to get cc-options for
(def (pkg-config-cflags . libs)
  (string-join (map (lambda (l) (pkg-config l "--cflags")) libs) " "))

;; tries pkg-config-libs with fallback to env-ldflags
(def (ldflags lib flags)
  (try
   (pkg-config-libs lib)
   (catch (e)
     ((env-ldflags) flags))))

;; tries pkg-confg-cflags with fallback to env-cppflags
(def (cppflags lib flags)
  (try
   (pkg-config-cflags lib)
   (catch (e)
     ((env-cppflags) flags))))

;; appends flags together; useful for -cc-options and -ld-options
(def (append-options . opts)
  (let (opts (filter (? (not string-empty?)) opts))
    (string-join opts " ")))

;; temporarily sets the load-path
(def (with-cons-load-path thunk path)
  (let (current-load-path (load-path))
    (dynamic-wind
        (cut add-load-path! path)
        thunk
        (cut set-load-path! current-load-path))))

(def (enable-shared?)
  (member "--enable-shared" (string-split (configure-command-string) #\')))

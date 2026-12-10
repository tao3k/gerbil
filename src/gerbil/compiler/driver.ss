;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler compilation methods
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import "../expander"
        "../runtime/error"
        "base"
        "compile"
        "optimize-base"
        "optimize")
(export compile-module compile-exe gsc-compile-object
        gsc-compile-to-c gsc-link-flat gsc-link-incremental gsc-link-native-stats
        gsc-exe-static-dedup-stats
        gambuild-obj-config
        gsc-resolve-fast-o0-cc-plan gsc-fast-o0-cc-sig
        gsc-dynamic-cc-tier gsc-dynamic-cc-opts gsc-codegen-mode gsc-skip-phi-native?
        gsc-resolve-fast-runtime-flag gsc-skip-runtime-native?
        scm-code-has-foreign? scm-file-has-foreign-forms?
        emit-scm-code files-byte-equal? files-byte-equal-ignoring-timestamp? u8vector-range-equal?
        runtime-native-output-fresh?
        emit-compiled-ssib!
        emit-compiled-ssxib!
        gsc-compile-dynamic-file gsc-submit-dynamic-file-jobs!
        gsc-worker-pool-shutdown!
        gsc-worker-pool-cap gsc-worker-pool-active-count gsc-worker-pool-recycle-count
        extract-pure-loader-deps shared-static-std0-name
        parse-cc-depfile extract-abi-cc-flags exe-link-table-cc-opts
        active-dynamic-stage-obj-jobs
        builtin-static-rel? bundle-only-gerbil-rel?
        call-with-compilation-output read-compilation-output execute-compilation-output
        current-compilation-output)

(extern namespace: #f
  gerbil-path create-temporary-directory
  __runtime-mx-lock-into! __runtime-mx-unlock-if-held!
  __runtime-cv-wait! __runtime-cv-broadcast!) ;; needed until bootstrap re-generated

(def default-gerbil-gsc
  (path-expand "gsc" (path-expand "bin" (path-expand "~~"))))
(def default-gerbil-gcc "gcc")
(def default-gerbil-ar "ar")

(def +driver-mutex+ (make-mutex 'compiler/driver))
(defrules with-driver-mutex ()
  ((_ expr)
   (with-lock +driver-mutex+ (lambda () expr))))

(def +fs-mutex+ (make-mutex 'compiler/fs))
(def (ensure-directory* dir)
  (unless (file-exists? dir)
    (with-lock +fs-mutex+ (lambda () (create-directory* dir)))))

(def (compile-timestamp)
  (inexact->exact (floor (time->seconds (current-time)))))

(def (compile-timestamp-nanos)
  (time->seconds (current-time)))

(def scheme-file-settings '(permissions: #o644 char-encoding: UTF-8 eol-encoding: lf))

;; Optional two-phase compilation recording: when active, Scheme emission records
;; generated files and gsc commands to a manifest file so native compilation can
;; run after the frontend process exits and releases its expander heap.
(def current-compilation-output (make-parameter #f))

(def (record-compilation-file! path)
  (alet (output (current-compilation-output))
    (let* ((path (path-expand path))
           (info (file-info path)))
      (with-lock (vector-ref output 0)
        (lambda ()
          (hash-put! (vector-ref output 1) path
            [(file-info-size info)
             (time->seconds (file-info-last-modification-time info))]))))))

(def (call-with-compilation-output path thunk)
  (when (or (current-compilation-output)
            (file-exists? path)
            (file-exists? (string-append path ".tmp")))
    (error "Compilation output requires a fresh, non-nested path" path))
  (let* ((tmp-path (string-append path ".tmp"))
         (renamed? #f)
         (output (vector (make-mutex 'compiler/output)
                         (make-hash-table)
                         []
                         (make-hash-table)))
         (result (parameterize ((current-compilation-output output))
                   (thunk))))
    (unwind-protect
      (begin
        (with-output-to-file [path: tmp-path permissions: #o600
                              char-encoding: 'UTF-8 eol-encoding: 'lf]
          (lambda ()
            (write ['compilation-output
                    ['files (hash->list (vector-ref output 1)) ...]
                    ['gsc (reverse (vector-ref output 2)) ...]])
            (newline)))
        (rename-file tmp-path path)
        (set! renamed? #t))
      (when (and (not renamed?) (file-exists? tmp-path))
        (with-catch void (lambda () (delete-file tmp-path)))))
    result))

(def (read-compilation-output path)
  (let (data (call-with-input-file path
               (lambda (port)
                 (let (data (read port))
                   (unless (eof-object? (read port))
                     (error "Trailing compilation output data" path))
                   data))))
    (match data
      (['compilation-output ['files . files] ['gsc . jobs]]
       (def inputs (make-hash-table))
       (for-each
        (lambda (entry)
          (match entry
            ([file size stamp]
             (unless (and (string? file) (integer? size) (>= size 0)
                          (real? stamp) (file-exists? file))
               (error "Missing compilation product" entry))
             (let (info (file-info file))
               (unless (and (= size (file-info-size info))
                            (= stamp (time->seconds (file-info-last-modification-time info))))
                 (error "Changed compilation product" file)))
             (hash-put! inputs file #t))
            (_ (error "Invalid compilation product" entry))))
        files)
       (for-each
        (lambda (job)
          (match job
            ([program cwd input phi? args environment]
             (unless (and (string? program) (equal? program (gerbil-gsc))
                          (string? cwd) (file-exists? cwd)
                          (string? input) (hash-get inputs input)
                          (boolean? phi?) (pair? args) (list? args)
                          (andmap string? args)
                          (list? environment) (andmap string? environment)
                          (parameterize ((current-directory cwd))
                            (equal? (path-expand (last args)) input)))
               (error "Invalid native compilation job" job)))
            (_ (error "Invalid native compilation job" job))))
        jobs)
       data)
      (_ (error "Invalid compilation output" path)))))

(def (execute-compilation-output path (parallel? #t))
  (match (read-compilation-output path)
    (['compilation-output _ ['gsc . jobs]]
     ;; Claim this manifest once so a failed run is not replayed silently.
     (let* ((claim (string-append path ".native"))
            ;; Schedule largest .scm inputs first under parallel builds (LPT)
            ;; so heavy modules start immediately instead of forming a tail.
            (ordered-jobs
             (if parallel?
               (map car
                    (list-sort
                     (lambda (a b) (> (cdr a) (cdr b)))
                     (map (lambda (job)
                            (let ((input (caddr job)))
                              (cons job
                                    (with-catch (lambda (_) 0)
                                      (lambda () (file-info-size (file-info input)))))))
                          jobs)))
               jobs)))
       (create-directory claim)
       (unwind-protect
         (begin
           (for-each
            (lambda (job)
              (match job
                ([program cwd input phi? args environment]
                 (parameterize ((current-directory cwd))
                   (if parallel?
                     (gsc-submit-dynamic-file-jobs! program input phi? args environment)
                     (gsc-compile-dynamic-file program input phi? args environment))))))
            ordered-jobs)
           (when parallel?
             (execute-pending-compile-jobs!)))
         (gsc-worker-pool-shutdown!))
       (call-with-output-file (path-expand "complete" claim)
         (lambda (port)
           (write ['native-compilation-complete (length jobs)] port)
           (newline port)))))))

(def +atomic-tmp-mx+ (make-mutex 'compiler/atomic-tmp))
(def +atomic-tmp-seq+ 0)

(def (next-atomic-tmp-path path)
  (let (n (with-lock +atomic-tmp-mx+
            (lambda ()
              (set! +atomic-tmp-seq+ (fx1+ +atomic-tmp-seq+))
              +atomic-tmp-seq+)))
    (string-append path ".tmp." (number->string (##os-getpid)) "." (number->string n))))

(def (files-byte-equal? path-a path-b)
  (and (file-exists? path-a)
       (file-exists? path-b)
       (= (file-info-size (file-info path-a))
          (file-info-size (file-info path-b)))
       (call-with-input-file path-a
         (lambda (pa)
           (call-with-input-file path-b
             (lambda (pb)
               (let ((buf-a (make-u8vector 65536))
                     (buf-b (make-u8vector 65536)))
                 (let lp ()
                   (let ((na (read-subu8vector buf-a 0 65536 pa))
                         (nb (read-subu8vector buf-b 0 65536 pb)))
                     (cond
                      ((not (fx= na nb)) #f)
                      ((fxzero? na) #t)
                      ((fx= na 65536)
                       (if (##equal? buf-a buf-b)
                         (lp)
                         #f))
                      (else
                       (let ()
                         (declare (not safe))
                         (let cmp ((i 0))
                           (cond
                            ((##fx>= i na) (lp))
                            ((##fx= (##u8vector-ref buf-a i) (##u8vector-ref buf-b i))
                             (cmp (##fx+ i 1)))
                            (else #f)))))))))))))))

;; Atomically emit a Scheme file via temp file + rename so concurrent SMP
;; readers never observe a truncated or partially-written file (v2).
(def (with-output-to-scheme-file path fun)
  (let ((tmp (next-atomic-tmp-path path))
        (moved? #f))
    (unwind-protect
      (let (res (with-output-to-file [path: tmp . scheme-file-settings] fun))
        (rename-file tmp path #t)
        (set! moved? #t)
        (record-compilation-file! path)
        res)
      (when (and (not moved?) (file-exists? tmp))
        (with-catch void (lambda () (delete-file tmp)))))))

;; Chez/Buck2 value-based early cutoff atomic writer (v2):
;; writes to a temp file, compares bytes against the existing target, and
;; preserves the existing file's mtime when bytes match (unless force-replace?).
;; Returns #t if the target's content changed (or did not previously exist), #f otherwise.
(def (with-output-to-scheme-file/if-changed path fun (force-replace? #f) (always-replace? #f))
  (let ((tmp (next-atomic-tmp-path path))
        (done? #f))
    (unwind-protect
      (begin
        (with-output-to-file [path: tmp . scheme-file-settings] fun)
        (let (same? (and (file-exists? path) (files-byte-equal? tmp path)))
          (cond
           ((and same? (not force-replace?) (not always-replace?))
            (delete-file tmp)
            (set! done? #t)
            (record-compilation-file! path)
            #f)
           (else
            (rename-file tmp path #t)
            (set! done? #t)
            (record-compilation-file! path)
            (not same?)))))
      (when (and (not done?) (file-exists? tmp))
        (with-catch void (lambda () (delete-file tmp)))))))

(def +gerbil-gsc+
  (delay-atomic (getenv "GERBIL_GSC" default-gerbil-gsc)))
(def (gerbil-gsc)
  (force +gerbil-gsc+))

(def +gerbil-gcc+
  (delay-atomic (getenv "GERBIL_GCC" default-gerbil-gcc)))
(def (gerbil-gcc)
  (force +gerbil-gcc+))

(def +gerbil-ar+
  (delay-atomic (getenv "GERBIL_AR" default-gerbil-ar)))
(def (gerbil-ar)
  (force +gerbil-ar+))

(def (gerbil-rpath gerbil-libdir)
  (string-append
   (if (compiler-os-darwin?) "-Wl,-rpath," "-Wl,-rpath=")
   gerbil-libdir))

(def compiler-obj-suffix
  (if (compiler-os-visualc?) ".obj" ".o"))

; generates an `include` form for use in a source code, gsc's -e option etc.
; It takes care of windows paths where we need to escape the path.
; e.g. (displayln (include-source "d:\\gerbil\\mycode.scm")) should print
; (include "d:\\gerbil\\mycode.scm")
; instead of:
; (include "d:\gerbil\mycode.scm")
; which results in an error:
; *** ERROR -- Invalid escaped character: #\g
(def (include-source path)
  (string-append "(include " (object->string path) ")"))

(def gerbil-runtime-modules
  '("gerbil/runtime/gambit"
    "gerbil/runtime/util"
    "gerbil/runtime/table"
    "gerbil/runtime/control"
    "gerbil/runtime/system"
    "gerbil/runtime/c3"
    "gerbil/runtime/mop"
    "gerbil/runtime/mop-system-classes"
    "gerbil/runtime/error"
    "gerbil/runtime/interface"
    "gerbil/runtime/hash"
    "gerbil/runtime/thread"
    "gerbil/runtime/syntax"
    "gerbil/runtime/eval"
    "gerbil/runtime/repl"
    "gerbil/runtime/loader"
    "gerbil/runtime/init"
    "gerbil/runtime"))

(def (delete-directory* dir)
  (delete-file-or-directory dir #t))

(def (compile-module srcpath (opts []))
  (unless (string? srcpath)
    (raise-compile-error "Invalid module source path" srcpath))

  (let* ((outdir      (pgetq output-dir: opts))
         (invoke-gsc? (pgetq invoke-gsc: opts))
         (fast-runtime? (if (memq fast-runtime: opts)
                          (pgetq fast-runtime: opts)
                          (current-compile-fast-runtime)))
         (target      (or (pgetq target: opts) 'C))
         (gsc-options (append
		       ["-target" (symbol->string target)]
		       (or (pgetq gsc-options: opts) [])))
         (keep-scm?   (pgetq keep-scm: opts))
         (verbosity   (pgetq verbose: opts))
         (optimize    (pgetq optimize: opts))
         (debug       (pgetq debug: opts))
         (gen-ssxi    (pgetq generate-ssxi: opts))
         (parallel?   (pgetq parallel: opts)))

    (when outdir
      (ensure-directory* outdir))
    (when optimize
      (optimizer-info-init!))
    (parameterize ((current-compile-output-dir outdir)
                   (current-compile-invoke-gsc invoke-gsc?)
                   (current-compile-fast-runtime fast-runtime?)
                   (current-compile-gsc-options gsc-options)
                   (current-compile-keep-scm keep-scm?)
                   (current-compile-verbose verbosity)
                   (current-compile-optimize optimize)
                   (current-compile-debug debug)
                   (current-compile-generate-ssxi gen-ssxi)
                   (current-compile-timestamp (compile-timestamp))
                   (current-compile-context `((compile-module ,srcpath)))
                   (current-compile-identifiers (make-bound-identifier-table))
                   (current-compile-parallel parallel?)
                   (current-compilation-target target)
                   (current-expander-compiling? #t))
      (verbose "compile " srcpath)
      (compile-top-module (import-module srcpath)))))

(def (compile-exe srcpath (opts []))
  (unless (string? srcpath)
    (raise-compile-error "Invalid module source path" srcpath))

  (let* ((outdir      (pgetq output-dir: opts))
         (invoke-gsc? (pgetq invoke-gsc: opts))
         (fast-runtime? (if (memq fast-runtime: opts)
                          (pgetq fast-runtime: opts)
                          (current-compile-fast-runtime)))
         (target      (or (pgetq target: opts) 'C))
         (gsc-options (append
		       ["-target" (symbol->string target)]
		       (or (pgetq gsc-options: opts) [])))
         (keep-scm?   (pgetq keep-scm: opts))
         (optimize    (if (memq optimize: opts) (pgetq optimize: opts) #t))
         (verbosity   (pgetq verbose: opts))
         (debug       (pgetq debug: opts))
         (parallel?   (pgetq parallel: opts)))
    (when outdir
      (ensure-directory* outdir))
    (parameterize ((current-compile-output-dir outdir)
                   (current-compile-invoke-gsc invoke-gsc?)
                   (current-compile-fast-runtime #f)
                   (current-compilation-target target)
                   (current-compile-gsc-options gsc-options)
                   (current-compile-keep-scm keep-scm?)
                   (current-compile-optimize optimize)
                   (current-compile-verbose verbosity)
                   (current-compile-debug debug)
                   (current-compile-timestamp (compile-timestamp))
                   (current-compile-context `((compile-exe ,srcpath)))
                   (current-compile-identifiers (make-bound-identifier-table))
                   (current-compile-parallel parallel?)
                   (current-expander-compiling? #t))
      (verbose "compile exe " srcpath)
      (compile-executable-module (import-module srcpath) opts))))

(def (compile-executable-module ctx opts)
  (if (pgetq full-program-optimization: opts)
    (compile-executable-module/full-program-optimization ctx opts)
    (compile-executable-module/separate ctx opts)))

(def (executable-builtin-modules ctx (deps (find-runtime-module-deps ctx)))
  (append gerbil-runtime-modules
          (map (lambda (mod) (symbol->string (expander-context-id mod)))
               (cons ctx deps))))

(def (compile-executable-module/separate ctx opts)
  (def (generate-stub builtin-modules (preload-modules []))
    (let (mod-main (find-runtime-symbol ctx 'main))
      (write `(define builtin-modules (quote ,builtin-modules)))
      (write `(define (gerbil-main)
                (with-unwind-protect
                 (lambda ()
                   (gerbil-runtime-init! builtin-modules)
                   (apply ,mod-main (cdr (command-line))))
                 (lambda ()
                   (with-catch void (lambda () (force-output (current-output-port))))
                   (with-catch void (lambda () (force-output (current-error-port))))))))
      (for-each (lambda (mod)
                  (write `(##load-module (quote ,mod)))
                  (newline))
                preload-modules)
      (write '(gerbil-main))
      (newline)))

  (def (get-libgerbil-ld-opts gerbil-libdir)
    (call-with-input-file (path-expand "libgerbil.ldd" gerbil-libdir) read))

  (def (userlib-module? ctx)
    (and (not (exclude-module? ctx))
         (not (libgerbil-module? ctx))))

  (def (libgerbil-module? ctx)
    (let (id-str (symbol->string (expander-context-id ctx)))
      (and (not (exclude-module? id-str))
           (or (string-prefix? "gerbil/" id-str)
               (string-prefix? "std/" id-str))
           ;; Only treat a gerbil/* or std/* module as prebuilt in libgerbil
           ;; when its installed static .c and .o exist and are up to date;
           ;; tool modules and local overrides compile as normal dependencies.
           (let* ((home (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
                  (scm (find-static-module-file ctx))
                  (installed (path-expand
                              (string-append (static-module-name (expander-context-id ctx)) ".scm")
                              (path-expand "lib/static" home)))
                  (c (replace-extension-with-c scm))
                  (o (replace-extension-with-object scm)))
             (and (file-exists? installed)
                  (file-exists? c)
                  (file-exists? o)
                  (equal? (path-normalize scm) (path-normalize installed))
                  (not (file-newer? scm c))
                  (not (file-newer? c o)))))))

  (def (exclude-module? ctx-or-str)
    (let (str (if (string? ctx-or-str)
                ctx-or-str
                (symbol->string (expander-context-id ctx-or-str))))
      (string-prefix? "gerbil/core" str)))

  (def (not-file-empty? path)
    (not (file-empty? path)))

  (def (fold-libgerbil-runtime-scm gerbil-staticdir libgerbil-scm)
    (let (gerbil-runtime-scm
          (map (lambda (rtm)
                 (path-expand
                  (string-append
                   (string-join (string-split rtm #\/) "__")
                   ".scm")
                  gerbil-staticdir))
               gerbil-runtime-modules))
      (remove-duplicates (append gerbil-runtime-scm libgerbil-scm))))

  (def (remove-duplicates strlst)
    (let ((seen (make-hash-table)))
      (let loop ((rest strlst) (result []))
        (match rest
          ([path . rest]
           (if (hash-get seen path)
             (loop rest result)
             (begin
               (hash-put! seen path #t)
               (loop rest (cons path result)))))
          (else (reverse! result))))))

  (def (compile-stub output-scm output-bin)
    (let* ((gerbil-home      (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
           (gerbil-libdir    (path-expand "lib" gerbil-home))
           (gerbil-staticdir (path-expand "static" gerbil-libdir))
           (deps             (find-runtime-module-deps ctx))
           (libgerbil-deps   (filter libgerbil-module? deps))
           (libgerbil-scm    (map find-static-module-file libgerbil-deps))
           (libgerbil-scm    (fold-libgerbil-runtime-scm gerbil-staticdir libgerbil-scm))
           (libgerbil-c      (map replace-extension-with-c libgerbil-scm))
           (libgerbil-o      (map replace-extension-with-object libgerbil-scm))
           (src-deps         (filter userlib-module? deps))
           (src-dep-pairs    (filter-map
                               (lambda (dep)
                                 (let ((scm (find-static-module-file dep)))
                                   (and (not-file-empty? scm)
                                        (cons dep (path-expand scm)))))
                               src-deps))
           (src-bin-scm      (path-expand (find-static-module-file ctx)))
           (src-all-pairs    (append src-dep-pairs [(cons ctx src-bin-scm)]))
           (output-bin       (path-expand output-bin))
           (output-scm       (path-expand output-scm))
           (output-c         (replace-extension-with-c output-scm))
           (output-o         (replace-extension-with-object output-scm))
           (output_-c        (replace-extension output-scm "_.c"))
           (output_-o        (replace-extension output-scm (string-append "_" compiler-obj-suffix)))
           (gsc-link-opts    (gsc-link-options))
           (exe-cc-opts      (gsc-cc-options static: #f))
           (gsc-static-opts  (gsc-static-include-options gerbil-staticdir))
           (output-ld-opts   (gcc-ld-options))
           (libgerbil-ld-opts (get-libgerbil-ld-opts gerbil-libdir))
           (install-libdir   (path-expand "lib" (or (getenv "GERBIL_PREFIX" #f) gerbil-home)))
           (libgerbil_-c     (path-expand "libgerbil_.c" gerbil-libdir))
           (libgerbil-shlib  (path-expand (if (compiler-os-darwin?) "libgerbil.dylib" "libgerbil.so")
                                          gerbil-libdir))
           (shared-libgerbil?
            (and (gerbil-enable-shared?)
                 (not (member "-static" output-ld-opts))
                 (file-exists? libgerbil_-c)
                 (file-exists? libgerbil-shlib)))
;; (`inv_FlagAndStaticLinkSound`, `inv_ZeroTornStageRead`,
           ;; `inv_PreloadRefMatchesLinkedObject`, `inv_ZeroDuplicateCompileOnMatchingStage`):
           ;; Reuse staged `.bundle-obj/<rel>~0.{c,o}` (in-flight DAG handles OR verified
           ;; on-disk objects) for dynamic shared-libgerbil executables whenever normalized
           ;; `(cc-opts, link-opts, cc-cfg)` and `-MD -MF` headers match identically.
           (allow-shared-stage?
            (and (current-compile-invoke-gsc)
                 shared-libgerbil?
                 (not (member "-static" output-ld-opts))
                 (let ((cc-flags (flatten-gsc-cc-options exe-cc-opts)))
                   (or (not cc-flags) (not (member "-Bstatic" cc-flags))))))
           (exe-cc-cfg       (and allow-shared-stage? (gambuild-obj-config (gerbil-gsc) #f)))
           (exe-obj-sig      (and allow-shared-stage?
                                  (gsc-dynamic-obj-sig exe-cc-opts gsc-link-opts exe-cc-cfg)))
           (parallel-mode?   (and (current-compile-parallel) #t))
;; Identify the executable's own package `libdir` so
           ;; `resolve-exe-shared-stage` enforces strict `(cc, link, cc-cfg)` matching
           ;; on same-package & entry modules while allowing ABI-verified precompiled
           ;; `.bundle-obj/*.o` reuse for external library packages in other `libdir`s.
           (own-libdir
            (let ((cur-bl (current-compile-bundle-libdir)))
              (if (and (string? cur-bl) (file-exists? cur-bl))
                (path-expand "" (path-normalize (path-expand cur-bl)))
                (let* ((sdir (path-strip-trailing-directory-separator (path-directory src-bin-scm)))
                       (pdir (and (equal? (path-strip-directory sdir) "static")
                                  (path-directory sdir))))
                  (and pdir (file-exists? pdir)
                       (path-expand "" (path-normalize pdir)))))))
           (shared-hits
            (map (lambda (pair)
                   (resolve-exe-shared-stage (car pair) (cdr pair) exe-obj-sig
                                             allow-shared-stage? parallel-mode?
                                             own-libdir (eq? (car pair) ctx)))
                 src-all-pairs))
           (rpaths
            (if (gerbil-enable-shared?)
              (remove-duplicates
               [(gerbil-rpath (if (compiler-os-darwin?) "@loader_path/../lib" "$ORIGIN/../lib"))
                (gerbil-rpath install-libdir)
                (gerbil-rpath gerbil-libdir)])
              []))
           (builtin-modules
            (remove-duplicates (executable-builtin-modules ctx deps))))

      (def (compile-obj scm-path c-path (depfile #f) (link-table? #f))
        (let (o-path (replace-extension c-path compiler-obj-suffix))
          (let* ((lock (string-append o-path ".lock"))
                 (locked #f)
                 (unlock
                  (lambda ()
                    (when locked
                      (let ((p locked))
                        (unwind-protect
                          (with-catch void (lambda () (close-port p)))
                          (begin
                            (with-catch void (lambda () (delete-file lock)))
                            (set! locked #f))))))))
            (unwind-protect
              (begin
                (let retry ()
                  (if (file-exists? lock)
                    (begin
                      (thread-sleep! .01)
                      (retry))
                    (begin
                      (let ((p (with-catch
                                (lambda (e)
                                  (if (file-exists-exception? e)
                                    #f
                                    (raise e)))
                                (cut open-file [path: lock create: #t]))))
                        (let ()
                          (declare (not interrupts-enabled))
                          (set! locked p)))
                      (unless locked
                        (thread-sleep! .01)
                        (retry)))))
                (when (or (not (file-exists? o-path))
                          (not scm-path)
                          (file-newer? scm-path o-path))
                  (let* ((raw-cc-opts (gsc-cc-options static: #f))
                         (gsc-cc-opts (if link-table?
                                        (exe-link-table-cc-opts raw-cc-opts)
                                        raw-cc-opts)))
                    (gsc-compile-object (gerbil-gsc)
                                        c-path
                                        [gsc-cc-opts ... gsc-static-opts ...]
                                        #f
                                        depfile))))
              (unlock)))))

      (ensure-directory* (path-directory output-bin))
      (let* ((plan-refs (map (lambda (pair hit)
                               (if hit
                                 (vector-ref hit 3)
                                 (path-strip-directory (path-strip-extension (cdr pair)))))
                             src-all-pairs shared-hits))
             (preload-modules
              (if shared-libgerbil?
                (map string->symbol
                     (append (map (lambda (scm)
                                    (path-strip-directory (path-strip-extension scm)))
                                  libgerbil-scm)
                             plan-refs))
                [])))
        (with-output-to-scheme-file output-scm
                                    (cut generate-stub builtin-modules preload-modules)))
      (when (current-compile-invoke-gsc)
        ;; Emit non-prebuilt module C/object files into a private temp directory
        ;; so parallel executable builds do not race and installed static .scm
        ;; files (such as tools modules) can be compiled from read-only prefixes.
        (let* ((obj-cache (pgetq exe-obj-cache: opts))
               (obj-lookup (cond ((vector? obj-cache) (vector-ref obj-cache 0))
                                 ((pair? obj-cache) (car obj-cache))
                                 (else #f)))
               (obj-commit (cond ((vector? obj-cache) (vector-ref obj-cache 1))
                                 ((pair? obj-cache) (cdr obj-cache))
                                 (else #f)))
               (obj-batch  (and (vector? obj-cache)
                                (fx>= (vector-length obj-cache) 3)
                                (vector-ref obj-cache 2)))
               (link-lookup (and (vector? obj-cache)
                                 (fx>= (vector-length obj-cache) 5)
                                 (vector-ref obj-cache 3)))
               (link-commit (and (vector? obj-cache)
                                 (fx>= (vector-length obj-cache) 5)
                                 (vector-ref obj-cache 4)))
               (exe-link-lookup (and (vector? obj-cache)
                                     (fx>= (vector-length obj-cache) 7)
                                     (vector-ref obj-cache 5)))
               (exe-link-commit (and (vector? obj-cache)
                                     (fx>= (vector-length obj-cache) 7)
                                     (vector-ref obj-cache 6)))
;; (`inv_ZeroStaleOrTornExeObjHit`): bind exact Gambit CC/CFLAGS
               ;; config (`gambuild-obj-config`) into `obj-cc-sig` so compiler/flag shifts
               ;; always invalidate cached `.o` objects.
               (obj-cc-sig (and obj-cache
                                (let ((cc-cfg (or exe-cc-cfg (gambuild-obj-config (gerbil-gsc) #f))))
                                  (list [exe-cc-opts ... gsc-static-opts ...] cc-cfg))))
               (private (create-temporary-directory
                         [path: (string-append output-scm ".objects") permissions: #o700]))
               (resolved-plan
                (map (lambda (pair hit)
                       (let ((scm (cdr pair)))
                         (if hit
                           (vector 'shared scm (vector-ref hit 1) (vector-ref hit 2)
                                   (vector-ref hit 3) (vector-ref hit 4) (vector-ref hit 5))
                           (let* ((c (path-expand (path-strip-directory
                                                   (replace-extension-with-c scm))
                                                  private))
                                  (o (replace-extension-with-object c))
                                  (ref (path-strip-directory (path-strip-extension scm))))
                             (vector 'fallback scm c o ref #f #f)))))
                     src-all-pairs shared-hits))
               (fallback-raw
                (filter-map
                  (lambda (e)
                    (and (eq? (vector-ref e 0) 'fallback)
                         [(vector-ref e 1) (vector-ref e 2) (vector-ref e 3) (vector-ref e 4)]))
                  resolved-plan))
               (cached-flags
                (cond
                 ((null? fallback-raw) [])
                 (obj-batch
                  (obj-batch fallback-raw gsc-link-opts obj-cc-sig))
                 (obj-lookup
                  (map (lambda (item)
                         (obj-lookup (car item) (cadddr item) gsc-link-opts obj-cc-sig
                                     (cadr item) (caddr item)))
                       fallback-raw))
                 (else
                  (map (lambda (_) #f) fallback-raw))))
               (fallback-plan
                (map (lambda (item hit?)
                       [(car item) (cadr item) (caddr item) (cadddr item) (and hit? #t)])
                     fallback-raw cached-flags))
               (dedup-cc-cfg (and (current-compile-parallel)
                                  (or exe-cc-cfg (gambuild-obj-config (gerbil-gsc) #f))))
               ;; (`inv_ExeStaticSingleFlightNoDuplicateCompile`, `inv_ExeStaticDedupFlagIsolation`,
               ;; `inv_BatchDirSurvivesUntilAllLinksDone`, `inv_ZeroTornExeStaticRead`):
               ;; In parallel batches, deduplicate fallback static `.scm -> .c -> .o` jobs
               ;; across sibling `compile-exe` targets sharing identical `(scm, ref, link-opts,
               ;; cc-opts, static-opts, cc-cfg)` via batch-owned staging (`+active-exe-static-jobs+`).
               (dedup-miss-table (make-hash-table))
               (miss-plan (filter (lambda (e) (not (list-ref e 4))) fallback-plan))
               (shared-c-deps
                (filter-map (lambda (e) (and (eq? (vector-ref e 0) 'shared) (vector-ref e 5)))
                            resolved-plan))
               (shared-obj-deps
                (filter-map (lambda (e) (and (eq? (vector-ref e 0) 'shared) (vector-ref e 6)))
                            resolved-plan))
               ;; (`inv_StubCasHitSkipsStubCompile`, `inv_StubCasRefIsolation`):
               ;; Lookup `<bin>__exe.scm` -> (`output-c`, `output-o`) in exe-obj CAS, keyed by
               ;; `stub-ref` so distinct binaries never collide on `___LNK_*` symbols.
               (stub-ref (path-strip-directory (path-strip-extension output-scm)))
               (stub-hit?
                (and obj-lookup
                     (obj-lookup output-scm stub-ref gsc-link-opts obj-cc-sig output-c output-o)
                     #t))
               (link-obj-cc-sig (and obj-cc-sig (list 'link-o0 obj-cc-sig)))
               (link-hit? #f)
               ;; Single-invocation fused `cc` link compiles the tiny minimal `output_-c`
               ;; directly inside the final executable link when no link/exe CAS hooks,
               ;; `-static` flags, or `GERBIL_GCC` driver overrides are active.
               (fused-link-cc
                (if (compiler-os-visualc?)
                  #f
                  (and (not link-lookup)
                       (not link-commit)
                       (not exe-link-lookup)
                       (not exe-link-commit)
                       (not (member "-static" output-ld-opts))
                       (let* ((cfg (or exe-cc-cfg (gambuild-obj-config (gerbil-gsc) #f)))
                              (driver-override (getenv "GERBIL_GCC" #f))
                              (driver-ok? (and cfg
                                               (or (not driver-override)
                                                   (equal? (gerbil-gcc) (car cfg)))))
                              (link-cc-opts (exe-link-table-cc-opts exe-cc-opts))
                              (extra (and driver-ok?
                                          (flatten-gsc-cc-options
                                           [link-cc-opts ... gsc-static-opts ...]))))
                         (and driver-ok? extra
                              (cons (car cfg) (append (cadr cfg) extra))))))))
          (def (generate-c entry)
            (match entry
              ([scm c _ ref _]
               (gsc-compile-to-c (gerbil-gsc)
                                 ["-c" "-o" c "-module-ref" ref "-linker-name" ref
                                  gsc-link-opts ... scm]))))
          (def (compile-and-commit-obj entry)
            (match entry
              ([scm c o ref _]
               (let ((depf (and obj-commit (string-append o ".d"))))
                 (compile-obj #f c depf)
                 (when obj-commit
                   (obj-commit scm ref gsc-link-opts obj-cc-sig c o depf))))))
          (def dedup-entries
            (if (current-compile-parallel)
              (map (lambda (entry)
                     (match entry
                       ([scm _ _ ref _]
                        (let ((slot
                               (claim-exe-static-batch-entry!
                                scm ref gsc-link-opts exe-cc-opts gsc-static-opts dedup-cc-cfg
                                (lambda (shared-c shared-o)
                                  (let* ((scm-size (with-catch (lambda (_) 0)
                                                     (lambda () (file-info-size (file-info scm)))))
                                         (shared-entry [scm shared-c shared-o ref #f])
                                         (generation
                                          (add-compile-job! (cut generate-c shared-entry)
                                                            `(generate-executable-c ,shared-c)
                                                            []
                                                            scm-size))
                                         (object
                                          (add-compile-job! (cut compile-and-commit-obj shared-entry)
                                                            `(compile-executable-object ,shared-c)
                                                            [generation]
                                                            (fx* 4 (max 1 scm-size)))))
                                    (values generation object))))))
                          (hash-put! dedup-miss-table scm slot)
                          [(vector-ref slot 2) (vector-ref slot 3)]))))
                   miss-plan)
              []))
          (def plan-c
            (map (lambda (e)
                   (if (eq? (vector-ref e 0) 'shared)
                     (vector-ref e 2)
                     (let ((slot (hash-get dedup-miss-table (vector-ref e 1))))
                       (if slot (vector-ref slot 0) (vector-ref e 2)))))
                 resolved-plan))
          (def plan-o
            (map (lambda (e)
                   (if (eq? (vector-ref e 0) 'shared)
                     (vector-ref e 3)
                     (let ((slot (hash-get dedup-miss-table (vector-ref e 1))))
                       (if slot (vector-ref slot 1) (vector-ref e 3)))))
                 resolved-plan))
          (def (generate-stub-c)
            (gsc-compile-to-c (gerbil-gsc)
                              ["-c" "-o" output-c gsc-link-opts ... output-scm]))
          (def (compile-and-commit-stub-obj)
            (compile-obj #f output-c)
            (when obj-commit
              (obj-commit output-scm stub-ref gsc-link-opts obj-cc-sig output-c output-o)))
          (def (prepare-link)
            ;; (`inv_LinkCasKeyBindsAllLinkerInfo`, `inv_LinkCasHitSkipsGscLinkAndStubLinkObj`):
            ;; When `shared-libgerbil?` and the `#ifdef ___LINKER_INFO ... #else` headers of
            ;; `plan-c` + `output-c` match a cached `<bin>__exe_.o`, APFS-clone `output_-o`
            ;; directly and skip both linkfile emission and `cc -c output_-c`.
            (if (and shared-libgerbil?
                     link-lookup
                     (link-lookup libgerbil_-c plan-c output-c stub-ref
                                  gsc-link-opts link-obj-cc-sig output_-o))
              (set! link-hit? #t)
              (if shared-libgerbil?
                (gsc-link-incremental (gerbil-gsc) libgerbil_-c plan-c [output-c]
                                      output_-c gsc-link-opts)
                (gsc-link-incremental (gerbil-gsc) #f []
                                      [libgerbil-c ... plan-c ... output-c]
                                      output_-c gsc-link-opts))))
          (def (compile-and-commit-link-stub-obj)
            ;; Compile Gambit auto-generated link-table `output_-c` with `-O0`
            ;; (via `link-table? = #t`) unless satisfied by a link-CAS hit or
            ;; fused directly into `link-executable`.
            (unless (or link-hit? fused-link-cc)
              (compile-obj #f output_-c #f #t)
              (when (and shared-libgerbil? link-commit)
                (link-commit libgerbil_-c plan-c output-c stub-ref
                             gsc-link-opts link-obj-cc-sig output_-o))))
          (def (link-executable)
            (unwind-protect
              (begin
                (let ((all-objs
                       [plan-o ...
                        output-o output_-o
                        (if shared-libgerbil? [] libgerbil-o) ...])
                      (all-ld-flags
                       [output-ld-opts ...
                        rpaths ...
                        "-L" gerbil-libdir
                        (if shared-libgerbil? ["-lgerbil"] []) ...
                        "-lgambit"
                        (if shared-libgerbil? [] libgerbil-ld-opts) ...]))
                  (if (and fused-link-cc (not link-hit?))
                    (invoke (car fused-link-cc)
                            [(cdr fused-link-cc) ...
                             "-w" "-o" output-bin
                             plan-o ...
                             output-o output_-c
                             (if shared-libgerbil? [] libgerbil-o) ...
                             all-ld-flags ...])
                    ;; (`inv_ExeLinkCasExactAndSound`):
                    ;; Probe final linked executable CAS before invoking native `gcc`/`ld`.
                    (unless (and exe-link-lookup
                                 (exe-link-lookup (gerbil-gcc) all-objs all-ld-flags output-bin))
                      (invoke (gerbil-gcc)
                              ["-w" "-o" output-bin all-objs ... all-ld-flags ...])
                      (when exe-link-commit
                        (exe-link-commit (gerbil-gcc) all-objs all-ld-flags output-bin)))))
                ;; (`inv_LinkExecutableHasFreshLinkObj`): guard cleanup with
                ;; `file-exists?` because link-stub CAS hits materialize `output_-o`
                ;; directly without creating `output_-c`, and fused links omit `output_-o`.
                (for-each (lambda (f) (when (file-exists? f) (delete-file f)))
                          [output-c output_-c output-o output_-o]))
              (when (file-exists? private)
                (delete-directory* private))))
          (if (current-compile-parallel)
            (let* ((_ (register-exe-temp-dir! private))
                   (entries dedup-entries)
;; (`inv_PrepareLinkRequiresAllCAndStubC`, `inv_LinkExecutableRequiresAllObjs`)
;; & (`inv_ZeroTornStageRead`): chain `prepare-link` on all in-flight
                   ;; shared `c-job`s and `link-executable` on all in-flight shared `obj-job`s!
                   (stub-gen
                    (and (not stub-hit?)
                         (add-compile-job! generate-stub-c
                                           `(generate-executable-c ,output-c))))
                   (stub-obj
                    (and (not stub-hit?)
                         (add-compile-job! compile-and-commit-stub-obj
                                           `(compile-executable-object ,output-c)
                                           [stub-gen])))
                   (prep-deps
                    (append shared-c-deps
                            (if stub-gen
                              (cons stub-gen (map car entries))
                              (map car entries))))
                   (preparation
                    (add-compile-job! prepare-link
                                      `(prepare-executable-link ,output-bin)
                                      prep-deps))
                   (stub_-obj
                    (add-compile-job! compile-and-commit-link-stub-obj
                                      `(compile-executable-object ,output_-c)
                                      [preparation]))
                   (link-deps
                    (append shared-obj-deps
                            (map cadr entries)
                            (if stub-obj [stub-obj stub_-obj] [stub_-obj]))))
              (add-compile-job! link-executable
                                `(link-executable ,output-bin)
                                link-deps))
            (unwind-protect
              (begin
                (for-each generate-c miss-plan)
                (unless stub-hit?
                  (generate-stub-c))
                (prepare-link)
                (for-each compile-and-commit-obj miss-plan)
                (unless stub-hit?
                  (compile-and-commit-stub-obj))
                (compile-and-commit-link-stub-obj)
                (link-executable))
              (when (file-exists? private)
                (delete-directory* private))))))))

  (let* ((output-bin (compile-exe-output-file ctx opts))
         (output-scm (string-append output-bin "__exe.scm")))
    (compile-stub output-scm output-bin)))

(def (compile-executable-module/full-program-optimization ctx opts)
  (def (reset-declare)
    '(declare
       (gambit-scheme)
       (block)
       (core)
       (inline)
       (inline-primitives)
       (inlining-limit 350)
       (constant-fold)
       (lambda-lift)
       (standard-bindings)
       (extended-bindings)
       (run-time-bindings)
       (safe)
       (interrupts-enabled)
       (proper-tail-calls)
       (not generative-lambda)
       (optimize-dead-local-variables)
       (optimize-dead-definitions)
       (generic)
       (mostly-fixnum-flonum)))

  (def (generate-stub deps)
    (let ((mod-main (find-runtime-symbol ctx 'main))
          (reset-decl (reset-declare))
          (user-decl (user-declare)))
      (for-each
        (lambda (dep)
          (write '(##namespace ("")))
          (newline)
          (write reset-decl)
          (newline)
          (when user-decl
            (write user-decl)
            (newline))
          (write `(include ,dep))
          (newline))
        deps)
      (write `(define (gerbil-main)
                ;; we don't know what the tree shaker will throw out
                ;; so we cannot assume that compiled in modules are fully present
                ;; thus we initialize the runtime with an empty builtin module list
                ;; so that the user can actually load things if he needs to
                (gerbil-runtime-init! '())
                (apply ,mod-main (cdr (command-line)))))
      (write '(gerbil-main))
      (newline)))

  (def (user-declare)
    (let* ((gsc-opts (or (pgetq gsc-options: opts) []))
           (forms
            (let scan ((rest gsc-opts) (acc []))
              (match rest
                (["-prelude" text . tail]
                 (let ((port (open-input-string text)))
                   (let rlp ((acc acc))
                     (let ((expr (read port)))
                       (if (eof-object? expr)
                         (scan tail acc)
                         (rlp (cons expr acc)))))))
                ([_ . tail]
                 (scan tail acc))
                (else (reverse! acc))))))
      (let lp ((rest forms) (user-decls []))
        (match rest
          ([expr . rest]
           (match expr
             (['declare . decls]
              (lp rest (foldl cons user-decls decls)))
             (['begin . exprs]
              (lp (append exprs rest) user-decls))
             (else
              (lp rest user-decls))))
          (else
           (if (null? user-decls)
             #f
             (cons 'declare (reverse user-decls))))))))

  (def (compile-stub output-scm output-bin)
    (let* ((gerbil-home (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
           (gerbil-libdir (path-expand "lib" gerbil-home))
           (runtime (map find-static-module-file gerbil-runtime-modules))
           (gambit-sharp (path-expand "lib/_gambit#.scm" gerbil-home))
           (include-gambit-sharp (include-source gambit-sharp))
           (bin-scm (find-static-module-file ctx))
           (deps (find-runtime-module-deps ctx))
           (deps (map find-static-module-file deps))
           (deps (filter (? (not file-empty?)) deps))
           (runtime-set (let ((ht (make-hash-table)))
                          (for-each (lambda (r) (hash-put! ht r #t)) runtime)
                          ht))
           (deps (filter (lambda (f) (not (hash-get runtime-set f))) deps))
           (output-base (string-append (path-strip-extension output-scm)))
           (output-c (string-append output-base ".c"))
           (output-o (string-append output-base compiler-obj-suffix))
           (output-c_ (string-append output-base "_.c"))
           (output-o_ (string-append output-base (string-append "_" compiler-obj-suffix)))
           (gsc-link-opts (gsc-link-options))
           (gsc-cc-opts (gsc-cc-options static: #t))
           (gsc-static-opts (gsc-static-include-options (path-expand "static" gerbil-libdir)))
           (output-ld-opts (gcc-ld-options))
           (gsc-gx-macros
            (if (gerbil-runtime-smp?)
              ["-e" "(define-cond-expand-feature|enable-smp|)"
               "-e" include-gambit-sharp]
              ["-e" include-gambit-sharp]))
           (gsc-link-opts
            (append gsc-link-opts gsc-gx-macros))
           (rpath
            (gerbil-rpath gerbil-libdir))
           (default-ld-options
             (if (compiler-os-freebsd-or-netbsd?)
               ["-lutil" "-lm"]
               ["-ldl" "-lm"])))
      (ensure-directory* (path-directory output-bin))
      (with-output-to-scheme-file output-scm
        (cut generate-stub [runtime ... deps ... bin-scm]))
      (when (current-compile-invoke-gsc)
        (let ((obj-opts [gsc-cc-opts ... gsc-static-opts ...]))
          (def (prepare-link)
            (invoke (gerbil-gsc)
                    ["-link" "-o" output-c_ gsc-link-opts ... output-scm]))
          (def (compile-obj c-path)
            (gsc-compile-object (gerbil-gsc) c-path obj-opts))
          (def (link-executable)
            (invoke (gerbil-gcc)
                    ["-w" "-o" output-bin
                     output-o output-o_ output-ld-opts ...
                     (if (gerbil-enable-shared?) [rpath] []) ...
                     "-L" gerbil-libdir "-lgambit"
                     default-ld-options ...]))
          (if (current-compile-parallel)
            (let* ((preparation
                    (add-compile-job! prepare-link
                                      `(prepare-executable-link ,output-bin)))
                   (objects
                    (map (lambda (c)
                           (add-compile-job! (cut compile-obj c)
                                             `(compile-executable-object ,c)
                                             [preparation]))
                         [output-c output-c_])))
              (add-compile-job! link-executable
                                `(link-executable ,output-bin)
                                objects))
            (begin
              (prepare-link)
              (compile-obj output-c)
              (compile-obj output-c_)
              (link-executable)))))))

  (let* ((output-bin (compile-exe-output-file ctx opts))
         (output-scm (string-append output-bin "__exe.scm")))
    (compile-stub output-scm output-bin)))

(def (find-export-binding ctx id)
  (cond
   ((find (match <>
            ((module-export _ _ 0 (eq? id)) #t)
            (else #f))
          (module-context-export ctx))
    => core-resolve-module-export)
   (else #f)))

(def (find-runtime-symbol ctx id)
  (cond
   ((find-export-binding ctx id)
    => (lambda (bind)
         (unless (runtime-binding? bind)
           (raise-compile-error "export is not a runtime binding" id))
         (binding-id bind)))
   (else
    (raise-compile-error "module does not export symbol"
                         (expander-context-id ctx) id))))

(def (find-runtime-module-deps ctx)
  (def ht (make-hash-table-eq))
  (def visited (make-hash-table-eq))

  (def (import-set-template in phi)
    (let* ((src (import-set-source in))
           (iphi (fx+ phi (import-set-phi in)))
           (seen (hash-ref visited src [])))
      (if (memv iphi seen)
        []
        (begin
          (hash-put! visited src (cons iphi seen))
          (let ((imports (module-context-import src)))
            (let lp ((rest imports) (r []))
              (match rest
                ([in . rest]
                 (cond
                  ((module-context? in)
                   (if (fxzero? iphi)
                     (lp rest (cons in r))
                     (lp rest r)))
                  ((module-import? in)
                   (let (xphi (fx+ iphi (module-import-phi in)))
                     (if (fxzero? xphi)
                       (lp rest (cons (module-export-context (module-import-source in)) r))
                       (lp rest r))))
                  ((import-set? in)
                   (let (xphi (fx+ iphi (import-set-phi in)))
                     (cond
                      ((fxzero? xphi)
                       (lp rest (cons (import-set-source in) r)))
                      ((fxpositive? xphi)
                       (lp rest (foldl cons r (import-set-template in iphi))))
                      (else
                       (lp rest r)))))
                  (else
                   (lp rest r))))
                (else r))))))))

  (def (find-deps rest deps)
    (match rest
      ([hd . rest]
       (cond
        ((module-context? hd)
         (let ((id (expander-context-id hd))
               (imports (module-context-import hd)))
           (cond
            ((hash-get ht id)
             (find-deps rest deps))
            ((core-context-prelude hd)
             => (lambda (pre)
                  (let (xdeps (find-deps (cons pre imports) deps))
                    (hash-put! ht id hd)
                    (find-deps rest (cons hd xdeps)))))
            (else
             (let (xdeps (find-deps imports deps))
               (hash-put! ht id hd)
               (find-deps rest (cons hd xdeps)))))))
        ((prelude-context? hd)
         (let (id (expander-context-id hd))
           (cond
            ((hash-get ht id)
             (find-deps rest deps))
            (else
             (let (xdeps (find-deps (prelude-context-import hd) deps))
               (if (hash-get ht id)     ; imports picked up the module
                 (find-deps rest xdeps)
                 (begin
                   (hash-put! ht id hd)
                   (find-deps rest (cons hd xdeps)))))))))
        ((module-import? hd)
         (if (fxzero? (module-import-phi hd))
           (find-deps (cons (module-import-source hd) rest) deps)
           (find-deps rest deps)))
        ((module-export? hd)
         (find-deps (cons (module-export-context hd) rest) deps))
        ((import-set? hd)
         (cond
          ((fxzero? (import-set-phi hd))
           (find-deps (cons (import-set-source hd) rest) deps))
          ((fxpositive? (import-set-phi hd))
           (let (xdeps (import-set-template hd 0))
             (find-deps (foldl cons rest xdeps) deps)))
          (else
           (find-deps rest deps))))
        (else
         (error "Unexpected module import" hd))))
      (else deps)))

  (reverse
   (filter
    expander-context-id
    (find-deps
     (cond
      ((core-context-prelude ctx)
       => (lambda (pre) (cons pre (module-context-import ctx))))
      (else (module-context-import ctx)))
     []))))

(def (find-static-module-file ctx)
  (let* ((context-id
          (if (module-context? ctx)
            (expander-context-id ctx)
            (string->symbol ctx)))
         (scm (string-append (static-module-name context-id) ".scm"))
         (dirs (load-path))
         (dirs
          (let (user-libpath (getenv "GERBIL_PATH" #f))
            ;; this might have changed if we programmatically set it
            ;; can happen in tests
            (if user-libpath
              (let (user-libpath (path-expand "lib" user-libpath))
                (if (member user-libpath dirs)
                  dirs
                  (cons user-libpath dirs)))
              dirs)))
         (dirs
          (cond
           ((current-compile-output-dir)
            => (cut cons <> dirs))
           (else dirs)))
         (dirs (map (cut path-expand "static" <>) dirs)))
    (let lp ((rest dirs))
      (match rest
        ([dir . rest]
         (let (path (path-expand scm dir))
           (if (file-exists? path)
             path
             (lp rest))))
        (else
         (raise-compile-error "cannot find static module" context-id scm))))))

(def (file-empty? path)
  (zero? (file-info-size (file-info path #t))))

(def (compile-top-module ctx)
  (parameterize ((current-expander-context ctx)
                 (current-expander-phi 0)
                 (current-expander-marks [])
                 (current-compile-context-stack
                  (or (current-compile-context-stack)
                      (make-compile-context-stack)))
                 (current-compile-symbol-table
                  (make-symbol-table))
                 (current-compile-runtime-sections
                  (make-hash-table-eq))
                 (current-compile-runtime-names
                  (make-hash-table)))
    (verbose "compile " (expander-context-id ctx))
    (if (current-compile-optimize)
      (let-values (((base session opt-overlay class-overlay delta)
                    (optimizer-session-begin! ctx)))
        (parameterize ((current-compile-optimizer-info session)
                       (current-compile-optimizer-overlay opt-overlay)
                       (current-compile-class-methods-overlay class-overlay)
                       (current-compile-optimizer-delta delta))
          (optimize-module-source! ctx)
          (collect-bindings ctx)
          (compile-runtime-code ctx)
          (compile-meta-code ctx)
          (when (current-compile-generate-ssxi)
            (compile-ssxi-code ctx)))
        (optimizer-session-commit! ctx base delta session))
      (begin
        (collect-bindings ctx)
        (compile-runtime-code ctx)
        (compile-meta-code ctx)))))

(def (collect-bindings ctx)
  (apply-collect-bindings
   (module-context-code ctx)))

(def (compile-runtime-code ctx)
  (def (compile1 ctx)
    (let* ((code (module-context-code ctx))
           (rtm  (let (idstr (module-id->path-string (expander-context-id ctx)))
                   (string-append idstr "~0")))
           (rtc? (apply-find-runtime-code code))
           (ffi? (and rtc? (apply-find-foreign-code code))))
      (when rtc?
        (hash-put! (current-compile-runtime-sections) ctx rtm))
      (generate-runtime-code ctx code (and rtc? rtm) ffi?)))

  (def (context-timestamp ctx)
    (string->symbol
     (string-append (symbol->string (expander-context-id ctx))
                    "::timestamp")))

  (def (generate-runtime-code ctx code rtm ffi?)
    (let* ((runtime-code? (and rtm #t))
           (lifts (make-compile-lift-state))
           ((values runtime-code lift-defs)
            (if runtime-code?
              (parameterize ((current-expander-context ctx)
                             (current-expander-phi 0)
                             (current-compile-lift lifts)
                             (current-compile-marks (make-hash-table-eq))
                             (current-compile-identifiers (make-bound-identifier-table))
                             (current-compile-local-counter (box 0))
                             (current-compile-section 0))
                (let* ((rc (apply-generate-runtime code))
                       (ld (compile-lift-state-definitions lifts)))
                  (values rc ld)))
              (values #f #f)))
           (runtime-code
            (and runtime-code?
                 (if (null? lift-defs)
                   runtime-code
                   ['begin lift-defs ... runtime-code])))
           (runtime-code
            (and runtime-code?
                 ['begin `(define ,(context-timestamp ctx) ,(current-compile-timestamp))
                         runtime-code]))
           (loader-code
            (parameterize ((current-expander-context ctx))
              (apply-generate-loader code)))
           (loader-code
            ['begin loader-code (if runtime-code? ['load-module rtm] '(begin))])
           (scm0 (compile-output-file ctx 0 ".scm"))
           (scmrt (compile-output-file ctx #f ".scm"))
           (scms (compile-static-output-file ctx)))
      (if runtime-code?
        (compile-scm-file scm0 runtime-code #f scms (context-timestamp ctx) ffi?)
        (begin
          (with-output-to-scheme-file/if-changed scms void #f #f)))
      (parameterize ((current-compile-gsc-options #f))
        (compile-scm-file scmrt loader-code #f #f #f #f))))

  (let (all-modules (cons ctx (lift-nested-modules ctx)))
    (for-each
      (lambda (ctx)
        ;; declarations are module scoped and are not inherited by nested modules
        (parameterize ((current-compile-decls []))
          (compile1 ctx)))
      all-modules)))

;; Atomically emit a portable binary `.ssib` v2 snapshot alongside a compiled
;; `.ssi` file (`inv_PortableSsibSurvivesCopyInstall`,
;; `inv_SsibNeverReturnsStaleOrCorrupt`). Captures the exact 60-bit content
;; fingerprint `#(total-bytes h1 h2)` of the freshly written `.ssi` and
;; serializes the exact `read-all` datum list so readers achieve bit-identical
;; results across `./install.sh`, CAS restore, and APFS CoW with zero text
;; parsing overhead, failing closed by removing any stale `.ssib` on error.
(def (emit-compiled-ssib! path changed?)
  (let ((ssib-path (string-append path "b")))
    (when (file-exists? path)
      (when (or changed? (not (file-exists? ssib-path)))
        (let ((tmp (next-atomic-tmp-path ssib-path))
              (moved? #f))
          (unwind-protect
            (with-catch
             (lambda (exn)
               (if (terminated-thread-exception? exn)
                 (raise exn)
                 (when (file-exists? ssib-path)
                   (with-catch void (lambda () (delete-file ssib-path))))))
             (lambda ()
               (let* ((fp (core-file-content-fingerprint path))
                      (raw (and (vector? fp)
                                (call-with-input-source-file path
                                  (lambda (port)
                                    (if (eqv? (peek-char port) #\#)
                                      #f
                                      (read-all port read)))))))
                 (if (list? raw)
                   (let ((bytes (object->u8vector (vector 'gerbil-ssib-v2 fp raw))))
                     (call-with-output-file [path: tmp permissions: #o644]
                       (lambda (out)
                         (write-subu8vector bytes 0 (u8vector-length bytes) out)))
                     (rename-file tmp ssib-path #t)
                     (set! moved? #t))
                   (when (file-exists? ssib-path)
                     (with-catch void (lambda () (delete-file ssib-path))))))))
            (when (and (not moved?) (file-exists? tmp))
              (with-catch void (lambda () (delete-file tmp)))))))
      (when (file-exists? ssib-path)
        (record-compilation-file! ssib-path)))))

(def (compile-meta-code ctx)
  (def (compile-ssi code phi-changed?)
    (let* ((path (compile-output-file ctx #f ".ssi"))
           (prelude
            (let (super (phi-context-super ctx))
              (cond
               ((expander-context-id super) => (cut make-symbol ":" <>))
               (else ':<root>))))
           (ns (module-context-ns ctx))
           (idstr (symbol->string (expander-context-id ctx)))
           (pkg
            (cond
             ((string-rindex idstr #\/)
              => (lambda (x) (string->symbol (substring idstr 0 x))))
             (else #f)))
           (rt (hash-get (current-compile-runtime-sections) ctx)))
      (verbose "compile " path)
      (let ((changed?
             (with-output-to-scheme-file/if-changed path
               (lambda ()
                 (displayln "prelude:" " " prelude)
                 (when pkg (displayln "package:" " " pkg))
                 (displayln "namespace:" " " ns)
                 (newline)
                 (emit-scm-code code)
                 (when rt
                   (emit-scm-code
                    ['%#call ['%#ref 'load-module] ['%#quote rt]])))
               phi-changed?)))
        (emit-compiled-ssib! path changed?)
        changed?)))

  (def (compile-phi part)
    (match part
      ([phi-ctx phi n code]
       (let (code
             (parameterize ((current-expander-context phi-ctx)
                            (current-expander-phi phi)
                            (current-compile-local-counter (box 0))
                            (current-compile-section n))
               (generate-runtime-phi code)))
         (compile-scm-file (compile-output-file ctx n ".scm") code #t)))))

  (let ((values ssi-code phi-code)
        (generate-meta-code ctx))
    ;; Emit phi >= 1 macro-support files FIRST so any macro body change forces
    ;; the .ssi interface mtime to advance and invalidates downstream importers.
    (let (phi-changed?
          (let lp ((rest phi-code) (changed? #f))
            (match rest
              ([part . rest]
               (lp rest (or (compile-phi part) changed?)))
              (else changed?))))
      (compile-ssi ssi-code phi-changed?))))

;; Pure classifier for emitted `.ssxi.ss` ASTs: returns `#t` iff `ns` is a
;; non-empty module namespace and every top-level declaration in `code` targets
;; only symbols owned by `ns`/`idstr` with zero external `declare-method` or
;; cross-module declarations (enabling sound demand-driven `.ssxi.ss` loading).
(def (ssxi-sym-owned-by? sym ns idstr)
  (and (symbol? sym)
       (let* ((s (symbol->string sym))
              (len (string-length s)))
         (let lp ((i 0) (sub-end #f))
           (and (fx< i len)
                (let ((ch (string-ref s i)))
                  (cond
                   ((char=? ch #\#)
                    (and (fx> i 0)
                         (let ((pfx (substring s 0 i)))
                           (or (equal? pfx ns)
                               (equal? pfx idstr)
                               (and sub-end (fx> sub-end 0)
                                    (let ((base (substring s 0 sub-end)))
                                      (or (equal? base ns)
                                          (equal? base idstr))))))))
                   ((and (not sub-end) (or (char=? ch #\~) (char=? ch #\[)))
                    (lp (fx1+ i) i))
                   (else
                    (lp (fx1+ i) sub-end)))))))))

(def (ssxi-code-own-only? code ns idstr)
  (and (string? ns)
       (fx> (string-length ns) 0)
       (let check ((form code))
         (match form
           (['begin . forms]
            (andmap check forms))
           (['declare-type sym _]
            (ssxi-sym-owned-by? sym ns idstr))
           (['declare-class sym _]
            (ssxi-sym-owned-by? sym ns idstr))
           (['declare-type* . decls]
            (andmap (lambda (d)
                      (and (pair? d) (ssxi-sym-owned-by? (car d) ns idstr)))
                    decls))
           (['declare-inline-rule! sym _]
            (ssxi-sym-owned-by? sym ns idstr))
           (else #f)))))

;; Atomically emit a portable binary `.ssxi.ssb` v1 snapshot alongside a pure
;; declarative `.ssxi.ss` file (`inv_PortableSsxibSurvivesCopyAndRejectsDrift`).
;; Captures the exact content fingerprint of `.ssxi.ss` and serializes the
;; pre-validated declarative body datum list so readers skip both text parsing
;; and validation while failing closed on any drift or corruption.
(def (emit-compiled-ssxib! path changed?)
  (let ((ssxib-path (string-append path "b")))
    (when (file-exists? path)
      (when (or changed? (not (file-exists? ssxib-path)))
        (let ((tmp (next-atomic-tmp-path ssxib-path))
              (moved? #f))
          (unwind-protect
            (with-catch
             (lambda (exn)
               (if (terminated-thread-exception? exn)
                 (raise exn)
                 (when (file-exists? ssxib-path)
                   (with-catch void (lambda () (delete-file ssxib-path))))))
             (lambda ()
               (let* ((fp (core-file-content-fingerprint path))
                      (forms (and (vector? fp)
                                  (call-with-input-file
                                      [path: path char-encoding: 'UTF-8 eol-encoding: 'lf]
                                    read-all)))
                      (body (and forms (ssxi-strip-header forms))))
                 (if (and body (andmap ssxi-valid-form? body))
                   (let ((bytes (object->u8vector (vector 'gerbil-ssxib-v1 fp body))))
                     (call-with-output-file [path: tmp permissions: #o644]
                       (lambda (out)
                         (write-subu8vector bytes 0 (u8vector-length bytes) out)))
                     (rename-file tmp ssxib-path #t)
                     (set! moved? #t))
                   (when (file-exists? ssxib-path)
                     (with-catch void (lambda () (delete-file ssxib-path))))))))
            (when (and (not moved?) (file-exists? tmp))
              (with-catch void (lambda () (delete-file tmp)))))))
      (when (file-exists? ssxib-path)
        (record-compilation-file! ssxib-path)))))

(def (compile-ssxi-code ctx)
  (let* ((path (compile-output-file ctx #f ".ssxi.ss"))
         (code (apply-generate-ssxi (module-context-code ctx)))
         (idstr (symbol->string (expander-context-id ctx)))
         (ns (module-context-ns ctx))
         (own-only? (ssxi-code-own-only? code ns idstr))
         (pkg
          (cond
           ((string-rindex idstr #\/)
            => (lambda (x) (string->symbol (substring idstr 0 x))))
           (else #f))))

    (verbose "compile " path)
    (let ((changed?
           (with-output-to-scheme-file/if-changed path
             (lambda ()
               (when own-only?
                 (displayln ";;; @ssxi-own-only"))
               (displayln "prelude: :gerbil/compiler/ssxi")
               (when pkg (displayln "package: " pkg))
               (newline)
               (emit-scm-code code)))))
      (emit-compiled-ssxib! path changed?))))

(def (generate-meta-code ctx)
  ;; => ssi-code [[phi-ctx phi n phi-code] ...]
  (let* ((state (make-meta-state ctx))
         (ssi-code (apply-generate-meta (module-context-code ctx) state: state)))
    (values ssi-code (meta-state-end! state))))

(def (generate-runtime-phi stx)
  (let (lifts (make-compile-lift-state))
    (parameterize ((current-compile-lift lifts)
                   (current-compile-marks (make-hash-table-eq))
                   (current-compile-identifiers (make-bound-identifier-table)))
      (let* ((code (apply-generate-runtime-phi stx))
             (lift-defs (compile-lift-state-definitions lifts)))
        (if (null? lift-defs)
          code
          ['begin lift-defs ... code])))))

(def (lift-nested-modules ctx)
  (let (modules (box []))
    (apply-lift-modules (module-context-code ctx) modules: modules)
    (reverse (unbox modules))))

;;; utilities
(def (u8vector-find-bytes/len hay hlen needle)
  (let ((nlen (u8vector-length needle)))
    (if (or (fx= nlen 0) (fx> nlen hlen) (fx> hlen (u8vector-length hay)))
      #f
      (let ((limit (fx- hlen nlen)))
        (let ()
          (declare (not safe))
          (let outer ((i 0))
            (cond
             ((##fx> i limit) #f)
             ((let inner ((j 0))
                (cond
                 ((##fx= j nlen) #t)
                 ((##fx= (##u8vector-ref hay (##fx+ i j)) (##u8vector-ref needle j))
                  (inner (##fx+ j 1)))
                 (else #f)))
              i)
             (else (outer (##fx+ i 1))))))))))

(def (u8vector-find-bytes hay needle)
  (u8vector-find-bytes/len hay (u8vector-length hay) needle))

(def (u8vector-range-equal? a off-a b off-b len)
  (let ((la (u8vector-length a))
        (lb (u8vector-length b)))
    (cond
     ((and (fx= off-a 0) (fx= off-b 0) (fx= len la) (fx= len lb))
      (##equal? a b))
     ((or (fx< off-a 0) (fx< off-b 0) (fx< len 0)
          (fx> (fx+ off-a len) la) (fx> (fx+ off-b len) lb))
      #f)
     (else
      (let ()
        (declare (not safe))
        (let lp ((i 0))
          (cond
           ((##fx>= i len) #t)
           ((##fx= (##u8vector-ref a (##fx+ off-a i))
                   (##u8vector-ref b (##fx+ off-b i)))
            (lp (##fx+ i 1)))
           (else #f))))))))

(def (u8vector-scan-ws-digits-to-rparen/len v start len)
  (if (or (fx< start 0) (fx> len (u8vector-length v)))
    #f
    (let skip-ws ((i start) (ws 0))
      (if (fx>= i len)
        #f
        (let (b (u8vector-ref v i))
          (if (or (fx= b 32) (fx= b 10) (fx= b 13) (fx= b 9))
            (skip-ws (fx1+ i) (fx1+ ws))
            (if (fx= ws 0)
              #f
              (let lp ((j i) (digits 0))
                (cond
                 ((fx>= j len) #f)
                 ((let (d (u8vector-ref v j))
                    (and (fx>= d 48) (fx<= d 57)))
                  (lp (fx1+ j) (fx1+ digits)))
                 ((and (fx> digits 0) (fx= (u8vector-ref v j) 41))
                  j)
                 (else #f))))))))))

(def (u8vector-scan-ws-digits-to-rparen v start)
  (u8vector-scan-ws-digits-to-rparen/len v start (u8vector-length v)))

(def (files-byte-equal-ignoring-timestamp/full? path-a path-b ts-sym)
  (let* ((a (read-file-bytes path-a))
         (b (read-file-bytes path-b))
         (la (u8vector-length a))
         (lb (u8vector-length b)))
    (if (and (fx= la lb) (u8vector-range-equal? a 0 b 0 la))
      #t
      (let* ((marker (string->utf8 (string-append "(define " (object->string ts-sym))))
             (mlen (u8vector-length marker))
             (pa (u8vector-find-bytes a marker))
             (pb (u8vector-find-bytes b marker)))
        (and pa pb
             (fx= pa pb)
             (u8vector-range-equal? a 0 b 0 (fx+ pa mlen))
             (let ((ea (u8vector-scan-ws-digits-to-rparen a (fx+ pa mlen)))
                   (eb (u8vector-scan-ws-digits-to-rparen b (fx+ pb mlen))))
               (and ea eb
                    (let ((rem-a (fx- la ea))
                          (rem-b (fx- lb eb)))
                      (and (fx= rem-a rem-b)
                           (u8vector-range-equal? a ea b eb rem-a))))))))))

;; Compare two emitted ~0.scm files byte-for-byte while ignoring ONLY the
;; whitespace/digits inside the canonical `(define <ts-sym> <digits>)` header form.
;; Streams 64KB chunks in O(1) memory (`128 KB` total) with offset-aligned tail
;; comparison and falls back to full-file scan only when the marker lies outside
;; or straddles the 64KB chunk-0 boundary.
(def (files-byte-equal-ignoring-timestamp? path-a path-b ts-sym)
  (and (file-exists? path-a)
       (file-exists? path-b)
       (let ((sa (file-info-size (file-info path-a)))
             (sb (file-info-size (file-info path-b))))
         (let ((res
                (call-with-input-file path-a
                  (lambda (port-a)
                    (call-with-input-file path-b
                      (lambda (port-b)
                        (let* ((buf-a (make-u8vector 65536))
                               (buf-b (make-u8vector 65536))
                               (na (read-subu8vector buf-a 0 65536 port-a))
                               (nb (read-subu8vector buf-b 0 65536 port-b))
                               (chunk0-eq?
                                (and (fx= sa sb)
                                     (fx= na nb)
                                     (if (fx= na 65536)
                                       (##equal? buf-a buf-b)
                                       (u8vector-range-equal? buf-a 0 buf-b 0 na)))))
                          (if chunk0-eq?
                            ;; Exact-match fast streaming path; if a later chunk differs,
                            ;; signal `'fallback` in case the timestamp header lies past 64KB.
                            (if (fx< na 65536)
                              #t
                              (let lp ()
                                (let ((ra (read-subu8vector buf-a 0 65536 port-a))
                                      (rb (read-subu8vector buf-b 0 65536 port-b)))
                                  (cond
                                   ((not (fx= ra rb)) 'fallback)
                                   ((fx= ra 0) #t)
                                   ((fx= ra 65536)
                                    (if (##equal? buf-a buf-b)
                                      (lp)
                                      'fallback))
                                   (else
                                    (if (u8vector-range-equal? buf-a 0 buf-b 0 ra)
                                      (lp)
                                      'fallback))))))
                            ;; Locate canonical timestamp marker within chunk 0.
                            (let* ((marker (string->utf8 (string-append "(define " (object->string ts-sym))))
                                   (mlen (u8vector-length marker))
                                   (pa (u8vector-find-bytes/len buf-a na marker))
                                   (pb (u8vector-find-bytes/len buf-b nb marker)))
                              (cond
                               ((and pa pb (fx= pa pb))
                                (if (not (u8vector-range-equal? buf-a 0 buf-b 0 (fx+ pa mlen)))
                                  #f
                                  (let ((ea (u8vector-scan-ws-digits-to-rparen/len buf-a (fx+ pa mlen) na))
                                        (eb (u8vector-scan-ws-digits-to-rparen/len buf-b (fx+ pb mlen) nb)))
                                    (cond
                                     ((and ea eb)
                                      (if (not (fx= (fx- sa ea) (fx- sb eb)))
                                        #f
                                        ;; Stream two-cursor aligned comparison over tail bytes.
                                        (let lp ((pos-a ea) (len-a na) (pos-b eb) (len-b nb))
                                          (let ((rem-a (fx- len-a pos-a))
                                                (rem-b (fx- len-b pos-b)))
                                            (cond
                                             ((and (fx= rem-a 0) (fx= rem-b 0))
                                              (let ((ra (read-subu8vector buf-a 0 65536 port-a))
                                                    (rb (read-subu8vector buf-b 0 65536 port-b)))
                                                (cond
                                                 ((and (fx= ra 0) (fx= rb 0)) #t)
                                                 ((or (fx= ra 0) (fx= rb 0)) #f)
                                                 ((and (fx= ra 65536) (fx= rb 65536))
                                                  (if (##equal? buf-a buf-b)
                                                    (lp 0 0 0 0)
                                                    #f))
                                                 (else
                                                  (lp 0 ra 0 rb)))))
                                             ((fx= rem-a 0)
                                              (let ((ra (read-subu8vector buf-a 0 65536 port-a)))
                                                (if (fx= ra 0) #f (lp 0 ra pos-b len-b))))
                                             ((fx= rem-b 0)
                                              (let ((rb (read-subu8vector buf-b 0 65536 port-b)))
                                                (if (fx= rb 0) #f (lp pos-a len-a 0 rb))))
                                             (else
                                              (let ((n (fxmin rem-a rem-b)))
                                                (if (u8vector-range-equal? buf-a pos-a buf-b pos-b n)
                                                  (lp (fx+ pos-a n) len-a (fx+ pos-b n) len-b)
                                                  #f))))))))
                                     ((and (fx<= sa 65536) (fx<= sb 65536))
                                      #f)
                                     (else
                                      'fallback)))))
                               ((and (fx<= sa 65536) (fx<= sb 65536))
                                #f)
                               (else
                                'fallback)))))))))))
           (if (eq? res 'fallback)
             (files-byte-equal-ignoring-timestamp/full? path-a path-b ts-sym)
             res)))))

;; Canonical compile-options signature for a dynamic `.scm` unit so runtime
;; ~0.scm Early Cutoff and unified bundle-to-exe object sharing
;; automatically invalidate whenever debug mode, -cc-options,
;; -ld-options, or Gambit C compiler config change.
(def (gsc-cc-sig cc-opts)
  (or (flatten-gsc-cc-options cc-opts) cc-opts))

(def (gsc-dynamic-obj-sig cc-opts link-opts cc-cfg (environment #f) (shared-static? #f))
  (let* ((tier (gsc-dynamic-cc-tier #f environment cc-opts shared-static?))
         (dyn-cc (gsc-dynamic-cc-opts #f environment cc-opts shared-static?))
         (sig (gsc-cc-sig cc-opts))
         (eff-sig (gsc-cc-sig ["-cc-options" dyn-cc cc-opts ...]))
         (fast (gsc-fast-o0-cc-sig cc-cfg eff-sig environment)))
    (if fast
      (list sig link-opts cc-cfg (cons 'cc-tier tier) (cons 'fast-o0-cc fast))
      (list sig link-opts cc-cfg (cons 'cc-tier tier)))))

(def (gsc-dynamic-opt-sig cc-opts ld-opts link-opts (cc-cfg #f) (environment #f) (shared-static? #f))
  (let* ((tier (gsc-dynamic-cc-tier #f environment cc-opts shared-static?))
         (dyn-cc (gsc-dynamic-cc-opts #f environment cc-opts shared-static?))
         (sig (gsc-cc-sig cc-opts))
         (eff-sig (gsc-cc-sig ["-cc-options" dyn-cc cc-opts ...]))
         (fast (gsc-fast-o0-cc-sig cc-cfg eff-sig environment)))
    (object->string
     (if fast
       (list 'opt-sig-v2 sig ld-opts link-opts cc-cfg (cons 'cc-tier tier) (cons 'fast-o0-cc fast))
       (list 'opt-sig-v2 sig ld-opts link-opts cc-cfg (cons 'cc-tier tier))))))

;; Append `-O0` strictly for Gambit's auto-generated link-table
;; (`<bin>__exe_.c`) on POSIX compilers, overriding `-O2` while preserving all ABI flags.
(def (exe-link-table-cc-opts cc-opts)
  (if (compiler-os-visualc?)
    cc-opts
    (append cc-opts ["-cc-options" "-O0"])))

;; Extract ABI-affecting C compiler flags from a normalized cc-sig
;; so cross-package external precompiled `.bundle-obj/*.o` reuse rejects ABI mismatches
;; (`-fsanitize*`, `-m32`/`-m64`, `-arch`/`-target`, `-fabi-*`, `-fshort-enums`,
;; `-fpack-struct*`, `-D___DEBUG*`, `-D___ENABLE_*`, `-U___*`) while ignoring
;; package-local `-I<dir>`, `-O0`/`-O1`/`-O2`, and `-D___SINGLE_HOST_LIMIT=*`.
(def (extract-abi-cc-flags cc-sig)
  (def (abi-flag? flag)
    (and (string? flag)
         (or (string-prefix? "-fsanitize" flag)
             (equal? flag "-m32")
             (equal? flag "-m64")
             (string-prefix? "-fabi-" flag)
             (equal? flag "-fshort-enums")
             (string-prefix? "-fpack-struct" flag)
             (string-prefix? "-D___DEBUG" flag)
             (string-prefix? "-D___ENABLE_" flag)
             (string-prefix? "-U___" flag))))
  (if (not (list? cc-sig))
    cc-sig
    (let loop ((rest cc-sig) (acc []))
      (match rest
        ([] (list-sort string<? acc))
        ([flag val . tail]
         (if (and (string? flag) (string? val)
                  (or (equal? flag "-arch") (equal? flag "-target")))
           (loop tail (cons (string-append flag "=" val) acc))
           (loop (cons val tail) (if (abi-flag? flag) (cons flag acc) acc))))
        ([flag]
         (loop [] (if (abi-flag? flag) (cons flag acc) acc)))))))

;; (`inv_FfiCommitRequiresValidDepfileAndNoRace`, `inv_NoStaleSrcOrHeaderReuse`):
;; Single canonical GCC/Clang `-MD -MF` Makefile depfile parser shared by `driver.ss`
;; and `:std/make/cas` (Rule 4d). Returns a deduplicated list of normalized absolute
;; header paths (excluding `primary-c`), or `#f` fail-closed on missing/malformed files.
(def (parse-cc-depfile depfile primary-c)
  (with-catch
   (lambda (e)
     (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
       #f
       (raise e)))
   (lambda ()
     (let* ((txt (call-with-input-file depfile (lambda (p) (read-line p #f))))
            (n (if (string? txt) (string-length txt) 0))
            (colon (let lp ((i 0))
                     (cond
                      ((fx>= i n) #f)
                      ((eqv? (string-ref txt i) #\:) i)
                      (else (lp (fx1+ i)))))))
       (and colon
            (let ((norm-primary (and (file-exists? primary-c)
                                     (path-normalize (path-expand primary-c))))
                  (seen (make-hash-table))
                  (toks [])
                  (buf (open-output-string)))
              (def (flush-tok!)
                (let ((s (get-output-string buf)))
                  (when (fx> (string-length s) 0)
                    (set! toks (cons s toks)))))
              (let lp ((i (fx1+ colon)))
                (if (fx>= i n)
                  (flush-tok!)
                  (let ((c (string-ref txt i)))
                    (cond
                     ((eqv? c #\\)
                      (if (fx< (fx1+ i) n)
                        (let ((nxt (string-ref txt (fx1+ i))))
                          (cond
                           ((eqv? nxt #\newline)
                            (flush-tok!)
                            (lp (fx+ i 2)))
                           ((and (eqv? nxt #\return)
                                 (fx< (fx+ i 2) n)
                                 (eqv? (string-ref txt (fx+ i 2)) #\newline))
                            (flush-tok!)
                            (lp (fx+ i 3)))
                           ((eqv? nxt #\space)
                            (write-char #\space buf)
                            (lp (fx+ i 2)))
                           (else
                            (write-char c buf)
                            (lp (fx1+ i)))))
                        (begin
                          (write-char c buf)
                          (lp (fx1+ i)))))
                     ((and (eqv? c #\$)
                           (fx< (fx1+ i) n)
                           (eqv? (string-ref txt (fx1+ i)) #\$))
                      (write-char #\$ buf)
                      (lp (fx+ i 2)))
                     ((or (eqv? c #\space) (eqv? c #\tab) (eqv? c #\newline) (eqv? c #\return))
                      (flush-tok!)
                      (lp (fx1+ i)))
                     (else
                      (write-char c buf)
                      (lp (fx1+ i)))))))
              (let ((headers [])
                    (ok? #t))
                (for-each
                  (lambda (tok)
                    (when ok?
                      (if (not (file-exists? tok))
                        (set! ok? #f)
                        (let ((abs (path-normalize (path-expand tok))))
                          (unless (or (and norm-primary (string=? abs norm-primary))
                                      (hash-get seen abs))
                            (hash-put! seen abs #t)
                            (set! headers (cons abs headers)))))))
                  (reverse toks))
                (and ok?
                     (pair? headers)
                     (reverse headers)))))))))

(def (gsc-depfile-headers-fresh? depfile primary-c out-o)
  (and (file-exists? depfile)
       (file-exists? out-o)
       (let ((headers (parse-cc-depfile depfile primary-c)))
         (and (pair? headers)
              (not (ormap (lambda (h) (file-newer? h out-o)) headers))))))

;; (`inv_ZeroTornStageRead`, `inv_NoCrossExecutorHandleLeak`):
;; Per-executor registry mapping normalized `.bundle-obj/<rel>.c` paths to
;; `#(executor c-job obj-job mod-ref obj-sig runtime-scm stage-o)` so `exe:`
;; links in the same build chain directly onto in-flight `(c-job, obj-job)`
;; handles instead of recompiling all library modules a second time.
(def +active-dynamic-stage-jobs+ (make-hash-table))

(def (clear-active-dynamic-stage-jobs!)
  (with-driver-mutex
   (set! +active-dynamic-stage-jobs+ (make-hash-table))))

;; Snapshot all live `obj-job` handles in `+active-dynamic-stage-jobs+`
;; targeting `<libdir>/.bundle-obj/` on the active compile-executor so `link-package-bundle`
;; can depend strictly on library `.o` jobs and overlap concurrently with `exe:` linking.
(def (active-dynamic-stage-obj-jobs libdir-in)
  (let* ((libdir (path-expand "" (path-normalize (path-expand libdir-in))))
         (stage-prefix (path-expand "" (path-expand ".bundle-obj" libdir)))
         (cur-exec (current-or-open-compile-executor))
         (jobs []))
    (with-driver-mutex
     (hash-for-each
      (lambda (stage-c entry)
        (when (and (string? stage-c)
                   (string-prefix? stage-prefix stage-c)
                   (eq? (vector-ref entry 0) cur-exec))
          (let ((obj-job (vector-ref entry 2)))
            (when obj-job
              (set! jobs (cons obj-job jobs))))))
      +active-dynamic-stage-jobs+))
    jobs))

(register-compile-executor-cleanup! clear-active-dynamic-stage-jobs!)

;; (`inv_ExeStaticSingleFlightNoDuplicateCompile`, `inv_ExeStaticDedupFlagIsolation`,
;; `inv_BatchDirSurvivesUntilAllLinksDone`, `inv_ZeroTornExeStaticRead`):
;; Batch-scoped single-flight registry for fallback static `.scm -> .c -> .o` jobs
;; shared across parallel `compile-exe` invocations in the same `compile-executor`
;; batch. Files live in `+active-exe-static-batch-dir+` (registered in
;; `+pending-exe-temp-dirs+` and removed only after ALL batch jobs drain).
(def +active-exe-static-jobs+ (make-hash-table))
(def +active-exe-static-batch-dir+ #f)
(def +active-exe-static-seq+ 0)
(def +exe-static-dedup-hits+ 0)
(def +exe-static-dedup-misses+ 0)

(def (gsc-exe-static-dedup-stats)
  (with-driver-mutex
   (values +exe-static-dedup-hits+ +exe-static-dedup-misses+)))

(def (clear-active-exe-static-jobs!)
  (with-driver-mutex
   (begin
     (set! +active-exe-static-jobs+ (make-hash-table))
     (set! +active-exe-static-batch-dir+ #f)
     (set! +active-exe-static-seq+ 0))))

(register-compile-executor-cleanup! clear-active-exe-static-jobs!)

(def (claim-exe-static-batch-entry! scm ref gsc-link-opts exe-cc-opts gsc-static-opts cc-cfg make-jobs)
  (let* ((exec (current-or-open-compile-executor))
         (norm-scm (path-normalize (path-expand scm)))
         (key (list exec norm-scm ref gsc-link-opts exe-cc-opts gsc-static-opts cc-cfg)))
    (with-driver-mutex
     (let ((existing (hash-get +active-exe-static-jobs+ key)))
       (if existing
         (begin
           (set! +exe-static-dedup-hits+ (fx1+ +exe-static-dedup-hits+))
           existing)
         (let* ((batch-dir
                 (or +active-exe-static-batch-dir+
                     (let* ((tmp-root (or (getenv "TMPDIR" #f) "/tmp"))
                            (d (create-temporary-directory
                                [path: (path-expand "gerbil-exe-static" tmp-root)
                                 permissions: #o700])))
                       (set! +active-exe-static-batch-dir+ d)
                       (set! +pending-exe-temp-dirs+ (cons d +pending-exe-temp-dirs+))
                       d)))
                (seq (begin
                       (set! +active-exe-static-seq+ (fx1+ +active-exe-static-seq+))
                       +active-exe-static-seq+))
                (base-c (path-strip-directory (replace-extension-with-c norm-scm)))
                (shared-c (path-expand (string-append "s" (number->string seq) "_" base-c) batch-dir))
                (shared-o (replace-extension-with-object shared-c)))
           (let-values (((c-job obj-job) (make-jobs shared-c shared-o)))
             (let ((slot (vector shared-c shared-o c-job obj-job)))
               (hash-put! +active-exe-static-jobs+ key slot)
               (set! +exe-static-dedup-misses+ (fx1+ +exe-static-dedup-misses+))
               slot))))))))

;; (`inv_ZeroTornStageRead`, `inv_FlagAndStaticLinkSound`,
;; `inv_NoStaleSrcOrHeaderReuse`, `inv_PreloadRefMatchesLinkedObject`,
;; `inv_ExternalPkgRejectsAbiOrLinkOrCfgMismatch`, `inv_ExternalPkgReusesValidPrecompiledStage`):
;; Resolve whether `dep-ctx` / `scm` can safely reuse its staged `.bundle-obj`
;; `.c`/`.o` either via an in-flight executor handle or verified on-disk object.
;; Same-package (`own-libdir`), entry (`entry-ctx?`), and `inflight` modules require
;; exact `(saved-cc, saved-link, saved-cc-cfg)` match; precompiled external library
;; packages (`libdir != own-libdir`) match on `(saved-link, saved-cc-cfg, abi-cc-flags)`
;; so executable links reuse prebuilt external `.bundle-obj/*.o` without recompiling.
;; Returns `#(mode stage-c stage-o mod-ref c-job-or-#f obj-job-or-#f)` or `#f`.
(def (resolve-exe-shared-stage dep-ctx scm exe-obj-sig allow-shared? parallel?
                               (own-libdir #f) (entry-ctx? #f))
  (and allow-shared?
       exe-obj-sig
       (let* ((static-dir (path-strip-trailing-directory-separator (path-directory scm)))
              (static-name (path-strip-directory static-dir)))
         (and (equal? static-name "static")
              (let* ((parent-dir (path-directory static-dir))
                     (libdir (and (file-exists? parent-dir)
                                  (path-expand "" (path-normalize parent-dir))))
                     (build-home (getenv "GERBIL_BUILD_PREFIX" #f))
                     (build-libdir (and build-home
                                        (file-exists? (path-expand "lib" build-home))
                                        (path-expand "" (path-normalize (path-expand "lib" build-home)))))
                     (std-stage? (and libdir build-libdir (equal? libdir build-libdir)))
                     (rel (and libdir
                               (string-append (module-id->path-string (expander-context-id dep-ctx))
                                              "~0")))
                     (runtime-scm (and rel (path-expand (string-append rel ".scm") libdir)))
                     (stage-dir (and rel
                                     (if std-stage?
                                       (path-expand ".bundle-obj" build-home)
                                       (path-expand ".bundle-obj" libdir))))
                     (stage-c (and stage-dir (path-expand (string-append rel ".c") stage-dir)))
                     (stage-o (and stage-c (replace-extension-with-object stage-c)))
                     (stage-opt-sig (and stage-c (string-append (path-strip-extension stage-c) ".opt-sig")))
                     (stage-d (and stage-c (string-append (path-strip-extension stage-c) ".d")))
                     (mod-ref (and rel
                                   (if std-stage?
                                     (string-append "gerbil-std:" rel)
                                     (string-append "gerbil-pkg:"
                                                    (number->string (equal?-hash libdir) 16)
                                                    ":"
                                                    rel))))
                     (inflight (and stage-c
                                    (with-driver-mutex
                                     (hash-get +active-dynamic-stage-jobs+ (path-expand stage-c))))))
                (cond
                 ((not stage-c) #f)
                 (inflight
                  ;; In-flight job exists for `stage-c`: NEVER read on-disk files directly!
                  ;; Only chain in parallel mode on the exact matching live executor generation.
                  (and parallel?
                       (eq? (vector-ref inflight 0) (current-or-open-compile-executor))
                       (equal? (vector-ref inflight 4) exe-obj-sig)
                       (file-exists? runtime-scm)
                       (files-byte-equal? scm runtime-scm)
                       (vector 'inflight stage-c stage-o (vector-ref inflight 3)
                               (vector-ref inflight 1) (vector-ref inflight 2))))
                 (else
                  (let ((external-pkg?
                         (and (not entry-ctx?)
                              (string? own-libdir)
                              (not (equal? libdir own-libdir)))))
                    (and (file-exists? runtime-scm)
                         (file-exists? stage-c)
                         (file-exists? stage-o)
                         (file-exists? stage-opt-sig)
                         (not (file-newer? scm stage-c))
                         (not (file-newer? runtime-scm stage-c))
                         (not (file-newer? stage-c stage-o))
                         (files-byte-equal? scm runtime-scm)
                         (gsc-depfile-headers-fresh? stage-d stage-c stage-o)
                         (let ((saved (with-catch (lambda (_) #f)
                                        (lambda () (call-with-input-file stage-opt-sig read)))))
                           (match saved
                             (['opt-sig-v2 saved-cc _saved-ld saved-link saved-cc-cfg . saved-extra]
                              (or (equal? (append (list saved-cc saved-link saved-cc-cfg) saved-extra)
                                          exe-obj-sig)
                                  (and external-pkg?
                                       (pair? exe-obj-sig)
                                       (pair? (cdr exe-obj-sig))
                                       (pair? (cddr exe-obj-sig))
                                       (equal? saved-link (cadr exe-obj-sig))
                                       (equal? saved-cc-cfg (caddr exe-obj-sig))
                                       (equal? (extract-abi-cc-flags saved-cc)
                                               (extract-abi-cc-flags (car exe-obj-sig))))))
                             (else #f)))
                         (vector 'ondisk stage-c stage-o mod-ref #f #f))))))))))

;; Verify that existing ~0.scm, static/<mod>.scm, compile-options signature,
;; and native .c/.o (or .o1) outputs are all present and fresh before allowing
;; runtime ~0.scm Early Cutoff. Stat-first ordering checks O(1) file existence,
;; size equality, and native artifact freshness before running the full byte scan
;; `(files-byte-equal? path static-path)`.
(def (runtime-native-output-fresh? path static-path)
  (and (or (not static-path)
           (and (file-exists? static-path)
                (= (file-info-size (file-info path))
                   (file-info-size (file-info static-path)))))
       (let* ((input (path-expand path))
              (build-home (getenv "GERBIL_BUILD_PREFIX" #f))
              (pkg-libdir (current-compile-bundle-libdir))
              (std-build? (and build-home (not pkg-libdir)))
              (libdir (cond
                       (pkg-libdir
                        (path-expand "" (path-normalize (path-expand pkg-libdir))))
                       (build-home
                        (path-expand "" (path-normalize (path-expand "lib" build-home))))
                       (else #f)))
              (stage-dir (cond
                          (pkg-libdir (path-expand ".bundle-obj" libdir))
                          (build-home (path-expand ".bundle-obj" build-home))
                          (else #f)))
              (norm-input (and (file-exists? input) (path-normalize input))))
         (and norm-input
              (if (and libdir stage-dir
                       (string-prefix? libdir norm-input)
                       (equal? (path-extension norm-input) ".scm")
                       (eq? (current-compilation-target) 'C))
                (let* ((rel (path-strip-extension
                             (substring norm-input (string-length libdir) (string-length norm-input))))
                       (stage-c (path-expand (string-append rel ".c") stage-dir))
                       (stage-opt-sig (string-append (path-strip-extension stage-c) ".opt-sig"))
                       (stage-d (string-append (path-strip-extension stage-c) ".d"))
                       (skip-standalone? (or (and pkg-libdir #t)
                                             (and std-build?
                                                  (or (and (string-prefix? "std/" rel)
                                                           (not (bundle-excluded-std? rel)))
                                                      (bundle-only-gerbil-rel? rel #f)))))
                       (static-name (and std-build? skip-standalone? (shared-static-std0-name rel)))
                       (static-scm (and static-name
                                        (path-expand (string-append "static/" static-name ".scm") libdir)))
                       (cc-cfg (gambuild-obj-config (gerbil-gsc) #f))
                       (expected-sig
                        (let-values (((cc ld link) (split-gsc-compile-args (gsc-compile-file-arguments path #f))))
                          (gsc-dynamic-opt-sig cc ld link cc-cfg #f (and static-scm #t))))
                       (sig-ok?
                        (and (file-exists? stage-opt-sig)
                             (equal? (call-with-input-file stage-opt-sig (cut read-line <> #f))
                                     expected-sig))))
                  (cond
                   ((not sig-ok?)
                    #f)
                   ((and std-build? (builtin-static-rel? rel #f))
                    #f)
                   ((and static-scm (file-exists? static-scm))
                    (let* ((out-c (replace-extension-with-c static-scm))
                           (out-o (replace-extension-with-object out-c)))
                      (and (file-exists? out-c)
                           (file-exists? out-o)
                           (not (file-newer? norm-input out-c))
                           (not (file-newer? static-scm out-c))
                           (not (file-newer? out-c out-o)))))
                   (else
                    (let* ((stage-o (replace-extension-with-object stage-c))
                           (out-o1 (string-append (path-strip-extension norm-input) ".o1")))
                      (and (file-exists? stage-o)
                           (not (file-newer? norm-input stage-o))
                           (or (not (file-exists? stage-d))
                               (gsc-depfile-headers-fresh? stage-d stage-c stage-o))
                           (or skip-standalone?
                               (and (file-exists? out-o1)
                                    (not (file-newer? norm-input out-o1)))))))))
                (let* ((base (path-strip-extension norm-input))
                       (o1 (string-append base ".o1"))
                       (prov-hook (current-rt-cutoff-provenance-hook)))
                  (and (not (eq? (current-compile-debug) #t))
                       (not (has-higher-compiled-object? base))
                       (file-exists? o1)
                       (not (file-newer? norm-input o1))
                       (or (not prov-hook)
                           (prov-hook norm-input o1)))))))
       (or (not static-path)
           (files-byte-equal? path static-path))))

;; ASCII lookup table classifying guaranteed Gambit-reader-safe identifier
;; characters (excludes whitespace, control chars, non-ASCII, quotes, parens,
;; brackets, braces, semicolon, comma, backquote, pipe, and backslash).
(def +scm-sym-safe-ascii+
  (let ((v (make-u8vector 128 0)))
    (for-each
     (lambda (ch) (u8vector-set! v (char->integer ch) 1))
     (string->list
      "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!$%&*+-./:<=>?@^_~#"))
    v))

;; Conservative plain-symbol predicate matching Gambit's `##escape-symbol?` +
;; `##escape-symkey?` rules on standard case-sensitive suffix-keyword readtables:
;; returning `#t` guarantees the raw string reads back as the exact same interned
;; symbol; returning `#f` delegates to Gambit `write` for exact escaping.
(def (scm-plain-symbol-string?/tbl str safe)
  (declare (not safe))
  (let ((n (##string-length str)))
    (and (##fx> n 0)
         (let ((c0 (##char->integer (##string-ref str 0))))
           (and
            (##fx< c0 128)
            (##fx= (##u8vector-ref safe c0) 1)
            (cond
             ;; Leading `#`: allow `##<non-#>...` (Gambit primitives like `##car`),
             ;; delegate `#`, `##`, `###`, `#a` to `write`.
             ((##fx= c0 35)
              (and (##fx>= n 3)
                   (##char=? (##string-ref str 1) #\#)
                   (not (##char=? (##string-ref str 2) #\#))))
             ;; Digits or `.`: may parse as number or dot; delegate to `write`.
             ((or (and (##fx>= c0 48) (##fx<= c0 57))
                  (##fx= c0 46))
              #f)
             ;; `+` or `-`: safe when single char; delegate multi-char to `write`.
             ((or (##fx= c0 43) (##fx= c0 45))
              (##fx= n 1))
             ;; Leading `:` or trailing `:`: delegate keyword-like names to `write`.
             ((##fx= c0 58) #f)
             (else #t))
            (or (##fx= n 1)
                (not (##char=? (##string-ref str (##fx- n 1)) #\:)))
            (let lp ((i 1))
              (if (##fx>= i n)
                #t
                (let ((c (##char->integer (##string-ref str i))))
                  (and (##fx< c 128)
                       (##fx= (##u8vector-ref safe c) 1)
                       (lp (##fx+ i 1)))))))))))

(def (scm-plain-symbol-string? str)
  (declare (not safe))
  (scm-plain-symbol-string?/tbl str +scm-sym-safe-ascii+))

(def (scm-plain-keyword-string?/tbl str safe)
  (declare (not safe))
  (let ((n (##string-length str)))
    (and (##fx> n 0)
         (let ((c0 (##char->integer (##string-ref str 0))))
           (and (not (##fx= c0 35))
                (let lp ((i 0))
                  (if (##fx>= i n)
                    #t
                    (let ((c (##char->integer (##string-ref str i))))
                      (and (##fx< c 128)
                           (not (##fx= c 58))
                           (##fx= (##u8vector-ref safe c) 1)
                           (lp (##fx+ i 1)))))))))))

(def (scm-plain-keyword-string? str)
  (declare (not safe))
  (scm-plain-keyword-string?/tbl str +scm-sym-safe-ascii+))

(def (scm-plain-string? str)
  (declare (not safe))
  (let ((n (##string-length str)))
    (let lp ((i 0))
      (if (##fx>= i n)
        #t
        (let ((c (##char->integer (##string-ref str i))))
          (and (##fx>= c 32)
               (##fx<= c 126)
               (not (##fx= c 34))
               (not (##fx= c 92))
               (lp (##fx+ i 1))))))))

;; Classify a string for zero-flush buffered `.scm` emission:
;;   0 = plain printable ASCII (no escapes -> single `##substring-move!`)
;;   1 = escapable ASCII (contains `\"`, `\\`, `\t`, `\n`, `\r`, all others 32..126)
;;   2 = exotic control or non-ASCII (delegate to Gambit `write` after flush)
(def (scm-string-emit-kind str)
  (declare (not safe))
  (let ((n (##string-length str)))
    (let lp ((i 0) (need-esc? #f))
      (if (##fx>= i n)
        (if need-esc? 1 0)
        (let ((c (##char->integer (##string-ref str i))))
          (cond
           ((and (##fx>= c 32) (##fx<= c 126))
            (if (or (##fx= c 34) (##fx= c 92))
              (lp (##fx+ i 1) #t)
              (lp (##fx+ i 1) need-esc?)))
           ((or (##fx= c 9) (##fx= c 10) (##fx= c 13))
            (lp (##fx+ i 1) #t))
           (else 2)))))))

;; Fast buffered non-debug `.scm` S-expression writer.
;; Eliminates Gambit `write`'s global `marktable` GC-hash-table traversal across
;; acyclic generated code trees while flushing and delegating every compound
;; `(quote <compound>)`, special/uninterned symbol, non-plain string, read-macro,
;; exotic datum, or deeply nested expression (`depth <= 0`) directly to Gambit
;; `write` (preserving `readtable-sharing-allowed?` cycles/sharing in quotes).
(def (emit-scm-code/fast code port)
  (let ((rt (output-port-readtable port)))
    (if (not (and (not (readtable-case-conversion? rt))
                  (eq? (readtable-keywords-allowed? rt) #t)))
      (begin
        (write code port)
        (newline port))
      (let* ((cap +c-buf-cap+)
             (dec +ascii-byte-dec-strings+)
             (safe +scm-sym-safe-ascii+)
             (buf (make-string cap))
             (pos 0))
        (def (flush!)
          (when (##fx> pos 0)
            (write-substring buf 0 pos port)
            (set! pos 0)))
        (def (put-char! ch)
          (declare (not safe))
          (when (##fx>= pos cap)
            (flush!))
          (##string-set! buf pos ch)
          (set! pos (##fx+ pos 1)))
        (def (put-str! s)
          (declare (not safe))
          (let ((slen (##string-length s)))
            (when (##fx> slen 0)
              (cond
               ((##fx<= (##fx+ pos slen) cap)
                (##substring-move! s 0 slen buf pos)
                (set! pos (##fx+ pos slen)))
               ((##fx>= slen cap)
                (flush!)
                (write-substring s 0 slen port))
               (else
                (flush!)
                (##substring-move! s 0 slen buf 0)
                (set! pos slen))))))
        (def (put-escaped-ascii-string! s)
          (declare (not safe))
          (put-char! #\")
          (let ((n (##string-length s)))
            (let lp ((i 0))
              (when (##fx< i n)
                (let* ((ch (##string-ref s i))
                       (c (##char->integer ch)))
                  (cond
                   ((##fx= c 34) (put-str! "\\\""))
                   ((##fx= c 92) (put-str! "\\\\"))
                   ((##fx= c 10) (put-str! "\\n"))
                   ((##fx= c 9)  (put-str! "\\t"))
                   ((##fx= c 13) (put-str! "\\r"))
                   (else (put-char! ch))))
                (lp (##fx+ i 1)))))
          (put-char! #\"))
        (def (fallback! x)
          (flush!)
          (write x port))
        (def (emit! x depth)
          (declare (not safe))
          (cond
           ((##symbol? x)
            (if (##uninterned-symbol? x)
              (fallback! x)
              (let ((s (##symbol->string x)))
                (if (scm-plain-symbol-string?/tbl s safe)
                  (put-str! s)
                  (fallback! x)))))
           ((##pair? x)
            (if (##fx<= depth 0)
              (fallback! x)
              (let ((hd (##car x))
                    (tl (##cdr x)))
                (cond
                 ((and (##eq? hd 'quote)
                       (##pair? tl)
                       (##null? (##cdr tl)))
                  (let ((v (##car tl)))
                    (put-char! #\')
                    (if (or (##symbol? v) (##null? v) (##fixnum? v)
                            (##boolean? v) (##string? v) (##keyword? v)
                            (##eq? v #!void) (##char? v))
                      (emit! v (##fx- depth 1))
                      (fallback! v))))
                 ((or (##eq? hd 'quasiquote)
                      (##eq? hd 'unquote)
                      (##eq? hd 'unquote-splicing))
                  (fallback! x))
                 (else
                  (let ((d1 (##fx- depth 1)))
                    (put-char! #\()
                    (emit! hd d1)
                    (let lp ((cur tl))
                      (cond
                       ((##pair? cur)
                        (put-char! #\space)
                        (emit! (##car cur) d1)
                        (lp (##cdr cur)))
                       ((##null? cur)
                        (put-char! #\)))
                       (else
                        (put-str! " . ")
                        (emit! cur d1)
                        (put-char! #\)))))))))))
           ((##null? x)
            (put-str! "()"))
           ((##fixnum? x)
            (if (and (##fx>= x 0) (##fx< x 256))
              (put-str! (##vector-ref dec x))
              (put-str! (##number->string x 10))))
           ((##boolean? x)
            (put-str! (if x "#t" "#f")))
           ((##eq? x #!void)
            (put-str! "#!void"))
           ((##string? x)
            (let ((kind (scm-string-emit-kind x)))
              (cond
               ((##fx= kind 0)
                (put-char! #\")
                (put-str! x)
                (put-char! #\"))
               ((##fx= kind 1)
                (put-escaped-ascii-string! x))
               (else
                (fallback! x)))))
           ((##char? x)
            (let ((c (##char->integer x)))
              (cond
               ((and (##fx>= c 33) (##fx<= c 126))
                (put-str! "#\\")
                (put-char! x))
               ((##fx= c 32) (put-str! "#\\space"))
               ((##fx= c 10) (put-str! "#\\newline"))
               ((##fx= c 9)  (put-str! "#\\tab"))
               ((##fx= c 13) (put-str! "#\\return"))
               (else (fallback! x)))))
           ((##keyword? x)
            (if (##uninterned-keyword? x)
              (fallback! x)
              (let ((s (##keyword->string x)))
                (if (scm-plain-keyword-string?/tbl s safe)
                  (begin
                    (put-str! s)
                    (put-char! #\:))
                  (fallback! x)))))
           (else
            (fallback! x))))
        (emit! code 512)
        (put-char! #\newline)
        (flush!)))))

;; Emit generated Scheme code compactly via `emit-scm-code/fast` when debug info
;; is off (eliminating Gambit `write` marktable GC hash-table overhead while
;; preserving `write` fidelity on all compound quotes and non-plain datums), and
;; preserving `pretty-print` line layout when `(current-compile-debug)` is active.
(def (emit-scm-code code)
  (if (current-compile-debug)
    (pretty-print code)
    (emit-scm-code/fast code (current-output-port))))

(def (gsc-env-lookup name environment)
  (let ((from-env (and (list? environment) (env-list-ref environment name))))
    (if (string? from-env)
      from-env
      (if (list? environment)
        #f
        (getenv name #f)))))

(def (gsc-ascii-trim-downcase val)
  (let* ((len (string-length val))
         (start (let lp ((i 0))
                  (if (and (fx< i len) (char-whitespace? (string-ref val i)))
                    (lp (fx1+ i))
                    i)))
         (end (let lp ((j len))
                (if (and (fx> j start) (char-whitespace? (string-ref val (fx1- j))))
                  (lp (fx1- j))
                  j)))
         (n (fx- end start))
         (out (make-string n)))
    (let lp ((k 0))
      (when (fx< k n)
        (string-set! out k (char-downcase (string-ref val (fx+ start k))))
        (lp (fx1+ k))))
    out))

(def (gsc-env-truthy? val)
  (and (string? val)
       (let ((s (gsc-ascii-trim-downcase val)))
         (or (equal? s "1")
             (equal? s "true")
             (equal? s "yes")
             (equal? s "on")))))

(def (gsc-parse-cc-tier-env val)
  (and (string? val)
       (let ((s (gsc-ascii-trim-downcase val)))
         (cond
          ((or (equal? s "release") (equal? s "o1")) 'release)
          ((or (equal? s "balanced") (equal? s "og")) 'balanced)
          ((or (equal? s "fast") (equal? s "o0")) 'fast)
          (else #f)))))

(def (gsc-extract-cc-opts-from-gsc-opts gsc-opts)
  (if (not (list? gsc-opts))
    []
    (let lp ((rest gsc-opts) (acc []))
      (match rest
        (["-cc-options" opt . tail]
         (lp tail (cons* opt "-cc-options" acc)))
        ([_ . tail]
         (lp tail acc))
        (else (reverse! acc))))))

;; Resolve Gambit C-codegen declaration mode (`'no-inl-prim | 'inl0 | 'full`).
;; - Syntax phases (`phi? = #t`): `'no-inl-prim` unless explicit high `-O*` forced.
;; - Gerbil toolchain (`GERBIL_BUILD_PREFIX`), `GERBIL_BUILD_OPTIMIZED=1`,
;;   `GERBIL_BUILD_RELEASE=1`, `GERBIL_CC_TIER=release`, or explicit `-O1`/`-O2`/`-O3`: `'full`.
;; - Unoptimized (`optimize: #f`) dynamic packages: `'no-inl-prim`.
;; - Optimized (`optimize: #t`) non-release dynamic packages: `'inl0` (preserves
;;   `inline-primitives` while eliminating redundant Gambit double-inlining bloat).
(def (gsc-codegen-mode phi? (optimize? (current-compile-optimize))
                       (gsc-opts (current-compile-gsc-options))
                       (environment #f))
  (let* ((cc-opts (gsc-extract-cc-opts-from-gsc-opts gsc-opts))
         (user-opt (gsc-last-opt-flag (or (flatten-gsc-cc-options cc-opts) [])))
         (user-high-opt? (and user-opt
                              (not (equal? user-opt "-O0"))
                              (not (equal? user-opt "-Og"))))
         (bp (gsc-env-lookup "GERBIL_BUILD_PREFIX" environment))
         (is-tc (and (string? bp) (fx> (string-length bp) 0)))
         (env-opt (or (gsc-env-truthy? (gsc-env-lookup "GERBIL_BUILD_OPTIMIZED" environment))
                      (gsc-env-truthy? (gsc-env-lookup "GERBIL_BUILD_RELEASE" environment))))
         (env-tier (gsc-parse-cc-tier-env (gsc-env-lookup "GERBIL_CC_TIER" environment))))
    (cond
     (phi?
      (if user-high-opt? 'full 'no-inl-prim))
     ((or is-tc env-opt (eq? env-tier 'release) user-high-opt?)
      'full)
     ((not optimize?)
      'no-inl-prim)
     (else
      'inl0))))

;; Decide whether syntax-phase (`phi? = #t`, e.g. `~1.scm`) native C/object
;; compilation can be skipped in favor of direct Gambit `.scm` loading.
;; Strictly fail-closed (`#f`) for Gerbil toolchain builds (`GERBIL_BUILD_PREFIX`),
;; release/optimized/balanced tiers, explicit user `-O*` flags, `GERBIL_FAST_META=native`,
;; and non-bundle builds (unless explicitly opted in with `GERBIL_FAST_META=interpreted`).
(def (gsc-skip-phi-native? (environment #f)
                           (gsc-opts (current-compile-gsc-options))
                           (bundle-mode? (and (string? (current-compile-bundle-libdir)) #t))
                           (target (or (current-compilation-target) 'C)))
  (let* ((bp (gsc-env-lookup "GERBIL_BUILD_PREFIX" environment))
         (is-tc (and (string? bp) (fx> (string-length bp) 0)))
         (env-opt (or (gsc-env-truthy? (gsc-env-lookup "GERBIL_BUILD_OPTIMIZED" environment))
                      (gsc-env-truthy? (gsc-env-lookup "GERBIL_BUILD_RELEASE" environment))))
         (env-tier (gsc-parse-cc-tier-env (gsc-env-lookup "GERBIL_CC_TIER" environment)))
         (raw-meta (gsc-env-lookup "GERBIL_FAST_META" environment))
         (meta-mode (and (string? raw-meta) (gsc-ascii-trim-downcase raw-meta)))
         (cc-opts (gsc-extract-cc-opts-from-gsc-opts gsc-opts))
         (user-opt (gsc-last-opt-flag (or (flatten-gsc-cc-options cc-opts) []))))
    (and (eq? target 'C)
         (not is-tc)
         (not env-opt)
         (not (eq? env-tier 'release))
         (not (eq? env-tier 'balanced))
         (or (not user-opt) (equal? user-opt "-O0"))
         (not (equal? meta-mode "native"))
         (not (equal? meta-mode "0"))
         (not (equal? meta-mode "false"))
         (not (equal? meta-mode "off"))
         (or bundle-mode?
             (equal? meta-mode "interpreted")))))

;; Check whether a `gsc-options` list requests native linker flags (`-ld-options`),
;; which indicates a native FFI library dependency.
(def (gsc-opts-has-ld-options? gsc-opts)
  (and (list? gsc-opts)
       (let lp ((rest gsc-opts))
         (and (pair? rest)
              (or (and (string? (car rest))
                       (equal? (car rest) "-ld-options")
                       (pair? (cdr rest))
                       (string? (cadr rest))
                       (fx> (string-length (cadr rest)) 0))
                  (lp (cdr rest)))))))

;; Exact Gambit S-expr walk checking for any inline C FFI form that Gambit's
;; interpreter cannot evaluate directly. Acts as belt-and-suspenders alongside
;; AST-level `apply-find-foreign-code` (`inv_ZeroCFailClosedOnFfiAndRelease`).
(def (scm-code-has-foreign? form)
  (cond
   ((pair? form)
    (let ((hd (car form)))
      (if (and (symbol? hd)
               (memq hd '(c-declare c-lambda c-define c-define-type c-initialize
                          ##c-code ##c-declare ##c-lambda ##c-define ##c-initialize)))
        #t
        (or (scm-code-has-foreign? hd)
            (scm-code-has-foreign? (cdr form))))))
   ((vector? form)
    (let ((n (vector-length form)))
      (let lp ((i 0))
        (and (fx< i n)
             (or (scm-code-has-foreign? (vector-ref form i))
                 (lp (fx1+ i)))))))
   (else #f)))

;; Fail-closed check whether an on-disk `.scm` file contains Gambit C FFI forms.
;; Returns `#t` on any parse/I/O error (re-raising `terminated-thread-exception?`)
;; so freshness checks never falsely treat an FFI `.scm` as pure-Scheme.
(def (scm-file-has-foreign-forms? path)
  (with-catch
   (lambda (exn)
     (if (terminated-thread-exception? exn)
       (raise exn)
       #t))
   (lambda ()
     (call-with-input-file path
       (lambda (p)
         (let lp ()
           (let ((datum (read p)))
             (cond
              ((eof-object? datum) #f)
              ((scm-code-has-foreign? datum) #t)
              (else (lp))))))))))

;; Resolve effective Zero-C pure-Scheme fast-runtime flag from explicit opt-in
;; (`fast-runtime: #t` / `--dev`) or environment (`GERBIL_FAST_RUNTIME=interpreted`).
;; Strictly fails closed (`#f`) for Gerbil toolchain builds (`GERBIL_BUILD_PREFIX`),
;; release/optimized/balanced tiers, or explicit `GERBIL_FAST_RUNTIME=native|0|false|off`
;; (`inv_ZeroCFailClosedOnFfiAndRelease`).
(def (gsc-resolve-fast-runtime-flag (explicit? #f) (environment #f))
  (let* ((bp (gsc-env-lookup "GERBIL_BUILD_PREFIX" environment))
         (is-tc (and (string? bp) (fx> (string-length bp) 0)))
         (env-opt (or (gsc-env-truthy? (gsc-env-lookup "GERBIL_BUILD_OPTIMIZED" environment))
                      (gsc-env-truthy? (gsc-env-lookup "GERBIL_BUILD_RELEASE" environment))))
         (env-tier (gsc-parse-cc-tier-env (gsc-env-lookup "GERBIL_CC_TIER" environment)))
         (raw-rt (gsc-env-lookup "GERBIL_FAST_RUNTIME" environment))
         (rt-mode (and (string? raw-rt) (gsc-ascii-trim-downcase raw-rt))))
    (and (not is-tc)
         (not env-opt)
         (not (eq? env-tier 'release))
         (not (eq? env-tier 'balanced))
         (not (equal? rt-mode "native"))
         (not (equal? rt-mode "0"))
         (not (equal? rt-mode "false"))
         (not (equal? rt-mode "off"))
         (or (and explicit? #t)
             (equal? rt-mode "interpreted")
             (equal? rt-mode "1")
             (equal? rt-mode "true")
             (equal? rt-mode "on")))))

;; Decide whether runtime (`phi? = #f`, e.g. `~0.scm` & pure loader `.scm`) native
;; C/object compilation can be skipped in favor of direct Gambit `.scm` loading.
;; Strictly fail-closed (`#f`) unless Zero-C Dev Tier is active, target is `'C`,
;; and the spec carries no `-ld-options` (`inv_ZeroCFailClosedOnFfiAndRelease`).
(def (gsc-skip-runtime-native? (environment #f)
                               (gsc-opts (current-compile-gsc-options))
                               (target (or (current-compilation-target) 'C))
                               (fast-runtime? (current-compile-fast-runtime)))
  (and (eq? target 'C)
       (not (gsc-opts-has-ld-options? gsc-opts))
       (gsc-resolve-fast-runtime-flag fast-runtime? environment)))

;; Unlink any stale native artifacts (disk `.oN` overrides and staged
;; `.bundle-obj/*{.c,.o,.d,.opt-sig,.ldd}`) when switching to interpreted mode
;; (`phi? = #t` or pure-Scheme Zero-C Dev Tier `phi? = #f`) so stale native
;; objects can never shadow fresher `.scm` (`inv_ZeroCNoStaleNativeShadow`).
(def (cleanup-stale-native-artifacts! scm-path)
  (let* ((input (path-expand scm-path))
         (base (path-strip-extension input)))
    (delete-all-compiled-objects! base)
    (let ((pkg-libdir (current-compile-bundle-libdir)))
      (when (and (string? pkg-libdir) (file-exists? input))
        (let* ((libdir (path-expand "" (path-normalize (path-expand pkg-libdir))))
               (stage-dir (path-expand ".bundle-obj" libdir))
               (norm-input (path-normalize input)))
          (when (and (string-prefix? libdir norm-input)
                     (equal? (path-extension norm-input) ".scm"))
            (let* ((rel (path-strip-extension
                         (substring norm-input (string-length libdir) (string-length norm-input))))
                   (stage-base (path-expand rel stage-dir)))
              (for-each
                (lambda (ext)
                  (let ((p (string-append stage-base ext)))
                    (when (file-exists? p)
                      (with-catch void (lambda () (delete-file p))))))
                '(".c" ".o" ".d" ".opt-sig" ".ldd")))))))))

(def (cleanup-stale-phi-native-artifacts! scm-path)
  (cleanup-stale-native-artifacts! scm-path))

(def (compile-scm-file path code (phi? #f) (static-path #f) (ts-sym #f) (foreign? #f))
  (verbose "compile " path)
  (let* ((rt-cutoff? #f)
         (cg-mode (gsc-codegen-mode phi?))
         (changed?
          (if phi?
            (with-output-to-scheme-file/if-changed path
              (lambda ()
                (pretty-print
                 (if (eq? cg-mode 'no-inl-prim)
                   '(declare
                      (block)
                      (standard-bindings)
                      (extended-bindings)
                      (inlining-limit 0)
                      (not inline-primitives))
                   '(declare
                      (block)
                      (standard-bindings)
                      (extended-bindings)
                      (inlining-limit 200))))
                ;; Fall back from single-host to procedure hosts above 8192 labels to
                ;; bound GCC memory on large generated macro-support and runtime units.
                (when (and (eq? (current-compilation-target) 'C)
                           (or (compiler-os-linux?) (compiler-os-darwin?)))
                  (pretty-print '(##meta-info cc-options "-D___SINGLE_HOST_LIMIT=8192")))
                (emit-scm-code code))
              #f
              #f)
            (let ((emit-runtime
                   (lambda ()
                     (pretty-print
                      (case cg-mode
                        ((no-inl-prim)
                         '(declare
                            (block)
                            (standard-bindings)
                            (extended-bindings)
                            (inlining-limit 0)
                            (not inline-primitives)))
                        ((inl0)
                         '(declare
                            (block)
                            (standard-bindings)
                            (extended-bindings)
                            (inlining-limit 0)))
                        (else
                         '(declare
                            (block)
                            (standard-bindings)
                            (extended-bindings)))))
                     (when (and (eq? (current-compilation-target) 'C)
                                (compiler-os-linux?)
                                static-path
                                (not (gerbil-toolchain-static-path? static-path)))
                       (pretty-print '(##meta-info cc-options "-D___SINGLE_HOST_LIMIT=8192")))
                     (emit-scm-code code))))
              (if ts-sym
;; Action-level runtime ~0.scm & static/*.scm Early Cutoff.
                (let ((tmp (next-atomic-tmp-path path))
                      (done? #f))
                  (unwind-protect
                    (begin
                      (with-output-to-file [path: tmp . scheme-file-settings] emit-runtime)
                      (if (and (file-exists? path)
                               (runtime-native-output-fresh? path static-path)
                               (files-byte-equal-ignoring-timestamp? tmp path ts-sym))
                        (begin
                          (delete-file tmp)
                          (set! done? #t)
                          (set! rt-cutoff? #t)
                          (record-compilation-file! path)
                          (when static-path
                            (record-compilation-file! static-path))
                          #f)
                        (begin
                          (rename-file tmp path #t)
                          (set! done? #t)
                          (record-compilation-file! path)
                          #t)))
                    (when (and (not done?) (file-exists? tmp))
                      (with-catch void (lambda () (delete-file tmp))))))
                (begin
                  (with-output-to-scheme-file path emit-runtime)
                  #t))))))
    (when (and static-path (not rt-cutoff?))
      (let ((tmp (next-atomic-tmp-path static-path))
            (moved? #f))
        (unwind-protect
          (begin
            (copy-file path tmp)
            (rename-file tmp static-path #t)
            (set! moved? #t)
            (record-compilation-file! static-path))
          (when (and (not moved?) (file-exists? tmp))
            (with-catch void (lambda () (delete-file tmp)))))))
    (if (cond
         (phi?
          (and (not foreign?)
               (not (scm-code-has-foreign? code))
               (gsc-skip-phi-native?)))
         (else
          (and (not foreign?)
               (not (scm-code-has-foreign? code))
               (gsc-skip-runtime-native?))))
      (cleanup-stale-native-artifacts! path)
      (unless (or rt-cutoff?
                  (and phi? (not changed?) (phi-native-output-fresh? path)))
        (cond
         ((and (current-compile-invoke-gsc) (current-compilation-output))
          => (lambda (output)
               (let* ((input (path-expand path))
                      (program (string-copy (gerbil-gsc)))
                      (cwd (string-copy (current-directory)))
                      (args (map string-copy (gsc-compile-file-arguments path phi?)))
                      (env (map (lambda (entry) (string-append (car entry) "=" (cdr entry)))
                                (get-environment-variables))))
                 (with-lock (vector-ref output 0)
                   (lambda ()
                     (when (hash-get (vector-ref output 3) input)
                       (error "Duplicate native compilation input" input))
                     (hash-put! (vector-ref output 3) input #t)
                     (vector-set! output 2
                       (cons [program cwd input phi? args env]
                             (vector-ref output 2))))))))
         ((current-compile-invoke-gsc)
          (if (current-compile-parallel)
            (gsc-submit-dynamic-file-jobs! (gerbil-gsc) (path-expand path) phi?
                                           (gsc-compile-file-arguments path phi?))
            (gsc-compile-file path phi?))))))
    changed?))

(def (gsc-link-options (phi? #f))
  (let lp ((rest (current-compile-gsc-options)) (opts []))
    (match rest
      (["-cc-options" _ . rest]
       (lp rest opts))
      (["-ld-options" _ . rest]
       (lp rest opts))
      ([opt . rest]
       (lp rest (cons opt opts)))
      (else
       (case (current-compile-debug)
         ((loc)
          ["-debug-location" "-track-scheme" (reverse opts) ...])
         ((#f)
          (reverse opts))
         (else
          ["-debug-source" "-track-scheme" (reverse opts) ...]))))))

;; Prepend `-O0` for unoptimized (`optimize: #f`) non-VisualC compiles when
;; the caller supplied no explicit `-O*` flag, automatically engaging the
;; fail-closed fast `-O0` C backend while preserving explicit user `-O*` flags
;; and production `optimize: #t` defaults.
(def (gsc-apply-unopt-cc-options ordered optimize?)
  (if (compiler-os-visualc?)
    ordered
    (if (and (not optimize?)
             (not (gsc-last-opt-flag (or (flatten-gsc-cc-options ordered) []))))
      ["-cc-options" "-O0" ordered ...]
      ordered)))

(def (gsc-cc-options (phi? #f) static: (static? #f))
  (if phi?
    (if (and (current-compile-debug) (not (eq? (current-compile-debug) 'loc)))
      ["-cc-options" "-g"]
      [])
    (let lp ((rest (current-compile-gsc-options)) (opts []))
      (match rest
        (["-cc-options" (and opt "-Bstatic") . rest]
         (if static?
           (lp rest (cons* opt "-cc-options" opts))
           (lp rest opts)))
        (["-cc-options" opt . rest]
         (lp rest (cons* opt "-cc-options" opts)))
        (["-ld-options" _ . rest]
         (lp rest opts))
        ([_ . rest]
         (lp rest opts))
        (else
         (let* ((ordered (reverse! opts))
                (ordered (if (and (current-compile-debug) (not (eq? (current-compile-debug) 'loc)))
                           ["-cc-options" "-g" ordered ...]
                           ordered)))
           (gsc-apply-unopt-cc-options ordered (current-compile-optimize))))))))

(def (gsc-ld-options (phi? #f) static: (static? #f))
  (if phi?
    []
    (let lp ((rest (current-compile-gsc-options)) (opts []))
      (match rest
        (["-ld-options" (and opt "-static") . rest]
         (if static?
           (lp rest (cons* opt "-ld-options" opts))
           (lp rest opts)))
        (["-ld-options" opt . rest]
         (lp rest (cons* opt "-ld-options" opts)))
        (["-cc-options" _ . rest]
         (lp rest opts))
        ([_ . rest]
         (lp rest opts))
        (else
         (reverse! opts))))))

(def (gsc-static-include-options staticdir)
  (let (user-staticdir
        (path-expand
            (path-expand "lib/static" (gerbil-path))))
    ["-cc-options" (string-append "-I " staticdir " -I "  user-staticdir)]))

(def (gcc-ld-options)
    (let lp ((rest (current-compile-gsc-options)) (opts []))
      (match rest
        (["-cc-options" _ . rest]
         (lp rest opts))
        (["-ld-options" opt . rest]
         (lp rest
             (append opts (filter not-string-empty? (string-split opt #\space)))))
        ([_ . rest]
         (lp rest opts))
        (else opts))))

(def (not-string-empty? str)
  (not (string-empty? str)))

(def (replace-extension path ext)
  (string-append (path-strip-extension path) ext))

(def (replace-extension-with-c path)
  (replace-extension path ".c"))

(def (replace-extension-with-object path)
  (replace-extension path compiler-obj-suffix))

(def (gerbil-toolchain-static-path? path)
  (string-prefix?
   (string-append (path-expand "lib/static"
                               (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))
                  "/")
   (path-expand path)))

(def (gsc-compile-file-arguments path phi?)
  (let ((gsc-link-opts (gsc-link-options phi?))
        (gsc-cc-opts (gsc-cc-options phi?))
        (gsc-ld-opts (gsc-ld-options phi?)))
    [gsc-cc-opts ... gsc-ld-opts ... gsc-link-opts ... path]))

(def (split-gsc-compile-args args)
  (let loop ((rest args) (cc []) (ld []) (link []))
    (match rest
      ([_] (values (reverse cc) (reverse ld) (reverse link)))
      (["-cc-options" val . tail]
       (loop tail (cons* val "-cc-options" cc) ld link))
      (["-ld-options" val . tail]
       (loop tail cc
             (foldl cons ld (filter not-string-empty? (string-split val #\space)))
             link))
      ([opt . tail]
       (loop tail cc ld (cons opt link)))
      (else (values (reverse cc) (reverse ld) (reverse link))))))

(def bundle-excluded-std-prefixes
  '("std/foreign-test-support"
    "std/gambit-sharp"))

(def (bundle-excluded-std? rel)
  (ormap (lambda (prefix) (string-prefix? prefix rel))
         bundle-excluded-std-prefixes))

;; Strictly recognize a pure Gerbil module loader .scm file consisting solely of
;; (declare ...), nested (begin ...), and (load-module "<string>") forms.
;; Returns the ordered list of dependency strings if pure, or #f otherwise.
;; Streams forms and aborts on the first non-loader form so large compiled
;; `.scm` files are rejected in O(1) without reading their full bodies.
(def (extract-pure-loader-deps path)
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (call-with-input-file path
       (lambda (port)
         (let ((deps [])
               (pure? #t)
               (saw-form? #f))
           (def (walk e)
             (when pure?
               (cond
                ((not (pair? e))
                 (set! pure? #f))
                ((eq? (car e) 'declare)
                 (void))
                ((eq? (car e) 'begin)
                 (let lp ((rest (cdr e)))
                   (cond
                    ((null? rest) (void))
                    ((pair? rest)
                     (walk (car rest))
                     (lp (cdr rest)))
                    (else (set! pure? #f)))))
                ((and (eq? (car e) 'load-module)
                      (pair? (cdr e))
                      (null? (cddr e))
                      (string? (cadr e)))
                 (set! deps (cons (cadr e) deps)))
                (else
                 (set! pure? #f)))))
           (let lp ()
             (when pure?
               (let (e (read port))
                 (unless (eof-object? e)
                   (set! saw-form? #t)
                   (walk e)
                   (lp)))))
           (and saw-form? pure? (reverse deps))))))))

(def +gambuild-obj-config-cache+ (make-hash-table))
(def +gambuild-dyn-config-cache+ (make-hash-table))
(def +fast-o0-cc-probe-cache+ (make-hash-table))

(def (gsc-fast-o0-env-value environment)
  (if environment
    (env-list-ref environment "GERBIL_FAST_CC")
    (getenv "GERBIL_FAST_CC" #f)))

(def (gsc-fast-o0-opt-out? val)
  (and (string? val)
       (or (equal? val "0")
           (equal? val "off")
           (equal? val "OFF")
           (equal? val "false")
           (equal? val "FALSE")
           (equal? val "no")
           (equal? val "disabled"))))

(def (gsc-gcc-compiler-path? cc)
  (and (string? cc)
       (let ((base (path-strip-directory cc)))
         (or (equal? base "gcc")
             (string-prefix? "gcc-" base)
             (equal? base "g++")
             (string-prefix? "g++-" base)))))

(def (gsc-opt-level-flag? f)
  (and (string? f)
       (or (equal? f "-O")
           (equal? f "-O0")
           (equal? f "-O1")
           (equal? f "-O2")
           (equal? f "-O3")
           (equal? f "-Os")
           (equal? f "-Ofast")
           (equal? f "-Og")
           (equal? f "-Oz"))))

(def (gsc-last-opt-flag . flag-lists)
  (let lp-lists ((ls flag-lists) (last-opt #f))
    (if (null? ls)
      last-opt
      (let lp ((fs (car ls)) (cur last-opt))
        (if (null? fs)
          (lp-lists (cdr ls) cur)
          (let ((f (car fs)))
            (lp (cdr fs) (if (gsc-opt-level-flag? f) f cur))))))))

(def (gsc-fast-o0-gcc-only-base-flag? f)
  (or (gsc-opt-level-flag? f)
      (equal? f "-pipe")
      (equal? f "-fschedule-insns")
      (equal? f "-fschedule-insns2")
      (equal? f "-fmodulo-sched")
      (equal? f "-freschedule-modulo-scheduled-loops")
      (equal? f "-foptimize-sibling-calls")
      (equal? f "-fipa-ra")
      (equal? f "-fno-ipa-ra")
      (equal? f "-fmove-loop-invariants")
      (equal? f "-fno-move-loop-invariants")
      (equal? f "-fexpensive-optimizations")
      (equal? f "-fgcse")
      (equal? f "-fno-gcse")
      (equal? f "-fno-keep-inline-dllexport")
      (equal? f "-fno-var-tracking")
      (equal? f "-fno-var-tracking-assignments")
      (equal? f "-ftrack-macro-expansion=0")
      (equal? f "-Wdisabled-optimization")))

(def (gsc-fast-o0-safe-f-flag? f)
  (or (equal? f "-fPIC")
      (equal? f "-fpic")
      (equal? f "-fno-common")
      (equal? f "-fwrapv")
      (equal? f "-fno-strict-aliasing")
      (equal? f "-fno-trapping-math")
      (equal? f "-fno-math-errno")
      (equal? f "-fomit-frame-pointer")
      (equal? f "-fno-omit-frame-pointer")
      (equal? f "-fvisibility=hidden")
      (equal? f "-fvisibility=default")))

;; Rewrite Gambit's configured GCC base flags for Clang -O0 while preserving
;; every ABI-defining flag (`-D___*`, `-U*`, `-I*`, `-std=*`, `-fPIC`, `-fwrapv`,
;; `-fno-strict-aliasing`, `-bundle`, `-Wl,*`). Returns `#f` (fail-closed) if
;; any unrecognized `-f*` or `-specs=*` flag is encountered.
(def (gsc-rewrite-fast-o0-base-flags base-flags)
  (let lp ((fs base-flags) (acc '()))
    (if (null? fs)
      (cons "-O0" (reverse acc))
      (let ((f (car fs)))
        (cond
         ((not (string? f)) #f)
         ((gsc-fast-o0-gcc-only-base-flag? f)
          (lp (cdr fs) acc))
         ((or (string-prefix? "-specs=" f)
              (string-prefix? "-fsanitize" f)
              (string-prefix? "-fprofile" f)
              (string-prefix? "-flto" f)
              (string-prefix? "-fplugin" f))
          #f)
         ((and (string-prefix? "-f" f)
               (not (gsc-fast-o0-safe-f-flag? f)))
          #f)
         (else
          (lp (cdr fs) (cons f acc))))))))

;; Fail-closed check for user/meta flags passed alongside `-O0`.
(def (gsc-fast-o0-user-flags-safe? flags)
  (let lp ((fs flags))
    (if (null? fs)
      #t
      (let ((f (car fs)))
        (cond
         ((not (string? f)) #f)
         ((or (string-prefix? "-fsanitize" f)
              (string-prefix? "-fprofile" f)
              (string-prefix? "-flto" f)
              (string-prefix? "-fplugin" f)
              (string-prefix? "-specs=" f)
              (string-prefix? "-B" f)
              (string-prefix? "-Wa," f)
              (string-prefix? "-Wp," f)
              (equal? f "-x")
              (equal? f "-save-temps")
              (equal? f "-include-pch"))
          #f)
         ((and (string-prefix? "-f" f)
               (not (gsc-fast-o0-safe-f-flag? f)))
          #f)
         (else (lp (cdr fs))))))))

(def (gsc-fast-o0-opt-in-auto? val)
  (and (string? val)
       (or (equal? val "1")
           (equal? val "on")
           (equal? val "ON")
           (equal? val "true")
           (equal? val "TRUE")
           (equal? val "yes")
           (equal? val "auto"))))

(def (gsc-find-executable-in-path name environment)
  (let* ((path-env (or (and environment (env-list-ref environment "PATH"))
                       (getenv "PATH" #f)))
         (dirs (if (and (string? path-env) (fx> (string-length path-env) 0))
                 (string-split path-env #\:)
                 '())))
    (let lp ((rest dirs))
      (if (null? rest)
        #f
        (let* ((d (car rest))
               (cand (if (fx> (string-length d) 0) (path-expand name d) #f)))
          (if (and cand
                   (file-exists? cand)
                   (not (eq? (file-type cand) 'directory)))
            cand
            (lp (cdr rest))))))))

(def (gsc-fast-o0-candidate-cc environment)
  (let ((ev (gsc-fast-o0-env-value environment)))
    (cond
     ((gsc-fast-o0-opt-out? ev)
      #f)
     ((gsc-fast-o0-opt-in-auto? ev)
      (gsc-find-executable-in-path "clang" environment))
     ((or (not (string? ev))
          (fx= (string-length ev) 0))
      (and (compiler-os-darwin?)
           (gsc-find-executable-in-path "clang" environment)))
     ((string-contains-sub? ev "/")
      (and (file-exists? ev) ev))
     (else
      (gsc-find-executable-in-path ev environment)))))

;; Single-flight cached C23 integrated-assembler probe for the fast `-O0` clang binary.
(def (gsc-probe-fast-o0-cc! cc-path environment)
  (with-driver-mutex
   (cond
    ((hash-key? +fast-o0-cc-probe-cache+ cc-path)
     (hash-ref +fast-o0-cc-probe-cache+ cc-path))
    (else
     (let* ((tmp-root (or (getenv "TMPDIR" #f) "/tmp"))
            (tmp-dir (with-catch
                       (lambda (e)
                         (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
                           #f
                           (raise e)))
                       (lambda ()
                         (create-temporary-directory
                          [path: (path-expand "gerbil-fastcc-probe" tmp-root)
                           permissions: #o700]))))
            (ok?
             (and tmp-dir
                  (let ((c-file (path-expand "probe.c" tmp-dir))
                        (o-file (path-expand "probe.o" tmp-dir)))
                    (unwind-protect
                      (with-catch
                        (lambda (e)
                          (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
                            #f
                            (raise e)))
                        (lambda ()
                          (call-with-output-file c-file
                            (lambda (p) (display "thread_local int __gerbil_c23_probe = 0;\n" p)))
                          (let* ((proc (open-process
                                        (list path: cc-path
                                              arguments: ["-std=c23" "-O0" "-fPIC" "-c" c-file "-o" o-file]
                                              stdin-redirection: #f
                                              stdout-redirection: #t
                                              stderr-redirection: #t)))
                                 (status (unwind-protect
                                           (begin (read-line proc #f) (process-status proc))
                                           (with-catch
                                             (lambda (e)
                                               (if (os-exception? e) #f (raise e)))
                                             (lambda () (close-port proc))))))
                            (and (zero? status) (file-exists? o-file)))))
                      (with-catch
                        (lambda (e)
                          (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
                            #f
                            (raise e)))
                        (lambda ()
                          (when (file-exists? c-file) (delete-file c-file))
                          (when (file-exists? o-file) (delete-file o-file))
                          (when (file-exists? tmp-dir) (delete-directory tmp-dir)))))))))
       (hash-put! +fast-o0-cc-probe-cache+ cc-path (if ok? #t #f))
       (if ok? #t #f))))))

;; Resolve an ABI-compatible Darwin integrated-assembler `-O0` C compiler plan
;; `(list fast-cc rewritten-base-flags)` when Gambit is configured with GCC and
;; the effective compile unit is `-O0` (e.g., macro `~1`/`~2` phases, linkfiles,
;; or explicit `-O0` builds). Strictly fails closed (`#f`) otherwise.
(def (gsc-resolve-fast-o0-cc-plan cc base-flags extra-flags meta-flags c-path (environment #f))
  (let ((cand (gsc-fast-o0-candidate-cc environment)))
    (and cand
         (gsc-gcc-compiler-path? cc)
         (string? c-path)
         (equal? (path-extension c-path) ".c")
         (list? base-flags)
         (list? extra-flags)
         (list? meta-flags)
         (equal? (gsc-last-opt-flag base-flags extra-flags meta-flags) "-O0")
         (gsc-fast-o0-user-flags-safe? extra-flags)
         (gsc-fast-o0-user-flags-safe? meta-flags)
         (let ((clean-base (gsc-rewrite-fast-o0-base-flags base-flags)))
           (and clean-base
                (gsc-probe-fast-o0-cc! cand environment)
                (list cand clean-base))))))

;; Canonical backend tag for CAS keys and opt-sig files so toggling
;; `GERBIL_FAST_CC` never collides across GCC and fast-clang `-O0` objects.
(def (gsc-fast-o0-cc-sig cc-cfg extra-flags (environment #f))
  (and (pair? cc-cfg)
       (pair? (cdr cc-cfg))
       (list? extra-flags)
       (let ((plan (gsc-resolve-fast-o0-cc-plan
                    (car cc-cfg) (cadr cc-cfg) extra-flags [] "unit.c" environment)))
         (and plan (car plan)))))

(def (string-contains-sub? str sub)
  (let ((slen (string-length str))
        (nlen (string-length sub)))
    (let lp ((i 0))
      (and (fx<= (fx+ i nlen) slen)
           (or (string=? (substring str i (fx+ i nlen)) sub)
               (lp (fx1+ i)))))))

(def (env-list-ref env name)
  (and (list? env)
       (let (prefix (string-append name "="))
         (let loop ((rest env))
           (match rest
             ([entry . tail]
              (if (string-prefix? prefix entry)
                (substring entry (string-length prefix) (string-length entry))
                (loop tail)))
             (else #f))))))

(def (simple-shell-flags? str)
  (let (len (string-length str))
    (let loop ((i 0))
      (if (fx< i len)
        (let (c (string-ref str i))
          (if (or (eqv? c #\") (eqv? c #\') (eqv? c #\$) (eqv? c #\`) (eqv? c #\\))
            #f
            (loop (fx1+ i))))
        #t))))

(def (split-simple-flags str)
  (and (string? str)
       (simple-shell-flags? str)
       (let* ((normalized
               (string-map (lambda (c)
                             (if (or (eqv? c #\tab) (eqv? c #\newline) (eqv? c #\return))
                               #\space
                               c))
                           str))
              (parts (filter not-string-empty? (string-split normalized #\space))))
         parts)))

(def (query-gambuild-var gambuild var environment)
  (with-catch
   (lambda (e)
     (if (terminated-thread-exception? e) (raise e) #f))
   (lambda ()
     (let (proc (open-process [path: gambuild arguments: [var]
                                     (if environment [environment: environment] []) ...
                                     stdout-redirection: #t
                                     stderr-redirection: #f]))
       (unwind-protect
         (let* ((out (read-line proc #f))
                (status (process-status proc)))
           (and (zero? status) (string? out) out))
         (with-catch void (lambda () (close-port proc))))))))

(def (gambuild-obj-config program environment)
  (if (compiler-os-visualc?)
    #f
    (let* ((prog-dir (path-directory (path-expand program)))
           (gambuild (path-expand "gambuild-C" prog-dir))
           (corcxx (if environment
                     (env-list-ref environment "CORCXXFLAGS_GAMBUILD")
                     (getenv "CORCXXFLAGS_GAMBUILD" #f)))
           (cache-key (cons gambuild corcxx)))
      (with-driver-mutex
       (cond
        ((hash-key? +gambuild-obj-config-cache+ cache-key)
         (hash-ref +gambuild-obj-config-cache+ cache-key))
        (else
         (let* ((prefix-dir (path-directory (path-strip-trailing-directory-separator prog-dir)))
                (incdir (path-expand "include" prefix-dir))
                (cfg
                 (and (file-exists? gambuild)
                      (file-exists? (path-expand "gambit.h" incdir))
                      (let* ((cc-raw (query-gambuild-var gambuild "C_COMPILER" environment))
                             (cc-parts (split-simple-flags cc-raw))
                             (opt-parts (split-simple-flags (query-gambuild-var gambuild "FLAGS_OPT" environment)))
                             (obj-parts (split-simple-flags (query-gambuild-var gambuild "FLAGS_OBJ" environment)))
                             (def-parts (split-simple-flags (query-gambuild-var gambuild "DEFS_OBJ" environment))))
                        (and cc-parts (= (length cc-parts) 1)
                             opt-parts obj-parts def-parts
                             [(car cc-parts)
                              (append opt-parts obj-parts def-parts
                                      [(string-append "-I" incdir)])])))))
           (hash-put! +gambuild-obj-config-cache+ cache-key cfg)
           cfg)))))))

;; Scan only the #ifdef ___LINKER_INFO header block at the top of a gsc-generated
;; .c file for gambuild meta-info directives. Returns a list of plain flags, or
;; #f to fall back to gsc -obj when pkg-config or conditional cc-options exist.
(def (extract-c-meta-cc-options c-path)
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (call-with-input-file c-path
       (lambda (port)
         (let (first (read-line port))
           (if (not (equal? first "#ifdef ___LINKER_INFO"))
             []
             (let ((cc-prefix " #|*/\"*/\"cc-options|#")
                   (pkg-prefix " #|*/\"*/\"pkg-config"))
               (let loop ((acc []))
                 (let (line (read-line port))
                   (cond
                    ((or (eof-object? line) (equal? line "#else"))
                     (reverse acc))
                    ((string-prefix? pkg-prefix line)
                     #f)
                    ((string-prefix? cc-prefix line)
                     (let* ((rest (substring line (string-length cc-prefix) (string-length line)))
                            (val (and (> (string-length rest) 0)
                                      (eqv? (string-ref rest 0) #\")
                                      (call-with-input-string rest read)))
                            (flags (and (string? val) (split-simple-flags val))))
                       (if flags
                         (loop (append (reverse flags) acc))
                         #f)))
                    (else (loop acc)))))))))))))

(def (flatten-gsc-cc-options cc-opts)
  (let loop ((rest cc-opts) (acc []))
    (match rest
      ([] (reverse acc))
      (["-cc-options" val . tail]
       (let (flags (split-simple-flags val))
         (if flags
           (loop tail (append (reverse flags) acc))
           #f)))
      (else #f))))

(defstruct gsc-worker (proc key seq jobs gen closed?))

(def +gsc-worker-pool-mx+ (make-mutex 'compiler/gsc-worker-pool))
(def +gsc-worker-pool-cv+ (make-condition-variable 'compiler/gsc-worker-pool))
(def +gsc-worker-pool+ (make-hash-table))
(def +gsc-worker-pool-gen+ 0)
(def +gsc-worker-live-count+ 0)
(def +gsc-worker-recycle-count+ 0)
(def +gsc-worker-max-jobs+ 64)
(def +pending-exe-temp-dirs+ [])

;; (`inv_GscWorkerPoolBoundedAndDrained`, `inv_AdaptiveGscPoolNotHardCapped`,
;; `inv_GscPoolBoundedByPCoresAndRam`):
;; Scale persistent `gsc -i` worker pool adaptively to `min(cores, P-cores, RAM-GB)`
;; under the unified AIMD + memory-weighted + POSIX FIFO admission governor (removing
;; the artificial `ceil(cores/2)` throttle that stalled Stage-1 Scheme->C bursts).
(def (gsc-worker-pool-cap)
  (let* ((c (max 1 (available-build-cores)))
         (p (max 1 (available-perf-cores)))
         (mem-cap (max 1 (quotient (available-host-mem-mb) 1024))))
    (max 1 (min c p mem-cap))))

(def (gsc-worker-pool-active-count)
  (with-lock +gsc-worker-pool-mx+
    (lambda () +gsc-worker-live-count+)))

(def (gsc-worker-pool-recycle-count)
  (with-lock +gsc-worker-pool-mx+
    (lambda () +gsc-worker-recycle-count+)))

(def (register-exe-temp-dir! dir)
  (with-driver-mutex
   (set! +pending-exe-temp-dirs+ (cons dir +pending-exe-temp-dirs+))))

(def (cleanup-exe-temp-dirs!)
  (let (temp-dirs
        (with-driver-mutex
         (let (ds +pending-exe-temp-dirs+)
           (set! +pending-exe-temp-dirs+ [])
           ds)))
    (for-each (lambda (dir)
                (when (file-exists? dir)
                  (delete-directory* dir)))
              temp-dirs)))

(register-compile-executor-cleanup! cleanup-exe-temp-dirs!)

;; Persistent gsc -i loop: compiles Scheme files via compile-file-to-target
;; without re-spawning gsc and re-parsing _gambit#.scm on every module.
;; Saves/restores ##cond-expand-features, ##interaction-cte, current-directory,
;; and current-readtable via dynamic-wind around every compilation, captures
;; compiler diagnostics into a string returned in the framed reply (preventing
;; protocol corruption and avoiding duplicate diagnostics on compile errors),
;; and checks (string? res) so internal c#cf errors never report ok.
(def +gsc-worker-loop-expr+
  (string-append
   "(let ((proto-in (current-input-port))"
   "      (proto-out (current-output-port))"
   "      (base-rt (##readtable-copy (current-readtable))))"
   "  (let loop ()"
   "    (let ((req (read proto-in)))"
   "      (if (not (eof-object? req))"
   "        (let* ((seq (car req))"
   "               (cwd (cadr req))"
   "               (scm (caddr req))"
   "               (out (cadddr req))"
   "               (opts (car (cddddr req)))"
   "               (diag-port (open-output-string))"
   "               (saved-features (##cond-expand-features))"
   "               (saved-cte ##interaction-cte)"
   "               (saved-dir (current-directory))"
   "               (saved-rt (current-readtable))"
   "               (status"
   "                (dynamic-wind"
   "                  (lambda () #f)"
   "                  (lambda ()"
   "                    (with-exception-catcher"
   "                      (lambda (e)"
   "                        (display-exception e diag-port)"
   "                        (quote err))"
   "                      (lambda ()"
   "                        (current-directory cwd)"
   "                        (current-readtable (##readtable-copy base-rt))"
   "                        (parameterize ((current-error-port diag-port)"
   "                                       (current-output-port diag-port))"
   "                          (let ((res (if (pair? scm)"
   "                                       (link-flat scm output: out linker-name: opts)"
   "                                       (compile-file-to-target scm output: out options: opts))))"
   "                            (if (and (string? res) (file-exists? out))"
   "                              (quote ok)"
   "                              (quote err)))))))"
   "                  (lambda ()"
   "                    (##cond-expand-features saved-features)"
   "                    (set! ##interaction-cte saved-cte)"
   "                    (current-directory saved-dir)"
   "                    (current-readtable saved-rt)))))"
   "          (let* ((ps0 (##process-statistics))"
   "                 (h0 (max (f64vector-ref ps0 15) (+ (f64vector-ref ps0 17) (f64vector-ref ps0 19))))"
   "                 (cap (##get-max-heap))"
   "                 (gc-thresh (if (> cap 0) (* 0.25 cap) 134217728.0)))"
   "            (when (> h0 gc-thresh) (##gc))"
   "            (let* ((ps (##process-statistics))"
   "                   (heap (max (f64vector-ref ps 15) (+ (f64vector-ref ps 17) (f64vector-ref ps 19))))"
   "                   (limit (if (> cap 0) (* 0.5 cap) 268435456.0))"
   "                   (recycle? (> heap limit)))"
   "              (write (list (quote gerbil-gsc-reply) seq status (get-output-string diag-port) recycle?) proto-out)"
   "              (newline proto-out)"
   "              (force-output proto-out)"
   "              (if (not recycle?) (loop)))))))))"))

(def (gsc-worker-close! w)
  (let ((should-close?
         (with-lock +gsc-worker-pool-mx+
           (lambda ()
             (if (gsc-worker-closed? w)
               #f
               (begin
                 (set! (gsc-worker-closed? w) #t)
                 (when (fx> +gsc-worker-live-count+ 0)
                   (set! +gsc-worker-live-count+ (fx1- +gsc-worker-live-count+)))
                 (__runtime-cv-broadcast! +gsc-worker-pool-cv+)
                 #t))))))
    (when should-close?
      (let (proc (gsc-worker-proc w))
        (with-catch void (lambda () (close-output-port proc)))
        (with-catch void (lambda () (process-status proc)))
        (with-catch void (lambda () (close-port proc)))))))

(def (gsc-worker-pool-shutdown!)
  (let (all-workers
        (with-lock +gsc-worker-pool-mx+
          (lambda ()
            (set! +gsc-worker-pool-gen+ (fx1+ +gsc-worker-pool-gen+))
            (let (ws [])
              (hash-for-each (lambda (_ bucket) (set! ws (append bucket ws)))
                             +gsc-worker-pool+)
              (hash-clear! +gsc-worker-pool+)
              ws))))
    (for-each gsc-worker-close! all-workers)))

(def (gsc-worker-pop-any-idle!)
  ;; Caller holds +gsc-worker-pool-mx+. Evict one idle worker from any bucket.
  (let ((found #f)
        (found-key #f))
    (hash-for-each
     (lambda (k bucket)
       (when (and (not found) (pair? bucket))
         (set! found (car bucket))
         (set! found-key k)))
     +gsc-worker-pool+)
    (when found
      (let ((rest (cdr (hash-ref +gsc-worker-pool+ found-key []))))
        (if (pair? rest)
          (hash-put! +gsc-worker-pool+ found-key rest)
          (hash-remove! +gsc-worker-pool+ found-key))))
    found))

(def (gsc-worker-checkout key program init-e-args environment)
  (let ((cap (gsc-worker-pool-cap))
        (self (##current-thread)))
    (let loop ()
      (let* ((state (##vector 0))
             (eh (##current-exception-handler))
             (action
              (##with-exception-handler
               (lambda (e)
                 (declare (not interrupts-enabled))
                 (__runtime-mx-unlock-if-held! +gsc-worker-pool-mx+ self state)
                 (eh e))
               (lambda ()
                 (__runtime-mx-lock-into! +gsc-worker-pool-mx+ self state)
                 (let ((bucket (hash-ref +gsc-worker-pool+ key [])))
                   (cond
                    ((pair? bucket)
                     (let ((w (car bucket))
                           (rest (cdr bucket)))
                       (if (pair? rest)
                         (hash-put! +gsc-worker-pool+ key rest)
                         (hash-remove! +gsc-worker-pool+ key))
                       (__runtime-mx-unlock-if-held! +gsc-worker-pool-mx+ self state)
                       (cons 'reuse w)))
                    ((fx< +gsc-worker-live-count+ cap)
                     (let ((gen +gsc-worker-pool-gen+))
                       (set! +gsc-worker-live-count+ (fx1+ +gsc-worker-live-count+))
                       (__runtime-mx-unlock-if-held! +gsc-worker-pool-mx+ self state)
                       (cons 'spawn gen)))
                    (else
                     (let ((evicted (gsc-worker-pop-any-idle!)))
                       (if evicted
                         (begin
                           (__runtime-mx-unlock-if-held! +gsc-worker-pool-mx+ self state)
                           (cons 'evict evicted))
                         (begin
                           (let ()
                             (declare (not interrupts-enabled))
                             (##vector-set! state 0 3)
                             (__runtime-cv-wait! +gsc-worker-pool-mx+ +gsc-worker-pool-cv+))
                           '(wait)))))))))))
        (case (car action)
          ((reuse) (cdr action))
          ((evict)
           (gsc-worker-close! (cdr action))
           (loop))
          ((wait)
           (loop))
          ((spawn)
           (let ((gen (cdr action))
                 (spawned? #f))
             (unwind-protect
               (let* ((worker-env (env-with-worker-gambopt
                                   environment #f (worker-heap-cap-kb cap)))
                      (proc (open-process
                             [path: program
                              ;; Pin each persistent gsc -i worker to 1 OS processor with native
;; Gambit GAMBOPT live-ratio & hard max-heap ceiling.
                              arguments: (append (if (gerbil-runtime-smp?) '("-:p1" "-i") '("-i"))
                                                 init-e-args ["-e" +gsc-worker-loop-expr+])
                              environment: worker-env
                              stdin-redirection: #t
                              stdout-redirection: #t
                              stderr-redirection: #f]))
                      (w (make-gsc-worker proc key 0 0 gen #f)))
                 (set! spawned? #t)
                 w)
               (unless spawned?
                 (with-lock +gsc-worker-pool-mx+
                   (lambda ()
                     (when (fx> +gsc-worker-live-count+ 0)
                       (set! +gsc-worker-live-count+ (fx1- +gsc-worker-live-count+)))
                     (__runtime-cv-broadcast! +gsc-worker-pool-cv+))))))))))))

(def (gsc-worker-return! w)
  (if (fx>= (gsc-worker-jobs w) +gsc-worker-max-jobs+)
    (gsc-worker-close! w)
    (let (stale?
          (with-lock +gsc-worker-pool-mx+
            (lambda ()
              (if (fx= (gsc-worker-gen w) +gsc-worker-pool-gen+)
                (let (key (gsc-worker-key w))
                  (hash-put! +gsc-worker-pool+ key
                             (cons w (hash-ref +gsc-worker-pool+ key [])))
                  (__runtime-cv-broadcast! +gsc-worker-pool-cv+)
                  #f)
                #t))))
      (when stale?
        (gsc-worker-close! w)))))

(def (safe-gsc-init-expr? expr)
  (and (string? expr)
       (or (string-prefix? "(include " expr)
           (string-prefix? "(define-cond-expand-feature" expr))))

;; Strictly parse `gsc -c` CLI arguments into persistent-worker parameters.
;; Returns (scm-abs out-abs init-e-args opts) on exact match, or #f to fall
;; back transparently to a cold `gsc` subprocess.
(def (parse-gsc-compile-to-c-args args)
  (let loop ((rest args) (has-c? #f) (out #f) (init-e []) (opts []) (input #f))
    (match rest
      ([]
       (if (and has-c? input)
         (let* ((scm-abs (path-expand input))
                (out-abs (if out
                           (path-expand out)
                           (replace-extension-with-c scm-abs))))
           (if (or (string-suffix? "/" out-abs)
                   (and (file-exists? out-abs)
                        (eq? (file-type out-abs) 'directory)))
             #f
             (list scm-abs out-abs (reverse init-e) (reverse opts))))
         #f))
      (["-c" . tail]
       (loop tail #t out init-e opts input))
      (["-o" val . tail]
       (if out #f (loop tail has-c? val init-e opts input)))
      (["-target" "C" . tail]
       (loop tail has-c? out init-e opts input))
      (["-module-ref" val . tail]
       (loop tail has-c? out init-e (cons (list 'module-ref (string->symbol val)) opts) input))
      (["-linker-name" val . tail]
       (loop tail has-c? out init-e (cons (list 'linker-name val) opts) input))
      (["-debug" . tail]
       (loop tail has-c? out init-e (cons 'debug opts) input))
      (["-debug-location" . tail]
       (loop tail has-c? out init-e (cons 'debug-location opts) input))
      (["-debug-source" . tail]
       (loop tail has-c? out init-e (cons 'debug-source opts) input))
      (["-debug-environments" . tail]
       (loop tail has-c? out init-e (cons 'debug-environments opts) input))
      (["-track-scheme" . tail]
       (loop tail has-c? out init-e (cons 'track-scheme opts) input))
      (["-warnings" . tail]
       (loop tail has-c? out init-e (cons 'warnings opts) input))
      (["-verbose" . tail]
       (loop tail has-c? out init-e (cons 'verbose opts) input))
      (["-report" . tail]
       (loop tail has-c? out init-e (cons 'report opts) input))
      (["-e" expr . tail]
       (if (safe-gsc-init-expr? expr)
         (loop tail has-c? out (cons* expr "-e" init-e) opts input)
         #f))
      ([arg . tail]
       (if (or (string-prefix? "-" arg) input)
         #f
         (loop tail has-c? out init-e opts arg))))))

;; Compile a Scheme source file to C using a pooled persistent `gsc -i` worker
;; when eligible, transparently falling back to cold `gsc` on unsupported flags,
;; worker failure, or compiler errors (preserving exact native diagnostics).
(def (gsc-compile-to-c program args (environment #f))
  (def (fallback-invoke!)
    (let ((bounded-env (env-with-worker-gambopt environment #f #f)))
      (invoke program args environment: bounded-env)))
  (let (parsed (parse-gsc-compile-to-c-args args))
    (if (not parsed)
      (fallback-invoke!)
      (match parsed
        ([scm-abs out-abs init-e-args opts]
         (let* ((prog-abs (path-expand program))
                (key (list prog-abs init-e-args environment))
                (w #f)
                (handled? #f))
           (unwind-protect
             (begin
               (let ((checked (with-catch (lambda (e)
                                            (if (terminated-thread-exception? e) (raise e) #f))
                                (lambda () (gsc-worker-checkout key program init-e-args environment)))))
                 (let ()
                   (declare (not interrupts-enabled))
                   (set! w checked)))
               (if (not w)
                 (fallback-invoke!)
                 (let* ((seq (fx1+ (gsc-worker-seq w)))
                        (proc (gsc-worker-proc w))
                        (reply
                         (with-catch
                          (lambda (e)
                            (if (terminated-thread-exception? e) (raise e) #f))
                          (lambda ()
                            (set! (gsc-worker-seq w) seq)
                            (set! (gsc-worker-jobs w) (fx1+ (gsc-worker-jobs w)))
                            (write (list seq (current-directory) scm-abs out-abs opts) proc)
                            (newline proc)
                            (force-output proc)
                            (read proc)))))
                   (match reply
                     (['gerbil-gsc-reply rseq 'ok diag recycle?]
                      (if (eqv? rseq seq)
                        (begin
                          (when (and (string? diag) (not (string-empty? diag)))
                            (display diag (current-error-port)))
                          (set! handled? #t)
                          (if recycle?
                            (begin
                              (with-lock +gsc-worker-pool-mx+
                                (lambda ()
                                  (set! +gsc-worker-recycle-count+ (fx1+ +gsc-worker-recycle-count+))))
                              (gsc-worker-close! w))
                            (gsc-worker-return! w)))
                        (begin
                          (set! handled? #t)
                          (gsc-worker-close! w)
                          (when (file-exists? out-abs)
                            (with-catch void (lambda () (delete-file out-abs))))
                          (fallback-invoke!))))
                     (['gerbil-gsc-reply rseq 'err diag _]
                      (set! handled? #t)
                      (gsc-worker-close! w)
                      (when (file-exists? out-abs)
                        (with-catch void (lambda () (delete-file out-abs))))
                      (let ((heap-overflow?
                             (and (string? diag)
                                  (let ((n (string-length diag))
                                        (needle "Heap overflow")
                                        (m 13))
                                    (let lp ((i 0))
                                      (and (fx<= (fx+ i m) n)
                                           (or (string=? (substring diag i (fx+ i m)) needle)
                                               (lp (fx1+ i)))))))))
                        (if (and (eqv? rseq seq)
                                 (not heap-overflow?)
                                 (string? diag)
                                 (not (string-empty? diag)))
                          (begin
                            (display diag (current-error-port))
                            (raise-compile-error "Compilation error; gsc compile-file-to-target failed"
                                                 [program . args]
                                                 diag))
                          (begin
                            (when heap-overflow?
                              (with-lock +gsc-worker-pool-mx+
                                (lambda ()
                                  (set! +gsc-worker-recycle-count+ (fx1+ +gsc-worker-recycle-count+)))))
                            (fallback-invoke!)))))
                     (else
                      (set! handled? #t)
                      (gsc-worker-close! w)
                      (when (file-exists? out-abs)
                        (with-catch void (lambda () (delete-file out-abs))))
                      (fallback-invoke!))))))
             (when (and w (not handled?))
               (set! handled? #t)
               (gsc-worker-close! w)))))))))

(register-compile-executor-cleanup! gsc-worker-pool-shutdown!)
(##add-exit-job! gsc-worker-pool-shutdown!)

;; Compile a gsc-generated .c file to .o directly via the C compiler recorded in
;; gambuild-C, avoiding per-file gsc + /bin/sh gambuild-C + grep/sed forks.
;; Transparently falls back to `gsc -obj` for complex meta-info or quoted flags.
;; Native in-process Gambit C linkfile emitter with cached immutable base link-index.
;; Eliminates cold `gsc -link` subprocesses and omits dead `#ifdef ___LINKER_INFO`
;; plus no-op `___DEF_OLD_{KEY,SYM_GLO}` bloat for final executable/bundle linkfiles,
;; while failing closed to `gsc -link` on any version, target, option, or header mismatch.
(def +base-link-index-mx+ (make-mutex 'gerbil/base-link-index))
(def +base-link-index-cache+ (make-hash-table))
(def +native-link-emits+ 0)
(def +native-link-base-hits+ 0)
(def +native-link-fallbacks+ 0)

(def (gsc-link-native-stats)
  (with-lock +base-link-index-mx+
    (lambda ()
      (values +native-link-emits+
              +native-link-base-hits+
              +native-link-fallbacks+))))

(def (gambit-scheme-id->c-id str)
  (let ((len (string-length str))
        (hex "0123456789abcdef"))
    (let loop ((i (fx- len 1)) (acc []))
      (if (fx>= i 0)
        (let* ((c (string-ref str i))
               (n (char->integer c)))
          (cond
           ((eqv? c #\_)
            (loop (fx- i 1) (cons #\_ (cons #\_ acc))))
           ((or (and (fx>= n 65) (fx<= n 90))
                (and (fx>= n 97) (fx<= n 122))
                (and (fx>= n 48) (fx<= n 57)))
            (loop (fx- i 1) (cons c acc)))
           ((fx= n 0)
            (loop (fx- i 1) (cons #\_ (cons #\0 (cons #\_ acc)))))
           (else
            (let hex-loop ((v n) (a (cons #\_ acc)))
              (if (fx> v 0)
                (hex-loop (fxquotient v 16)
                          (cons (string-ref hex (fxmodulo v 16)) a))
                (loop (fx- i 1) (cons #\_ a)))))))
        (list->string acc)))))

(def (gambit-write-c-string str port)
  (def (write-byte b)
    (if (and (fx>= b 32) (fx<= b 126))
      (write-char (integer->char b) port)
      (begin
        (write-char #\\ port)
        (display (fxmodulo (fxquotient b 64) 8) port)
        (display (fxmodulo (fxquotient b 8) 8) port)
        (display (fxmodulo b 8) port))))
  (def (write-utf8 cp)
    (cond
     ((fx<= cp #x7f) (write-byte cp))
     ((fx<= cp #x7ff)
      (write-byte (fx+ #xc0 (fxquotient cp 64)))
      (write-byte (fx+ #x80 (fxmodulo cp 64))))
     ((fx<= cp #xffff)
      (let ((x1 (fxquotient cp 64)))
        (write-byte (fx+ #xe0 (fxquotient x1 64)))
        (write-byte (fx+ #x80 (fxmodulo x1 64)))
        (write-byte (fx+ #x80 (fxmodulo cp 64)))))
     (else
      (let* ((x1 (fxquotient cp 64))
             (x2 (fxquotient x1 64)))
        (write-byte (fx+ #xf0 (fxquotient x2 64)))
        (write-byte (fx+ #x80 (fxmodulo x2 64)))
        (write-byte (fx+ #x80 (fxmodulo x1 64)))
        (write-byte (fx+ #x80 (fxmodulo cp 64)))))))
  (write-char #\" port)
  (let ((len (string-length str)))
    (let loop ((i 0))
      (when (fx< i len)
        (let* ((c (string-ref str i))
               (cp (char->integer c)))
          (cond
           ((fx= cp 0)
            (write-byte #xc0)
            (write-byte #x80))
           ((or (eqv? c #\\) (eqv? c #\"))
            (write-char #\\ port)
            (write-char c port))
           (else
            (write-utf8 cp))))
        (loop (fx+ i 1)))))
  (write-char #\" port))

;; Precomputed decimal strings for ASCII/byte codepoints [0..255] plus 64 KB
;; chunked string writer for bit-exact, zero-per-char-syscall Gambit linkfiles.
(def +ascii-byte-dec-strings+
  (let ((v (make-vector 256 "")))
    (let lp ((i 0))
      (when (fx< i 256)
        (vector-set! v i (number->string i))
        (lp (fx1+ i))))
    v))

(def +c-buf-cap+ 65536)

(def (make-c-buf-writer port)
  (vector port (make-string +c-buf-cap+) 0))

(def (cbuf-flush! bw)
  (let ((pos (vector-ref bw 2)))
    (when (fx> pos 0)
      (write-substring (vector-ref bw 1) 0 pos (vector-ref bw 0))
      (vector-set! bw 2 0))))

(def (cbuf-char! bw ch)
  (let ((pos (vector-ref bw 2)))
    (when (fx>= pos +c-buf-cap+)
      (cbuf-flush! bw)
      (set! pos 0))
    (string-set! (vector-ref bw 1) pos ch)
    (vector-set! bw 2 (fx+ pos 1))))

(def (cbuf-str! bw s)
  (let ((slen (string-length s)))
    (when (fx> slen 0)
      (let ((pos (vector-ref bw 2)))
        (cond
         ((fx<= (fx+ pos slen) +c-buf-cap+)
          (substring-move! s 0 slen (vector-ref bw 1) pos)
          (vector-set! bw 2 (fx+ pos slen)))
         ((fx>= slen +c-buf-cap+)
          (cbuf-flush! bw)
          (write-substring s 0 slen (vector-ref bw 0)))
         (else
          (cbuf-flush! bw)
          (substring-move! s 0 slen (vector-ref bw 1) 0)
          (vector-set! bw 2 slen)))))))

(def (cbuf-int! bw n)
  (if (and (fixnum? n) (fx>= n 0) (fx< n 256))
    (cbuf-str! bw (vector-ref +ascii-byte-dec-strings+ n))
    (cbuf-str! bw (number->string n))))

(def (gambit-write-nstring/buf! str id-idx bw)
  (let ((len (string-length str)))
    (cbuf-str! bw "___DEF_SUB_NSTR(___X")
    (cbuf-int! bw id-idx)
    (cbuf-char! bw #\,)
    (cbuf-int! bw len)
    (cbuf-str! bw "UL)\n")
    (let loop ((i 0))
      (when (fx<= i len)
        (let ((n (fxmin 8 (fx- len i))))
          (cbuf-str! bw "               ___NSTR")
          (cbuf-str! bw (vector-ref +ascii-byte-dec-strings+ n))
          (when (fx> n 0)
            (cbuf-char! bw #\()
            (let inner ((j 0))
              (when (fx< j n)
                (when (fx> j 0) (cbuf-char! bw #\,))
                (cbuf-int! bw (char->integer (string-ref str (fx+ i j))))
                (inner (fx+ j 1))))
            (cbuf-char! bw #\)))
          (cbuf-char! bw #\newline)
          (when (fx= n 8)
            (loop (fx+ i 8))))))))

(def (gambit-write-nstring str id-idx port)
  (let ((bw (make-c-buf-writer port)))
    (gambit-write-nstring/buf! str id-idx bw)
    (cbuf-flush! bw)))

(def (gambit-link-opts-neutral? opts)
  (and (list? opts)
       (let loop ((rest opts))
         (match rest
           ([] #t)
           (["-target" "C" . tl] (loop tl))
           ([o . tl]
            (and (string? o)
                 (or (equal? o "-debug")
                     (equal? o "-debug-location")
                     (equal? o "-debug-source")
                     (equal? o "-debug-environments")
                     (equal? o "-track-scheme")
                     (equal? o "-keep-c"))
                 (loop tl)))))))

(def (gambit-meta-script-line meta-info)
  (let ((pair (and (list? meta-info) (assq 'script-line meta-info))))
    (and pair
         (let ((x (cdr pair)))
           (let ((val (if (pair? x) (car x) x)))
             (and (string? val) val))))))

(def (read-gambit-link-info c-path)
  (def (string-list? xs)
    (and (list? xs) (andmap string? xs)))
  (with-catch
   (lambda (e)
     (if (or (datum-parsing-exception? e)
             (os-exception? e)
             (no-such-file-or-directory-exception? e))
       #f
       (raise e)))
   (lambda ()
     (call-with-input-file c-path
       (lambda (port)
         (let ((first (read-line port)))
           (and (equal? first "#ifdef ___LINKER_INFO")
                (let ((info (read port)))
                  (and (list? info)
                       (fx>= (length info) 12)
                       (let ((ver (list-ref info 0))
                             (tgt (list-ref info 1))
                             (name (list-ref info 2))
                             (sup-mods (list-ref info 3))
                             (dem-mods (list-ref info 4))
                             (mods (list-ref info 5))
                             (syms (list-ref info 6))
                             (keys (list-ref info 7))
                             (gsd (list-ref info 8))
                             (gsnd (list-ref info 9))
                             (gns (list-ref info 10)))
                         (and (fixnum? ver)
                              (equal? tgt '(C))
                              (string? name)
                              (string-list? sup-mods)
                              (string-list? dem-mods)
                              (list? mods)
                              (andmap (lambda (m) (and (pair? m) (string? (car m)))) mods)
                              (string-list? syms)
                              (string-list? keys)
                              (string-list? gsd)
                              (string-list? gsnd)
                              (string-list? gns)
                              info)))))))))))

(def (load-base-link-index base-path)
  (with-catch
   (lambda (e)
     (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
       #f
       (raise e)))
   (lambda ()
     (let* ((norm (path-normalize (path-expand base-path)))
            (fi (file-info norm))
            (mtime (time->seconds (file-info-last-modification-time fi)))
            (fsize (file-info-size fi))
            (cached
             (with-lock +base-link-index-mx+
               (lambda ()
                 (let ((e (hash-get +base-link-index-cache+ norm)))
                   (and e
                        (equal? (vector-ref e 1) mtime)
                        (eqv? (vector-ref e 2) fsize)
                        (begin
                          (set! +native-link-base-hits+ (fx1+ +native-link-base-hits+))
                          e)))))))
       (or cached
           (let ((info (read-gambit-link-info norm)))
             (and info
                  (fx= (car info) (##system-version))
                  (let* ((base-name (list-ref info 2))
                         (syms (list-ref info 6))
                         (keys (list-ref info 7))
                         (gsd (list-ref info 8))
                         (gsnd (list-ref info 9))
                         (gns (list-ref info 10))
                         (meta (list-ref info 11))
                         (sym-tbl (make-hash-table
                                   size: (fx+ (length syms)
                                              (fx+ (length gsd)
                                                   (fx+ (length gsnd) (length gns))))))
                         (key-tbl (make-hash-table size: (max 16 (length keys)))))
                    (for-each (lambda (s) (hash-put! sym-tbl s #t)) syms)
                    (for-each (lambda (s) (hash-put! sym-tbl s #t)) gsd)
                    (for-each (lambda (s) (hash-put! sym-tbl s #t)) gsnd)
                    (for-each (lambda (s) (hash-put! sym-tbl s #t)) gns)
                    (for-each (lambda (k) (hash-put! key-tbl k #t)) keys)
                    (let ((entry (vector (car info) mtime fsize base-name
                                         sym-tbl key-tbl
                                         (gambit-meta-script-line meta)
                                         info)))
                      (with-lock +base-link-index-mx+
                        (lambda ()
                          (hash-put! +base-link-index-cache+ norm entry)))
                      entry)))))))))

;; (`inv_ParallelParseDeterministicOrder`, `inv_FailClosedOnInvalidInput`):
;; Parse `#ifdef ___LINKER_INFO` headers of `inputs` concurrently across cores
;; when `n >= 16` using a lock-free atomic cursor (`##vector-cas!`) writing into
;; disjoint preallocated output slots so deterministic input order is always
;; preserved and any invalid/version-mismatched input fails closed (`#f`).
(def (parse-gambit-link-infos-parallel inputs sys-ver)
  (let* ((n (length inputs))
         (cores (available-build-cores)))
    (if (or (fx< n 16) (fx<= cores 1))
      (let parse-loop ((rest inputs) (parsed []))
        (match rest
          ([[c-path . preload?] . tl]
           (let ((info (read-gambit-link-info c-path)))
             (if (and info (fx= (car info) sys-ver))
               (parse-loop tl (cons (cons info preload?) parsed))
               #f)))
          (else (reverse parsed))))
      (let* ((in-vec (list->vector inputs))
             (out-vec (make-vector n #f))
             (cursor (vector 0))
             (failed (vector #f))
             (nw (min cores (max 1 (fxquotient n 8))))
             (claim-idx!
              (lambda ()
                (let spin ()
                  (let ((cur (vector-ref cursor 0)))
                    (if (fx>= cur n)
                      cur
                      (if (##eq? (##vector-cas! cursor 0 (fx+ cur 1) cur) cur)
                        cur
                        (spin)))))))
             (worker-fn
              (lambda ()
                (let lp ()
                  (unless (vector-ref failed 0)
                    (let ((idx (claim-idx!)))
                      (when (fx< idx n)
                        (let* ((item (vector-ref in-vec idx))
                               (info (with-catch (lambda (_) #f)
                                       (lambda () (read-gambit-link-info (car item))))))
                          (if (and info (fx= (car info) sys-ver))
                            (begin
                              (vector-set! out-vec idx (cons info (cdr item)))
                              (lp))
                            (vector-set! failed 0 #t)))))))))
             (threads
              (let spawn-lp ((i 0) (acc []))
                (if (fx< i nw)
                  (spawn-lp (fx+ i 1) (cons (spawn worker-fn) acc))
                  acc))))
        (for-each (lambda (th) (with-catch (lambda (_) (vector-set! failed 0 #t))
                                 (lambda () (thread-join! th))))
                  threads)
        (if (vector-ref failed 0)
          #f
          (vector->list out-vec))))))

(def (gambit-combine-meta-info infos)
  (let loop ((rest infos)
             (last-script #f)
             (rev-ld-pre [])
             (rev-ld [])
             (rev-pkg [])
             (rev-pkg-path []))
    (if (pair? rest)
      (let* ((meta (list-ref (car rest) 11))
             (get (lambda (k) (and (list? meta) (assq k meta))))
             (sl (gambit-meta-script-line meta))
             (ldp (cond ((get 'ld-options-prelude) => cdr) (else [])))
             (ldo (cond ((get 'ld-options) => cdr) (else [])))
             (pkg (cond ((get 'pkg-config) => cdr) (else [])))
             (pkp (cond ((get 'pkg-config-path) => cdr) (else []))))
        (loop (cdr rest)
              (or sl last-script)
              (append (reverse ldp) rev-ld-pre)
              (append (reverse ldo) rev-ld)
              (append (reverse pkg) rev-pkg)
              (append (reverse pkp) rev-pkg-path)))
      (append (if last-script (list (list 'script-line last-script)) [])
              (if (pair? rev-ld-pre) (list (cons 'ld-options-prelude (reverse rev-ld-pre))) [])
              (if (pair? rev-ld) (list (cons 'ld-options (reverse rev-ld))) [])
              (if (pair? rev-pkg) (list (cons 'pkg-config (reverse rev-pkg))) [])
              (if (pair? rev-pkg-path) (list (cons 'pkg-config-path (reverse rev-pkg-path))) [])))))

(def (gambit-write-rsrc-section label strs port)
  (display "( #|*/\"*/\"" port)
  (display label port)
  (display "|#\n" port)
  (for-each (lambda (s) (write s port) (newline port)) strs)
  (display ") #|*/\"*/\"" port)
  (display label port)
  (display "|#\n" port))

;; (`inv_BaseLinkfileHasValidLinkerInfo`, `inv_GlobalResourcePartitionExact`):
;; Emit exact Gambit `#ifdef ___LINKER_INFO ... #else` header for base incremental
;; link files (`libgerbil_.c`) matching `gsc/_t-c-1.scm` `targ-start-dump`.
(def (gambit-write-linker-info-header! out-abs sys-ver name base-info ordered port)
  (let* ((sup-seen (make-hash-table))
         (sup-rev [])
         (dem-seen (make-hash-table))
         (dem-rev [])
         (mods-rev [])
         (all-sym-tbl (make-hash-table))
         (all-key-tbl (make-hash-table))
         (glo-mask-tbl (make-hash-table))
         (add-sup! (lambda (m)
                     (unless (hash-key? sup-seen m)
                       (hash-put! sup-seen m #t)
                       (set! sup-rev (cons m sup-rev)))))
         (add-dem! (lambda (m)
                     (unless (hash-key? dem-seen m)
                       (hash-put! dem-seen m #t)
                       (set! dem-rev (cons m dem-rev)))))
         (add-rsrc!
          (lambda (info)
            (for-each add-sup! (list-ref info 3))
            (for-each add-dem! (list-ref info 4))
            (for-each (lambda (s) (hash-put! all-sym-tbl s #t)) (list-ref info 6))
            (for-each (lambda (k) (hash-put! all-key-tbl k #t)) (list-ref info 7))
            (for-each (lambda (g)
                        (hash-put! glo-mask-tbl g (fxior (or (hash-get glo-mask-tbl g) 0) 3)))
                      (list-ref info 8))
            (for-each (lambda (g)
                        (hash-put! glo-mask-tbl g (fxior (or (hash-get glo-mask-tbl g) 0) 1)))
                      (list-ref info 9))
            (for-each (lambda (g)
                        (hash-put! glo-mask-tbl g (fxior (or (hash-get glo-mask-tbl g) 0) 2)))
                      (list-ref info 10)))))
    (when base-info
      (add-rsrc! base-info)
      (for-each (lambda (m) (set! mods-rev (cons m mods-rev))) (list-ref base-info 5)))
    (for-each
     (lambda (item)
       (let ((info (car item))
             (preload? (cdr item)))
         (add-rsrc! info)
         (for-each
          (lambda (m)
            (set! mods-rev (cons (cons (car m) (cons (cons 'preload preload?) (cdr m))) mods-rev)))
          (list-ref info 5))))
     ordered)
    (let ((gsd-list [])
          (gsnd-list [])
          (gns-list []))
      (hash-for-each
       (lambda (g mask)
         (cond
          ((fx= mask 3) (set! gsd-list (cons g gsd-list)))
          ((fx= mask 1) (set! gsnd-list (cons g gsnd-list)))
          (else (set! gns-list (cons g gns-list)))))
       glo-mask-tbl)
      (let ((all-infos (if base-info
                         (cons base-info (map car ordered))
                         (map car ordered))))
        (display "#ifdef ___LINKER_INFO\n; File: " port)
        (gambit-write-c-string (path-strip-directory out-abs) port)
        (display ", produced by Gambit " port)
        (display (##system-version-string) port)
        (display "\n(\n" port)
        (display sys-ver port)
        (display "\n(C)\n" port)
        (write name port)
        (newline port)
        (write (reverse sup-rev) port)
        (newline port)
        (write (reverse dem-rev) port)
        (newline port)
        (write (reverse mods-rev) port)
        (newline port)
        (gambit-write-rsrc-section "symbols" (list-sort string<? (hash-keys all-sym-tbl)) port)
        (gambit-write-rsrc-section "keywords" (list-sort string<? (hash-keys all-key-tbl)) port)
        (gambit-write-rsrc-section "globals-s-d" (list-sort string<? gsd-list) port)
        (gambit-write-rsrc-section "globals-s-nd" (list-sort string<? gsnd-list) port)
        (gambit-write-rsrc-section "globals-ns" (list-sort string<? gns-list) port)
        (display "( #|*/\"*/\"meta-info|#\n" port)
        (for-each (lambda (e) (write e port) (newline port))
                  (gambit-combine-meta-info all-infos))
        (display ") #|*/\"*/\"meta-info|#\n)\n#else\n" port)))))

(def (gsc-try-link-native! inputs out-path linker-name base-path link-opts (emit-linker-info? #f))
  (and (pair? inputs)
       (string? out-path)
       (gambit-link-opts-neutral? link-opts)
       (let ((base-idx (if base-path (load-base-link-index base-path) #f)))
         (and (or (not base-path) base-idx)
              (let* ((sys-ver (##system-version))
                     (ordered (parse-gambit-link-infos-parallel inputs sys-ver)))
                (and ordered
                     (let* ((base-sym-tbl (and base-idx (vector-ref base-idx 4)))
                            (base-key-tbl (and base-idx (vector-ref base-idx 5)))
                            (base-name (and base-idx (vector-ref base-idx 3)))
                            (base-info (and base-idx (vector-ref base-idx 7)))
                            (new-sym-tbl (make-hash-table))
                            (new-key-tbl (make-hash-table))
                            (new-mods-rev [])
                            (last-script (and base-idx (vector-ref base-idx 6))))
                       (for-each
                        (lambda (item)
                          (let* ((info (car item))
                                 (preload? (cdr item))
                                 (mods (list-ref info 5))
                                 (syms (list-ref info 6))
                                 (keys (list-ref info 7))
                                 (gsd (list-ref info 8))
                                 (gsnd (list-ref info 9))
                                 (gns (list-ref info 10))
                                 (meta (list-ref info 11))
                                 (sl (gambit-meta-script-line meta)))
                            (when sl (set! last-script sl))
                            (for-each
                             (lambda (m)
                               (set! new-mods-rev (cons (cons (car m) preload?) new-mods-rev)))
                             mods)
                            (for-each
                             (lambda (k)
                               (unless (and base-key-tbl (hash-key? base-key-tbl k))
                                 (hash-put! new-key-tbl k #t)))
                             keys)
                            (for-each
                             (lambda (s)
                               (unless (and base-sym-tbl (hash-key? base-sym-tbl s))
                                 (unless (hash-key? new-sym-tbl s)
                                   (hash-put! new-sym-tbl s #f))))
                             syms)
                            (for-each
                             (lambda (g)
                               (unless (and base-sym-tbl (hash-key? base-sym-tbl g))
                                 (unless (hash-key? new-sym-tbl g)
                                   (hash-put! new-sym-tbl g #f))))
                             gns)
                            (for-each
                             (lambda (g)
                               (unless (and base-sym-tbl (hash-key? base-sym-tbl g))
                                 (hash-put! new-sym-tbl g #t)))
                             gsd)
                            (for-each
                             (lambda (g)
                               (unless (and base-sym-tbl (hash-key? base-sym-tbl g))
                                 (hash-put! new-sym-tbl g #t)))
                             gsnd)))
                        ordered)
                       (let* ((out-abs (path-expand out-path))
                              (name (or linker-name
                                        (path-strip-directory (path-strip-extension out-abs))))
                              (new-mods (reverse new-mods-rev))
                              (sorted-keys (list-sort string<? (hash-keys new-key-tbl)))
                              (sorted-syms (list-sort string<? (hash-keys new-sym-tbl)))
                              (tmp-path (next-atomic-tmp-path out-abs))
                              (moved? #f))
                         (unwind-protect
                           (begin
                             (call-with-output-file tmp-path
                               (lambda (port)
                                 (when emit-linker-info?
                                   (gambit-write-linker-info-header! out-abs sys-ver name base-info ordered port))
                                 (display "#define ___VERSION " port)
                                 (display sys-ver port)
                                 (newline port)
                                 (display "#define ___LINKFILE_NAME " port)
                                 (gambit-write-c-string name port)
                                 (newline port)
                                 (display "#define ___LINKER_ID ___LNK_" port)
                                 (display (gambit-scheme-id->c-id name) port)
                                 (newline port)
                                 (display (if base-idx
                                            "#define ___INCREMENTAL_LINKFILE\n"
                                            "#define ___FLAT_LINKFILE\n")
                                          port)
                                 (display "#define ___SCRIPT_LINE " port)
                                 (if last-script
                                   (gambit-write-c-string last-script port)
                                   (display "0" port))
                                 (newline port)
                                 (display "#include \"gambit.h\"\n" port)
                                 (when base-name
                                   (display "\n___BEGIN_OLD_LNK\n___DEF_OLD_LNK(___LNK_" port)
                                   (display (gambit-scheme-id->c-id base-name) port)
                                   (display ")\n___END_OLD_LNK\n" port))
                                 (when (pair? new-mods)
                                   (display "\n___BEGIN_NEW_LNK\n" port)
                                   (for-each
                                    (lambda (m)
                                      (display "___DEF_NEW_LNK(___LNK_" port)
                                      (display (gambit-scheme-id->c-id (car m)) port)
                                      (display ")\n" port))
                                    new-mods)
                                   (display "___END_NEW_LNK\n" port))
                                 (let ((all-lnk (if base-name
                                                  (cons (cons base-name #t) new-mods)
                                                  new-mods)))
                                   (when (pair? all-lnk)
                                     (display "\n___BEGIN_LNK\n" port)
                                     (let lnk-loop ((rest all-lnk) (first? #t))
                                       (when (pair? rest)
                                         (let ((m (car rest)))
                                           (display (if first? " " ",") port)
                                           (display (if (cdr m)
                                                      "___DEF_LNK(___LNK_"
                                                      "___DEF_LNK_NOPRELOAD(___LNK_")
                                                    port)
                                           (display (gambit-scheme-id->c-id (car m)) port)
                                           (display ")\n" port))
                                         (lnk-loop (cdr rest) #f)))
                                     (display "___END_LNK\n" port)))
                                 (let ((bw (make-c-buf-writer port))
                                       (key-count 0) (prev-key "0") (sym-count 0) (prev-sym "0"))
                                   (when (pair? sorted-keys)
                                     (cbuf-str! bw "\n___BEGIN_NEW_KEY\n")
                                     (for-each
                                      (lambda (k)
                                        (let ((cid (string-append "___K_" (gambit-scheme-id->c-id k))))
                                          (gambit-write-nstring/buf! k key-count bw)
                                          (cbuf-str! bw "___DEF_NEW_KEY(")
                                          (cbuf-str! bw prev-key)
                                          (cbuf-char! bw #\,)
                                          (cbuf-str! bw cid)
                                          (cbuf-str! bw ",___X")
                                          (cbuf-int! bw key-count)
                                          (cbuf-char! bw #\,)
                                          (cbuf-int! bw (##string=?-hash k))
                                          (cbuf-str! bw ")\n")
                                          (set! key-count (fx+ key-count 1))
                                          (set! prev-key cid)))
                                      sorted-keys)
                                     (cbuf-str! bw "___END_NEW_KEY\n"))
                                   (cbuf-str! bw "\n___BEGIN_NEW_SYM_GLO\n")
                                   (for-each
                                    (lambda (s)
                                      (let* ((scid (gambit-scheme-id->c-id s))
                                             (sym-id (string-append "___S_" scid))
                                             (glo-id (string-append "___G_" scid))
                                             (idx (fx+ key-count sym-count))
                                             (sup? (hash-get new-sym-tbl s)))
                                        (gambit-write-nstring/buf! s idx bw)
                                        (cbuf-str! bw (if sup?
                                                        "___DEF_NEW_SYM_GLO_SUP("
                                                        "___DEF_NEW_SYM_GLO("))
                                        (cbuf-str! bw prev-sym)
                                        (cbuf-char! bw #\,)
                                        (cbuf-str! bw sym-id)
                                        (cbuf-str! bw ",___X")
                                        (cbuf-int! bw idx)
                                        (cbuf-char! bw #\,)
                                        (cbuf-int! bw (##string=?-hash s))
                                        (cbuf-char! bw #\,)
                                        (cbuf-str! bw glo-id)
                                        (cbuf-str! bw ")\n")
                                        (set! sym-count (fx+ sym-count 1))
                                        (set! prev-sym sym-id)))
                                    sorted-syms)
                                   (cbuf-str! bw "___END_NEW_SYM_GLO(")
                                   (cbuf-str! bw prev-sym)
                                   (cbuf-char! bw #\,)
                                   (cbuf-str! bw prev-key)
                                   (cbuf-str! bw ")\n")
                                   (cbuf-flush! bw))
                                 (when emit-linker-info?
                                   (display "\n#endif\n" port))))
                             (rename-file tmp-path out-abs #t)
                             (set! moved? #t))
                           (when (and (not moved?) (file-exists? tmp-path))
                             (with-catch void (lambda () (delete-file tmp-path)))))
                         (with-lock +base-link-index-mx+
                           (lambda ()
                             (set! +native-link-emits+ (fx1+ +native-link-emits+))))
                         #t))))))))

(def (gsc-link-incremental program base-path nopreload-cs preload-cs out-path
                           (link-opts []) (linker-name #f) (environment #f)
                           (emit-linker-info? #f))
  (let* ((eff-base (or base-path (path-expand "_gambit_.c" (path-expand "~~lib"))))
         (inputs (append (map (cut cons <> #f) nopreload-cs)
                         (map (cut cons <> #t) preload-cs))))
    (unless (gsc-try-link-native! inputs out-path linker-name eff-base link-opts emit-linker-info?)
      (with-lock +base-link-index-mx+
        (lambda ()
          (set! +native-link-fallbacks+ (fx1+ +native-link-fallbacks+))))
      (let ((args
             (append
              ["-link"]
              (if base-path ["-l" base-path] [])
              link-opts
              ["-o" out-path]
              (if linker-name ["-linker-name" linker-name] [])
              (if (pair? nopreload-cs) ["-nopreload" nopreload-cs ...] [])
              (if (pair? preload-cs)
                (if (pair? nopreload-cs)
                  ["-preload" preload-cs ...]
                  preload-cs)
                []))))
        (invoke program args environment: environment)))))

;; Generate a flat Gambit link file using the native in-process emitter first,
;; transparently falling back to a pooled persistent `gsc -i` worker (`link-flat`)
;; and finally cold `gsc -link -flat` on any mismatch or error.
(def (gsc-link-flat program rel-cs out-path linker-name (environment #f))
  (def (fallback-invoke!)
    (let ((bounded-env (env-with-worker-gambopt environment #f #f)))
      (invoke program
              ["-link" "-flat" "-o" out-path "-linker-name" linker-name rel-cs ...]
              environment: bounded-env)))
  (if (or (null? rel-cs) (not (string? out-path)) (not (string? linker-name)))
    (fallback-invoke!)
    (let ((out-abs (path-expand out-path)))
      (unless (gsc-try-link-native! (map (cut cons <> #t) rel-cs) out-abs linker-name #f [])
        (with-lock +base-link-index-mx+
          (lambda ()
            (set! +native-link-fallbacks+ (fx1+ +native-link-fallbacks+))))
        (let* ((prog-abs (path-expand program))
               (key (list prog-abs '() environment))
               (w (with-catch (lambda (_) #f)
                    (lambda () (gsc-worker-checkout key program '() environment)))))
          (if (not w)
            (fallback-invoke!)
            (let* ((seq (fx1+ (gsc-worker-seq w)))
                   (proc (gsc-worker-proc w))
                   (reply
                    (with-catch
                     (lambda (_) #f)
                     (lambda ()
                       (set! (gsc-worker-seq w) seq)
                       (set! (gsc-worker-jobs w) (fx1+ (gsc-worker-jobs w)))
                       (write (list seq (current-directory) rel-cs out-abs linker-name) proc)
                       (newline proc)
                       (force-output proc)
                       (read proc)))))
              (match reply
                (['gerbil-gsc-reply rseq 'ok _diag recycle?]
                 (if (and (eqv? rseq seq) (file-exists? out-abs))
                   (if recycle?
                     (begin
                       (with-lock +gsc-worker-pool-mx+
                         (lambda ()
                           (set! +gsc-worker-recycle-count+ (fx1+ +gsc-worker-recycle-count+))))
                       (gsc-worker-close! w))
                     (gsc-worker-return! w))
                   (begin
                     (gsc-worker-close! w)
                     (when (file-exists? out-abs)
                       (with-catch void (lambda () (delete-file out-abs))))
                     (fallback-invoke!))))
                (else
                 (gsc-worker-close! w)
                 (when (file-exists? out-abs)
                   (with-catch void (lambda () (delete-file out-abs))))
                 (fallback-invoke!))))))))))

(def (gsc-compile-object program c-path cc-opts (environment #f) (depfile #f))
  (let* ((cfg (gambuild-obj-config program environment))
         (extra-flags (and cfg (flatten-gsc-cc-options cc-opts)))
         (meta-flags (and extra-flags (extract-c-meta-cc-options c-path))))
    (if (and cfg extra-flags meta-flags)
      (let* ((fast-plan (gsc-resolve-fast-o0-cc-plan
                         (car cfg) (cadr cfg) extra-flags meta-flags c-path environment))
             (cc (if fast-plan (car fast-plan) (car cfg)))
             (base-flags (if fast-plan (cadr fast-plan) (cadr cfg)))
             (o-path (replace-extension-with-object c-path))
             (dep-flags (if (string? depfile) ["-MD" "-MF" depfile] [])))
        (invoke cc
                [base-flags ... "-c" "-o" o-path
                 dep-flags ... extra-flags ... meta-flags ... c-path]
                environment: environment))
      (invoke program
              ["-obj" cc-opts ... c-path]
              environment: environment))))

(def (gambuild-dyn-config program environment)
  (if (compiler-os-visualc?)
    #f
    (let* ((prog-dir (path-directory (path-expand program)))
           (gambuild (path-expand "gambuild-C" prog-dir))
           (corcxx (if environment
                     (env-list-ref environment "CORCXXFLAGS_GAMBUILD")
                     (getenv "CORCXXFLAGS_GAMBUILD" #f)))
           (ldflags (if environment
                      (env-list-ref environment "LDFLAGS_GAMBUILD")
                      (getenv "LDFLAGS_GAMBUILD" #f)))
           (cache-key (list gambuild corcxx ldflags)))
      (with-driver-mutex
       (cond
        ((hash-key? +gambuild-dyn-config-cache+ cache-key)
         (hash-ref +gambuild-dyn-config-cache+ cache-key))
        (else
         (let* ((prefix-dir (path-directory (path-strip-trailing-directory-separator prog-dir)))
                (incdir (path-expand "include" prefix-dir))
                (build-dyn (and (file-exists? gambuild)
                                (file-exists? (path-expand "gambit.h" incdir))
                                (query-gambuild-var gambuild "BUILD_DYN" environment)))
                (standard-dyn?
                 (and (string? build-dyn)
                      (string-contains-sub? build-dyn "BUILD_DYN_OUTPUT_FILENAME_PARAM")
                      (not (string-contains-sub? build-dyn "GAMBITDIR_LIB"))
                      (not (string-contains-sub? build-dyn "${LIBS}"))))
                (cfg
                 (and standard-dyn?
                      (let* ((cc-raw (query-gambuild-var gambuild "C_COMPILER" environment))
                             (cc-parts (split-simple-flags cc-raw))
                             (opt-parts (split-simple-flags (query-gambuild-var gambuild "FLAGS_OPT" environment)))
                             (dyn-parts (split-simple-flags (query-gambuild-var gambuild "FLAGS_DYN" environment)))
                             (def-parts (split-simple-flags (query-gambuild-var gambuild "DEFS_DYN" environment))))
                        (and cc-parts (= (length cc-parts) 1)
                             opt-parts dyn-parts def-parts
                             [(car cc-parts)
                              (append opt-parts dyn-parts def-parts
                                      [(string-append "-I" incdir)])])))))
           (hash-put! +gambuild-dyn-config-cache+ cache-key cfg)
           cfg)))))))

;; Scan #ifdef ___LINKER_INFO header for plain cc-options, ld-options-prelude,
;; and ld-options. Returns (cc-flags ld-pre-flags ld-flags) or #f to fall back
;; to cold `gsc` when pkg-config or conditional/quoted meta-info is present.
(def (extract-c-meta-dyn-options c-path)
  (def (parse-meta-string line prefix)
    (let* ((rest (substring line (string-length prefix) (string-length line)))
           (val (and (> (string-length rest) 0)
                     (eqv? (string-ref rest 0) #\")
                     (call-with-input-string rest read))))
      (and (string? val) (split-simple-flags val))))
  (with-catch
   (lambda (_) #f)
   (lambda ()
     (call-with-input-file c-path
       (lambda (port)
         (let (first (read-line port))
           (if (not (equal? first "#ifdef ___LINKER_INFO"))
             (list [] [] [])
             (let ((cc-prefix " #|*/\"*/\"cc-options|#")
                   (ld-pre-prefix " #|*/\"*/\"ld-options-prelude|#")
                   (ld-prefix " #|*/\"*/\"ld-options|#")
                   (pkg-prefix " #|*/\"*/\"pkg-config"))
               (let loop ((cc []) (ld-pre []) (ld []))
                 (let (line (read-line port))
                   (cond
                    ((or (eof-object? line) (equal? line "#else"))
                     (list (reverse cc) (reverse ld-pre) (reverse ld)))
                    ((string-prefix? pkg-prefix line)
                     #f)
                    ((string-prefix? cc-prefix line)
                     (let (flags (parse-meta-string line cc-prefix))
                       (if flags (loop (append (reverse flags) cc) ld-pre ld) #f)))
                    ((string-prefix? ld-pre-prefix line)
                     (let (flags (parse-meta-string line ld-pre-prefix))
                       (if flags (loop cc (append (reverse flags) ld-pre) ld) #f)))
                    ((string-prefix? ld-prefix line)
                     (let (flags (parse-meta-string line ld-prefix))
                       (if flags (loop cc ld-pre (append (reverse flags) ld)) #f)))
                    (else (loop cc ld-pre ld)))))))))))))

(def (next-gambit-object-file base)
  (let (prefix (string-append base ".o"))
    (let lp ((n 1))
      (let (candidate (string-append prefix (number->string n)))
        (if (file-exists? candidate)
          (lp (fx1+ n))
          candidate)))))

(def (latest-gambit-object-file base)
  (let (prefix (string-append base ".o"))
    (let lp ((n 1) (last #f))
      (let (candidate (string-append prefix (number->string n)))
        (if (file-exists? candidate)
          (lp (fx1+ n) candidate)
          last)))))

(def (read-file-bytes path)
  (let* ((size (file-info-size (file-info path)))
         (buf (make-u8vector size)))
    (call-with-input-file [path: path]
      (lambda (port)
        (let lp ((off 0))
          (if (fx< off size)
            (let (n (read-subu8vector buf off size port))
              (if (fx> n 0)
                (lp (fx+ off n))
                (subu8vector buf 0 off)))
            buf))))))

;; Native phi>=1 early-cutoff freshness check:
;; True only when the compiled native object already exists on disk and is
;; at least as new as the unchanged phi .scm file (deleted .o forces recompile).
(def (phi-native-output-fresh? path)
  (let* ((input (path-expand path))
         (build-home (getenv "GERBIL_BUILD_PREFIX" #f))
         (pkg-libdir (current-compile-bundle-libdir))
         (std-build? (and build-home (not pkg-libdir)))
         (libdir (cond
                  (pkg-libdir
                   (path-expand "" (path-normalize (path-expand pkg-libdir))))
                  (build-home
                   (path-expand "" (path-normalize (path-expand "lib" build-home))))
                  (else #f)))
         (stage-dir (cond
                     (pkg-libdir (path-expand ".bundle-obj" libdir))
                     (build-home (path-expand ".bundle-obj" build-home))
                     (else #f)))
         (norm-input (and (file-exists? input) (path-normalize input))))
    (and norm-input
         (if (and libdir stage-dir
                  (string-prefix? libdir norm-input)
                  (equal? (path-extension norm-input) ".scm")
                  (eq? (current-compilation-target) 'C))
           (let* ((rel (path-strip-extension
                        (substring norm-input (string-length libdir) (string-length norm-input))))
                  (stage-c (path-expand (string-append rel ".c") stage-dir))
                  (stage-o (replace-extension-with-object stage-c))
                  (skip-standalone? (or (and pkg-libdir #t)
                                        (and std-build?
                                             (or (and (string-prefix? "std/" rel)
                                                      (not (bundle-excluded-std? rel)))
                                                 (bundle-only-gerbil-rel? rel #t)))))
                  (out-o1 (string-append (path-strip-extension norm-input) ".o1")))
             (and (file-exists? stage-o)
                  (not (file-newer? norm-input stage-o))
                  (or skip-standalone?
                      (and (file-exists? out-o1)
                           (not (file-newer? norm-input out-o1))))))
           (let* ((base (path-strip-extension norm-input))
                  (o1 (string-append base ".o1"))
                  (prov-hook (current-rt-cutoff-provenance-hook)))
             (and (not (has-higher-compiled-object? base))
                  (file-exists? o1)
                  (not (file-newer? norm-input o1))
                  (or (not prov-hook)
                      (prov-hook norm-input o1))))))))

(def (delete-compiled-objects! base)
  (delete-all-compiled-objects! base))

(def (split-gsc-standalone-args args)
  (let loop ((rest args) (cc []) (ld []) (link []))
    (match rest
      ([_]
       (list (reverse cc) (reverse ld) (reverse link)))
      (["-cc-options" val . tail]
       (let (flags (split-simple-flags val))
         (if flags
           (loop tail (append (reverse flags) cc) ld link)
           #f)))
      (["-ld-options" val . tail]
       (let (flags (split-simple-flags val))
         (if flags
           (loop tail cc (append (reverse flags) ld) link)
           #f)))
      ([opt . tail]
       (if (member opt '("-o" "-obj" "-exe" "-link" "-keep-c" "-cc"
                         "-ld-options-prelude" "-pkg-config" "-pkg-config-path"
                         "-prelude" "-postlude"))
         #f
         (loop tail cc ld (cons opt link))))
      (else #f))))

;; Fast standalone .scm -> .oN compilation using the persistent gsc -i worker
;; pool + direct C compilation (bypassing /bin/sh gambuild-C) with -O0 for phi
;; phases. Transparently falls back to cold `gsc` for unsupported flags or
;; complex meta-info, and cleans up temporary .tmp.c on both success and error.
;;
;; When `(current-compile-canonical-object?)` is `#t` (managed CAS/CompilerGraph
;; builds), ALWAYS compiles with `-linker-name <stem>.o1` into a unique sibling
;; temp file and commits via per-module `flock(2)` (`purge .o2+` -> atomic
;; `rename-file` -> `<stem>.o1`), guaranteeing zero `.o2+` shadowing and valid
;; Gambit linker symbols (`inv_NoShadowAfterCommit`, `inv_NoDlsymLinkerMismatch`).
;; In direct CLI `gxc` mode (`#f`), preserves Gambit's `.o1 -> .o2` incrementing
;; semantics under the same per-module `flock(2)` so manual `gxc` cannot race
;; mid-CAS-restore (`inv_NoCrashHigherObjShadow`).
(def (gsc-compile-standalone-dyn program input phi? args (environment #f))
  (let* ((norm-input (and (file-exists? input)
                          (equal? (path-extension input) ".scm")
                          (path-normalize input)))
         (canonical? (and (current-compile-canonical-object?) #t))
         (lock-path (and norm-input (module-commit-lock-path norm-input)))
         (cfg (and norm-input (gambuild-dyn-config program environment)))
         (split (and cfg (split-gsc-standalone-args args))))
    (def (invoke-fallback!)
      (if lock-path
        (with-module-commit-lock! lock-path
          (lambda ()
            (when canonical?
              (delete-all-compiled-objects! (path-strip-extension norm-input)))
            (invoke program args environment: environment)))
        (invoke program args environment: environment)))
    (if (not split)
      (invoke-fallback!)
      (match split
        ([cc-flags ld-flags link-opts]
         (let* ((base (path-strip-extension norm-input))
                (compile-to!
                 (lambda (out-oN atomic-tmp?)
                   (let* ((out-name (path-strip-directory out-oN))
                          (mod-ref (path-strip-extension out-name))
                          (pid-tag (number->string (##os-getpid)))
                          (tmp-c (string-append out-oN "." pid-tag "." (symbol->string (gensym 'tmp)) ".c"))
                          (tmp-out (and atomic-tmp?
                                        (string-append out-oN "." pid-tag "." (symbol->string (gensym 'tmp)) ".o1tmp")))
                          (link-dest (or tmp-out out-oN))
                          (gsc-c-args ["-c" "-o" tmp-c
                                       "-module-ref" mod-ref
                                       "-linker-name" out-name
                                       link-opts ... norm-input]))
                     (if (not (parse-gsc-compile-to-c-args gsc-c-args))
                       (invoke-fallback!)
                       (let ((fallback? #f)
                             (committed? #f))
                         (unwind-protect
                           (begin
                             (gsc-compile-to-c program gsc-c-args environment)
                             (let (meta (extract-c-meta-dyn-options tmp-c))
                               (if (not meta)
                                 (set! fallback? #t)
                                 (match meta
                                   ([meta-cc meta-ld-pre meta-ld]
                                    (let* ((phi-flags (if phi? ["-O0"] []))
                                           (user-cc (append phi-flags cc-flags))
                                           (fast-plan (and (gsc-fast-o0-user-flags-safe? ld-flags)
                                                           (gsc-fast-o0-user-flags-safe? meta-ld-pre)
                                                           (gsc-fast-o0-user-flags-safe? meta-ld)
                                                           (gsc-resolve-fast-o0-cc-plan
                                                            (car cfg) (cadr cfg) user-cc meta-cc tmp-c environment)))
                                           (cc (if fast-plan (car fast-plan) (car cfg)))
                                           (base-flags (if fast-plan (cadr fast-plan) (cadr cfg))))
                                      (invoke cc
                                              [base-flags ...
                                               phi-flags ...
                                               "-o" link-dest
                                               cc-flags ... meta-cc ... meta-ld-pre ...
                                               tmp-c
                                               ld-flags ... meta-ld ...]
                                              environment: environment)
                                      (when tmp-out
                                        (with-module-commit-lock! lock-path
                                          (lambda ()
                                            ;; Fail-closed order: purge any .o2+ BEFORE atomic rename!
                                            (delete-all-compiled-objects! base 1)
                                            (rename-file tmp-out out-oN #t)
                                            (set! committed? #t))))))))))
                           (begin
                             (when (file-exists? tmp-c)
                               (with-catch void (lambda () (delete-file tmp-c))))
                             (when (and tmp-out (not committed?) (file-exists? tmp-out))
                               (with-catch void (lambda () (delete-file tmp-out))))))
                         (when fallback?
                           (invoke-fallback!))))))))
           (if canonical?
             ;; Parallel C compile to private tmp, short-scoped flock on atomic commit!
             (compile-to! (string-append base ".o1") #t)
             ;; Manual CLI gxc: serialize next-gambit-object-file + emit under per-module flock
             (with-module-commit-lock! lock-path
               (lambda ()
                 (compile-to! (next-gambit-object-file base) #f))))))))))

(def (rel-matches-prefix? rel pfx)
  (let ((n (string-length rel))
        (plen (string-length pfx)))
    (and (string-prefix? pfx rel)
         (or (fx= n plen)
             (eqv? (string-ref rel plen) #\/)
             (eqv? (string-ref rel plen) #\~)))))

;; Phase-0 runtime, expander, and compiler modules statically linked into
;; bin/gerbil (gxi/gxc) and libgerbil (excluded from libgerbil-std.o1).
;; Keeping gerbil/core/* and all ~1+ phi phases in libgerbil-std.o1 preserves
;; single-dlopen macro expansion without duplicating builtin ~0 C code.
(def (builtin-static-rel? rel (phi? #f))
  (and (not phi?)
       (or (rel-matches-prefix? rel "gerbil/runtime")
           (rel-matches-prefix? rel "gerbil/expander")
           (rel-matches-prefix? rel "gerbil/compiler"))))

;; Stage1 core/base modules and phi>0 syntax phases bundled into libgerbil-std.o1.
;; Excludes lang (gerbil/polydactyl) and tools (gerbil/tools/*) so standalone
;; ./build.sh lang and ./build.sh tools keep working independently.
(def (bundle-only-gerbil-rel? rel (phi? #f))
  (or (rel-matches-prefix? rel "gerbil/core")
      (rel-matches-prefix? rel "gerbil/base")
      (and phi?
           (or (rel-matches-prefix? rel "gerbil/runtime")
               (rel-matches-prefix? rel "gerbil/expander")
               (rel-matches-prefix? rel "gerbil/compiler")))))

;; Map a bundle-only std/<mod>~0 relative path to its canonical static module
;; stem (std__<mod>) so stdlib, libgerbil-std.o1, and libgerbil.{dylib,so}
;; compile and link one shared -D___DYNAMIC -fPIC object instead of compiling
;; the same Scheme/C module twice.
(def (shared-static-std0-name rel)
  (and (string-prefix? "std/" rel)
       (string-suffix? "~0" rel)
       (not (bundle-excluded-std? rel))
       (string-join
        (string-split (substring rel 0 (fx- (string-length rel) 2)) #\/)
        "__")))

;; Compile each dynamic library .scm once into a relocatable -D___DYNAMIC -fPIC
;; object under .bundle-obj (or lib/static for shared std/*~0 modules) so
;; build-bundle.ss, build-libgerbil.ss, and std/make link without compiling C
;; sources a second time.
;; For bundle-managed libraries (Gerbil's own std/*, core/base, and downstream
;; std/make packages under pkg-libdir), skip compiling pure loader shims and
;; skip linking redundant standalone .o1 images; loader.ss resolves them directly
;; from libgerbil-std.o1 / libgerbil-bundle.o1 with zero disk SHA-256 reads while
;; still honoring any manual standalone gxc disk .oN override.
;; Decouple dynamic module native compilation into two independent
;; DAG stages (`generate-module-c` -> `compile-module-object`) so Stage 1 persistent
;; `gsc -i` workers immediately release their pool & jobserver slots upon `.c` emission
;; and Stage 2 `cc` jobs are scheduled by LPT (`4x` weight) across all P+E cores.
(def (gsc-dynamic-stage-plan program input phi? args environment)
  (let* ((build-home (getenv "GERBIL_BUILD_PREFIX" #f))
         (pkg-libdir (current-compile-bundle-libdir))
         (std-build? (and build-home (not pkg-libdir)))
         (libdir (cond
                  (pkg-libdir
                   (path-expand "" (path-normalize (path-expand pkg-libdir))))
                  (build-home
                   (path-expand "" (path-normalize (path-expand "lib" build-home))))
                  (else #f)))
         (stage-dir (cond
                     (pkg-libdir (path-expand ".bundle-obj" libdir))
                     (build-home (path-expand ".bundle-obj" build-home))
                     (else #f)))
         (norm-input (and libdir (file-exists? input) (path-normalize input))))
    (and norm-input
         (string-prefix? libdir norm-input)
         (equal? (path-extension norm-input) ".scm")
         (let (t (member "-target" args))
           (or (not t) (and (pair? (cdr t)) (equal? (cadr t) "C"))))
         (not (and std-build?
                   (builtin-static-rel?
                    (path-strip-extension
                     (substring norm-input (string-length libdir) (string-length norm-input)))
                    phi?)))
         (let* ((rel (path-strip-extension
                      (substring norm-input (string-length libdir) (string-length norm-input))))
                (_ (when (string-prefix? "static/" rel)
                     (error "unexpected static module in dynamic compilation" norm-input)))
                (mod-prefix (if std-build?
                              "gerbil-std:"
                              (string-append "gerbil-pkg:"
                                             (number->string (equal?-hash libdir) 16)
                                             ":")))
                (stage-c (path-expand (string-append rel ".c") stage-dir))
                (stage-o (replace-extension-with-object stage-c))
                (stage-ldd (string-append (path-strip-extension stage-c) ".ldd"))
                (stage-opt-sig (string-append (path-strip-extension stage-c) ".opt-sig"))
                (skip-standalone? (or (and pkg-libdir #t)
                                      (and std-build?
                                           (or (and (string-prefix? "std/" rel)
                                                    (not (bundle-excluded-std? rel)))
                                               (bundle-only-gerbil-rel? rel phi?)))))
                (static-name (and std-build? skip-standalone? (shared-static-std0-name rel)))
                (static-scm (and static-name
                                 (path-expand (string-append "static/" static-name ".scm") libdir)))
                (shared-static? (and static-scm (file-exists? static-scm)))
                (compile-scm (if shared-static? static-scm norm-input))
                (out-c (if shared-static?
                         (replace-extension-with-c static-scm)
                         stage-c))
                (out-o (replace-extension-with-object out-c))
                (mod-ref (if shared-static?
                           static-name
                           (string-append mod-prefix rel)))
                (pure-loader? (and skip-standalone?
                                   (not shared-static?)
                                   (extract-pure-loader-deps norm-input)
                                   #t))
                (out-base (path-strip-extension norm-input))
                (out-o1 (string-append out-base ".o1"))
                (stub-c (string-append (path-strip-extension stage-c) ".o1_.c"))
                (stub-o (replace-extension-with-object stub-c))
                (rpath-dir (path-expand "lib" (or (getenv "GERBIL_PREFIX" #f)
                                                  build-home
                                                  (gerbil-home))))
                (gambit-libdir (path-expand "lib" (or build-home (gerbil-home)))))
           (let-values (((cc-opts ld-opts link-opts) (split-gsc-compile-args args)))
             (vector pure-loader? program environment phi?
                     compile-scm mod-ref
                     stage-c stage-o stage-ldd stage-opt-sig
                     out-c out-o out-base out-o1 stub-c stub-o
                     skip-standalone? shared-static?
                     cc-opts ld-opts link-opts
                     rpath-dir gambit-libdir))))))

(def (gsc-clean-pure-loader! plan)
  ;; Pure module loaders are executed directly from the bundle manifest
  ;; via (for-each load-module deps), skipping gsc/gcc and removing any
  ;; stale compiled artifacts (including standalone .o1/.o2... images).
  (let* ((stage-c (vector-ref plan 6))
         (stage-o (vector-ref plan 7))
         (stage-ldd (vector-ref plan 8))
         (stage-opt-sig (vector-ref plan 9))
         (stage-d (string-append (path-strip-extension stage-c) ".d"))
         (out-base (vector-ref plan 12)))
    (delete-compiled-objects! out-base)
    (for-each (lambda (p) (when (file-exists? p) (delete-file p)))
              [stage-c stage-o stage-d stage-ldd stage-opt-sig])))

(def (gsc-run-dynamic-to-c! plan)
  (let* ((program (vector-ref plan 1))
         (environment (vector-ref plan 2))
         (compile-scm (vector-ref plan 4))
         (mod-ref (vector-ref plan 5))
         (stage-c (vector-ref plan 6))
         (stage-d (string-append (path-strip-extension stage-c) ".d"))
         (out-c (vector-ref plan 10))
         (out-o (vector-ref plan 11))
         (out-o1 (vector-ref plan 13))
         (skip-standalone? (vector-ref plan 16))
         (shared-static? (vector-ref plan 17))
         (cc-opts (vector-ref plan 18))
         (ld-opts (vector-ref plan 19))
         (link-opts (vector-ref plan 20)))
    (ensure-directory* (path-directory out-c))
    (let* ((can-reuse-obj?
            (and (null? cc-opts)
                 (null? ld-opts)
                 (file-exists? out-c)
                 (file-exists? out-o)
                 (not (file-newer? out-c out-o))
                 (or shared-static?
                     (gsc-depfile-headers-fresh? stage-d out-c out-o))
                 (or skip-standalone?
                     (and (file-exists? out-o1)
                          (not (file-newer? out-c out-o1))))))
           (prev-c-bytes (and can-reuse-obj? (read-file-bytes out-c))))
      (gsc-compile-to-c program
                        ["-c" "-o" out-c
                         "-module-ref" mod-ref
                         link-opts ... compile-scm]
                        environment)
      (and prev-c-bytes
           (equal? prev-c-bytes (read-file-bytes out-c))))))

;; Resolve the C-backend optimization tier (`'fast | 'balanced | 'release | 'explicit`)
;; for dynamic package units without overriding explicit user `-O*` flags or
;; downgrading Gerbil toolchain (`GERBIL_BUILD_PREFIX`) / `GERBIL_BUILD_OPTIMIZED=1`
;; release builds.
(def (gsc-dynamic-cc-tier phi? (environment #f) (cc-opts []) (shared-static? #f))
  (let* ((user-opt (gsc-last-opt-flag (or (flatten-gsc-cc-options cc-opts) [])))
         (bp (gsc-env-lookup "GERBIL_BUILD_PREFIX" environment))
         (is-tc (or shared-static? (and (string? bp) (fx> (string-length bp) 0))))
         (env-opt (or (gsc-env-truthy? (gsc-env-lookup "GERBIL_BUILD_OPTIMIZED" environment))
                      (gsc-env-truthy? (gsc-env-lookup "GERBIL_BUILD_RELEASE" environment))))
         (env-tier (gsc-parse-cc-tier-env (gsc-env-lookup "GERBIL_CC_TIER" environment))))
    (cond
     (phi?
      (if user-opt 'explicit 'fast))
     (user-opt
      'explicit)
     ((or is-tc env-opt (eq? env-tier 'release))
      'release)
     ((eq? env-tier 'balanced)
      'balanced)
     (else
      'fast))))

(def (gsc-dynamic-cc-opts phi? (environment #f) (cc-opts []) (shared-static? #f))
  (if (compiler-os-visualc?)
    "-D___DYNAMIC"
    (case (gsc-dynamic-cc-tier phi? environment cc-opts shared-static?)
      ((fast) "-D___DYNAMIC -fPIC -O0")
      ((balanced) "-D___DYNAMIC -fPIC -Og")
      (else "-D___DYNAMIC -fPIC"))))

;; (`inv_DynStageNamespaceAndOptIsolation`):
;; Namespaced dynamic-stage CAS signature isolating `.bundle-obj/*.{c,o}`
;; across `phi?`, C-backend tier, fast `-O0` clang routing, `-cc-options`,
;; and Gambit C config.
(def (gsc-dynamic-cas-cc-sig program environment phi? cc-opts (shared-static? #f))
  (let* ((tier (gsc-dynamic-cc-tier phi? environment cc-opts shared-static?))
         (dyn-cc-opts (gsc-dynamic-cc-opts phi? environment cc-opts shared-static?))
         (sig (gsc-cc-sig ["-cc-options" dyn-cc-opts cc-opts ...]))
         (cc-cfg (gambuild-obj-config program environment))
         (fast (gsc-fast-o0-cc-sig cc-cfg sig environment)))
    (if fast
      (list 'dyn-stage-v1 tier sig cc-cfg (cons 'fast-o0-cc fast))
      (list 'dyn-stage-v1 tier sig cc-cfg))))

(def (gsc-try-dynamic-cas-lookup! cas-hook plan dyn-cc-sig)
  (let* ((compile-scm (vector-ref plan 4))
         (mod-ref (vector-ref plan 5))
         (stage-c (vector-ref plan 6))
         (stage-o (vector-ref plan 7))
         (stage-d (string-append (path-strip-extension stage-c) ".d"))
         (link-opts (vector-ref plan 20)))
    (ensure-directory* (path-directory stage-c))
    (and ((vector-ref cas-hook 0)
          compile-scm mod-ref link-opts dyn-cc-sig stage-c stage-o stage-d #t)
         #t)))

(def (gsc-commit-dynamic-cas! cas-hook plan dyn-cc-sig)
  (let* ((compile-scm (vector-ref plan 4))
         (mod-ref (vector-ref plan 5))
         (stage-c (vector-ref plan 6))
         (stage-o (vector-ref plan 7))
         (stage-d (string-append (path-strip-extension stage-c) ".d"))
         (link-opts (vector-ref plan 20)))
    ((vector-ref cas-hook 1)
     compile-scm mod-ref link-opts dyn-cc-sig stage-c stage-o stage-d)))

(def (gsc-run-dynamic-to-obj! plan c-unchanged? (cas-hit? #f))
  (let* ((program (vector-ref plan 1))
         (environment (vector-ref plan 2))
         (phi? (vector-ref plan 3))
         (stage-c (vector-ref plan 6))
         (stage-o (vector-ref plan 7))
         (stage-ldd (vector-ref plan 8))
         (stage-opt-sig (vector-ref plan 9))
         (stage-d (string-append (path-strip-extension stage-c) ".d"))
         (out-c (vector-ref plan 10))
         (out-o (vector-ref plan 11))
         (out-base (vector-ref plan 12))
         (out-o1 (vector-ref plan 13))
         (stub-c (vector-ref plan 14))
         (stub-o (vector-ref plan 15))
         (skip-standalone? (vector-ref plan 16))
         (shared-static? (vector-ref plan 17))
         (cc-opts (vector-ref plan 18))
         (ld-opts (vector-ref plan 19))
         (link-opts (vector-ref plan 20))
         (rpath-dir (vector-ref plan 21))
         (gambit-libdir (vector-ref plan 22))
         (cc-cfg (gambuild-obj-config program environment))
         (dyn-cc-opts (gsc-dynamic-cc-opts phi? environment cc-opts shared-static?)))
    (ensure-directory* (path-directory stage-ldd))
    (unwind-protect
      (begin
        (cond
         (cas-hit?
;; (`inv_CasHitMaterializesDepfileAndCausalMtimes`):
          ;; `stage-c`, `stage-o`, and `stage-d` were already materialized
          ;; writable with causal mtimes by `gsc-try-dynamic-cas-lookup!`.
          (void))
         (c-unchanged?
;; Content-addressed C early cutoff: generated C is
          ;; byte-identical to prior build and out-o is valid; skip gcc
          ;; and refresh object mtimes so freshness invariants stay intact.
          (file-last-access-and-modification-times-set! out-o)
          (when (and (not skip-standalone?) (file-exists? out-o1))
            (file-last-access-and-modification-times-set! out-o1)))
         (else
          (gsc-compile-object program out-c
                              ["-cc-options" dyn-cc-opts cc-opts ...]
                              environment
                              (and (not shared-static?) stage-d))))
        (when shared-static?
          (for-each (lambda (p) (when (file-exists? p) (delete-file p)))
                    [stage-c stage-o]))
        (if (pair? ld-opts)
          (call-with-output-file stage-ldd (cut write ld-opts <>))
          (when (file-exists? stage-ldd)
            (delete-file stage-ldd)))
        (let ((opt-tmp (next-atomic-tmp-path stage-opt-sig))
              (opt-moved? #f))
          (unwind-protect
            (begin
              (call-with-output-file opt-tmp
                (cut display (gsc-dynamic-opt-sig cc-opts ld-opts link-opts cc-cfg environment shared-static?) <>))
              (rename-file opt-tmp stage-opt-sig #t)
              (set! opt-moved? #t))
            (when (and (not opt-moved?) (file-exists? opt-tmp))
              (with-catch void (lambda () (delete-file opt-tmp))))))
        (if skip-standalone?
          ;; Remove any stale standalone .oN from an earlier build or
          ;; manual gxc override so loader.ss hits the bundle directly.
          (delete-compiled-objects! out-base)
          (unless c-unchanged?
            (gsc-link-flat program [out-c] stub-c
                           (path-strip-directory out-o1)
                           environment)
            (gsc-compile-object program stub-c
                                ["-cc-options" dyn-cc-opts]
                                environment)
            (invoke (gerbil-gcc)
                    [(if (compiler-os-darwin?) ["-bundle"] ["-shared"]) ...
                     (if (gerbil-enable-shared?)
                       [(gerbil-rpath rpath-dir) "-L" gambit-libdir]
                       (if (compiler-os-darwin?) ["-undefined" "dynamic_lookup"] [])) ...
                     "-o" out-o1
                     out-o stub-o
                     ld-opts ...]
                    environment: environment))))
      (when (file-exists? stub-c) (delete-file stub-c))
      (when (file-exists? stub-o) (delete-file stub-o)))))

(def (gsc-compile-dynamic-file program input phi? args (environment #f))
  (let ((plan (gsc-dynamic-stage-plan program input phi? args environment)))
    (cond
     ((not plan)
      (gsc-compile-standalone-dyn program input phi? args environment))
     ((vector-ref plan 0)
      (gsc-clean-pure-loader! plan))
     (else
      (let* ((skip-standalone? (vector-ref plan 16))
             (shared-static? (vector-ref plan 17))
             (cc-opts (vector-ref plan 18))
             (cas-hook (and skip-standalone?
                            (not shared-static?)
                            (current-dynamic-stage-cas-hook)))
             (dyn-cc-sig (and cas-hook
                              (gsc-dynamic-cas-cc-sig program environment phi? cc-opts shared-static?)))
             (cas-hit? (and cas-hook
                            (gsc-try-dynamic-cas-lookup! cas-hook plan dyn-cc-sig))))
        (if cas-hit?
          (gsc-run-dynamic-to-obj! plan #f #t)
          (let ((c-unchanged? (gsc-run-dynamic-to-c! plan)))
            (gsc-run-dynamic-to-obj! plan c-unchanged? #f)
            (when cas-hook
              (gsc-commit-dynamic-cas! cas-hook plan dyn-cc-sig)))))))))

(def (gsc-submit-dynamic-file-jobs! program input phi? args (environment #f))
  (let ((plan (gsc-dynamic-stage-plan program input phi? args environment)))
    (cond
     ((not plan)
      (let ((weight (with-catch (lambda (_) 0) (lambda () (file-info-size (file-info input))))))
        (add-compile-job!
          (lambda () (gsc-compile-standalone-dyn program input phi? args environment))
          `(compile-file ,input)
          []
          weight)))
     ((vector-ref plan 0)
      (gsc-clean-pure-loader! plan))
     (else
      (let* ((compile-scm (vector-ref plan 4))
             (mod-ref (vector-ref plan 5))
             (stage-c (vector-ref plan 6))
             (stage-o (vector-ref plan 7))
             (skip-standalone? (vector-ref plan 16))
             (shared-static? (vector-ref plan 17))
             (cc-opts (vector-ref plan 18))
             (link-opts (vector-ref plan 20))
             ;; Capture unified dynamic-stage CAS hook at job-submission time because
             ;; `compile-executor` worker threads do not inherit `make-build` parameters.
             (cas-hook (and skip-standalone?
                            (not shared-static?)
                            (current-dynamic-stage-cas-hook)))
             (dyn-cc-sig (and cas-hook
                              (gsc-dynamic-cas-cc-sig program environment phi? cc-opts shared-static?)))
             (scm-size (with-catch (lambda (_) 0)
                         (lambda () (file-info-size (file-info compile-scm)))))
             (c-unchanged-box (vector #f))
             (cas-hit-box (vector #f))
             (c-job (add-compile-job!
                      (lambda ()
                        (if (and cas-hook
                                 (gsc-try-dynamic-cas-lookup! cas-hook plan dyn-cc-sig))
                          (vector-set! cas-hit-box 0 #t)
                          (vector-set! c-unchanged-box 0 (gsc-run-dynamic-to-c! plan))))
                      `(generate-module-c ,input)
                      []
                      scm-size))
             (obj-job (add-compile-job!
                        (lambda ()
                          (let ((hit? (vector-ref cas-hit-box 0)))
                            (gsc-run-dynamic-to-obj! plan (vector-ref c-unchanged-box 0) hit?)
                            (when (and cas-hook (not hit?))
                              (gsc-commit-dynamic-cas! cas-hook plan dyn-cc-sig))))
                        `(compile-module-object ,input)
                        [c-job]
                        (fx* 4 (max 1 scm-size)))))
        (unless shared-static?
          (let* ((cc-cfg (gambuild-obj-config program environment))
                 (obj-sig (gsc-dynamic-obj-sig cc-opts link-opts cc-cfg environment shared-static?))
                 (key (path-expand stage-c)))
            (with-driver-mutex
             (hash-put! +active-dynamic-stage-jobs+ key
                        (vector (current-or-open-compile-executor)
                                c-job obj-job mod-ref obj-sig
                                compile-scm stage-o)))))
        obj-job)))))

(def (gsc-compile-file path phi?)
  (gsc-compile-dynamic-file (gerbil-gsc) (path-expand path) phi?
                            (gsc-compile-file-arguments path phi?)))

(def (compile-output-file ctx n ext)
  (def (module-relative-path ctx)
    (path-strip-directory (module-id->path-string (expander-context-id ctx))))

  (def (module-source-directory ctx)
    (path-directory
     (let (mpath (module-context-path ctx))
       (if (string? mpath) mpath (last mpath)))))

  (def (section-string n)
    (cond
     ((number? n) (number->string n))
     ((symbol? n) (symbol->string n))
     ((string? n) n)
     (else
      (raise-compile-error "Unexpected section" n))))

  (def (file-name path)
    (if n
      (string-append path "~" (section-string n) ext)
      (string-append path ext)))

  (def (file-path)
    (cond
     ((current-compile-output-dir)
      => (lambda (outdir)
           (path-expand
            (file-name (module-id->path-string (expander-context-id ctx)))
            outdir)))
     (else
      (path-expand
       (file-name (module-relative-path ctx))
       (module-source-directory ctx)))))

  (let (path (file-path))
    (ensure-directory* (path-directory path))
    path))

(def (compile-static-output-file ctx)
  (def (file-name id)
    (string-append (static-module-name id) ".scm"))

  (def (file-path)
    (let (file (file-name (expander-context-id ctx)))
      (cond
       ((current-compile-output-dir)
        => (lambda (outdir)
             (path-expand file (path-expand "static" outdir))))
       (else
        (path-expand file "static")))))

  (let (path (file-path))
    (ensure-directory* (path-directory path))
    path))

(def (compile-exe-output-file ctx opts)
  (cond
   ((pgetq output-file: opts))
   (else
    (path-strip-directory (symbol->string (expander-context-id ctx))))))

(def (static-module-name idstr)
  (cond
   ((string? idstr)
    (let* ((str (module-id->path-string idstr))
           (strs (string-split str #\/)))
      (string-join strs "__")))
   ((symbol? idstr)
    (static-module-name (symbol->string idstr)))
   (else
    (error "Bad module id" idstr))))

(def (gerbil-enable-shared?)
  (member "--enable-shared" (string-split (configure-command-string) #\')))

(def (invoke program args
             stdout-redirection: (stdout-redirection #f)
             stderr-redirection: (stderr-redirection #t)
             environment: (environment #f))
  (verbose "invoke " [program . args])
  (let* ((args (if (and (gerbil-runtime-smp?)
                        (equal? program (gerbil-gsc))
                        (or (null? args) (not (string-prefix? "-:" (car args)))))
                 (cons "-:p1" args)
                 args))
         (proc (open-process [path: program arguments: args
                                    (if environment [environment: environment] []) ...
                                    stdout-redirection: stdout-redirection
                                    stderr-redirection: stderr-redirection])))
    (let-values (((output status)
                  (unwind-protect
                    (let* ((output (and (or stdout-redirection stderr-redirection)
                                        (read-line proc #f)))
                           (status (process-status proc)))
                      (values output status))
                    (with-catch void (lambda () (close-port proc))))))
      (cond
       ((and (not stdout-redirection) stderr-redirection)
        ;; Always forward captured stderr to (current-error-port) so warnings
        ;; on exit 0 and errors on nonzero exit are both preserved cleanly.
        (when (and (string? output) (not (string-empty? output)))
          (display output (current-error-port)))
        (unless (zero? status)
          (raise-compile-error "Compilation error; process exit with nonzero status"
                               [program . args]
                               status)))
       (else
        (unless (zero? status)
          (when (string? output)
            (display output))
          (raise-compile-error "Compilation error; process exit with nonzero status"
                               [program . args]
                               status)))))))

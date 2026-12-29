#!/usr/bin/env gxi
;;; -*- Gerbil -*-
;;; © vyzo
;;; libgerbil build script

(import :gerbil/expander
        (only-in :gerbil/compiler gambit-c-compiler)
        :std/build-config
        :std/make
        :std/iter
        :std/sync/wg)

(include "../std/build-spec.ss")
(include "../tools/build-spec.ss")

(def build-home
  (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))

(def default-gerbil-gsc
  (path-expand "bin/gsc" build-home))
(def default-gerbil-ar "ar")

(def stdlib-exclude
  '("gambit-sharp"                      ; _gambit#.scm wrapper
    "foreign-test-support"              ; test support module
    ))

(def gerbil-runtime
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
    "gerbil/runtime/readtable"
    "gerbil/runtime/repl"
    "gerbil/runtime/loader"
    "gerbil/runtime/init"
    "gerbil/runtime"))

(def gerbil-expander
  '("gerbil/expander/ast"
    "gerbil/expander/common"
    "gerbil/expander/stx"
    "gerbil/expander/index"
    "gerbil/expander/core"
    "gerbil/expander/top"
    "gerbil/expander/module"
    "gerbil/expander/compile"
    "gerbil/expander/root"
    "gerbil/expander/stxcase"
    "gerbil/expander/bootstrap"
    "gerbil/expander/init"
    "gerbil/expander"))

(def gerbil-compiler
  '("gerbil/compiler/base"
    "gerbil/compiler/method"
    "gerbil/compiler/contract"
    "gerbil/compiler/compile"
    "gerbil/compiler/inference"
    "gerbil/compiler/optimize-base"
    "gerbil/compiler/optimize-xform"
    "gerbil/compiler/optimize-flow"
    "gerbil/compiler/optimize-lift"
    "gerbil/compiler/optimize-top"
    "gerbil/compiler/optimize-spec"
    "gerbil/compiler/optimize-ann"
    "gerbil/compiler/optimize-loop"
    "gerbil/compiler/optimize-predicates"
    "gerbil/compiler/optimize-proof"
    "gerbil/compiler/optimize-inference"
    "gerbil/compiler/optimize-arithmetic"
    "gerbil/compiler/optimize-call"
    "gerbil/compiler/optimize"
    "gerbil/compiler/js"
    "gerbil/compiler/driver"
    "gerbil/compiler/ssxi"
    "gerbil/compiler"
    "gerbil/interpreter"))

(def gsc-debug-opts
  '())

(def (filter-build-spec spec)
  (def (if-not-excluded modf)
    (if (not (member modf stdlib-exclude))
      (cons (string-append "std/" modf) spec)
      #f))
  (match spec
    ((? string? modf)
     (if-not-excluded modf))
    ([gxc: modf . _]
     (if-not-excluded modf))
    ([gsc: modf . _]
     (if-not-excluded modf))
    ([static-include: modf]
     #f)))

(def (fold-cc-options stdlib-spec)
  (let (base (string-append "-I " (gerbil-static-dir)))
    (fold-options "-cc-options" stdlib-spec base)))

(def (write-module-build-options spec)
  (let* ((path (static-file-path (file-replace-extension (static-module-scm-file (car spec)) ".ldd")))
         (cc (pget "-cc-options" (cdr spec)))
         (flags (pget "-ld-options" (cdr spec)))
         (options
          (filter
           (lambda (arg)
             (and (not (string-empty? arg))
                  (cond-expand
                   (darwin (not (equal? arg (string-append "-L" (gerbil-libdir)))))
                   (else #t))))
           (if flags (string-split flags #\space) []))))
    (cond
     ((or (pair? options) (and cc (not (string-empty? cc))))
      ;; Older drivers read only the first datum, the linker argument list.
      (call-with-output-file path
        (lambda (port)
          (write options port)
          (when (and cc (not (string-empty? cc)))
            (newline port)
            (write cc port)))))
     ((file-exists? path)
      (delete-file path)))))

(def (fold-options opt stdlib-spec base)
  (let lp ((rest stdlib-spec) (result base))
    (match rest
      ([spec . rest]
       (cond
        ((pget opt (cdr spec))
         => (lambda (val)
              (lp rest (string-append result " " val))))
        (else (lp rest result))))
      (else result))))

(def (order-modules (all-modules : List)) => List
  (def visited-modules
    (make-hash-table-eq))

  (def (module-id modf)
    (string->symbol (string-append ":" modf)))

  (def (module-file modctx)
    (symbol->string (expander-context-id modctx)))

  (def (module-exclude? modctx)
    (or (not (expander-context-id modctx)) ; root prelude
        (string-prefix? "gerbil/core" (symbol->string (expander-context-id modctx)))))

  (def (import-set-template in phi)
    (let ((iphi (fx+ phi (import-set-phi in)))
          (imports (module-context-import (import-set-source in))))
      (let lp ((rest imports) (r []))
        (match rest
          ([in . rest]
           (cond
            ((module-context? in)
             (if (fxzero? iphi)
               (lp rest (cons in r))
               (lp rest r)))
            ((module-import? in)
             (let (iphi (fx+ phi (module-import-phi in)))
               (if (fxzero? iphi)
                 (lp rest (cons (module-export-context (module-import-source in)) r))
                 (lp rest r))))
            ((import-set? in)
             (let (xphi (fx+ iphi (import-set-phi in)))
               (if (fxzero? xphi)
                 (lp rest (cons (import-set-source in) r))
                 (lp rest r))))
            (else
             (lp rest r))))
          (else r)))))

  (def (find-deps (modctx : module-context)) => List
    ;; Keep traversal completion separate from the caller's final module order.
    (def completed (make-hash-table-eq))
    (let lp ((rest [modctx]) (deps []))
      (match rest
        ([hd . rest]
         (cond
          ((module-context? hd)
           (let ((id (expander-context-id hd))
                 (imports (module-context-import hd)))
             (cond
              ((or (hash-get visited-modules id) (module-exclude? hd)
                   (hash-get completed hd))
               (lp rest deps))
              ((core-context-prelude hd)
               => (lambda (pre)
                    (let (deps (lp (cons pre imports) deps))
                      (hash-put! completed hd #t)
                      (lp rest (cons hd deps)))))
              (else
               (let (deps (lp imports deps))
                 (hash-put! completed hd #t)
                 (lp rest (cons hd deps)))))))
          ((prelude-context? hd)
           (let (id (expander-context-id hd))
             (if (or (hash-get visited-modules id) (module-exclude? hd)
                     (hash-get completed hd))
               (lp rest deps)
               (let (deps (lp (prelude-context-import hd) deps))
                 (hash-put! completed hd #t)
                 (lp rest (cons hd deps))))))
          ((module-import? hd)
           (if (fxzero? (module-import-phi hd))
             (lp (cons (module-import-source hd) rest) deps)
             (lp rest deps)))
          ((module-export? hd)
           (lp (cons (module-export-context hd) rest) deps))
          ((import-set? hd)
           (cond
            ((fxzero? (import-set-phi hd))
             (lp (cons (import-set-source hd) rest) deps))
            ((fxpositive? (import-set-phi hd))
             (let (xdeps (import-set-template hd 0))
               (lp (foldl cons rest xdeps) deps)))
            (else
             (lp rest deps))))
          (else
           (error "unexpected dependency" hd))))
        (else deps))))

  (let lp ((rest all-modules) (ordered []))
    (match rest
      ([modf . rest]
       (let (mod-id (module-id modf))
         (if (hash-get visited-modules mod-id)
           (lp rest ordered)
           (let* ((modctx (import-module mod-id))
                  (deps (find-deps modctx))
                  (ordered
                   (foldl
                     (lambda (dep r)
                       (if (hash-get visited-modules (expander-context-id dep))
                         r
                         (begin
                           (hash-put! visited-modules (expander-context-id dep) #t)
                           (cons (module-file dep) r))))
                     ordered
                     (reverse deps))))
             (lp rest ordered)))))
      (else
       (reverse ordered)))))

(def (static-module-scm-file modf)
  (string-append (string-join (string-split modf #\/) "__")
                 ".scm"))

(def (static-file-path f)
  (path-expand f (gerbil-static-dir)))

(def (file-replace-extension f ext)
  (string-append (path-strip-extension f)
                 ext))

(def (module-c-file f)
  (file-replace-extension f ".c"))

(def (module-o-file f)
  (file-replace-extension f ".o"))

(def (library-file-path f)
  (path-expand f (gerbil-lib-dir)))

(def +gerbil-lib-dir+ #f)
(def (gerbil-lib-dir)
  (unless +gerbil-lib-dir+
    (set! +gerbil-lib-dir+
      (path-expand "lib" build-home)))
  +gerbil-lib-dir+)

(cond-expand
  (darwin
   (let (hblp (getenv "HOMEBREW_LIBRARY_PATHS" #f))
     (when hblp (setenv "HOMEBREW_LIBRARY_PATHS"
            (string-append (gerbil-libdir)":"hblp)))))
  (else #f))

(def +gerbil-static-dir+ #f)
(def (gerbil-static-dir)
  (unless +gerbil-static-dir+
    (set! +gerbil-static-dir+ (path-expand "static" (gerbil-lib-dir))))
  +gerbil-static-dir+)

(def +gerbil-gsc+ #f)
;; Parallel workers print progress; write each line whole and flush it, so lines
;; don't interleave or sit in the buffer while the compiler runs.
(def (progress . args)
  (write-string (with-output-to-string (lambda () (for-each display args) (newline))))
  (force-output))

(def (invoke-gsc args)
  (unless +gerbil-gsc+
    (set! +gerbil-gsc+ (getenv "GERBIL_GSC" default-gerbil-gsc)))
  (invoke-process +gerbil-gsc+ args))

(def +gerbil-gambuild-c+ #f)
(def (gerbil-gambuild-c)
  (unless +gerbil-gambuild-c+
    (let (cand (path-expand "bin/gambuild-C" build-home))
      (set! +gerbil-gambuild-c+ (if (file-exists? cand) cand 'none))))
  (and (string? +gerbil-gambuild-c+) +gerbil-gambuild-c+))

;; Invoke Gambit's gambuild-C directly for .c -> .o compilation, avoiding
;; booting a gsc VM per static module while keeping PCH, -pipe, and sharding.
(def (invoke-gambuild-obj c-path cc-options)
  (let (gambuild (gerbil-gambuild-c))
    (if (and gambuild (file-exists? "/usr/bin/env"))
      (invoke-process "/usr/bin/env"
        [(string-append "GAMBITDIR_INCLUDE=" (path-expand "include" build-home))
         (string-append "GAMBITDIR_LIB=" (gerbil-lib-dir))
         (string-append "BUILD_OBJ_INPUT_FILENAMES_PARAM=" c-path)
         (string-append "BUILD_OBJ_OUTPUT_FILENAME_PARAM=" (module-o-file c-path))
         (string-append "BUILD_OBJ_CC_OPTIONS_PARAM=" cc-options)
         (string-append "BUILD_OBJ_META_INFO_FILE_PARAM=" c-path)
         "BUILD_OBJ_PKG_CONFIG_PARAM="
         "BUILD_OBJ_PKG_CONFIG_PATH_PARAM="
         "BUILD_OBJ_LD_OPTIONS_PRELUDE_PARAM="
         "BUILD_OBJ_LD_OPTIONS_PARAM="
         "BUILD_OBJ_CC_PARAM="
         gambuild "obj"])
      (invoke-gsc ["-obj" "-cc-options" cc-options c-path]))))

(def +gerbil-gcc+ #f)
(def (invoke-gcc args)
  (unless +gerbil-gcc+
    (set! +gerbil-gcc+ (or (getenv "GERBIL_GCC" #f)
                            (gambit-c-compiler (getenv "GERBIL_GSC" default-gerbil-gsc)))))
  (invoke-process +gerbil-gcc+ args))

(def +gerbil-ar+ #f)
(def (invoke-ar args)
  (unless +gerbil-ar+
    (set! +gerbil-ar+ (getenv "GERBIL_AR" default-gerbil-ar)))
  (invoke-process +gerbil-ar+ args))

(def (invoke-process program args)
  ;; (displayln "invoke " program " " args) ; uncomment if you are debugging
  (let* ((process (open-process [path: program arguments: args
                                 stdout-redirection: #f
                                 stderr-redirection: #f]))
         (status (process-status process)))
    (close-port process)
    (unless (zero? status)
      (displayln "process " program " exited with non-zero status " status)
      (error "error executing process" program status))))

(def (build-worker-count)
  (let (cores (string->number (getenv "GERBIL_BUILD_CORES" "0")))
    (if (and (number? cores) (> cores 1))
      cores
      1)))

(def (make-wg/build-cores)
  (let (cores (build-worker-count))
    (if (> cores 1)
      (make-wg cores)
      #f)))

(def (stale-static-c? scm-path)
  (let (c-path (module-c-file scm-path))
    (or (not (file-exists? c-path))
        (file-newer? scm-path c-path))))

(def (sort-by-file-size-desc paths)
  (let (weighted
        (map (lambda (p) (cons (file-info-size (file-info p)) p))
             paths))
    (map cdr (list-sort (lambda (a b) (> (car a) (car b))) weighted))))

(def (gsc-c-worker-script gambit-sharp smp? debug-opts)
  (let* ((cf-opts (map (lambda (opt)
                         (string->symbol (substring opt 1 (string-length opt))))
                       debug-opts))
         (form
          `(begin
             ,@(if smp? '((define-cond-expand-feature |enable-smp|)) '())
             (include ,gambit-sharp)
             (define-cond-expand-feature |gerbil-separate-compilation|)
             (let ((base-features (##cond-expand-features)))
               (let loop ()
                 (let ((path (read)))
                   (if (string? path)
                     (begin
                       (##cond-expand-features base-features)
                       (let ((out (##compile-file-to-target
                                    path ',cf-opts (path-directory (path-normalize path)))))
                         (if (not out)
                           (exit 1)))
                       (display "__GSC_WORKER_OK__")
                       (newline)
                       (force-output)
                       (loop))
                     (exit 0))))))))
    (call-with-output-string (cut write form <>))))

(def (compile-static-c-files scm-paths)
  (unless (null? scm-paths)
    (unless +gerbil-gsc+
      (set! +gerbil-gsc+ (getenv "GERBIL_GSC" default-gerbil-gsc)))
    (let* ((gambit-sharp (library-file-path "_gambit#.scm"))
           (script (gsc-c-worker-script gambit-sharp (gerbil-runtime-smp?) gsc-debug-opts))
           (ordered (sort-by-file-size-desc scm-paths))
           (n-workers (min (build-worker-count) (length ordered)))
           (mx (make-mutex))
           (queue ordered)
           (failed #f))
      (def (next-scm!)
        (mutex-lock! mx)
        (let (item (and (not failed) (pair? queue) (car queue)))
          (when item
            (set! queue (cdr queue)))
          (mutex-unlock! mx)
          item))
      (def (record-failure! exn)
        (mutex-lock! mx)
        (unless failed
          (set! failed exn))
        (mutex-unlock! mx))
      (def (run-worker)
        (let (proc #f)
          (with-catch
           (lambda (exn)
             (when proc
               (with-catch void (lambda () (close-output-port proc)))
               (with-catch void (lambda () (process-status proc)))
               (with-catch void (lambda () (close-port proc))))
             (record-failure! exn))
           (lambda ()
             (set! proc (open-process [path: +gerbil-gsc+
                                       arguments: ["-e" script]
                                       stdin-redirection: #t
                                       stdout-redirection: #t
                                       stderr-redirection: #f]))
             (let loop ()
               (let (scm-path (next-scm!))
                 (when scm-path
                   (progress "... compile " scm-path)
                   (write scm-path proc)
                   (newline proc)
                   (force-output proc)
                   (let wait-ok ()
                     (let (line (read-line proc))
                       (cond
                        ((eof-object? line)
                         (let (status (process-status proc))
                           (close-port proc)
                           (set! proc #f)
                           (error "error executing process" +gerbil-gsc+ status scm-path)))
                        ((equal? line "__GSC_WORKER_OK__")
                         (loop))
                        (else
                         (displayln line)
                         (wait-ok))))))))
             (write #f proc)
             (newline proc)
             (force-output proc)
             (close-output-port proc)
             (let (status (process-status proc))
               (close-port proc)
               (set! proc #f)
               (unless (zero? status)
                 (displayln "process " +gerbil-gsc+ " exited with non-zero status " status)
                 (error "error executing process" +gerbil-gsc+ status)))))))
      (if (= n-workers 1)
        (run-worker)
        (let (threads (map (lambda (_) (spawn run-worker)) (iota n-workers)))
          (for-each thread-join! threads)))
      (when failed
        (raise failed)))))

(def (build-libgerbil)
  (let* ((build-spec (build-spec))
         (stdlib-spec (filter-map filter-build-spec build-spec))
         (cc-options (fold-cc-options stdlib-spec))
         (stdlib-modules (map car stdlib-spec))
         (ordered-modules (order-modules stdlib-modules))
         (ordered-modules (remove-duplicates
                           (append gerbil-runtime
                                   gerbil-expander
                                   gerbil-compiler
                                   ordered-modules)))
         (paths (map (lambda (id) (static-file-path (static-module-scm-file id))) ordered-modules)))
    (build-static-objects paths cc-options)
    (for-each write-module-build-options stdlib-spec)))

;; Tools are built after libgerbil. Install their link inputs alongside the
;; loadable modules so clients can link against a read-only installation.
(def (build-tool-objects)
  (def (tool-source name)
    (static-file-path (static-module-scm-file (string-append "gerbil/tools/" name))))
  (def (stale? scm)
    (let ((c (module-c-file scm)) (o (module-o-file scm)))
      (or (not (file-exists? c)) (not (file-exists? o))
          (file-newer? scm c) (file-newer? c o))))
  (let (paths (filter stale? (map tool-source tool-modules)))
    (unless (null? paths)
      (build-static-objects paths (fold-cc-options [])))))

(def (build-static-objects static-module-scm-paths cc-options)
  (let* ((static-module-c-paths (map module-c-file static-module-scm-paths))
         (stale-scm-paths
          (if (null? gsc-debug-opts)
            (filter stale-static-c? static-module-scm-paths)
            static-module-scm-paths)))
    ;; compile each stale .scm to .c using persistent gsc workers that parse
    ;; _gambit#.scm once per worker, scheduled largest-first.
    (compile-static-c-files stale-scm-paths)

    ;; build them (largest-first to avoid tail stragglers); compile the first
    ;; object serially so gambuild-C warms the PCH once before workers fan out.
    (let (ordered-c (sort-by-file-size-desc static-module-c-paths))
      (when (pair? ordered-c)
        (let ((first-c (car ordered-c))
              (rest-c  (cdr ordered-c)))
          (progress "... compile " first-c)
          (invoke-gambuild-obj first-c cc-options)
          (unless (null? rest-c)
            (let (wg (make-wg/build-cores))
              (for (c-path rest-c)
                (wg-add! wg
                  (lambda ()
                    (progress "... compile " c-path)
                    (invoke-gambuild-obj c-path cc-options))))
              (wg-wait! wg))))))))

(def (remove-duplicates lst)
  (let lp ((rest lst) (result []))
    (match rest
      ([hd . rest]
       (if (member hd result)
         (lp rest result)
         (lp rest (cons hd result))))
      (else (reverse result)))))

(def (main . args)
  (match args
    ([] (build-libgerbil))
    (["tools"] (build-tool-objects))
    (else (error "unexpected build-libgerbil arguments" args))))

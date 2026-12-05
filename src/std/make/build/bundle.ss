;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Shared Package Bundle (`libgerbil-bundle.o1`) Linker & Unified Bundle Link CAS
;;; (`:std/make/build/bundle`, Model 73).

(import :gerbil/compiler
        :std/list/list
        :std/string/path
        :std/make/build/settings
        :std/make/build/fastpath)
(export
  bundle-cas-reset-stats!
  bundle-link-cas-stats
  build-directory-bundle!)

(def +bundle-cas-stats-mx+ (make-mutex 'std/make/bundle-cas-stats))
(def +bundle-cas-last-hits+ 0)
(def +bundle-cas-last-misses+ 0)
(def +bundle-cas-last-native-links+ 0)

(def (bundle-link-cas-stats)
  (with-lock +bundle-cas-stats-mx+
    (lambda ()
      (vector +bundle-cas-last-hits+
              +bundle-cas-last-misses+
              +bundle-cas-last-native-links+))))


(def (bundle-cas-reset-stats!)
  (with-lock +bundle-cas-stats-mx+
    (lambda ()
      (set! +bundle-cas-last-hits+ 0)
      (set! +bundle-cas-last-misses+ 0)
      (set! +bundle-cas-last-native-links+ 0))))

(def (bundle-find-executable name)
  (let loop ((dirs (string-split (getenv "PATH" "") #\:)))
    (match dirs
      ([dir . rest]
       (let (candidate (and (not (string-empty? dir)) (path-expand name dir)))
         (if (and candidate
                  (file-exists? candidate)
                  (eq? (file-type candidate) 'regular))
           candidate
           (loop rest))))
      (else #f))))

(def (bundle-invoke program args (capture? #f))
  (let* ((proc (open-process [path: program arguments: args
                                    stdout-redirection: capture?
                                    stderr-redirection: #f]))
         (output (and capture? (read-line proc #f)))
         (status (process-status proc)))
    (close-port proc)
    (unless (zero? status)
      (error "process exited abnormally" program status))
    (if (eof-object? output) "" output)))

(def (bundle-file-digests files)
  (def (cmd)
    (cond
     ((bundle-find-executable "sha256sum") => (lambda (c) [c "--"]))
     ((bundle-find-executable "shasum") => (lambda (c) [c "-a" "256" "--"]))
     (else (error "neither sha256sum nor shasum found in PATH"))))
  (def (batch group)
    (let* ((c (cmd))
           (out (bundle-invoke (car c) (append (cdr c) group) #t))
           (lines (filter (lambda (l) (not (string-empty? l)))
                          (string-split out #\newline))))
      (map (lambda (line)
             (let* ((w (car (filter (lambda (x) (not (string-empty? x)))
                                    (string-split line #\space))))
                    (d (if (string-prefix? "\\" w)
                         (substring w 1 (string-length w))
                         w)))
               d))
           lines)))
  (let lp ((rest files) (acc []))
    (if (null? rest)
      (reverse acc)
      (let-values (((group tail) (split-at rest (min (length rest) 32))))
        (lp tail (append (reverse (batch group)) acc))))))

(def (bundle-dedupe-flags flags)
  (let loop ((rest flags) (seen (make-hash-table)) (acc []))
    (match rest
      ([flag . tail]
       (if (and (> (string-length flag) 2)
                (or (string-prefix? "-L" flag) (string-prefix? "-l" flag))
                (hash-get seen flag))
         (loop tail seen acc)
         (begin
           (hash-put! seen flag #t)
           (loop tail seen (cons flag acc)))))
      (else (reverse acc)))))

;; Link staged dynamic objects and pure manifest loaders under <libdir> into
;; <libdir>/libgerbil-bundle.o1 whenever at least one bundleable module exists.
(def (build-directory-bundle! libdir-in (shutdown-gsc-pool? #t) (bundle-cas-hook #f) (force? #f))
  (let* ((libdir (path-expand "" (path-normalize (path-expand libdir-in))))
         (stage-dir (path-expand ".bundle-obj" libdir)))
    (let ((entries [])
          (ld-opts []))
      (def (walk path)
        (when (file-exists? path)
          (let (base (path-strip-directory path))
            (unless (or (string-prefix? "." base)
                        (string-suffix? ".dSYM" base)
                        (equal? base "static"))
              (cond
               ((eq? (file-type path) 'directory)
                (for-each (lambda (n) (walk (path-expand n path)))
                          (list-sort string<? (directory-files path))))
               ((string-suffix? ".scm" base)
                (let* ((norm (path-normalize path))
                       (rel-scm (substring norm (string-length libdir) (string-length norm)))
                       (rel (path-strip-extension rel-scm))
                       (disk-o (latest-compiled-object (path-strip-extension norm)))
                       (stage-c (path-expand (string-append rel ".c") stage-dir))
                       (stage-o (path-expand (string-append rel ".o") stage-dir))
                       (ldd-file (path-expand (string-append rel ".ldd") stage-dir))
                       (pure-deps (and (not disk-o) (extract-pure-loader-deps norm))))
                  (cond
                   (pure-deps
                    (set! entries (cons (vector rel #f pure-deps) entries)))
                   ((and (file-exists? stage-c) (file-exists? stage-o))
                    (set! entries (cons (vector rel disk-o #f) entries))
                    (when (file-exists? ldd-file)
                      (let (flags (call-with-input-file ldd-file read))
                        (when (list? flags)
                          (set! ld-opts (append (reverse flags) ld-opts))))))))))))))
      (walk libdir)
      (let* ((entries (reverse entries))
             (compiled-entries (filter (lambda (e) (not (vector-ref e 2))) entries))
             (pure-entries (filter (lambda (e) (vector-ref e 2)) entries)))
        (when (or (pair? compiled-entries) (pair? pure-entries))
          (create-directory* stage-dir)
          (let* ((pkg-tag (number->string (equal?-hash libdir) 16))
                 (mod-prefix (string-append "gerbil-pkg:" pkg-tag ":"))
                 (manifest-ref (string-append "gerbil-pkg:" pkg-tag ":manifest"))
                 (bundle-name "libgerbil-bundle.o1")
                 (gsc (or (getenv "GERBIL_GSC" #f) default-gambit-gsc))
                 (gcc (or (getenv "GERBIL_GCC" #f)
                          (getenv "CC" #f)
                          (cond-expand (visualc "cl") (else "gcc"))))
                 (gambit-libdir (path-expand "lib" (gerbil-home)))
                 (gambit-sharp (path-expand "_gambit#.scm" gambit-libdir))
                 (include-sharp (string-append "(include " (object->string gambit-sharp) ")"))
                 (gsc-gx-macros
                  (if (gerbil-runtime-smp?)
                    ["-e" "(define-cond-expand-feature|enable-smp|)" "-e" include-sharp]
                    ["-e" include-sharp]))
                 (dyn-cc-opts (cond-expand (visualc "-D___DYNAMIC") (else "-O0 -D___DYNAMIC -fPIC")))
                 (rels (map (lambda (e) (vector-ref e 0)) compiled-entries))
                 (disk-entries (filter (lambda (e) (vector-ref e 1)) compiled-entries))
                 (digest-tbl (make-hash-table))
                 (_ (when (pair? disk-entries)
                      (for-each (lambda (entry digest)
                                  (hash-put! digest-tbl (vector-ref entry 0) digest))
                                disk-entries
                                (bundle-file-digests
                                 (map (lambda (e) (vector-ref e 1)) disk-entries)))))
                 (rows (map (lambda (entry)
                              (let ((rel (vector-ref entry 0))
                                    (pure-deps (vector-ref entry 2)))
                                (if pure-deps
                                  [rel #f pure-deps]
                                  [rel (string->symbol (string-append mod-prefix rel))
                                       (hash-get digest-tbl rel)])))
                            entries))
                 ;; PID-scoped per-link staging filenames prevent concurrent OS processes
                 ;; targeting the same libdir from racing on __bundle_manifest.c / objects.rsp!
                 (pid-tag (number->string (##os-getpid)))
                 (manifest-base (string-append "__bundle_manifest_" pid-tag))
                 (manifest-scm (path-expand (string-append manifest-base ".scm") stage-dir))
                 (manifest-c (path-expand (string-append manifest-base ".c") stage-dir))
                 (manifest-o (path-expand (string-append manifest-base ".o") stage-dir))
                 (link-c (string-append bundle-name "_" pid-tag "_.c"))
                 (link-o (string-append bundle-name "_" pid-tag "_.o"))
                 (rsp-file (path-expand (string-append "objects_" pid-tag ".rsp") stage-dir))
                 (rel-cs (append (map (lambda (r) (string-append r ".c")) rels)
                                 [(string-append manifest-base ".c")]))
                 (rel-os (append (map (lambda (r) (string-append r ".o")) rels)
                                 [(string-append manifest-base ".o") link-o]))
                 (shared? (enable-shared?))
                 (final-ld-opts
                  (bundle-dedupe-flags
                   (if shared?
                     (append (reverse ld-opts) ["-lgambit"])
                     (filter (lambda (f) (not (equal? f "-lgambit")))
                             (reverse ld-opts)))))
                 (tmp-out (path-expand (string-append bundle-name "_" pid-tag ".tmp") stage-dir))
                 (final-out (path-expand bundle-name libdir))
                 (compiled-pairs
                  (and bundle-cas-hook
                       (map (lambda (r)
                              (vector r
                                      (path-expand (string-append r ".c") stage-dir)
                                      (path-expand (string-append r ".o") stage-dir)))
                            rels))))
            ;; Model 73 (`inv_BundleHitZeroNativeLinkAndSingleLease`, `inv_BundleForceBypass`):
            ;; Probe unified package bundle CAS BEFORE running `gsc -link` / `cc` / `ld`.
            (if (and bundle-cas-hook
                     (not force?)
                     ((vector-ref bundle-cas-hook 0)
                      pkg-tag shared? gambit-libdir dyn-cc-opts rows compiled-pairs final-ld-opts final-out))
              (begin
                (with-lock +bundle-cas-stats-mx+
                  (lambda () (set! +bundle-cas-last-hits+ (fx1+ +bundle-cas-last-hits+))))
                (when shutdown-gsc-pool?
                  (gsc-worker-pool-shutdown!)))
              (begin
                (with-lock +bundle-cas-stats-mx+
                  (lambda ()
                    (when bundle-cas-hook
                      (set! +bundle-cas-last-misses+ (fx1+ +bundle-cas-last-misses+)))
                    (set! +bundle-cas-last-native-links+ (fx1+ +bundle-cas-last-native-links+))))
                (call-with-output-file manifest-scm
                  (lambda (port)
                    (write
                     `(let ((entries (make-table test: equal?)))
                        (for-each (lambda (row)
                                    (table-set! entries (car row) (cdr row)))
                                  ',rows)
                        (__register-shared-bundle!
                         (lambda (modpath)
                           (and (table-ref entries modpath #f) #t))
                         (lambda (modpath)
                           (let ((row (table-ref entries modpath #f)))
                             (and row
                                  (if (car row)
                                    (begin (##load-module (car row)) #t)
                                    (begin (for-each load-module (cadr row)) #t)))))
                         (lambda (modpath disk-path)
                           (let ((row (table-ref entries modpath #f)))
                             (and row
                                  (car row)
                                  (cadr row)
                                  (__shared-bundle-file-matches? disk-path (cadr row))
                                  (begin (##load-module (car row)) disk-path))))))
                     port)
                    (newline port)))
                (unwind-protect
                  (begin
                    (gsc-compile-to-c gsc ["-c" "-o" manifest-c
                                           "-module-ref" manifest-ref
                                           "-target" "C"
                                           gsc-gx-macros ...
                                           manifest-scm])
                    (gsc-compile-object gsc manifest-c ["-cc-options" dyn-cc-opts])
                    (parameterize ((current-directory stage-dir))
                      (bundle-invoke gsc ["-link" "-flat"
                                          "-o" link-c
                                          "-linker-name" bundle-name
                                          rel-cs ...])
                      (gsc-compile-object gsc link-c
                                          ["-cc-options" dyn-cc-opts])
                      (call-with-output-file rsp-file
                        (lambda (port)
                          (for-each (lambda (o) (display o port) (newline port)) rel-os)))
                      (bundle-invoke gcc
                                     [(cond-expand (darwin ["-bundle" "-Wl,-S"])
                                                   (linux ["-shared" "-Wl,--strip-debug"])
                                                   (else ["-shared"])) ...
                                      (if shared?
                                        [(string-append (cond-expand (darwin "-Wl,-rpath,") (else "-Wl,-rpath="))
                                                        gambit-libdir)
                                         "-L" gambit-libdir]
                                        (cond-expand (darwin ["-undefined" "dynamic_lookup"]) (else []))) ...
                                      "-o" tmp-out
                                      (string-append "@" rsp-file)
                                      final-ld-opts ...]))
                    (rename-file tmp-out final-out #t)
                    (when bundle-cas-hook
                      ((vector-ref bundle-cas-hook 1)
                       pkg-tag shared? gambit-libdir dyn-cc-opts rows compiled-pairs final-ld-opts final-out)))
                  (begin
                    (for-each (lambda (p)
                                (when (file-exists? p)
                                  (with-catch void (lambda () (delete-file p)))))
                              (list manifest-scm manifest-c manifest-o
                                    (path-expand link-c stage-dir)
                                    (path-expand link-o stage-dir)
                                    rsp-file tmp-out))
                    (when shutdown-gsc-pool?
                      (gsc-worker-pool-shutdown!))))))))))))

;; Dependencies may have been rebuilt since an earlier freshness check, including
;; in this invocation. Always observe the current file and library timestamps.

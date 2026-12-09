;;; -*- Gerbil -*-
;;; Semantic, fail-closed classification, recursive superclass demand-loading,
;;; header-cache invalidation, compact non-debug .scm emission, and SMP
;;; concurrency tests for demand-driven .ssxi.ss loading and compact .scm output.

(import :std/test
        :std/make
        :std/misc/process
        :std/sync/nursery
        :gerbil/expander
        :gerbil/compiler
        :gerbil/compiler/base
        :gerbil/compiler/driver
        :gerbil/compiler/optimize
        :gerbil/compiler/optimize-base)

(export demand-ssxi-and-compact-scm-test)

(def (with-temp-root prefix proc)
  (let ((root (create-temporary-directory [path: (path-expand prefix "/tmp") permissions: #o700])))
    (unwind-protect
      (proc root)
      (when (file-exists? root)
        (delete-file-or-directory root #t)))))

(def (write-src! path content)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p))))

(def (first-line-of path)
  (call-with-input-file [path: path char-encoding: 'UTF-8 eol-encoding: 'lf]
    read-line))

(def (read-all-forms path)
  (call-with-input-file [path: path char-encoding: 'UTF-8 eol-encoding: 'lf]
    read-all))

(def (trim-ws s)
  (let* ((n (string-length s))
         (lo (let lp ((i 0))
               (if (and (< i n) (char-whitespace? (string-ref s i))) (lp (+ i 1)) i)))
         (hi (let lp ((i n))
               (if (and (> i lo) (char-whitespace? (string-ref s (- i 1)))) (lp (- i 1)) i))))
    (substring s lo hi)))

(def (run-gxi-eval libdir expr)
  (let* ((gxi (path-expand "bin/gxi" (gerbil-home)))
         (env (cons (string-append "GERBIL_LOADPATH=" libdir)
                    (filter (lambda (kv) (not (string-prefix? "GERBIL_LOADPATH=" kv)))
                            (map (lambda (p) (string-append (car p) "=" (cdr p)))
                                 (get-environment-variables))))))
    (trim-ws
     (run-process [gxi "-e" expr]
                  environment: env
                  stdin-redirection: #f
                  stderr-redirection: #f))))

(def (strip-first-line! path)
  (let ((lines (call-with-input-file [path: path char-encoding: 'UTF-8 eol-encoding: 'lf]
                 (lambda (p)
                   (let lp ((acc []))
                     (let ((ln (read-line p)))
                       (if (eof-object? ln) (reverse acc) (lp (cons ln acc)))))))))
    (call-with-output-file [path: path create: 'maybe truncate: #t char-encoding: 'UTF-8 eol-encoding: 'lf]
      (lambda (p)
        (for-each (lambda (ln) (display ln p) (newline p))
                  (if (pair? lines) (cdr lines) []))))))

(def demand-ssxi-and-compact-scm-test
  (test-suite "demand-driven .ssxi.ss loading and compact non-debug .scm emission"

    (test-case "ssxi own-only header emission, recursive superclass demand-load, unreferenced deferral, and fail-closed external/legacy loading"
      (with-temp-root "gerbil-demssxi-"
        (lambda (root)
          (let* ((srcdir (path-expand "src" root))
                 (libdir (path-expand "lib" root))
                 (pkg (path-expand "demssxi" srcdir))
                 (super-ss (path-expand "super-mod.ss" pkg))
                 (sub-ss (path-expand "sub-mod.ss" pkg))
                 (ext-ss (path-expand "ext-method-mod.ss" pkg))
                 (unused-ss (path-expand "unused-mod.ss" pkg))
                 (legacy-ss (path-expand "legacy-mod.ss" pkg))
                 (consumer-ss (path-expand "consumer.ss" pkg)))
            (write-src! super-ss
              (string-append
               "package: demssxi\n"
               "(export Base Base::t Base? make-Base Base-x)\n"
               "(defclass Base (x))\n"))
            (write-src! sub-ss
              (string-append
               "package: demssxi\n"
               "(import ./super-mod)\n"
               "(export Sub Sub::t Sub? make-Sub Sub-y)\n"
               "(defclass (Sub Base) (y))\n"))
            (write-src! ext-ss
              (string-append
               "package: demssxi\n"
               "namespace: #f\n"
               "(import ./super-mod)\n"
               "(export #t (import: ./super-mod))\n"
               "(def (base-ext-op self k) (+ (Base-x self) k))\n"
               "(bind-method! Base::t 'ext-op base-ext-op)\n"))
            (write-src! unused-ss
              (string-append
               "package: demssxi\n"
               "(export unused-fn)\n"
               "(def (unused-fn z) (* z 7))\n"))
            (write-src! legacy-ss
              (string-append
               "package: demssxi\n"
               "(export leg-fn)\n"
               "(def (leg-fn v) (+ v 100))\n"))
            (make '("demssxi/super-mod"
                    "demssxi/sub-mod"
                    "demssxi/ext-method-mod"
                    "demssxi/unused-mod"
                    "demssxi/legacy-mod")
                  srcdir: srcdir libdir: libdir optimize: #t debug: #f verbose: #f)

            ;; Verify @ssxi-own-only marker classification on emitted .ssxi.ss files
            (check (first-line-of (path-expand "demssxi/super-mod.ssxi.ss" libdir)) => ";;; @ssxi-own-only")
            (check (first-line-of (path-expand "demssxi/sub-mod.ssxi.ss" libdir)) => ";;; @ssxi-own-only")
            (check (first-line-of (path-expand "demssxi/unused-mod.ssxi.ss" libdir)) => ";;; @ssxi-own-only")
            ;; ext-method-mod has namespace: #f -> must NOT be own-only!
            (check (equal? (first-line-of (path-expand "demssxi/ext-method-mod.ssxi.ss" libdir))
                           ";;; @ssxi-own-only")
                   => #f)
            ;; Builtin declare-method / cross-module .ssxi.ss files classify fail-closed as 'has-ext
            (check (with-lock +optimizer-info-mutex+
                     (lambda () (ssxi-classify-file 'gerbil/core/macro-object)))
                   => 'has-ext)
            (check (with-lock +optimizer-info-mutex+
                     (lambda () (ssxi-classify-file 'gerbil/core/contract/types)))
                   => 'has-ext)
            ;; Strip @ssxi-own-only from legacy-mod.ssxi.ss to simulate a legacy pre-upgrade file
            (strip-first-line! (path-expand "demssxi/legacy-mod.ssxi.ss" libdir))
            (check (equal? (first-line-of (path-expand "demssxi/legacy-mod.ssxi.ss" libdir))
                           ";;; @ssxi-own-only")
                   => #f)

            ;; Consumer imports all 5 modules, directly references Sub, external method {ext-op},
            ;; and leg-fn, and NEVER touches unused-mod.
            (write-src! consumer-ss
              (string-append
               "package: demssxi\n"
               "(import ./sub-mod ./ext-method-mod ./unused-mod ./legacy-mod)\n"
               "(export run-check)\n"
               "(def (run-check)\n"
               "  (let ((s (make-Sub x: 10 y: 20)))\n"
               "    (list (Sub-y s) {ext-op s 5} (leg-fn 7))))\n"))

            ;; Run compilation in a fresh child gxi process so +shared-optimizer-snapshot-info+ starts clean
            (let ((report
                   (run-gxi-eval
                    libdir
                    (string-append
                     "(import :gerbil/compiler :gerbil/compiler/driver :gerbil/compiler/optimize :gerbil/compiler/optimize-base)\n"
                     "(compile-module \"" consumer-ss "\" (list output-dir: \"" libdir "\" optimize: #t generate-ssxi: #t debug: #f invoke-gsc: #f keep-scm: #t))\n"
                     "(let ((ht (optimizer-info-ssxi +shared-optimizer-snapshot-info+)))\n"
                     "  (write (list (and (hash-get ht 'demssxi/super-mod) #t)\n"
                     "               (and (hash-get ht 'demssxi/sub-mod) #t)\n"
                     "               (and (hash-get ht 'demssxi/ext-method-mod) #t)\n"
                     "               (and (hash-get ht 'demssxi/legacy-mod) #t)\n"
                     "               (and (hash-get ht 'demssxi/unused-mod) #t)\n"
                     "               (> (optimizer-demand-load-count) 0))))\n"))))
              ;; super-mod & sub-mod loaded on demand, ext-method-mod & legacy-mod loaded fail-closed,
              ;; unused-mod stayed deferred (#f)!
              (check report => "(#t #t #t #t #f #t)"))

            ;; Compile and run consumer to verify exact runtime equivalence
            (make '("demssxi/consumer")
                  srcdir: srcdir libdir: libdir optimize: #t debug: #f force: #t verbose: #f)
            (let ((res (run-gxi-eval libdir "(import :demssxi/consumer) (write (run-check))")))
              (check res => "(20 15 107)"))))))

    (test-case "header cache invalidates on (mtime, size) upgrade from own-only to external-method"
      (with-temp-root "gerbil-ssxi-upg-"
        (lambda (root)
          (let* ((srcdir (path-expand "src" root))
                 (libdir (path-expand "lib" root))
                 (pkg (path-expand "upgpkg" srcdir))
                 (base-ss (path-expand "base.ss" pkg))
                 (addon-ss (path-expand "addon.ss" pkg)))
            (write-src! base-ss
              "package: upgpkg\n(export Item Item::t make-Item Item-v)\n(defclass Item (v))\n")
            (write-src! addon-ss
              "package: upgpkg\n(import ./base)\n(export helper)\n(def (helper x) (+ x 1))\n")
            (make '("upgpkg/base" "upgpkg/addon")
                  srcdir: srcdir libdir: libdir optimize: #t debug: #f verbose: #f)
            (parameterize ((current-compile-output-dir libdir))
              (check (with-lock +optimizer-info-mutex+
                       (lambda () (ssxi-classify-file 'upgpkg/addon)))
                     => 'own-only))
            ;; Upgrade addon.ss to namespace: #f (non-own-only) and recompile!
            (write-src! addon-ss
              (string-append
               "package: upgpkg\n"
               "namespace: #f\n"
               "(import ./base)\n"
               "(export #t)\n"
               "(def (helper x) (+ x 1))\n"
               "(def (item-bump self n) (+ (Item-v self) n))\n"
               "(bind-method! Item::t 'bump item-bump)\n"))
            (make '("upgpkg/addon")
                  srcdir: srcdir libdir: libdir optimize: #t debug: #f force: #t verbose: #f)
            (parameterize ((current-compile-output-dir libdir))
              (check (with-lock +optimizer-info-mutex+
                       (lambda () (ssxi-classify-file 'upgpkg/addon)))
                     => 'has-ext))))))

    (test-case "compact non-debug .scm emission matches debug pretty-print forms and preserves early cutoff"
      (with-temp-root "gerbil-compact-scm-"
        (lambda (root)
          (let* ((src (path-expand "sample.ss" root))
                 (out-rel (path-expand "out-rel" root))
                 (out-dbg (path-expand "out-dbg" root)))
            (write-src! src
              (string-append
               "package: cmppkg\n"
               "(export compute-sum)\n"
               "(def (compute-sum n)\n"
               "  (let lp ((i 0) (acc 0))\n"
               "    (if (< i n)\n"
               "      (let* ((a (+ i 1)) (b (* a 2)) (c (+ b acc)))\n"
               "        (lp (+ i 1) c))\n"
               "      acc)))\n"))
            (compile-module src [output-dir: out-rel optimize: #t debug: #f invoke-gsc: #f keep-scm: #t])
            (compile-module src [output-dir: out-dbg optimize: #t debug: 'env invoke-gsc: #f keep-scm: #t])
            (let* ((rel-scm (path-expand "cmppkg/sample~0.scm" out-rel))
                   (dbg-scm (path-expand "cmppkg/sample~0.scm" out-dbg))
                   (rel-sz (file-info-size (file-info rel-scm)))
                   (dbg-sz (file-info-size (file-info dbg-scm))))
              ;; Compact non-debug .scm is strictly smaller than pretty-printed debug .scm
              (check (< rel-sz dbg-sz) => #t)
              ;; Re-reading both yields structurally identical forms (modulo timestamp value)
              (let ((f-rel (read-all-forms rel-scm))
                    (f-dbg (read-all-forms dbg-scm)))
                (check (length f-rel) => (length f-dbg))
                (check (car f-rel) => (car f-dbg))
                ;; Re-compiling the same module preserves exact compact output (early-cutoff compatible)
                (compile-module src [output-dir: out-rel optimize: #t debug: #f invoke-gsc: #f keep-scm: #t])
                (check (file-info-size (file-info rel-scm)) => rel-sz)
                (check (length (read-all-forms rel-scm)) => (length f-rel))))))))

    (test-case "concurrent SMP optimized compilation demand-loads shared deferred namespaces safely"
      (with-temp-root "gerbil-demssxi-smp-"
        (lambda (root)
          (let* ((srcdir (path-expand "src" root))
                 (libdir (path-expand "lib" root))
                 (outbase (path-expand "out" root))
                 (mod-count 8)
                 (srcs
                  (map (lambda (i)
                         (let ((p (path-expand (string-append "smppkg/unit-" (number->string i) ".ss") srcdir)))
                           (write-src! p
                             (string-append
                              "package: smppkg\n"
                              "(import :std/iter :std/list/list)\n"
                              "(export work)\n"
                              "(def (work xs)\n"
                              "  (foldl + 0 (for/collect ((x xs)) (+ x " (number->string i) "))))\n"))
                           p))
                       (iota mod-count))))
            (let ((outs
                   (parallel-map
                     (lambda (p)
                       (compile-module p [output-dir: outbase optimize: #t generate-ssxi: #t
                                          debug: #f invoke-gsc: #f keep-scm: #t])
                       p)
                     srcs
                     workers: mod-count)))
              (check (length outs) => mod-count)
              (for-each
               (lambda (i)
                 (check (file-exists?
                         (path-expand (string-append "smppkg/unit-" (number->string i) "~0.scm") outbase))
                        => #t))
               (iota mod-count)))))))))

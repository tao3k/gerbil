;;; -*- Gerbil -*-
;;; Semantic, fail-closed, and SMP concurrency tests for the direct
;;; compiled-.ssi fast loader and lock-free lazy import resolver.

(import :std/test
        :std/make
        :std/misc/process
        :std/sync/nursery
        :gerbil/expander)

(export compiled-ssi-lazy-import-test)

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

(def (run-gxi-eval libdir expr)
  (let* ((gxi (path-expand "bin/gxi" (gerbil-home)))
         (env (cons (string-append "GERBIL_LOADPATH=" libdir)
                    (filter (lambda (kv) (not (string-prefix? "GERBIL_LOADPATH=" kv)))
                            (map (lambda (p) (string-append (car p) "=" (cdr p)))
                                 (get-environment-variables))))))
    (run-process [gxi "-e" expr]
                 environment: env
                 stdout-redirection: #t
                 stderr-redirection: #t)))

(def (setup-fixture! root)
  (let ((srcdir (path-expand "src" root))
        (libdir (path-expand "lib" root)))
    (create-directory* srcdir)
    (create-directory* libdir)
    (write-src! (path-expand "gerbil.pkg" srcdir) "(package: ssilazy)\n")
    ;; Leaf A: defines strong value, secret helper for hygienic macro, and phase-1 helper
    (write-src! (path-expand "leaf-a.ss" srcdir)
      (string-append
       "(export leaf-a-val secret-mul shared-weak-val)\n"
       "(def leaf-a-val 'from-leaf-a)\n"
       "(def (secret-mul x) (* x 2))\n"
       "(def shared-weak-val 'weak-from-a)\n"))
    ;; Leaf B: defines distinct shared-weak-val for later-weak-over-earlier-weak test
    (write-src! (path-expand "leaf-b.ss" srcdir)
      (string-append
       "(export shared-weak-val phase1-tag)\n"
       "(def shared-weak-val 'weak-from-b)\n"
       "(def (phase1-tag x) (list 'p1 x))\n"))
    ;; Mid A: re-exports leaf-a weakly, defines strong-val locally, defines hygienic macro
    ;; referencing private imported `secret-mul` and `phi: +1` helper `phase1-tag`,
    ;; plus nested submodule `Nested`.
    (write-src! (path-expand "mid-a.ss" srcdir)
      (string-append
       "(import \"./leaf-a.ss\" (phi: +1 \"./leaf-b.ss\"))\n"
       "(export (import: \"./leaf-a.ss\")\n"
       "        strong-val\n"
       "        with-secret-double\n"
       "        with-p1-tag\n"
       "        Nested)\n"
       "(def strong-val 'strong-from-mid-a)\n"
       "(defrules with-secret-double ()\n"
       "  ((_ x) (secret-mul x)))\n"
       "(defsyntax (with-p1-tag stx)\n"
       "  (syntax-case stx ()\n"
       "    ((_ v) (with-syntax ((t (datum->syntax #'v (phase1-tag (stx-e #'v)))))\n"
       "             #'(quote t)))))\n"
       "(module Nested\n"
       "  (export nested-fn)\n"
       "  (def (nested-fn x) (+ x 100)))\n"))
    ;; Mid B: re-exports leaf-b weakly (weak shared-weak-val) and leaf-a weakly
    (write-src! (path-expand "mid-b.ss" srcdir)
      (string-append
       "(import \"./leaf-b.ss\")\n"
       "(export (import: \"./leaf-b.ss\") mid-b-only)\n"
       "(def mid-b-only 'from-mid-b)\n"))
    ;; Mid C: weak re-export of strong-val from mid-a
    (write-src! (path-expand "mid-c.ss" srcdir)
      (string-append
       "(import \"./mid-a.ss\")\n"
       "(export (import: \"./mid-a.ss\"))\n"))
    ;; Consumer: tests local shadowing, within-form weak precedence (`mid-a` wins over
    ;; `mid-b` in a single `(import mid-a mid-c mid-b)` form) AND across-form weak
    ;; precedence (separate `(import "./mid-b.ss")` after `(import "./mid-a.ss")` wins),
    ;; strong-over-weak, hygienic macro expansion from compiled .ssi, and nested submodule.
    (write-src! (path-expand "consumer.ss" srcdir)
      (string-append
       "(import \"./mid-a.ss\" \"./mid-c.ss\")\n"
       "(import \"./mid-b.ss\")\n"
       "(import Nested)\n"
       "(export leaf-a-val strong-val consumer-res nested-res p1-res weak-winner)\n"
       "(def leaf-a-val 'shadowed-by-consumer)\n"
       "(def weak-winner shared-weak-val)\n"
       "(def consumer-res (with-secret-double 21))\n"
       "(def nested-res (nested-fn 23))\n"
       "(def p1-res (with-p1-tag ok))\n"))
    ;; Single-form weak precedence: in one `(import mid-a mid-b)` form, `core-expand-import%`
    ;; binds `rbody` in reverse spec order so `mid-a` replaces weak `mid-b`.
    (write-src! (path-expand "single-weak.ss" srcdir)
      (string-append
       "(import \"./mid-a.ss\" \"./mid-b.ss\")\n"
       "(export single-weak-winner)\n"
       "(def single-weak-winner shared-weak-val)\n"))
    ;; Re-export aggregator
    (write-src! (path-expand "agg.ss" srcdir)
      (string-append
       "(import \"./consumer.ss\" \"./single-weak.ss\")\n"
       "(export (import: \"./consumer.ss\") (import: \"./single-weak.ss\"))\n"))
    (make '("leaf-a" "leaf-b" "mid-a" "mid-b" "mid-c" "consumer" "single-weak" "agg")
          srcdir: srcdir
          libdir: libdir
          verbose: #f
          parallelize: 4)
    (values srcdir libdir)))

(def compiled-ssi-lazy-import-test
  (test-suite "direct compiled-.ssi fast loader and lock-free lazy import binding"
    (test-case "fast-path activation, zero eager non-exported import bindings, and exact semantics"
      (with-temp-root "ssi-lazy-test"
        (lambda (root)
          (let-values (((_srcdir libdir) (setup-fixture! root)))
            (let ((out (run-gxi-eval
                        libdir
                        (string-append
                         "(import :ssilazy/agg :gerbil/expander)\n"
                         "(let* ((c-ctx (gx#import-module ':ssilazy/consumer #f #f))\n"
                         "       (sw-ctx (gx#import-module ':ssilazy/single-weak #f #f))\n"
                         "       (ma-ctx (gx#import-module ':ssilazy/mid-a #f #f))\n"
                         "       (c-tab (gx#expander-context-table c-ctx))\n"
                         "       (n-eager-imp 0))\n"
                         "  (hash-for-each (lambda (_ v)\n"
                         "                   (when (gx#import-binding? v)\n"
                         "                     (set! n-eager-imp (+ n-eager-imp 1))))\n"
                         "                 c-tab)\n"
                         "  (let* ((imps (gx#module-context-import c-ctx))\n"
                         "         (iset (find gx#import-set? imps))\n"
                         "         (mat (and iset (gx#import-set-imports iset))))\n"
                         "    (write (list\n"
                         "      leaf-a-val\n"
                         "      strong-val\n"
                         "      weak-winner\n"
                         "      single-weak-winner\n"
                         "      consumer-res\n"
                         "      nested-res\n"
                         "      p1-res\n"
                         "      (> (gx#core-compiled-ssi-fast-load-count) 15)\n"
                         "      (= (gx#core-compiled-ssi-fallback-count) 0)\n"
                         "      (<= n-eager-imp 2)\n"
                         "      (and (hash-get c-tab gx#+lazy-imports-key+) #t)\n"
                         "      (and (hash-get c-tab gx#+export-index-key+) #t)\n"
                         "      (and (pair? mat) (gx#module-import? (car mat)))\n"
                         "      (eq? (gx#binding-id (gx#resolve-identifier 'secret-mul 0 ma-ctx))\n"
                         "           'ssilazy/leaf-a#secret-mul)\n"
                         "      (eq? (gx#binding-id (gx#resolve-identifier 'shared-weak-val 0 sw-ctx))\n"
                         "           'ssilazy/leaf-a#shared-weak-val)\n"
                         "      (eq? (gx#binding-id (gx#resolve-identifier 'shared-weak-val 0 c-ctx))\n"
                         "           'ssilazy/leaf-b#shared-weak-val)))))\n"))))
              (check (call-with-input-string out read)
                     => '(shadowed-by-consumer
                          strong-from-mid-a
                          weak-from-b
                          weak-from-a
                          42
                          123
                          (p1 ok)
                          #t #t #t #t #t #t #t #t #t)))))))

    (test-case "fail-closed fallback on unsupported .ssi form preserves exact bindings"
      (with-temp-root "ssi-fallback-test"
        (lambda (root)
          (let ((libdir (path-expand "lib" root)))
            (create-directory* (path-expand "fbpkg" libdir))
            ;; Write a synthetic .ssi containing `%#define-values` (not in the
            ;; closed fast-loader grammar) to force fail-closed fallback.
            (write-src! (path-expand "fbpkg/custom.ssi" libdir)
              (string-append
               "prelude: :gerbil/core\n"
               "package: fbpkg\n"
               "namespace: fbpkg/custom\n\n"
               "(%#begin (%#export (spec: 0 fb-val fb-val))\n"
               "         (%#define-values (fb-val) (%#quote 999)))\n"))
            (let ((out (run-gxi-eval
                        libdir
                        (string-append
                         "(def fb0 (gx#core-compiled-ssi-fallback-count))\n"
                         "(import :fbpkg/custom)\n"
                         "(def fb1 (gx#core-compiled-ssi-fallback-count))\n"
                         "(write (list fb-val (- fb1 fb0)))\n"))))
              (check (call-with-input-string out read) => '(999 1)))))))

    (test-case "SMP concurrent wait-free resolution, zero post-publish mutation, and invalidation"
      (with-temp-root "ssi-smp-test"
        (lambda (root)
          (let-values (((_srcdir libdir) (setup-fixture! root)))
            (let ((out (run-gxi-eval
                        libdir
                        (string-append
                         "(import :std/sync/nursery :gerbil/expander)\n"
                         "(let* ((c-ctx (gx#import-module ':ssilazy/consumer #f #f))\n"
                         "       (ma-ctx (gx#import-module ':ssilazy/mid-a #f #f))\n"
                         "       (c-len0 (hash-length (gx#expander-context-table c-ctx)))\n"
                         "       (ma-len0 (hash-length (gx#expander-context-table ma-ctx)))\n"
                         "       (ok? #t)\n"
                         "       (mx (make-mutex)))\n"
                         "  (with-nursery\n"
                         "   (lambda (nur)\n"
                         "     (let loop ((t 0))\n"
                         "       (when (< t 8)\n"
                         "         (nursery-spawn nur\n"
                         "           (lambda ()\n"
                         "             (let iter ((i 0))\n"
                         "               (when (< i 200)\n"
                         "                 (let ((b1 (gx#resolve-identifier 'secret-mul 0 ma-ctx))\n"
                         "                       (b2 (gx#resolve-identifier 'shared-weak-val 0 c-ctx))\n"
                         "                       (b3 (gx#resolve-identifier 'leaf-a-val 0 c-ctx))\n"
                         "                       (b4 (gx#resolve-identifier 'phase1-tag 1 ma-ctx)))\n"
                         "                   (unless (and b1 b2 b3 b4\n"
                         "                                (eq? (gx#binding-id b1) 'ssilazy/leaf-a#secret-mul)\n"
                         "                                (eq? (gx#binding-id b2) 'ssilazy/leaf-b#shared-weak-val)\n"
                         "                                (eq? (gx#binding-id b3) 'ssilazy/consumer#leaf-a-val)\n"
                         "                                (eq? (gx#binding-id b4) 'ssilazy/leaf-b#phase1-tag))\n"
                         "                     (with-lock mx (lambda () (set! ok? #f)))))\n"
                         "                 (iter (+ i 1))))))\n"
                         "         (loop (+ t 1))))))\n"
                         "  (let* ((c-len1 (hash-length (gx#expander-context-table c-ctx)))\n"
                         "         (ma-len1 (hash-length (gx#expander-context-table ma-ctx)))\n"
                         "         (c-path (gx#module-context-path c-ctx)))\n"
                         "    (gx#core-invalidate-module! c-path)\n"
                         "    (let* ((cached-after-inv (gx#core-module-cached? c-path))\n"
                         "           (c-ctx2 (gx#import-module ':ssilazy/consumer #f #f)))\n"
                         "      (write (list ok?\n"
                         "                   (= c-len0 c-len1)\n"
                         "                   (= ma-len0 ma-len1)\n"
                         "                   (not cached-after-inv)\n"
                         "                   (not (eq? c-ctx c-ctx2))\n"
                         "                   (eq? (gx#binding-id (gx#resolve-identifier 'leaf-a-val 0 c-ctx2))\n"
                         "                        'ssilazy/consumer#leaf-a-val))))))\n"))))
              (check (call-with-input-string out read) => '(#t #t #t #t #t #t)))))))))

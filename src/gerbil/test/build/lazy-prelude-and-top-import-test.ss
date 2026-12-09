;;; -*- Gerbil -*-
;;; Semantic, precedence, immutability, and SMP concurrency tests for
;;; zero-copy lazy prelude-context, lazy top-context import-set binding,
;;; and deduplicated export-index re-exports.

(import :std/test
        :std/make
        :std/misc/process
        :gerbil/expander)

(export lazy-prelude-and-top-import-test)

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
                  stdout-redirection: #t
                  stderr-redirection: #t))))

(def (setup-fixture! root)
  (let ((srcdir (path-expand "src" root))
        (libdir (path-expand "lib" root)))
    (write-src! (path-expand "gerbil.pkg" srcdir)
      "(package: lazytop)\n")
    (write-src! (path-expand "alpha.ss" srcdir)
      (string-append
       "(export shared only-a m-shared)\n"
       "(def shared 'from-alpha)\n"
       "(def only-a 'a)\n"
       "(defrules m-shared () ((_) 'macro-a))\n"))
    (write-src! (path-expand "beta.ss" srcdir)
      (string-append
       "(export shared only-b m-shared)\n"
       "(def shared 'from-beta)\n"
       "(def only-b 'b)\n"
       "(defrules m-shared () ((_) 'macro-b))\n"))
    (write-src! (path-expand "facade.ss" srcdir)
      (string-append
       "(import ./alpha (except-in ./beta shared m-shared))\n"
       "(export (import: ./alpha) (import: ./beta))\n"))
    (write-src! (path-expand "app.ss" srcdir)
      (string-append
       "(import ./facade)\n"
       "(export main)\n"
       "(def (main . args) (displayln (list only-a only-b (m-shared) (length args))))\n"))
    (make '("alpha" "beta" "facade" (exe: "app"))
          srcdir: srcdir
          libdir: libdir
          bindir: (path-expand "bin" root)
          prefix: "lazytop"
          optimize: #t
          debug: #f
          parallelize: #t)
    (values srcdir libdir (path-expand "bin/app" root))))

(def lazy-prelude-and-top-import-test
  (test-suite "lazy-prelude-and-top-import"
    (test-case "zero-copy lazy prelude-context preserves multi-phi weak bindings and SMP immutability"
      (with-temp-root "lazy-prelude-smp"
        (lambda (root)
          (let ((out
                 (run-gxi-eval
                  root
                  (string-append
                   "(import :std/sync/nursery :gerbil/expander)\n"
                   "(let* ((base-ctx (gx#import-module ':gerbil/base #f #f))\n"
                   "       (pre (gx#make-prelude-context base-ctx))\n"
                   "       (imps (gx#prelude-context-import pre))\n"
                   "       (exps (gx#module-context-export base-ctx))\n"
                   "       (imp-match? (and (= (length imps) (length exps))\n"
                   "                        (andmap (lambda (mi ex)\n"
                   "                                  (and (gx#module-import? mi)\n"
                   "                                       (eq? (gx#module-import-source mi) ex)))\n"
                   "                                imps exps)))\n"
                   "       (core-ctx (gx#import-module ':gerbil/core #f #f))\n"
                   "       (core-reg? (eq? (hash-get gx#__module-registry core-ctx)\n"
                   "                       (gx#current-expander-module-prelude)))\n"
                   "       (tbl-len0 (hash-length (gx#expander-context-table pre)))\n"
                   "       (p1 (gx#core-context-shift pre 1))\n"
                   "       (p2 (gx#core-context-shift pre 2))\n"
                   "       (p1-len0 (hash-length (gx#expander-context-table p1)))\n"
                   "       (p2-len0 (hash-length (gx#expander-context-table p2)))\n"
                   "       (ok? #t)\n"
                   "       (mx (make-mutex)))\n"
                   "  (with-nursery\n"
                   "   (lambda (nur)\n"
                   "     (let lp ((t 0))\n"
                   "       (when (< t 8)\n"
                   "         (nursery-spawn nur\n"
                   "           (lambda ()\n"
                   "             (let iter ((i 0))\n"
                   "               (when (< i 200)\n"
                   "                 (let ((b0 (gx#core-context-resolve pre 'car))\n"
                   "                       (b0m (gx#core-context-resolve pre 'def))\n"
                   "                       (b1 (gx#core-context-resolve p1 'syntax-case))\n"
                   "                       (b2 (gx#core-context-resolve p2 'syntax-case)))\n"
                   "                   (unless (and (gx#import-binding? b0) (gx#import-binding-weak? b0)\n"
                   "                                (gx#import-binding? b0m) (gx#import-binding-weak? b0m)\n"
                   "                                (gx#import-binding? b1) (gx#import-binding-weak? b1)\n"
                   "                                (gx#import-binding? b2) (gx#import-binding-weak? b2))\n"
                   "                     (with-lock mx (lambda () (set! ok? #f)))))\n"
                   "                 (iter (+ i 1))))))\n"
                   "         (lp (+ t 1))))))\n"
                   "  (write (list imp-match? core-reg? (<= tbl-len0 2)\n"
                   "               (= tbl-len0 (hash-length (gx#expander-context-table pre)))\n"
                   "               (= p1-len0 (hash-length (gx#expander-context-table p1)))\n"
                   "               (= p2-len0 (hash-length (gx#expander-context-table p2)))\n"
                   "               ok?))\n"
                   "  (newline))\n"))))
            (check out => "(#t #t #t #t #t #t #t)")))))

    (test-case "lazy top-context import-set precedence, local shadowing, and executable build"
      (with-temp-root "lazy-top-prec"
        (lambda (root)
          (let-values (((_srcdir libdir app-bin) (setup-fixture! root)))
            ;; 1. Verify bare top-context does not eagerly materialize :gerbil/core
            (let ((boot-len
                   (run-gxi-eval
                    libdir
                    "(displayln (<= (hash-length (gx#expander-context-table (gx#current-expander-context))) 4))")))
              (check boot-len => "#t"))
            ;; 2. Verify exact precedence across local defs, successive imports, and multi-spec import
            (let ((out
                   (run-gxi-eval
                    libdir
                    (string-append
                     "(import :lazytop/alpha)\n"
                     "(def r1 (list shared only-a (m-shared)))\n"
                     "(def shared 'local-1)\n"
                     "(def r2 shared)\n"
                     "(import :lazytop/beta)\n"
                     "(def r3 (list shared only-a only-b (m-shared)))\n"
                     "(def shared 'local-2)\n"
                     "(def r4 shared)\n"
                     "(import :lazytop/alpha :lazytop/beta)\n"
                     "(def r5 (list shared (m-shared)))\n"
                     "(write (list r1 r2 r3 r4 r5))\n"
                     "(newline)\n"))))
              (check out => "((from-alpha a macro-a) local-1 (from-beta a b macro-b) local-2 (from-alpha macro-a))"))
            ;; 3. Verify deduplicated re-export facade + executable compilation & execution
            (check (trim-ws (run-process [app-bin "x" "y"] stdout-redirection: #t))
                   => "(a b macro-a 2)")))))))

;;; -*- Gerbil -*-
;;; Domain verification tests for:
;;;   1. Unified Zero-C Pure-Scheme Dev/Check Fast-Build Tier (`--dev` /
;;;      `fast-runtime: #t` / `GERBIL_FAST_RUNTIME=interpreted`), exact AST + S-expr C FFI fail-closed
;;;      compilation, stale native object/bundle cleanup, Dev <-> Native
;;;      mode switching, and cross-tier CAS isolation.
;;;   2. Zero-Allocation Mark-Invariant Datum Pass-Through & Mark-Peeled
;;;      Spine Traversal in `gerbil/expander/stx.ss`, plus Zero-Cons
;;;      Single-Mark Resolution in `gerbil/expander/core.ss`.
;;;   3. 8-thread SMP concurrent stress soak.
;;;
;;; Formal model: `zero_c_dev_tier_and_zero_alloc_stx_expander.qnt`

(import :std/test
        :std/misc/process
        :std/string/path
        :std/make
        (only-in :std/make/build/settings gerbil-gxi)
        :std/make/compiler-graph
        :std/make/cas
        :std/build-script
        :gerbil/compiler
        :gerbil/expander)
(export zero-c-dev-tier-and-zero-alloc-stx-expander-test)

(def (mk-temp-dir prefix)
  (let* ((base (or (getenv "TMPDIR" #f) "/tmp"))
         (dir (path-expand
               (string-append prefix "-"
                              (number->string (##os-getpid)) "-"
                              (number->string (abs (equal?-hash (current-time)))))
               base)))
    (create-directory* dir)
    dir))

(def (write-text-file path content)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p))))

(def (run-gxi-eval loadpath expr)
  (let* ((gxi (gerbil-gxi))
         (proc (open-process
                [path: gxi
                 arguments: ["-e" expr]
                 environment: (cons (string-append "GERBIL_LOADPATH=" loadpath)
                                    (filter (lambda (e)
                                              (not (string-prefix? "GERBIL_LOADPATH=" e)))
                                            (map (lambda (kv) (string-append (car kv) "=" (cdr kv)))
                                                 (get-environment-variables))))
                 stdout-redirection: #t
                 stderr-redirection: #t]))
         (out (read-line proc #f))
         (st (process-status proc)))
    (close-port proc)
    (values st (if (eof-object? out) "" out))))

(def (find-files-with-ext dir ext)
  (let ((acc '()))
    (def (walk d)
      (when (file-exists? d)
        (for-each
          (lambda (name)
            (let ((full (path-expand name d)))
              (cond
               ((eq? (file-type full) 'directory) (walk full))
               ((string-suffix? ext name) (set! acc (cons full acc))))))
          (directory-files d))))
    (walk dir)
    acc))

;; Reference oracle for syntax-e based traversal (matches pre-optimization behavior)
(def (oracle-stx-map f stx)
  (let recur ((rest stx))
    (match (gx#syntax-e rest)
      ([hd . tl] (cons (f hd) (recur tl)))
      ([] '())
      (else (f rest)))))

(def zero-c-dev-tier-and-zero-alloc-stx-expander-test
  (test-suite "Zero-C Pure-Scheme Dev Tier & Zero-Alloc Syntax/Expander Algebra"

    (test-case "1. Fail-closed fast-runtime policy matrix (toolchain, release, balanced, native, -ld-options)"
      ;; Explicit opt-in enables fast-runtime on clean environment
      (check (gxc#gsc-resolve-fast-runtime-flag #t '()) => #t)
      (check (gxc#gsc-resolve-fast-runtime-flag #f '()) => #f)
      (check (gxc#gsc-resolve-fast-runtime-flag #f '("GERBIL_FAST_RUNTIME=interpreted")) => #t)
      (check (gxc#gsc-resolve-fast-runtime-flag #f '("GERBIL_FAST_RUNTIME=1")) => #t)
      ;; Fail-closed overrides MUST force #f even with explicit #t!
      (check (gxc#gsc-resolve-fast-runtime-flag #t '("GERBIL_BUILD_PREFIX=/tmp/tc")) => #f)
      (check (gxc#gsc-resolve-fast-runtime-flag #t '("GERBIL_BUILD_RELEASE=1")) => #f)
      (check (gxc#gsc-resolve-fast-runtime-flag #t '("GERBIL_BUILD_OPTIMIZED=1")) => #f)
      (check (gxc#gsc-resolve-fast-runtime-flag #t '("GERBIL_CC_TIER=release")) => #f)
      (check (gxc#gsc-resolve-fast-runtime-flag #t '("GERBIL_CC_TIER=balanced")) => #f)
      (check (gxc#gsc-resolve-fast-runtime-flag #t '("GERBIL_FAST_RUNTIME=native")) => #f)
      (check (gxc#gsc-resolve-fast-runtime-flag #t '("GERBIL_FAST_RUNTIME=0")) => #f)
      ;; gsc-skip-runtime-native? fails closed on -ld-options and non-C targets
      (check (gxc#gsc-skip-runtime-native? '() '("-cc-options" "-O0") 'C #t) => #t)
      (check (gxc#gsc-skip-runtime-native? '() '("-ld-options" "-lm") 'C #t) => #f)
      (check (gxc#gsc-skip-runtime-native? '() '() 'js #t) => #f)
      ;; Foreign code S-expr detector catches all Gambit C FFI primitives
      (check (gxc#scm-code-has-foreign? '(begin (define x 1) (+ x 2))) => #f)
      (check (gxc#scm-code-has-foreign? '(begin (c-declare "int f(void){return 1;}"))) => #t)
      (check (gxc#scm-code-has-foreign? '(begin (define f (c-lambda () int "f")))) => #t)
      (check (gxc#scm-code-has-foreign? '(begin (define (g x) (##c-code "___RESULT = ___ARG1;" x)))) => #t))

    (test-case "2. Pure-Scheme package builds with ZERO .o1/bundle in Zero-C Dev Tier and runs cleanly"
      (let* ((tmp (mk-temp-dir "gerbil-zeroc-pure"))
             (src (path-expand "src" tmp))
             (lib (path-expand "lib" tmp)))
        (unwind-protect
          (begin
            (write-text-file (path-expand "gerbil.pkg" src) "(package: zcpure)\n")
            (write-text-file (path-expand "a.ss" src)
              "(export add1-a)\n(def (add1-a x) (+ x 1))\n")
            (write-text-file (path-expand "b.ss" src)
              "(import :zcpure/a)\n(export compute-b)\n(def (compute-b x) (* (add1-a x) 10))\n")
            (make '("a" "b") srcdir: src libdir: lib optimize: #f fast-runtime: #t parallelize: #f)
            ;; Verify .ssi, .ssib, ~0.scm exist and ZERO .o1 / libgerbil-bundle.o1 exist!
            (check (file-exists? (path-expand "zcpure/a.ssi" lib)) => #t)
            (check (file-exists? (path-expand "zcpure/a.ssib" lib)) => #t)
            (check (file-exists? (path-expand "zcpure/a~0.scm" lib)) => #t)
            (check (file-exists? (path-expand "zcpure/b~0.scm" lib)) => #t)
            (check (file-exists? (path-expand "libgerbil-bundle.o1" lib)) => #f)
            (check (null? (find-files-with-ext lib ".o1")) => #t)
            (check (null? (find-files-with-ext lib ".o")) => #t)
            ;; Verify fresh gxi loads and executes Zero-C ~0.scm cleanly!
            (let-values (((st out) (run-gxi-eval lib "(import :zcpure/b) (display (compute-b 4))")))
              (check st => 0)
              (check out => "50"))
            ;; Second Zero-C build is a clean fastpath NO-OP!
            (make '("a" "b") srcdir: src libdir: lib optimize: #f fast-runtime: #t parallelize: #f)
            (check (file-exists? (path-expand "libgerbil-bundle.o1" lib)) => #f)
            ;; Switching Dev -> Native MUST detect missing .o and compile natively!
            (make '("a" "b") srcdir: src libdir: lib optimize: #f fast-runtime: #f parallelize: #f)
            (check (file-exists? (path-expand "libgerbil-bundle.o1" lib)) => #t)
            (let-values (((st out) (run-gxi-eval lib "(import :zcpure/b) (display (compute-b 4))")))
              (check st => 0)
              (check out => "50"))
            ;; Switching Native -> Dev + editing source MUST unlink stale native objects & bundle
            ;; and load the freshly edited Zero-C ~0.scm (never stale native code!).
            (thread-sleep! 1.1)
            (write-text-file (path-expand "a.ss" src)
              "(export add1-a)\n(def (add1-a x) (+ x 2))\n")
            (write-text-file (path-expand "b.ss" src)
              "(import :zcpure/a)\n(export compute-b)\n(def (compute-b x) (* (add1-a x) 10))\n")
            (make '("a" "b") srcdir: src libdir: lib optimize: #f fast-runtime: #t parallelize: #f)
            (check (file-exists? (path-expand "libgerbil-bundle.o1" lib)) => #f)
            (let-values (((st out) (run-gxi-eval lib "(import :zcpure/b) (display (compute-b 4))")))
              (check st => 0)
              (check out => "60")))
          (with-catch void (lambda () (delete-file-or-directory tmp #t))))))

    (test-case "3. Mixed Pure-Scheme + FFI (begin-foreign) package: FFI compiles natively while pure skips C"
      (let* ((tmp (mk-temp-dir "gerbil-zeroc-mixed"))
             (src (path-expand "src" tmp))
             (lib (path-expand "lib" tmp)))
        (unwind-protect
          (begin
            (write-text-file (path-expand "gerbil.pkg" src) "(package: zcmix)\n")
            (write-text-file (path-expand "nat.ss" src)
              "(extern c-add)\n(export c-add)\n(begin-foreign\n  (namespace (\"zcmix/nat#\" c-add))\n  (c-declare \"static int zc_add(int a, int b) { return a + b; }\")\n  (define c-add (c-lambda (int int) int \"zc_add\")))\n")
            (write-text-file (path-expand "pure.ss" src)
              "(import :zcmix/nat)\n(export pure-calc)\n(def (pure-calc x) (* (c-add x 7) 3))\n")
            (make '("nat" "pure") srcdir: src libdir: lib optimize: #f fast-runtime: #t parallelize: #f)
            ;; FFI module MUST have staged native object & bundle, while pure module MUST NOT!
            (check (file-exists? (path-expand ".bundle-obj/zcmix/nat~0.o" lib)) => #t)
            (check (file-exists? (path-expand ".bundle-obj/zcmix/pure~0.o" lib)) => #f)
            (check (file-exists? (path-expand "zcmix/pure~0.scm" lib)) => #t)
            (check (file-exists? (path-expand "libgerbil-bundle.o1" lib)) => #t)
            ;; Fresh gxi loads native FFI + Zero-C pure module seamlessly!
            (let-values (((st out) (run-gxi-eval lib "(import :zcmix/pure) (display (pure-calc 5))")))
              (check st => 0)
              (check out => "36")))
          (with-catch void (lambda () (delete-file-or-directory tmp #t))))))

    (test-case "4. CompilerGraph cross-tier CAS isolation (fast-runtime: #t vs #f)"
      (let* ((tmp (mk-temp-dir "gerbil-zeroc-cg"))
             (src (path-expand "src" tmp))
             (lib-dev (path-expand "lib-dev" tmp))
             (lib-nat (path-expand "lib-nat" tmp))
             (cas-dir (path-expand "cas" tmp)))
        (unwind-protect
          (begin
            (write-text-file (path-expand "gerbil.pkg" src) "(package: zccg)\n")
            (write-text-file (path-expand "m.ss" src) "(export val-m)\n(def val-m 42)\n")
            (let* ((cas (open-cas-store cas-dir))
                   (cg-dev (make-compiler-graph srcdir: src libdir: lib-dev specs: '("m")
                                                optimize: #f fast-runtime: #t cas: cas))
                   (cg-nat (make-compiler-graph srcdir: src libdir: lib-nat specs: '("m")
                                                optimize: #f fast-runtime: #f cas: cas)))
              (compiler-graph-build! cg-dev)
              (check (null? (find-files-with-ext lib-dev ".o1")) => #t)
              (check (file-exists? (path-expand "zccg/m~0.scm" lib-dev)) => #t)
              ;; Native CompilerGraph sharing the SAME CAS MUST NOT get a Zero-C CAS hit!
              (compiler-graph-build! cg-nat)
              (check (pair? (find-files-with-ext lib-nat ".o1")) => #t)))
          (with-catch void (lambda () (delete-file-or-directory tmp #t))))))

    (test-case "5. Zero-alloc mark-invariant datum pass-through & mark-peeled spine oracle equivalence"
      (let* ((m1 (gx#make-expander-mark #f #f #f #f))
             (m2 (gx#make-expander-mark #f #f #f #f))
             (ast-num (make-AST 123 '(loc 1)))
             (ast-nil (make-AST '() '(loc 2)))
             (sq (gx#make-syntax-quote '(sealed x) '(loc 3) #f '()))
             (sym 'alpha))
        ;; Self-quoting datums and '() skip syntax-wrap allocation (eq? unchanged!)
        (for-each
          (lambda (d)
            (check (eq? (gx#stx-apply-mark d m1) d) => #t)
            (check (eq? (gx#stx-wrap-outer d (list m1 m2)) d) => #t))
          (list '() #f #t 0 42 #\a "hello" foo: (u8vector 1 2)))
        ;; AST wrapping mark-invariant datum skips syntax-wrap AND preserves source!
        (check (eq? (gx#stx-apply-mark ast-num m1) ast-num) => #t)
        (check (eq? (gx#stx-wrap-outer ast-num (list m1 m2)) ast-num) => #t)
        (check (gx#stx-source (gx#stx-apply-mark ast-num m1)) => '(loc 1))
        (check (eq? (gx#stx-apply-mark ast-nil m1) ast-nil) => #t)
        ;; Symbols MUST still be wrapped!
        (let ((wsym (gx#stx-apply-mark sym m1)))
          (check (gx#syntax-wrap? wsym) => #t)
          (check (gx#&identifier-wrap-marks (gx#stx-unwrap wsym)) => (list m1)))
        ;; Mark-peeled spine traversal matches oracle on proper, nested, dotted, and sealed lists!
        (let* ((proper-w (gx#stx-apply-mark (gx#stx-apply-mark (list 'a 1 'b "s" 'c) m1) m2))
               (dotted-w (gx#stx-apply-mark (cons 'a (cons 'b 'tail)) m1))
               (sealed-w (gx#stx-apply-mark (cons 'a (cons 'b sq)) m1))
               (plist-w  (gx#stx-apply-mark (list k1: 'v1 k2: 'v2) m1))
               (norm (lambda (x)
                       (if (gx#identifier? x)
                         (cons (gx#stx-e x) (gx#stx-identifier-marks x))
                         (gx#syntax->datum x)))))
          ;; stx-car / stx-cdr match syntax-e car/cdr
          (check (norm (gx#stx-car proper-w)) => (norm (car (gx#syntax-e proper-w))))
          (check (gx#syntax->datum (gx#stx-cdr proper-w)) => '(1 b "s" c))
          ;; stx-map / syntax->list match oracle element-for-element including marks!
          (check (gx#stx-map norm proper-w) => (oracle-stx-map norm proper-w))
          (check (gx#stx-map norm dotted-w) => (oracle-stx-map norm dotted-w))
          (check (gx#stx-map norm sealed-w) => (oracle-stx-map norm sealed-w))
          ;; Sealed syntax-quote tail MUST remain sealed (0 extra marks)!
          (let ((last-tail (gx#stx-list-tail sealed-w 2)))
            (check (gx#sealed-syntax? last-tail) => #t)
            (check (eq? last-tail sq) => #t))
          ;; stx-foldl / stx-foldr / stx-andmap / stx-ormap / stx-last / stx-getq / stx-plist-assq
          (check (reverse (gx#stx-foldl (lambda (x acc) (cons (norm x) acc)) '() proper-w))
                 => (oracle-stx-map norm proper-w))
          (check (gx#stx-foldr (lambda (x acc) (cons (norm x) acc)) '() proper-w)
                 => (oracle-stx-map norm proper-w))
          (check (gx#stx-andmap (lambda (x) (not (eq? (gx#stx-e x) 'nope))) proper-w) => #t)
          (check (gx#stx-ormap (lambda (x) (and (eq? (gx#stx-e x) 'b) (norm x))) proper-w)
                 => (cons 'b (list m2 m1)))
          (check (norm (gx#stx-last proper-w)) => (cons 'c (list m2 m1)))
          (check (norm (gx#stx-getq k2: plist-w)) => (cons 'v2 (list m1)))
          (let ((pa (gx#stx-plist-assq k1: plist-w)))
            (check (gx#stx-e (car pa)) => k1:)
            (check (norm (cdr pa)) => (cons 'v1 (list m1)))))))

    (test-case "6. 8-thread SMP concurrent stress soak on syntax algebra & fast-runtime checks"
      (let* ((m1 (gx#make-expander-mark #f #f #f #f))
             (m2 (gx#make-expander-mark #f #f #f #f))
             (w  (gx#stx-apply-mark (gx#stx-apply-mark '(x 1 y 2 z 3) m1) m2))
             (threads
              (map (lambda (tid)
                     (spawn
                      (lambda ()
                        (let lp ((i 0))
                          (when (fx< i 300)
                            (let ((xs (gx#stx-map gx#stx-e w))
                                  (hd (gx#stx-e (gx#stx-car w)))
                                  (tl (gx#stx-cdr w)))
                              (unless (and (equal? xs '(x 1 y 2 z 3))
                                           (eq? hd 'x)
                                           (eq? (gx#stx-e (gx#stx-car tl)) 1)
                                           (eq? (gx#stx-apply-mark '() m1) '())
                                           (gxc#gsc-resolve-fast-runtime-flag #t '())
                                           (not (gxc#gsc-resolve-fast-runtime-flag #t '("GERBIL_BUILD_PREFIX=/x"))))
                                (error "SMP soak invariant violation" tid i)))
                            (lp (fx1+ i))))
                        'ok)))
                   '(0 1 2 3 4 5 6 7))))
        (for-each (lambda (th) (check (thread-join! th) => 'ok)) threads)))))

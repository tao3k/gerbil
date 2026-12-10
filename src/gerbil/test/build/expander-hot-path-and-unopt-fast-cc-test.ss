;;; -*- Gerbil -*-
;;; Domain tests for thread-private wait-free `current-expander-lazy-cache`,
;;; allocation-free `stx-pair-car` + single-lookup fused `core-expand-head/bind`,
;;; and automatic `-O0` C routing for unoptimized (`optimize: #f`) builds.
(import :std/test
        :std/make
        :std/sync/barrier
        :gerbil/expander
        :gerbil/runtime/syntax
        :gerbil/compiler/base
        :gerbil/compiler/driver)
(export expander-hot-path-and-unopt-fast-cc-test)

(def (mk-temp-dir prefix)
  (create-temporary-directory
   [path: (path-expand prefix (or (getenv "TMPDIR" #f) "/tmp"))
    permissions: #o700]))

(def (rm-rf! path)
  (when (and path (file-exists? path))
    (with-catch void (lambda () (delete-file-or-directory path #t)))))

(def expander-hot-path-and-unopt-fast-cc-test
  (test-suite "expander hot-path lazy-cache, fused head expansion, and unoptimized fast -O0 CC"

    (test-case "thread-private current-expander-lazy-cache nesting, unwind, child isolation, and 12-thread SMP soak"
      (let ((c1 (gx#make-expander-lazy-cache))
            (c2 (gx#make-expander-lazy-cache))
            (outer (gx#current-expander-lazy-cache)))
        ;; Nested parameterize save/restore on current thread
        (parameterize ((gx#current-expander-lazy-cache c1))
          (check (eq? (gx#current-expander-lazy-cache) c1) => #t)
          (parameterize ((gx#current-expander-lazy-cache c2))
            (check (eq? (gx#current-expander-lazy-cache) c2) => #t))
          (check (eq? (gx#current-expander-lazy-cache) c1) => #t)
          ;; Exception unwind restores previous binding cleanly
          (with-catch
           (lambda (e) (check (eq? e 'sentinel-unwind) => #t))
           (lambda ()
             (parameterize ((gx#current-expander-lazy-cache c2))
               (check (eq? (gx#current-expander-lazy-cache) c2) => #t)
               (raise 'sentinel-unwind))))
          (check (eq? (gx#current-expander-lazy-cache) c1) => #t)
          ;; Spawned child thread MUST NOT inherit parent's mutable lazy-cache
          (let ((child-obs
                 (thread-join!
                  (spawn (lambda () (gx#current-expander-lazy-cache))))))
            (check child-obs => #f)))
        (check (eq? (gx#current-expander-lazy-cache) outer) => #t))

      ;; 12-thread SMP soak across L1 + 16-shard tables with nested parameterize & exception unwind
      (let* ((n 12)
             (bar (make-barrier (fx1+ n)))
             (base-top (gx#import-module ':gerbil/core))
             (ws (map
                  (lambda (tid)
                    (spawn
                     (lambda ()
                       (barrier-post! bar)
                       (barrier-wait! bar)
                       (let ((ok? #t))
                         (let lp ((i 0))
                           (when (and ok? (fx< i 80))
                             (let ((a (gx#make-expander-lazy-cache))
                                   (b (gx#make-expander-lazy-cache))
                                   (ctx (gx#make-local-context base-top)))
                               (unless (eq? (gx#current-expander-lazy-cache) #f)
                                 (set! ok? #f))
                               (parameterize ((gx#current-expander-lazy-cache a)
                                              (gx#current-expander-context ctx)
                                              (gx#current-expander-phi 0))
                                 (unless (eq? (gx#current-expander-lazy-cache) a)
                                   (set! ok? #f))
                                 (unless (gx#resolve-identifier 'let)
                                   (set! ok? #f))
                                 (with-catch
                                  (lambda (_) (void))
                                  (lambda ()
                                    (parameterize ((gx#current-expander-lazy-cache b))
                                      (unless (eq? (gx#current-expander-lazy-cache) b)
                                        (set! ok? #f))
                                      (when (fxzero? (fxand (fx+ tid i) 3))
                                        (raise 'abort-inner)))))
                                 (unless (eq? (gx#current-expander-lazy-cache) a)
                                   (set! ok? #f)))
                               (unless (eq? (gx#current-expander-lazy-cache) #f)
                                 (set! ok? #f)))
                             (lp (fx1+ i))))
                         ok?))))
                  (iota n))))
        (barrier-post! bar)
        (barrier-wait! bar)
        (for-each (lambda (th) (check (thread-join! th) => #t)) ws)))

    (test-case "stx-pair-car sentinel disambiguation, syntax-quote sealing, and fused head/expression expansion"
      (let* ((mark (gx#make-expander-mark #f (gx#make-top-context) 0 #f))
             (false-pair '(#f 1 2))
             (false-ast (make-AST false-pair #f))
             (false-wrap (gx#stx-apply-mark false-pair mark))
             (sq-head (gx#make-syntax-quote '%#ref #f (gx#make-top-context) []))
             (sq-pair (gx#make-syntax-quote (list sq-head 'x) #f (gx#make-top-context) []))
             (wrapped-sq (gx#stx-apply-mark sq-pair mark))
             (plain-wrap (gx#stx-apply-mark '(foo bar) mark)))
        ;; (#f 1 2) MUST return #f, NOT +stx-not-pair+
        (let ((r1 (gx#stx-pair-car false-pair))
              (r2 (gx#stx-pair-car false-ast))
              (r3 (gx#stx-pair-car false-wrap)))
          (check (not (eq? r1 gx#+stx-not-pair+)) => #t)
          (check (gx#stx-e r1) => #f)
          (check (not (eq? r2 gx#+stx-not-pair+)) => #t)
          (check (gx#stx-e r2) => #f)
          (check (not (eq? r3 gx#+stx-not-pair+)) => #t)
          (check (gx#stx-e r3) => #f))
        ;; Non-pairs return +stx-not-pair+
        (check (eq? (gx#stx-pair-car 42) gx#+stx-not-pair+) => #t)
        (check (eq? (gx#stx-pair-car #f) gx#+stx-not-pair+) => #t)
        (check (eq? (gx#stx-pair-car 'foo) gx#+stx-not-pair+) => #t)
        (check (eq? (gx#stx-pair-car (gx#stx-apply-mark 'foo mark)) gx#+stx-not-pair+) => #t)
        ;; syntax-wrap around syntax-quote preserves sealing (car stays eq? to sq-head)
        (check (eq? (gx#stx-pair-car wrapped-sq) sq-head) => #t)
        ;; syntax-wrap around plain pair propagates mark onto car
        (let ((wcar (gx#stx-pair-car plain-wrap)))
          (check (gx#syntax-wrap? wcar) => #t)
          (check (gx#stx-e wcar) => 'foo))
        ;; Fused head expansion & expression expansion semantics
        (let ((top (gx#make-top-context)))
          (parameterize ((gx#current-expander-context top)
                         (gx#current-expander-phi 0)
                         (gx#current-expander-marks []))
            ;; (#f 1 2) classified as pair?=#t with bind=#f
            (let-values (((hd bind pair?) (gx#core-expand-head/bind false-pair)))
              (check pair? => #t)
              (check bind => #f)
              (check (eq? hd false-pair) => #t))
            ;; Bare core-expander identifier MUST still raise syntax-error (not silently stop)
            (check-exception (gx#core-expand-expression '%#quote) syntax-error?))
          ;; Normal expressions and blocks expand cleanly and evaluate identically
          (let ((val (eval '(let ((a 10) (b 20))
                              (begin
                                (def (add1 x) (+ x 1))
                                (add1 (+ a b)))))))
            (check val => 31)))))

    (test-case "gsc-apply-unopt-cc-options preserves explicit -O* and production optimize: #t while auto-routing optimize: #f"
      (cond-expand
        (visualc (void))
        (else
         ;; optimize: #f with no explicit -O* prepends -O0
         (parameterize ((gxc#current-compile-optimize #f)
                        (gxc#current-compile-debug #f)
                        (gxc#current-compile-gsc-options '("-cc-options" "-D___SINGLE_HOST_LIMIT=512")))
           (let* ((opts (gxc#gsc-cc-options #f))
                  (flat (gxc#flatten-gsc-cc-options opts)))
             (check (gxc#gsc-last-opt-flag flat) => "-O0")
             (check (member "-D___SINGLE_HOST_LIMIT=512" flat) ? true)))
         ;; optimize: #f with explicit -O2 preserves -O2 (never overrides user flag)
         (parameterize ((gxc#current-compile-optimize #f)
                        (gxc#current-compile-debug #f)
                        (gxc#current-compile-gsc-options '("-cc-options" "-O2 -D___SINGLE_HOST_LIMIT=512")))
           (let* ((opts (gxc#gsc-cc-options #f))
                  (flat (gxc#flatten-gsc-cc-options opts)))
             (check (gxc#gsc-last-opt-flag flat) => "-O2")))
         ;; optimize: #t with no explicit -O* does NOT inject -O0
         (parameterize ((gxc#current-compile-optimize #t)
                        (gxc#current-compile-debug #f)
                        (gxc#current-compile-gsc-options '("-cc-options" "-D___SINGLE_HOST_LIMIT=512")))
           (let* ((opts (gxc#gsc-cc-options #f))
                  (flat (gxc#flatten-gsc-cc-options opts)))
             (check (gxc#gsc-last-opt-flag flat) => #f)))
         ;; phi?=#t remains unaffected
         (parameterize ((gxc#current-compile-optimize #f)
                        (gxc#current-compile-debug #f)
                        (gxc#current-compile-gsc-options '("-cc-options" "-O2")))
           (check (gxc#gsc-cc-options #t) => [])))))

    (test-case "live optimize: #f package bundle build without manual -O0 executes cleanly"
      (let* ((tmp (mk-temp-dir "unopt-fastcc-pkg"))
             (src (path-expand "src" tmp))
             (lib (path-expand "lib" tmp))
             (saved-lp (load-path)))
        (unwind-protect
          (begin
            (create-directory* src)
            (create-directory* lib)
            (call-with-output-file (path-expand "gerbil.pkg" src)
              (lambda (p) (display "(package: unoptfast)\n" p)))
            (call-with-output-file (path-expand "macros.ss" src)
              (lambda (p)
                (display
                 "(export with-inc)\n(defrules with-inc () ((_ x) (+ x 1)))\n"
                 p)))
            (call-with-output-file (path-expand "main.ss" src)
              (lambda (p)
                (display
                 "(import \"./macros\")\n(export compute-unopt)\n(def (compute-unopt n) (let ((a (with-inc n))) (* a 3)))\n"
                 p)))
            (make '((gxc: "macros") (gxc: "main"))
                  srcdir: src
                  libdir: lib
                  optimize: #f
                  debug: #f
                  parallelize: 2
                  verbose: #f)
            (check (file-exists? (path-expand "libgerbil-bundle.o1" lib)) => #t)
            (add-load-path! lib)
            (let ((res (eval '(begin (import :unoptfast/main) (compute-unopt 13)))))
              (check res => 42)))
          (begin
            (set-load-path! saved-lp)
            (rm-rf! tmp)))))))

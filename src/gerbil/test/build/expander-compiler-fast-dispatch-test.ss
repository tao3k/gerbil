;;; -*- Gerbil -*-
;;; Verification suite for direct expander dispatch, 2-slot MRU lazy resolution
;;; cache, syntax-quote zero-parameter resolution, thread-local compile-context
;;; stack hygiene, sealed/epoch-guarded pass dispatch, and concurrent SMP compilation.
(import :std/test
        :gerbil/expander
        :gerbil/compiler
        :gerbil/compiler/base
        :gerbil/compiler/method)
(export expander-compiler-fast-dispatch-test)

(defstruct (custom-override-expander user-expander) (tag))

(defmethod {apply-macro-expander custom-override-expander}
  (lambda (self stx)
    (stx-wrap-source ['quote (custom-override-expander-tag self)] (stx-source stx))))

(defcompile-method (apply-test-sealed-pass) (::test-sealed-pass ::identity) ()
  final:
  (%#quote (lambda (self stx)
             (ast-case stx ()
               ((_ v) ['sealed (stx-e #'v)])))))

(defcompile-method (apply-test-other-pass) (::test-other-pass ::identity) ()
  final:
  (%#quote (lambda (self stx)
             (ast-case stx ()
               ((_ v) ['other (stx-e #'v)])))))

(defcompile-method (apply-test-nonfinal-pass) (::test-nonfinal-pass ::identity) ()
  (%#quote (lambda (self stx)
             (ast-case stx ()
               ((_ v) ['nonfinal-v1 (stx-e #'v)])))))

(defcompile-method (apply-test-error-pass) (::test-error-pass ::identity) ()
  final:
  (%#begin (lambda (self stx)
             (ast-case stx ()
               ((_ body) (compile-e self #'body)))))
  (%#quote (lambda (self stx)
             (raise-compile-error "synthetic test compile failure" stx))))

(def (write-module! dir name content)
  (let ((path (path-expand name dir)))
    (create-directory* (path-directory path))
    (call-with-output-file path
      (lambda (p) (display content p)))
    path))

(def (read-scm-forms-ignoring-timestamp path)
  (let ((forms (call-with-input-file path read-all)))
    (map (lambda (f)
           (if (and (pair? f) (eq? (car f) 'begin))
             (cons 'begin
                   (filter (lambda (sub)
                             (not (and (pair? sub)
                                       (eq? (car sub) 'define)
                                       (pair? (cdr sub))
                                       (symbol? (cadr sub))
                                       (string-suffix? "::timestamp" (symbol->string (cadr sub))))))
                           (cdr f)))
             f))
         forms)))

(def expander-compiler-fast-dispatch-test
  (test-suite "expander & compiler fast dispatch and compile-context stack"

    (test-case "core-apply-expander dispatches built-ins directly and falls back for subclasses"
      (let* ((ctx (core-context-root))
             (loc (##vector "dispatch-test.ss" 7))
             (form (make-AST '(foo 1 2) loc))
             (ue (make-user-expander (lambda (stx) (list 'from-user (stx-length stx))) ctx 0))
             (ce (make-core-expander (lambda (stx) (list 'from-core (stx-length stx))) 'ce #f))
             (me (make-macro-expander (lambda (stx) (list 'from-macro (stx-length stx)))))
             (re (make-rename-macro-expander 'renamed-head))
             (sub (make-custom-override-expander
                   (lambda (_stx) (error "base user-expander must not run on overridden subclass"))
                   ctx 0 'from-subclass)))
        (let ((r-ue (core-apply-expander ue form))
              (r-ce (core-apply-expander ce form))
              (r-me (core-apply-expander me form))
              (r-re (core-apply-expander re form))
              (r-sub (core-apply-expander sub form)))
          (check (syntax->datum r-ue) => '(from-user 3))
          (check (stx-source r-ue) => loc)
          (check (syntax->datum r-ce) => '(from-core 3))
          (check (stx-source r-ce) => loc)
          (check (syntax->datum r-me) => '(from-macro 3))
          (check (stx-source r-me) => loc)
          (check (syntax->datum r-re) => '(renamed-head 1 2))
          (check (stx-source r-re) => loc)
          (check (syntax->datum r-sub) => '(quote from-subclass))
          (check (stx-source r-sub) => loc))))

    (test-case "2-slot MRU lazy cache clears both slots coherently across epoch invalidation"
      (let ((tmp (create-temporary-directory [path: "/tmp/gerbil-fastdisp-mru" permissions: #o700])))
        (unwind-protect
          (let* ((srcdir (path-expand "src" tmp))
                 (libdir (path-expand "lib" tmp))
                 (mod-a (write-module! srcdir "mru-a.ss"
                                       "package: fastdisp\n(export #t)\n(def alpha 10)\n"))
                 (mod-b (write-module! srcdir "mru-b.ss"
                                       "package: fastdisp\n(export #t)\n(def beta 20)\n"))
                 (mod-use (write-module! srcdir "mru-use.ss"
                                         "package: fastdisp\n(import :fastdisp/mru-a :fastdisp/mru-b)\n(export #t)\n(def (sum-ab) (+ alpha beta))\n")))
            (create-directory* libdir)
            (let ((saved-lp (load-path)))
              (unwind-protect
                (begin
                  (add-load-path! libdir)
                  (compile-module mod-a [output-dir: libdir optimize: #t debug: #f invoke-gsc: #f])
                  (compile-module mod-b [output-dir: libdir optimize: #t debug: #f invoke-gsc: #f])
                  (compile-module mod-use [output-dir: libdir optimize: #t debug: #f invoke-gsc: #f])
                  (let ((cache (make-expander-lazy-cache)))
                    (check (vector-length cache) => 29)
                    (parameterize ((current-expander-lazy-cache cache))
                      (let* ((ctx-a (import-module ':fastdisp/mru-a #t #t))
                             (ctx-b (import-module ':fastdisp/mru-b #t #t))
                             (ctx-u (import-module ':fastdisp/mru-use #t #t)))
                        ;; Resolve through frozen lazy import tables to populate MRU slots 0 & 1
                        (check (not (not (core-context-get/lazy ctx-u 'alpha))) => #t)
                        (check (not (not (core-context-get/lazy ctx-u 'beta))) => #t)
                        (check (not (core-context-get/lazy ctx-u 'gamma)) => #t)
                        ;; Update mru-a with a new export `gamma`, reload source, recompile, and reload .ssi
                        (write-module! srcdir "mru-a.ss"
                                       "package: fastdisp\n(export #t)\n(def alpha 100)\n(def gamma 300)\n")
                        (import-module mod-a #t #t)
                        (compile-module mod-a [output-dir: libdir optimize: #t debug: #f invoke-gsc: #f])
                        (import-module ':fastdisp/mru-a #t #t)
                        (import-module mod-use #t #t)
                        (compile-module mod-use [output-dir: libdir optimize: #t debug: #f invoke-gsc: #f])
                        (let ((ctx-u2 (import-module ':fastdisp/mru-use #t #t)))
                          ;; Same thread-local cache vector must drop stale MRU entries and see `gamma`
                          (check (not (not (core-context-get/lazy ctx-u2 'gamma))) => #t)
                          (check (not (not (core-context-get/lazy ctx-u2 'beta))) => #t)
                          (check (fx= (vector-ref cache 0) (core-expander-invalidation-epoch)) => #t))))))
                (set-load-path! saved-lp))))
          (delete-file-or-directory tmp #t))))

    (test-case "syntax-quote zero-parameter resolve-identifier matches 3-arg oracle including defalias"
      (let ((tmp (create-temporary-directory [path: "/tmp/gerbil-fastdisp-sq" permissions: #o700])))
        (unwind-protect
          (let* ((srcdir (path-expand "src" tmp))
                 (mod-path (write-module! srcdir "sq-alias.ss"
                                          "package: fastdisp\n(export #t)\n(def target-fn (lambda (x) (+ x 1)))\n(defalias aliased-fn target-fn)\n(def (call-both x) (+ (target-fn x) (aliased-fn x)))\n")))
            (let* ((ctx (import-module mod-path #t #t))
                   (sq-direct (make-syntax-quote 'target-fn #f ctx []))
                   (sq-alias (make-syntax-quote 'aliased-fn #f ctx [])))
              (parameterize ((current-expander-context ctx)
                             (current-expander-phi 0)
                             (current-expander-marks []))
                (let ((b1 (resolve-identifier sq-direct))
                      (b1-ref (resolve-identifier sq-direct 0 ctx))
                      (b2 (resolve-identifier sq-alias))
                      (b2-ref (resolve-identifier sq-alias 0 ctx)))
                  (check (binding-id b1) => (binding-id b1-ref))
                  (check (binding-id b2) => (binding-id b2-ref))
                  (check (binding-id b2) => (binding-id b1))))))
          (delete-file-or-directory tmp #t))))

    (test-case "compile-context stack grows dynamically, reports exact error trace, and unwinds cleanly"
      ;; 1. Dynamic growth beyond initial 64 capacity + LIFO materialization + GC slot clear
      (let ((stk (make-compile-context-stack)))
        (let lp ((i 0))
          (when (< i 150)
            (compile-context-stack-push! stk (list 'loc i))
            (lp (+ i 1))))
        (check (##vector-ref stk 1) => 150)
        (parameterize ((current-compile-context '((root-ctx)))
                       (current-compile-context-stack stk))
          (let ((ctx-list (current-compile-context-list)))
            (check (length ctx-list) => 151)
            (check (car ctx-list) => '(@ (loc 149)))
            (check (car (reverse ctx-list)) => '(root-ctx))))
        (compile-context-stack-restore! stk 10)
        (check (##vector-ref stk 1) => 10)
        ;; Verify cleared slots are nulled to #f for GC hygiene
        (check (##vector-ref (##vector-ref stk 0) 10) => #f)
        (check (##vector-ref (##vector-ref stk 0) 149) => #f))

      ;; 2. Real raise-compile-error inside nested AST nodes captures exact (@ loc) trace and restores stack
      (let* ((stk (make-compile-context-stack))
             (loc-outer (##vector "err-test.ss" 11))
             (loc-inner (##vector "err-test.ss" 22))
             (ast (make-AST
                   (list '%#begin
                         (make-AST (list '%#quote 'boom) loc-inner))
                   loc-outer))
             (caught-ctx #f))
        (parameterize ((current-compile-context '((unit-compile)))
                       (current-compile-context-stack stk))
          (with-catch
            (lambda (exn)
              (set! caught-ctx (@ exn where)))
            (lambda ()
              (apply-test-error-pass ast)))
          ;; Stack must be restored cleanly to 0 after exception unwinds pass entry
          (check (##vector-ref stk 1) => 0)
          (check (##vector-ref (##vector-ref stk 0) 0) => #f))
        ;; Verify error trace observed BOTH inner and outer source locations in LIFO order
        (check (pair? caught-ctx) => #t)
        (check (car caught-ctx) => `(@ ,loc-inner))
        (check (cadr caught-ctx) => `(@ ,loc-outer))
        (check (caddr caught-ctx) => '(unit-compile))))

    (test-case "compile-e handles sealed pass, external reparameterize, and non-final MOP rebind"
      (let ((node (make-AST (list '%#quote 42) (##vector "pass.ss" 1))))
        ;; Sealed fast path
        (check (apply-test-sealed-pass node) => '(sealed 42))
        ;; External parameterize ((current-compile-method other)) inside a sealed pass must fail-closed to other
        (let ((other (::test-other-pass)))
          (force ::test-other-pass-bind-methods!)
          (let ((dtab (force ::test-sealed-pass-bind-methods!))
                (stk (make-compile-context-stack)))
            (parameterize ((current-compile-method other)
                           (current-compile-pass-frame (##vector ::test-sealed-pass::t dtab #t 0 stk))
                           (current-compile-context-stack stk))
              (check (compile-e node) => '(other 42))
              (check (compile-e other node) => '(other 42)))))
        ;; Non-final pass rebind bumps __mop-method-epoch and immediately dispatches new method
        (check (apply-test-nonfinal-pass node) => '(nonfinal-v1 42))
        (bind-method! ::test-nonfinal-pass::t '%#quote
                      (lambda (self stx)
                        (ast-case stx ()
                          ((_ v) ['nonfinal-v2 (stx-e #'v)])))
                      #t)
        (check (apply-test-nonfinal-pass node) => '(nonfinal-v2 42))))

    (test-case "8-thread concurrent SMP expansion and compilation with macros, aliases, and path types"
      (let ((tmp (create-temporary-directory [path: "/tmp/gerbil-fastdisp-smp" permissions: #o700])))
        (unwind-protect
          (let* ((srcdir (path-expand "src" tmp))
                 (mod-src
                  (string-append
                   "package: fastdisp\n"
                   "(export #t)\n"
                   "(defrules inc2 () ((_ x) (+ x 2)))\n"
                   "(def (base-f x) (if (fixnum? x) (if (not (fxzero? x)) (inc2 x) 0) -1))\n"
                   "(defalias alias-f base-f)\n"
                   "(def (compute xs)\n"
                   "  (let lp ((rest xs) (acc 0))\n"
                   "    (if (pair? rest)\n"
                   "      (let ((h (car rest)))\n"
                   "        (lp (cdr rest) (+ acc (if (fixnum? h) (alias-f h) 0))))\n"
                   "      acc)))\n"))
                 (mod-path (write-module! srcdir "smp-mod.ss" mod-src))
                 (ref-dir (path-expand "out-ref" tmp)))
            (create-directory* ref-dir)
            ;; Warm module registry once so reference and all 8 SMP threads compile identically
            (import-module mod-path #t #t)
            (compile-module mod-path [output-dir: ref-dir optimize: #t debug: #f invoke-gsc: #f keep-scm: #t])
            (compile-module mod-path [output-dir: ref-dir optimize: #t debug: #f invoke-gsc: #f keep-scm: #t])
            (let* ((ref-scm (read-scm-forms-ignoring-timestamp (path-expand "fastdisp/smp-mod~0.scm" ref-dir)))
                   (threads
                    (let lp ((i 0) (acc []))
                      (if (= i 8)
                        acc
                        (let ((od (path-expand (string-append "out-" (number->string i)) tmp)))
                          (create-directory* od)
                          (lp (+ i 1)
                              (cons
                               (spawn
                                (lambda ()
                                  (let rlp ((r 0))
                                    (when (< r 4)
                                      (compile-module mod-path
                                        [output-dir: od optimize: #t debug: #f invoke-gsc: #f keep-scm: #t])
                                      (rlp (+ r 1))))
                                  (read-scm-forms-ignoring-timestamp (path-expand "fastdisp/smp-mod~0.scm" od))))
                               acc)))))))
              (for-each
                (lambda (th)
                  (let ((scm (thread-join! th)))
                    (check (equal? scm ref-scm) => #t)))
                threads)))
          (delete-file-or-directory tmp #t))))))

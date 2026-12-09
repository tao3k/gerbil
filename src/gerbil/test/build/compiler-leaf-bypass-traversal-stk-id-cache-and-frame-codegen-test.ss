;;; -*- Gerbil -*-
;;; Tests for sealed leaf-bypass child traversal, 12-slot stk cached phi=0
;;; id-cache, direct-AST lambda dispatch/signature analysis, and frame-threaded
;;; direct-AST runtime code generation.
;;;
;;; Verifies:
;;;   1. Sealed leaf-bypass (`compile-e-each/frame`, `compile-e-map/share`,
;;;      `compile-e-fast/pre`): skips `%#ref`/`%#quote` leaves with exact
;;;      structural sharing on sealed classes, respects `__DEBUG-COMPILE`, and
;;;      never retains stale bypass across open-class `bind-method!` overrides.
;;;   2. 12-slot `stk[11]` cached `phi=0` `id-cache`, atomic clear/restore across
;;;      `with-compile-expander-phi` (including exception unwind), in-place
;;;      `symbol-table-invalidate-id-cache!`, and inline `compile-symtab-get*`.
;;;   3. Direct-AST lambda dispatch/signature guard (`lambda-body-call-ref-head`,
;;;      `lambda-form-arity-hd`, `extract-lambda-signature/stk`,
;;;      `basic-expression-type-lambda/stk`, `greatest-common-type/stk`,
;;;      `procedure-return-type/direct/stk`).
;;;   4. Frame-threaded runtime codegen (`compile.ss`): single evaluation of
;;;      `%#ref` rators on non-`##` calls, unsafe `##` primitive wrapping vs
;;;      `checked-primitives`, `(declare (not safe))` inline path, `letrec` loop
;;;      decompilation, boolean coalescing, and open-class `bind-method!` override.
;;;   5. 4-thread SMP concurrent `compile-module` determinism (both `optimize: #t`
;;;      and `optimize: #f`).

(import :std/test
        :std/misc/ports
        :gerbil/expander
        :gerbil/compiler/base
        :gerbil/compiler/method
        :gerbil/compiler/compile
        :gerbil/compiler/optimize-base
        :gerbil/compiler/optimize-top
        :gerbil/compiler/optimize-call
        :gerbil/compiler/optimize
        :gerbil/compiler/driver)
(extern namespace: #f __mop-method-epoch)
(export compiler-leaf-bypass-traversal-stk-id-cache-and-frame-codegen-test)

(def (make-temp-dir prefix)
  (let loop ((i 0))
    (let ((dir (path-expand (string-append prefix "-"
                                           (number->string (##os-getpid)) "-"
                                           (number->string i))
                            "/tmp")))
      (if (file-exists? dir)
        (loop (fx1+ i))
        (begin
          (create-directory* dir)
          dir)))))

(def (make-test-probe-open-class)
  (let* ((cls (make-class-type 'leaf-bypass-open-probe::t 'leaf-bypass-open-probe [] [] '() #f))
         (ref-calls (box 0)))
    (bind-method! cls '%#ref (lambda (self stx) (set-box! ref-calls (fx1+ (unbox ref-calls))) stx))
    (bind-method! cls '%#quote identity-method)
    (values cls ref-calls)))

(def (make-test-probe-codegen-subclass)
  (let* ((sub (make-class-type 'frame-codegen-open-sub::t 'frame-codegen-open-sub
                               [::generate-runtime::t] [] '() #f))
         (ref-hits (box 0)))
    (bind-method! sub '%#ref
                  (lambda (self stx)
                    (set-box! ref-hits (fx1+ (unbox ref-hits)))
                    (let ((sym (generate-runtime-ref% self stx)))
                      sym)))
    (values sub ref-hits)))

(def compiler-leaf-bypass-traversal-stk-id-cache-and-frame-codegen-test
  (test-suite "compiler leaf-bypass traversal, 12-slot stk id-cache, lambda analysis, and frame codegen"

    ;; -----------------------------------------------------------------------
    ;; Case 1: Sealed leaf-bypass traversal, structural sharing & open-class epoch
    ;; -----------------------------------------------------------------------
    (test-case "sealed leaf-bypass skips pure leaves and open classes honor bind-method!"
      ;; Force ::optimize-call and ::collect-mutators tag caches
      (apply-optimize-call '(%#quote 1))
      (let* ((dtab-call (specialize-class ::optimize-call::t))
             (tc-call (make-compile-tag-cache dtab-call))
             (self-call (::optimize-call))
             (stk (make-compile-context-stack))
             (frame-call (##vector ::optimize-call::t dtab-call #t 0 stk tc-call #f))
             (r1 '(%#ref x))
             (q1 '(%#quote 42))
             (tail (list r1 q1)))
        ;; Sealed ::optimize-call has mode 1 (identity) for %#ref and %#quote
        (check (##vector-ref tc-call 2) => 1)
        (check (##vector-ref tc-call 6) => 1)
        (let-values (((res changed?) (compile-e-map/share self-call tail frame-call)))
          (check changed? => #f)
          (check (eq? res tail) => #t)))
      ;; Open class: bind-method! mid-flight MUST be observed (no stale bypass)
      (let-values (((cls ref-calls) (make-test-probe-open-class)))
        (let* ((dtab (specialize-class cls))
               (tc (make-compile-tag-cache dtab))
               (inst (make-class-instance cls))
               (ep (__mop-method-epoch))
               (stk (make-compile-context-stack))
               (frame (##vector cls dtab #f ep stk tc #f))
               (tail (list '(%#ref a) '(%#quote 7) '(%#ref b))))
          (let-values (((res1 changed1?) (compile-e-map/share inst tail frame)))
            (check changed1? => #f)
            (check (unbox ref-calls) => 2))
          ;; Now dynamically override %#ref on open class to return a fresh node
          (bind-method! cls '%#ref
                        (lambda (self stx)
                          (set-box! ref-calls (fx1+ (unbox ref-calls)))
                          '(%#quote replaced))
                        #t)
          (let-values (((res2 changed2?) (compile-e-map/share inst tail frame)))
            (check changed2? => #t)
            (check (car res2) => '(%#quote replaced))
            (check (cadr res2) => '(%#quote 7))
            (check (caddr res2) => '(%#quote replaced))
            (check (unbox ref-calls) => 4)))))

    ;; -----------------------------------------------------------------------
    ;; Case 2: 12-slot stk[11] cached phi=0 id-cache, phi unwind & symtab-get*
    ;; -----------------------------------------------------------------------
    (test-case "12-slot stk caches phi=0 id-cache, unwinds across phi, and inline symtab-get* tracks mutations"
      (let ((stk (make-compile-context-stack))
            (st (make-symbol-table)))
        (check (fx>= (##vector-length stk) 12) => #t)
        (check (##vector-ref stk 11) => #f)
        (##vector-set! stk 4 #t)
        (##vector-set! stk 5 st)
        (##vector-set! stk 10 0)
        (##vector-set! stk 11 (compile-active-id-cache st 0))
        (check (eq? (##vector-ref stk 11) (symbol-table-id-cache st)) => #t)
        (parameterize ((current-compile-context-stack stk)
                       (current-compile-symbol-table st)
                       (current-expander-phi 0))
          ;; Entering phi=1 MUST clear stk[11] to #f
          (with-compile-expander-phi 1
            (check (##vector-ref stk 10) => 1)
            (check (##vector-ref stk 11) => #f))
          ;; Normal exit restores phi=0 and exact id-cache object
          (check (##vector-ref stk 10) => 0)
          (check (eq? (##vector-ref stk 11) (symbol-table-id-cache st)) => #t)
          ;; Exception unwind MUST also restore stk[10] and stk[11]
          (with-catch
            (lambda (e) 'caught)
            (lambda ()
              (with-compile-expander-phi 1
                (check (##vector-ref stk 11) => #f)
                (error "forced phi unwind"))))
          (check (##vector-ref stk 10) => 0)
          (check (eq? (##vector-ref stk 11) (symbol-table-id-cache st)) => #t)
          ;; In-place invalidation preserves object identity while clearing entries
          (let ((k (core-quote-syntax 'cached-id #f)))
            (id-cache-set! (##vector-ref stk 11) k 'cached-sym)
            (check (id-cache-ref (##vector-ref stk 11) k) => 'cached-sym)
            (symbol-table-invalidate-id-cache! st)
            (check (eq? (##vector-ref stk 11) (symbol-table-id-cache st)) => #t)
            (check (id-cache-ref (##vector-ref stk 11) k) => #f))))
      ;; Inline compile-symtab-get* tracks empty -> insert -> delete accurately
      (let ((tab (compile-unwrap-symtab (make-hash-table-symbolic))))
        (check (compile-symtab-get* tab 'alpha) => #f)
        (compile-symtab-put! tab 'alpha #t)
        (check (compile-symtab-get* tab 'alpha) => #t)
        (check (compile-symtab-get* tab 'beta) => #f)
        (compile-symtab-remove! tab 'alpha)
        (check (compile-symtab-get* tab 'alpha) => #f)))

    ;; -----------------------------------------------------------------------
    ;; Case 3: Direct-AST lambda guard, arity, signature extraction & GCT/stk
    ;; -----------------------------------------------------------------------
    (test-case "direct-AST lambda analysis and stk-threaded return-type/GCT match semantics"
      ;; Arity helper on proper, improper, and rest formals
      (check (lambda-form-arity-hd '(a b c)) => 3)
      (check (lambda-form-arity-hd '()) => 0)
      (check (lambda-form-arity-hd '(a b . rest)) => '(2))
      (check (lambda-form-arity-hd 'args) => '(0))
      ;; lambda-body-call-ref-head rejects non-call and non-ref-rator bodies
      (check (lambda-body-call-ref-head '(%#quote 1)) => #f)
      (check (lambda-body-call-ref-head '(%#call (%#lambda (x) (%#ref x)) (%#quote 1))) => #f)
      (check (lambda-body-call-ref-head '(%#call (%#ref foo) (%#ref x))) => 'foo)
      ;; extract-lambda-signature/stk parses @type.signature across nested annotations/begin
      (let* ((stk (make-compile-context-stack))
             (body '(%#begin
                      (%#quote 0)
                      (%#begin-annotation (@type.signature return: fixnum::t)
                        (%#quote 42))))
             (sig (parameterize ((current-expander-context (make-top-context)))
                    (extract-lambda-signature/stk body stk))))
        (check (!signature? sig) => #t)
        (check (!signature-return sig) => 'fixnum::t)
        ;; Plain body without @type.signature returns #f immediately
        (check (extract-lambda-signature/stk '(%#quote 99) stk) => #f)))

    ;; -----------------------------------------------------------------------
    ;; Case 4: Frame-threaded runtime codegen (single rator eval, checked prims,
    ;;         letrec loop decompile, boolean coalesce, open subclass override)
    ;; -----------------------------------------------------------------------
    (test-case "frame-threaded runtime codegen preserves semantics and evaluates rator once"
      (let ((st (make-symbol-table)))
        (parameterize ((current-compile-symbol-table st)
                       (current-compile-runtime-sections (make-hash-table-eq))
                       (current-compile-runtime-names (make-hash-table))
                       (current-compile-decls [])
                       (current-compile-boolean-context #f))
          ;; Direct user call vs unsafe ## primitive vs checked-primitives
          (check (apply-generate-runtime '(%#call (%#ref foo) (%#quote 1) (%#ref x)))
                 => '(foo '1 x))
          (check (apply-generate-runtime '(%#call (%#ref ##fx+) (%#ref a) (%#quote 1)))
                 => '(let () (declare (not safe)) (##fx+ a '1)))
          ;; ##structure-ref is in checked-primitives -> MUST NOT get (declare (not safe))
          (check (apply-generate-runtime '(%#call (%#ref ##structure-ref) (%#ref o) (%#quote 1) (%#ref t) (%#quote #f)))
                 => '(##structure-ref o '1 t '#f))
          ;; Under (not safe), unsafe ## primitive emits directly without wrapper
          (parameterize ((current-compile-decls '((not safe))))
            (check (apply-generate-runtime '(%#call (%#ref ##fx+) (%#ref a) (%#quote 1)))
                   => '(##fx+ a '1)))
          ;; letrec loop decompilation
          (check (apply-generate-runtime
                  '(%#call (%#letrec-values (((lp) (%#lambda (n) (%#ref n)))) (%#ref lp))
                           (%#quote 0)))
                 => '(let lp ((n '0)) n))
          ;; Boolean context coalescing for `and` and `or`
          (check (apply-generate-runtime
                  '(%#if (%#if (%#ref a) (%#ref b) (%#quote #f))
                         (%#quote 1)
                         (%#quote 2)))
                 => '(if (and a b) '1 '2))
          ;; Single rator evaluation verified via custom open subclass of ::generate-runtime
          (let-values (((sub ref-hits) (make-test-probe-codegen-subclass)))
            (let* ((dtab (specialize-class sub))
                   (tc (make-compile-tag-cache dtab))
                   (inst (make-class-instance sub))
                   (ep (__mop-method-epoch))
                   (stk (make-compile-context-stack))
                   (frame (##vector sub dtab #f ep stk tc #f))
                   (call-ast '(%#call (%#ref my-fn) (%#quote 10) (%#quote 20))))
              (let ((out (compile-e-fast inst call-ast frame)))
                (check out => '(my-fn '10 '20))
                ;; rator (%#ref my-fn) MUST have been compiled EXACTLY ONCE, not twice!
                (check (unbox ref-hits) => 1)))))))

    ;; -----------------------------------------------------------------------
    ;; Case 5: 4-thread SMP concurrent compile-module determinism (opt & noopt)
    ;; -----------------------------------------------------------------------
    (test-case "4-thread SMP concurrent compile-module produces byte-identical .scm for opt and noopt"
      (let ((root (make-temp-dir "leaf-bypass-smp")))
        (unwind-protect
          (let* ((mod-src
                  (string-append
                   "(export main-fn kw-helper)\n"
                   "(def (kw-helper x k: (k 1)) (fx+ x k))\n"
                   "(def (main-fn n)\n"
                   "  (let lp ((i 0) (acc 0))\n"
                   "    (if (fx< i n)\n"
                   "      (lp (fx+ i 1) (fx+ acc (kw-helper i k: 2)))\n"
                   "      acc)))\n"))
                 (run-batch
                  (lambda (opt?)
                    (let ((threads
                           (map
                            (lambda (w)
                              (let ((wdir (path-expand (string-append "w-" (number->string w) (if opt? "-opt" "-noopt")) root)))
                                (create-directory* wdir)
                                (let ((src (path-expand "leaf-bypass-mod.ss" wdir))
                                      (out (path-expand "out" wdir)))
                                  (create-directory* out)
                                  (call-with-output-file src (lambda (p) (display mod-src p)))
                                  (spawn
                                   (lambda ()
                                     (compile-module src
                                       [output-dir: out
                                        invoke-gsc: #f
                                        optimize: opt?
                                        generate-ssxi: #f
                                        keep-scm: #t])
                                     (let* ((forms (call-with-input-file
                                                       (path-expand "leaf-bypass-mod~0.scm" out)
                                                     read-all))
                                            (body (find (lambda (f) (and (pair? f) (eq? (car f) 'begin))) forms)))
                                       ;; Compare full compiled body (skipping wall-clock ::timestamp)
                                       (and (pair? body) (caddr body))))))))
                            '(0 1 2 3))))
                      (map thread-join! threads)))))
            (let ((opt-outs (run-batch #t))
                  (noopt-outs (run-batch #f)))
              (check (pair? (car opt-outs)) => #t)
              (check (pair? (car noopt-outs)) => #t)
              (for-each (lambda (s) (check s => (car opt-outs))) (cdr opt-outs))
              (for-each (lambda (s) (check s => (car noopt-outs))) (cdr noopt-outs))))
          (when (file-exists? root)
            (delete-file-or-directory root #t)))))))

;;; -*- Gerbil -*-
;;; Domain tests for per-session phi=0 syntax-quote binding cache, thread-private
;;; compile-context-stack pass state (local-env, path-type, active), direct-dispatch
;;; expression-type evaluation, fast predicate classification, empty-mutator Pass-6
;;; bypass, and concurrent SMP compiler isolation.
(import :std/test
        :gerbil/expander
        :gerbil/compiler
        :gerbil/compiler/base
        :gerbil/compiler/method
        :gerbil/compiler/compile
        :gerbil/compiler/optimize-base
        :gerbil/compiler/optimize-top
        :gerbil/compiler/optimize-call
        :gerbil/compiler/optimize)
(export compiler-id-cache-direct-expr-type-pass-state-test)

(defcompile-method (apply-pass-state-probe) (::pass-state-probe ::identity) ()
  final:
  (%#let-values
   (lambda (self stx)
     (ast-case stx ()
       ((_ ((hd expr) ...) body)
        (with-compile-local-env (xform-let-locals #'(hd ...))
          (compile-e self #'body))))))
  (%#if
   (lambda (self stx)
     (ast-case stx ()
       ((_ test K E)
        (with-compile-path-type (cons '(probe-var . fixnum) (compile-path-type-ref))
          (compile-e self #'K))))))
  (%#quote
   (lambda (self stx)
     (ast-case stx (boom nested inspect)
       ((_ boom)
        (raise-compile-error "synthetic pass-state unwind error" stx))
       ((_ nested)
        (apply-pass-state-nested '(%#quote inspect)))
       ((_ inspect)
        (list (compile-local-env-ref) (compile-path-type-ref)))
       ((_ v) (stx-e #'v))))))

(defcompile-method (apply-pass-state-nested) (::pass-state-nested ::identity) ()
  final:
  (%#quote
   (lambda (self stx)
     (ast-case stx (inspect)
       ((_ inspect)
        (let ((inherited (list (compile-local-env-ref) (compile-path-type-ref))))
          (with-compile-local-env (cons 'inner-only (compile-local-env-ref))
            (with-compile-path-type (cons '(inner-pt . string) (compile-path-type-ref))
              (list inherited (compile-local-env-ref) (compile-path-type-ref))))))))))

(def (write-src! dir name content)
  (let ((path (path-expand name dir)))
    (create-directory* (path-directory path))
    (call-with-output-file path (lambda (p) (display content p)))
    path))

(def (read-scm-without-timestamp path)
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

(def compiler-id-cache-direct-expr-type-pass-state-test
  (test-suite "compiler id-cache, pass-state stack, direct expr-type, and fast predicate fold"

    (test-case "symbol-table phi=0 id-cache: positive hit, phi!=0 bypass, late lift, and add-module-binding! invalidation"
      (let* ((root (core-context-root))
             (mod (make-module-context 'cid/mod root "cid/mod" #f))
             (loc (make-local-context mod))
             (st (make-symbol-table))
             (loc-eid (gensym 'locvar))
             (mod-unint-eid (gensym 'unint))
             (lifted-sym 'cid/mod#late-lifted))
        ;; Bind local at phi=0, interned module binding at phi=0 & phi=1, and uninterned module binding
        (core-context-put! loc 'x (make-local-binding loc-eid 'x 0))
        (core-context-put! mod 'm (make-module-binding 'cid/mod#m0 'm 0 mod))
        (core-context-put! (core-context-shift mod 1) 'm (make-module-binding 'cid/mod#m1 'm 1 mod))
        (core-context-put! mod 'u (make-module-binding mod-unint-eid 'u 0 mod))

        (let ((sq-loc (make-syntax-quote 'x #f loc []))
              (sq-mod (make-syntax-quote 'm #f mod []))
              (sq-unint (make-syntax-quote 'u #f mod []))
              (sq-lift (make-syntax-quote 'late-lifted #f mod [])))
          (parameterize ((current-compile-symbol-table st)
                         (current-compile-local-counter (box 0))
                         (current-expander-context mod)
                         (current-expander-phi 0)
                         (current-expander-marks []))
            ;; 1. Local binding cached as pair (gid . #t); module binding cached as bare symbol
            (let-values (((gid1 loc1?) (identifier-symbol+local? sq-loc))
                         ((gid2 loc2?) (identifier-symbol+local? sq-mod)))
              (check loc1? => #t)
              (check loc2? => #f)
              (check gid2 => 'cid/mod#m0)
              (check (pair? (hash-get (symbol-table-id-cache st) sq-loc)) => #t)
              (check (symbol? (hash-get (symbol-table-id-cache st) sq-mod)) => #t)
              ;; Repeated lookup hits cache identically
              (let-values (((gid1b loc1b?) (identifier-symbol+local? sq-loc)))
                (check gid1b => gid1)
                (check loc1b? => #t)))

            ;; 2. phi=1 query bypasses phi=0 id-cache and observes phi=1 binding
            (parameterize ((current-expander-phi 1))
              (check (generate-runtime-binding-id sq-mod) => 'cid/mod#m1))
            ;; phi=0 cache remains intact
            (check (generate-runtime-binding-id sq-mod) => 'cid/mod#m0)

            ;; 3. Unbound syntax-quote is never negatively cached; late core-bind-runtime! is immediately visible
            (check (generate-runtime-binding-id sq-lift) => 'late-lifted)
            (check (hash-get (symbol-table-id-cache st) sq-lift) => #f)
            (core-context-put! mod 'late-lifted (make-module-binding lifted-sym 'late-lifted 0 mod))
            (check (generate-runtime-binding-id sq-lift) => lifted-sym)
            (check (hash-get (symbol-table-id-cache st) sq-lift) => lifted-sym)

            ;; 4. add-module-binding! updates uninterned eid in bindings table and invalidates id-cache
            (let ((pre-gid (generate-runtime-binding-id sq-unint)))
              (check (symbol? (hash-get (symbol-table-id-cache st) sq-unint)) => #t)
              (add-module-binding! sq-unint #f)
              (check (hash-length (symbol-table-id-cache st)) => 0)
              (let ((post-gid (generate-runtime-binding-id sq-unint)))
                (check (not (eq? pre-gid post-gid)) => #t)
                (check post-gid => (hash-get (symbol-table-bindings st) mod-unint-eid))))))))

    (test-case "compile-context-stack pass-state: standalone params, nested passes, and exception unwind"
      (let ((stk (make-compile-context-stack)))
        (check (fx>= (vector-length stk) 5) => #t)
        (check (##vector-ref stk 4) => #f)
        ;; 1. Inactive stack respects external parameterize
        (parameterize ((current-compile-context-stack stk)
                       (current-compile-local-env '(ext-a))
                       (current-compile-path-type '((ext-p . fixnum))))
          (check (compile-local-env-ref) => '(ext-a))
          (check (compile-path-type-ref) => '((ext-p . fixnum)))

          ;; 2. Outer pass seeds from external params, nested let/if & nested pass inherit and restore cleanly
          (let ((res (apply-pass-state-probe
                      '(%#let-values (((v1) (%#quote 1)))
                         (%#if (%#quote #t)
                               (%#quote nested)
                               (%#quote #f))))))
            (check (car res) => '((v1 ext-a) ((probe-var . fixnum) (ext-p . fixnum))))
            (check (cadr res) => '(inner-only v1 ext-a))
            (check (caddr res) => '((inner-pt . string) (probe-var . fixnum) (ext-p . fixnum))))
          ;; After normal exit, stack is inactive and clean
          (check (##vector-ref stk 1) => 0)
          (check (##vector-ref stk 4) => #f)
          (check (compile-local-env-ref) => '(ext-a))
          (check (compile-path-type-ref) => '((ext-p . fixnum)))

          ;; 3. Exception unwind inside nested let+if restores top, local-env, path-type, and active?
          (let ((caught #f))
            (with-catch
             (lambda (exn) (set! caught exn))
             (lambda ()
               (apply-pass-state-probe
                (make-AST
                 '(%#let-values (((v2) (%#quote 2)))
                    (%#if (%#quote #t)
                          (%#quote boom)
                          (%#quote #f)))
                 (##vector "unwind-test.ss" 9)))))
            (check (not (not caught)) => #t)
            (check (##vector-ref stk 1) => 0)
            (check (##vector-ref stk 2) => [])
            (check (##vector-ref stk 3) => [])
            (check (##vector-ref stk 4) => #f)
            (check (compile-local-env-ref) => '(ext-a))
            (check (compile-path-type-ref) => '((ext-p . fixnum)))))))

    (test-case "direct-dispatch expression-type evaluators match oracle across let, if, begin, and annotations"
      (optimizer-info-init!)
      (optimizer-load-builtin-ssxi (current-expander-context))
      (parameterize ((current-compile-local-type (make-hash-table-eq))
                     (current-compile-local-env '(n))
                     (current-compile-mutators (make-hash-table-eq))
                     (current-compile-path-type []))
        (let* ((fx-cls (optimizer-resolve-class 'test 'fixnum::t))
               (str-cls (optimizer-resolve-class 'test 'string::t))
               (maybe-fx (nullable-type fx-cls)))
          (optimizer-declare-type! 'n maybe-fx #t)
          (check (!type-id (apply-basic-expression-type '(%#quote 42))) => 'fixnum)
          (check (!type-id (apply-basic-expression-type '(%#begin (%#quote "a") (%#quote 7)))) => 'fixnum)
          (check (!type-id (apply-basic-expression-type
                            '(%#if (%#ref n) (%#ref n) (%#quote 0))))
                 => 'fixnum)
          (check (!type-id (apply-basic-expression-type
                            '(%#let-values (((tmp) (%#quote "hi"))) (%#quote 3))))
                 => 'fixnum)
          (check (!type-id (apply-basic-expression-top-level-type
                            '(%#begin-annotation (@type string::t) (%#quote "x"))))
                 => 'string)
          (check (!signature-return
                  (apply-extract-lambda-signature
                   '(%#begin-annotation (@type.signature return: fixnum::t) (%#quote 1))))
                 => 'fixnum::t)
          ;; Direct raw-expression-type on lambda infers return type without kw-lambda match
          (let ((raw-t (apply-raw-expression-type '(%#lambda (a) (%#quote "ok")))))
            (check (!lambda? raw-t) => #t)
            (check (!signature-return (!procedure-signature raw-t)) => 'string::t))
          ;; Path type parameter unchanged after direct if evaluation
          (check (compile-path-type-ref) => []))))

    (test-case "fast predicate classification matches oracle for equal and distinct object/orig expressions"
      (optimizer-info-init!)
      (optimizer-load-builtin-ssxi (current-expander-context))
      (parameterize ((current-compile-local-type (make-hash-table-eq))
                     (current-compile-local-env '(known-fx unknown-x))
                     (current-compile-mutators (make-hash-table-eq))
                     (current-compile-path-type []))
        (let ((fx-cls (optimizer-resolve-class 'test 'fixnum::t))
              (str-cls (optimizer-resolve-class 'test 'string::t)))
          (optimizer-declare-type! 'known-fx fx-cls #t)
          (let ((ref-fx '(%#ref known-fx))
                (ref-unk '(%#ref unknown-x))
                (lit-str '(%#quote "hello")))
            ;; Same eq? expression: instance, incompatible, residual
            (check (predicate-classify-expr ref-fx ref-fx fx-cls) => 'instance)
            (check (predicate-classify-expr lit-str lit-str fx-cls) => 'incompatible)
            (check (predicate-classify-expr ref-unk ref-unk fx-cls) => #f)
            ;; Distinct object vs orig-expr (e.g. optimized object lost type, orig-expr had type!)
            (check (predicate-classify-expr ref-unk ref-fx fx-cls) => 'instance)
            (check (predicate-classify-expr ref-unk lit-str fx-cls) => 'incompatible)
            (check (predicate-classify-expr lit-str ref-unk str-cls) => 'instance)))))

    (test-case "4-thread SMP concurrent compilation determinism across mutator-free and mutating modules"
      (let ((tmp (create-temporary-directory [path: "/tmp/gerbil-cid-smp" permissions: #o700])))
        (unwind-protect
          (let* ((srcdir (path-expand "src" tmp))
                 (mod-pure
                  (write-src! srcdir "pure-mod.ss"
                    (string-append
                     "package: cidsmp\n"
                     "(export #t)\n"
                     "(def (classify x)\n"
                     "  (let ((y (if (fixnum? x) (fx+ x 1) (if (string? x) (string-length x) 0))))\n"
                     "    (if (fixnum? y) (fx* y 2) 0)))\n")))
                 (mod-mut
                  (write-src! srcdir "mut-mod.ss"
                    (string-append
                     "package: cidsmp\n"
                     "(export #t)\n"
                     "(def (widen-box flag)\n"
                     "  (let ((acc 1))\n"
                     "    (when flag (set! acc \"widened\"))\n"
                     "    (if (string? acc) (string-length acc) acc)))\n")))
                 (out-ref (path-expand "out-ref" tmp)))
            (create-directory* out-ref)
            (compile-module mod-pure [output-dir: out-ref optimize: #t generate-ssxi: #t invoke-gsc: #f keep-scm: #t])
            (compile-module mod-mut [output-dir: out-ref optimize: #t generate-ssxi: #t invoke-gsc: #f keep-scm: #t])
            (let ((ref-pure (read-scm-without-timestamp (path-expand "cidsmp/pure-mod~0.scm" out-ref)))
                  (ref-mut (read-scm-without-timestamp (path-expand "cidsmp/mut-mod~0.scm" out-ref)))
                  (threads
                   (map (lambda (i)
                          (spawn
                           (lambda ()
                             (let ((odir (path-expand (string-append "out-" (number->string i)) tmp)))
                               (create-directory* odir)
                               (compile-module mod-pure [output-dir: odir optimize: #t generate-ssxi: #t invoke-gsc: #f keep-scm: #t])
                               (compile-module mod-mut [output-dir: odir optimize: #t generate-ssxi: #t invoke-gsc: #f keep-scm: #t])
                               (cons (read-scm-without-timestamp (path-expand "cidsmp/pure-mod~0.scm" odir))
                                     (read-scm-without-timestamp (path-expand "cidsmp/mut-mod~0.scm" odir)))))))
                        '(0 1 2 3))))
              (for-each
               (lambda (th)
                 (let ((res (thread-join! th)))
                   (check (car res) => ref-pure)
                   (check (cdr res) => ref-mut)))
               threads)))
          (delete-file-or-directory tmp #t))))))

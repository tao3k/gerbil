;;; -*- Gerbil -*-
;;; © vyzo
;;; compiler regression tests
(import :std/test
        :std/source
        :std/io/tempfile
        :std/sync/barrier
        :gerbil/compiler
        :gerbil/expander
        :gerbil/runtime/syntax
        :gerbil/runtime/init
        :gerbil/runtime/loader
        (phi: -1 (only-in :gerbil/core/contract make-dispatch-rule))
        (phi: -1 (only-in :gerbil/core/contract/class-meta !class-precedence-list __class-meta-cpl-cell)))
(export compiler-specializer-test
        compiler-safety-test
        compiler-typed-test
        compiler-syntax-test
        compiler-builtins-test
        compiler-smp-executor-test)

(def (must-compile-and-execute path (dependencies []) (inspect-source #f))
  (let ((output-dir (make-temporary-file-name "compiler.out"))
        (current-load-path (load-path)))
    (add-load-path! output-dir)
    (unwind-protect
      ;; Fixture exports must not leak into another test's expander context.
      (parameterize ((current-expander-context (make-top-context)))
        (for-each
          (lambda (dependency)
            (compile-module (path-expand dependency (this-source-directory))
              [output-dir: output-dir invoke-gsc: #t optimize: #t generate-ssxi: #t]))
          dependencies)
        (check (compile-module (path-expand path (this-source-directory))
                 [output-dir: output-dir invoke-gsc: (not inspect-source)
                  optimize: #t generate-ssxi: #t])
               ? true)
        (when inspect-source
          ;; Inspect the -S output, then native-compile those exact Scheme files.
          (inspect-source output-dir)
          (let (module-dir (path-expand "test" output-dir))
            (for-each
              (lambda (file)
                (when (equal? (path-extension file) ".scm")
                  (gxc#gsc-compile-file (path-expand file module-dir) #f)))
              (directory-files module-dir))))
        (let* ((modid (string->symbol
                       (string-append ":test/"
                         (path-strip-extension (path-strip-directory path)))))
               (mod (import-module modid))
               (main-binding
                (parameterize ((current-expander-context mod))
                  (resolve-identifier 'main))))
          (eval `(import ,modid))
          (when main-binding
            ((eval (binding-id main-binding))))))
      (set-load-path! current-load-path)
      (when (file-exists? output-dir)
        (delete-file-or-directory output-dir #t)))))

(def (must-not-compile path)
  (let (output-dir (make-temporary-file-name "compiler.out"))
    (check-exception (compile-module (path-expand path (this-source-directory))
                                     [output-dir:
                                      output-dir
                                      invoke-gsc: #t
                                      optimize: #t
                                      generate-ssxi: #t])
                     syntax-error?)
    (delete-file-or-directory output-dir #t)))

;; Walk generated reader datums, excluding quoted contracts and locations.
(def (forms op tree)
  (cond
   ((not (pair? tree)) [])
   ((eq? (car tree) 'quote) [])
   (else
    (append (if (eq? (car tree) op) (list tree) [])
            (forms op (car tree)) (forms op (cdr tree))))))

(def (compiled-body definitions binding)
  (let (matches (filter (lambda (form) (eq? (cadr form) binding)) definitions))
    (check (length matches) => 1)
    (let (expr (caddar matches))
      (check (car expr) => 'lambda)
      expr)))

(def compiler-specializer-test
  (test-suite "compiler specializer tests"
    (test-case "specializer methods"
      (must-compile-and-execute "compiler-test-support/specializer-methods.ss"))
    (test-case "issue #1144"
      (must-compile-and-execute "compiler-test-support/issue-1144.ss"))))

(def compiler-safety-test
  (test-suite "compiler type safety tests"
    (test-case "call non procedure (1)"
      (must-not-compile "compiler-test-support/non-procedure-1.ss"))
    (test-case "call non procedure (2)"
      (must-not-compile "compiler-test-support/non-procedure-2.ss"))
    (test-case "call non procedure (3)"
      (must-not-compile "compiler-test-support/non-procedure-3.ss"))
    (test-case "call non procedure (4)"
      (must-not-compile "compiler-test-support/non-procedure-4.ss"))
    (test-case "bad return type"
      (must-not-compile "compiler-test-support/bad-return-type.ss"))
    (test-case "bad Maybe return type"
      (must-not-compile "compiler-test-support/maybe-bad-return.ss"))
    (test-case "bad typed Maybe return type"
      (must-not-compile "compiler-test-support/maybe-bad-typed-return.ss"))
    (test-case "bad Maybe void return type"
      (must-not-compile "compiler-test-support/maybe-bad-void-return.ss"))
    (test-case "nullable body cannot prove ordinary return type"
      (must-not-compile "compiler-test-support/maybe-raw-return.ss"))))

(def compiler-typed-test
  (test-suite "compiler type inference tests"
    (test-case "disjointness requires proof, including system types"
      (parameterize ((gxc#current-compile-optimizer-info (gxc#make-optimizer-info)))
        (gxc#optimizer-info-init!)
        (gxc#optimizer-load-builtin-ssxi (current-expander-context))
        (def (type name) (gxc#optimizer-resolve-class 'test name))
        (check (gxc#!type-disjoint? (type 'fixnum::t) (type 'string::t)) => #t)
        (check (gxc#!type-disjoint? (type 'fixnum::t) (type 'number::t)) => #f)
        ;; Neither is a subtype of the other, but fixnums inhabit both.
        (check (gxc#!type-disjoint? (type 'number::t) (type 'immediate::t)) => #f)
        (check (gxc#!type-disjoint? (type 'false::t) (type 'boolean::t)) => #f)
        (check (gxc#!type-disjoint? (gxc#nullable-type (type 'fixnum::t))
                                  (gxc#nullable-type (type 'string::t)))
               => #f)))
    (test-case "overlapping mixins across compiled modules"
      (must-compile-and-execute "compiler-test-support/mixin-client.ss"
        ["compiler-test-support/mixin-provider.ss"]
        (lambda (output-dir)
          (def definitions
            (forms 'define
              (call-with-input-file (path-expand "test/mixin-provider~0.scm" output-dir)
                (lambda (port) (read-all port)))))
          ;; Proven disjointness still folds; do not fix overlap by disabling all
          ;; negative folding. Runtime cases check retained side effects as well.
          (for-each
           (lambda (name)
             (def body
               (compiled-body definitions
                 (string->symbol (string-append "test/mixin-provider#__" name))))
             (check (forms 'class-instance? body) => [])
             (check (forms '##structure-instance-of? body) => [])
             (check (forms '##structure-direct-instance-of? body) => []))
           '("final-disjoint" "struct-disjoint" "struct-mixins-disjoint")))))
    (test-case "optimizer type snapshots retain nullable bases"
      (parameterize ((gxc#current-compile-optimizer-info (gxc#make-optimizer-info))
                     (gxc#current-compile-local-type (make-hash-table-eq)))
        (gxc#optimizer-info-init!)
        (gxc#optimizer-load-builtin-ssxi (current-expander-context))
        (def base-a (gxc#optimizer-resolve-class 'test 'fixnum::t))
        (def base-b (gxc#optimizer-resolve-class 'test 'string::t))
        (gxc#optimizer-declare-type! 'global (gxc#nullable-type base-a))
        (gxc#optimizer-declare-type! 'local (gxc#nullable-type base-a) #t)
        (let (before (gxc#optimizer-current-types))
          (check (assq 'global before) => '(global nullable fixnum::t))
          (check (assq 'local before) => '(local nullable fixnum::t))
          (gxc#optimizer-declare-type! 'local (gxc#nullable-type base-b) #t)
          (let (after (gxc#optimizer-current-types))
            (check (assq 'global after) => '(global nullable fixnum::t))
            (check (assq 'local after) => '(local nullable string::t))
            (check (equal? before after) => #f)))))
    (test-case "Maybe contracts across modules"
      (must-compile-and-execute "compiler-test-support/maybe-client.ss"
        ["compiler-test-support/maybe-provider.ss"]
        (lambda (output-dir)
          (def source
            (call-with-input-file (path-expand "test/maybe-client~0.scm" output-dir)
              (lambda (port) (read-all port))))
          (def definitions (forms 'define source))
          (def main (compiled-body definitions 'test/maybe-client#main))
          (for-each
            (lambda (spec)
              (let* ((name (car spec))
                     (binding (string->symbol (string-append "test/maybe-client#" name)))
                     (unchecked (string->symbol (string-append "test/maybe-client#__" name)))
                     (body (compiled-body definitions unchecked)))
                (check (or (pair? (forms binding main)) (pair? (forms unchecked main))) => #t)
                (check (length (forms unchecked (compiled-body definitions binding))) => 1)
                (check (length (forms 'class-instance? body)) => (cadr spec))
                (check (length (forms 'cast body)) => (caddr spec))
                (check (length (forms '__raise-contract-violation body)) => (cadddr spec))
                (check (length (forms '##structure-direct-instance-of? body))
                       => (if (equal? name "view-predicate-guard") 1 0))
                (when (member name '("class-guard" "view-guard"
                                     "class-predicate-guard" "view-predicate-guard"))
                  (check (map cadr (forms 'list body)) => '((quote #t)))
                  (check (length (forms 'if body)) => 1)
                  (check (cadddr (car (forms 'if body))) => '(quote #f)))))
            '(("class-guard" 0 0 0) ("view-guard" 0 0 0)
              ("class-predicate-guard" 1 0 0) ("view-predicate-guard" 0 0 0)
              ("class-open" 1 0 1) ("view-open" 0 1 0)))
          (let (declarations
                (forms 'declare-type
                  (call-with-input-file (path-expand "test/maybe-provider.ssxi.ss" output-dir)
                    (lambda (port) (read-all port)))))
            (for-each
              (lambda (spec)
                (let (decl (find (lambda (decl) (eq? (cadr decl) (car spec))) declarations))
                  (check decl ? pair?)
                  (let (signature (cadr (member signature: (caddr decl))))
                    (check (cadr (member return: signature)) => (cadr spec)))))
              '((test/maybe-provider#item-result (nullable test/maybe-provider#Item::t))
                (test/maybe-provider#view-result (nullable test/maybe-provider#View::t))
                (test/maybe-provider#typed-item-result (nullable test/maybe-provider#Item::t))
                (test/maybe-provider#integer-result (nullable fixnum::t))
                (test/maybe-provider#void-result (nullable void::t))
                (test/maybe-provider#any-result (nullable t::t)))))))
      (for-each
        (lambda (spec)
          (check (gxc#!signature-return
                  (gxc#!procedure-signature
                   (gxc#optimizer-resolve-type (car spec))))
                 => (cadr spec)))
        '((test/maybe-provider#item-result (nullable test/maybe-provider#Item::t))
          (test/maybe-provider#view-result (nullable test/maybe-provider#View::t))
          (test/maybe-provider#integer-result (nullable fixnum::t))
          (test/maybe-provider#void-result (nullable void::t))
          (test/maybe-provider#any-result (nullable t::t)))))
    (test-case "nullable predicate and cast folding in generated Scheme"
      (must-compile-and-execute "compiler-test-support/nullable-fold.ss" []
        (lambda (output-dir)
          ;; compile-runtime-code writes section 0 here, not the loader or SSXI.
          (def source
            (call-with-input-file
              (path-expand "test/nullable-fold~0.scm" output-dir)
              (lambda (port) (read-all port))))
          (def definitions (forms 'define source))
          (def (binding name)
            (string->symbol (string-append "test/nullable-fold#" name)))
          (def (body name)
            (compiled-body definitions (binding name)))
          (def main (body "main"))
          (for-each
            (lambda (spec)
              (let* ((name (car spec))
                     (checked (body name))
                     (unchecked (body (string-append "__" name))))
                ;; The exported entry point delegates to the body being inspected.
                (check (length (forms (binding (string-append "__" name)) checked)) => 1)
                ;; main consumes every entry point (some as first-class procedures).
                (check (> (length (forms (binding name) main)) 0) => #t)
                (check (length (forms 'class-instance? unchecked)) => (cadr spec))
                (check (length (forms '##structure-direct-instance-of? unchecked)) => (caddr spec))
                (check (length (forms 'cast unchecked)) => (cadddr spec))
                (check (length (forms '__raise-contract-violation unchecked))
                       => (list-ref spec 4))
                (for-each
                  (lambda (op) (check (forms (binding op) unchecked) => []))
                  '("Item?" "View?" "make-View"))
                ;; Positive evidence of folding, not just absent operations/dead code.
                (check (map cadr (forms 'list unchecked)) => (list-ref spec 5))
                (check (length (forms 'if unchecked)) => (list-ref spec 6))
                (when (and (pair? (list-ref spec 5)) (= (list-ref spec 6) 1))
                  (let (branch (car (forms 'if unchecked)))
                    (check (map cadr (forms 'list (caddr branch))) => '((quote #t)))
                    (check (cadddr branch) => '(quote #f))))))
            '(("class-known" 0 0 0 0 ((quote #t)) 0)
              ("class-truth" 0 0 0 0 ((quote #t)) 1)
              ("class-predicate" 1 0 0 0 ((quote #t)) 1)
              ("class-open-predicate" 1 0 0 0 () 0)
              ("class-open-cast" 1 0 0 1 () 1)
              ("view-known" 0 0 0 0 ((quote #t)) 0)
              ("view-truth" 0 0 0 0 ((quote #t)) 1)
              ("view-predicate" 0 1 0 0 ((quote #t)) 1)
              ("view-open-predicate" 0 1 0 0 () 0)
              ("view-open-cast" 0 0 1 0 () 0)
              ("view-convert" 0 0 1 0 () 0))))))
    (test-case "nullable interface contracts"
      (must-compile-and-execute "compiler-test-support/nullable-interface.ss"))
    (test-case "nullable intermediate dotted receivers"
      (must-compile-and-execute "compiler-test-support/nullable-dotted.ss"))
    (test-case "nullable contracts across modules"
      (must-compile-and-execute "compiler-test-support/nullable-client.ss"
        ["compiler-test-support/nullable-provider.ss"])
      (check (gxc#!signature-return
              (gxc#!procedure-signature
               (gxc#optimizer-resolve-type 'test/nullable-provider#nullable-result)))
             => '(nullable test/nullable-provider#NullableAPI::t)))
    (test-case "top level classes after use in procedure"
      (must-compile-and-execute "compiler-test-support/class-after-use.ss"))
    (test-case "mutable bindings infer the greatest common type"
      (must-compile-and-execute "compiler-test-support/mutable-binding-type.ss"))
    (test-case "mutable bindings with sticky type"
      (must-compile-and-execute "compiler-test-support/mutable-binding-type-2.ss"))
    (test-case "mutable bindings with fixpoint sticky type"
      (must-compile-and-execute "compiler-test-support/mutable-binding-type-3.ss"))))

(def compiler-syntax-test
  (test-suite "compiler syntactic features"
    (test-case "deep dots"
      (must-compile-and-execute "compiler-test-support/deep-dots.ss"))
    (test-case "interface mixins"
      (must-compile-and-execute "compiler-test-support/interface-mixin.ss"))
    (test-case "compact syntax-quote and mark vector tables"
      (must-compile-and-execute "compiler-test-support/syntax-quote-table.ss"
        []
        (lambda (output-dir)
          (let* ((phi1 (path-expand "test/syntax-quote-table~1.scm" output-dir))
                 (code (call-with-input-file phi1 read-all))
                 (stxq-calls (filter (lambda (f)
                                       (and (pair? (cdr f))
                                            (eq? (cadr f) 'gx#syntax-quote::t)))
                                     (forms '##structure code)))
                 (mark-calls (forms 'gx#core-deserialize-mark code))
                 (vec-refs (forms '##vector-ref code)))
            ;; All syntax-quote and mark lifts collapse into at most two compact
            ;; table initializers instead of O(N) top-level definitions.
            (check (<= (length stxq-calls) 2) => #t)
            (check (<= (length mark-calls) 1) => #t)
            (check (> (length vec-refs) 10) => #t)))))
    (test-case "compact constant syntax templates and shared defdispatch-rule"
      (must-compile-and-execute "compiler-test-support/dispatch-template-adversarial.ss"
        []
        (lambda (output-dir)
          (let* ((test-dir (path-expand "test" output-dir))
                 (phi-files
                  (filter (lambda (name)
                            (and (string-prefix? "dispatch-template-adversarial~" name)
                                 (string-suffix? ".scm" name)
                                 (not (string=? name "dispatch-template-adversarial~0.scm"))))
                          (directory-files test-dir)))
                 (code (apply append
                              (map (lambda (name)
                                     (call-with-input-file (path-expand name test-dir) read-all))
                                   phi-files)))
                 (tmpl-calls (forms 'gx#core-build-syntax-template code))
                 (sub-has?
                  (lambda (s needle)
                    (let ((slen (string-length s))
                          (nlen (string-length needle)))
                      (let lp ((i 0))
                        (and (fx<= (fx+ i nlen) slen)
                             (or (string=? (substring s i (fx+ i nlen)) needle)
                                 (lp (fx1+ i))))))))
                 (dispatch-calls
                  (let loop ((x code) (acc 0))
                    (cond
                     ((pair? x)
                      (loop (cdr x)
                            (if (and (symbol? (car x))
                                     (sub-has? (symbol->string (car x))
                                               "make-dispatch-rule"))
                              (fx1+ acc)
                              (loop (car x) acc))))
                     (else acc))))
                 (splice-checks (forms 'gx#syntax-check-splice-targets code)))
            ;; Constant templates compile to gx#core-build-syntax-template calls.
            (check (> (length tmpl-calls) 0) => #t)
            ;; Typed functions and struct definitions share make-dispatch-rule
            ;; instead of emitting per-definition syntax-case / foldr dispatchers.
            (check (>= dispatch-calls 4) => #t)
            (check (length splice-checks) => 0))))
      ;; Improper dotted calls to defdispatch-rule typed functions must fail compilation.
      (must-not-compile "compiler-test-support/dispatch-improper-bad.ss")
      ;; Concurrent cold-cache expansion of a shared make-dispatch-rule closure
      ;; must publish an immutable spec cleanly across threads and reject bad shapes.
      (let* ((rule (make-dispatch-rule
                    (lambda () (##vector 'with-dispatch-arguments 'lift-proc '(x) '((+ x 1))))))
             (threads
              (map (lambda (i)
                     (spawn (lambda ()
                              (if (even? i)
                                (syntax->datum (rule (list 'fn i)))
                                (syntax->datum (rule 'fn))))))
                   '(0 1 2 3 4 5 6 7)))
             (results (map thread-join! threads)))
        (check results
               => '((with-dispatch-arguments ((x) (0)) (+ x 1))
                    lift-proc
                    (with-dispatch-arguments ((x) (2)) (+ x 1))
                    lift-proc
                    (with-dispatch-arguments ((x) (4)) (+ x 1))
                    lift-proc
                    (with-dispatch-arguments ((x) (6)) (+ x 1))
                    lift-proc))
        (check-exception (rule '(fn 1 . 2)) syntax-error?)
        (check-exception (rule 42) syntax-error?)))
    (test-case "gsc-compile-object direct C equivalence, fallback, and env isolation"
      (let* ((tmp (make-temporary-file-name "gsc-obj-test"))
             (gsc (or (getenv "GERBIL_GSC" #f) (path-expand "~~bin/gsc")))
             (base-env (map (lambda (e) (string-append (car e) "=" (cdr e)))
                            (filter (lambda (e) (not (string=? (car e) "CORCXXFLAGS_GAMBUILD")))
                                    (get-environment-variables))))
             (compile-c
              (lambda (name forms)
                (let ((scm (path-expand (string-append name ".scm") tmp))
                      (c   (path-expand (string-append name ".c") tmp)))
                  (call-with-output-file scm
                    (lambda (p) (for-each (lambda (f) (write f p) (newline p)) forms)))
                  (let* ((proc (open-process [path: gsc arguments: ["-c" "-o" c scm]
                                                    stdout-redirection: #f stderr-redirection: #f]))
                         (st (process-status proc)))
                    (close-port proc)
                    (check st => 0))
                  c))))
        (create-directory* tmp)
        (unwind-protect
          (begin
            ;; 1. Plain meta-info cc-options extracted on direct C fast path.
            (let ((c-plain (compile-c "meta-plain"
                             '((##meta-info cc-options "-DGERBIL_META_PLAIN=1")
                               (c-declare "#ifndef GERBIL_META_PLAIN\n#error missing meta plain\n#endif")
                               (define x 1)))))
              (gsc-compile-object gsc c-plain ["-cc-options" "-fPIC"])
              (check (file-exists? (path-expand "meta-plain.o" tmp)) => #t))
            ;; 2. Conditional meta-info cc-options falls back transparently to gsc -obj.
            (let ((c-cond (compile-c "meta-cond"
                            '((##meta-info cc-options (when unix "-DGERBIL_META_COND=1"))
                              (c-declare "#ifndef GERBIL_META_COND\n#error missing meta cond\n#endif")
                              (define x 2)))))
              (gsc-compile-object gsc c-cond ["-cc-options" "-fPIC"])
              (check (file-exists? (path-expand "meta-cond.o" tmp)) => #t))
            ;; 3. Shell-quoted caller -cc-options falls back transparently to gsc -obj.
            (let ((c-quoted (compile-c "caller-quoted"
                              '((c-declare "#ifndef GERBIL_QUOTED_OK\n#error missing quoted\n#endif")
                                (define x 3)))))
              (gsc-compile-object gsc c-quoted ["-cc-options" "-DGERBIL_QUOTED_OK='1'"])
              (check (file-exists? (path-expand "caller-quoted.o" tmp)) => #t))
            ;; 4. Concurrent multi-thread compile with alternating CORCXXFLAGS_GAMBUILD
            ;;    must keep cached configs strictly isolated per environment.
            (let* ((c-a1 (compile-c "env-a1" '((c-declare "#if !defined(GERBIL_ENV_A) || defined(GERBIL_ENV_B)\n#error env A leaked\n#endif") (define a1 1))))
                   (c-b1 (compile-c "env-b1" '((c-declare "#if !defined(GERBIL_ENV_B) || defined(GERBIL_ENV_A)\n#error env B leaked\n#endif") (define b1 2))))
                   (c-a2 (compile-c "env-a2" '((c-declare "#if !defined(GERBIL_ENV_A) || defined(GERBIL_ENV_B)\n#error env A2 leaked\n#endif") (define a2 3))))
                   (c-b2 (compile-c "env-b2" '((c-declare "#if !defined(GERBIL_ENV_B) || defined(GERBIL_ENV_A)\n#error env B2 leaked\n#endif") (define b2 4))))
                   (env-a (cons "CORCXXFLAGS_GAMBUILD=-DGERBIL_ENV_A=1" base-env))
                   (env-b (cons "CORCXXFLAGS_GAMBUILD=-DGERBIL_ENV_B=1" base-env))
                   (threads
                    (map (lambda (pair)
                           (spawn (lambda ()
                                    (gsc-compile-object gsc (car pair) [] (cdr pair)))))
                         (list (cons c-a1 env-a) (cons c-b1 env-b)
                               (cons c-a2 env-a) (cons c-b2 env-b)))))
              (for-each thread-join! threads)
              (check (file-exists? (path-expand "env-a1.o" tmp)) => #t)
              (check (file-exists? (path-expand "env-b1.o" tmp)) => #t)
              (check (file-exists? (path-expand "env-a2.o" tmp)) => #t)
              (check (file-exists? (path-expand "env-b2.o" tmp)) => #t)))
          (when (file-exists? tmp)
            (delete-file-or-directory tmp #t)))))
    (test-case "gsc-compile-to-c persistent worker isolation, error recovery, fallback, and concurrency"
      (let* ((tmp (make-temporary-file-name "gsc-pool-test"))
             (gsc (or (getenv "GERBIL_GSC" #f) (path-expand "~~bin/gsc")))
             (sharp (path-expand "~~lib/_gambit#.scm"))
             (inc-e (string-append "(include \"" sharp "\")"))
             (write-scm
              (lambda (name text)
                (let (p (path-expand (string-append name ".scm") tmp))
                  (call-with-output-file p (lambda (port) (display text port)))
                  p))))
        (create-directory* tmp)
        (unwind-protect
          (begin
            ;; 1. Poison file mutating cond-expand features, namespace, macros,
            ;;    c-declare, c-define-type, meta-info, and declare must not leak
            ;;    into the next file compiled by the same persistent worker.
            (let* ((poison (write-scm "poison"
                            "(##namespace (\"poison#\"))\n(##include \"~~lib/gambit#.scm\")\n(define-macro (evil x) `(+ ,x 999))\n(define-cond-expand-feature pool-evil-feature)\n(c-declare \"#define POOL_EVIL_MACRO 1\\ntypedef struct { int x; } pool_evil_t;\")\n(c-define-type pool-evil-ptr (pointer \"pool_evil_t\"))\n(##meta-info cc-options \"-DPOOL_EVIL_CC=1\")\n(declare (not safe) (fixnum) (inlining-limit 0))\n(define (p x) (evil x))\n"))
                   (victim (write-scm "victim"
                            "(declare (block) (standard-bindings) (extended-bindings))\n(c-declare \"#ifdef POOL_EVIL_MACRO\\n#error leaked\\n#endif\")\n(define (v x) (cond-expand (pool-evil-feature (quote POOL_POLLUTED)) (else (if (##fixnum? x) (##fx+ x 1) (quote pool-clean)))))\n"))
                   (poison-c (path-expand "poison.c" tmp))
                   (victim-c (path-expand "victim.c" tmp)))
              (gsc-compile-to-c gsc ["-c" "-o" poison-c "-module-ref" "poison" "-e" inc-e poison])
              (gsc-compile-to-c gsc ["-c" "-o" victim-c "-module-ref" "victim" "-e" inc-e victim])
              (check (file-exists? victim-c) => #t)
              (let (text (call-with-input-file victim-c (cut read-line <> #f)))
                (check (and (string? text)
                            (let lp ((i 0))
                              (and (fx<= (fx+ i 13) (string-length text))
                                   (or (string=? (substring text i (fx+ i 13)) "POOL_POLLUTED")
                                       (lp (fx1+ i))))))
                       => #f))
              (gsc-compile-object gsc victim-c ["-cc-options" "-fPIC"])
              (check (file-exists? (path-expand "victim.o" tmp)) => #t))
            ;; 2. Silent #f compiler error must raise, emit diagnostics exactly once
            ;;    (no duplicate cold-gsc diagnostic), and not break subsequent compilations.
            (let* ((find-sub
                    (lambda (hay needle (start 0))
                      (let ((hlen (string-length hay))
                            (nlen (string-length needle)))
                        (let lp ((i start))
                          (cond
                           ((fx> (fx+ i nlen) hlen) #f)
                           ((string=? (substring hay i (fx+ i nlen)) needle) i)
                           (else (lp (fx1+ i))))))))
                   (bad (write-scm "bad" "(define (g x) (c-lambda (no-such-pool-c-type) int \"bad\"))\n"))
                   (bad-c (path-expand "bad.c" tmp))
                   (after (write-scm "after" "(define (ok-after x) (+ x 1))\n"))
                   (after-c (path-expand "after.c" tmp))
                   (diag (call-with-output-string
                           (lambda (errp)
                             (parameterize ((current-error-port errp))
                               (check-exception
                                (gsc-compile-to-c gsc ["-c" "-o" bad-c "-module-ref" "bad" "-e" inc-e bad])
                                true))))))
              (let (pos (find-sub diag "*** ERROR -- Undefined C type identifier: no-such-pool-c-type"))
                (check pos ? number?)
                (check (and pos (find-sub diag "*** ERROR -- Undefined C type identifier:" (fx1+ pos))) => #f))
              (check (file-exists? bad-c) => #f)
              (gsc-compile-to-c gsc ["-c" "-o" after-c "-module-ref" "after" "-e" inc-e after])
              (check (file-exists? after-c) => #t))
            ;; 3. Unsupported -prelude flag falls back transparently to cold gsc.
            (let* ((pre (write-scm "pre" "(define (use-pre) pre-sentinel)\n"))
                   (pre-c (path-expand "pre.c" tmp)))
              (gsc-compile-to-c gsc ["-c" "-o" pre-c "-prelude" "(define pre-sentinel 77)" pre])
              (check (file-exists? pre-c) => #t)
              (let (text (call-with-input-file pre-c (cut read-line <> #f)))
                (check (and (string? text)
                            (let lp ((i 0))
                              (and (fx<= (fx+ i 12) (string-length text))
                                   (or (string=? (substring text i (fx+ i 12)) "pre-sentinel")
                                       (lp (fx1+ i))))))
                       => #t)))
            ;; 4. Concurrent threads with distinct -e feature keys must stay strictly isolated.
            (let* ((make-key-case
                    (lambda (tag feat-present feat-absent)
                      (let* ((scm (write-scm tag
                                    (string-append
                                     "(cond-expand (" feat-present " (define ok 1)) (else (c-declare \"#error missing-feat\")))\n"
                                     "(cond-expand (" feat-absent " (c-declare \"#error leaked-feat\")) (else (define clean 2)))\n")))
                             (out (path-expand (string-append tag ".c") tmp)))
                        (list scm out tag (string-append "(define-cond-expand-feature|" feat-present "|)")))))
                   (cases
                    (list (make-key-case "ka1" "pool-key-a" "pool-key-b")
                          (make-key-case "kb1" "pool-key-b" "pool-key-a")
                          (make-key-case "ka2" "pool-key-a" "pool-key-b")
                          (make-key-case "kb2" "pool-key-b" "pool-key-a")
                          (make-key-case "ka3" "pool-key-a" "pool-key-b")
                          (make-key-case "kb3" "pool-key-b" "pool-key-a")))
                   (threads
                    (map (lambda (c)
                           (spawn (lambda ()
                                    (match c
                                      ([scm out tag feat-e]
                                       (gsc-compile-to-c gsc ["-c" "-o" out "-module-ref" tag "-e" inc-e "-e" feat-e scm])
                                       (gsc-compile-object gsc out ["-cc-options" "-fPIC"]))))))
                         cases)))
              (for-each thread-join! threads)
              (for-each (lambda (c)
                          (check (file-exists? (path-expand (string-append (caddr c) ".o") tmp)) => #t))
                        cases)))
          (begin
            (gsc-worker-pool-shutdown!)
            (when (file-exists? tmp)
              (delete-file-or-directory tmp #t))))))
    (test-case "gsc-compile-dynamic-file standalone .oN versioning, meta-info, fallback, and temp cleanup"
      (let* ((tmp (make-temporary-file-name "gsc-dyn-test"))
             (gsc (or (getenv "GERBIL_GSC" #f) (path-expand "~~bin/gsc")))
             (sharp (path-expand "~~lib/_gambit#.scm"))
             (inc-e (string-append "(include \"" sharp "\")"))
             (write-scm
              (lambda (name text)
                (let (p (path-expand (string-append name ".scm") tmp))
                  (call-with-output-file p (lambda (port) (display text port)))
                  p))))
        (create-directory* tmp)
        (unwind-protect
          (begin
            ;; 1. Compiling twice produces .o1 then .o2 without overwriting .o1,
            ;;    honors ##meta-info cc-options, loads cleanly, and leaves no .tmp.c.
            (let ((scm (write-scm "vermod"
                         "(##meta-info cc-options \"-DGERBIL_DYN_META=1\")\n(c-declare \"#ifndef GERBIL_DYN_META\\n#error missing dyn meta\\n#endif\")\n(define __dyn_test_val 42)\n")))
              (gsc-compile-dynamic-file gsc scm #f ["-e" inc-e scm])
              (check (file-exists? (path-expand "vermod.o1" tmp)) => #t)
              (check (file-exists? (path-expand "vermod.o2" tmp)) => #f)
              (check (file-exists? (path-expand "vermod.o1.tmp.c" tmp)) => #f)
              (gsc-compile-dynamic-file gsc scm #t ["-e" inc-e scm])
              (check (file-exists? (path-expand "vermod.o1" tmp)) => #t)
              (check (file-exists? (path-expand "vermod.o2" tmp)) => #t)
              (check (file-exists? (path-expand "vermod.o2.tmp.c" tmp)) => #f)
              (load (path-expand "vermod.o1" tmp))
              (check (eval '__dyn_test_val) => 42))
            ;; 2. Conditional ##meta-info and quoted -cc-options fall back cleanly.
            (let ((scm-cond (write-scm "condmod"
                              "(##meta-info cc-options (when unix \"-DGERBIL_DYN_COND=1\"))\n(c-declare \"#ifndef GERBIL_DYN_COND\\n#error missing cond\\n#endif\")\n(define __dyn_cond_val 7)\n"))
                  (scm-quot (write-scm "quotmod"
                              "(c-declare \"#ifndef GERBIL_DYN_QUOT\\n#error missing quot\\n#endif\")\n(define __dyn_quot_val 9)\n")))
              (gsc-compile-dynamic-file gsc scm-cond #f ["-e" inc-e scm-cond])
              (check (file-exists? (path-expand "condmod.o1" tmp)) => #t)
              (check (file-exists? (path-expand "condmod.o1.tmp.c" tmp)) => #f)
              (gsc-compile-dynamic-file gsc scm-quot #f ["-cc-options" "-DGERBIL_DYN_QUOT='1'" "-e" inc-e scm-quot])
              (check (file-exists? (path-expand "quotmod.o1" tmp)) => #t)
              (check (file-exists? (path-expand "quotmod.o1.tmp.c" tmp)) => #f))
            ;; 3. Failing C compile must raise, surface the C error via current-error-port,
            ;;    and still clean up .tmp.c (zero leak).
            (let* ((find-sub
                    (lambda (hay needle)
                      (let ((hlen (string-length hay))
                            (nlen (string-length needle)))
                        (let lp ((i 0))
                          (cond
                           ((fx> (fx+ i nlen) hlen) #f)
                           ((string=? (substring hay i (fx+ i nlen)) needle) i)
                           (else (lp (fx1+ i))))))))
                   (scm-bad (write-scm "badcc"
                              "(c-declare \"#error intentional dyn cc fail\")\n(define x 1)\n"))
                   (diag (call-with-output-string
                           (lambda (errp)
                             (parameterize ((current-error-port errp))
                               (check-exception
                                (gsc-compile-dynamic-file gsc scm-bad #f ["-e" inc-e scm-bad])
                                true))))))
              (check (find-sub diag "intentional dyn cc fail") ? number?)
              (check (file-exists? (path-expand "badcc.o1" tmp)) => #f)
              (check (file-exists? (path-expand "badcc.o1.tmp.c" tmp)) => #f)))
          (begin
            (gsc-worker-pool-shutdown!)
            (when (file-exists? tmp)
              (delete-file-or-directory tmp #t))))))
    (test-case "extract-pure-loader-deps strict purity and order preservation"
      (let* ((tmp (make-temporary-file-name "pure-loader-test"))
             (write-scm
              (lambda (name text)
                (let (p (path-expand (string-append name ".scm") tmp))
                  (call-with-output-file p (lambda (port) (display text port)))
                  p))))
        (create-directory* tmp)
        (unwind-protect
          (begin
            ;; 1. Pure nested begin + declare + load-module preserves exact order.
            (check (extract-pure-loader-deps
                    (write-scm "pure1"
                      "(declare (block) (standard-bindings))\n(begin (begin (load-module \"std/a\") (load-module \"std/b\")) (load-module \"std/c~0\"))\n"))
                   => '("std/a" "std/b" "std/c~0"))
            ;; 2. Empty begin with declare is pure with empty dep list.
            (check (extract-pure-loader-deps
                    (write-scm "pure-empty"
                      "(declare (block))\n(begin)\n"))
                   => '())
            ;; 3. Impure forms MUST be rejected (#f): define, c-declare, non-string,
            ;;    extra args, empty file, syntax error.
            (check (extract-pure-loader-deps
                    (write-scm "impure-def"
                      "(declare (block))\n(begin (load-module \"std/a\") (define x 1))\n"))
                   => #f)
            (check (extract-pure-loader-deps
                    (write-scm "impure-c"
                      "(c-declare \"int x;\")\n(load-module \"std/a\")\n"))
                   => #f)
            (check (extract-pure-loader-deps
                    (write-scm "impure-sym"
                      "(load-module std/a)\n"))
                   => #f)
            (check (extract-pure-loader-deps
                    (write-scm "impure-arity"
                      "(load-module \"std/a\" \"extra\")\n"))
                   => #f)
            (check (extract-pure-loader-deps
                    (write-scm "empty-file" ""))
                   => #f)
            (check (extract-pure-loader-deps
                    (write-scm "bad-syntax" "(begin (load-module \"std/a\""))
                   => #f))
          (when (file-exists? tmp)
            (delete-file-or-directory tmp #t)))))
    (test-case "eval-syntax* fast path binds runtime __compile-top and __compile-top-source cleanly"
      ;; Regression check: core.ss must resolve __compile-top, __compile-top-source,
      ;; and __eval-import in namespace #f (not undefined gx#...) so eval-syntax*
      ;; genuinely takes core-fast-eval! rather than falling through to ##eval.
      ;; (%#module fast-eval-sentinel) is accepted by core-fast-eval-ignored? but
      ;; rejected by __compile-top (syntax-local-e fails), making this strictly falsifiable.
      ;; Including an already-loaded module context in (%#import ...) also exercises
      ;; the direct __eval-import binding inside core-fast-eval!.
      (let* ((loaded-mod (import-module ':gerbil/runtime/init))
             (sentinel `(%#begin (%#module fast-eval-sentinel)
                                 (%#import ,loaded-mod)))
             (ran-compile? #f)
             (real-top __compile-top)
             (real-top-src __compile-top-source))
        (parameterize ((current-expander-eval ##eval)
                       (current-expander-compile real-top))
          (check (gx#eval-syntax* sentinel) => #!void))
        (parameterize ((current-expander-eval ##eval)
                       (current-expander-compile real-top-src))
          (check (gx#eval-syntax* sentinel) => #!void))
        ;; Custom compiler must still be invoked (fast path must not hijack custom compilers).
        (parameterize ((current-expander-eval ##eval)
                       (current-expander-compile (lambda (s)
                                                   (set! ran-compile? #t)
                                                   '(quote #!void))))
          (gx#eval-syntax* '(%#begin (%#declare (block))))
          (check ran-compile? => #t))))
    (test-case "parallel compile-exe cleanup and multi-file gxc -exe macro barrier"
      (let* ((tmp (make-temporary-file-name "parallel-exe-test"))
             (libdir (path-expand "lib" tmp))
             (srcdir (path-expand "src" tmp))
             (gxc-bin (path-expand "~~bin/gxc"))
             (saved-lp (load-path)))
        (create-directory* libdir)
        (create-directory* srcdir)
        (add-load-path! libdir)
        (unwind-protect
          (begin
            ;; 1. Multi-file CLI `gxc -O -exe` must enforce the per-file barrier
            ;;    so muse.ss sees mdef.ss's compiled syntax module, remain quiet
            ;;    without -V, and build a working executable.
            (let ((mdef (path-expand "mdef.ss" srcdir))
                  (muse (path-expand "muse.ss" srcdir))
                  (goodbin (path-expand "good-bin" tmp))
                  (badbin (path-expand "bad-link-bin" tmp)))
              (call-with-output-file mdef
                (lambda (p)
                  (display "package: trackb-test\n(export #t)\n(defrule (double-val x) (+ x x))\n(def (base-val) 21)\n" p)))
              (call-with-output-file muse
                (lambda (p)
                  (display "package: trackb-test\n(import :trackb-test/mdef)\n(export main)\n(def (main . _) (displayln (double-val (base-val))))\n" p)))
              (when (file-exists? gxc-bin)
                (let* ((base-env (map (lambda (e) (string-append (car e) "=" (cdr e)))
                                      (filter (lambda (e) (not (string=? (car e) "GERBIL_LOADPATH")))
                                              (get-environment-variables))))
                       (env (cons (string-append "GERBIL_LOADPATH=" libdir) base-env))
                       (proc (open-process [path: gxc-bin
                                            arguments: ["-O" "-exe" "-o" goodbin "-d" libdir mdef muse]
                                            environment: env
                                            stdout-redirection: #t
                                            stderr-redirection: #f]))
                       (gxc-out (read-line proc #f))
                       (st (process-status proc)))
                  (close-port proc)
                  (check st => 0)
                  (check gxc-out => "")
                  (check (file-exists? goodbin) => #t)
                  (let* ((run (open-process [path: goodbin
                                             stdout-redirection: #t
                                             stderr-redirection: #t]))
                         (out (read-line run))
                         (rst (process-status run)))
                    (close-port run)
                    (check rst => 0)
                    (check out => "42"))))
              ;; 2. Failing parallel compile-exe must clean up its private .objects
              ;;    temp directory cleanly (zero leaked temp dirs or stderr noise).
              (let ((diag (call-with-output-string
                            (lambda (errp)
                              (parameterize ((current-output-port (open-output-string))
                                             (current-error-port errp)
                                             (current-expander-context (make-top-context)))
                                (check-exception
                                 (begin
                                   (compile-module muse [output-dir: libdir invoke-gsc: #f optimize: #t])
                                   (compile-exe muse [output-dir: libdir
                                                      output-file: badbin
                                                      invoke-gsc: #t
                                                      parallel: #t
                                                      gsc-options: ["-ld-options" "-lnonexistent_gerbil_trackb_lib"]])
                                   (execute-pending-compile-jobs!))
                                 true))))))
                (check (> (string-length diag) 0) => #t)
                (check (file-exists? badbin) => #f)
                (check (file-exists? (string-append badbin "__exe.scm.objects")) => #f))))
          (begin
            (set-load-path! saved-lp)
            (when (file-exists? tmp)
              (delete-file-or-directory tmp #t))))))
    (test-case "declarative ssxi loader equivalence, fallback atomicity, and fixpoint tracker"
      (let* ((tmp (make-temporary-file-name "ssxi-decl-test"))
             (builtin-path (gx#core-resolve-library-module-path ':gerbil/builtin.ssxi.ss))
             (table-path (gx#core-resolve-library-module-path ':gerbil/runtime/table.ssxi.ss))
             (info-fast (gxc#make-optimizer-info))
             (info-ref  (gxc#make-optimizer-info)))
        (create-directory* tmp)
        (unwind-protect
          (begin
            ;; 1. Fast declarative loader must populate optimizer-info identically
            ;;    to full import-module on builtin.ssxi.ss and a generated .ssxi.ss.
            (parameterize ((gxc#current-compile-optimizer-info info-fast))
              (check (gxc#optimizer-load-declarative-ssxi! builtin-path) => #t)
              (check (gxc#optimizer-load-declarative-ssxi! table-path) => #t))
            (parameterize ((gxc#current-compile-optimizer-info info-ref))
              (gx#import-module builtin-path #t #t)
              (gx#import-module table-path #t #t))
            (check (hash-length (gxc#optimizer-info-type info-fast))
                   => (hash-length (gxc#optimizer-info-type info-ref)))
            (check (hash-length (gxc#optimizer-info-classes info-fast))
                   => (hash-length (gxc#optimizer-info-classes info-ref)))
            (check (hash-length (gxc#optimizer-info-methods info-fast))
                   => (hash-length (gxc#optimizer-info-methods info-ref)))
            (hash-for-each
             (lambda (k v)
               (check (equal? v (hash-get (gxc#optimizer-info-type info-ref) k)) => #t))
             (gxc#optimizer-info-type info-fast))
            (hash-for-each
             (lambda (k v)
               (when (symbol? k)
                 (check (equal? (struct->list v)
                                (struct->list (hash-get (gxc#optimizer-info-classes info-ref) k)))
                        => #t)))
             (gxc#optimizer-info-classes info-fast))

            ;; 2. Two-phase validation must perform ZERO mutations before returning #f
            ;;    when a file contains a non-declarative trailing form, so fallback to
            ;;    import-module succeeds without duplicate-method errors.
            (let ((mixed-file (path-expand "mixed.ssxi.ss" tmp))
                  (info-mixed (gxc#make-optimizer-info)))
              (call-with-output-file mixed-file
                (lambda (p)
                  (display "prelude: :gerbil/compiler/ssxi\npackage: test\n(begin\n" p)
                  (display "  (declare-class test#Box::t (@class test#Box::t () (test#Box::t t::t) (val) (val) #f #t #f #f #f #f))\n" p)
                  (display "  (declare-method test#Box::t show test#box-show #f)\n" p)
                  (display "  (def __custom_marker 1))\n" p)))
              (parameterize ((gxc#current-compile-optimizer-info info-mixed)
                             (gxc#current-compile-output-dir tmp))
                (check (gxc#optimizer-load-declarative-ssxi! mixed-file) => #f)
                (check (hash-length (gxc#optimizer-info-classes info-mixed)) => 0)
                (check (hash-length (gxc#optimizer-info-methods info-mixed)) => 0)
                ;; Full fallback via optimizer-import-ssxi-by-id must succeed cleanly.
                (check (not (not (gxc#optimizer-import-ssxi-by-id 'mixed))) => #t)
                (check (not (not (hash-get (gxc#optimizer-info-classes info-mixed) 'test#Box::t))) => #t)))

            ;; 3. O(1) fixpoint change tracker must detect canonical changes and NOT
            ;;    diverge on freshly allocated structurally equivalent !nullable-type.
            (parameterize ((gxc#current-compile-optimizer-info info-fast)
                           (gxc#current-compile-local-type (make-hash-table-eq)))
              (let ((changed? (box #f))
                    (t1 (gxc#nullable-type (gxc#optimizer-resolve-class 'test 'fixnum::t)))
                    (t2 (gxc#nullable-type (gxc#optimizer-resolve-class 'test 'fixnum::t))))
                (parameterize ((gxc#current-compile-type-changed? changed?))
                  (gxc#optimizer-declare-type! 'test#local-x t1 #t)
                  (check (unbox changed?) => #t)
                  (set-box! changed? #f)
                  (gxc#optimizer-declare-type! 'test#local-x t2 #t)
                  (check (unbox changed?) => #f)))))
          (when (file-exists? tmp)
            (delete-file-or-directory tmp #t)))))
    (test-case "stage1 builtin-static and bundle-only classification"
      (check (builtin-static-rel? "gerbil/runtime" #f) => #t)
      (check (builtin-static-rel? "gerbil/runtime/mop~0" #f) => #t)
      (check (builtin-static-rel? "gerbil/compiler/driver~0" #f) => #t)
      (check (builtin-static-rel? "gerbil/runtime/util~1" #t) => #f)
      (check (builtin-static-rel? "gerbil/runtime-extra" #f) => #f)
      (check (builtin-static-rel? "gerbil/core/sugar~0" #f) => #f)
      (check (bundle-only-gerbil-rel? "gerbil/core" #f) => #t)
      (check (bundle-only-gerbil-rel? "gerbil/core/contract~10" #t) => #t)
      (check (bundle-only-gerbil-rel? "gerbil/base" #f) => #t)
      (check (bundle-only-gerbil-rel? "gerbil/compiler/ssxi~1" #t) => #t)
      (check (bundle-only-gerbil-rel? "gerbil/compiler/driver~0" #f) => #f)
      (check (bundle-only-gerbil-rel? "gerbil/polydactyl" #f) => #f)
      (check (bundle-only-gerbil-rel? "gerbil/tools/gxtest~0" #f) => #f)
      ;; load-scheme and load-module on raw Gambit .scm containing (declare ...)
      ;; must bypass Gerbil expansion cleanly even when the expander is hooked.
      (let* ((tmp (create-temporary-directory))
             (scm (path-expand "raw_scheme_mod.scm" tmp)))
        (unwind-protect
          (begin
            (call-with-output-file scm
              (lambda (p)
                (display "(declare (block) (standard-bindings))\n(define __gerbil_test_raw_scm_val 4242)\n" p)))
            (check (string? (load-scheme scm)) => #t)
            (check (eval '__gerbil_test_raw_scm_val) => 4242))
          (when (file-exists? tmp)
            (delete-file-or-directory tmp #t)))))
    (test-case "fast hash constructors and expander fast-eval"
      ;; 1. Fast hash constructors preserve exact HashTable semantics and fallback options.
      (let ((h0 (make-hash-table-eq))
            (h4 (make-hash-table-eq size: 4))
            (h0-fallback (make-hash-table-eq size: 0))
            (hw (make-hash-table-eq weak-keys: #t))
            (hsym (make-hash-table-symbolic size: 4))
            (hstr (make-hash-table-string size: 4))
            (heqv (make-hash-table-eqv size: 4))
            (himm (make-hash-table-immediate size: 4)))
        (for-each (lambda (h) (check (hash-table? h) => #t))
                  [h0 h4 h0-fallback hw hsym hstr heqv himm])
        (hash-put! h4 'k 99)
        (check (hash-get h4 'k) => 99)
        (hash-put! hsym 'sym 7)
        (check (hash-get hsym 'sym) => 7)
        (hash-put! hstr "abc" 11)
        (check (hash-get hstr "abc") => 11)
        (hash-put! heqv 12345 13)
        (check (hash-get heqv 12345) => 13)
        (hash-put! himm 42 17)
        (check (hash-get himm 42) => 17))
      ;; 2. Expander fast-eval executes %#quote, %#ref, %#call, sequential %#begin
      ;;    and never double-executes side effects when falling back on unbound refs.
      (begin
        (eval '(begin
                 (define __trackf_test_val 123)
                 (define __trackf_eff_box (box 0))
                 (define (__trackf_bump!)
                   (set-box! __trackf_eff_box (+ (unbox __trackf_eff_box) 1))
                   10)))
        (check (gx#eval-syntax* '(%#quote (1 2 3))) => '(1 2 3))
        (check (gx#eval-syntax* '(%#ref __trackf_test_val)) => 123)
        (check (gx#eval-syntax* '(%#call (%#ref +) (%#call (%#ref __trackf_bump!)) (%#ref __trackf_test_val)))
               => 133)
        (check (unbox (eval '__trackf_eff_box)) => 1)
        ;; Calling with an unbound second argument must fall back before fast-eval
        ;; runs __trackf_bump!, so __trackf_bump! runs at most once (never twice).
        (check-exception
         (gx#eval-syntax* '(%#call (%#ref +)
                                   (%#call (%#ref __trackf_bump!))
                                   (%#ref __trackf_no_such_unbound_sym_999__)))
         true)
        (check (<= (unbox (eval '__trackf_eff_box)) 2) => #t)
        ;; Non-procedure call head must raise via fallback, not succeed.
        (check-exception
         (gx#eval-syntax* '(%#call (%#ref __trackf_test_val) (%#quote 1)))
         true)
        ;; Sequential %#begin must make newly defined globals visible to later subforms.
        (check (gx#eval-syntax* '(%#begin
                                  (%#define-values (__trackf_seq_v) (%#quote 77))
                                  (%#ref __trackf_seq_v)))
               => 77)))
    (test-case "stage0 build0-lib classification, LPT ordering, and fail-fast worker pool"
      (let ((lib (path-expand "src/build/build0-lib.scm" (current-directory))))
        (when (file-exists? lib)
          (load-scheme lib)
          (let* ((tmp (create-temporary-directory))
                 (pure1 (path-expand "pure_loader.scm" tmp))
                 (code1 (path-expand "real_mod~0.scm" tmp))
                 (phi1  (path-expand "macro_mod~1.scm" tmp))
                 (bad1  (path-expand "broken~1.scm" tmp)))
            (unwind-protect
              (begin
                (call-with-output-file pure1
                  (lambda (p)
                    (display "(declare (block) (standard-bindings))\n(begin (begin (load-module \"gerbil/runtime/gambit\")) (load-module \"gerbil/runtime/util~0\"))\n" p)))
                (call-with-output-file code1
                  (lambda (p)
                    (display "(declare (block))\n(define __stage0_test_a 1)\n" p)))
                (call-with-output-file phi1
                  (lambda (p)
                    (display "(declare (block))\n(define __stage0_test_b (make-string 200 #\\a))\n" p)))
                (call-with-output-file bad1
                  (lambda (p)
                    (display "(declare (block))\n(define __stage0_broken (unterminated\n" p)))
                (check ((eval 'pure-loader-scm?) pure1) => #t)
                (check ((eval 'pure-loader-scm?) code1) => #f)
                (check ((eval 'pure-loader-scm?) phi1) => #f)
                (check ((eval 'phi-scm?) code1) => #f)
                (check ((eval 'phi-scm?) phi1) => #t)
                (check ((eval 'phi-scm?) pure1) => #f)
                ;; LPT ordering puts larger file first.
                (check (car ((eval 'sort-by-size-desc) [code1 phi1])) => phi1)
                ;; Persistent worker pool compiles valid files and fails fast on broken input.
                ((eval 'parallel-compile-stage0)
                 [phi1 code1]
                 (lambda (modf) (cons '() (if ((eval 'phi-scm?) modf) "-O0" ""))))
                (check (file-exists? (path-expand "real_mod~0.o1" tmp)) => #t)
                (check (file-exists? (path-expand "macro_mod~1.o1" tmp)) => #t)
                (check-exception
                 ((eval 'parallel-compile-stage0)
                  [bad1]
                  (lambda (_) (cons '() "")))
                 true))
              (when (file-exists? tmp)
                (delete-file-or-directory tmp #t)))))))
    (test-case "fast syntax dispatch and loader dir-normalization cache invariants"
      ;; 1. Fast stx-e, syntax-e, stx-apply-mark, stx-wrap, stx-rewrap, stx-unwrap, syntax->datum
      (let* ((m1 (gx#make-expander-mark #f #f 0 #f))
             (m2 (gx#make-expander-mark #f #f 0 #f))
             (q  (gx#make-syntax-quote 'sealed #f #f []))
             (w1 (gx#stx-apply-mark 'foo m1))
             (w2 (gx#stx-apply-mark w1 m1))
             (wp (gx#stx-wrap '(a b) [m1 m2]))
             (wr (gx#stx-rewrap 'bar [m1 m2])))
        ;; Identical mark cancels; syntax-quote stays sealed.
        (check (gx#stx-e w1) => 'foo)
        (check w2 => 'foo)
        (check (gx#stx-apply-mark q m1) => q)
        (check (gx#syntax->datum wp) => '(a b))
        (check (gx#stx-e (gx#stx-car wp)) => 'a)
        (check (gx#stx-e wr) => 'bar)
        (check (gx#identifier-wrap? (gx#stx-unwrap wr)) => #t))
      ;; 2. Relative load-path dirs must NEVER be cached across cwd changes;
      ;;    absolute dirs are cached and invalidated by set-load-path!.
      (let* ((tmp (create-temporary-directory))
             (d1  (path-expand "dir1" tmp))
             (d2  (path-expand "dir2" tmp))
             (r1  (path-expand "sub" d1))
             (r2  (path-expand "sub" d2))
             (saved-cwd (current-directory))
             (saved-lp (load-path)))
        (unwind-protect
          (begin
            (create-directory* r1)
            (create-directory* r2)
            (let* ((snap0 (##vector-ref __norm-dir-cell 0))
                   (n-abs (__normalize-load-dir d1))
                   (snap1 (##vector-ref __norm-dir-cell 0)))
              (check (string-suffix? "/" n-abs) => #t)
              (check (hash-key? snap1 d1) => #t)
              ;; CoW: publishing a new entry must not mutate prior snapshots
              (check (eq? snap0 snap1) => #f)
              (check (hash-key? snap0 d1) => #f))
            (current-directory d1)
            (let ((n-rel1 (__normalize-load-dir "sub")))
              (check (hash-key? (##vector-ref __norm-dir-cell 0) "sub") => #f)
              (current-directory d2)
              (let ((n-rel2 (__normalize-load-dir "sub")))
                (check (equal? n-rel1 n-rel2) => #f)
                (check (hash-key? (##vector-ref __norm-dir-cell 0) "sub") => #f)))
            (set-load-path! saved-lp)
            (check (hash-length (##vector-ref __norm-dir-cell 0)) => 0))
          (current-directory saved-cwd)
          (set-load-path! saved-lp)
          (when (file-exists? tmp)
            (delete-file-or-directory tmp #t)))))
    (test-case "modular contract facade and submodule re-exports"
      (check (bundle-only-gerbil-rel? "gerbil/core/contract/typed-class~1" #t) => #t)
      (check (bundle-only-gerbil-rel? "gerbil/core/contract/typed-proc~1" #t) => #t)
      (check (bundle-only-gerbil-rel? "gerbil/core/contract/interface~1" #t) => #t)
      (check (module-context? (gx#import-module ':gerbil/core/contract)) => #t)
      (check (module-context? (gx#import-module '(:gerbil/core/contract Interface))) => #t)
      (check (module-context? (gx#import-module '(:gerbil/core/contract TypedDefinitions))) => #t)
      (check (module-context? (gx#import-module '(:gerbil/core/contract Signature))) => #t)
      (check (module-context? (gx#import-module '(:gerbil/core/contract TypedProc))) => #t)
      (check (module-context? (gx#import-module '(:gerbil/core/contract TypedClass))) => #t))
    (test-case "wait-free CoW expander-mark-subst snapshot immutability"
      (let* ((ctx (make-top-context 'subst-cow-test))
             (mark (make-expander-mark #f ctx 0 'subst-cow))
             (gs (gensym 'cow-key)))
        (check (core-expander-mark-subst-snapshot mark) => #f)
        (parameterize ((current-expander-context ctx)
                       (current-expander-marks (list mark))
                       (current-expander-phi 0))
          (core-bind! (cons 'alpha mark) (make-runtime-binding 'alpha 'alpha 0))
          (let ((snap1 (core-expander-mark-subst-snapshot mark)))
            (check (hash-table? snap1) => #t)
            (check (symbol? (hash-get snap1 'alpha)) => #t)
            (core-bind! (cons gs mark) (make-runtime-binding gs gs 0))
            (let ((snap2 (core-expander-mark-subst-snapshot mark)))
              (check (eq? snap1 snap2) => #f)
              ;; Prior snapshot must remain completely immutable across new bindings.
              (check (hash-key? snap1 gs) => #f)
              (check (symbol? (hash-get snap2 'alpha)) => #t)
              (check (symbol? (hash-get snap2 gs)) => #t)
              (check (eq? (hash-get snap1 'alpha) (hash-get snap2 'alpha)) => #t)))
          ;; Concurrent writers and wait-free readers across 8 threads
          (let* ((wkeys (map (lambda (i) (string->symbol (string-append "ck-" (number->string i))))
                             (iota 32)))
                 (barrier (make-barrier 8))
                 (threads
                  (map (lambda (tid)
                         (spawn
                          (lambda ()
                            (barrier-post! barrier)
                            (barrier-wait! barrier)
                            (if (fx< tid 4)
                              (let ((wctx (make-top-context 'subst-cow-w)))
                                (for-each
                                 (lambda (k)
                                   (parameterize ((current-expander-context wctx)
                                                  (current-expander-marks (list mark))
                                                  (current-expander-phi 0))
                                     (core-bind! (cons k mark) (make-runtime-binding k k 0))))
                                 wkeys))
                              (let lp ((i 0))
                                (when (fx< i 2000)
                                  (let ((a (core-expander-mark-subst-ref mark 'alpha))
                                        (g (core-expander-mark-subst-ref mark gs)))
                                    (unless (and (symbol? a) (symbol? g))
                                      (error "lost committed expander-mark-subst binding" a g)))
                                  (lp (fx1+ i))))))))
                       (iota 8))))
            (for-each thread-join! threads)
            (for-each (lambda (k)
                        (check (symbol? (core-expander-mark-subst-ref mark k)) => #t))
                      wkeys)))))
    (test-case "wait-free CoW loader shared and companion bundle cells"
      (let* ((s-snap (##vector-ref __shared-bundles-cell 0))
             (c-snap (##vector-ref __companion-bundles-cell 0)))
        (check (hash-table? s-snap) => #t)
        (check (hash-table? c-snap) => #t)
        (check (eq? s-snap __shared-bundles) => #t)
        (check (eq? c-snap __companion-bundles) => #t)
        (let* ((tmp-dir (make-temporary-file-name "bundle-cow.dir"))
               (norm (string-append tmp-dir "/")))
          (unwind-protect
            (begin
              (create-directory* tmp-dir)
              (let ((res (__get-dir-bundle norm))
                    (s-after (##vector-ref __shared-bundles-cell 0)))
                (check res => #f)
                (check (eq? s-snap s-after) => #f)
                (check (hash-key? s-snap norm) => #f)
                (check (hash-get s-after norm) => 'absent)
                (check (eq? s-after __shared-bundles) => #t)))
            (when (file-exists? tmp-dir)
              (delete-file-or-directory tmp-dir #t))))))
    (test-case "wait-free CoW loader __modules-ready-cell and __modstate-ready-cell"
      (let ((msnap (##vector-ref __modules-ready-cell 0)))
        (check (hash-table? msnap) => #t)
        (check (hash-get msnap "gerbil/runtime/util") => 'builtin)
        ;; Never publish transient 'loading or error tuples into ready cell
        (check-exception (load-module "nonexistent/module/for/cow/test") true)
        (check (hash-key? (##vector-ref __modules-ready-cell 0) "nonexistent/module/for/cow/test") => #f)
        ;; CoW remove clones cleanly without mutating old snapshot
        (let* ((cell (vector (make-hash-table-string)))
               (s1 (__string-table-cow-put! cell "demo/a" "/tmp/a.o1"))
               (s2 (__string-table-cow-remove! cell "demo/a")))
          (check (hash-get s1 "demo/a") => "/tmp/a.o1")
          (check (hash-key? s2 "demo/a") => #f)
          (check (eq? s1 s2) => #f)))
      ;; __modstate-ready-cell stores id -> (ctx . result) and checks pointer eq?
      (let* ((ctx (gx#import-module ':gerbil/runtime/util #f #t))
             (_ (__eval-import ctx))
             (rsnap (##vector-ref __modstate-ready-cell 0))
             (entry (hash-get rsnap (gx#expander-context-id ctx))))
        (check (pair? entry) => #t)
        (check (eq? (car entry) ctx) => #t)))
    (test-case "wait-free CoW class-meta precedence list snapshot"
      (let* ((kinfo (gx#syntax-local-value (gx#core-quote-syntax ':fixnum)))
             (cpl (!class-precedence-list kinfo))
             (entry (hash-get (##vector-ref __class-meta-cpl-cell 0) 'fixnum)))
        (check (pair? cpl) => #t)
        (check (pair? entry) => #t)
        (check (eq? (car entry) kinfo) => #t)
        (check (eq? (cdr entry) cpl) => #t)))
    (test-case "lifted -O case-lambda and opt-lambda not-interrupts-enabled dispatch propagation"
      (let* ((tmp (create-temporary-directory))
             (src (path-expand "lifted_nointr.ss" tmp))
             (out (path-expand "lifted_nointr~0.scm" tmp)))
        (unwind-protect
          (begin
            (call-with-output-file src
              (lambda (p)
                (display
                 "(export f-opt f-case f-mixed)\n(def (f-opt (x : :fixnum) (y : :fixnum := 2)) => :fixnum (declare (not interrupts-enabled)) (fx+ x y))\n(def f-case (case-lambda ((x) (declare (not interrupts-enabled)) (fx+ x 1)) ((x y) (declare (not interrupts-enabled)) (fx+ x y))))\n(def f-mixed (case-lambda ((x) (declare (not interrupts-enabled)) (fx+ x 1)) ((x y) (fx+ x y))))\n"
                 p)))
            (compile-module src [output-dir: tmp invoke-gsc: #f optimize: #t])
            (let* ((forms (call-with-input-file out read-all))
                   (defs (make-hash-table-eq)))
              (let walk ((e forms))
                (when (pair? e)
                  (if (and (eq? (car e) 'define) (pair? (cdr e)) (symbol? (cadr e)) (pair? (cddr e)))
                    (hash-put! defs (cadr e) (caddr e))
                    (begin (walk (car e)) (walk (cdr e))))))
              (let ((has-nointr?
                     (lambda (sym)
                       (let ((lam (hash-get defs sym)))
                         (and (pair? lam) (eq? (car lam) 'lambda)
                              (pair? (cddr lam))
                              (equal? (caddr lam) '(declare (not interrupts-enabled))))))))
                (check (has-nointr? 'lifted_nointr#f-opt) => #t)
                (check (has-nointr? 'lifted_nointr#__f-opt) => #t)
                (check (has-nointr? 'lifted_nointr#f-case) => #t)
                (check (has-nointr? 'lifted_nointr#f-mixed) => #f))))
          (when (file-exists? tmp)
            (delete-file-or-directory tmp #t)))))))

(def compiler-builtins-test
  (test-suite "compiler builtins support"
    (test-case "builtins"
      (must-compile-and-execute "compiler-test-support/builtins.ss"))
    (test-case "builtins (bad)"
      ;; TODO: add plenty of bad cases at for lots of builtins --
      ;; at least for each general shape of builtin type, an example of bad use.
      (must-not-compile "compiler-test-support/with-output-bad.ss"))))

(def compiler-smp-executor-test
  (test-suite "compiler SMP executor pool invariants"
    (test-case "DAG fanout, failure propagation, and worker async-abort drain"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (njobs (fx* 2 cores)))
        ;; A. Clean DAG: root completes before all 2*cores dependents
        (let ((mx (make-mutex 'compiler-dag-test))
              (root-done? #f)
              (dep-ok 0))
          (let ((root (gxc#add-compile-job!
                       (lambda ()
                         (thread-sleep! 0.01)
                         (with-lock mx (lambda () (set! root-done? #t))))
                       'smp-dag-root)))
            (let lp ((i 0))
              (when (fx< i njobs)
                (gxc#add-compile-job!
                 (lambda ()
                   (with-lock mx
                     (lambda ()
                       (unless root-done?
                         (error "dependent ran before root completed"))
                       (set! dep-ok (fx+ dep-ok 1)))))
                 `(smp-dag-dep ,i)
                 [root])
                (lp (fx+ i 1)))))
          (gxc#execute-pending-compile-jobs!)
          (check root-done? => #t)
          (check dep-ok => njobs))
        ;; B. Root failure propagates: dependents never execute body & close! raises root error
        (let ((dep-ran (box 0))
              (sentinel (gensym 'compile-root-fail)))
          (let ((root (gxc#add-compile-job!
                       (lambda () (raise sentinel))
                       'smp-fail-root)))
            (let lp ((i 0))
              (when (fx< i njobs)
                (gxc#add-compile-job!
                 (lambda () (set-box! dep-ran (fx+ (unbox dep-ran) 1)))
                 `(smp-fail-dep ,i)
                 [root])
                (lp (fx+ i 1)))))
          (check-exception (gxc#execute-pending-compile-jobs!) (cut eq? <> sentinel))
          (check (unbox dep-ran) => 0))
        ;; C. Async abort on an active compile worker must NOT leak `active` or hang close!
        (let ((started (make-barrier 2))
              (victim-box (box #f))
              (abort-tag (gensym 'compile-worker-abort))
              (dep-ran (box 0)))
          (let ((root (gxc#add-compile-job!
                       (lambda ()
                         (set-box! victim-box (current-thread))
                         (barrier-post! started)
                         (thread-sleep! 5.0))
                       'smp-abort-root)))
            (gxc#add-compile-job!
             (lambda () (set-box! dep-ran 1))
             'smp-abort-dep
             [root])
            (barrier-post! started)
            (barrier-wait! started)
            (let ((victim (unbox victim-box)))
              (with-catch void
                (lambda ()
                  (##thread-intr! victim #t (lambda () (raise abort-tag))))))
            (let ((t0 (##current-time-point)))
              (check-exception (gxc#execute-pending-compile-jobs!)
                               (lambda (e) (or (eq? e abort-tag)
                                               (eq? e 'compile-worker-aborted))))
              (check (< (- (##current-time-point) t0) 2.5) => #t))
            (check (unbox dep-ran) => 0))))

    (test-case "rest-arg kw-lambda method specializer and 12-VP atomic specializer invocation"
      (let* ((tmp (create-temporary-directory))
             (libdir (path-expand "lib" tmp))
             (src (path-expand "m22spec.ss" tmp))
             (saved-lp (load-path)))
        (create-directory* libdir)
        (add-load-path! libdir)
        (unwind-protect
          (begin
            (call-with-output-file src
              (lambda (p)
                (display #<<END
package: m22-spec-test
(import :std/sync/barrier)
(export run-m22-spec-test)
(defclass M22Box (base) final: #t)
(defmethod {compute M22Box}
  (lambda (self x scale: (scale 1) . rest)
    (+ (* (+ (M22Box-base self) x) scale) (apply + rest))))
(def (invoke-box (b : M22Box) x)
  {compute b x scale: 3 1 2 3})
(def (run-m22-spec-test)
  (let* ((b (make-M22Box 10))
         (n 12)
         (bar (make-barrier (+ n 1)))
         (ws (map (lambda (i)
                    (spawn (lambda ()
                             (barrier-post! bar)
                             (barrier-wait! bar)
                             (let lp ((k 0) (s 0))
                               (if (< k 200)
                                 (lp (+ k 1) (+ s (invoke-box b 5)))
                                 s)))))
                  (iota n))))
    (barrier-post! bar)
    (barrier-wait! bar)
    (apply + (map (lambda (th) (thread-join! th 10.0 0)) ws))))
END
                         p)))
            (compile-module src [output-dir: libdir invoke-gsc: #t optimize: #t])
            (execute-pending-compile-jobs!)
            (let ((res (eval '(begin (import :m22-spec-test/m22spec) (run-m22-spec-test)))))
              ;; (10 + 5) * 3 + (1 + 2 + 3) = 51; 12 * 200 * 51 = 122400
              (check res => 122400)))
          (begin
            (set-load-path! saved-lp)
            (when (file-exists? tmp)
              (delete-file-or-directory tmp #t))))))

    (test-case "setf-macro, :ratnum/contract/kw-default fixes, import-set-template phase & 80-arm optimize-match"
      (let* ((tmp (create-temporary-directory))
             (libdir (path-expand "lib" tmp))
             (mod-c (path-expand "m23-c.ss" tmp))
             (mod-b (path-expand "m23-b.ss" tmp))
             (mod-a (path-expand "m23-a.ss" tmp))
             (mod-m (path-expand "m23-m.ss" tmp))
             (mod-bad (path-expand "m23-bad.ss" tmp))
             (saved-lp (load-path)))
        (create-directory* libdir)
        (add-load-path! libdir)
        (unwind-protect
          (begin
            ;; Modules C (runtime target via for-template), B (phase-0 only of A), A (macro exporter)
            (call-with-output-file mod-c
              (lambda (p)
                (display "package: m23-phase\n(export c-rt)\n(def (c-rt x) (+ x 100))\n" p)))
            (call-with-output-file mod-b
              (lambda (p)
                (display "package: m23-phase\n(export b-only)\n(def (b-only x) (+ x 1))\n" p)))
            (call-with-output-file mod-a
              (lambda (p)
                (display #<<END
package: m23-phase
(import (only-in :m23-phase/m23-b b-only)
        (for-template (only-in :m23-phase/m23-c c-rt)))
(export emit-c-rt)
(def (emit-c-rt x)
  (b-only 0)
  (with-syntax ((x x))
    #'(c-rt x)))
END
                         p)))
            (call-with-output-file mod-m
              (lambda (p)
                (display #<<END
package: m23-phase
(import (for-syntax :m23-phase/m23-a))
(export run-m23-compiler-test)
(defsyntax (use-c stx)
  (syntax-case stx ()
    ((_ x) (emit-c-rt #'x))))
;; setf-macro test (fixed #'setf-id typo in more-sugar.ss)
(defsyntax my-box-val
  (make-setf-macro
   (lambda (stx)
     (syntax-case stx ()
       ((_ (_ b) v) #'(set-box! b v))))))
;; def/c keyword default with contract (fixed signature-arguments-out / check-signature-spec!)
(def/c (kw-typed-fn (a : :fixnum) k: (k 10 : :fixnum)) => :fixnum
  (+ a k))
;; :ratnum system class contract (fixed :subgtyped -> :subtyped in mop.ss)
(def/c (rat-id (r : :ratnum)) => :ratnum r)
;; 80-clause match exercising incremental optimize-match-fold-basic-blocks + ast-repr-equal?
(def (big-match x)
  (match x
    ((vector 'k0 v) (+ v 0)) ((vector 'k1 v) (+ v 1)) ((vector 'k2 v) (+ v 2)) ((vector 'k3 v) (+ v 3))
    ((vector 'k4 v) (+ v 4)) ((vector 'k5 v) (+ v 5)) ((vector 'k6 v) (+ v 6)) ((vector 'k7 v) (+ v 7))
    ((vector 'k8 v) (+ v 8)) ((vector 'k9 v) (+ v 9)) ((vector 'k10 v) (+ v 10)) ((vector 'k11 v) (+ v 11))
    ((vector 'k12 v) (+ v 12)) ((vector 'k13 v) (+ v 13)) ((vector 'k14 v) (+ v 14)) ((vector 'k15 v) (+ v 15))
    ((vector 'k16 v) (+ v 16)) ((vector 'k17 v) (+ v 17)) ((vector 'k18 v) (+ v 18)) ((vector 'k19 v) (+ v 19))
    ((vector 'k20 v) (+ v 20)) ((vector 'k21 v) (+ v 21)) ((vector 'k22 v) (+ v 22)) ((vector 'k23 v) (+ v 23))
    ((vector 'k24 v) (+ v 24)) ((vector 'k25 v) (+ v 25)) ((vector 'k26 v) (+ v 26)) ((vector 'k27 v) (+ v 27))
    ((vector 'k28 v) (+ v 28)) ((vector 'k29 v) (+ v 29)) ((vector 'k30 v) (+ v 30)) ((vector 'k31 v) (+ v 31))
    ((vector 'k32 v) (+ v 32)) ((vector 'k33 v) (+ v 33)) ((vector 'k34 v) (+ v 34)) ((vector 'k35 v) (+ v 35))
    ((vector 'k36 v) (+ v 36)) ((vector 'k37 v) (+ v 37)) ((vector 'k38 v) (+ v 38)) ((vector 'k39 v) (+ v 39))
    (_ -1)))
(def (run-m23-compiler-test)
  (let ((b (box 1)))
    (set! (my-box-val b) 77)
    (list (use-c 5)
          (unbox b)
          (kw-typed-fn 3)
          (kw-typed-fn 3 k: 20)
          (rat-id 1/3)
          (big-match #(k39 100))
          (big-match #(miss 0)))))
END
                         p)))
            ;; Invalid case-lambda/c arg-2 type must fail compilation (fixed check-signature-spec!)
            (call-with-output-file mod-bad
              (lambda (p)
                (display "package: m23-phase\n(def bad (case-lambda/c (((x : :fixnum) (y : NoSuchM23Type)) (+ x y))))\n" p)))
            (compile-module mod-c [output-dir: libdir invoke-gsc: #t optimize: #t])
            (compile-module mod-b [output-dir: libdir invoke-gsc: #t optimize: #t])
            (compile-module mod-a [output-dir: libdir invoke-gsc: #t optimize: #t])
            (compile-module mod-m [output-dir: libdir invoke-gsc: #t optimize: #t keep-scm: #t])
            (execute-pending-compile-jobs!)
            ;; Verify generated loader loads m23-c (for-template) and NOT m23-b (A's phase-0 only)
            (let* ((rt-scm (path-expand "m23-phase/m23-m__rt.scm" libdir))
                   (rt-text (call-with-input-file rt-scm (cut read-line <> #f))))
              (check (string-contains rt-text "m23-phase/m23-c") ? number?)
              (check (string-contains rt-text "m23-phase/m23-b") => #f))
            (check (eval '(begin (import :m23-phase/m23-m) (run-m23-compiler-test)))
                   => (list 105 77 13 23 1/3 139 -1))
            (check-exception
             (compile-module mod-bad [output-dir: libdir invoke-gsc: #f optimize: #f])
             syntax-error?))
          (begin
            (set-load-path! saved-lp)
            (when (file-exists? tmp)
              (delete-file-or-directory tmp #t))))))
    (test-case "valid-module-id?, case compound datums, nested letrec O(D), optimizer soundness"
      ;; valid-module-id? rejects path traversal characters in inline submodule id
      (check-exception
       (core-expand '(module |../escape| (export #t) (def x 1)))
       syntax-error?)
      ;; case with >= 12 compound datums must match by datum equality (not AST wrapper)
      (let ((match-compound
             (lambda (x)
               (case x
                 (((a 1)) 1) (((a 2)) 2) (((a 3)) 3) (((a 4)) 4)
                 (((a 5)) 5) (((a 6)) 6) (((a 7)) 7) (((a 8)) 8)
                 (((a 9)) 9) (((a 10)) 10) (((a 11)) 11) (((a 12)) 12)
                 (((a 13)) 13) (else 0)))))
        (check (match-compound '(a 1)) => 1)
        (check (match-compound '(a 12)) => 12)
        (check (match-compound '(a 13)) => 13)
        (check (match-compound '(a 99)) => 0))
      ;; Compile with -O: nested letrec depth 24 (would hang under O(2^D)),
      ;; inherited :init!, struct-in-class checked accessor, mutable receiver specializer,
      ;; guarded specializer slot on unreached branch, and variadic ## type-check safety.
      (let* ((tmp (make-temporary-file-name "gxc-m24"))
             (libdir (path-expand "lib" tmp))
             (mod-ss (path-expand "m24-opt.ss" tmp))
             (saved-lp (load-path))
             (deep-letrec
              (let lp ((d 24) (body 'x))
                (if (fx= d 0)
                  body
                  (let ((fn (string->symbol (string-append "f" (number->string d)))))
                    `(letrec ((,fn (lambda (x) ,(lp (fx- d 1) '(fx+ x 1)))))
                       (,fn x)))))))
        (create-directory* libdir)
        (unwind-protect
          (begin
            (call-with-output-file mod-ss
              (lambda (p)
                (displayln "prelude: :gerbil/core" p)
                (displayln "package: m24-opt" p)
                (displayln "(export #t)" p)
                (write `(def (deep-rec x) ,deep-letrec) p) (newline p)
                (write '(defclass Base (v) constructor: :init!) p) (newline p)
                (write '(defmethod {:init! Base} (lambda (self v) (set! self.v (fx* v 2)))) p) (newline p)
                (write '(defclass (Child Base) ()) p) (newline p)
                (write '(defstruct SPart (a)) p) (newline p)
                (write '(defclass (CPart SPart) (b)) p) (newline p)
                (write '(def (read-a o) (SPart-a o)) p) (newline p)
                (write '(defclass MutA (tag)) p) (newline p)
                (write '(defclass MutB (extra tag)) p) (newline p)
                (write '(defmethod {swap-tag MutA} (lambda (self other) (set! self other) (slot-ref self 'tag))) p) (newline p)
                (write '(defclass OptBase (x)) p) (newline p)
                (write '(defmethod {maybe-y OptBase} (lambda (self flag?) (if flag? (slot-ref self 'y) (slot-ref self 'x)))) p) (newline p)
                (write '(def (bad-varadd a b) (fx+ a b)) p) (newline p)
                (write '(def (run-m24)
                          (list (deep-rec 0)
                                (slot-ref (Child 21) 'v)
                                (read-a (CPart a: 11 b: 22))
                                (call-method (MutA tag: 'a) 'swap-tag (MutB extra: 0 tag: 'b))
                                (call-method (OptBase x: 77) 'maybe-y #f)))
                       p)
                (newline p)))
            (add-load-path! libdir)
            (compile-module mod-ss [output-dir: libdir invoke-gsc: #f optimize: #t])
            (check (eval '(begin (import :m24-opt/m24-opt) (run-m24)))
                   => '(24 42 11 b 77))
            (check-exception (eval '(m24-opt/m24-opt#read-a 999)) true)
            (check-exception (eval '(m24-opt/m24-opt#bad-varadd "nope" 1)) true))
          (begin
            (set-load-path! saved-lp)
            (when (file-exists? tmp)
              (delete-file-or-directory tmp #t))))))

    (test-case "mutated letrec* widening, shadowed values, coalesce-boolean, MI slots & := #f"
      (let* ((tmp (make-temporary-file-name "gxc-m25"))
             (srcdir (path-expand "src" tmp))
             (libdir (path-expand "lib" tmp))
             (mod-ss (path-expand "m25-opt.ss" srcdir))
             (saved-lp (load-path)))
        (create-directory* srcdir)
        (create-directory* libdir)
        (unwind-protect
          (begin
            (call-with-output-file mod-ss
              (lambda (p)
                (write '(package: m25-opt) p) (newline p)
                (write '(export run-m25) p) (newline p)
                ;; T3-C1: sibling-mutated letrec* binding initialized to [] must NOT fold (null? xs) -> #t
                (write '(def (mut-letrec-null? flag?)
                          (def xs [])
                          (def (add! v) (set! xs (cons v xs)))
                          (when flag? (add! 'fail))
                          (if (null? xs) 0 42))
                       p) (newline p)
                ;; T1-C2: shadowed `values` must not be miscounted as primitive multi-value return
                (write '(def (shadow-values)
                          (let ((values (lambda (a b) (+ a b))))
                            (values 19 23)))
                       p) (newline p)
                ;; T1-H6: coalesce-boolean must not eliminate binding referenced inside RHS
                (write '(def (coalesce-self)
                          (let ((x 7))
                            (if x (cons x 'ok) #f)))
                       p) (newline p)
                ;; T1-H11: defclass := #f default preserved
                (write '(defclass FlagBox ((flag := #f))) p) (newline p)
                ;; match (values x) checks arity 1 and ? evaluates target once
                (write '(def (match-q-once)
                          (let ((calls 0))
                            (def (get-x) (set! calls (fx+ calls 1)) 10)
                            (let ((ok? (match (get-x) ((? (and fixnum? even?)) #t) (else #f))))
                              (cons ok? calls))))
                       p) (newline p)
                (write '(def (match-values-arity)
                          (match (values 1 2)
                            ((values x) 'wrong-one)
                            ((values a b) (+ a b))))
                       p) (newline p)
                (write '(def (run-m25)
                          (list (mut-letrec-null? #t)
                                (mut-letrec-null? #f)
                                (shadow-values)
                                (coalesce-self)
                                (FlagBox-flag (FlagBox))
                                (match-q-once)
                                (match-values-arity)))
                       p) (newline p)))
            (add-load-path! libdir)
            (compile-module mod-ss [output-dir: libdir invoke-gsc: #f optimize: #t])
            (check (eval '(begin (import :m25-opt/m25-opt) (run-m25)))
                   => '(42 0 42 (7 . ok) #f (#t . 1) 3))
            ;; T1-C3: keyword-dispatch with empty keyword table #() must raise error, not SIGSEGV/SIGFPE
            (check-exception (keyword-dispatch '#() list 'a: 1) true))
          (begin
            (set-load-path! saved-lp)
            (when (file-exists? tmp)
              (delete-file-or-directory tmp #t))))))
    (test-case "compact typed-slot mutators, positional struct constructors, and positional contract violations"
      (let* ((tmp (string-append "/tmp/gerbil-slot-compact-" (number->string (##os-getpid))))
             (libdir (path-expand "lib" tmp))
             (srcdir (path-expand "src" tmp))
             (pkg-ss (path-expand "gerbil.pkg" srcdir))
             (mod-ss (path-expand "compact.ss" srcdir))
             (saved-lp (load-path)))
        (create-directory* libdir)
        (create-directory* srcdir)
        (unwind-protect
          (begin
            (call-with-output-file pkg-ss
              (lambda (p) (write '(package: compact-test) p) (newline p)))
            (call-with-output-file mod-ss
              (lambda (p)
                (for-each
                  (lambda (form) (write form p) (newline p))
                  '((import :std/error :std/sync/barrier)
                    (export #t)
                    (interface Named (name) => :string)
                    (defstruct item ((label : :string)) final: #t)
                    (defmethod {name item} (lambda (self) (item-label self)))
                    (deftype @Later Later)
                    (defstruct base ((id : :fixnum) (tag :? :string)))
                    (defstruct (leaf base) ((flag : :boolean)) final: #t)
                    (defstruct holder ((ref :? @Later) (named :? Named) (pos :~ positive-fx?)) final: #t)
                    (def (positive-fx? v) (and (fixnum? v) (fx> v 0)))
                    (defclass Later ((x : :fixnum := 0)))
                    (defclass mix-a ((a : :fixnum := 1)))
                    (defclass (mix-b mix-a) ((b :? :string := #f)))
                    (defstruct wide10
                      ((f0 : :fixnum) (f1 : :string) (f2 :? :fixnum) (f3 : :boolean)
                       (f4 : :symbol) (f5 : :list) (f6 : :fixnum) (f7 : :string)
                       (f8 :? :symbol) (f9 : :fixnum))
                      final: #t)
                    (def (set-id-typed! (x : leaf) (v : :fixnum)) => :void
                      (leaf-id-set! x v))
                    (def (run-checks)
                      (def (box-fn f) (let ((v (vector f))) (vector-ref v 0)))
                      (def (catch-cv thunk)
                        (with-catch
                          (lambda (e)
                            (and (ContractViolation? e)
                                 (list (Error-message e) (Error-where e) (Error-irritants e))))
                          (lambda () (thunk) 'no-error)))
                      (let* ((dyn-leaf-id! (box-fn leaf-id-set!))
                             (dyn-leaf-tag! (box-fn leaf-tag-set!))
                             (dyn-base-id! (box-fn base-id-set!))
                             (dyn-mix-a! (box-fn mix-b-a-set!))
                             (dyn-mix-b! (box-fn mix-b-b-set!))
                             (dyn-mk-leaf (box-fn make-leaf))
                             (dyn-mk-wide (box-fn make-wide10))
                             (lf (dyn-mk-leaf 10 "hi" #t))
                             (mb (make-mix-b a: 3 b: "ok"))
                             (lat (make-Later x: 9))
                             (hd (make-holder #f #f 5))
                             ;; Parity between __raise-contract-violation and raise-contract-violation-error
                             (cv-pos (catch-cv (lambda () (__raise-contract-violation 'ctx-sym 'fixnum? "x"))))
                             (cv-kw  (catch-cv (lambda () (raise-contract-violation-error "contract violation" context: 'ctx-sym contract: 'fixnum? value: "x"))))
                             ;; Receiver check precedes value check when both invalid
                             (cv-ord (catch-cv (lambda () (dyn-leaf-id! 'not-a-leaf "not-a-fx"))))
                             ;; Non-nullable rejects #f; slot stays unchanged
                             (cv-nn  (catch-cv (lambda () (dyn-leaf-id! lf #f))))
                             ;; Valid mutation returns (void)
                             (ret-v  (dyn-leaf-id! lf 42))
                             ;; Nullable accepts #f and valid string, rejects fixnum
                             (ret-n1 (dyn-leaf-tag! lf #f))
                             (tag-after-f (leaf-tag lf))
                             (ret-n2 (dyn-leaf-tag! lf "next"))
                             (cv-nb  (catch-cv (lambda () (dyn-leaf-tag! lf 99))))
                             ;; Non-final struct setter accepts subclass instance
                             (ret-sub (dyn-base-id! lf 77))
                             ;; Mixin class setter works and enforces contract
                             (ret-ma (dyn-mix-a! mb 11))
                             (ret-mb (dyn-mix-b! mb #f))
                             (cv-ma  (catch-cv (lambda () (dyn-mix-a! mb "bad"))))
                             ;; Forward deftype, interface cast coercion, and forward (:~ pred)
                             (_h1 ((box-fn holder-ref-set!) hd lat))
                             (cv-ref (catch-cv (lambda () ((box-fn holder-ref-set!) hd 'bad))))
                             (_h2 ((box-fn holder-named-set!) hd (make-item "coerced")))
                             (coerced-ok? (and (Named? (holder-named hd))
                                               (equal? (Named-name (holder-named hd)) "coerced")))
                             (_h3 ((box-fn holder-pos-set!) hd 12))
                             (cv-pos-pred (catch-cv (lambda () ((box-fn holder-pos-set!) hd 0))))
                             ;; Positional ctor left-to-right ordering (slot 0 before slot 1)
                             (cv-c0 (catch-cv (lambda () (dyn-mk-leaf "bad0" 123 'bad2))))
                             ;; General N>=9 positional ctor (arity 10)
                             (w10 (dyn-mk-wide 0 "a" #f #t 's '() 6 "b" 'z 9))
                             (cv-w0 (catch-cv (lambda () (dyn-mk-wide "bad0" 1 #f #t 's '() 6 "b" 'z 9))))
                             (wna-short? (with-catch (lambda (e) (wrong-number-of-arguments-exception? (if (RuntimeException? e) (RuntimeException-exception e) e)))
                                           (lambda () (apply dyn-mk-wide '(0 "a")) #f)))
                             (wna-long?  (with-catch (lambda (e) (wrong-number-of-arguments-exception? (if (RuntimeException? e) (RuntimeException-exception e) e)))
                                           (lambda () (apply dyn-mk-wide '(0 "a" #f #t s () 6 "b" z 9 extra)) #f)))
                             ;; Fail-closed factory guards
                             (unk-slot? (with-catch (lambda (_) #t)
                                          (lambda () (__make-class-slot-checked-mutator leaf::t 'no-such 'leaf? &leaf-unchecked-id-set! fixnum? #f 'fixnum? 'c) #f)))
                             (bad-cls?  (with-catch (lambda (_) #t)
                                          (lambda () (__make-class-slot-checked-mutator 'not-cls 'id 'leaf? &leaf-unchecked-id-set! fixnum? #f 'fixnum? 'c) #f)))
                             (bad-spec? (with-catch (lambda (_) #t)
                                          (lambda () (__make-struct-checked-constructor leaf::t 'c '#(1)) #f)))
                             (bad-str?  (with-catch (lambda (_) #t)
                                          (lambda () (__make-struct-checked-constructor Later::t 'c '#()) #f))))
                        ;; 12-thread concurrent SMP stress on shared immutable checked closures
                        (let* ((nt 12)
                               (bar (make-barrier (fx1+ nt)))
                               (ths (let lp ((i 0) (acc '()))
                                      (if (fx= i nt) acc
                                        (lp (fx1+ i)
                                            (cons (spawn
                                                    (lambda ()
                                                      (barrier-post! bar)
                                                      (barrier-wait! bar)
                                                      (let ((local (dyn-mk-leaf i "t" #t)))
                                                        (let k ((j 0))
                                                          (when (fx< j 200)
                                                            (dyn-leaf-id! local (fx+ i j))
                                                            (dyn-leaf-tag! local (if (fxzero? (fxand j 1)) #f "s"))
                                                            (k (fx1+ j))))
                                                        (leaf-id local))))
                                                  acc))))))
                          (barrier-post! bar)
                          (barrier-wait! bar)
                          (let ((smp-ok? (andmap fixnum? (map (lambda (t) (thread-join! t 10.0)) ths))))
                            (list (equal? cv-pos cv-kw)
                                  (caddr cv-ord)
                                  (caddr cv-nn)
                                  (eq? ret-v (void))
                                  (eq? ret-n1 (void))
                                  (eq? tag-after-f #f)
                                  (eq? ret-n2 (void))
                                  (equal? (leaf-tag lf) "next")
                                  (caddr cv-nb)
                                  (eq? ret-sub (void))
                                  (fx= (leaf-id lf) 77)
                                  (eq? ret-ma (void))
                                  (eq? ret-mb (void))
                                  (fx= (mix-b-a mb) 11)
                                  (eq? (mix-b-b mb) #f)
                                  (caddr cv-ma)
                                  (eq? (holder-ref hd) lat)
                                  (pair? cv-ref)
                                  coerced-ok?
                                  (fx= (holder-pos hd) 12)
                                  (pair? cv-pos-pred)
                                  (caddr cv-c0)
                                  (fx= (wide10-f9 w10) 9)
                                  (caddr cv-w0)
                                  wna-short? wna-long?
                                  unk-slot? bad-cls? bad-spec? bad-str?
                                  smp-ok?)))))))))
            (add-load-path! libdir)
            (compile-module mod-ss [output-dir: libdir invoke-gsc: #f optimize: #t generate-ssxi: #t])
            (let* ((scm-src (call-with-input-file (path-expand "compact-test/compact~0.scm" libdir) read-all))
                   (defs (forms 'define scm-src))
                   (def-names (map (lambda (d) (symbol->string (cadr d))) defs))
                   (typed-body (compiled-body defs 'compact-test#__set-id-typed!)))
              ;; Zero dead non-& *-unchecked-*-set! bindings and zero duplicate __*-set! wrappers
              (check (filter (lambda (n)
                               (and (string-contains n "-unchecked-")
                                    (string-suffix? "-set!" n)
                                    (not (string-contains n "#&"))))
                             def-names)
                     => '())
              (check (filter (lambda (n)
                               (and (string-contains n "#__")
                                    (string-suffix? "-set!" n)))
                             def-names)
                     => '())
              ;; Direct typed setter call still optimizes inline to ##unchecked-structure-set!
              (check (> (length (forms '##unchecked-structure-set! typed-body)) 0) => #t)
              ;; Runtime checked closures come from shared factories
              (check (> (length (forms '__make-class-slot-checked-mutator scm-src)) 0) => #t)
              (check (> (length (forms '__make-struct-checked-constructor scm-src)) 0) => #t)
              ;; Only the explicit parity test call uses 7-arg raise-contract-violation-error
              (check (length (forms 'raise-contract-violation-error scm-src)) => 1))
            (check (eval '(begin (import :compact-test/compact) (run-checks)))
                   => '(#t
                        (contract: leaf? value: not-a-leaf)
                        (contract: fixnum? value: #f)
                        #t #t #t #t #t
                        (contract: (? (or not string?)) value: 99)
                        #t #t #t #t #t #t
                        (contract: fixnum? value: "bad")
                        #t #t #t #t #t
                        (contract: fixnum? value: "bad0")
                        #t
                        (contract: fixnum? value: "bad0")
                        #t #t
                        #t #t #t #t
                        #t)))
          (begin
            (set-load-path! saved-lp)
            (when (file-exists? tmp)
              (delete-file-or-directory tmp #t)))))))))

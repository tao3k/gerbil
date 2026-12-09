;;; -*- Gerbil -*-
;;; Verification suite for direct AST pass dispatch (`tag-cache` + pure-leaf
;;; short-circuit + `syntax-quote`/`AST` unwrap), frame-threaded structural
;;; sharing (`compile-e-map/share` + `let-values`/`letrec-values` scoping),
;;; thread-private overlay primitive class caching (`prim-classes`), and
;;; SMP concurrent compilation determinism.

(import :std/test
        :gerbil/expander
        :gerbil/compiler/base
        :gerbil/compiler/method
        :gerbil/compiler/driver
        :gerbil/compiler/optimize
        :gerbil/compiler/optimize-base
        :gerbil/compiler/optimize-top
        :gerbil/compiler/optimize-call)
(extern namespace: #f make-symbolic-table)

(export compiler-direct-ast-dispatch-frame-threading-structural-sharing-and-prim-class-cache-test)

(def (make-temp-dir prefix)
  (let loop ((i 0))
    (let ((dir (path-expand (string-append prefix "-"
                                           (number->string (##os-getpid)) "-"
                                           (number->string i))
                            (or (getenv "TMPDIR" #f) "/tmp"))))
      (if (file-exists? dir)
        (loop (fx1+ i))
        (begin
          (create-directory* dir)
          dir)))))

(def (rm-rf dir)
  (when (file-exists? dir)
    (let lp ((p dir))
      (if (eq? (file-type p) 'directory)
        (begin
          (for-each (lambda (e) (lp (path-expand e p))) (directory-files p))
          (delete-directory p))
        (delete-file p)))))

;; Open (non-final) compilation method for dynamic `bind-method!` invalidation test.
(defcompile-method (apply-open-dispatch-probe) (::open-dispatch-probe ::void) ()
  (%#call apply-operands)
  (%#begin apply-begin%))

;; Sealed (`final:`) transform method for structural sharing & scoping tests.
(def (swap-target-ref% self stx)
  (let* ((e (compile-ast-e stx))
         (id (##car (compile-ast-e (##cdr e))))
         (sym (compile-ast-e id)))
    (if (eq? sym 'target)
      (xform-wrap-source ['%#ref 'replaced] stx)
      stx)))

(defcompile-method (apply-share-probe) (::share-probe ::basic-xform) ()
  final:
  (%#ref swap-target-ref%))

;; Sealed method that records observed `compile-local-env-ref` during RHS & body.
(def (record-env-ref% self stx)
  (let* ((e (compile-ast-e stx))
         (id (##car (compile-ast-e (##cdr e))))
         (sym (compile-ast-e id))
         (log (@ self log)))
    (set-box! log (cons (cons sym (compile-local-env-ref)) (unbox log)))
    stx))

(defcompile-method (apply-scope-probe log: log) (::scope-probe ::basic-xform) (log)
  final:
  (%#ref record-env-ref%))

;; Sealed method that raises a compile error inside a non-leaf `%#call` node
;; to verify `syntax-quote::t` source trace preservation.
(def (raise-in-ref% self stx)
  (raise-compile-error "probe-error" stx))

(defcompile-method (apply-error-trace-probe) (::error-trace-probe ::void) ()
  final:
  (%#call apply-operands)
  (%#ref raise-in-ref%))

(def compiler-direct-ast-dispatch-frame-threading-structural-sharing-and-prim-class-cache-test
  (test-suite "compiler direct AST dispatch, frame threading, structural sharing, and prim class cache"

    (test-case "tag-cache dispatch, pure-leaf short-circuit, open-class bind-method! invalidation, and syntax-quote source trace"
      (let* ((sq-ref (make-syntax-quote '(%#ref x) 'src-ref #f '()))
             (sq-call (make-syntax-quote (list '%#call sq-ref '(%#quote 42)) 'src-call #f '())))
        ;; Direct AST unwrap handles syntax-quote::t, AST::t, and bare pair identically to stx-e/stx-source.
        (check (compile-ast-e sq-ref) => '(%#ref x))
        (check (compile-ast-source sq-ref) => 'src-ref)
        (check (compile-ast-tag sq-call) => '%#call)
        (check (compile-ast-e (make-AST '(%#quote 7) 'src-ast)) => '(%#quote 7))
        (check (compile-ast-source (make-AST '(%#quote 7) 'src-ast)) => 'src-ast)

        ;; Sealed pure-leaf pass leaves context stack empty and returns #!void.
        (let ((stk (make-compile-context-stack)))
          (parameterize ((current-compile-context-stack stk))
            (check (void? (apply-open-dispatch-probe sq-call)) => #t)
            (check (##vector-ref stk 1) => 0)))

        ;; Open class `bind-method!` bumps __mop-method-epoch and invalidates tag-cache immediately.
        (let ((hits (box 0))
              (orig-ref (find-method ::open-dispatch-probe::t #f '%#ref)))
          (unwind-protect
            (begin
              (bind-method! ::open-dispatch-probe::t '%#ref
                            (lambda (self stx)
                              (set-box! hits (fx1+ (unbox hits)))
                              'custom-hit)
                            #t)
              (check (apply-open-dispatch-probe sq-ref) => 'custom-hit)
              (check (unbox hits) => 1)
              (apply-open-dispatch-probe sq-call)
              (check (unbox hits) => 2))
            (bind-method! ::open-dispatch-probe::t '%#ref orig-ref #t)))

        ;; Non-leaf `apply-operands` on `syntax-quote::t` pushes `src-call` onto compile context trace
        ;; and unwinds `ctx-stack` cleanly on compile error.
        (let ((stk (make-compile-context-stack))
              (caught-ctx #f))
          (parameterize ((current-compile-context-stack stk))
            (with-catch
             (lambda (ex)
               (set! caught-ctx (@ ex where)))
             (lambda ()
               (apply-error-trace-probe sq-call)))
            (check (pair? caught-ctx) => #t)
            (check (and (member '(@ src-call) caught-ctx) #t) => #t)
            (check (and (member '(@ src-ref) caught-ctx) #t) => #t)
            (check (##vector-ref stk 1) => 0)))))

    (test-case "structural sharing returns eq? AST when unchanged and exact let-values vs letrec-values scoping"
      ;; Unchanged subtrees return eq? identical ASTs across call, begin, lambda, let-values, letrec-values, set!, annotation.
      (let* ((unchanged-call (make-syntax-quote '(%#call (%#ref f) (%#ref a) (%#quote 1)) 'src-c #f '()))
             (unchanged-let (make-syntax-quote '(%#let-values (((x) (%#quote 1)) ((y) (%#ref z))) (%#call (%#ref +) (%#ref x) (%#ref y))) 'src-l #f '()))
             (unchanged-letrec (make-syntax-quote '(%#letrec-values (((f) (%#lambda (n) (%#ref n)))) (%#call (%#ref f) (%#quote 2))) 'src-lr #f '()))
             (unchanged-ann (make-syntax-quote '(%#begin-annotation (@inline foo) (%#ref a)) 'src-a #f '()))
             (unchanged-set (make-syntax-quote '(%#set! x (%#quote 9)) 'src-s #f '())))
        (check (eq? (apply-share-probe unchanged-call) unchanged-call) => #t)
        (check (eq? (apply-share-probe unchanged-let) unchanged-let) => #t)
        (check (eq? (apply-share-probe unchanged-letrec) unchanged-letrec) => #t)
        (check (eq? (apply-share-probe unchanged-ann) unchanged-ann) => #t)
        (check (eq? (apply-share-probe unchanged-set) unchanged-set) => #t))

      ;; Changed child at index 0, middle, or last allocates updated AST preserving source and order.
      (let* ((ch-first (make-syntax-quote '(%#call (%#ref target) (%#ref a) (%#ref b)) 'src-0 #f '()))
             (ch-mid   (make-syntax-quote '(%#call (%#ref a) (%#ref target) (%#ref b)) 'src-1 #f '()))
             (ch-last  (make-syntax-quote '(%#call (%#ref a) (%#ref b) (%#ref target)) 'src-2 #f '()))
             (res-0 (apply-share-probe ch-first))
             (res-1 (apply-share-probe ch-mid))
             (res-2 (apply-share-probe ch-last)))
        (check (eq? res-0 ch-first) => #f)
        (check (syntax->datum res-0) => '(%#call (%#ref replaced) (%#ref a) (%#ref b)))
        (check (compile-ast-source res-0) => 'src-0)
        (check (syntax->datum res-1) => '(%#call (%#ref a) (%#ref replaced) (%#ref b)))
        (check (compile-ast-source res-1) => 'src-1)
        (check (syntax->datum res-2) => '(%#call (%#ref a) (%#ref b) (%#ref replaced)))
        (check (compile-ast-source res-2) => 'src-2))

      ;; `let-values` evaluates RHS in outer local-env and body in inner local-env;
      ;; `letrec-values` evaluates both RHS and body in inner local-env.
      (let ((log1 (box '()))
            (log2 (box '()))
            (let-ast (make-syntax-quote '(%#let-values (((x) (%#ref rhs))) (%#ref body)) 'src-lv #f '()))
            (letrec-ast (make-syntax-quote '(%#letrec-values (((x) (%#ref rhs))) (%#ref body)) 'src-lrv #f '())))
        (apply-scope-probe let-ast log: log1)
        (apply-scope-probe letrec-ast log: log2)
        (let ((entries1 (reverse (unbox log1)))
              (entries2 (reverse (unbox log2))))
          ;; Order is left-to-right: rhs before body
          (check (map car entries1) => '(rhs body))
          (check (and (memq 'x (cdr (assq 'rhs entries1))) #t) => #f)
          (check (and (memq 'x (cdr (assq 'body entries1))) #t) => #t)
          (check (map car entries2) => '(rhs body))
          (check (and (memq 'x (cdr (assq 'rhs entries2))) #t) => #t)
          (check (and (memq 'x (cdr (assq 'body entries2))) #t) => #t))))

    (test-case "thread-private overlay primitive class cache coherence across miss, declare, and snapshot refresh"
      (let* ((snap1-classes (make-sharded-symbolic-table))
             (c-fix1 (make-!class 'fixnum::t '(t::t) '(t::t) '() '() #f #f #f #t #f #f))
             (c-fix2 (make-!class 'fixnum::t '(integer::t t::t) '(integer::t t::t) '() '() #f #f #f #t #f #f))
             (c-false1 (make-!class 'false::t '(t::t) '(t::t) '() '() #f #f #f #t #f #f))
             (snap1 (##vector (make-sharded-symbolic-table)
                              (sharded-symbolic-copy-with-updates snap1-classes (list (cons 'fixnum::t c-fix1)))
                              (make-sharded-symbolic-table)
                              (make-sharded-table)))
             (snap2 (##vector (make-sharded-symbolic-table)
                              (sharded-symbolic-copy-with-updates
                               (##vector-ref snap1 1)
                               (list (cons 'fixnum::t c-fix2)
                                     (cons 'false::t c-false1)))
                              (make-sharded-symbolic-table)
                              (make-sharded-table)))
             (ov (make-optimizer-overlay snap1
                                         (make-symbolic-table #f 0)
                                         (make-symbolic-table #f 0)
                                         (make-hash-table-eq)
                                         (make-symbolic-table #f 0)
                                         (make-optimizer-prim-class-cache)
                                         (make-optimizer-demand-cache))))
        ;; Positive hit populates prim-classes slot for fixnum::t.
        (check (eq? (optimizer-overlay-lookup-class ov 'fixnum::t) c-fix1) => #t)
        (check (eq? (##vector-ref (&optimizer-overlay-prim-classes ov) (optimizer-prim-class-index 'fixnum::t)) c-fix1) => #t)
        ;; Negative miss for false::t is NOT cached (remains #f).
        (check (optimizer-overlay-lookup-class ov 'false::t) => #f)
        (check (##vector-ref (&optimizer-overlay-prim-classes ov) (optimizer-prim-class-index 'false::t)) => #f)
        ;; Snapshot update clears prim-classes and serves fresh snap2 classes.
        (optimizer-overlay-set-snapshot! ov snap2)
        (check (##vector-ref (&optimizer-overlay-prim-classes ov) (optimizer-prim-class-index 'fixnum::t)) => #f)
        (check (eq? (optimizer-overlay-lookup-class ov 'fixnum::t) c-fix2) => #t)
        (check (eq? (optimizer-overlay-lookup-class ov 'false::t) c-false1) => #t)
        ;; Local `optimizer-declare-class!` updates prim-classes coherently.
        (let ((c-fix3 (make-!class 'fixnum::t '(number::t t::t) '(number::t t::t) '() '() #f #f #f #t #f #f)))
          (parameterize ((current-compile-optimizer-overlay ov)
                         (current-compile-context-stack #f))
            (optimizer-declare-class! 'fixnum::t c-fix3)
            (check (eq? (optimizer-overlay-lookup-class ov 'fixnum::t) c-fix3) => #t)
            (check (eq? (##vector-ref (&optimizer-overlay-prim-classes ov) (optimizer-prim-class-index 'fixnum::t)) c-fix3) => #t)))))

    (test-case "fast inline binding id resolution across symbol, syntax-quote, phi=0/1, and GC relocation"
      (let* ((st (make-symbol-table))
             (top (make-top-context))
             (stk (make-compile-context-stack)))
        (##vector-set! stk 4 #t)
        (##vector-set! stk 5 st)
        (##vector-set! stk 10 0)
        ;; Plain interned symbol fast-path.
        (check (identifier-symbol/stk 'car stk) => 'car)
        ;; syntax-quote phi=0 populates id-cache and survives GC relocation.
        (let ((ids (let lp ((i 0) (acc '()))
                     (if (fx< i 64)
                       (let* ((sym (string->symbol (string-append "probe-sym-" (number->string i))))
                              (bind (make-local-binding sym 0 sym)))
                         (core-context-put! top sym bind)
                         (lp (fx1+ i)
                             (cons (make-syntax-quote sym #f top '()) acc)))
                       acc))))
          (for-each (lambda (id)
                      (check (identifier-symbol/stk id stk) => (&AST-e id)))
                    ids)
          (##gc)
          (for-each (lambda (id)
                      (let-values (((sym local?) (identifier-symbol+local?/stk id stk)))
                        (check sym => (&AST-e id))
                        (check local? => #t)))
                    ids)
          ;; phi != 0 bypasses id-cache cleanly without error or stale phi=0 pollution.
          (##vector-set! stk 10 1)
          (check (identifier-symbol/stk (car ids) stk) => (&AST-e (car ids))))))

    (test-case "4-thread SMP parallel compilation produces bit-for-bit identical optimized .scm output"
      (let* ((root (make-temp-dir "gerbil-direct-ast-smp"))
             (src-body
              (string-append
               "(export compute-all)\n"
               "(defstruct pt (x y) final: #t)\n"
               "(def (compute-all v n)\n"
               "  (let ((a (if (fixnum? n) (fx+ n 1) 0))\n"
               "        (b (if (pt? v) (pt-x v) 2)))\n"
               "    (letrec ((loop (lambda (i acc)\n"
               "                     (if (fx<= i 0)\n"
               "                       acc\n"
               "                       (loop (fx- i 1) (fx+ acc a))))))\n"
               "      (let ((res (if (not (not b)) (loop 4 b) 0)))\n"
               "        (set! a (fx+ a 1))\n"
               "        (fx+ res a)))))\n")))
        (unwind-protect
          (let* ((threads
                  (map (lambda (idx)
                         (make-thread
                          (lambda ()
                            (let* ((wdir (path-expand (string-append "w" (number->string idx)) root))
                                   (outdir (path-expand "out" wdir))
                                   (src (path-expand "mod.ss" wdir)))
                              (create-directory* outdir)
                              (call-with-output-file src
                                (lambda (p) (display src-body p)))
                              (compile-module src [output-dir: outdir
                                                   invoke-gsc: #f
                                                   keep-scm: #t
                                                   optimize: #t
                                                   generate-ssxi: #f])
                              (let ((scm (path-expand "mod~0.scm" outdir)))
                                (call-with-input-file scm
                                  (lambda (p)
                                    (let* ((forms (read-all p))
                                           (body (find (lambda (f) (and (pair? f) (eq? (car f) 'begin))) forms)))
                                      (and (pair? body) (caddr body))))))))
                          (string->symbol (string-append "direct-ast-w" (number->string idx)))))
                       '(0 1 2 3)))
                 (results (begin
                            (for-each thread-start! threads)
                            (map thread-join! threads)))
                 (ref (car results)))
            (check (pair? ref) => #t)
            (for-each (lambda (out)
                        (check out => ref))
                      (cdr results)))
          (rm-rf root))))))

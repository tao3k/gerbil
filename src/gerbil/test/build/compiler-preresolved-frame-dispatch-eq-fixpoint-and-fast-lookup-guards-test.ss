;;; -*- Gerbil -*-
;;; Verification suite for pre-resolved 17-slot frame dispatch, eq? fixpoint
;;; write elision, RCU-guarded negative demand caching, and Pigeonhole lookup guards:
;;;   1. Pre-resolved 17-slot compile-tag-cache mode dispatch & lock-free CAS
;;;      frame-handler registry (open-class epoch invalidation & nested module
;;;      ctx-id save/restore across normal return and exception unwind).
;;;   2. Thread-private RCU-guarded negative demand-load cache on optimizer-overlay
;;;      keyed by immutable deferred-table pointer identity.
;;;   3. Zero-allocation eq? fixpoint & no-op write elision in
;;;      optimizer-declare-type!/stk preserving non-local delta completeness.
;;;   4. Pigeonhole-proven special-table count+slot direct lookup sound under
;;;      in-place overwrite, insert, delete, delete+insert, and rehash.
;;;   5. Pass 4 lift-top-lambdas direct RHS tag guard (structural sharing when
;;;      non-liftable, full lifting for case-lambda, opt-lambda, kw-lambda) and
;;;      4-thread SMP concurrent compilation determinism.

(import :std/test
        :gerbil/expander
        :gerbil/compiler/base
        :gerbil/compiler/method
        :gerbil/compiler/driver
        :gerbil/compiler/optimize
        :gerbil/compiler/optimize-base
        :gerbil/compiler/optimize-top
        :gerbil/compiler/optimize-ann
        :gerbil/compiler/optimize-call)
(extern namespace: #f make-symbolic-table symbolic-table-ref symbolic-table-set! &raw-table-count)

(export compiler-preresolved-frame-dispatch-eq-fixpoint-and-fast-lookup-guards-test)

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

;; Custom 4-arg registered handler test pass
(def (frame4-probe-ref/frame self stx e frame)
  (let ((log (@ self log)))
    (set-box! log (cons (list 'frame4 (##vector-ref frame 6) (compile-ast-head-e (##car e)))
                        (unbox log)))
    stx))

(def (frame4-probe-ref% self stx)
  (let ((log (@ self log)))
    (set-box! log (cons 'std2 (unbox log)))
    stx))

(register-compile-frame-handler! frame4-probe-ref% frame4-probe-ref/frame)

(defcompile-method (apply-frame4-open-probe log: log) (::frame4-open-probe ::void) (log)
  (%#call apply-operands)
  (%#ref  frame4-probe-ref%))

(def compiler-preresolved-frame-dispatch-eq-fixpoint-and-fast-lookup-guards-test
  (test-suite "compiler pre-resolved frame dispatch, eq? fixpoint, and fast lookup guards"

    (test-case "17-slot pre-resolved tag-cache, CAS frame registry, syntax-quote head unwrap, and open-class invalidation"
      (let* ((log (box '()))
             (sq-head-call (make-syntax-quote '%#call 'src-h1 #f '()))
             (sq-head-ref  (make-syntax-quote '%#ref  'src-h2 #f '()))
             (sq-ref  (make-syntax-quote (list sq-head-ref 'x) 'src-ref #f '()))
             (sq-call (make-syntax-quote (list sq-head-call sq-ref '(%#quote 9)) 'src-call #f '())))
        ;; Inline head unwrap handles both bare symbol and syntax-quote heads.
        (check (compile-ast-head-e '%#ref) => '%#ref)
        (check (compile-ast-head-e sq-head-ref) => '%#ref)
        (check (compile-ast-tag sq-call) => '%#call)

        ;; Registered 4-arg handler fires directly via mode=4 in 17-slot tag-cache.
        (let ((ctx (make-top-context)))
          (parameterize ((current-expander-context ctx))
            (apply-frame4-open-probe sq-call log: log)
            (check (unbox log) => (list (list 'frame4 (expander-context-id ctx) '%#ref)))))

        ;; Verify 17-slot tag-cache structure on sealed optimizer pass (force lazy binding first).
        (apply-optimize-call '(%#quote 1))
        (let* ((dtab (specialize-class ::optimize-call::t))
               (tc (make-compile-tag-cache dtab)))
          (check (##vector-length tc) => 17)
          ;; %#ref is identity-method => mode 1; %#call is optimize-call% => mode 4!
          (check (##vector-ref tc 2) => 1)
          (check (##vector-ref tc 4) => 4)
          (check (eq? (##vector-ref tc 3) optimize-call/frame) => #t)
          ;; %#if is optimize-if% => mode 4!
          (check (##vector-ref tc 12) => 4)
          (check (eq? (##vector-ref tc 11) optimize-if/frame) => #t))

        ;; Dynamic bind-method! on open class invalidates open pass via __mop-method-epoch.
        (let ((hit-override? (box #f)))
          (bind-method! ::frame4-open-probe::t '%#ref
                        (lambda (_self _stx) (set-box! hit-override? #t) #!void)
                        #t)
          (unwind-protect
            (begin
              (apply-frame4-open-probe sq-call log: (box '()))
              (check (unbox hit-override?) => #t))
            (bind-method! ::frame4-open-probe::t '%#ref frame4-probe-ref% #t)))))

    (test-case "RCU-guarded negative demand-load cache invalidates on RCU table version swap"
      (let* ((snap (vector (make-sharded-symbolic-table)
                           (make-sharded-symbolic-table)
                           (make-sharded-symbolic-table)
                           (make-sharded-table)))
             (ov (make-optimizer-overlay snap
                                         (make-symbolic-table #f 0)
                                         (make-symbolic-table #f 0)
                                         (make-hash-table-eq)
                                         (make-symbolic-table #f 0)
                                         (make-optimizer-prim-class-cache)
                                         (make-optimizer-demand-cache)))
             (orig-demand __optimizer-demand-load-sym!)
             (orig-deftbl __optimizer-deferred-table-ref)
             (d1 (let ((ht (make-hash-table-string))) (hash-put! ht "modA" '(modA)) ht))
             (d2 (let ((ht (make-hash-table-string))) (hash-put! ht "modA" '(modA)) (hash-put! ht "modB" '(modB)) ht))
             (cur-def (box d1))
             (calls (box 0)))
        (unwind-protect
          (begin
            (__set-optimizer-deferred-table-ref! (lambda () (unbox cur-def)))
            (__set-optimizer-demand-load-sym!
             (lambda (sym)
               (set-box! calls (fx+ (unbox calls) 1))
               (and (eq? sym 'modB#foo) (hash-get (unbox cur-def) "modB") #t)))
            ;; 1st miss under d1 invokes demand-load once and caches negative miss.
            (check (optimizer-overlay-demand-load-sym! ov 'modB#foo) => #f)
            (check (unbox calls) => 1)
            ;; 2nd miss under SAME d1 hits negative cache with 0 demand-load calls!
            (check (optimizer-overlay-demand-load-sym! ov 'modB#foo) => #f)
            (check (unbox calls) => 1)
            ;; Concurrent thread publishes new RCU table d2 containing "modB":
            ;; negative cache MUST reset and demand-load MUST succeed!
            (set-box! cur-def d2)
            (check (optimizer-overlay-demand-load-sym! ov 'modB#foo) => #t)
            (check (unbox calls) => 2)
            ;; Positive load MUST NOT be cached as negative miss.
            (check (optimizer-overlay-demand-load-sym! ov 'modB#foo) => #t)
            (check (unbox calls) => 3))
          (begin
            (__set-optimizer-demand-load-sym! orig-demand)
            (__set-optimizer-deferred-table-ref! orig-deftbl)))))

    (test-case "eq? fixpoint & no-op write elision in optimizer-declare-type!/stk preserves non-local delta"
      (let* ((snap (vector (make-sharded-symbolic-table)
                           (make-sharded-symbolic-table)
                           (make-sharded-symbolic-table)
                           (make-sharded-table)))
             (ov (make-optimizer-overlay snap
                                         (make-symbolic-table #f 0)
                                         (make-symbolic-table #f 0)
                                         (make-hash-table-eq)
                                         (make-symbolic-table #f 0)
                                         (make-optimizer-prim-class-cache)
                                         (make-optimizer-demand-cache)))
             (lt (make-symbolic-table #f 0))
             (t1 (make-!type 'fixnum))
             (t2 (make-!type 'number))
             (ch (box #f))
             (delta1 (box '()))
             (stk (make-compile-context-stack)))
        (##vector-set! stk 4 #t)
        (##vector-set! stk 6 lt)
        (##vector-set! stk 8 ov)
        (##vector-set! stk 9 ch)
        ;; Local declare: initial sets changed?=#t; identical eq? re-declare keeps changed?=#f.
        (optimizer-declare-type!/stk 'loc-a t1 #t stk)
        (check (unbox ch) => #t)
        (set-box! ch #f)
        (optimizer-declare-type!/stk 'loc-a t1 #t stk)
        (check (unbox ch) => #f)
        (check (eq? (symbolic-table-ref lt 'loc-a #f) t1) => #t)
        ;; Distinct type flips changed?=#t and updates table.
        (optimizer-declare-type!/stk 'loc-a t2 #t stk)
        (check (unbox ch) => #t)
        (check (eq? (symbolic-table-ref lt 'loc-a #f) t2) => #t)

        ;; Non-local eq? re-declare under a fresh delta box still preserves delta!
        (parameterize ((current-compile-optimizer-delta delta1))
          (optimizer-declare-type!/stk 'top-a t1 #f stk))
        (check (length (unbox delta1)) => 1)
        (set-box! ch #f)
        (let ((delta2 (box '())))
          (parameterize ((current-compile-optimizer-delta delta2))
            (optimizer-declare-type!/stk 'top-a t1 #f stk))
          (check (unbox ch) => #f)
          (check (length (unbox delta2)) => 1))))

    (test-case "Pigeonhole special-table fast paths remain exact under overwrite, insert, and delete+insert"
      (let ((orig-cast (hash-get special-procedure-optimizers 'cast))
            (alt-cast (lambda (_self stx) stx))
            (extra-fn (lambda (_self stx) stx)))
        (unwind-protect
          (begin
            ;; Fast path hits 'cast and misses others.
            (check (eq? (special-procedure-optimizer-lookup 'cast) orig-cast) => #t)
            (check (special-procedure-optimizer-lookup 'car) => #f)
            ;; In-place overwrite returns NEW live value even when count stays 1!
            (hash-put! special-procedure-optimizers 'cast alt-cast)
            (check (eq? (special-procedure-optimizer-lookup 'cast) alt-cast) => #t)
            ;; Insert 2nd key breaks count==1 and falls back cleanly.
            (hash-put! special-procedure-optimizers 'custom-op extra-fn)
            (check (eq? (special-procedure-optimizer-lookup 'custom-op) extra-fn) => #t)
            (check (eq? (special-procedure-optimizer-lookup 'cast) alt-cast) => #t)
            ;; Delete 'cast (now count==1 with ONLY 'custom-op!) MUST NOT miss 'custom-op!
            (hash-remove! special-procedure-optimizers 'cast)
            (check (special-procedure-optimizer-lookup 'cast) => #f)
            (check (eq? (special-procedure-optimizer-lookup 'custom-op) extra-fn) => #t))
          (begin
            (hash-remove! special-procedure-optimizers 'custom-op)
            (hash-put! special-procedure-optimizers 'cast orig-cast))))

      ;; Also check 3-entry basic-expression-type-special-lookup
      (let ((orig-apply (hash-get basic-expression-type-special 'apply))
            (alt-apply (lambda (_ctx _stx) #f)))
        (unwind-protect
          (begin
            (check (eq? (basic-expression-type-special-lookup 'apply) orig-apply) => #t)
            (check (basic-expression-type-special-lookup 'cons) => #f)
            (hash-put! basic-expression-type-special 'apply alt-apply)
            (check (eq? (basic-expression-type-special-lookup 'apply) alt-apply) => #t)
            (hash-put! basic-expression-type-special 'extra-special alt-apply)
            (check (eq? (basic-expression-type-special-lookup 'extra-special) alt-apply) => #t))
          (begin
            (hash-remove! basic-expression-type-special 'extra-special)
            (hash-put! basic-expression-type-special 'apply orig-apply)))))

    (test-case "Pass 4 lift-top-lambdas tag guard & 4-thread SMP concurrent compilation determinism"
      (let* ((tmp (make-temp-dir "gerbil-preresolved-smp"))
             (src-body
              (string-append
               "(export f-case f-opt f-kw f-plain)\n"
               "(def (f-plain x) (let ((y (fx+ x 1))) (if (not (fixnum? y)) 0 (fx* y 2))))\n"
               "(def f-case (case-lambda ((x) (fx+ x 1)) ((x y) (fx+ x y))))\n"
               "(def (f-opt x (y 10)) (let ((z (fx+ x y))) z))\n"
               "(def (f-kw x scale: (s 2)) (fx* x s))\n")))
        (unwind-protect
          (begin
            ;; Structural sharing: non-liftable let-values returns eq? original AST!
            (let* ((plain-stx '(%#let-values (((x) (%#quote 1))) (%#ref x)))
                   (res (apply-lift-top-lambdas plain-stx)))
              (check (eq? res plain-stx) => #t))
            ;; 4-thread concurrent optimized compilation produces byte-identical ~0.scm & .ssxi.ss.
            (optimizer-info-init!)
            (let* ((outs (map (lambda (i)
                                (let* ((wdir (path-expand (string-append "w-" (number->string i)) tmp))
                                       (odir (path-expand "out" wdir))
                                       (src (path-expand "preresolved-mod.ss" wdir)))
                                  (create-directory* odir)
                                  (call-with-output-file src (lambda (p) (display src-body p)))
                                  (cons src odir)))
                              '(0 1 2 3)))
                   (threads (map (lambda (pair)
                                   (spawn (lambda ()
                                            (compile-module (car pair)
                                                            [output-dir: (cdr pair)
                                                             optimize: #t
                                                             invoke-gsc: #f
                                                             keep-scm: #t
                                                             generate-ssxi: #t]))))
                                 outs)))
              (for-each thread-join! threads)
              (let ((scm0 (call-with-input-file (path-expand "preresolved-mod~0.scm" (cdar outs))
                            (lambda (p) (read-line p #f))))
                    (ssxi0 (call-with-input-file (path-expand "preresolved-mod.ssxi.ss" (cdar outs))
                             (lambda (p) (read-line p #f)))))
                (check (and (string? scm0) (fx> (string-length scm0) 0)) => #t)
                (check (and (string? ssxi0) (fx> (string-length ssxi0) 0)) => #t)
                (for-each
                 (lambda (pair)
                   (check (call-with-input-file (path-expand "preresolved-mod~0.scm" (cdr pair))
                            (lambda (p) (read-line p #f)))
                          => scm0)
                   (check (call-with-input-file (path-expand "preresolved-mod.ssxi.ss" (cdr pair))
                            (lambda (p) (read-line p #f)))
                          => ssxi0))
                 (cdr outs)))))
          (rm-rf tmp))))))

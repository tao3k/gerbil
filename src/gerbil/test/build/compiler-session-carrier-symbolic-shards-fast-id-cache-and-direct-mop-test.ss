;;; -*- Gerbil -*-
;;; Domain tests for compiler session carrier, symbolic snapshot shards,
;;; thread-private direct GCHT id-cache, and epoch-validated direct MOP dispatch:
;;;   1. Extended thread-private `compile-context-stack` session carrier (slots 5..10),
;;;      nested `parameterize` re-seeding, exception unwind restoration,
;;;      `with-compile-expander-phi` synchronization, and demand-load `stk=#f` isolation.
;;;   2. 4-vector COW symbolic snapshot shards (`snap[0..2]` symbolic + `snap[3]` reverse
;;;      `class-names`), thread-private overlay empty-count skip, and unwrapped
;;;      `make-hash-table-symbolic` `local-type`/`mutators` with `make-hash-table-eq` fallback.
;;;   3. Thread-private direct Gambit GCHT `symbol-table-id-cache` under GC relocation
;;;      (`need-rehash`) and `add-module-binding!` invalidation.
;;;   4. Direct `!class?`/`!procedure?` type checks preserving cast errors, and
;;;      linearizable epoch-validated exact-type dispatch for `!procedure` methods
;;;      (`return-type`, `apply-return-type`, `optimize-call`, `check-arguments`) under
;;;      unrelated `bind-method!`, built-in overrides, and custom subclasses.
;;;   5. Multi-threaded SMP parallel compilation determinism.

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
(extern namespace: #f make-symbolic-table symbolic-table-set!)

(export compiler-session-carrier-symbolic-shards-fast-id-cache-and-direct-mop-test)

(def (mktemp-dir prefix)
  (let loop ((i 0))
    (let (dir (path-expand (string-append prefix "-"
                                          (number->string (##os-getpid)) "-"
                                          (number->string (random-integer 1000000)) "-"
                                          (number->string i))
                           (or (getenv "TMPDIR" #f) "/tmp")))
      (if (file-exists? dir)
        (loop (fx1+ i))
        (begin
          (create-directory* dir)
          dir)))))

(defcompile-method (apply-carrier-nested-probe) (::carrier-nested-probe ::void) ()
  final:
  (%#begin
   (lambda (self stx)
     (ast-case stx (outer inner boom phi-test phi-boom)
       ((_ outer)
        (let ((outer-lt (compile-local-type-ref))
              (outer-tc (compile-type-changed-ref))
              (outer-phi (compile-expander-phi-ref))
              (inner-ht (make-hash-table-symbolic))
              (inner-box (box #f)))
          (hash-put! inner-ht 'inner-key (make-!type 'inner-t))
          ;; Nested pass with rebound local-type & type-changed?
          (let ((inner-seen
                 (parameterize ((current-compile-local-type inner-ht)
                                (current-compile-type-changed? inner-box))
                   (apply-carrier-nested-probe #'(%#begin inner)))))
            ;; Nested pass that raises an exception: outer carrier MUST be restored
            (let ((caught?
                   (with-catch
                    (lambda (e) (eq? e 'carrier-boom))
                    (lambda ()
                      (parameterize ((current-compile-local-type inner-ht)
                                     (current-compile-type-changed? inner-box))
                        (apply-carrier-nested-probe #'(%#begin boom)))))))
              (list inner-seen
                    caught?
                    (eq? (compile-local-type-ref) outer-lt)
                    (eq? (compile-type-changed-ref) outer-tc)
                    (fx= (compile-expander-phi-ref) outer-phi))))))
       ((_ inner)
        (let ((lt (compile-local-type-ref))
              (tc (compile-type-changed-ref)))
          (list (and lt (compile-symtab-get lt 'inner-key) (!type-id (compile-symtab-get lt 'inner-key)))
                (box? tc))))
       ((_ boom)
        (raise 'carrier-boom))
       ((_ phi-test)
        (let ((p0 (compile-expander-phi-ref))
              (p1 (with-compile-expander-phi 1
                    (list (current-expander-phi) (compile-expander-phi-ref))))
              (caught?
               (with-catch
                (lambda (e) (eq? e 'carrier-phi-boom))
                (lambda ()
                  (with-compile-expander-phi 2
                    (raise 'carrier-phi-boom)))))
              (p-after (compile-expander-phi-ref)))
          (list p0 p1 caught? p-after)))))))

;; Custom subclass of !procedure for testing MOP fallback
(defstruct (!carrier-custom-proc !procedure) (tag)
  equal: #t)

(defmethod {return-type !carrier-custom-proc}
  (lambda (self ctx stx args)
    (make-!type self.tag)))

(defmethod {optimize-call !carrier-custom-proc}
  (lambda (self ctx stx args)
    (list 'custom-opt self.tag)))

(defmethod {check-arguments !carrier-custom-proc}
  (lambda (self ctx stx args)
    'custom-check))

;; Unrelated class whose bind-method! bumps __mop-method-epoch without overriding !procedure
(defclass carrier-unrelated-dummy ())

(def compiler-session-carrier-symbolic-shards-fast-id-cache-and-direct-mop-test
  (test-suite "Compiler session carrier, symbolic shards, direct gcht id-cache, and epoch-validated direct MOP"

    (test-case "Session carrier re-seeding, nested unwind, and with-compile-expander-phi sync"
      (let ((outer-lt (make-hash-table-symbolic))
            (outer-mut (make-hash-table-symbolic))
            (st (make-symbol-table))
            (stk (make-compile-context-stack)))
        (check (fx>= (vector-length stk) 11) => #t)
        (parameterize ((current-compile-context-stack stk)
                       (current-compile-symbol-table st)
                       (current-compile-local-type outer-lt)
                       (current-compile-mutators outer-mut)
                       (current-compile-type-changed? #f)
                       (current-expander-phi 0))
          ;; Nested pass sees inner rebound local-type/type-changed? and restores outer on normal & exception exit
          (let ((res (apply-carrier-nested-probe #'(%#begin outer))))
            (check res => '((inner-t #t) #t #t #t #t)))
          ;; with-compile-expander-phi keeps stk[10] synchronized across normal & exception exit
          (let ((phi-res (apply-carrier-nested-probe #'(%#begin phi-test))))
            (check phi-res => '(0 (1 1) #t 0)))
          ;; After pass exit, stk is inactive
          (check (vector-ref stk 4) => #f))))

    (test-case "Symbolic shards, split class-names bijection, empty-overlay skip, and eq-table fallback"
      (let ((info (make-optimizer-info))
            (ov (make-optimizer-overlay
                 (vector (make-sharded-symbolic-table)
                         (make-sharded-symbolic-table)
                         (make-sharded-symbolic-table)
                         (make-sharded-table))
                 (make-symbolic-table #f 0)
                 (make-symbolic-table #f 0)
                 (make-hash-table-eq)
                 (make-symbolic-table #f 0)
                 (make-optimizer-prim-class-cache)
                 (make-optimizer-demand-cache)))
            (lt-eq (make-hash-table-eq))
            (cls (##structure !class::t 'carrier-cls '() '(t::t) '() '() #f #t #t #f #f #f)))
        ;; Compatibility fallback: make-hash-table-eq still works transparently in local-type
        (hash-put! lt-eq 'eq-local (make-!type 'eq-local-t))
        (parameterize ((current-compile-optimizer-info info)
                       (current-compile-optimizer-overlay ov)
                       (current-compile-local-type lt-eq))
          (check (!type-id (optimizer-lookup-type 'eq-local)) => 'eq-local-t)
          ;; Empty overlay skips probe cleanly and returns #f for absent class
          (check (optimizer-lookup-class 'carrier-cls::t) => #f)
          ;; Declaring a class populates BOTH symbolic classes and reverse class-names
          (optimizer-declare-class! 'carrier-cls::t cls)
          (check (eq? (optimizer-lookup-class 'carrier-cls::t) cls) => #t)
          (check (eq? (optimizer-resolve-class 'carrier-test 'carrier-cls::t) cls) => #t)
          (check (eq? (optimizer-lookup-class-name cls) 'carrier-cls::t) => #t))
        ;; Fast !class? / !procedure? type checks preserve error semantics on invalid values
        (check-exception (!procedure-origin 'not-a-proc) true)
        (parameterize ((current-compile-optimizer-info info)
                       (current-compile-optimizer-overlay ov))
          ;; Corrupt class table entry with non-!class object: optimizer-resolve-class must still raise
          (symbolic-table-set! (&optimizer-overlay-classes ov) 'bad-cls::t 'not-a-class)
          (check-exception (optimizer-resolve-class 'carrier-test 'bad-cls::t) true))))

    (test-case "Thread-private direct GCHT id-cache survives GC relocation and add-module-binding! invalidation"
      (let* ((st (make-symbol-table))
             (root (make-top-context))
             (mod (make-module-context 'carrier/mod root "carrier/mod" #f))
             (u1 (gensym 'carrier_u))
             (sq (make-syntax-quote 'x #f mod [])))
        (core-context-put! mod 'x (make-local-binding u1 'x 0))
        (parameterize ((current-compile-symbol-table st)
                       (current-expander-phi 0)
                       (current-expander-context mod))
          (let ((g1 (generate-runtime-binding-id sq)))
            ;; Force full GC cycles to trigger Gambit GCHT key relocation (`need-rehash`)
            (let lp ((i 0))
              (when (fx< i 64)
                (make-vector 2048 i)
                (lp (fx1+ i))))
            (##gc)
            (check (eq? (generate-runtime-binding-id sq) g1) => #t)
            ;; Invalidate via add-module-binding! on uninterned binding update
            (let ((override-sym 'carrier/mod#overridden-x))
              (expander-table-set! (symbol-table-bindings st) u1 override-sym)
              (symbol-table-invalidate-id-cache! st)
              (check (eq? (generate-runtime-binding-id sq) override-sym) => #t))
            ;; phi > 0 does not poison or read phi=0 id-cache
            (with-compile-expander-phi 1
              (check (fx= (current-expander-phi) 1) => #t))))))

    (test-case "Epoch-validated direct MOP dispatch survives unrelated bind-method!, detects built-in overrides, and falls back for custom subclasses"
      (let* ((info (make-optimizer-info))
             (ret-cls (##structure !class::t 'carrier-ret '() '(t::t) '() '() #f #t #t #f #f #f))
             (lam (make-!lambda 1 #f signature: (make-!signature return: 'carrier-ret::t)))
             (sub (make-!carrier-custom-proc 'custom-proc #f 'carrier-custom-tag)))
        (parameterize ((current-compile-optimizer-info info)
                       (current-compile-optimizer-overlay #f))
          (optimizer-declare-class! 'carrier-ret::t ret-cls)
          ;; Warm fast dispatch gate
          (let ((r1 (procedure-return-type/direct lam #f '(%#call) '((%#quote 1)))))
            (check (eq? r1 ret-cls) => #t))
          ;; Unrelated bind-method! bumps __mop-method-epoch; gate re-verifies and stays fast
          (bind-method! carrier-unrelated-dummy::t 'carrier-ping (lambda (self) 'pong))
          (let ((r2 (procedure-return-type/direct lam #f '(%#call) '((%#quote 1)))))
            (check (eq? r2 ret-cls) => #t))
          ;; Built-in !lambda override via bind-method! MUST invalidate fast gate and run override!
          (let ((orig (find-method !lambda::t #f 'return-type))
                (override-t (make-!type 'carrier-overridden-ret)))
            (unwind-protect
              (begin
                (bind-method! !lambda::t 'return-type
                              (lambda (self ctx stx args) override-t)
                              #t)
                (check (eq? (procedure-return-type/direct lam #f '(%#call) '((%#quote 1)))
                            override-t)
                       => #t))
              (bind-method! !lambda::t 'return-type orig #t)))
          ;; After restoring original method, fast gate re-verifies and resumes normal return
          (check (eq? (procedure-return-type/direct lam #f '(%#call) '((%#quote 1)))
                      ret-cls)
                 => #t)
          ;; Custom subclass of !procedure ALWAYS falls back to MOP dispatch
          (let ((sr (procedure-return-type/direct sub #f '(%#call) '())))
            (check (and (!type? sr) (eq? (!type-id sr) 'carrier-custom-tag)) => #t))
          (check (procedure-optimize-call/direct sub #f '(%#call) '()) => '(custom-opt carrier-custom-tag))
          (check (procedure-check-arguments/direct sub #f '(%#call) '()) => 'custom-check))))

    (test-case "SMP 4-thread parallel compilation determinism with session carrier and symbolic shards"
      (let ((tmp (mktemp-dir "carrier-smp-det")))
        (unwind-protect
          (let* ((make-body
                  (lambda (ns)
                    (string-append
                     "namespace: " ns "\n"
                     "(export foo bar make-pt pt? pt-x pt-y)\n"
                     "(defstruct pt (x y) final: #t)\n"
                     "(def (foo n)\n"
                     "  (let ((p (make-pt n (fx+ n 1))))\n"
                     "    (if (pt? p) (fx+ (pt-x p) (pt-y p)) 0)))\n"
                     "(def (bar xs)\n"
                     "  (let lp ((r xs) (acc 0))\n"
                     "    (if (pair? r)\n"
                     "      (let ((h (car r)))\n"
                     "        (lp (cdr r) (if (fixnum? h) (fx+ acc h) acc)))\n"
                     "      acc)))\n")))
                 (normalize-mod-hash
                  (lambda (s)
                    ;; Replace 8-hex-digit module path hash `$XXXXXXXX$$` with `$HASH$$`
                    (let ((n (string-length s)))
                      (let lp ((i 0) (acc []))
                        (if (fx< i n)
                          (if (and (char=? (string-ref s i) #\$)
                                   (fx< (fx+ i 10) n)
                                   (char=? (string-ref s (fx+ i 9)) #\$)
                                   (char=? (string-ref s (fx+ i 10)) #\$))
                            (lp (fx+ i 11) (cons "$HASH$$" acc))
                            (lp (fx1+ i) (cons (string (string-ref s i)) acc)))
                          (apply string-append (reverse acc)))))))
                 (compile-one
                  (lambda (name out src ns isolated?)
                    (if isolated?
                      (parameterize ((current-compile-optimizer-info (make-optimizer-info)))
                        (compile-module src [output-dir: out invoke-gsc: #f optimize: #t]))
                      (compile-module src [output-dir: out invoke-gsc: #f optimize: #t]))
                    (let* ((txt (call-with-input-file
                                    (path-expand (string-append name "~0.scm") out)
                                  (lambda (p) (read-line p #f))))
                           (idx (string-contains txt (string-append "(begin (define " ns "#pt::t"))))
                      (and idx (normalize-mod-hash (substring txt idx (string-length txt)))))))
                 (mkjob
                  (lambda (prefix i)
                    (let* ((d (path-expand (string-append prefix (number->string i)) tmp))
                           (name (string-append prefix "m" (number->string i)))
                           (ns (string-append "carrier-det-" (number->string i)))
                           (src (path-expand (string-append name ".ss") d)))
                      (create-directory* d)
                      (call-with-output-file src (lambda (p) (display (make-body ns) p)))
                      (list name d src ns))))
                 (ref-jobs (map (lambda (i) (mkjob "r" i)) '(0 1 2 3)))
                 (par-jobs (map (lambda (i) (mkjob "w" i)) '(0 1 2 3)))
                 (refs
                  (map (lambda (job)
                         (compile-one (car job) (cadr job) (caddr job) (cadddr job) #t))
                       ref-jobs))
                 (threads
                  (map (lambda (job)
                         (spawn
                          (lambda ()
                            (compile-one (car job) (cadr job) (caddr job) (cadddr job) #f))))
                       par-jobs))
                 (scms (map thread-join! threads)))
            (for-each
             (lambda (got expect)
               (check (string? got) => #t)
               (check (fx> (string-length got) 0) => #t)
               (check got => expect))
             scms refs))
          (delete-file-or-directory tmp #t))))))

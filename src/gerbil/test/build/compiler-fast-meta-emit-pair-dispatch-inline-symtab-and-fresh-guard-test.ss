;;; -*- Gerbil -*-
;;; Domain verification tests for fast `.ssi`/`.ssxi.ss` emission, hoisted
;;; ASCII symbol classification, pair-specialized & inlined AST traversal
;;; dispatch, direct-slot inline symbolic table probing, and stat-first
;;; runtime native freshness guard.
(import :std/test
        :std/misc/ports
        :gerbil/expander
        :gerbil/compiler/base
        :gerbil/compiler/method
        :gerbil/compiler/optimize-base
        (only-in :gerbil/compiler/optimize +optimizer-info-mutex+ commit-delta-to-snapshot!)
        :gerbil/compiler/driver)
(export compiler-fast-meta-emit-pair-dispatch-inline-symtab-and-fresh-guard-test)

(def (mk-ast form src)
  (##structure AST::t form src))

(def +sealed-hits+ (box '()))
(def +open-hits+ (box '()))

(defcompile-method (apply-pair-sealed-pass) (::pair-sealed-pass ::void) () final:
  (%#call (lambda (self stx)
            (set-box! +sealed-hits+ (cons (list 'call (compile-ast-source stx)) (unbox +sealed-hits+)))
            (compile-e-each/frame self (cdr (compile-ast-e* stx)) (current-compile-pass-frame))))
  (%#begin (lambda (self stx)
             (compile-e-each/frame self (cdr (compile-ast-e* stx)) (current-compile-pass-frame)))))

(defcompile-method (apply-pair-xform-pass) (::pair-xform-pass ::basic-xform) () final:
  (%#ref (lambda (self stx)
           (let ((e (compile-ast-e* stx)))
             (if (eq? (cadr e) 'replace-me)
               (list '%#ref 'replaced)
               stx)))))

(defcompile-method (apply-pair-open-pass) (::pair-open-pass ::void) ()
  (%#call (lambda (self stx)
            (set-box! +open-hits+ (cons 'v1 (unbox +open-hits+))))))

(def compiler-fast-meta-emit-pair-dispatch-inline-symtab-and-fresh-guard-test
  (test-suite "fast meta/ssxi emit, pair-specialized dispatch, inline symtab, and stat-first fresh guard"

    (test-case "fast .ssi and .ssxi.ss emission is reader-identical, honors debug pretty-print, and emits valid .ssib/.ssxib"
      (let* ((dir (create-temporary-directory "fast-meta-emit-"))
             (src (path-expand "alpha.ss" dir))
             (out-fast (path-expand "out-fast" dir))
             (out-dbg (path-expand "out-dbg" dir)))
        (create-directory* out-fast)
        (create-directory* out-dbg)
        (unwind-protect
          (begin
            (call-with-output-file src
              (lambda (p)
                (display "package: fastmeta\n" p)
                (display "(export #t)\n" p)
                (display "(defstruct widget (x y) equal: #t)\n" p)
                (display "(def (add-widget a b) (+ (widget-x a) (widget-y b)))\n" p)
                (display "(def (weird-data) (list 'foo: ':bar '##car \"a\\nb\\t\\\"c\\\\d\" #\\space #\\A #!void))\n" p)))
            (compile-module src [output-dir: out-fast optimize: #t generate-ssxi: #t invoke-gsc: #f])
            (compile-module src [output-dir: out-dbg optimize: #t generate-ssxi: #t debug: #t invoke-gsc: #f])
            (let* ((ssi-fast (path-expand "fastmeta/alpha.ssi" out-fast))
                   (ssi-dbg  (path-expand "fastmeta/alpha.ssi" out-dbg))
                   (ssxi-fast (path-expand "fastmeta/alpha.ssxi.ss" out-fast))
                   (ssxi-dbg  (path-expand "fastmeta/alpha.ssxi.ss" out-dbg))
                   (ssib-fast (string-append ssi-fast "b"))
                   (ssxib-fast (string-append ssxi-fast "b")))
              (check (file-exists? ssi-fast) => #t)
              (check (file-exists? ssxi-fast) => #t)
              (check (file-exists? ssib-fast) => #t)
              (check (file-exists? ssxib-fast) => #t)
              ;; Reader-level equality between fast compact emit and debug pretty-print
              (check (call-with-input-file ssi-fast read-all)
                     => (call-with-input-file ssi-dbg read-all))
              (check (call-with-input-file ssxi-fast read-all)
                     => (call-with-input-file ssxi-dbg read-all))
              ;; Header directives remain first on separate lines
              (let ((ssxi-first-line (call-with-input-file ssxi-fast read-line)))
                (check (or (equal? ssxi-first-line ";;; @ssxi-own-only")
                           (equal? ssxi-first-line "prelude: :gerbil/compiler/ssxi"))
                       => #t))
              ;; Debug pretty-print produces multi-line body while fast mode is compact
              (check (> (length (call-with-input-file ssxi-dbg (lambda (p) (read-all p read-line))))
                        (length (call-with-input-file ssxi-fast (lambda (p) (read-all p read-line)))))
                     => #t)))
          (delete-file-or-directory dir #t))))

    (test-case "pair-specialized dispatch and inlined traversal preserve source stacks, sharing, and open-class epoch"
      ;; 1. Sealed each/frame mixes plain-pair and AST-with-source children
      (let* ((ast (list '%#begin
                        (list '%#ref 'ignored-leaf)
                        (list '%#quote 42)
                        (list '%#call (list '%#ref 'f) (list '%#quote 1))
                        (mk-ast (list '%#call (list '%#ref 'g) (list '%#quote 2)) 'loc-g)))
             (stk (make-compile-context-stack)))
        (set-box! +sealed-hits+ '())
        (parameterize ((current-compile-context-stack stk))
          (let ((saved-top (##vector-ref stk 1)))
            (apply-pair-sealed-pass ast)
            (check (##vector-ref stk 1) => saved-top)
            (check (unbox +sealed-hits+) => '((call loc-g) (call #f))))))
      ;; 2. Sealed map/share preserves eq? identity when unchanged and transforms when changed
      (let* ((unchanged (list '%#begin
                              (list '%#ref 'keep)
                              (list '%#quote 'ok)
                              (mk-ast (list '%#call (list '%#ref 'fn) (list '%#quote 7)) 'loc-fn)))
             (changed (list '%#begin
                            (list '%#ref 'keep)
                            (list '%#call (list '%#ref 'replace-me) (list '%#quote 9)))))
        (check (eq? (apply-pair-xform-pass unchanged) unchanged) => #t)
        (let ((out (apply-pair-xform-pass changed)))
          (check (eq? out changed) => #f)
          (check (syntax->datum out) => '(%#begin (%#ref keep) (%#call (%#ref replaced) (%#quote 9))))))
      ;; 3. Open-class epoch bump invalidates cached frame dispatch immediately
      (let ((node (list '%#call (list '%#ref 'h))))
        (set-box! +open-hits+ '())
        (apply-pair-open-pass node)
        (check (unbox +open-hits+) => '(v1))
        (bind-method! ::pair-open-pass::t '%#call
                      (lambda (self stx)
                        (set-box! +open-hits+ (cons 'v2 (unbox +open-hits+))))
                      #t)
        (set-box! +open-hits+ '())
        (let ((self (::pair-open-pass)))
          (check (compile-e self node) ? void?)
          (check (unbox +open-hits+) => '(v2)))))

    (test-case "direct-slot inline symbolic-table probe handles empty tables, collisions, updates, and tombstones"
      (let ((ht (make-hash-table-symbolic)))
        (let ((raw (compile-unwrap-symtab ht)))
          ;; Empty table fast path (both compiled helper and interpreted macro)
          (check (compile-symtab-get raw 'missing) => #f)
          (check (compile-symtab-get* raw 'missing) => #f)
          (check (symbolic-table-ref/inline raw 'missing 'absent) => 'absent)
          ;; Populate 250 distinct symbols, delete half (creating tombstones), update remainder
          (let ((syms (let lp ((i 0) (acc '()))
                        (if (< i 250)
                          (lp (+ i 1) (cons (string->symbol (string-append "inline-sym-" (number->string i))) acc))
                          (reverse acc)))))
            (let lp ((xs syms) (i 0))
              (when (pair? xs)
                (compile-symtab-put! raw (car xs) i)
                (lp (cdr xs) (+ i 1))))
            ;; Verify all 250 match oracle
            (let lp ((xs syms) (i 0))
              (when (pair? xs)
                (check (compile-symtab-get raw (car xs)) => i)
                (lp (cdr xs) (+ i 1))))
            ;; Delete even-indexed keys to stress tombstone traversal across probe chains
            (let lp ((xs syms) (i 0))
              (when (pair? xs)
                (when (even? i)
                  (compile-symtab-remove! raw (car xs)))
                (lp (cdr xs) (+ i 1))))
            ;; Odd keys must remain reachable past tombstones; even keys must return #f
            (let lp ((xs syms) (i 0))
              (when (pair? xs)
                (check (compile-symtab-get raw (car xs))
                       => (if (even? i) #f i))
                (lp (cdr xs) (+ i 1))))
            ;; Delete all remaining keys -> count == 0 empty fast return
            (for-each (lambda (s) (compile-symtab-remove! raw s)) syms)
            (check (compile-symtab-get raw (car syms)) => #f))))
      ;; Sharded 64-way lookup coherence across inserts and deletes
      (let* ((shards0 (make-sharded-symbolic-table))
             (updates (list (cons 'sharded-a 101)
                            (cons 'sharded-b 202)
                            (cons 'sharded-c 303)))
             (shards1 (sharded-symbolic-copy-with-updates shards0 updates))
             (shards2 (sharded-symbolic-copy-with-updates
                       shards1
                       (list (cons 'sharded-b +optimizer-cleared+)
                             (cons 'sharded-c 333)))))
        (check (sharded-symbolic-get shards0 'sharded-a) => #f)
        (check (sharded-symbolic-get shards1 'sharded-a) => 101)
        (check (sharded-symbolic-get shards1 'sharded-b) => 202)
        (check (sharded-symbolic-get shards1 'sharded-c) => 303)
        (check (sharded-symbolic-get shards2 'sharded-a) => 101)
        (check (sharded-symbolic-get shards2 'sharded-b) => #f)
        (check (sharded-symbolic-get shards2 'sharded-c) => 333)
        ;; Non-symbol keys (#f, fixnum, string) must return #f safely without unsafe ##symbol-hash
        (check (sharded-symbolic-get shards2 #f) => #f)
        (check (sharded-symbolic-get shards2 42) => #f)
        (check (sharded-symbolic-get shards2 "not-a-symbol") => #f)
        (let ((raw-nonempty (make-symbolic-table #f 0))
              (sym-ht (make-hash-table-eq)))
          (symbolic-table-set! raw-nonempty 'live-key 77)
          (check (symbolic-table-ref/inline raw-nonempty #f 'miss) => 'miss)
          (check (symbolic-table-ref/inline raw-nonempty 42 'miss) => 'miss)
          (check (symbolic-table-ref/inline raw-nonempty "not-a-symbol" 'miss) => 'miss)
          (check (symbolic-table-ref/inline raw-nonempty 'live-key 'miss) => 77)
          (compile-symtab-put! sym-ht 'live-key 88)
          (check (compile-symtab-get sym-ht #f) => #f)
          (check (compile-symtab-get sym-ht 42) => #f)
          (check (compile-symtab-get sym-ht "not-a-symbol") => #f)
          (check (compile-symtab-get sym-ht 'live-key) => 88)
          (check (compile-symtab-get* sym-ht #f) => #f)
          (check (compile-symtab-get* sym-ht 'live-key) => 88))
        ;; Method-clone snapshot updates must preserve prior immutable !class -> sym
        ;; reverse mappings so parallel overlays never emit `'#f` in `.ssxi.ss`.
        (let* ((orig-snap (unbox +shared-optimizer-snapshot-box+))
               (test-sym 'concurrent-clone-guard-test::t)
               (k0 (make-!class test-sym [] ['t::t] [] [] #f #f #f #f #f [])))
          (unwind-protect
            (begin
              (with-lock +optimizer-info-mutex+
                (lambda ()
                  (commit-delta-to-snapshot! [['class test-sym k0]])))
              (let ((snap1 (unbox +shared-optimizer-snapshot-box+)))
                (check (sharded-get (vector-ref snap1 3) k0) => test-sym)
                (with-lock +optimizer-info-mutex+
                  (lambda ()
                    (commit-delta-to-snapshot! [['method test-sym 'm1 'impl1 #f]])))
                (let* ((snap2 (unbox +shared-optimizer-snapshot-box+))
                       (k1 (sharded-symbolic-get (vector-ref snap2 1) test-sym)))
                  (check (not (eq? k0 k1)) => #t)
                  (check (sharded-get (vector-ref snap2 3) k1) => test-sym)
                  (check (sharded-get (vector-ref snap2 3) k0) => test-sym))))
            (with-lock +optimizer-info-mutex+
              (lambda ()
                (set-box! +shared-optimizer-snapshot-box+ orig-snap)))))))

    (test-case "stat-first runtime-native-output-fresh? matches oracle on missing, size-diff, byte-diff, and fresh artifacts"
      (let* ((dir (create-temporary-directory "fresh-guard-"))
             (scm (path-expand "mod~0.scm" dir))
             (o1  (path-expand "mod~0.o1" dir))
             (stat-ok (path-expand "static-ok.scm" dir))
             (stat-sz (path-expand "static-sz.scm" dir))
             (stat-bd (path-expand "static-bd.scm" dir))
             (stat-missing (path-expand "static-missing.scm" dir)))
        (unwind-protect
          (begin
            (call-with-output-file scm (lambda (p) (display "(define x 1234)\n" p)))
            (call-with-output-file stat-ok (lambda (p) (display "(define x 1234)\n" p)))
            (call-with-output-file stat-sz (lambda (p) (display "(define x 123456)\n" p)))
            ;; Same byte length as scm, different content -> MUST fail closed!
            (call-with-output-file stat-bd (lambda (p) (display "(define x 9999)\n" p)))
            ;; Without .o1: must be #f immediately
            (check (runtime-native-output-fresh? scm stat-ok) => #f)
            ;; Create .o1 strictly not older than scm
            (call-with-output-file o1 (lambda (p) (display "fake-obj" p)))
            (check (runtime-native-output-fresh? scm #f) => #t)
            (check (runtime-native-output-fresh? scm stat-ok) => #t)
            (check (runtime-native-output-fresh? scm stat-missing) => #f)
            (check (runtime-native-output-fresh? scm stat-sz) => #f)
            (check (runtime-native-output-fresh? scm stat-bd) => #f))
          (delete-file-or-directory dir #t))))

    (test-case "4-thread concurrent SMP compile-module determinism for fast .ssi/.ssxi.ss and ~0.scm"
      (let* ((dir (create-temporary-directory "smp-fast-meta-det-"))
             (src (path-expand "detmod.ss" dir)))
        (unwind-protect
          (begin
            (call-with-output-file src
              (lambda (p)
                (display "package: detmeta\n" p)
                (display "(export #t)\n" p)
                (display "(defstruct pair-box (a b) equal: #t)\n" p)
                (display "(defvalues (_ wildcard-bound) (values 10 20))\n" p)
                (display "(def (compute n)\n" p)
                (display "  (let lp ((i 0) (acc 0))\n" p)
                (display "    (if (fx< i n) (lp (fx+ i 1) (fx+ acc (pair-box-a (make-pair-box i 1)))) acc)))\n" p)))
            ;; Warm shared optimizer snapshot once so all 4 concurrent workers
            ;; compile against the exact same optimizer state
            (let ((warm (path-expand "warm" dir)))
              (create-directory* warm)
              (compile-module src [output-dir: warm optimize: #t generate-ssxi: #t invoke-gsc: #f]))
            (let* ((outs (map (lambda (i)
                                (let ((d (path-expand (string-append "w" (number->string i)) dir)))
                                  (create-directory* d)
                                  d))
                              '(0 1 2 3)))
                   (threads (map (lambda (d)
                                   (spawn (lambda ()
                                            (compile-module src [output-dir: d optimize: #t generate-ssxi: #t invoke-gsc: #f]))))
                                 outs)))
              (for-each thread-join! threads)
              (let ((ref-ssi  (path-expand "detmeta/detmod.ssi" (car outs)))
                    (ref-ssxi (path-expand "detmeta/detmod.ssxi.ss" (car outs)))
                    (ref-scm0 (path-expand "detmeta/detmod~0.scm" (car outs))))
                (for-each
                 (lambda (d)
                   (check (files-byte-equal? ref-ssi (path-expand "detmeta/detmod.ssi" d)) => #t)
                   (check (files-byte-equal? ref-ssxi (path-expand "detmeta/detmod.ssxi.ss" d)) => #t)
                   (check (files-byte-equal-ignoring-timestamp?
                           ref-scm0
                           (path-expand "detmeta/detmod~0.scm" d)
                           'detmeta/detmod::timestamp)
                          => #t))
                 (cdr outs)))))
          (delete-file-or-directory dir #t))))))

;;; -*- Gerbil -*-
;;; Semantic, precedence, epoch-invalidation, symbolic-fallback, and SMP concurrency
;;; tests for direct symbolic expander tables, pre-resolved lazy import descriptors,
;;; and the epoch-guarded thread-local resolution cache.

(import :std/test
        :std/make
        :std/sync/nursery
        :gerbil/expander)

(export expander-resolution-fastpath-test)

(def (with-temp-root prefix proc)
  (let ((root (create-temporary-directory [path: (path-expand prefix "/tmp") permissions: #o700])))
    (unwind-protect
      (proc root)
      (when (file-exists? root)
        (delete-file-or-directory root #t)))))

(def (write-src! path content)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p))))

(def (symbolic-backed-hash-table? ht)
  (and (##structure? ht)
       (##eq? (##structure-type ht) HashTable::t)
       (let ((raw (##unchecked-structure-ref ht 1 HashTable::t #f)))
         (and (##structure? raw)
              (##eq? (##structure-type raw) symbol-hash-table::t)))))

(def expander-resolution-fastpath-test
  (test-suite "expander direct symbolic tables and epoch-guarded resolution cache"

    (test-case "expander contexts and export indices use direct symbolic tables with fallback"
      (let* ((root (make-root-context #f))
             (top  (make-top-context root))
             (mod  (make-module-context 'symtest/mod top "symtest/mod" #f))
             (loc  (make-local-context mod))
             (base (import-module ':gerbil/base #f #f))
             (pre  (make-prelude-context base root))
             (gkey (gensym 'probe-sym)))
        ;; Standard expander contexts are backed by symbol-hash-table::t;
        ;; local-context starts zero-alloc inline (#f table) and spills lazily
        ;; to a bare unwrapped symbol-hash-table::t on the 3rd distinct symbol key.
        (check (symbolic-backed-hash-table? (&expander-context-table root)) => #t)
        (check (symbolic-backed-hash-table? (&expander-context-table top)) => #t)
        (check (symbolic-backed-hash-table? (&expander-context-table mod)) => #t)
        (check (&expander-context-table loc) => #f)
        (core-context-put! loc 'loc-a 1)
        (core-context-put! loc 'loc-b 2)
        (check (&expander-context-table loc) => #f)
        (core-context-put! loc 'loc-c 3)
        (check (and (##structure? (&expander-context-table loc))
                    (##eq? (##structure-type (&expander-context-table loc)) symbol-hash-table::t))
               => #t)
        (check (symbolic-backed-hash-table? (&expander-context-table pre)) => #t)

        ;; Export index phase tables are also symbolic-backed
        (let ((idx (core-module-export-index base)))
          (check (pair? idx) => #t)
          (check (andmap (lambda (pair) (symbolic-backed-hash-table? (cdr pair))) idx) => #t))

        ;; Interned symbols, uninterned gensyms, and non-symbol fallback keys
        (let ((sym-tab (&expander-context-table mod))
              (custom-tab (make-hash-table)))
          (expander-table-set! sym-tab 'alpha 11)
          (expander-table-set! sym-tab gkey 22)
          (check (expander-table-ref sym-tab 'alpha) => 11)
          (check (expander-table-ref sym-tab gkey) => 22)
          (check (expander-table-ref sym-tab 'missing) => #f)
          ;; Non-symbol key & custom equal? HashTable transparently fall back to hash-get/hash-put!
          (expander-table-set! custom-tab "str-key" 33)
          (expander-table-set! custom-tab '(pair key) 44)
          (check (expander-table-ref custom-tab "str-key") => 33)
          (check (expander-table-ref custom-tab '(pair key)) => 44)
          (check (expander-table-ref custom-tab "absent") => #f))))

    (test-case "pre-resolved frozen descriptors vs mutable top-context isolation"
      (let* ((base (import-module ':gerbil/base #f #f))
             (pre  (core-module->prelude-context base))
             (pre-lazy (expander-table-ref (&expander-context-table pre) +lazy-imports-key+)))
        ;; Prelude context carries a frozen descriptor with direct HashTable entry
        (check (vector? pre-lazy) => #t)
        (check (vector-ref pre-lazy 0) => 'frozen)
        (check (vector-ref pre-lazy 1) => 0)
        (let ((entries (vector-ref pre-lazy 2)))
          (check (length entries) => 1)
          (check (vector-ref (car entries) 0) => 'prelude-weak)
          (check (symbolic-backed-hash-table? (vector-ref (car entries) 1)) => #t))

        ;; Compiled .ssi context carries frozen descriptors with direct HashTable entries
        (let* ((core-mod (import-module ':gerbil/core #f #f))
               (core-lazy (expander-table-ref (&expander-context-table core-mod) +lazy-imports-key+)))
          (when core-lazy
            (check (vector? core-lazy) => #t)
            (check (vector-ref core-lazy 0) => 'frozen)
            (check (andmap (lambda (e) (and (not (pair? e)) (HashTable? e)))
                           (vector-ref core-lazy 2))
                   => #t)))

        ;; Mutable top-context carries 'mutable descriptor and is NEVER cached even when
        ;; current-expander-lazy-cache is active.
        (let* ((top (make-top-context (make-root-context)))
               (cache (make-expander-lazy-cache)))
          (parameterize ((current-expander-context top)
                         (current-expander-phi 0)
                         (current-expander-lazy-cache cache))
            (core-expand '(import :gerbil/base))
            (let ((top-lazy (expander-table-ref (&expander-context-table top) +lazy-imports-key+)))
              (check (vector? top-lazy) => #t)
              (check (vector-ref top-lazy 0) => 'mutable))
            (let ((b1 (core-context-get/lazy top 'car)))
              (check (import-binding? b1) => #t)
              ;; top-context must not have been entered into thread-local cache
              (check (gc-table-ref (vector-ref cache 1) top #f) => #f))
            ;; Subsequent local binding immediately shadows lazy import
            (core-context-put! top 'car (make-top-binding 'local#car 'car 0))
            (let ((b2 (core-context-get/lazy top 'car)))
              (check (import-binding? b2) => #f)
              (check (&binding-id b2) => 'local#car))))))

    (test-case "epoch-guarded cache flushes positive hits and negative misses on invalidation"
      (with-temp-root "gerbil-exp-fastpath-"
        (lambda (root)
          (let* ((srcdir (path-expand "src" root))
                 (libdir (path-expand "lib" root))
                 (pkg-dir (path-expand "eppkg" srcdir))
                 (up-ss (path-expand "upstream.ss" pkg-dir))
                 (up-ssi (path-expand "eppkg/upstream.ssi" libdir)))
            (write-src! up-ss
              "package: eppkg\n(export alpha-val)\n(def alpha-val 10)\n")
            (make '("eppkg/upstream")
                  srcdir: srcdir libdir: libdir optimize: #t debug: #f verbose: #f)
            (check (file-exists? up-ssi) => #t)

            (let* ((mod1 (import-module up-ssi #t #f))
                   (pre1 (core-module->prelude-context mod1))
                   (ep0  (core-expander-invalidation-epoch))
                   (cache (make-expander-lazy-cache)))
              (parameterize ((current-expander-lazy-cache cache))
                ;; Populate positive hit (alpha-val) and negative miss (beta-val)
                (let ((h1 (core-context-get/lazy pre1 'alpha-val))
                      (m1 (core-context-get/lazy pre1 'beta-val)))
                  (check (import-binding? h1) => #t)
                  (check (&binding-id h1) => 'eppkg/upstream#alpha-val)
                  (check m1 => #f)
                  ;; Verify both positive and negative entries are cached in thread-local table
                  (let ((ctab (gc-table-ref (vector-ref cache 1) pre1 #f)))
                    (check (not (not ctab)) => #t)
                    (check (eq? (symbolic-table-ref ctab 'alpha-val +lazy-cache-absent+) h1) => #t)
                    (check (eq? (symbolic-table-ref ctab 'beta-val +lazy-cache-absent+) +lazy-cache-miss+) => #t))
                  ;; Cache hit returns identical binding object (zero re-allocation!)
                  (check (eq? (core-context-get/lazy pre1 'alpha-val) h1) => #t)
                  (check (core-context-get/lazy pre1 'beta-val) => #f))

                ;; Mutate upstream source to add beta-val, recompile, and invalidate!
                (write-src! up-ss
                  "package: eppkg\n(export alpha-val beta-val)\n(def alpha-val 20)\n(def beta-val 99)\n")
                (make '("eppkg/upstream")
                      srcdir: srcdir libdir: libdir optimize: #t debug: #f force: #t verbose: #f)
                (core-invalidate-module! up-ssi)
                (let ((ep1 (core-expander-invalidation-epoch)))
                  (check (> ep1 ep0) => #t)
                  (let* ((mod2 (import-module up-ssi #t #f))
                         (pre2 (core-module->prelude-context mod2)))
                    ;; Active cache observes epoch advance, clears stale map, and resolves new exports!
                    (let ((h2 (core-context-get/lazy pre2 'alpha-val))
                          (b2 (core-context-get/lazy pre2 'beta-val)))
                      (check (vector-ref cache 0) => (core-expander-invalidation-epoch))
                      (check (import-binding? h2) => #t)
                      (check (import-binding? b2) => #t)
                      (check (&binding-id b2) => 'eppkg/upstream#beta-val)
                      ;; Old stale context entry was purged from cmap
                      (check (gc-table-ref (vector-ref cache 1) pre1 #f) => #f))))))))))

    (test-case "local-context fast path shadowing and concurrent SMP module expansion"
      (with-temp-root "gerbil-exp-smp-"
        (lambda (root)
          (let* ((srcdir (path-expand "src" root))
                 (libdir (path-expand "lib" root))
                 (mod-count 8)
                 (paths
                  (map (lambda (i)
                         (let* ((nm (string-append "worker-" (number->string i)))
                                (p (path-expand (string-append "smppkg/" nm ".ss") srcdir)))
                           (write-src! p
                             (string-append
                              "package: smppkg\n"
                              "(import :gerbil/base)\n"
                              "(export compute)\n"
                              "(def (compute x)\n"
                              "  (let* ((cons (lambda (a b) (+ a b)))\n"
                              "         (car (lambda (v) (* v 2)))\n"
                              "         (y (cons x " (number->string i) ")))\n"
                              "    (let ((z (car y)))\n"
                              "      (list z (+ x " (number->string i) ")))))\n"))
                           p))
                       (iota mod-count))))
            ;; Expand all 8 modules concurrently across SMP workers; each gets its own
            ;; isolated thread-local current-expander-lazy-cache and shares frozen :gerbil/base.
            (let* ((base (import-module ':gerbil/base #f #f))
                   (pre  (core-module->prelude-context base))
                   (pre-len-before (hash-length (&expander-context-table pre)))
                   (ctxs (parallel-map
                           (lambda (p) (import-module p #t #f))
                           paths
                           workers: mod-count)))
              (check (length ctxs) => mod-count)
              (check (andmap module-context? ctxs) => #t)
              ;; Zero post-publish mutation on shared frozen prelude-context!
              (check (hash-length (&expander-context-table pre)) => pre-len-before)
              ;; Verify lexical local-context shadowing produced exact runtime semantics
              (for-each
               (lambda (ctx i)
                 (eval-module ctx)
                 (let* ((sym (string->symbol (string-append "smppkg/worker-" (number->string i) "#compute")))
                        (fn (eval sym)))
                   (check (fn 10) => (list (* 2 (+ 10 i)) (+ 10 i)))))
               ctxs (iota mod-count)))))))))

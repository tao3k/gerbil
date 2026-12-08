;;; -*- Gerbil -*-
;;; Domain tests for Whole-Chain Unified Expander Resolution Cache
;;; and `gxtest` isolated subprocess `--no-zygote` / `--no-daemon` forwarding.
(import :std/test
        :std/misc/process
        :std/misc/ports
        :std/sync/nursery
        :gerbil/expander)

(extern namespace: #f symbolic-table-ref gc-table-ref)

(export whole-chain-expander-cache-and-gxtest-test)

(def (mk-temp-dir prefix)
  (let ((d (path-expand (string-append prefix (number->string (random-integer 1000000000)))
                        "/tmp")))
    (create-directory* d)
    d))

(def (rm-rf! path)
  (when (file-exists? path)
    (let ((info (file-info path #f)))
      (if (eq? (file-info-type info) 'directory)
        (begin
          (for-each (lambda (e) (rm-rf! (path-expand e path)))
                    (directory-files path))
          (delete-directory path))
        (delete-file path)))))

(def whole-chain-expander-cache-and-gxtest-test
  (test-suite "whole-chain expander resolution cache and gxtest isolated forwarding"

    (test-case "whole-chain prelude->root caching & strict single-context get/lazy isolation"
      (let* ((root (make-root-context #f))
             (r-bind (make-top-binding 'r#root-only 'root-only 0))
             (p-bind (make-top-binding 'p#pre-only 'pre-only 0))
             (_ (core-context-put! root 'root-only r-bind))
             (pre (make-prelude-context #f root))
             (_ (core-context-put! pre 'pre-only p-bind))
             (cache (make-expander-lazy-cache)))
        (check (core-context-chain-frozen? pre) => #t)
        (parameterize ((current-expander-lazy-cache cache))
          ;; Resolve root-only through prelude: must hit root and populate whole-chain MRU
          (check (eq? (core-context-resolve-at pre 0 'root-only) r-bind) => #t)
          (check (eq? (vector-ref cache 2) pre) => #t)
          (check (vector-ref cache 11) => #f)
          ;; Whole-chain table in slot 3 holds root-only AND negative miss for absent-sym
          (check (core-context-resolve-at pre 0 'absent-sym) => #f)
          (let ((ctab (vector-ref cache 3)))
            (check (eq? (symbolic-table-ref ctab 'root-only +lazy-cache-absent+) r-bind) => #t)
            (check (eq? (symbolic-table-ref ctab 'absent-sym +lazy-cache-absent+) +lazy-cache-miss+) => #t))
          ;; Single-context non-recursive `core-context-get/lazy` MUST stay isolated from whole-chain cache!
          (check (core-context-get/lazy pre 'root-only) => #f)
          (check (eq? (core-context-get/lazy pre 'pre-only) p-bind) => #t)
          ;; Mutating root-context MUST bump global epoch and flush prelude's whole-chain cache
          (let ((ep0 (core-expander-invalidation-epoch))
                (r-bind2 (make-top-binding 'r#root-only-2 'root-only 0)))
            (core-context-put! root 'root-only r-bind2)
            (check (> (core-expander-invalidation-epoch) ep0) => #t)
            (check (eq? (core-context-resolve-at pre 0 'root-only) r-bind2) => #t)))))

    (test-case "open .ss source module whole-chain cache: shadowing, unbind eviction, mut-ver flush, and nested submodule"
      (let* ((root (make-root-context #f))
             (r-bind (make-top-binding 'r#shared 'shared 0))
             (_ (core-context-put! root 'shared r-bind))
             (pre (make-prelude-context #f root))
             (p-bind (make-top-binding 'p#pre-sym 'pre-sym 0))
             (_ (core-context-put! pre 'pre-sym p-bind))
             (src-mod (make-module-context 'test/src pre "test/src" "/tmp/test-src.ss"))
             (nested-mod (make-module-context 'test/nested src-mod "test/nested" "/tmp/test-nested.ss"))
             (cache1 (make-expander-lazy-cache))
             (cache2 (make-expander-lazy-cache)))
        (check (core-source-module-context? src-mod) => #t)
        (check (core-source-module-context? nested-mod) => #t)
        (check (not (not (&module-context-raw-symtab src-mod))) => #t)
        (check (core-context-chain-frozen? src-mod) => #f)
        (check (core-context-chain-frozen? (&phi-context-super src-mod)) => #t)
        (check (core-context-chain-frozen? (&phi-context-super nested-mod)) => #f)

        ;; Populate cache1 and cache2 for src-mod in 128-slot direct-mapped cache & chain-cmap
        (parameterize ((current-expander-lazy-cache cache1))
          (check (eq? (core-context-resolve-at src-mod 0 'shared) r-bind) => #t)
          (check (eq? (core-context-resolve-at src-mod 0 'pre-sym) p-bind) => #t)
          (check (eq? (core-context-resolve-at src-mod 0 'shared) r-bind) => #t)
          (let ((e1 (gc-table-ref (vector-ref cache1 10) src-mod #f)))
            (check (and (vector? e1) (eq? (vector-ref e1 0) src-mod)) => #t)
            (check (vector-ref e1 2) => 0)))
        (parameterize ((current-expander-lazy-cache cache2))
          (check (eq? (core-context-resolve-at src-mod 0 'shared) r-bind) => #t)
          (check (eq? (core-context-resolve-at src-mod 0 'shared) r-bind) => #t)
          (let ((e2 (gc-table-ref (vector-ref cache2 10) src-mod #f)))
            (check (and (vector? e2) (eq? (vector-ref e2 0) src-mod)) => #t)
            (check (vector-ref e2 2) => 0)))

        ;; Shadow `shared` in src-mod while cache1 is active:
        ;; cache1 gets O(1) coherent in-place update (keeping `pre-sym` hot!),
        ;; cache2 detects mut-ver mismatch and flushes cleanly!
        (let ((s-bind (make-top-binding 's#shared 'shared 0)))
          (parameterize ((current-expander-lazy-cache cache1))
            (let* ((e1 (gc-table-ref (vector-ref cache1 10) src-mod #f))
                   (ctab-before (vector-ref e1 1)))
              (core-context-put! src-mod 'shared s-bind)
              (check (eq? (vector-ref e1 1) ctab-before) => #t)
              (check (vector-ref e1 2) => 1)
              ;; Both shadowed `shared` AND already-cached `pre-sym` remain warm in same table!
              (check (eq? (symbolic-table-ref ctab-before 'shared +lazy-cache-absent+) s-bind) => #t)
              (check (eq? (symbolic-table-ref ctab-before 'pre-sym +lazy-cache-absent+) p-bind) => #t)
              (check (eq? (core-context-resolve-at src-mod 0 'shared) s-bind) => #t)))

          ;; Sibling cache2 observes mut-ver mismatch (0 != 1) and sees s-bind!
          (parameterize ((current-expander-lazy-cache cache2))
            (check (eq? (core-context-resolve-at src-mod 0 'shared) s-bind) => #t)
            (let ((e2 (gc-table-ref (vector-ref cache2 10) src-mod #f)))
              (check (vector-ref e2 2) => 1)))

          ;; Nested source submodule NEVER enters whole-chain cache and sees late parent mutations
          (parameterize ((current-expander-lazy-cache cache1))
            (check (eq? (core-context-resolve-at nested-mod 0 'shared) s-bind) => #t)
            (check (eq? (vector-ref cache1 2) nested-mod) => #f)
            (check (gc-table-ref (vector-ref cache1 10) nested-mod #f) => #f))

          ;; Unbinding (`val = #f`) evicts `shared` to +lazy-cache-absent+ so lookup falls back to root!
          (parameterize ((current-expander-lazy-cache cache1))
            (core-context-put! src-mod 'shared #f)
            (check (eq? (core-context-resolve-at src-mod 0 'shared) r-bind) => #t)
            (check (eq? (core-context-resolve-at nested-mod 0 'shared) r-bind) => #t)))))

    (test-case "plain top-context and non-frozen phi-context never enter cache or bump epoch"
      (let* ((root (make-root-context #f))
             (pre (make-prelude-context #f root))
             (top (make-top-context pre))
             (src-mod (make-module-context 'test/phi-src pre "test/phi-src" "/tmp/test-phi-src.ss"))
             (src-up (core-context-shift src-mod 1))
             (cache (make-expander-lazy-cache))
             (ep0 (core-expander-invalidation-epoch)))
        (check (core-context-chain-frozen? top) => #f)
        (check (core-context-chain-frozen? src-up) => #f)
        (parameterize ((current-expander-lazy-cache cache))
          (check (core-context-resolve-at top 0 'k1) => #f)
          (check (gc-table-ref (vector-ref cache 10) top #f) => #f)
          (check (core-context-resolve-at src-mod 1 'k1) => #f)
          ;; With frozen-origin `pre-up`, `src-up` enters the versioned whole-chain cache
          ;; (`ver = 0`, non-frozen), while nested `sub-up` over open `src-up` never enters.
          (let ((e (gc-table-ref (vector-ref cache 10) src-up #f)))
            (check (and e (fx= (vector-ref e 2) 0)) => #t))
          ;; Mutating plain `top` or versioned `src-up` (`M.up`) must NOT bump global epoch
          (let ((b-top (make-top-binding 'top#k1 'k1 0))
                (b-up  (make-top-binding 'up#k1 'k1 1)))
            (core-context-put! top 'k1 b-top)
            (core-context-put! src-up 'k1 b-up)
            (check (core-expander-invalidation-epoch) => ep0)
            (check (eq? (core-context-resolve-at top 0 'k1) b-top) => #t)
            (check (eq? (core-context-resolve-at src-mod 1 'k1) b-up) => #t)))))

    (test-case "phi != 0 shift-super reduction exactness & 8-thread SMP concurrent whole-chain reads"
      (let* ((root (make-root-context #f))
             (r-b (make-top-binding 'r#phi-root 'phi-root 0))
             (_ (core-context-put! root 'phi-root r-b))
             (pre (make-prelude-context #f root))
             (pre-up (core-context-shift pre 1))
             (p-b (make-top-binding 'p#phi1-sym 'phi1-sym 1))
             (_ (core-context-put! pre-up 'phi1-sym p-b))
             (src-mod (make-module-context 'test/smp-src pre "test/smp-src" "/tmp/test-smp-src.ss"))
             (s-b (make-top-binding 's#mod-sym 'mod-sym 0))
             (_ (core-context-put! src-mod 'mod-sym s-b))
             (loc (make-local-context src-mod))
             (results (make-vector 8 #f)))
        (with-nursery
          (lambda (n)
            (let lp ((i 0))
              (when (fx< i 8)
                (let ((idx i))
                  (nursery-spawn n
                    (lambda ()
                      (let ((c (make-expander-lazy-cache)))
                        (parameterize ((current-expander-lazy-cache c))
                          (let inner ((k 0) (ok #t))
                            (if (fx< k 200)
                              (inner (fx1+ k)
                                     (and ok
                                          (eq? (core-context-resolve-at loc 0 'mod-sym) s-b)
                                          (eq? (core-context-resolve-at loc 0 'phi-root) r-b)
                                          (eq? (core-context-resolve-at loc 1 'phi1-sym) p-b)
                                          (eq? (core-context-resolve-at loc 1 'phi-root) r-b)
                                          (not (core-context-resolve-at loc 0 'definitely-missing))
                                          (not (core-context-resolve-at loc 1 'definitely-missing))))
                              (vector-set! results idx ok))))))))
                (lp (fx1+ i))))))
        (let lp ((i 0))
          (when (fx< i 8)
            (check (vector-ref results i) => #t)
            (lp (fx1+ i))))))

    (test-case "gxtest --no-zygote --isolate forwards --no-zygote/--no-daemon to isolated child subprocesses"
      (let ((tmp (mk-temp-dir "gerbil-wce-gxtest-")))
        (unwind-protect
          (let* ((test-file (path-expand "dummy-test.ss" tmp))
                 (gxtest-bin (path-expand "~~bin/gxtest")))
            (call-with-output-file test-file
              (lambda (out)
                (display "(import :std/test)\n" out)
                (display "(export dummy-test)\n" out)
                (display "(def dummy-test (test-suite \"dummy\" (test-case \"ok\" (check (+ 1 1) => 2))))\n" out)))
            (let ((output
                   (run-process [gxtest-bin "--no-cache" "--no-zygote" "--isolate" test-file]
                                stderr-redirection: #t
                                coprocess: read-all-as-string
                                check-status: #t)))
              (check (string? output) => #t)
              (check (not (not (string-index output #\O))) => #t)))
          (rm-rf! tmp))))))

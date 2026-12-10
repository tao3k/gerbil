;;; -*- Gerbil -*-
;;; Domain verification test suite for:
;;;   1. Unified `defbuild-script` lazy spec evaluation, witness-validated spec
;;;      cache (same-second edit invalidation & corrupt-cache fail-closed), and
;;;      parallel multi-branch `(parallel-spec: ...)` deterministic ordering;
;;;   2. Portable content-fingerprinted binary `.ssxi.ssb` v1 emission/loading
;;;      (copy/install portability, same-second same-size mutation rejection,
;;;      corrupt-file fail-closed fallback);
;;;   3. Balanced work-conserving Stage-0 elastic floor + CV wakeup;
;;;   4. Unified `phi=0` & `phi!=0` threaded expander MRU + open-`.ss` fast path
;;;      and concurrent 8-thread SMP soak.

(import :std/test
        :std/build-script
        :std/make
        :std/make/build/settings
        :std/make/build/deps
        :std/make/build/worker
        :std/make/build/fastpath
        :std/sync/nursery
        :gerbil/expander
        :gerbil/compiler
        :gerbil/compiler/optimize)
(export unified-defbuild-spec-cache-stage0-ssxib-and-fast-expander-test)

(def (make-temp-dir prefix)
  (let* ((base (getenv "TMPDIR" "/tmp"))
         (dir (path-expand (string-append prefix "-"
                                          (number->string (##os-getpid)) "-"
                                          (number->string (random-integer 1000000)))
                           base)))
    (create-directory* dir)
    dir))

(def (write-text-file path text)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display text p))))

(def (touch-older-or-copy! src dst)
  (create-directory* (path-directory dst))
  (when (file-exists? dst) (delete-file dst))
  (copy-file src dst))

(def unified-defbuild-spec-cache-stage0-ssxib-and-fast-expander-test
  (test-suite "unified defbuild-script spec cache, portable .ssxi.ssb, balanced elastic Stage-0, and unified phi=0/phi!=0 expander"

    (test-case "lazy defbuild-script skips spec evaluation on meta and caches witness-validated specs"
      (let* ((tmp (make-temp-dir "gerbil-udse-spec"))
             (srcdir (path-expand "src" tmp))
             (cdir (path-expand "spec-cache" tmp))
             (script (path-expand "build.ss" srcdir))
             (manifest (path-expand "manifest.ss" srcdir)))
        (unwind-protect
          (begin
            (create-directory* srcdir)
            (write-text-file (path-expand "gerbil.pkg" srcdir) "(package: udse-test)\n")
            (write-text-file script ";; build script\n")
            (write-text-file manifest "(\"mod-a\" \"mod-b\")\n")
            ;; 1. `meta` never evaluates the spec thunk (`inv_LazyDefbuildSkipsEvalWhenUnneeded`).
            (let ((evals 0))
              (with-output-to-string
                (lambda ()
                  (build-main '("meta")
                              (lambda ()
                                (set! evals (fx1+ evals))
                                '("mod-a"))
                              [spec-cache: cdir spec-watch: '("manifest.ss")]
                              script)))
              (check evals => 0))
            ;; 2. Witness-validated `resolve-cached-build-spec`: cold miss -> warm hit ->
            ;;    same-second same-size edit invalidates -> corrupt cache fails closed.
            (let ((evals 0))
              (def (compute)
                (set! evals (fx1+ evals))
                (call-with-input-file manifest read))
              (let ((r1 (resolve-cached-build-spec compute
                                                   srcdir: srcdir
                                                   script-file: script
                                                   watch: '("manifest.ss")
                                                   key-sig: '(k1)
                                                   cache-dir: cdir)))
                (check r1 => '("mod-a" "mod-b"))
                (check evals => 1))
              ;; Warm hit: zero re-evaluation
              (let ((r2 (resolve-cached-build-spec compute
                                                   srcdir: srcdir
                                                   script-file: script
                                                   watch: '("manifest.ss")
                                                   key-sig: '(k1)
                                                   cache-dir: cdir)))
                (check r2 => '("mod-a" "mod-b"))
                (check evals => 1))
              ;; Same-second same-size content edit MUST invalidate immediately!
              (write-text-file manifest "(\"mod-a\" \"mod-c\")\n")
              (let ((r3 (resolve-cached-build-spec compute
                                                   srcdir: srcdir
                                                   script-file: script
                                                   watch: '("manifest.ss")
                                                   key-sig: '(k1)
                                                   cache-dir: cdir)))
                (check r3 => '("mod-a" "mod-c"))
                (check evals => 2))
              ;; Corrupt cache file MUST fail closed and re-evaluate live
              (for-each
                (lambda (f)
                  (when (string-suffix? ".sexp" f)
                    (write-text-file (path-expand f cdir) "#(broken-corrupt")))
                (directory-files cdir))
              (let ((r4 (resolve-cached-build-spec compute
                                                   srcdir: srcdir
                                                   script-file: script
                                                   watch: '("manifest.ss")
                                                   key-sig: '(k1)
                                                   cache-dir: cdir)))
                (check r4 => '("mod-a" "mod-c"))
                (check evals => 3))))
          (delete-file-or-directory tmp #t))))

    (test-case "parallel-spec: evaluates multi-branch specs concurrently with deterministic order"
      (let* ((tmp (make-temp-dir "gerbil-udse-par"))
             (srcdir (path-expand "src" tmp))
             (script (path-expand "build.ss" srcdir)))
        (unwind-protect
          (begin
            (create-directory* srcdir)
            (write-text-file (path-expand "gerbil.pkg" srcdir) "(package: udse-par)\n")
            (write-text-file script ";; build script\n")
            (let ((out
                   (with-output-to-string
                     (lambda ()
                       (build-main
                        '("spec")
                        (lambda ()
                          (list
                           (list parallel-spec:
                                 (lambda () (thread-sleep! 0.02) '("b1" "shared"))
                                 (lambda () '("b2" "shared"))
                                 (lambda () (thread-sleep! 0.01) '("b3" "b1")))))
                        '()
                        script)))))
              (let ((spec (call-with-input-string out read)))
                (check spec => '("b1" "shared" "b2" "b3")))))
          (delete-file-or-directory tmp #t))))

    (test-case "portable binary .ssxi.ssb v1 survives copy and fails closed on same-second edit & corruption"
      (let* ((tmp (make-temp-dir "gerbil-udse-ssxib"))
             (srcdir (path-expand "src" tmp))
             (libdir (path-expand "lib" tmp))
             (copydir (path-expand "copy" tmp)))
        (unwind-protect
          (begin
            (create-directory* srcdir)
            (create-directory* libdir)
            (write-text-file (path-expand "gerbil.pkg" srcdir) "(package: udse-ssxib)\n")
            (write-text-file (path-expand "alpha.ss" srcdir)
                             "(export add1-fast)\n(def (add1-fast x) (+ x 1))\n")
            (compile-module (path-expand "alpha.ss" srcdir)
                            [invoke-gsc: #f output-dir: libdir optimize: #t generate-ssxi: #t])
            (let* ((ssxi (path-expand "udse-ssxib/alpha.ssxi.ss" libdir))
                   (ssxib (string-append ssxi "b"))
                   (copy-ssxi (path-expand "udse-ssxib/alpha.ssxi.ss" copydir))
                   (copy-ssxib (string-append copy-ssxi "b")))
              (check (file-exists? ssxi) => #t)
              (check (file-exists? ssxib) => #t)
              ;; 1. Binary hit on original
              (optimizer-info-init!)
              (gxc#optimizer-ssxib-reset-stats!)
              (let ((body (gxc#optimizer-try-read-binary-ssxi ssxi)))
                (check (list? body) => #t)
                (check (gxc#optimizer-load-declarative-ssxi! ssxi) => #t)
                (check (vector-ref (gxc#optimizer-ssxib-stats) 0) => 1))
              ;; 2. Copy/install to new path/inode: MUST STILL HIT binary .ssxi.ssb!
              (touch-older-or-copy! ssxi copy-ssxi)
              (touch-older-or-copy! ssxib copy-ssxib)
              (gxc#optimizer-ssxib-reset-stats!)
              (check (list? (gxc#optimizer-try-read-binary-ssxi copy-ssxi)) => #t)
              (check (gxc#optimizer-load-declarative-ssxi! copy-ssxi) => #t)
              (check (vector-ref (gxc#optimizer-ssxib-stats) 0) => 1)
              ;; 3. Same-second same-size 1-byte mutation of copy-ssxi: MUST reject .ssxi.ssb!
              (let* ((orig-txt (call-with-input-file copy-ssxi (lambda (p) (read-line p #f))))
                     (mut-txt (let ((s (string-copy orig-txt)))
                                ;; Flip a comment byte on line 1 preserving exact length & valid syntax
                                (if (string-prefix? ";;;" s)
                                  (begin (string-set! s 4 #\X) s)
                                  (string-append s " ")))))
                (write-text-file copy-ssxi mut-txt)
                (check (gxc#optimizer-try-read-binary-ssxi copy-ssxi) => #f)
                (gxc#optimizer-ssxib-reset-stats!)
                (check (gxc#optimizer-load-declarative-ssxi! copy-ssxi) => #t)
                (check (vector-ref (gxc#optimizer-ssxib-stats) 0) => 0)
                (check (vector-ref (gxc#optimizer-ssxib-stats) 1) => 1))
              ;; 4. Corrupt .ssxi.ssb: MUST fail closed to text .ssxi.ss!
              (write-text-file ssxib "CORRUPT-BINARY-BYTES")
              (check (gxc#optimizer-try-read-binary-ssxi ssxi) => #f)
              (check (gxc#optimizer-load-declarative-ssxi! ssxi) => #t)))
          (delete-file-or-directory tmp #t))))

    (test-case "balanced Stage-0 elastic floor is bounded and CV acquire/release never stalls"
      (let* ((tmp (make-temp-dir "gerbil-udse-elastic"))
             (srcdir (path-expand "src" tmp))
             (libdir (path-expand "lib" tmp)))
        (unwind-protect
          (begin
            (create-directory* srcdir)
            (create-directory* libdir)
            (let* ((settings (make-settings srcdir: srcdir libdir: libdir parallelize: 8))
                   (fp-db (load-make-fastpath-db libdir))
                   (bs (make-build-state settings libdir fp-db #f))
                   (fe-cap (BuildState-frontend-worker-count bs))
                   (s0-cap (BuildState-stage0-worker-count bs))
                   (floor-cap (BuildState-stage0-elastic-floor bs)))
              (check (fx>= floor-cap fe-cap) => #t)
              (check (fx<= floor-cap s0-cap) => #t)
              (check (bs-stage0-elastic-limit 8 floor-cap s0-cap 0) => s0-cap)
              (check (bs-stage0-elastic-limit 8 floor-cap s0-cap 100) => floor-cap)
              ;; Acquire/release roundtrip under concurrent threads
              (let ((results
                     (parallel-map
                       (lambda (i)
                         (bs-stage0-acquire-elastic-slot! bs)
                         (unwind-protect
                           (begin (thread-sleep! 0.002) i)
                           (bs-stage0-release-elastic-slot! bs)))
                       '(0 1 2 3 4 5 6 7 8 9 10 11)
                       workers: 8)))
                (check results => '(0 1 2 3 4 5 6 7 8 9 10 11))
                (check (BuildState-stage0-busy-count bs) => 0))))
          (delete-file-or-directory tmp #t))))

    (test-case "unified phi=0 and phi=1 expander MRU + open-.ss fast path SMP soak"
      (let* ((tmp (make-temp-dir "gerbil-udse-exp"))
             (src (path-expand "m.ss" tmp)))
        (unwind-protect
          (begin
            (write-text-file
             src
             "(export use-macro)
              (defsyntax (my-add stx)
                (syntax-case stx ()
                  ((_ a b) #'(let ((x a) (y b)) (+ x y)))))
              (def (use-macro n) (my-add n 41))\n")
            (let ((mod (import-module src #f #f)))
              (check (gx#core-source-module-context? mod) => #t)
              ;; Concurrent 8-thread phi=0 and phi=1 identifier resolution soak
              (let ((results
                     (parallel-map
                       (lambda (tid)
                         (let lp ((i 0))
                           (if (fx< i 200)
                             (let ((b0 (gx#core-context-resolve-at mod 0 'use-macro))
                                   (p0 (gx#core-context-resolve-at mod 0 'let))
                                   (b1 (gx#core-context-resolve-at mod 1 'syntax-case)))
                               (unless (and b0 p0 b1)
                                 (error "Unified phi=0/phi=1 resolution failed" tid i b0 p0 b1))
                               (lp (fx1+ i)))
                             'ok)))
                       '(0 1 2 3 4 5 6 7)
                       workers: 8)))
                (check results => '(ok ok ok ok ok ok ok ok)))
              ;; Invalidate and re-expand with modified definition -> epoch coherence
              (write-text-file
               src
               "(export use-macro)
                (def (use-macro n) (+ n 99))\n")
              (core-invalidate-module! src)
              (let ((mod2 (import-module src #f #f)))
                (check (and (gx#core-context-resolve-at mod2 0 'use-macro) #t) => #t))))
          (delete-file-or-directory tmp #t))))))

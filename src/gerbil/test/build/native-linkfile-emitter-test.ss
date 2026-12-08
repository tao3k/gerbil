;;; -*- Gerbil -*-
;;; Semantic, ABI-equivalence, cache-invalidation, fail-closed, and SMP
;;; concurrency tests for the native in-process Gambit linkfile emitter,
;;; cached base link-index, and single-invocation fused C executable link.

(import :std/test
        :std/misc/process
        :std/sync/nursery
        :gerbil/compiler/driver)

(export native-linkfile-emitter-test)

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

(def (read-file-text path)
  (call-with-input-file path (lambda (p) (read-line p #f))))

(def (trim-ws s)
  (let* ((n (string-length s))
         (lo (let lp ((i 0))
               (if (and (< i n) (char-whitespace? (string-ref s i))) (lp (+ i 1)) i)))
         (hi (let lp ((i n))
               (if (and (> i lo) (char-whitespace? (string-ref s (- i 1)))) (lp (- i 1)) i))))
    (substring s lo hi)))

(def (substring-present? hay needle)
  (let ((hn (string-length hay))
        (nn (string-length needle)))
    (and (<= nn hn)
         (let lp ((i 0))
           (cond
            ((> (+ i nn) hn) #f)
            ((let cmp ((j 0))
               (or (= j nn)
                   (and (eqv? (string-ref hay (+ i j)) (string-ref needle j))
                        (cmp (+ j 1)))))
             #t)
            (else (lp (+ i 1))))))))

(def (normalize-preprocessed txt)
  (let ((lines (filter (lambda (l)
                         (let ((t (trim-ws l)))
                           (and (> (string-length t) 0)
                                (not (string-prefix? "#" t)))))
                       (string-split txt #\newline))))
    (string-join lines "\n")))

(def (native-link-cc-and-inc)
  (let* ((gsc (path-expand "bin/gsc" (gerbil-home)))
         (cfg (gambuild-obj-config gsc #f))
         (cc (if cfg (car cfg) "cc"))
         (inc (path-expand "include" (gerbil-home))))
    (values gsc cc inc)))

(def (preprocess-c cc inc c-path)
  (normalize-preprocessed
   (run-process [cc "-std=c23" "-E" "-P" (string-append "-I" inc) c-path]
                stdout-redirection: #t
                stderr-redirection: #t)))

(def (compile-and-nm cc inc c-path o-path)
  (run-process [cc "-std=c23" "-c" "-O0" (string-append "-I" inc) c-path "-o" o-path]
               stdout-redirection: #t
               stderr-redirection: #t)
  (run-process ["nm" o-path]
               stdout-redirection: #t
               stderr-redirection: #t))

(def native-linkfile-emitter-test
  (test-suite "native-linkfile-emitter"
    (test-case "incremental and flat native linkfiles match Gambit gsc -link identically"
      (when (file-exists? (path-expand "lib/libgerbil_.c" (gerbil-home)))
        (with-temp-root "native-link-eq"
        (lambda (root)
          (let-values (((gsc cc inc) (native-link-cc-and-inc)))
            (let* ((base-l (path-expand "lib/libgerbil_.c" (gerbil-home)))
                   (alpha-ss (path-expand "alpha.ss" root))
                   (beta-ss (path-expand "beta.ss" root))
                   (alpha-c (path-expand "alpha.c" root))
                   (beta-c (path-expand "beta.c" root))
                   (ref-inc-c (path-expand "ref_inc_.c" root))
                   (nat-inc-c (path-expand "nat_inc_.c" root))
                   (ref-inc-o (path-expand "ref_inc_.o" root))
                   (nat-inc-o (path-expand "nat_inc_.o" root))
                   (ref-flat-c (path-expand "ref_flat_.c" root))
                   (nat-flat-c (path-expand "nat_flat_.c" root))
                   (ref-flat-o (path-expand "ref_flat_.o" root))
                   (nat-flat-o (path-expand "nat_flat_.o" root)))
              ;; Exercise special chars, 0/8/16-char strings, keywords, and bidirectional
              ;; supplied/demanded globals (demanded in alpha before supplied in beta and vice versa).
              (write-src! alpha-ss
                (string-append
                 "(define (foo-bar? x) (list 'len8abcd 'len16abcdefghijk 'a_b 'sym#1 (beta-late-sup x)))\n"
                 "(define (alpha-early-sup #!key (my-kw 1) (k8abcdef 2)) (list my-kw k8abcdef 'my-kw: 'k8abcdef:))\n"))
              (write-src! beta-ss
                (string-append
                 "(define (beta-late-sup x) (cons (alpha-early-sup my-kw: x) (string->symbol \"\")))\n"
                 "(define (main) (foo-bar? 42))\n"))
              (run-process [gsc "-c" "-o" alpha-c alpha-ss])
              (run-process [gsc "-c" "-o" beta-c beta-ss])

              ;; 1. Incremental link against libgerbil_.c (-nopreload alpha, -preload beta)
              (run-process [gsc "-link" "-l" base-l "-o" ref-inc-c
                            "-linker-name" "eq_inc_"
                            "-nopreload" alpha-c "-preload" beta-c])
              (let-values (((e0 h0 f0) (gsc-link-native-stats)))
                (gsc-link-incremental gsc base-l [alpha-c] [beta-c] nat-inc-c [] "eq_inc_")
                (let-values (((e1 h1 f1) (gsc-link-native-stats)))
                  (check (> e1 e0) => #t)
                  (check f1 => f0))
                ;; Second call must hit the process-wide cached base link-index.
                (gsc-link-incremental gsc base-l [alpha-c] [beta-c] nat-inc-c [] "eq_inc_")
                (let-values (((e2 h2 f2) (gsc-link-native-stats)))
                  (check (> h2 h0) => #t)
                  (check f2 => f0)))
              ;; Minimal incremental linkfile must be >100x smaller than gsc's bloated output.
              (let ((ref-sz (file-info-size (file-info ref-inc-c)))
                    (nat-sz (file-info-size (file-info nat-inc-c))))
                (check (> ref-sz (* 100 nat-sz)) => #t))
              ;; Preprocessed C and compiled `nm` symbol tables must be 100% identical.
              (check (preprocess-c cc inc nat-inc-c)
                     => (preprocess-c cc inc ref-inc-c))
              (check (compile-and-nm cc inc nat-inc-c nat-inc-o)
                     => (compile-and-nm cc inc ref-inc-c ref-inc-o))

              ;; 2. Flat bundle link (no base linkfile)
              (run-process [gsc "-link" "-flat" "-o" ref-flat-c
                            "-linker-name" "eq_flat_" alpha-c beta-c])
              (gsc-link-flat gsc [alpha-c beta-c] nat-flat-c "eq_flat_")
              (check (preprocess-c cc inc nat-flat-c)
                     => (preprocess-c cc inc ref-flat-c))
              (check (compile-and-nm cc inc nat-flat-c nat-flat-o)
                     => (compile-and-nm cc inc ref-flat-c ref-flat-o))))))))

    (test-case "base link-index cache invalidates on (mtime, size) update"
      (with-temp-root "native-link-cache"
        (lambda (root)
          (let* ((gsc (path-expand "bin/gsc" (gerbil-home)))
                 (ver (##system-version))
                 (base-c (path-expand "synth_base_.c" root))
                 (m-ss (path-expand "m.ss" root))
                 (m-c (path-expand "m.c" root))
                 (out1 (path-expand "out1_.c" root))
                 (out2 (path-expand "out2_.c" root)))
            (write-src! m-ss "(define (fresh-cache-probe-sym) 'fresh-cache-probe-sym)\n")
            (run-process [gsc "-c" "-o" m-c m-ss])
            ;; Gen 1 base linkfile does NOT contain "fresh-cache-probe-sym".
            (write-src! base-c
              (string-append
               "#ifdef ___LINKER_INFO\n("
               (number->string ver)
               " (C) \"synth_base_\" () () ((\"synth_base_\" (preload . #t))) "
               "() () () () () ())\n#else\n#endif\n"))
            (gsc-link-incremental gsc base-c [] [m-c] out1)
            (let ((txt1 (read-file-text out1)))
              (check (substring-present? txt1 "___S_fresh_2d_cache_2d_probe_2d_sym") => #t))
            ;; Gen 2 base linkfile adds "fresh-cache-probe-sym" (changes file size & mtime).
            (write-src! base-c
              (string-append
               "#ifdef ___LINKER_INFO\n("
               (number->string ver)
               " (C) \"synth_base_\" () () ((\"synth_base_\" (preload . #t))) "
               "(\"fresh-cache-probe-sym\") () () () () ())\n#else\n#endif\n"))
            (gsc-link-incremental gsc base-c [] [m-c] out2)
            (let ((txt2 (read-file-text out2)))
              (check (substring-present? txt2 "___S_fresh_2d_cache_2d_probe_2d_sym") => #f))))))

    (test-case "fail-closed fallback on unsupported link option"
      (when (file-exists? (path-expand "lib/libgerbil_.c" (gerbil-home)))
        (with-temp-root "native-link-fb"
        (lambda (root)
          (let* ((gsc (path-expand "bin/gsc" (gerbil-home)))
                 (base-l (path-expand "lib/libgerbil_.c" (gerbil-home)))
                 (m-ss (path-expand "fb.ss" root))
                 (m-c (path-expand "fb.c" root))
                 (out-c (path-expand "fb_.c" root)))
            (write-src! m-ss "(define (fb-fn) 7)\n")
            (run-process [gsc "-c" "-o" m-c m-ss])
            (let-values (((_e0 _h0 f0) (gsc-link-native-stats)))
              (gsc-link-incremental gsc base-l [] [m-c] out-c '("-warnings"))
              (let-values (((_e1 _h1 f1) (gsc-link-native-stats)))
                (check (> f1 f0) => #t)
                (check (file-exists? out-c) => #t)
                ;; Fallback path emitted Gambit's full #ifdef ___LINKER_INFO header.
                (check (string-prefix? "#ifdef ___LINKER_INFO" (read-file-text out-c)) => #t))))))))

    (test-case "concurrent SMP fused executable links and CAS-hook preservation"
      (when (file-exists? (path-expand "lib/libgerbil_.c" (gerbil-home)))
        (with-temp-root "native-link-smp"
        (lambda (root)
          (let ((outdir (path-expand "lib" root))
                (n-apps 6))
            (create-directory* outdir)
            (let loop ((i 0))
              (when (< i n-apps)
                (let ((src (path-expand (string-append "app" (number->string i) ".ss") root)))
                  (write-src! src
                    (string-append
                     "(import :std/format)\n"
                     "(export main)\n"
                     "(def (main . args) (displayln \"app-" (number->string i) ":\" (length args)))\n"))
                  (compile-module src [output-dir: outdir optimize: #f invoke-gsc: #t]))
                (loop (+ i 1))))
            ;; Concurrently link all 6 executables via fused single-invocation cc + shared base cache.
            (let-values (((e0 h0 f0) (gsc-link-native-stats)))
              (with-nursery
                (lambda (n)
                  (let loop ((i 0))
                    (when (< i n-apps)
                      (let* ((idx i)
                             (src (path-expand (string-append "app" (number->string idx) ".ss") root))
                             (bin (path-expand (string-append "app" (number->string idx)) root)))
                        (nursery-spawn n
                          (lambda ()
                            (compile-exe src [output-dir: outdir output-file: bin
                                              optimize: #f invoke-gsc: #t]))))
                      (loop (+ i 1))))))
              ;; Every concurrent compile-exe must use the native emitter with zero fallbacks!
              (let-values (((e1 h1 f1) (gsc-link-native-stats)))
                (check (>= (- e1 e0) n-apps) => #t)
                (check (>= (- h1 h0) (- n-apps 1)) => #t)
                (check f1 => f0)))
            ;; Execute every linked binary and verify exact runtime behavior.
            (let loop ((i 0))
              (when (< i n-apps)
                (let* ((bin (path-expand (string-append "app" (number->string i)) root))
                       (out (trim-ws
                             (run-process [bin "a" "b" "c"] stdout-redirection: #t))))
                  (check out => (string-append "app-" (number->string i) ":3")))
                (loop (+ i 1))))
            ;; Verify CAS-hook vector disables fused cc and invokes link-commit + exe-link-commit.
            (let* ((link-committed? #f)
                   (exe-committed? #f)
                   (hooks (vector
                           (lambda _ #f)
                           (lambda _ #f)
                           #f
                           (lambda _ #f)
                           (lambda (_base _plan _outc _ref _lopts _sig out-o)
                             (set! link-committed? (file-exists? out-o)))
                           (lambda _ #f)
                           (lambda (_gcc _objs _ld bin)
                             (set! exe-committed? (file-exists? bin)))))
                   (src0 (path-expand "app0.ss" root))
                   (bin-cas (path-expand "app0-cas" root)))
              (compile-exe src0 [output-dir: outdir output-file: bin-cas
                                 optimize: #f invoke-gsc: #t
                                 exe-obj-cache: hooks])
              (check link-committed? => #t)
              (check exe-committed? => #t)
              (check (trim-ws (run-process [bin-cas "x"] stdout-redirection: #t))
                     => "app-0:1")))))))))

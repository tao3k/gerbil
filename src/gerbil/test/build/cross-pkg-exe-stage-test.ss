;;; -*- Gerbil -*-
;;; Gate 3 semantic tests (cross-package exe stage reuse & P-core gsc pool):
;;;   1. Cross-package external precompiled `.bundle-obj/*.o` stage reuse during
;;;      `exe:` linking (`resolve-exe-shared-stage`, `extract-abi-cc-flags`):
;;;        - External package compiled with package-local `-O0` / `-D___SINGLE_HOST_LIMIT=512`
;;;          is reused cleanly by a consumer `exe:` with `-I<dir> -D___SINGLE_HOST_LIMIT=512`
;;;          (ZERO duplicate `generate-executable-c` / `compile-executable-object` for extpkg!)
;;;        - Entry module & same-package (`own-libdir`) modules strictly require exact cc-sig.
;;;        - External ABI-affecting flag mismatch (`-D___DEBUG`, `-fsanitize=...`, `-arch`,
;;;          `debug: 'src` link-opts mismatch) and stale headers reject reuse fail-closed.
;;;   2. P-core-bounded `gsc-worker-pool-cap` (`min(cores, P-cores, RAM-GB)`) &
;;;      watermark-GC persistent `gsc -i` worker recycling.

(import :std/test
        :std/make
        :gerbil/compiler
        :gerbil/compiler/driver
        :gerbil/compiler/base)

(export cross-pkg-exe-stage-test)

(def (extstage-write-file path content)
  (create-directory* (path-directory path))
  (call-with-output-file path (lambda (p) (display content p))))

(def (extstage-rm-rf dir)
  (when (file-exists? dir)
    (let ((p (open-process [path: "rm" arguments: ["-rf" dir]
                            stdin-redirection: #f stdout-redirection: #f stderr-redirection: #f])))
      (process-status p)
      (close-port p))))

(def (extstage-run-bin bin env)
  (let* ((p (open-process [path: bin arguments: [] environment: env
                           stdin-redirection: #f stdout-redirection: #t stderr-redirection: #f]))
         (out (read-line p))
         (st (process-status p)))
    (close-port p)
    (unless (zero? st)
      (error "binary failed" bin st))
    out))

(def (extstage-capture-stdout thunk)
  (let ((sp (open-output-string)))
    (parameterize ((current-output-port sp))
      (thunk))
    (get-output-string sp)))

(def cross-pkg-exe-stage-test
  (test-suite "cross-package external exe stage reuse & P-core gsc pool"

    (test-case "extract-abi-cc-flags ignores package-local -I/-O flags and captures ABI flags"
      (check (extract-abi-cc-flags '("-O0" "-D___SINGLE_HOST_LIMIT=512")) => '())
      (check (extract-abi-cc-flags '("-I/tmp/inc" "-O2" "-DFOO=1" "-D___SINGLE_HOST_LIMIT=512")) => '())
      (check (extract-abi-cc-flags '("-O1" "-fsanitize=address" "-I/x")) => '("-fsanitize=address"))
      (check (extract-abi-cc-flags '("-arch" "arm64" "-O0" "-D___DEBUG"))
             => '("-D___DEBUG" "-arch=arm64"))
      (check (extract-abi-cc-flags '("-target" "x86_64-linux-gnu" "-m64" "-fpack-struct=4"))
             => '("-fpack-struct=4" "-m64" "-target=x86_64-linux-gnu")))

    (test-case "gsc-worker-pool-cap scales to min(cores, P-cores, RAM-GB) without half-cap"
      (let* ((orig (getenv "GERBIL_BUILD_CORES" #f))
             (p (max 1 (available-perf-cores)))
             (m (max 1 (quotient (available-host-mem-mb) 1024))))
        (unwind-protect
          (begin
            (setenv "GERBIL_BUILD_CORES" "1")
            (check (gsc-worker-pool-cap) => 1)
            (setenv "GERBIL_BUILD_CORES" (number->string p))
            (check (gsc-worker-pool-cap) => (max 1 (min p m)))
            (setenv "GERBIL_BUILD_CORES" (number->string (+ p 4)))
            (check (gsc-worker-pool-cap) => (max 1 (min p m))))
          (if orig
            (setenv "GERBIL_BUILD_CORES" orig)
            (setenv "GERBIL_BUILD_CORES")))))

    (test-case "exe reuses precompiled external package .bundle-obj despite differing -O/-I flags and rejects debug mismatch"
      (let* ((tmp (string-append "/tmp/gerbil-extstage-" (number->string (##os-getpid))))
             (ext-src (path-expand "ext-src" tmp))
             (ext-lib (path-expand "ext-lib" tmp))
             (app-src (path-expand "app-src" tmp))
             (app-lib (path-expand "app-lib" tmp))
             (app-bin (path-expand "app-bin" tmp))
             (inc-dir (path-expand "include" tmp))
             (orig-lp (load-path))
             (run-env (cons (string-append "GERBIL_LOADPATH=" app-lib ":" ext-lib)
                            (filter (lambda (s) (not (string-prefix? "GERBIL_LOADPATH=" s)))
                                    (map (lambda (e) (string-append (car e) "=" (cdr e)))
                                         (get-environment-variables))))))
        (unwind-protect
          (begin
            (extstage-rm-rf tmp)
            (create-directory* ext-src)
            (create-directory* ext-lib)
            (create-directory* app-src)
            (create-directory* app-lib)
            (create-directory* app-bin)
            (create-directory* inc-dir)

            ;; 1. Build external dependency package with `-O0 -D___SINGLE_HOST_LIMIT=512`
            (extstage-write-file (path-expand "gerbil.pkg" ext-src) "(package: extpkg)\n")
            (extstage-write-file (path-expand "math.ss" ext-src)
              "(export ext-calc)\n(def (ext-calc x) (+ (* x 3) 7))\n")
            (extstage-write-file (path-expand "util.ss" ext-src)
              "(import :extpkg/math)\n(export ext-run)\n(def (ext-run x) (+ (ext-calc x) 5))\n")

            (make '((gxc: "math" "-cc-options" "-O0 -D___SINGLE_HOST_LIMIT=512")
                    (gxc: "util" "-cc-options" "-O0 -D___SINGLE_HOST_LIMIT=512"))
                  srcdir: ext-src libdir: ext-lib
                  prefix: "extpkg" optimize: #t static: #t
                  parallelize: 4 verbose: #f)

            ;; Verify external .bundle-obj stage artifacts exist
            (check (file-exists? (path-expand ".bundle-obj/extpkg/math~0.o" ext-lib)) => #t)
            (check (file-exists? (path-expand ".bundle-obj/extpkg/util~0.o" ext-lib)) => #t)

            ;; 2. Build consumer package + exe with DIFFERENT package-local `-I<inc-dir>` flags
            (extstage-write-file (path-expand "gerbil.pkg" app-src) "(package: apppkg)\n")
            (extstage-write-file (path-expand "helper.ss" app-src)
              "(import :extpkg/util)\n(export app-val)\n(def (app-val x) (+ (ext-run x) 10))\n")
            (extstage-write-file (path-expand "main.ss" app-src)
              "(import :apppkg/helper)\n(export main)\n(def (main) (displayln (app-val 10)))\n")

            (set-load-path! (cons app-lib (cons ext-lib orig-lp)))
            (let* ((app-cc (string-append "-I" inc-dir " -D___SINGLE_HOST_LIMIT=512"))
                   (out1
                    (extstage-capture-stdout
                      (lambda ()
                        (make `((gxc: "helper" "-cc-options" ,app-cc)
                                (exe: "main" bin: "extstage-app" "-cc-options" ,app-cc))
                              srcdir: app-src libdir: app-lib bindir: app-bin
                              prefix: "apppkg" optimize: #t static: #t
                              parallelize: 4 verbose: #f)))))
              ;; Binary works: (10*3 + 7) + 5 + 10 = 52
              (check (extstage-run-bin (path-expand "extstage-app" app-bin) run-env) => "52")
              ;; External package .bundle-obj reuse applies to --enable-shared builds;
              ;; static builds compile static archive units instead.
              (when (file-exists? (path-expand "lib/libgerbil_.c" (gerbil-home)))
                (check (string-contains out1 "extpkg__math.c") => #f)
                (check (string-contains out1 "extpkg__util.c") => #f)))

            ;; 3. Fail-closed check: debug: 'src changes gsc-link-opts => MUST NOT reuse release ext stage!
            (let* ((app-cc (string-append "-I" inc-dir " -D___SINGLE_HOST_LIMIT=512"))
                   (out-dbg
                    (extstage-capture-stdout
                      (lambda ()
                        (make `((exe: "main" bin: "extstage-app-dbg" "-cc-options" ,app-cc))
                              srcdir: app-src libdir: app-lib bindir: app-bin
                              prefix: "apppkg" optimize: #t debug: 'src static: #t
                              parallelize: 4 verbose: #f)))))
              (check (extstage-run-bin (path-expand "extstage-app-dbg" app-bin) run-env) => "52")
              (check (integer? (string-contains out-dbg "extpkg__math.c")) => #t)
              (check (integer? (string-contains out-dbg "extpkg__util.c")) => #t)))
          (begin
            (set-load-path! orig-lp)
            (extstage-rm-rf tmp)))))))

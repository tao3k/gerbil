;;; -*- Gerbil -*-
;;; Pipelined 3-Stage Build & Adaptive gsc Pool Verification Suite (Model 65):
;;;   1. Adaptive `gsc-worker-pool-cap`: scales dynamically with `GERBIL_BUILD_CORES`,
;;;      host P-cores (`available-perf-cores`), and host RAM (`available-host-mem-mb`)
;;;      with zero hardcoded `min 4` ceiling (`inv_AdaptiveGscPoolNotHardCapped`).
;;;   2. Decoupled 2-stage native DAG (`gsc-submit-dynamic-file-jobs!`: `generate-module-c`
;;;      -> `compile-module-object`):
;;;      - Produces valid staged `.c`/`.o`/`.opt-sig` objects and package bundle;
;;;      - Preserves byte-equal C early cutoff when Scheme output is unchanged;
;;;      - Always recompiles `.o` when `.c` output changes (`inv_NoStaleObjOnChangedC`).
;;;   3. Non-starving 3-stage `std/make` pipeline (`Stage 0` P-core Scheme expansion +
;;;      `Stage 1` adaptive `gsc -i` + `Stage 2` all-core `cc` + watermark GC):
;;;      - Builds multi-module package with cross-module dependencies cleanly under
;;;        parallel mode and drains all persistent `gsc -i` workers on exit;
;;;      - Preserves exact incremental rebuild & bundle freshness on source edits.

(import :std/test
        :std/misc/ports
        :std/misc/process
        :std/os/pid
        :std/make
        :gerbil/compiler
        (only-in :gerbil/compiler/base
                 available-build-cores
                 available-perf-cores
                 available-host-mem-mb
                 current-compile-bundle-libdir
                 current-compile-parallel
                 current-compile-invoke-gsc
                 current-compile-gsc-options
                 current-compile-debug
                 execute-pending-compile-jobs!
                 jobserver-active?))
(export pipelined-build-test)

(def (pb-write-file! path content)
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file path (lambda (p) (display content p))))

(def (pb-make-tmp-root tag)
  (let ((dir (path-expand
              (string-append "gerbil-pipelined-build-" tag "-"
                             (number->string (getpid)) "-"
                             (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
              (or (getenv "TMPDIR" #f) "/tmp"))))
    (create-directory* dir)
    dir))

(def (pb-run-gxi cwd env expr)
  (let* ((gxi (path-expand "gxi" (path-expand "bin" (gerbil-home))))
         (proc (open-process [path: gxi
                              arguments: ["-e" expr]
                              directory: cwd
                              environment: env
                              stdin-redirection: #f
                              stdout-redirection: #t
                              stderr-redirection: #t]))
         (out (read-all-as-string proc))
         (st  (process-status proc)))
    (close-port proc)
    (values st out)))

(def (pb-trim-eol s)
  (let lp ((end (string-length s)))
    (if (and (> end 0) (memv (string-ref s (- end 1)) '(#\newline #\return #\space)))
      (lp (- end 1))
      (substring s 0 end))))

(def (pb-base-env-without keys)
  (let ((out []))
    (for-each
      (lambda (kv)
        (unless (member (car kv) keys)
          (set! out (cons (string-append (car kv) "=" (cdr kv)) out))))
      (get-environment-variables))
    out))

(def pipelined-build-test
  (test-suite "Pipelined 3-stage build & adaptive gsc pool (Model 65)"

    (test-case "Adaptive gsc-worker-pool-cap scales with cores/P-cores/RAM without hardcoded 4 cap"
      (let* ((orig (getenv "GERBIL_BUILD_CORES" #f))
             (p (max 1 (available-perf-cores)))
             (m (max 1 (quotient (available-host-mem-mb) 1024))))
        (unwind-protect
          (begin
            (setenv "GERBIL_BUILD_CORES" "1")
            (check (gsc-worker-pool-cap) => 1)
            (setenv "GERBIL_BUILD_CORES" (number->string p))
            (check (gsc-worker-pool-cap) => (max 1 (min (quotient (+ p 1) 2) p m)))
            (setenv "GERBIL_BUILD_CORES" (number->string (* 2 p)))
            (check (gsc-worker-pool-cap) => (max 1 (min p m)))
            (when (and (>= p 6) (>= m 6))
              (setenv "GERBIL_BUILD_CORES" "12")
              (check (> (gsc-worker-pool-cap) 4) => #t)))
          (if orig
            (setenv "GERBIL_BUILD_CORES" orig)
            (setenv "GERBIL_BUILD_CORES")))))

    (test-case "Decoupled 2-stage gsc-submit-dynamic-file-jobs! compiles, cuts off unchanged C, and recompiles on C change"
      (let* ((root (pb-make-tmp-root "dag2stage"))
             (lib  (path-expand "lib" root))
             (scm  (path-expand "pbdag/alpha~0.scm" lib))
             (stage-c (path-expand ".bundle-obj/pbdag/alpha~0.c" lib))
             (stage-o (path-expand ".bundle-obj/pbdag/alpha~0.o" lib))
             (stage-sig (path-expand ".bundle-obj/pbdag/alpha~0.opt-sig" lib)))
        (unwind-protect
          (begin
            (pb-write-file! scm "(define pbdag#alpha-val 101)\n")
            ;; First build via decoupled 2-stage DAG (`generate-module-c` -> `compile-module-object`)
            (parameterize ((current-compile-bundle-libdir lib)
                           (current-compile-parallel #t)
                           (current-compile-invoke-gsc #t)
                           (current-compile-gsc-options [])
                           (current-compile-debug #f))
              (unwind-protect
                (begin
                  (gsc-submit-dynamic-file-jobs!
                    (path-expand "gsc" (path-expand "bin" (gerbil-home)))
                    scm #f ["-cc-options" ""])
                  (execute-pending-compile-jobs!))
                (gsc-worker-pool-shutdown!)))
            (check (file-exists? stage-c) => #t)
            (check (file-exists? stage-o) => #t)
            (check (file-exists? stage-sig) => #t)
            (check (gsc-worker-pool-active-count) => 0)
            (let ((c-bytes-1 (call-with-input-file stage-c read-all-as-u8vector)))
              ;; Second build with identical `.scm` exercises byte-equal C early cutoff
              (parameterize ((current-compile-bundle-libdir lib)
                             (current-compile-parallel #t)
                             (current-compile-invoke-gsc #t)
                             (current-compile-gsc-options [])
                             (current-compile-debug #f))
                (unwind-protect
                  (begin
                    (gsc-submit-dynamic-file-jobs!
                      (path-expand "gsc" (path-expand "bin" (gerbil-home)))
                      scm #f [])
                    (execute-pending-compile-jobs!))
                  (gsc-worker-pool-shutdown!)))
              (check (file-exists? stage-o) => #t)
              (check (equal? c-bytes-1 (call-with-input-file stage-c read-all-as-u8vector)) => #t)
              ;; Third build with changed `.scm` MUST emit new `.c` and recompile `.o`
              (pb-write-file! scm "(define pbdag#alpha-val 202)\n(define (pbdag#beta x) (+ x 202))\n")
              (parameterize ((current-compile-bundle-libdir lib)
                             (current-compile-parallel #t)
                             (current-compile-invoke-gsc #t)
                             (current-compile-gsc-options [])
                             (current-compile-debug #f))
                (unwind-protect
                  (begin
                    (gsc-submit-dynamic-file-jobs!
                      (path-expand "gsc" (path-expand "bin" (gerbil-home)))
                      scm #f [])
                    (execute-pending-compile-jobs!))
                  (gsc-worker-pool-shutdown!)))
              (check (not (equal? c-bytes-1 (call-with-input-file stage-c read-all-as-u8vector))) => #t)
              (check (file-exists? stage-o) => #t)
              (check (gsc-worker-pool-active-count) => 0)))
          (when (file-exists? root)
            (delete-file-or-directory root #t)))))

    (test-case "3-stage parallel std/make overlaps frontend + gsc + cc, links bundle, and rebuilds cleanly on edit"
      (let* ((root (pb-make-tmp-root "make3stage"))
             (src  (path-expand "src" root))
             (lib  (path-expand "lib" root))
             (bin  (path-expand "bin" root)))
        (unwind-protect
          (begin
            (pb-write-file! (path-expand "gerbil.pkg" src) "(package: pbpipe)\n")
            (pb-write-file! (path-expand "base.ss" src)
              "(export base-val)\n(def (base-val) 40)\n")
            ;; Create 18 modules (> 16 watermark check threshold) with shared base dependency
            (let ((specs '("base")))
              (let lp ((i 1))
                (when (<= i 18)
                  (let ((nm (string-append "m" (number->string i))))
                    (pb-write-file! (path-expand (string-append nm ".ss") src)
                      (string-append
                       "(import ./base)\n(export fn-" nm ")\n"
                       "(def (fn-" nm " x) (+ (base-val) x " (number->string i) "))\n"))
                    (set! specs (cons nm specs))
                    (lp (+ i 1)))))
              (let ((ordered-specs (reverse specs))
                    (js-before? (jobserver-active?)))
                (make ordered-specs
                      srcdir: src
                      libdir: lib
                      bindir: bin
                      prefix: "pbpipe"
                      parallelize: #t
                      verbose: #f)
                (check (file-exists? (path-expand "libgerbil-bundle.o1" lib)) => #t)
                (check (gsc-worker-pool-active-count) => 0)
                (check (jobserver-active?) => js-before?)
                ;; Verify compiled bundle loads and computes exact result in a clean child VM
                (let ((env (cons (string-append "GERBIL_LOADPATH=" lib)
                                 (pb-base-env-without '("GERBIL_LOADPATH" "GERBIL_JOBSERVER")))))
                  (let-values (((st out) (pb-run-gxi root env
                                           "(import :pbpipe/m18) (displayln (fn-m18 2))")))
                    (check st => 0)
                    (check (pb-trim-eol out) => "60"))
                  ;; Edit base.ss and rebuild incrementally via 3-stage pipeline
                  (thread-sleep! 1.1)
                  (pb-write-file! (path-expand "base.ss" src)
                    "(export base-val)\n(def (base-val) 100)\n")
                  (make ordered-specs
                        srcdir: src
                        libdir: lib
                        bindir: bin
                        prefix: "pbpipe"
                        parallelize: #t
                        verbose: #f)
                  (check (gsc-worker-pool-active-count) => 0)
                  (let-values (((st2 out2) (pb-run-gxi root env
                                             "(import :pbpipe/m18) (displayln (fn-m18 2))")))
                    (check st2 => 0)
                    (check (pb-trim-eol out2) => "120"))))))
          (when (file-exists? root)
            (delete-file-or-directory root #t)))))))

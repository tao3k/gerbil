;;; -*- Gerbil -*-
;;; Gate 3 semantic tests (unified_library_stage_cas.qnt):
;;;   1. Default-ON CAS at `<gerbil-path>/cas` (even for 1-module builds) with `--no-cas` opt-out.
;;;   2. Unified persistent library `.bundle-obj/*.{c,o}` CAS across clean rebuilds:
;;;        - Cold >= 4-module library + C-FFI + exe: build populates `<gerbil-path>/cas`
;;;        - `rm -rf lib bin` + warm CAS clean rebuild materializes writable `.bundle-obj`
;;;          (0644, never read-only hardlink), valid `stage-d` depfiles, causal mtimes,
;;;          and `stage-opt-sig`, producing working `libgerbil-bundle.o1` + `exe:` binary.
;;;        - Immediate follow-up NO-OP build compiles 0 modules (causal mtime soundness).
;;;   3. inv_FfiHeaderSoundnessAndNoRaceCommit:
;;;        Editing an `#include`d C header invalidates the C-FFI library stage CAS entry
;;;        and recompiles cleanly to reflect the updated header value.
;;;   4. inv_DynStageNamespaceAndOptIsolation:
;;;        Changing `-cc-options` (`-DLIBCAS_FLAG=...`) invalidates the library stage CAS entry
;;;        even when `.ss` / `~0.scm` is byte-identical.
;;;   5. inv_WritableClonedStageNeverHardlinksCasBlob:
;;;        Subsequent in-place incremental edit overwrites CAS-materialized `.bundle-obj/*.{c,o}`
;;;        cleanly without EACCES and without mutating immutable CAS blobs.

(import :std/test
        :std/make
        :std/make/cas
        :gerbil/compiler/driver)

(export unified-library-stage-cas-test)

(def (libcas-write-file path content)
  (create-directory* (path-directory path))
  (call-with-output-file path (lambda (p) (display content p))))

(def (libcas-rm-rf dir)
  (when (file-exists? dir)
    (let ((p (open-process [path: "rm" arguments: ["-rf" dir]
                            stdin-redirection: #f stdout-redirection: #f stderr-redirection: #f])))
      (process-status p)
      (close-port p))))

(def (libcas-env-with-gp gp (cores 4))
  (let ((base (filter (lambda (s)
                        (and (not (string-prefix? "GERBIL_PATH=" s))
                             (not (string-prefix? "GERBIL_BUILD_CORES=" s))
                             (not (string-prefix? "GERBIL_LOADPATH=" s))))
                      (map (lambda (e) (string-append (car e) "=" (cdr e)))
                           (get-environment-variables)))))
    (append (list (string-append "GERBIL_PATH=" gp)
                  (string-append "GERBIL_BUILD_CORES=" (number->string cores)))
            base)))

(def (libcas-run-cmd prog args env dir)
  (let* ((p (open-process [path: prog
                           arguments: args
                           directory: dir
                           environment: env
                           stdin-redirection: #f
                           stdout-redirection: #t
                           stderr-redirection: #t]))
         (out (read-line p #f))
         (st (process-status p)))
    (close-port p)
    (values st (if (eof-object? out) "" out))))

(def (libcas-trim-eol s)
  (let lp ((n (string-length s)))
    (if (and (fx> n 0)
             (let ((c (string-ref s (fx- n 1))))
               (or (eqv? c #\newline) (eqv? c #\return))))
      (lp (fx- n 1))
      (substring s 0 n))))

(def (libcas-count-files dir)
  (if (not (file-exists? dir))
    0
    (let loop ((paths (list dir)) (acc 0))
      (if (null? paths)
        acc
        (let ((cur (car paths)))
          (if (eq? (file-info-type (file-info cur #f)) 'directory)
            (loop (append (map (lambda (f) (path-expand f cur)) (directory-files cur))
                          (cdr paths))
                  acc)
            (loop (cdr paths) (fx1+ acc))))))))

(def unified-library-stage-cas-test
  (test-suite "unified persistent library stage CAS"

    (test-case "tiny 1-module lib-only build populates <gerbil-path>/cas by default and respects --no-cas"
      (let* ((tmp (string-append "/tmp/gerbil-libcas-tiny-" (number->string (##os-getpid))))
             (src (path-expand "src" tmp))
             (gp  (path-expand "gp" tmp))
             (gp-nocas (path-expand "gp-nocas" tmp)))
        (libcas-rm-rf tmp)
        (unwind-protect
          (begin
            (create-directory* src)
            (create-directory* gp)
            (create-directory* gp-nocas)
            (libcas-write-file (path-expand "gerbil.pkg" src) "(package: libcastiny)\n")
            (libcas-write-file (path-expand "only.ss" src) "(export v) (def v 7)\n")
            (libcas-write-file (path-expand "build.ss" src)
              "(import :std/build-script)\n(defbuild-script '(\"only\"))\n")
            (let-values (((st out) (libcas-run-cmd (path-expand "~~bin/gxi")
                                                [(path-expand "build.ss" src)]
                                                (libcas-env-with-gp gp 4)
                                                src)))
              (check st => 0)
              (check (file-exists? (path-expand "cas" gp)) => #t)
              (check (file-exists? (path-expand "cache/cas" gp)) => #f))
            (let-values (((st2 out2) (libcas-run-cmd (path-expand "~~bin/gxi")
                                                  [(path-expand "build.ss" src) "--no-cas"]
                                                  (libcas-env-with-gp gp-nocas 4)
                                                  src)))
              (check st2 => 0)
              (check (file-exists? (path-expand "cas" gp-nocas)) => #f)))
          (libcas-rm-rf tmp))))

    (test-case "clean rebuild CAS hit, depfile/writable soundness, FFI header & -cc-options invalidation, and in-place overwrite"
      (let* ((tmp (string-append "/tmp/gerbil-libcas-full-" (number->string (##os-getpid))))
             (src (path-expand "src" tmp))
             (inc (path-expand "inc" tmp))
             (gp  (path-expand "gp" tmp))
             (env (libcas-env-with-gp gp 4))
             (hdr (path-expand "libcas_val.h" inc))
             (bin (path-expand "bin/libcas-app" gp))
             (stage-dir (path-expand "lib/.bundle-obj/libcaspkg" gp)))
        (libcas-rm-rf tmp)
        (unwind-protect
          (begin
            (create-directory* src)
            (create-directory* inc)
            (create-directory* gp)
            (libcas-write-file (path-expand "gerbil.pkg" src) "(package: libcaspkg)\n")
            (libcas-write-file hdr "#define LIBCAS_HDR_VAL 42\n")
            (libcas-write-file (path-expand "m0.ss" src) "(export f0) (def (f0 x) (+ x 10))\n")
            (libcas-write-file (path-expand "m1.ss" src) "(import ./m0) (export f1) (def (f1 x) (+ (f0 x) 20))\n")
            (libcas-write-file (path-expand "m2.ss" src) "(import ./m1) (export f2) (def (f2 x) (+ (f1 x) 30))\n")
            (libcas-write-file (path-expand "ffi.ss" src)
              (string-append
               "(export get-hdr-val get-flag-val)\n"
               "(extern c-hdr-val c-flag-val)\n"
               "(begin-foreign\n"
               "  (namespace (\"libcaspkg/ffi#\" c-hdr-val c-flag-val))\n"
               "  (c-declare \"#include \\\"libcas_val.h\\\"\")\n"
               "  (c-declare \"#ifndef LIBCAS_FLAG\\n#define LIBCAS_FLAG 7\\n#endif\")\n"
               "  (define c-hdr-val (c-lambda () int \"___return(LIBCAS_HDR_VAL);\"))\n"
               "  (define c-flag-val (c-lambda () int \"___return(LIBCAS_FLAG);\")))\n"
               "(def (get-hdr-val) (c-hdr-val))\n"
               "(def (get-flag-val) (c-flag-val))\n"))
            (libcas-write-file (path-expand "main.ss" src)
              (string-append
               "(import ./m2 ./ffi)\n"
               "(export main)\n"
               "(def (main . _)\n"
               "  (displayln (list (f2 40) (get-hdr-val) (get-flag-val))))\n"))
            (libcas-write-file (path-expand "build.ss" src)
              (string-append
               "(import :std/build-script)\n"
               "(defbuild-script\n"
               "  `(\"m0\" \"m1\" \"m2\"\n"
               "    (gxc: \"ffi\" \"-cc-options\" \"-I" inc " -DLIBCAS_FLAG=7\")\n"
               "    (exe: \"main\" bin: \"libcas-app\" \"-cc-options\" \"-I" inc " -DLIBCAS_FLAG=7\")))\n"))

            ;; 1. Cold build populates <gp>/cas (manifests + blobs) and produces working bundle + exe
            (let-values (((st1 out1) (libcas-run-cmd (path-expand "~~bin/gxi")
                                                  [(path-expand "build.ss" src)] env src)))
              (check st1 => 0)
              (check (file-exists? (path-expand "cas" gp)) => #t)
              (check (> (libcas-count-files (path-expand "cas/manifests" gp)) 4) => #t)
              (let-values (((bst1 bout1) (libcas-run-cmd bin [] env src)))
                (check bst1 => 0)
                (check (libcas-trim-eol bout1) => "(100 42 7)")))

            ;; Snapshot CAS manifest count after cold build
            (let ((cold-manifests (libcas-count-files (path-expand "cas/manifests" gp))))
              ;; 2. Clean `lib` and `bin`, keep `cas` -> warm CAS clean rebuild!
              (libcas-rm-rf (path-expand "lib" gp))
              (libcas-rm-rf (path-expand "bin" gp))
              (let-values (((st2 out2) (libcas-run-cmd (path-expand "~~bin/gxi")
                                                    [(path-expand "build.ss" src)] env src)))
                (check st2 => 0)
                ;; Zero new manifests published -> 100% CAS hit across all library + exe stages!
                (check (libcas-count-files (path-expand "cas/manifests" gp)) => cold-manifests)
                ;; Verify bundle + exe both exist and execute cleanly
                (check (file-exists? (path-expand "lib/libgerbil-bundle.o1" gp)) => #t)
                (let-values (((bst2 bout2) (libcas-run-cmd bin [] env src)))
                  (check bst2 => 0)
                  (check (libcas-trim-eol bout2) => "(100 42 7)"))
                ;; Verify depfile freshness & writable stage files for BOTH pure & FFI modules
                (for-each
                  (lambda (stem)
                    (let ((sc (path-expand (string-append stem "~0.c") stage-dir))
                          (so (path-expand (string-append stem "~0.o") stage-dir))
                          (sd (path-expand (string-append stem "~0.d") stage-dir))
                          (sg (path-expand (string-append stem "~0.opt-sig") stage-dir)))
                      (check (file-exists? sc) => #t)
                      (check (file-exists? so) => #t)
                      (check (file-exists? sd) => #t)
                      (check (file-exists? sg) => #t)
                      (let ((hs (parse-cc-depfile sd sc)))
                        (check (pair? hs) => #t)
                        (check (not (ormap (lambda (h) (file-newer? h so)) hs)) => #t))
                      ;; Writable check (0644, never read-only hardlink!)
                      (let ((mode (file-info-mode (file-info so #t))))
                        (check (not (fxzero? (fxand mode #o200))) => #t))))
                  '("m0" "m1" "m2" "ffi"))))

            ;; 3. Immediate follow-up NO-OP build right after CAS-hit clean rebuild compiles 0 modules
            (let-values (((st-noop out-noop) (libcas-run-cmd (path-expand "~~bin/gxi")
                                                          [(path-expand "build.ss" src)] env src)))
              (check st-noop => 0)
              (check (string-contains out-noop "... compile") => #f))

            ;; 4. In-place incremental edit on a CAS-materialized module overwrites writable `.bundle-obj` cleanly (zero EACCES!)
            (thread-sleep! 1.1)
            (libcas-write-file (path-expand "m0.ss" src) "(export f0) (def (f0 x) (+ x 11))\n")
            (let-values (((st3 out3) (libcas-run-cmd (path-expand "~~bin/gxi")
                                                  [(path-expand "build.ss" src)] env src)))
              (check st3 => 0)
              (let-values (((bst3 bout3) (libcas-run-cmd bin [] env src)))
                (check bst3 => 0)
                (check (libcas-trim-eol bout3) => "(101 42 7)")))

            ;; 5. C-FFI header edit invalidates CAS even across `rm -rf lib bin`
            (thread-sleep! 1.1)
            (libcas-write-file hdr "#define LIBCAS_HDR_VAL 99\n")
            (libcas-rm-rf (path-expand "lib" gp))
            (libcas-rm-rf (path-expand "bin" gp))
            (let-values (((st4 out4) (libcas-run-cmd (path-expand "~~bin/gxi")
                                                  [(path-expand "build.ss" src)] env src)))
              (check st4 => 0)
              (let-values (((bst4 bout4) (libcas-run-cmd bin [] env src)))
                (check bst4 => 0)
                (check (libcas-trim-eol bout4) => "(101 99 7)")))

            ;; 6. `-cc-options` change invalidates CAS even with identical `.ss` / header across `rm -rf lib bin`
            (libcas-write-file (path-expand "build.ss" src)
              (string-append
               "(import :std/build-script)\n"
               "(defbuild-script\n"
               "  `(\"m0\" \"m1\" \"m2\"\n"
               "    (gxc: \"ffi\" \"-cc-options\" \"-I" inc " -DLIBCAS_FLAG=88\")\n"
               "    (exe: \"main\" bin: \"libcas-app\" \"-cc-options\" \"-I" inc " -DLIBCAS_FLAG=88\")))\n"))
            (libcas-rm-rf (path-expand "lib" gp))
            (libcas-rm-rf (path-expand "bin" gp))
            (let-values (((st5 out5) (libcas-run-cmd (path-expand "~~bin/gxi")
                                                  [(path-expand "build.ss" src)] env src)))
              (check st5 => 0)
              (let-values (((bst5 bout5) (libcas-run-cmd bin [] env src)))
                (check bst5 => 0)
                (check (libcas-trim-eol bout5) => "(101 99 88)"))))
          (libcas-rm-rf tmp))))))

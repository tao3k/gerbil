;;; -*- Gerbil -*-
;;; Semantic Gate 3 test for (bundle-to-exe object sharing):
;;; Unified package bundle-stage `.c`/`.o` sharing & live-DAG `exe:` linking:
;;;   1. Single-command cold `libs + 2 exes` build chains `prepare-link` onto in-flight
;;;      `c-job`s and `link-executable` onto in-flight `obj-job`s, emits `opt-sig-v2` + `.d`
;;;      depfiles, preloads `gerbil-pkg:...` refs, and preserves shared `.bundle-obj/` files.
;;;   2. Separate `exe:`-only relink reuses on-disk `.bundle-obj/*.{c,o}` without recompiling
;;;      libraries and skips redundant `libgerbil-bundle.o1` relinking (`rebuilt-bundle-any?`).
;;;   3. Unlisted C-FFI `.h` header edits invalidate `.d` depfile freshness fail-closed.
;;;   4. Flag/debug mismatches (`debug: 'src` vs `#f`) fall back safely without stale reuse.
;;;   5. Canonical `parse-cc-depfile` is shared between `:gerbil/compiler` and `:std/make/cas`.
(import :std/test
        :std/make
        :std/make/cas
        :std/misc/ports
        :std/misc/process
        :gerbil/compiler
        (only-in :gerbil/compiler/base available-build-cores))
(export bundle-exe-sharing-test)

(def (write-text! path content)
  (create-directory* (path-directory path))
  (call-with-output-file path (lambda (p) (display content p))))

(def (file-mtime-sec path)
  (time->seconds (file-info-last-modification-time (file-info path))))

(def (trim-eol s)
  (let lp ((n (string-length s)))
    (if (and (fx> n 0)
             (let ((c (string-ref s (fx1- n))))
               (or (eqv? c #\newline) (eqv? c #\return))))
      (lp (fx1- n))
      (substring s 0 n))))

(def (run-bin bin)
  (let* ((p (open-process [path: bin arguments: [] stdout-redirection: #t stderr-redirection: #f]))
         (out (unwind-protect (read-line p #f) (close-port p)))
         (st (process-status p)))
    (unless (zero? st)
      (error "binary exited nonzero" bin st))
    (trim-eol (if (string? out) out ""))))

(def (string-contains? hay needle)
  (let ((hlen (string-length hay))
        (nlen (string-length needle)))
    (let lp ((i 0))
      (and (fx<= (fx+ i nlen) hlen)
           (or (string=? (substring hay i (fx+ i nlen)) needle)
               (lp (fx1+ i)))))))

(def bundle-exe-sharing-test
  (test-suite "unified bundle-stage and exe object sharing"

    (test-case "parse-cc-depfile canonical delegation matches cas-parse-cc-depfile"
      (let* ((tmp (create-temporary-directory [path: "/tmp/gerbil-bshare-dep" permissions: #o700])))
        (unwind-protect
          (let* ((c-file (path-expand "mod.c" tmp))
                 (h1 (path-expand "a.h" tmp))
                 (h2 (path-expand "b.h" tmp))
                 (depf (path-expand "mod.d" tmp)))
            (write-text! c-file "int x = 1;\n")
            (write-text! h1 "#define A 1\n")
            (write-text! h2 "#define B 2\n")
            (write-text! depf (string-append "mod.o: " c-file " \\\n " h2 " " h1 "\n"))
            (let ((raw (parse-cc-depfile depf c-file))
                  (sorted (cas-parse-cc-depfile depf c-file)))
              (check (pair? raw) => #t)
              (check (length raw) => 2)
              (check sorted => (list-sort string<? raw)))
            ;; Missing header fails closed
            (delete-file h1)
            (check (parse-cc-depfile depf c-file) => #f)
            (check (cas-parse-cc-depfile depf c-file) => #f))
          (when (file-exists? tmp)
            (delete-file-or-directory tmp #t)))))

    (test-case "live-DAG single-build sharing, on-disk reuse, header invalidation, and flag fallback"
      (let* ((tmp (create-temporary-directory [path: "/tmp/gerbil-bshare-exe" permissions: #o700]))
             (src (path-expand "src" tmp))
             (inc (path-expand "inc" tmp))
             (lib (path-expand "lib" tmp))
             (bin (path-expand "bin" tmp))
             (cores (max 1 (available-build-cores)))
             (cc-opt (string-append "-I" inc)))
        (unwind-protect
          (begin
            (create-directory* src)
            (create-directory* inc)
            (create-directory* lib)
            (create-directory* bin)
            (write-text! (path-expand "gerbil.pkg" src) "(package: sharepkg)\n")
            (write-text! (path-expand "local_mul.h" inc)
                         "static int local_mul(int x) { return x * 7; }\n")
            (write-text! (path-expand "base.ss" src)
                         "(export base-val)\n(def (base-val x) (+ x 10))\n")
            (write-text! (path-expand "ffi.ss" src)
                         "(import \"./base\")\n(export ffi-calc)\n(extern c-local-mul)\n(begin-foreign\n  (namespace (\"sharepkg/ffi#\" c-local-mul))\n  (c-declare \"#include \\\"local_mul.h\\\"\")\n  (define c-local-mul (c-lambda (int) int \"local_mul\")))\n(def (ffi-calc x) (c-local-mul (base-val x)))\n")
            (write-text! (path-expand "app1.ss" src)
                         "(import \"./ffi\")\n(export main)\n(def (main . _) (displayln \"APP1=\" (ffi-calc 3)))\n")
            (write-text! (path-expand "app2.ss" src)
                         "(import \"./base\" \"./ffi\")\n(export main)\n(def (main . _) (displayln \"APP2=\" (base-val 5) \":\" (ffi-calc 2)))\n")

            (let* ((spec `((gxc: "base" "-cc-options" ,cc-opt)
                           (gxc: "ffi"  "-cc-options" ,cc-opt)
                           (exe: "app1" bin: "app1" "-cc-options" ,cc-opt)
                           (exe: "app2" bin: "app2" "-cc-options" ,cc-opt)))
                   (old-lp (load-path)))
              (unwind-protect
                (begin
                  (add-load-path! lib)
                  ;; 1. Cold single-command build (2 libs + 2 concurrent exes)
                  (make spec srcdir: src libdir: lib bindir: bin optimize: #t parallelize: cores)

                  (let* ((app1-bin (path-expand "app1" bin))
                         (app2-bin (path-expand "app2" bin))
                         (app1-stub (path-expand "app1__exe.scm" bin))
                         (bundle (path-expand "libgerbil-bundle.o1" lib))
                         (base-o (path-expand ".bundle-obj/sharepkg/base~0.o" lib))
                         (ffi-o  (path-expand ".bundle-obj/sharepkg/ffi~0.o" lib))
                         (ffi-d  (path-expand ".bundle-obj/sharepkg/ffi~0.d" lib))
                         (ffi-sig (path-expand ".bundle-obj/sharepkg/ffi~0.opt-sig" lib)))
                    ;; Shared bundle stage files intact & valid opt-sig-v2 + depfile
                    (check (file-exists? bundle) => #t)
                    (check (file-exists? base-o) => #t)
                    (check (file-exists? ffi-o) => #t)
                    (check (file-exists? ffi-d) => #t)
                    (check (file-exists? ffi-sig) => #t)
                    (let ((sig-val (call-with-input-file ffi-sig read)))
                      (check (and (pair? sig-val) (eq? (car sig-val) 'opt-sig-v2)) => #t))
                    ;; Both executables ran and used shared gerbil-pkg bundle-stage refs
                    (check (run-bin app1-bin) => "APP1=91")
                    (check (run-bin app2-bin) => "APP2=15:84")
                    (when (file-exists? (path-expand "lib/libgerbil_.c" (gerbil-home)))
                      (let ((stub-txt (call-with-input-file app1-stub read-all-as-string)))
                        (check (string-contains? stub-txt "gerbil-pkg:") => #t)))

                    ;; 2. Separate exe-only relink: reuses on-disk .bundle-obj without
                    ;;    recompiling libs AND skips redundant libgerbil-bundle.o1 relink!
                    (let ((bundle-mt (file-mtime-sec bundle))
                          (base-o-mt (file-mtime-sec base-o))
                          (ffi-o-mt  (file-mtime-sec ffi-o)))
                      (thread-sleep! 1.1)
                      (delete-file app1-bin)
                      (make `((exe: "app1" bin: "app1" "-cc-options" ,cc-opt))
                            srcdir: src libdir: lib bindir: bin optimize: #t parallelize: cores)
                      (check (run-bin app1-bin) => "APP1=91")
                      (check (= (file-mtime-sec base-o) base-o-mt) => #t)
                      (check (= (file-mtime-sec ffi-o) ffi-o-mt) => #t)
                      (check (= (file-mtime-sec bundle) bundle-mt) => #t))

                    ;; 3. Flag/debug mismatch (debug: 'src vs #f) falls back cleanly
                    ;;    without reusing mismatched .bundle-obj or deleting it.
                    (let ((app1-dbg-bin (path-expand "app1-dbg" bin))
                          (app1-dbg-stub (path-expand "app1-dbg__exe.scm" bin)))
                      (make `((exe: "app1" bin: "app1-dbg" "-cc-options" ,cc-opt))
                            srcdir: src libdir: lib bindir: bin optimize: #t debug: 'src parallelize: cores)
                      (check (run-bin app1-dbg-bin) => "APP1=91")
                      (let ((dbg-stub (call-with-input-file app1-dbg-stub read-all-as-string)))
                        (check (string-contains? dbg-stub "gerbil-pkg:") => #f))
                      (check (file-exists? ffi-o) => #t))

                    ;; 4. Unlisted C FFI header edit invalidates .d depfile fail-closed
                    (thread-sleep! 1.1)
                    (write-text! (path-expand "local_mul.h" inc)
                                 "static int local_mul(int x) { return x * 11; }\n")
                    (delete-file app1-bin)
                    (make `((exe: "app1" bin: "app1" "-cc-options" ,cc-opt))
                          srcdir: src libdir: lib bindir: bin optimize: #t parallelize: cores)
                    (check (run-bin app1-bin) => "APP1=143")))
                (set-load-path! old-lp))))
          (when (file-exists? tmp)
            (delete-file-or-directory tmp #t)))))))

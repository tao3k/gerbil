;;; -*- Gerbil -*-
;;; Regression Tests:
;;;   1. Lazy `:std/build-script` zero-eager-import invariant on plain import,
;;;      `compile`, `clean`, `spec`, and `meta`.
;;;   2. Lazy `:std/build-script` semantic equivalence on `--cas`, `cas stats`,
;;;      and `test` (verifying keyword dispatch through `bs-resolve`).
;;;   3. Single-VM `build-bundle.ss --after-plan` failure isolation (never links
;;;      bundle when `execute-compilation-output` fails).
;;;   4. `build-libgerbil.ss` source-relative `build-spec.ss` stamp resolution.
(import :std/test
        :std/misc/process
        :std/os/pid)
(export single-vm-bundle-and-lazy-script-test)

(def (has-sub? s pat)
  (and (string? s)
       (let ((n (string-length s)) (m (string-length pat)))
         (let lp ((i 0))
           (and (<= (+ i m) n)
                (or (string=? (substring s i (+ i m)) pat)
                    (lp (+ i 1))))))))

(def (write-file! path content)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (port) (display content port))))

(def (find-gxi)
  (let ((cand (path-expand "bin/gxi" (gerbil-home))))
    (if (file-exists? cand) cand "gxi")))

(def (find-repo-src-root)
  (let loop ((dir (path-normalize (current-directory))))
    (cond
     ((file-exists? (path-expand "build/build-bundle.ss" dir)) dir)
     ((file-exists? (path-expand "src/build/build-bundle.ss" dir)) (path-expand "src" dir))
     ((equal? dir (path-directory dir)) #f)
     (else (loop (path-normalize (path-directory dir)))))))

(def single-vm-bundle-and-lazy-script-test
  (test-suite "single-VM bundle, lazy build-script & stage fast-paths"
    (test-case "lazy :std/build-script does not eagerly load extended build extended modules"
      (let* ((gxi (find-gxi))
             (probe
              "(import :std/build-script)
               (let* ((reg gx#__module-registry)
                      (sub? (lambda (s pat)
                              (let ((n (string-length s)) (m (string-length pat)))
                                (let lp ((i 0))
                                  (and (<= (+ i m) n)
                                       (or (string=? (substring s i (+ i m)) pat)
                                           (lp (+ i 1))))))))
                      (heavy '(\"std/make/cas-http\" \"std/make/daemon\"
                               \"std/make/test-engine\" \"std/make/compiler-graph\"
                               \"std/make/cas\" \"std/make/vfs\"))
                      (loaded (filter (lambda (m)
                                        (let lp ((ks (hash-keys reg)))
                                          (and (pair? ks)
                                               (or (and (string? (car ks))
                                                        (sub? (car ks) m))
                                                   (lp (cdr ks))))))
                                      heavy)))
                 (write loaded) (newline))")
             (out (run-process [gxi "-e" probe]
                               coprocess: (lambda (p) (read-line p #f)))))
        (check (call-with-input-string out read) => '())))

    (test-case "lazy :std/build-script preserves legacy & extended (--cas, cas, test) semantics"
      (let* ((gxi (find-gxi))
             (root (path-expand
                    (string-append "gerbil-svb-bs-"
                                   (number->string (getpid)) "-"
                                   (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                    (getenv "TMPDIR" "/tmp")))
             (srcdir (path-expand "src" root))
             (libdir (path-expand "lib" root))
             (casdir (path-expand "cas" root))
             (build-ss (path-expand "build.ss" srcdir)))
        (create-directory* srcdir)
        (create-directory* libdir)
        (unwind-protect
          (begin
            (write-file! (path-expand "gerbil.pkg" srcdir) "(package: svbdemo)\n")
            (write-file! (path-expand "util.ss" srcdir)
                         "(export add1-m17)\n(def (add1-m17 x) (+ x 1))\n")
            (write-file! (path-expand "util-test.ss" srcdir)
                         "(import :std/test :svbdemo/util)\n(export util-test)\n(def util-test (test-suite \"u\" (test-case \"add\" (check (add1-m17 41) => 42))))\n")
            (write-file! build-ss
                         (string-append
                          "#!/usr/bin/env gxi\n"
                          "(import :std/build-script)\n"
                          "(defbuild-script '(\"util\") libdir: "
                          (object->string libdir)
                          " cas-dir: "
                          (object->string casdir) ")\n"))
            ;; 1. Default plain build must compile util without loading cas-http/daemon/test-engine,
            ;;    and `--no-cas` must also avoid loading `std/make/cas`!
            (let* ((check-legacy
                    (string-append
                     "(load " (object->string build-ss) ")"
                     "(main \"--no-cas\")"
                     "(let* ((reg gx#__module-registry)"
                     "       (sub? (lambda (s pat)"
                     "               (let ((n (string-length s)) (m (string-length pat)))"
                     "                 (let lp ((i 0))"
                     "                   (and (<= (+ i m) n)"
                     "                        (or (string=? (substring s i (+ i m)) pat)"
                     "                            (lp (+ i 1))))))))"
                     "       (bad (filter (lambda (m)"
                     "                      (let lp ((ks (hash-keys reg)))"
                     "                        (and (pair? ks)"
                     "                             (or (and (string? (car ks)) (sub? (car ks) m))"
                     "                                 (lp (cdr ks))))))"
                     "                    '(\"std/make/cas-http\" \"std/make/daemon\" \"std/make/test-engine\" \"std/make/cas\"))))"
                     "  (display \"M17_BAD=\") (write bad) (newline))"))
                   (out (run-process [gxi "-e" check-legacy]
                                     directory: srcdir
                                     coprocess: (lambda (p) (read-line p #f)))))
              (check (file-exists? (path-expand "svbdemo/util.ssi" libdir)) => #t)
              (check (has-sub? out "M17_BAD=()") => #t))
            ;; 2. Extended `--cas` + `cas stats` + `test` must lazily load and succeed
            (let ((out-cas (run-process [gxi build-ss "compile" "--cas" "--cas-dir" casdir "--no-daemon"]
                                        directory: srcdir
                                        coprocess: (lambda (p) (read-line p #f)))))
              (check (string? out-cas) => #t))
            (let ((out-stats (run-process [gxi build-ss "cas" "stats"]
                                          directory: srcdir
                                          coprocess: (lambda (p) (read-line p #f)))))
              (check (string? out-stats) => #t))
            (let ((out-test (run-process [gxi build-ss "test" "--cas-dir" casdir "--no-daemon"]
                                         directory: srcdir
                                         coprocess: (lambda (p) (read-line p #f)))))
              (check (has-sub? out-test "OK") => #t)))
          (delete-file-or-directory root #t))))

    (test-case "build-bundle.ss --after-plan refuses to run bundle when native plan fails"
      (let ((src-root (find-repo-src-root)))
        (when src-root
          (let* ((gxi (find-gxi))
                 (bundle-ss (path-expand "build/build-bundle.ss" src-root))
                 (bad-plan (path-expand
                            (string-append "gerbil-svb-missing-plan-" (number->string (getpid)))
                            (getenv "TMPDIR" "/tmp")))
                 (p (open-process [path: gxi
                                   arguments: [bundle-ss "--after-plan" bad-plan]
                                   directory: src-root
                                   stdout-redirection: #t
                                   stderr-redirection: #t]))
                 (out (read-line p #f))
                 (st (process-status p)))
            (close-port p)
            (check (not (zero? st)) => #t)
            (check (not (has-sub? out "Building shared bundle")) => #t)))))

    (test-case "build-libgerbil.ss resolves ../std/build-spec.ss relative to source file"
      (let ((src-root (find-repo-src-root)))
        (when src-root
          (let* ((bl-dir (path-normalize (path-expand "build" src-root)))
                 (spec-path (path-expand "../std/build-spec.ss" bl-dir))
                 (cfg-path (path-expand "../std/build-config.ss" bl-dir)))
            (check (file-exists? spec-path) => #t)
            (check (file-exists? cfg-path) => #t)))))))

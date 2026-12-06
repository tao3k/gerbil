;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Gate 3 semantic & adversarial verification suite for Two-Tier Incremental
;;; Overlay Package Bundle (`libgerbil-bundle-delta.o1` over `libgerbil-bundle.o1`):
;;;   - Verifies O(K) incremental delta linking leaves base `libgerbil-bundle.o1`
;;;     completely untouched (same device/inode/size/mtime).
;;;   - Verifies fresh VM loading observes fresh delta modules shadowing base
;;;     while untouched modules load from the base bundle.
;;;   - Verifies cumulative multi-edit delta overlay (`m11` then `m10`), fail-closed
;;;     rejection of corrupt/truncated delta, fail-closed rejection of stale delta
;;;     next to a newer base bundle, and automatic compaction above the delta ratio.

(import :std/test
        :std/make
        :std/string/path)
(export two-tier-overlay-bundle-test)

(def (ttob-write! path content)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p))))

(def (ttob-run-gxi expr loadpath)
  (let* ((gxi (path-expand "gxi" (path-expand "bin" (gerbil-home))))
         (env (cons (string-append "GERBIL_LOADPATH=" loadpath)
                    (filter-map
                     (lambda (e)
                       (cond
                        ((pair? e)
                         (and (not (equal? (car e) "GERBIL_LOADPATH"))
                              (string-append (car e) "=" (cdr e))))
                        ((string? e)
                         (and (not (string-prefix? "GERBIL_LOADPATH=" e)) e))
                        (else #f)))
                     (get-environment-variables))))
         (proc (open-process [path: gxi
                              arguments: ["-e" expr]
                              environment: env
                              stdout-redirection: #t
                              stderr-redirection: #t]))
         (out (read-line proc #f))
         (st (process-status proc)))
    (close-port proc)
    (values st (if (eof-object? out) "" out))))

(def (ttob-file-sig path)
  (let ((fi (file-info path #t)))
    (vector (file-info-device fi)
            (file-info-inode fi)
            (file-info-size fi)
            (time->seconds (file-info-last-modification-time fi)))))

(def two-tier-overlay-bundle-test
  (test-suite "Two-Tier Incremental Overlay Package Bundle"
    (test-case "Incremental delta overlay, multi-edit accumulation, corrupt/stale fail-closed, and auto-compaction"
      (let* ((root (path-expand
                    (string-append "gerbil-ttob-" (number->string (##os-getpid)) "-"
                                   (number->string (inexact->exact (truncate (* (time->seconds (current-time)) 1000.0)))))
                    "/tmp"))
             (src (path-expand "src" root))
             (lib (path-expand "lib" root))
             (bin (path-expand "bin" root))
             (base-o1 (path-expand "libgerbil-bundle.o1" lib))
             (delta-o1 (path-expand "libgerbil-bundle-delta.o1" lib))
             (base-meta (path-expand ".bundle-obj/.bundle-base.sexp" lib))
             (mods (map (lambda (i) (string-append "mod" (number->string i))) (iota 12))))
        (unwind-protect
          (begin
            (create-directory* src)
            (create-directory* lib)
            (create-directory* bin)
            (ttob-write! (path-expand "gerbil.pkg" src) "(package: ttobpkg)\n")
            (for-each
              (lambda (i)
                (let ((m (string-append "mod" (number->string i))))
                  (ttob-write!
                   (path-expand (string-append m ".ss") src)
                   (string-append
                    (if (> i 0) (string-append "(import ./mod" (number->string (- i 1)) ")\n") "")
                    "(export val-" (number->string i) ")\n"
                    "(def (val-" (number->string i) ") " (number->string (+ 100 i)) ")\n"))))
              (iota 12))

            ;; 1. Cold full build -> creates libgerbil-bundle.o1 + .bundle-base.sexp, NO delta
            (make mods srcdir: src libdir: lib bindir: bin prefix: "ttobpkg"
                  optimize: #f parallelize: 4 verbose: #f)
            (check (file-exists? base-o1) => #t)
            (check (file-exists? base-meta) => #t)
            (check (file-exists? delta-o1) => #f)
            (check (bundle-delta-link-count) => 0)

            (let ((base-sig0 (ttob-file-sig base-o1)))
              ;; Wait past 1s coarse racy window so untouched base modules are settled
              (thread-sleep! 1.15)

              ;; 2. Edit 1 leaf module (mod11) -> triggers incremental delta link, base untouched!
              (ttob-write! (path-expand "mod11.ss" src)
                           "(import ./mod10)\n(export val-11)\n(def (val-11) (+ (val-10) 900))\n")
              (make mods srcdir: src libdir: lib bindir: bin prefix: "ttobpkg"
                    optimize: #f parallelize: 4 verbose: #f)
              (check (file-exists? delta-o1) => #t)
              (check (bundle-delta-link-count) => 1)
              (check (ttob-file-sig base-o1) => base-sig0)

              ;; Fresh VM sees updated mod11 (110 + 900 = 1010) and untouched base mod0 (100)
              (let-values (((st out) (ttob-run-gxi
                                      "(import :ttobpkg/mod0 :ttobpkg/mod11) (display (list (val-0) (val-11)))"
                                      lib)))
                (check st => 0)
                (check out => "(100 1010)"))

              ;; 3. Second edit (mod10) -> cumulative 2-module delta, base STILL untouched!
              (thread-sleep! 1.15)
              (ttob-write! (path-expand "mod10.ss" src)
                           "(import ./mod9)\n(export val-10)\n(def (val-10) 250)\n")
              (make mods srcdir: src libdir: lib bindir: bin prefix: "ttobpkg"
                    optimize: #f parallelize: 4 verbose: #f)
              (check (file-exists? delta-o1) => #t)
              (check (bundle-delta-link-count) => 1)
              (check (ttob-file-sig base-o1) => base-sig0)
              (let-values (((st out) (ttob-run-gxi
                                      "(import :ttobpkg/mod0 :ttobpkg/mod10 :ttobpkg/mod11) (display (list (val-0) (val-10) (val-11)))"
                                      lib)))
                (check st => 0)
                (check out => "(100 250 1150)"))

              ;; 4. Adversarial: corrupt/truncated delta fails closed cleanly to base bundle!
              (let ((saved-delta (path-expand "saved-delta.o1" root)))
                (copy-file delta-o1 saved-delta)
                (delete-file delta-o1)
                (ttob-write! delta-o1 "NOT-A-VALID-ELF-OR-MACHO-BUNDLE")
                (let-values (((st out) (ttob-run-gxi
                                        "(import :ttobpkg/mod0) (display (val-0))"
                                        lib)))
                  (check st => 0)
                  (check out => "100"))

                ;; 5. Adversarial: stale delta next to newer base bundle is rejected fail-closed!
                ;; Force full compaction so base now contains val-10=250, val-11=1150, then
                ;; edit mod11=5000 with force: #t and drop the OLD saved-delta beside the newer base!
                (delete-file delta-o1)
                (thread-sleep! 1.15)
                (ttob-write! (path-expand "mod11.ss" src)
                             "(import ./mod10)\n(export val-11)\n(def (val-11) 5000)\n")
                (make mods srcdir: src libdir: lib bindir: bin prefix: "ttobpkg"
                      optimize: #f force: #t parallelize: 4 verbose: #f)
                (check (file-exists? delta-o1) => #f)
                (copy-file saved-delta delta-o1)
                (let-values (((st out) (ttob-run-gxi
                                        "(import :ttobpkg/mod11) (display (val-11))"
                                        lib)))
                  (check st => 0)
                  (check out => "5000"))
                (delete-file delta-o1))

              ;; 6. Auto-compaction when >25% (4 of 12) modules are modified
              (thread-sleep! 1.15)
              (for-each
                (lambda (i)
                  (let ((m (string-append "mod" (number->string i))))
                    (ttob-write!
                     (path-expand (string-append m ".ss") src)
                     (string-append
                      "(import ./mod" (number->string (- i 1)) ")\n"
                      "(export val-" (number->string i) ")\n"
                      "(def (val-" (number->string i) ") " (number->string (+ 700 i)) ")\n"))))
                '(8 9 10 11))
              (make mods srcdir: src libdir: lib bindir: bin prefix: "ttobpkg"
                    optimize: #f parallelize: 4 verbose: #f)
              (check (file-exists? delta-o1) => #f)
              (check (bundle-delta-link-count) => 0)
              (let-values (((st out) (ttob-run-gxi
                                      "(import :ttobpkg/mod8 :ttobpkg/mod11) (display (list (val-8) (val-11)))"
                                      lib)))
                (check st => 0)
                (check out => "(708 711)"))))
          (when (file-exists? root)
            (delete-file-or-directory root #t)))))))

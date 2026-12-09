;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Tests for Tiered Dynamic C Backend (`gsc-dynamic-cc-tier`, `gsc-dynamic-cc-opts`),
;;; Gambit C-Codegen De-Bloat (`gsc-codegen-mode`), Proportional Work-Conserving
;;; Stage-0 Elastic Scheduling (`bs-stage0-elastic-limit`), and Fail-Closed Binary
;;; `.ssib` Module Interface Snapshots (`core-try-read-binary-ssi`, `emit-compiled-ssib!`).

(import :std/test
        :std/make
        :std/make/build/worker
        :gerbil/compiler
        :gerbil/compiler/driver
        :gerbil/expander)
(export tiered-fast-native-build-and-binary-ssi-test)

(def (mk-temp-dir prefix)
  (let* ((root (or (getenv "TMPDIR" #f) "/tmp"))
         (d (create-temporary-directory [path: (path-expand prefix root) permissions: #o700])))
    (path-normalize d)))

(def (rm-rf! path)
  (when (and (string? path) (file-exists? path))
    (with-catch void (lambda () (delete-file-or-directory path #t)))))

(def (write-text! path str)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display str p))))

(def (run-gxi-eval expr loadpath)
  (let* ((gxi (path-expand "bin/gxi" (gerbil-home)))
         (env (list (string-append "GERBIL_HOME=" (gerbil-home))
                    (string-append "GERBIL_LOADPATH=" loadpath)
                    (string-append "PATH=" (getenv "PATH" "/usr/bin:/bin"))
                    (string-append "DYLD_FALLBACK_LIBRARY_PATH="
                                   (getenv "DYLD_FALLBACK_LIBRARY_PATH"
                                           (path-expand "lib" (gerbil-home))))))
         (proc (open-process [path: gxi
                              arguments: ["-e" expr]
                              environment: env
                              stdout-redirection: #t
                              stderr-redirection: #t])))
    (unwind-protect
      (let* ((out (read-line proc #f))
             (status (process-status proc)))
        (values status (if (eof-object? out) "" out)))
      (with-catch void (lambda () (close-port proc))))))

(def tiered-fast-native-build-and-binary-ssi-test
  (test-suite "tiered fast native build, proportional Stage-0, and fail-closed binary .ssib"

    (test-case "gsc-dynamic-cc-tier & gsc-dynamic-cc-opts enforce explicit opt, toolchain, release, balanced, and fast tiers"
      (cond-expand
        (visualc (void))
        (else
         ;; Default non-release dynamic runtime module routes to fast (-O0)
         (check (gsc-dynamic-cc-tier #f '() '() #f) => 'fast)
         (check (gsc-dynamic-cc-opts #f '() '() #f) => "-D___DYNAMIC -fPIC -O0")
         ;; Explicit user -O2 is never overridden
         (check (gsc-dynamic-cc-tier #f '() '("-cc-options" "-O2") #f) => 'explicit)
         (check (gsc-dynamic-cc-opts #f '() '("-cc-options" "-O2") #f) => "-D___DYNAMIC -fPIC")
         ;; Gerbil toolchain (GERBIL_BUILD_PREFIX or shared-static?) stays release
         (check (gsc-dynamic-cc-tier #f '("GERBIL_BUILD_PREFIX=/opt/gerbil") '() #f) => 'release)
         (check (gsc-dynamic-cc-tier #f '() '() #t) => 'release)
         (check (gsc-dynamic-cc-opts #f '("GERBIL_BUILD_PREFIX=/opt/gerbil") '() #f) => "-D___DYNAMIC -fPIC")
         ;; GERBIL_BUILD_OPTIMIZED=1 and GERBIL_BUILD_RELEASE=1 stay release
         (check (gsc-dynamic-cc-tier #f '("GERBIL_BUILD_OPTIMIZED=1") '() #f) => 'release)
         (check (gsc-dynamic-cc-tier #f '("GERBIL_BUILD_RELEASE=1") '() #f) => 'release)
         ;; GERBIL_CC_TIER=balanced routes to -Og; release stays default; fast routes to -O0
         (check (gsc-dynamic-cc-tier #f '("GERBIL_CC_TIER=balanced") '() #f) => 'balanced)
         (check (gsc-dynamic-cc-opts #f '("GERBIL_CC_TIER=balanced") '() #f) => "-D___DYNAMIC -fPIC -Og")
         (check (gsc-dynamic-cc-tier #f '("GERBIL_CC_TIER=release") '() #f) => 'release)
         ;; Syntax phase (phi? = #t) always routes to fast unless explicit user -O* given
         (check (gsc-dynamic-cc-tier #t '("GERBIL_BUILD_PREFIX=/opt/gerbil") '() #t) => 'fast)
         (check (gsc-dynamic-cc-tier #t '("GERBIL_BUILD_OPTIMIZED=1") '() #f) => 'fast)
         (check (gsc-dynamic-cc-opts #t '("GERBIL_BUILD_OPTIMIZED=1") '() #f) => "-D___DYNAMIC -fPIC -O0"))))

    (test-case "gsc-codegen-mode preserves inline-primitives on optimize: #t runtime and de-bloats phi/unopt"
      ;; Syntax phase (phi? = #t) uses no-inl-prim unless explicit high -O* forced
      (check (gsc-codegen-mode #t #t '() '()) => 'no-inl-prim)
      (check (gsc-codegen-mode #t #t '("-cc-options" "-O2") '()) => 'full)
      ;; optimize: #t non-release runtime uses inl0 (keeps inline-primitives!)
      (check (gsc-codegen-mode #f #t '() '()) => 'inl0)
      (check (gsc-codegen-mode #f #t '() '("GERBIL_CC_TIER=balanced")) => 'inl0)
      ;; optimize: #f non-release runtime uses no-inl-prim
      (check (gsc-codegen-mode #f #f '() '()) => 'no-inl-prim)
      ;; Toolchain / GERBIL_BUILD_OPTIMIZED=1 / GERBIL_CC_TIER=release / explicit -O2 stay full
      (check (gsc-codegen-mode #f #t '() '("GERBIL_BUILD_PREFIX=/opt/gerbil")) => 'full)
      (check (gsc-codegen-mode #f #f '() '("GERBIL_BUILD_PREFIX=/opt/gerbil")) => 'full)
      (check (gsc-codegen-mode #f #t '() '("GERBIL_BUILD_OPTIMIZED=1")) => 'full)
      (check (gsc-codegen-mode #f #t '() '("GERBIL_CC_TIER=release")) => 'full)
      (check (gsc-codegen-mode #f #t '("-cc-options" "-O2") '()) => 'full))

    (test-case "dynamic CAS & opt-sig strictly isolate fast, balanced, and release tiers"
      (cond-expand
        (visualc (void))
        (else
         (let* ((gsc (path-expand "bin/gsc" (gerbil-home)))
                (cc-cfg (gambuild-obj-config gsc #f))
                (s-fast (gxc#gsc-dynamic-opt-sig '() '() '() cc-cfg '("GERBIL_CC_TIER=fast") #f))
                (s-bal  (gxc#gsc-dynamic-opt-sig '() '() '() cc-cfg '("GERBIL_CC_TIER=balanced") #f))
                (s-rel  (gxc#gsc-dynamic-opt-sig '() '() '() cc-cfg '("GERBIL_CC_TIER=release") #f))
                (c-fast (gxc#gsc-dynamic-cas-cc-sig gsc '("GERBIL_CC_TIER=fast") #f '() #f))
                (c-bal  (gxc#gsc-dynamic-cas-cc-sig gsc '("GERBIL_CC_TIER=balanced") #f '() #f))
                (c-rel  (gxc#gsc-dynamic-cas-cc-sig gsc '("GERBIL_CC_TIER=release") #f '() #f)))
           (check (equal? s-fast s-bal) => #f)
           (check (equal? s-fast s-rel) => #f)
           (check (equal? s-bal s-rel) => #f)
           (check (equal? c-fast c-bal) => #f)
           (check (equal? c-fast c-rel) => #f)
           (check (equal? c-bal c-rel) => #f)))))

    (test-case "bs-stage0-elastic-limit is work-conserving without cliff-starvation and reserves native slots"
      ;; 12-core Mac profile: total=12, fe=3, s0=8
      (check (bs-stage0-elastic-limit 12 3 8 0) => 8)
      (check (bs-stage0-elastic-limit 12 3 8 1) => 8)
      (check (bs-stage0-elastic-limit 12 3 8 4) => 8)
      (check (bs-stage0-elastic-limit 12 3 8 5) => 7)
      (check (bs-stage0-elastic-limit 12 3 8 6) => 6)
      (check (bs-stage0-elastic-limit 12 3 8 8) => 4)
      (check (bs-stage0-elastic-limit 12 3 8 9) => 3)
      (check (bs-stage0-elastic-limit 12 3 8 50) => 3)
      ;; Negative defensive clamp
      (check (bs-stage0-elastic-limit 12 3 8 -5) => 8))

    (test-case "live build emits .ssib binary snapshots, hits binary fast path, and fails closed on stale inode or corruption"
      (let* ((tmp (mk-temp-dir "tiered-ssib-pkg"))
             (src (path-expand "src" tmp))
             (lib (path-expand "lib" tmp))
             (saved-lp (load-path)))
        (unwind-protect
          (begin
            (write-text! (path-expand "gerbil.pkg" src) "(package: tiered-test)\n")
            (write-text! (path-expand "a.ss" src)
                         "(export add-k m-double)\n(defrules m-double () ((_ x) (+ x x)))\n(def (add-k x) (+ x 10))\n")
            (write-text! (path-expand "b.ss" src)
                         "(import :tiered-test/a)\n(export compute)\n(def (compute x) (m-double (add-k x)))\n")
            (create-directory* lib)
            (make '("a" "b") srcdir: src libdir: lib optimize: #t parallelize: #t)
            (let* ((ssi-a (path-expand "tiered-test/a.ssi" lib))
                   (ssib-a (string-append ssi-a "b"))
                   (ssi-b (path-expand "tiered-test/b.ssi" lib))
                   (ssib-b (string-append ssi-b "b"))
                   (scm-a0 (path-expand "tiered-test/a~0.scm" lib))
                   (scm-a1 (path-expand "tiered-test/a~1.scm" lib)))
              (check (file-exists? ssi-a) => #t)
              (check (file-exists? ssib-a) => #t)
              (check (file-exists? ssi-b) => #t)
              (check (file-exists? ssib-b) => #t)
              ;; Verify Gambit codegen declarations match tiered de-bloat contract
              (let ((hdr0 (call-with-input-file scm-a0 read))
                    (hdr1 (and (file-exists? scm-a1) (call-with-input-file scm-a1 read))))
                (check (and (pair? hdr0) (eq? (car hdr0) 'declare)) => #t)
                (check (member '(inlining-limit 0) hdr0) ? true)
                (check (member '(not inline-primitives) hdr0) => #f)
                (when hdr1
                  (check (member '(inlining-limit 0) hdr1) ? true)
                  (check (member '(not inline-primitives) hdr1) ? true)))
              ;; 1. Fresh gxi subprocess imports :tiered-test/b and hits binary .ssib fast path
              (let-values (((rc out)
                            (run-gxi-eval
                             "(import :tiered-test/b) (write (list (compute 5) (> (gx#core-compiled-ssi-binary-hit-count) 0))) (newline)"
                             lib)))
                (check rc => 0)
                (check (call-with-input-string out read) => '(30 #t)))
              ;; 2. Corrupt .ssib bytes -> fails closed cleanly to text .ssi without error
              (call-with-output-file [path: ssib-b truncate: #t]
                (lambda (p) (display "CORRUPT_NOT_A_VALID_GAMBIT_U8VECTOR" p)))
              (let-values (((rc out)
                            (run-gxi-eval
                             "(import :tiered-test/b) (write (compute 7)) (newline)"
                             lib)))
                (check rc => 0)
                (check (call-with-input-string out read) => 34))
              ;; 3. Portable .ssib v2: atomic copy to new inode with identical bytes
              ;;    STILL HITS (survives install.sh / CAS / APFS CoW), while editing
              ;;    even 1 byte (same size!) with stale .ssib strictly FAILS CLOSED.
              (let* ((old-ssib-bytes
                      (call-with-input-file [path: ssib-a]
                        (lambda (p)
                          (let* ((sz (file-info-size (file-info ssib-a #t)))
                                 (buf (make-u8vector sz)))
                            (read-subu8vector buf 0 sz p)
                            buf))))
                     (ssi-text (call-with-input-file ssi-a (cut read-line <> #f)))
                     (tmp-ssi (string-append ssi-a ".atomic-swap")))
                ;; (a) Identical bytes on a brand-new inode must still hit .ssib v2
                (write-text! tmp-ssi ssi-text)
                (rename-file tmp-ssi ssi-a #t)
                (call-with-output-file [path: ssib-a truncate: #t]
                  (lambda (p) (write-subu8vector old-ssib-bytes 0 (u8vector-length old-ssib-bytes) p)))
                (check (list? (gx#core-try-read-binary-ssi ssi-a)) => #t)
                ;; (b) Same-size 1-byte content mutation with stale .ssib must fail closed (#f)
                (let ((mut-text (string-copy ssi-text)))
                  (string-set! mut-text (fx1- (string-length mut-text)) #\space)
                  (when (equal? mut-text ssi-text)
                    (string-set! mut-text (fx1- (string-length mut-text)) #\tab))
                  (write-text! tmp-ssi mut-text)
                  (rename-file tmp-ssi ssi-a #t)
                  (check (gx#core-try-read-binary-ssi ssi-a) => #f)))))
          (set-load-path! saved-lp)
          (rm-rf! tmp))))))

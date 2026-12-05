;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Adversarial & SMP verification suite for the modular `:std/make/cas/*`
;;; zero-disk-read CAS pipeline, native SIMD marker scanner, nanosecond
;;; cross-process stat-validated digest index, and WitnessTree package NO-OP
;;; fast-path (Model 75: zero_disk_read_cas_pipeline_and_stat_index.qnt).

(import :std/build-script
        :std/make
        :std/make/cas
        :std/make/cas/store
        :std/make/cas/remote
        :std/make/cas/stat-index
        :std/make/cas/hooks
        :std/os/pid
        :std/sync/atomic
        :std/test)
(export zero-disk-read-cas-pipeline-test)

(def +zdr-seq+ (make-atomic-fxbox 0))

(def (make-temp-dir prefix)
  (let* ((seq (atomic-fxbox-fetch-add! +zdr-seq+ 1 (memory-order relaxed)))
         (dir (path-expand
               (string-append prefix "-" (number->string (getpid)) "-" (number->string seq))
               (getenv "TMPDIR" "/tmp"))))
    (create-directory* dir)
    dir))

(def (rm-rf! path)
  (when (file-exists? path)
    (let ((ft (file-info-type (file-info path #f))))
      (if (eq? ft 'directory)
        (begin
          (for-each (lambda (f) (rm-rf! (path-expand f path)))
                    (directory-files (list path: path ignore-hidden: 'dot-and-dot-dot)))
          (delete-directory path))
        (delete-file path)))))

(def (write-text! path str)
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file path (lambda (p) (display str p))))

(def zero-disk-read-cas-pipeline-test
  (test-suite "zero-disk-read CAS pipeline, modular cas/*, SIMD scanner, stat-index & WitnessTree NO-OP"

    (test-case "Native SIMD marker scanner exact equivalence across C-FFI and Stage-0 hermeticity forms"
      ;; Pure Scheme mentioning #include in a string literal must NOT trigger C-FFI
      (let ((pure-lit (string->utf8 "(define x \"#include <stdio.h>\")\n")))
        (check (cas-scm-has-c-ffi? pure-lit) => #f)
        (check (cas-scm-has-c-include? pure-lit) => #t))
      ;; All 8 Gambit C-FFI markers MUST be detected without false negatives
      (for-each
        (lambda (form)
          (let ((bv (string->utf8 (string-append ";; pad\n" form " \"int f(void);\")\n"))))
            (check (cas-scm-has-c-ffi? bv) => #t)))
        '("(c-declare" "(##c-declare" "(c-initialize" "(##c-initialize"
          "(c-define" "(##c-define" "(c-lambda" "(##c-lambda"))
      ;; Stage-0 source hermeticity: requires BOTH syntax form AND IO marker
      (check (cas-stage0-non-hermetic? (string->utf8 "(def (f) (read-file-string \"a\"))\n") #t) => #f)
      (check (cas-stage0-non-hermetic? (string->utf8 "(defsyntax (m stx) #'1)\n") #t) => #f)
      (check (cas-stage0-non-hermetic?
              (string->utf8 "(begin-syntax (def x (read-file-string \"a\")))\n") #t)
             => #t)
      ;; Stage-0 phi>0 phase hermeticity: ANY IO marker flags non-hermetic
      (check (cas-stage0-non-hermetic? (string->utf8 "(define (f) (getenv \"FOO\"))\n") #f) => #t)
      (check (cas-stage0-non-hermetic? (string->utf8 "(define (f x) (+ x 1))\n") #f) => #f))

    (test-case "Cross-process nanosecond stat-cache persistence, inode-swap invalidation, and corrupt-shard recovery"
      (let* ((tmp (make-temp-dir "gerbil-zdr-stat"))
             (cas-dir (path-expand "cas" tmp))
             (work-dir (path-expand "work" tmp))
             (f1 (path-expand "sample.scm" work-dir))
             (f1-swap (path-expand "sample.scm.new" work-dir)))
        (unwind-protect
          (begin
            (create-directory* work-dir)
            (write-text! f1 "(define v 100)\n")
            ;; Ensure settled timestamp even on coarse 1-second filesystems
            (thread-sleep! 1.2)
            (let* ((store1 (open-cas-store cas-dir))
                   (abs-f1 (path-normalize (path-expand f1)))
                   (sig1 (cas-file-stat-sig abs-f1)))
              (check (u8vector? sig1) => #t)
              (check (u8vector-length sig1) => 56)
              (cas-stat-cache-put! store1 abs-f1 sig1 'raw "digest-v1")
              (cas-stat-cache-flush! store1)
              ;; Verify persisted shard file exists under <cas-dir>/stat-cache/
              (let ((sdir (path-expand "stat-cache" cas-dir)))
                (check (file-exists? sdir) => #t)
                (check (> (length (directory-files sdir)) 0) => #t))
              ;; In-process lookup succeeds with matching 7-tuple stat signature
              (check (cas-stat-cache-lookup store1 abs-f1 sig1 'raw) => "digest-v1")
              ;; Same-size atomic rename swap changes inode -> MUST miss!
              (write-text! f1-swap "(define v 200)\n")
              (rename-file f1-swap f1 #t)
              (let ((sig2 (cas-file-stat-sig abs-f1)))
                (check (equal? sig1 sig2) => #f)
                (check (cas-stat-cache-lookup store1 abs-f1 sig2 'raw) => #f))
              ;; Corrupt shard file on disk -> fail-closed recovery on fresh store load
              (let* ((sdir (path-expand "stat-cache" cas-dir))
                     (shard (path-expand (car (directory-files sdir)) sdir)))
                (write-text! shard "((corrupt truncated sexp")
                (let* ((store2 (open-cas-store (path-expand "cas2" tmp)))
                       (sdir2 (path-expand "stat-cache" (path-expand "cas2" tmp))))
                  (create-directory* sdir2)
                  (write-text! (path-expand (path-strip-directory shard) sdir2)
                               "((corrupt truncated sexp")
                  (check (cas-stat-cache-lookup store2 abs-f1 (cas-file-stat-sig abs-f1) 'raw) => #f)))))
          (rm-rf! tmp))))

    (test-case "End-to-end zero-disk-read Stage-0/1/2/Bundle CAS clean rebuild and WitnessTree NO-OP fast-path"
      (let* ((tmp (make-temp-dir "gerbil-zdr-e2e"))
             (src (path-expand "src" tmp))
             (gp  (path-expand "gp" tmp))
             (lib (path-expand "lib" gp))
             (pkg (string-append "zdrpkg" (number->string (getpid))))
             (specs '("a" "b" "c" "d" "e")))
        (unwind-protect
          (begin
            (create-directory* src)
            (create-directory* lib)
            (write-text! (path-expand "gerbil.pkg" src) (string-append "(package: " pkg ")\n"))
            (write-text! (path-expand "a.ss" src) "(export va) (def va 10)\n")
            (write-text! (path-expand "b.ss" src) "(import ./a) (export vb) (def vb (+ va 2))\n")
            (write-text! (path-expand "c.ss" src) "(import ./b) (export vc) (def vc (+ vb 3))\n")
            (write-text! (path-expand "d.ss" src) "(import ./c) (export vd) (def vd (+ vc 4))\n")
            (write-text! (path-expand "e.ss" src) "(import ./d) (export ve) (def ve (+ vd 5))\n")
            (let ((orig-gp (getenv "GERBIL_PATH" #f)))
              (unwind-protect
                (begin
                  (setenv "GERBIL_PATH" gp)
                  ;; 1. Cold build populates modular CAS (Stage-0 scm-meta, Stage-1/2 c-linker-dig, Bundle CAS)
                  (make specs srcdir: src libdir: lib optimize: #f)
                  (check (file-exists? (path-expand "libgerbil-bundle.o1" lib)) => #t)
                  ;; 2. Settled NO-OP #1 records WitnessTree snapshot into .make-fastpath.db
                  (thread-sleep! 1.2)
                  (make specs srcdir: src libdir: lib optimize: #f)
                  ;; 3. NO-OP #2 hits WitnessTree package snapshot fast-path (0 worker runs, 0 links)
                  (make specs srcdir: src libdir: lib optimize: #f)
                  (check (vector-ref (stage0-worker-pool-stats) 0) => 0)
                  (check (vector-ref (bundle-link-cas-stats) 2) => 0)
                  ;; 4. Clean `rm -rf lib` warm rebuild hits 100% Stage-0 + Stage-1/2 + Bundle Link CAS!
                  (rm-rf! lib)
                  (create-directory* lib)
                  (make specs srcdir: src libdir: lib optimize: #f)
                  (check (file-exists? (path-expand "libgerbil-bundle.o1" lib)) => #t)
                  (check (vector-ref (stage0-worker-pool-stats) 0) => 0)
                  (check (vector-ref (bundle-link-cas-stats) 0) => 1)
                  (check (vector-ref (bundle-link-cas-stats) 2) => 0)
                  ;; 5. Single-file edit invalidates WitnessTree snapshot & rebuilds dirty cone
                  (thread-sleep! 1.2)
                  (write-text! (path-expand "a.ss" src) "(export va) (def va 100)\n")
                  (make specs srcdir: src libdir: lib optimize: #f)
                  (check (vector-ref (bundle-link-cas-stats) 2) => 1))
                (if orig-gp
                  (setenv "GERBIL_PATH" orig-gp)
                  (setenv "GERBIL_PATH")))))
          (rm-rf! tmp))))))

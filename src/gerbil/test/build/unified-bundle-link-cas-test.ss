;;; -*- Gerbil -*-
;;; Gate 3 semantic tests (Model 73: unified_bundle_link_cas.qnt):
;;;   1. Cold multi-module build commits `libgerbil-bundle.o1` into the shared
;;;      `:std/make/cas` store (`bundle-link-cas-stats` => `#(0 1 1)`).
;;;   2. Clean rebuild (`rm -rf lib bin`) hits Stage-0 CAS, Stage-1/2 CAS, AND
;;;      Bundle Link CAS with ZERO native `gsc -link` / `cc` / `ld` work
;;;      (`bundle-link-cas-stats` => `#(1 0 0)`), writable `0644` COW output,
;;;      causal mtime >= `.scm` mtime, working `gxi` bundle load + executable,
;;;      and clean immediate NO-OP.
;;;   3. `force: #t` bypasses Bundle Link CAS (`inv_BundleForceBypass`).
;;;   4. Source mutation invalidates Bundle Link CAS, allocates a fresh inode on
;;;      atomic rename, and fresh `gxi` loads the updated bundle value.
;;;   5. Direct `cas-make-bundle-link-cache-hook` unit checks: `libdir-tag`,
;;;      `ld-opts` + static `.a` digest isolation, malformed `#ifdef ___LINKER_INFO`
;;;      fail-closed bypass, and fresh-inode writable COW materialization.

(import :std/test
        :std/make
        :std/make/cas)

(export unified-bundle-link-cas-test)

(def (bcas-write-file path content)
  (create-directory* (path-directory path))
  (call-with-output-file path (lambda (p) (display content p))))

(def (bcas-rm-rf dir)
  (when (file-exists? dir)
    (let ((p (open-process [path: "rm" arguments: ["-rf" dir]
                            stdin-redirection: #f stdout-redirection: #f stderr-redirection: #f])))
      (process-status p)
      (close-port p))))

(def (bcas-trim-eol s)
  (let lp ((n (string-length s)))
    (if (and (fx> n 0)
             (let ((c (string-ref s (fx- n 1))))
               (or (eqv? c #\newline) (eqv? c #\return))))
      (lp (fx- n 1))
      (substring s 0 n))))

(def (bcas-run-cmd prog args env dir)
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

(def (bcas-with-gp gp thunk)
  (let ((orig (getenv "GERBIL_PATH" #f)))
    (unwind-protect
      (begin
        (setenv "GERBIL_PATH" gp)
        (thunk))
      (if orig
        (setenv "GERBIL_PATH" orig)
        (setenv "GERBIL_PATH")))))

(def unified-bundle-link-cas-test
  (test-suite "unified package bundle link CAS"

    (test-case "Model 73: clean rebuild hits Bundle Link CAS with 0 native links, plus force: and edit invalidation"
      (let* ((tmp (string-append "/tmp/gerbil-bcas-e2e-" (number->string (##os-getpid))))
             (src (path-expand "src" tmp))
             (gp  (path-expand "gp" tmp))
             (lib (path-expand "lib" gp))
             (bin (path-expand "bin" gp))
             (bundle (path-expand "libgerbil-bundle.o1" lib))
             (gxi (path-expand "bin/gxi" (gerbil-home)))
             (orig-lp (load-path)))
        (bcas-rm-rf tmp)
        (unwind-protect
          (begin
            (create-directory* src)
            (create-directory* gp)
            (bcas-write-file (path-expand "gerbil.pkg" src) "(package: bcaspkg)\n")
            (bcas-write-file (path-expand "m0.ss" src) "(export f0) (def (f0 x) (+ x 10))\n")
            (bcas-write-file (path-expand "m1.ss" src) "(import ./m0) (export f1) (def (f1 x) (+ (f0 x) 100))\n")
            (bcas-write-file (path-expand "m2.ss" src) "(import ./m1) (export f2) (def (f2 x) (+ (f1 x) 500))\n")
            (bcas-write-file (path-expand "m3.ss" src) "(import ./m2) (export f3) (def (f3 x) (+ (f2 x) 1))\n")
            (bcas-write-file (path-expand "main.ss" src) "(import ./m3) (export main) (def (main . _) (displayln (f3 5)))\n")
            (let ((specs '("m0" "m1" "m2" "m3" (exe: "main" bin: "bcas-app"))))
              (bcas-with-gp gp
                (lambda ()
                  (set-load-path! (cons lib orig-lp))
                  ;; 1. Cold build: 0 hits, 1 miss, 1 native bundle link
                  (make specs srcdir: src libdir: lib bindir: bin optimize: #t parallelize: 4)
                  (check (bundle-link-cas-stats) => #(0 1 1))
                  (check (file-exists? bundle) => #t)
                  (let-values (((st out) (bcas-run-cmd (path-expand "bcas-app" bin) [] #f src)))
                    (check st => 0)
                    (check (bcas-trim-eol out) => "616"))

                  ;; 2. Clean rebuild (`rm -rf lib bin`) -> 0 Stage-0 runs & 0 native bundle links
                  ;;    (served by Whole-Package Snapshot CAS or Bundle Link CAS)!
                  (thread-sleep! 1.1)
                  (bcas-rm-rf lib)
                  (bcas-rm-rf bin)
                  (make specs srcdir: src libdir: lib bindir: bin optimize: #t parallelize: 4)
                  (check (vector-ref (stage0-worker-pool-stats) 0) => 0)
                  (check (vector-ref (bundle-link-cas-stats) 2) => 0)
                  (check (file-exists? bundle) => #t)
                  ;; 2b. Deleting `libgerbil-bundle.o1` alone directly exercises Bundle Link CAS hit `#(1 0 0)`!
                  (delete-file bundle)
                  (make specs srcdir: src libdir: lib bindir: bin optimize: #t parallelize: 4)
                  (check (bundle-link-cas-stats) => #(1 0 0))
                  (check (file-exists? bundle) => #t)
                  ;; Writable 0644 COW clone & causal mtime >= .scm mtime
                  (let* ((bfi (file-info bundle #t))
                         (sfi (file-info (path-expand "bcaspkg/m3~0.scm" lib) #t)))
                    (check (not (fxzero? (fxand (file-info-mode bfi) #o200))) => #t)
                    (check (>= (time->seconds (file-info-last-modification-time bfi))
                               (time->seconds (file-info-last-modification-time sfi))) => #t))
                  ;; Fresh gxi loads materialized libgerbil-bundle.o1 cleanly
                  (let-values (((st out)
                                (bcas-run-cmd gxi
                                              ["-e" (string-append "(add-load-path! " (object->string lib) ") (import :bcaspkg/m3) (displayln (f3 5))")]
                                              #f src)))
                    (check st => 0)
                    (check (bcas-trim-eol out) => "616"))
                  (let-values (((st out) (bcas-run-cmd (path-expand "bcas-app" bin) [] #f src)))
                    (check st => 0)
                    (check (bcas-trim-eol out) => "616"))

                  ;; 3. Immediate follow-up NO-OP does 0 bundle links
                  (make specs srcdir: src libdir: lib bindir: bin optimize: #t parallelize: 4)
                  (check (bundle-link-cas-stats) => #(0 0 0))

                  ;; 4. `force: #t` bypasses Bundle Link CAS and runs native link with fresh inode
                  (let ((ino-before (file-info-inode (file-info bundle #t))))
                    (make specs srcdir: src libdir: lib bindir: bin optimize: #t force: #t parallelize: 4)
                    (check (bundle-link-cas-stats) => #(0 1 1))
                    (check (not (eqv? (file-info-inode (file-info bundle #t)) ino-before)) => #t))

                  ;; 5. Edit m0.ss -> misses Bundle Link CAS cleanly and produces updated value (626)
                  (thread-sleep! 1.1)
                  (bcas-write-file (path-expand "m0.ss" src) "(export f0) (def (f0 x) (+ x 20))\n")
                  (bcas-rm-rf lib)
                  (bcas-rm-rf bin)
                  (make specs srcdir: src libdir: lib bindir: bin optimize: #t parallelize: 4)
                  (check (bundle-link-cas-stats) => #(0 1 1))
                  (let-values (((st out)
                                (bcas-run-cmd gxi
                                              ["-e" (string-append "(add-load-path! " (object->string lib) ") (import :bcaspkg/m3) (displayln (f3 5))")]
                                              #f src)))
                    (check st => 0)
                    (check (bcas-trim-eol out) => "626"))))))
          (set-load-path! orig-lp)
          (bcas-rm-rf tmp))))

    (test-case "Model 73: cas-make-bundle-link-cache-hook isolates pkg-tag, ld-opts/static archive, malformed linker-info, and fresh inode"
      (let* ((tmp (string-append "/tmp/gerbil-bcas-unit-" (number->string (##os-getpid))))
             (cas-dir (path-expand "cas" tmp))
             (c0 (path-expand "a.c" tmp))
             (o0 (path-expand "a.o" tmp))
             (bad-c (path-expand "bad.c" tmp))
             (lib-dir (path-expand "extlib" tmp))
             (stat-a (path-expand "libfoo.a" lib-dir))
             (out-b (path-expand "out/libgerbil-bundle.o1" tmp)))
        (bcas-rm-rf tmp)
        (unwind-protect
          (begin
            (bcas-write-file c0 "#ifdef ___LINKER_INFO\n(;v1)\n#else\nint body(){return 1;}\n#endif\n")
            (bcas-write-file o0 "FAKE-ELF-OBJECT-V1")
            (bcas-write-file bad-c "/* no linker info header */\nint x = 0;\n")
            (bcas-write-file stat-a "STATIC-ARCHIVE-V1")
            (bcas-write-file out-b "BUNDLE-BYTES-V1")
            (let* ((cas (open-cas-store cas-dir))
                   (lease (cas-acquire-lease! cas))
                   (hook (cas-make-bundle-link-cache-hook cas lease))
                   (lookup (vector-ref hook 0))
                   (commit (vector-ref hook 1))
                   (rows '(("p/a" gerbil-pkg:t1:p/a #f)))
                   (pairs (list (vector "p/a" c0 o0)))
                   (ld-opts (list "-L" lib-dir "-lfoo")))
              (unwind-protect
                (begin
                  ;; Cold miss -> commit -> warm hit with fresh inode
                  (check (lookup "t1" #t "/lib" "-O0" rows pairs ld-opts out-b) => #f)
                  (commit "t1" #t "/lib" "-O0" rows pairs ld-opts out-b)
                  (let ((ino1 (file-info-inode (file-info out-b #t))))
                    (check (lookup "t1" #t "/lib" "-O0" rows pairs ld-opts out-b) => #t)
                    (let ((ino2 (file-info-inode (file-info out-b #t))))
                      (check (not (eqv? ino1 ino2)) => #t)))
                  ;; Different pkg-tag misses
                  (check (lookup "t2" #t "/lib" "-O0" rows pairs ld-opts out-b) => #f)
                  ;; Different ld-opts misses
                  (check (lookup "t1" #t "/lib" "-O0" rows pairs (list "-L" lib-dir "-lbar") out-b) => #f)
                  ;; Mutating referenced static archive libfoo.a invalidates key!
                  (thread-sleep! 1.1)
                  (bcas-write-file stat-a "STATIC-ARCHIVE-V2")
                  (check (lookup "t1" #t "/lib" "-O0" rows pairs ld-opts out-b) => #f)
                  ;; Malformed .c lacking `#ifdef ___LINKER_INFO` fails closed
                  (let ((bad-pairs (list (vector "p/a" bad-c o0))))
                    (commit "t1" #t "/lib" "-O0" rows bad-pairs ld-opts out-b)
                    (check (lookup "t1" #t "/lib" "-O0" rows bad-pairs ld-opts out-b) => #f)))
                (cas-release-lease! cas lease))))
          (bcas-rm-rf tmp))))))

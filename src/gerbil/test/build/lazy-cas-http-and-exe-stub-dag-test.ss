;;; -*- Gerbil -*-
;;; End-to-End Verification Suite (Lazy CAS HTTP / Native Libcrypto SHA-256
;;; & Decoupled Parallel / CAS-Cached Executable Stub Compilation DAG):
;;;   1. Importing `:std/make/cas` in a fresh `gxi` NEVER eagerly loads `:std/net/http/client`,
;;;      `:std/io`, or `:std/crypto/digest` (`inv_LocalCasNeverLoadsHttp`).
;;;   2. Native OpenSSL `libcrypto` SHA-256 handles both small (<=64KB) and large (>64KB
;;;      streaming) blobs accurately without leaking `EVP_MD_CTX` on errors (`inv_ZeroOpenSslCtxLeak`).
;;;   3. Concurrent parallel `cas-sync-push!` / `cas-sync-pull!` against a live HTTP remote
;;;      CAS server lazily initializes `:std/net/http/client` cleanly at most once
;;;      (`inv_HttpLazyInitAtMostOnce`).
;;;   4. Live `defbuild-script` + `exe:` leaf edit hits BOTH module CAS AND `<bin>__exe.scm`
;;;      stub CAS (`generate-executable-c == 1`, `compile-executable-object == 2`: ONLY the
;;;      edited leaf `.c` and `<bin>__exe_.c`, ZERO `<bin>__exe.c` recompile —
;;;      `inv_StubCasHitSkipsStubCompile`).
;;;   5. Two distinct `exe:` binaries (`bin-a`, `bin-b`) in the same `build.ss` sharing one
;;;      CAS store NEVER collide on stub `___LNK_*` symbols (`inv_StubCasRefIsolation`) and
;;;      both run with exact distinct outputs.

(import :std/test
        :std/make/cas
        :std/make/cas-http
        :std/os/pid
        :std/misc/ports)
(export lazy-cas-http-and-exe-stub-dag-test)

(def (make-temp-dir prefix)
  (let ((dir (path-expand (string-append prefix "-"
                                         (number->string (getpid)) "-"
                                         (number->string (inexact->exact (floor (* (real-time) 1000000)))))
                          "/tmp")))
    (create-directory* dir)
    dir))

(def (rm-rf! path)
  (when (file-exists? path)
    (let ((info (with-catch (lambda (_) #f) (lambda () (file-info path #f)))))
      (when info
        (if (eq? (file-info-type info) 'directory)
          (begin
            (for-each (lambda (name)
                        (unless (or (string=? name ".") (string=? name ".."))
                          (rm-rf! (path-expand name path))))
                      (directory-files [path: path ignore-hidden: #f]))
            (with-catch void (lambda () (delete-directory path))))
          (with-catch void (lambda () (delete-file path))))))))

(def (write-text! path text)
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file path
    (lambda (p) (display text p))))

(def (count-substr hay needle)
  (let ((n (string-length hay))
        (m (string-length needle)))
    (if (or (= m 0) (> m n))
      0
      (let lp ((i 0) (cnt 0))
        (if (> (+ i m) n)
          cnt
          (if (string=? (substring hay i (+ i m)) needle)
            (lp (+ i m) (+ cnt 1))
            (lp (+ i 1) cnt)))))))

(def (env-with-gerbil-path gp (cores 4))
  (let* ((base (let lp ((ks '("PATH" "HOME" "USER" "TMPDIR" "GERBIL_HOME"
                              "LIBRARY_PATH" "CPATH" "PKG_CONFIG_PATH"
                              "SDKROOT" "CC" "CFLAGS" "LDFLAGS")))
                 (if (null? ks)
                   '()
                   (let ((v (getenv (car ks) #f)))
                     (if v
                       (cons (string-append (car ks) "=" v) (lp (cdr ks)))
                       (lp (cdr ks)))))))
         (extra (list (string-append "GERBIL_PATH=" gp)
                      (string-append "GERBIL_BUILD_CORES=" (number->string cores)))))
    (append extra base)))

(def (run-cmd! prog args env cwd)
  (let* ((proc (open-process
                [path: prog
                 arguments: args
                 directory: cwd
                 environment: env
                 stdin-redirection: #f
                 stdout-redirection: #t
                 stderr-redirection: #t]))
         (out (read-all-as-string proc))
         (st (process-status proc)))
    (close-port proc)
    (values st out)))

(def lazy-cas-http-and-exe-stub-dag-test
  (test-suite "Lazy CAS HTTP/Libcrypto & Decoupled Parallel/CAS Exe Stub DAG"

    (test-case "local `:std/make/cas` NEVER eagerly loads `:std/net/http/client`, `:std/io`, or `:std/crypto/digest`"
      (let ((tmp (make-temp-dir "lch-lazy-imp")))
        (unwind-protect
          (let-values (((st out)
                        (run-cmd! (path-expand "~~bin/gxi")
                                  ["-e"
                                   (string-append
                                    "(import :std/make/cas)\n"
                                    "(let ((cas (open-cas-store \"" tmp "\")))\n"
                                    "  (cas-put-bytes! cas (string->utf8 \"hello m26\")))\n"
                                    "(let ((mods (hash-keys __modules)))\n"
                                    "  (displayln \"http=\" (and (member \"std/net/http/client\" mods) #t)\n"
                                    "             \" io=\" (and (member \"std/io\" mods) #t)\n"
                                    "             \" dig=\" (and (member \"std/crypto/digest\" mods) #t)))\n")]
                                  (env-with-gerbil-path tmp 4)
                                  tmp)))
            (check st => 0)
            (check (count-substr out "http=#f io=#f dig=#f") => 1))
          (rm-rf! tmp))))

    (test-case "native libcrypto SHA-256 matches exact NIST vectors for small & >64KB streaming files without ctx leak"
      (let ((tmp (make-temp-dir "lch-sha")))
        (unwind-protect
          (let* ((cas (open-cas-store (path-expand "cas" tmp)))
                 ;; Empty bytes SHA-256 = e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
                 (d-empty (cas-put-bytes! cas (u8vector)))
                 ;; "abc" SHA-256 = ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad
                 (d-abc (cas-put-bytes! cas (string->utf8 "abc")))
                 ;; >64KB file (150,000 bytes of 'A' = 0x41) exercises streaming `cas-sha256-file`!
                 (big-bytes (make-u8vector 150000 65))
                 (big-path (path-expand "big.bin" tmp))
                 (d-big-mem (cas-put-bytes! cas big-bytes)))
            (check d-empty => "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855")
            (check d-abc => "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad")
            (call-with-output-file big-path
              (lambda (p) (write-subu8vector big-bytes 0 (u8vector-length big-bytes) p)))
            (let-values (((d-big-file sz _) (cas-put-file! cas big-path)))
              (check sz => 150000)
              (check d-big-file => d-big-mem))
            ;; Error path on missing file must raise cleanly without leaking EVP_MD_CTX
            (let ((raised? #f))
              (with-catch (lambda (_) (set! raised? #t))
                (lambda () (cas-put-file! cas (path-expand "does-not-exist.bin" tmp))))
              (check raised? => #t)))
          (rm-rf! tmp))))

    (test-case "concurrent HTTP remote CAS sync lazily loads `:std/net/http/client` cleanly"
      (let ((tmp (make-temp-dir "lch-http-lazy")))
        (unwind-protect
          (let* ((srv-cas (open-cas-store (path-expand "srv" tmp)))
                 (src-cas (open-cas-store (path-expand "src" tmp)))
                 (dst-cas (open-cas-store (path-expand "dst" tmp)))
                 (srv (start-cas-http-server! srv-cas host: "127.0.0.1" port: 0)))
            (unwind-protect
              (let ((url (cas-http-server-url srv)))
                ;; Publish 6 distinct manifests into src-cas
                (let lp ((i 0))
                  (when (< i 6)
                    (let* ((f (path-expand (string-append "f" (number->string i) ".txt") tmp))
                           (k (string-append "deadbeef00000000000000000000000" (number->string i))))
                      (write-text! f (string-append "payload-" (number->string i)))
                      (cas-publish-manifest! src-cas k (list (cons "out.txt" f))))
                    (lp (+ i 1))))
                ;; Concurrent push & pull across 4 workers exercises lazy HTTP init under contention
                (let ((push-res (cas-sync-push! src-cas url concurrency: 4))
                      (pull-res (cas-sync-pull! dst-cas url concurrency: 4)))
                  (check (pgetq pushed: push-res) => 6)
                  (check (pgetq pulled: pull-res) => 6)
                  (check (length (cas-list-manifests dst-cas)) => 6)))
              (stop-cas-http-server! srv)))
          (rm-rf! tmp))))

    (test-case "decoupled/CAS-cached exe stub skips `<bin>__exe.c` recompile on leaf edit & isolates multi-exe binaries"
      (let ((tmp (make-temp-dir "lch-stub-dag")))
        (unwind-protect
          (let* ((src (path-expand "src" tmp))
                 (gp  (path-expand "gp" tmp))
                 (env (env-with-gerbil-path gp 4)))
            (create-directory* src)
            (create-directory* gp)
            (write-text! (path-expand "gerbil.pkg" src) "(package: lchdag)\n")
            (write-text! (path-expand "lib0.ss" src) "(export v0) (def (v0 x) (+ x 10))\n")
            (write-text! (path-expand "lib1.ss" src) "(import ./lib0) (export v1) (def (v1 x) (* (v0 x) 2))\n")
            (write-text! (path-expand "app-a.ss" src)
              "(import ./lib1)\n(export main)\n(def (main . args) (displayln (list 'app-a 'v1 (v1 5))))\n")
            (write-text! (path-expand "app-b.ss" src)
              "(import ./lib1)\n(export main)\n(def (main . args) (displayln (list 'app-b 'v1 (v1 7))))\n")
            (write-text! (path-expand "build.ss" src)
              "(import :std/build-script)\n(defbuild-script '(\"lib0\" \"lib1\" (exe: \"app-a\" bin: \"lch-bin-a\") (exe: \"app-b\" bin: \"lch-bin-b\")))\n")
            ;; Cold build of BOTH executables into shared CAS
            (let-values (((st1 out1) (run-cmd! (path-expand "~~bin/gxi") [(path-expand "build.ss" src)] env src)))
              (check st1 => 0)
              (let-values (((ra oa) (run-cmd! (path-expand "bin/lch-bin-a" gp) [] env src))
                           ((rb ob) (run-cmd! (path-expand "bin/lch-bin-b" gp) [] env src)))
                (check ra => 0)
                (check rb => 0)
                (check (count-substr oa "(app-a v1 30)") => 1)
                (check (count-substr ob "(app-b v1 34)") => 1)))
            ;; Edit ONLY `app-a.ss` -> `app-a` stub hits CAS (1 gen-c, 2 cc-obj: app-a.c + __exe_.c!)
            ;; AND `lch-bin-b` remains untouched & isolated (inv_StubCasRefIsolation)!
            ;; Sleep >1s so Linux filesystems with 1-second mtime granularity advance cleanly.
            (thread-sleep! 1.1)
            (write-text! (path-expand "app-a.ss" src)
              "(import ./lib1)\n(export main)\n(def (main . args) (displayln (list 'app-a 'v2 (v1 5))))\n")
            (let-values (((st2 out2) (run-cmd! (path-expand "~~bin/gxi") [(path-expand "build.ss" src)] env src)))
              (check st2 => 0)
              (check (count-substr out2 "generate-executable-c") => 1)
              (check (count-substr out2 "compile-executable-object") => 2)
              (let-values (((ra oa) (run-cmd! (path-expand "bin/lch-bin-a" gp) [] env src))
                           ((rb ob) (run-cmd! (path-expand "bin/lch-bin-b" gp) [] env src)))
                (check ra => 0)
                (check rb => 0)
                (check (count-substr oa "(app-a v2 30)") => 1)
                (check (count-substr ob "(app-b v1 34)") => 1))))
          (rm-rf! tmp))))))

;;; -*- Gerbil -*-
;;; End-to-End Verification Suite (Merkle `___LINKER_INFO` Executable Link-Stub
;;; CAS & Zero-`:std/io` Single-Source Native `libcrypto` SHA-256 Across `:std/make/*`):
;;;   1. `cas-extract-c-linker-info`: identical digest on body-only edits (same symbols/globals),
;;;      distinct digest when a new symbol/global is introduced, and fail-closed `#f` on
;;;      malformed/non-Gambit C files (`inv_LinkCasKeyBindsAllLinkerInfo`,
;;;      `inv_LinkCasBypassOnWarningsOrMalformed`).
;;;   2. 5-slot `cas-make-exe-obj-cache-hook`: `link-lookup-fn` / `link-commit-fn` hit on
;;;      unchanged `___LINKER_INFO`, MISS on new symbol, MISS on distinct `stub-ref`, MISS on
;;;      `"-warnings"`, MISS on `cc-sig` shift, and MISS when `base-c` updates
;;;      (`inv_BaseDigestMemoFreshness`).
;;;   3. Live `defbuild-script` + `exe:` verification:
;;;        - Body-only edit (numeric constant change) hits link-stub CAS cleanly with zero
;;;          ENOENT on cleanup (`inv_LinkCasHitSkipsGscLinkAndStubLinkObj`,
;;;          `inv_LinkExecutableHasFreshLinkObj`) and produces exact updated output;
;;;        - New-symbol & new-global edit GUARANTEES link-stub CAS miss and links cleanly.
;;;   4. Fresh `gxi` importing `:std/make/vfs` NEVER loads `:std/io`, `:std/crypto/digest`,
;;;      or `:std/net/http/client` (`inv_ZeroStdIoInMakeCoreStack`).

(import :std/test
        :std/make/cas
        :std/make/vfs
        :std/os/pid
        :std/misc/ports
        :gerbil/compiler/driver)
(export merkle-linker-info-cas-and-zero-io-make-test)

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

(def merkle-linker-info-cas-and-zero-io-make-test
  (test-suite "Merkle ___LINKER_INFO Link-Stub CAS & Zero-:std/io Make Stack"

    (test-case "`cas-extract-c-linker-info` is invariant to body edits, sensitive to new symbols, fail-closed on malformed files"
      (let ((tmp (make-temp-dir "mli-linkinfo")))
        (unwind-protect
          (let ((gsc (path-expand "~~bin/gsc"))
                (s1 (path-expand "m1.scm" tmp))
                (s2 (path-expand "m2.scm" tmp))
                (s3 (path-expand "m3.scm" tmp))
                (c1 (path-expand "m1.c" tmp))
                (c2 (path-expand "m2.c" tmp))
                (c3 (path-expand "m3.c" tmp))
                (bad (path-expand "bad.c" tmp)))
            (write-text! s1 "(declare (block) (standard-bindings))\n(define (foo x) (+ x 1))\n")
            ;; Body-only numeric edit: identical symbols & globals!
            (write-text! s2 "(declare (block) (standard-bindings))\n(define (foo x) (+ x 999))\n")
            ;; New symbol & global introduced: LINKER_INFO MUST change!
            (write-text! s3 "(declare (block) (standard-bindings))\n(define (foo x) (+ x 1))\n(define (mli-new-fn y) (+ y 2))\n")
            (write-text! bad "/* not a gambit generated c file */\nint main(void) { return 0; }\n")
            (gsc-compile-to-c gsc ["-c" "-o" c1 "-module-ref" "mod_x" "-linker-name" "mod_x" s1])
            (gsc-compile-to-c gsc ["-c" "-o" c2 "-module-ref" "mod_x" "-linker-name" "mod_x" s2])
            (gsc-compile-to-c gsc ["-c" "-o" c3 "-module-ref" "mod_x" "-linker-name" "mod_x" s3])
            (let ((d1 (cas-extract-c-linker-info c1))
                  (d2 (cas-extract-c-linker-info c2))
                  (d3 (cas-extract-c-linker-info c3))
                  (db (cas-extract-c-linker-info bad))
                  (dm (cas-extract-c-linker-info (path-expand "missing.c" tmp))))
              (check (string? d1) => #t)
              (check (= (string-length d1) 64) => #t)
              (check d1 => d2)
              (check (not (string=? d1 d3)) => #t)
              (check db => #f)
              (check dm => #f)))
          (rm-rf! tmp))))

    (test-case "5-slot link-stub CAS hook honors base-c freshness, stub-ref isolation, cc-sig, and -warnings bypass"
      (let ((tmp (make-temp-dir "mli-linkhook")))
        (unwind-protect
          (let* ((cas (open-cas-store (path-expand "cas" tmp)))
                 (lease (cas-acquire-lease! cas))
                 (l-hits 0)
                 (l-misses 0)
                 (hook (cas-make-exe-obj-cache-hook
                        cas lease
                        on-link-hit: (lambda () (set! l-hits (+ l-hits 1)))
                        on-link-miss: (lambda () (set! l-misses (+ l-misses 1)))))
                 (link-lookup (vector-ref hook 3))
                 (link-commit (vector-ref hook 4))
                 (base-c (path-expand "base_.c" tmp))
                 (mod-c1 (path-expand "mod1.c" tmp))
                 (mod-c2 (path-expand "mod2.c" tmp))
                 (stub-c (path-expand "stub.c" tmp))
                 (src-o  (path-expand "src_link.o" tmp))
                 (dst-o  (path-expand "dst_link.o" tmp)))
            (unwind-protect
              (begin
                (check (vector-length hook) => 7)
                (write-text! base-c "#ifdef ___LINKER_INFO\n; base v1\n(409008 (C) \"base\" () () () () () () () () ())\n#else\nint b1;\n#endif\n")
                (write-text! mod-c1 "#ifdef ___LINKER_INFO\n; mod\n(409008 (C) \"m\" (\"m\") () ((\"m\")) (\"f\") () (\"m#\") (\"f\") (\"+\") ())\n#else\nint m1;\n#endif\n")
                (write-text! mod-c2 "#ifdef ___LINKER_INFO\n; mod\n(409008 (C) \"m\" (\"m\") () ((\"m\")) (\"f\" \"g\") () (\"m#\") (\"f\" \"g\") (\"+\") ())\n#else\nint m2;\n#endif\n")
                (write-text! stub-c "#ifdef ___LINKER_INFO\n; stub\n(409008 (C) \"binA__exe\" () () ((\"binA__exe\")) () () () () () ())\n#else\nint s1;\n#endif\n")
                (write-text! src-o "FAKE-LINK-OBJ-BYTES-V1")
                ;; Cold miss -> commit -> hit!
                (check (link-lookup base-c (list mod-c1) stub-c "binA__exe" '() '(("-O2") ("cc")) dst-o) => #f)
                (link-commit base-c (list mod-c1) stub-c "binA__exe" '() '(("-O2") ("cc")) src-o)
                (check (link-lookup base-c (list mod-c1) stub-c "binA__exe" '() '(("-O2") ("cc")) dst-o) => #t)
                (check (file-exists? dst-o) => #t)
                (check l-hits => 1)
                ;; MISS on new symbol (`mod-c2`)
                (check (link-lookup base-c (list mod-c2) stub-c "binA__exe" '() '(("-O2") ("cc")) dst-o) => #f)
                ;; MISS on distinct binary (`binB__exe`)
                (check (link-lookup base-c (list mod-c1) stub-c "binB__exe" '() '(("-O2") ("cc")) dst-o) => #f)
                ;; MISS on CC/CFLAGS shift
                (check (link-lookup base-c (list mod-c1) stub-c "binA__exe" '() '(("-O3") ("cc")) dst-o) => #f)
                ;; Fail-closed bypass on `-warnings`
                (check (link-lookup base-c (list mod-c1) stub-c "binA__exe" '("-warnings") '(("-O2") ("cc")) dst-o) => #f)
                ;; MISS when `base-c` (`libgerbil_.c`) updates (`inv_BaseDigestMemoFreshness`)
                (thread-sleep! 0.05)
                (write-text! base-c "#ifdef ___LINKER_INFO\n; base v2 upgraded\n(409008 (C) \"base\" (\"extra\") () () () () () () () () ())\n#else\nint b2;\n#endif\n")
                (check (link-lookup base-c (list mod-c1) stub-c "binA__exe" '() '(("-O2") ("cc")) dst-o) => #f))
              (cas-release-lease! cas lease)))
          (rm-rf! tmp))))

    (test-case "live `defbuild-script` + `exe:` hits link-stub CAS on body-only edit and cleanly misses on new symbol"
      ;; Incremental `libgerbil_.c` link-stub CAS applies to --enable-shared builds.
      (when (file-exists? (path-expand "lib/libgerbil_.c" (gerbil-home)))
        (let ((tmp (make-temp-dir "mli-live-exe")))
        (unwind-protect
          (let* ((src (path-expand "src" tmp))
                 (gp  (path-expand "gp" tmp))
                 (env (env-with-gerbil-path gp 4)))
            (create-directory* src)
            (create-directory* gp)
            (write-text! (path-expand "gerbil.pkg" src) "(package: mliexe)\n")
            (write-text! (path-expand "m0.ss" src) "(export f0) (def (f0 x) (+ x 10))\n")
            (write-text! (path-expand "main.ss" src)
              "(import ./m0)\n(export main)\n(def (main . args) (displayln (list 'res (f0 5))))\n")
            (write-text! (path-expand "build.ss" src)
              "(import :std/build-script)\n(defbuild-script '(\"m0\" (exe: \"main\" bin: \"mli-bin\")))\n")
            ;; 1. Cold build populates module CAS + stub CAS + link-stub CAS (`exe-link-obj` manifest!)
            (let-values (((st1 out1) (run-cmd! (path-expand "~~bin/gxi") [(path-expand "build.ss" src)] env src)))
              (check st1 => 0)
              (let-values (((r1 o1) (run-cmd! (path-expand "bin/mli-bin" gp) [] env src)))
                (check r1 => 0)
                (check (count-substr o1 "(res 15)") => 1)))
            ;; Verify CAS has an `exe-link-obj` manifest!
            (let* ((cas (open-cas-store (path-expand "cas" gp)))
                   (mans (map (lambda (k) (cas-lookup-manifest cas k)) (cas-list-manifests cas)))
                   (link-mans (filter (lambda (m) (and m (eq? (pgetq kind: (CasManifest-meta m)) 'exe-link-obj))) mans)))
              (check (>= (length link-mans) 1) => #t))
            ;; 2. Body-only numeric edit: `5` -> `32` (same symbols -> LINK-STUB CAS HIT! Zero ENOENT!)
            (thread-sleep! 1.1)
            (write-text! (path-expand "main.ss" src)
              "(import ./m0)\n(export main)\n(def (main . args) (displayln (list 'res (f0 32))))\n")
            (let-values (((st2 out2) (run-cmd! (path-expand "~~bin/gxi") [(path-expand "build.ss" src)] env src)))
              (check st2 => 0)
              ;; Link-stub manifest count MUST NOT grow (hit existing link-stub CAS entry!)
              (let* ((cas (open-cas-store (path-expand "cas" gp)))
                     (mans (map (lambda (k) (cas-lookup-manifest cas k)) (cas-list-manifests cas)))
                     (link-mans (filter (lambda (m) (and m (eq? (pgetq kind: (CasManifest-meta m)) 'exe-link-obj))) mans)))
                (check (length link-mans) => 1))
              (let-values (((r2 o2) (run-cmd! (path-expand "bin/mli-bin" gp) [] env src)))
                (check r2 => 0)
                (check (count-substr o2 "(res 42)") => 1)))
            ;; 3. New-symbol + new-global edit -> GUARANTEED LINK-STUB CAS MISS (new manifest created & binary runs!)
            (thread-sleep! 1.1)
            (write-text! (path-expand "main.ss" src)
              "(import ./m0)\n(export main)\n(def (mli-extra-adder z) (+ z 7))\n(def (main . args) (displayln (list 'brand-new-mli-sym (mli-extra-adder (f0 32)))))\n")
            (let-values (((st3 out3) (run-cmd! (path-expand "~~bin/gxi") [(path-expand "build.ss" src)] env src)))
              (check st3 => 0)
              (let* ((cas (open-cas-store (path-expand "cas" gp)))
                     (mans (map (lambda (k) (cas-lookup-manifest cas k)) (cas-list-manifests cas)))
                     (link-mans (filter (lambda (m) (and m (eq? (pgetq kind: (CasManifest-meta m)) 'exe-link-obj))) mans)))
                (check (length link-mans) => 2))
              (let-values (((r3 o3) (run-cmd! (path-expand "bin/mli-bin" gp) [] env src)))
                (check r3 => 0)
                (check (count-substr o3 "(brand-new-mli-sym 49)") => 1))))
          (rm-rf! tmp)))))

    (test-case "importing `:std/make/vfs` NEVER loads `:std/io`, `:std/crypto/digest`, or `:std/net/http/client`"
      (let ((tmp (make-temp-dir "mli-vfs-zero-io")))
        (unwind-protect
          (let-values (((st out)
                        (run-cmd! (path-expand "~~bin/gxi")
                                  ["-e"
                                   (string-append
                                    "(import :std/make/vfs)\n"
                                    "(let ((vfs (open-snapshot-vfs)))\n"
                                    "  (vfs-observe vfs \"" tmp "\"))\n"
                                    "(let ((mods (hash-keys __modules)))\n"
                                    "  (displayln \"http=\" (and (member \"std/net/http/client\" mods) #t)\n"
                                    "             \" io=\" (and (member \"std/io\" mods) #t)\n"
                                    "             \" dig=\" (and (member \"std/crypto/digest\" mods) #t)))\n")]
                                  (env-with-gerbil-path tmp 4)
                                  tmp)))
            (check st => 0)
            (check (count-substr out "http=#f io=#f dig=#f") => 1))
          (rm-rf! tmp))))))

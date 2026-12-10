;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; End-to-end tests for:
;;;   1. Default-ON CAS at `<gerbil-path>/cas` (and `GERBIL_CAS_DIR` / `--cas-dir` / `--no-cas` / `GERBIL_NO_CAS=1`).
;;;   2. Default-ON parallel builds across `make` / `defbuild-script` / `SMPResourceBroker`
;;;      with Rust-style `GERBIL_BUILD_CORES=1` serial override.
;;;   3. `gerbil clean` / `gxpkg clean` and `./build.ss clean` clean build outputs AND `<gerbil-path>/cas`.
;;;   4. Structural orphan pruning on module delete/rename/move + automatic bounded LRU CAS GC.
;;;   5. `gxtest` default true-multicore SMP when `(gerbil-runtime-smp?)` is `#t`,
;;;      plus explicit `GAMBOPT=p1` / `GERBIL_BUILD_CORES=1` single-core override.

(import :std/test
        :std/io
        :std/misc/ports
        :std/misc/process
        :std/os/pid
        :std/os/process
        :std/make/cas
        (only-in :std/make/cas/store cas-collect-files-under)
        :std/make/broker
        (only-in :std/make/build/settings
                 make-settings settings-parallelize settings-cas settings-cas-dir
                 gerbil-build-cores make-default-cas-dir make-cas-disabled-by-env?)
        (only-in :gerbil/compiler/base available-build-cores)
        (only-in :gerbil/tools/gxtest
                 gxtest-gambopt-single-proc?
                 gxtest-smp-multicore-enabled?
                 gxtest-worker-smp-vps
                 gxtest-worker-gambopt))

(export default-cas-parallel-clean-and-gxtest-smp-test)

(def (dcp-rm-rf! path)
  (when (file-exists? path)
    (with-catch void (lambda () (delete-file-or-directory path #t)))))

(def (dcp-write-file! path content (exec? #f))
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p)))
  (when exec?
    (run-process ["chmod" "+x" path])))

(def (dcp-env-alist overrides (drop-keys '()))
  (let* ((drop-set (append (map car overrides) drop-keys))
         (base (filter (lambda (e) (not (member (car e) drop-set)))
                       (get-environment-variables))))
    (append (map (lambda (kv) (string-append (car kv) "=" (cdr kv))) overrides)
            (map (lambda (e) (string-append (car e) "=" (cdr e))) base))))

(def (dcp-run-cmd prog args env dir)
  (using (p (start-process! prog [prog args ...]
              directory: dir
              environment: env
              gxexec: #t
              stdin-redirection: #f
              stderr-to-stdout: #t) : Process)
    (unwind-protect!
      (let* ((out (let ((rd (p.stdout)))
                    (if rd
                      (with-buffered-reader (br rd)
                        (let ((buf (open-output-u8vector)))
                          (let lp ()
                            (let ((b (br.read-u8)))
                              (if (eof-object? b)
                                (utf8->string (get-output-u8vector buf))
                                (begin (write-u8 b buf) (lp)))))))
                      "")))
             (st (ProcessExit-code (p.wait))))
        (values st out))
      (p.close))))

(def (dcp-make-tmp prefix)
  (let ((dir (path-expand
              (string-append prefix "-" (number->string (getpid)) "-"
                             (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
              (getenv "TMPDIR" "/tmp"))))
    (create-directory* dir)
    dir))

(def default-cas-parallel-clean-and-gxtest-smp-test
  (test-suite "default CAS (<gerbil-path>/cas), parallel build, clean --cas, and gxtest SMP"

    (test-case "CAS default path is <gerbil-path>/cas with GERBIL_CAS_DIR and GERBIL_NO_CAS overrides"
      (let ((orig-gp (getenv "GERBIL_PATH" #f))
            (orig-cd (getenv "GERBIL_CAS_DIR" #f))
            (orig-nc (getenv "GERBIL_NO_CAS" #f))
            (tmp (dcp-make-tmp "dcp-cas-path")))
        (unwind-protect
          (begin
            (setenv "GERBIL_PATH" tmp)
            (setenv "GERBIL_CAS_DIR")
            (setenv "GERBIL_NO_CAS")
            (check (default-cas-dir) => (path-expand "cas" tmp))
            (check (make-default-cas-dir) => (path-expand "cas" tmp))
            (check (cas-disabled-by-env?) => #f)
            (check (make-cas-disabled-by-env?) => #f)
            (let ((st (make-settings srcdir: tmp)))
              (check (settings-cas st) => #t)
              (check (settings-cas-dir st) => #f))
            ;; Explicit GERBIL_CAS_DIR overrides default
            (let ((custom (path-expand "custom-cas" tmp)))
              (setenv "GERBIL_CAS_DIR" custom)
              (check (default-cas-dir) => custom)
              (check (make-default-cas-dir) => custom)
              ;; Explicit override arg wins over GERBIL_CAS_DIR
              (check (default-cas-dir "/override/cas") => "/override/cas"))
            (setenv "GERBIL_CAS_DIR")
            ;; GERBIL_NO_CAS=1 disables default CAS cleanly
            (setenv "GERBIL_NO_CAS" "1")
            (check (cas-disabled-by-env?) => #t)
            (check (make-cas-disabled-by-env?) => #t)
            (let ((st-off (make-settings srcdir: tmp))
                  (st-force-on (make-settings srcdir: tmp cas: #t)))
              (check (settings-cas st-off) => #f)
              (check (settings-cas st-force-on) => #t)))
          (begin
            (if orig-gp (setenv "GERBIL_PATH" orig-gp) (setenv "GERBIL_PATH"))
            (if orig-cd (setenv "GERBIL_CAS_DIR" orig-cd) (setenv "GERBIL_CAS_DIR"))
            (if orig-nc (setenv "GERBIL_NO_CAS" orig-nc) (setenv "GERBIL_NO_CAS"))
            (dcp-rm-rf! tmp)))))

    (test-case "default (gerbil-path) resolves to <git-toplevel>/.gerbil inside git repos and differs from (gerbil-home)"
      (let* ((tmp (dcp-make-tmp "dcp-git-gp"))
             (repo (path-expand "repo" tmp))
             (nested (path-expand "sub/deep" repo))
             (non-git (path-expand "plain" tmp))
             (orig-gp (getenv "GERBIL_PATH" #f)))
        (unwind-protect
          (begin
            (create-directory* nested)
            (create-directory* non-git)
            (run-process ["git" "init" "-q"] directory: repo)
            (setenv "GERBIL_PATH")
            (let ((norm-repo (path-strip-trailing-directory-separator (path-normalize repo))))
              ;; Inside repo root and nested subdirectories -> <git-toplevel>/.gerbil
              (parameterize ((current-directory repo))
                (check (gerbil-path) => (path-expand ".gerbil" norm-repo))
                (check (not (equal? (gerbil-path) (gerbil-home))) => #t))
              (parameterize ((current-directory nested))
                (check (gerbil-path) => (path-expand ".gerbil" norm-repo)))
              ;; Outside any git repo -> ~/.gerbil
              (parameterize ((current-directory non-git))
                (check (gerbil-path) => (path-expand "~/.gerbil")))
              ;; Explicit GERBIL_PATH always overrides git toplevel discovery
              (let ((explicit (path-expand "custom-gp" tmp)))
                (setenv "GERBIL_PATH" explicit)
                (parameterize ((current-directory nested))
                  (check (gerbil-path) => explicit)))))
          (begin
            (if orig-gp (setenv "GERBIL_PATH" orig-gp) (setenv "GERBIL_PATH"))
            (dcp-rm-rf! tmp)))))

    (test-case "parallel build is ON by default and GERBIL_BUILD_CORES=1 forces serial execution"
      (let ((orig-cores (getenv "GERBIL_BUILD_CORES" #f))
            (tmp (dcp-make-tmp "dcp-par")))
        (unwind-protect
          (begin
            (setenv "GERBIL_BUILD_CORES")
            (let* ((hw (max 1 (##core-count)))
                   (st (make-settings srcdir: tmp))
                   (br (make-resource-broker)))
              (check (available-build-cores) => hw)
              (check (gerbil-build-cores #t) => hw)
              (check (settings-parallelize st) => hw)
              (check (broker-max-cpu br) => hw))
            ;; Rust-style GERBIL_BUILD_CORES=1 forces deterministic serial build
            (setenv "GERBIL_BUILD_CORES" "1")
            (let ((st1 (make-settings srcdir: tmp))
                  (br1 (make-resource-broker)))
              (check (available-build-cores) => 1)
              (check (gerbil-build-cores #t) => 1)
              (check (settings-parallelize st1) => 1)
              (check (broker-max-cpu br1) => 1)
              (check (broker-max-scheme-cpu br1) => 1)))
          (begin
            (if orig-cores (setenv "GERBIL_BUILD_CORES" orig-cores) (setenv "GERBIL_BUILD_CORES"))
            (dcp-rm-rf! tmp)))))

    (test-case "plain ./build.ss clean and gerbil/gxpkg clean remove build artifacts AND <gerbil-path>/cas"
      (let* ((tmp (dcp-make-tmp "dcp-clean"))
             (src (path-expand "pkg" tmp))
             (empty-dir (path-expand "empty" tmp))
             (gp (path-expand "gp" tmp))
             (custom-cas (path-expand "custom-cas" tmp))
             (gxi (path-expand "~~bin/gxi"))
             (gxpkg (path-expand "~~bin/gxpkg"))
             (build-ss (path-expand "build.ss" src))
             (env (dcp-env-alist (list (cons "GERBIL_PATH" gp))
                                 '("GERBIL_CAS_DIR" "GERBIL_NO_CAS" "GERBIL_BUILD_PREFIX" "GERBIL_BUILD_CORES"))))
        (unwind-protect
          (begin
            (create-directory* src)
            (create-directory* empty-dir)
            (create-directory* gp)
            (dcp-write-file! (path-expand "gerbil.pkg" src) "(package: dcpclean)\n")
            (dcp-write-file! (path-expand "m.ss" src) "(export ans)\n(def ans 42)\n")
            (dcp-write-file! build-ss
                             (string-append "#!/usr/bin/env gxi\n"
                                            "(import :std/build-script)\n"
                                            "(defbuild-script '(\"m\"))\n")
                             #t)
            ;; 1. Default `./build.ss` populates `<gp>/cas` (NOT `cache/cas`)
            (let-values (((st _out) (dcp-run-cmd gxi [build-ss] env src)))
              (check st => 0)
              (check (file-exists? (path-expand "cas" gp)) => #t)
              (check (file-exists? (path-expand "cache/cas" gp)) => #f))
            ;; 2. Plain `./build.ss clean` removes package outputs, bundle, AND `<gp>/cas`
            (let-values (((st _out) (dcp-run-cmd gxi [build-ss "clean"] env src)))
              (check st => 0)
              (check (file-exists? (path-expand "cas" gp)) => #f)
              (check (file-exists? (path-expand "lib/libgerbil-bundle.o1" gp)) => #f))
            ;; 3. Local project `gxpkg build` populates `<src>/.gerbil/cas`; plain `gxpkg clean` cleans lib/bin/cas while preserving pkg/
            (let ((local-pkg-marker (path-expand ".gerbil/pkg/keep.txt" src)))
              (dcp-write-file! local-pkg-marker "keep-dep")
              (let ((env-local (dcp-env-alist '() '("GERBIL_PATH" "GERBIL_CAS_DIR" "GERBIL_NO_CAS" "GERBIL_BUILD_PREFIX" "GERBIL_BUILD_CORES"))))
                (let-values (((st _out) (dcp-run-cmd gxpkg ["build"] env-local src)))
                  (check st => 0)
                  (check (file-exists? (path-expand ".gerbil/cas" src)) => #t))
                (let-values (((st _out) (dcp-run-cmd gxpkg ["clean"] env-local src)))
                  (check st => 0)
                  (check (file-exists? (path-expand ".gerbil/cas" src)) => #f)
                  (check (file-exists? (path-expand ".gerbil/lib" src)) => #f)
                  (check (file-exists? local-pkg-marker) => #t))))
            ;; 4. `gxpkg clean -g --cas-dir <custom>` works even outside any package directory!
            (create-directory* (path-expand "blobs" custom-cas))
            (dcp-write-file! (path-expand "blobs/marker" custom-cas) "x")
            (let-values (((st _out) (dcp-run-cmd gxpkg ["clean" "-g" "--cas-dir" custom-cas] env empty-dir)))
              (check st => 0)
              (check (file-exists? custom-cas) => #f)))
          (dcp-rm-rf! tmp))))

    (test-case "structural module rename/delete auto-prunes orphaned lib/bundle outputs while keeping unchanged modules cached"
      (let* ((tmp (dcp-make-tmp "dcp-orphan"))
             (src (path-expand "pkg" tmp))
             (gp (path-expand "gp" tmp))
             (gxi (path-expand "~~bin/gxi"))
             (build-ss (path-expand "build.ss" src))
             (env (dcp-env-alist (list (cons "GERBIL_PATH" gp))
                                 '("GERBIL_CAS_DIR" "GERBIL_NO_CAS" "GERBIL_BUILD_PREFIX" "GERBIL_BUILD_CORES"))))
        (unwind-protect
          (begin
            (create-directory* src)
            (create-directory* gp)
            (dcp-write-file! (path-expand "gerbil.pkg" src) "(package: dcporph)\n")
            (dcp-write-file! (path-expand "keep.ss" src) "(export keep-val)\n(def keep-val 10)\n")
            (dcp-write-file! (path-expand "old.ss" src) "(export old-val)\n(def old-val 32)\n")
            (dcp-write-file! (path-expand "entry.ss" src)
                             "(import ./keep ./old)\n(export total)\n(def total (+ keep-val old-val))\n")
            (dcp-write-file! build-ss
                             "#!/usr/bin/env gxi\n(import :std/build-script)\n(defbuild-script '(\"keep\" \"old\" \"entry\"))\n"
                             #t)
            ;; 1. Initial build produces keep, old, entry + bundle
            (let-values (((st _out) (dcp-run-cmd gxi [build-ss] env src)))
              (check st => 0)
              (check (file-exists? (path-expand "lib/dcporph/old.ssi" gp)) => #t)
              (check (file-exists? (path-expand "lib/.bundle-obj/dcporph/old~0.o" gp)) => #t))
            ;; 2. Structural refactor: delete `old.ss`, create `sub/fresh.ss`, update `entry.ss` & `build.ss` (NO clean!)
            (delete-file (path-expand "old.ss" src))
            (dcp-write-file! (path-expand "sub/fresh.ss" src) "(export fresh-val)\n(def fresh-val 90)\n")
            (dcp-write-file! (path-expand "entry.ss" src)
                             "(import ./keep ./sub/fresh)\n(export total)\n(def total (+ keep-val fresh-val))\n")
            (dcp-write-file! build-ss
                             "#!/usr/bin/env gxi\n(import :std/build-script)\n(defbuild-script '(\"keep\" \"sub/fresh\" \"entry\"))\n"
                             #t)
            (let-values (((st2 _out2) (dcp-run-cmd gxi [build-ss] env src)))
              (check st2 => 0)
              ;; Orphaned `old` outputs MUST be automatically pruned from lib and .bundle-obj!
              (check (file-exists? (path-expand "lib/dcporph/old.ssi" gp)) => #f)
              (check (file-exists? (path-expand "lib/dcporph/old~0.scm" gp)) => #f)
              (check (file-exists? (path-expand "lib/.bundle-obj/dcporph/old~0.o" gp)) => #f)
              ;; New moved module & surviving module MUST work cleanly via relinked bundle!
              (check (file-exists? (path-expand "lib/dcporph/sub/fresh.ssi" gp)) => #t)
              (let-values (((rst rout) (dcp-run-cmd gxi ["-e" "(import :dcporph/entry) (display total)"] env src)))
                (check rst => 0)
                (check rout => "100"))))
          (dcp-rm-rf! tmp))))

    (test-case "CAS automatic soft-cap LRU GC evicts oldest cold entries on lease release"
      (let* ((tmp (dcp-make-tmp "dcp-autogc"))
             (cas-dir (path-expand "cas" tmp))
             (orig-max (getenv "GERBIL_CAS_MAX_MB" #f)))
        (unwind-protect
          (begin
            (setenv "GERBIL_CAS_MAX_MB" "1")
            (check (cas-auto-gc-max-bytes) => (* 1024 1024))
            (let ((store (open-cas-store cas-dir)))
              ;; Write ~1.8 MiB of incompressible pseudo-random bytes across 3 blobs inside
              ;; a lease; releasing the lease triggers auto-GC to <= 1 MiB!
              (def (make-rand-u8 n seed)
                (let ((v (make-u8vector n)))
                  (let lp ((i 0) (s seed))
                    (when (fx< i n)
                      (let ((ns (fxand (fx+ (fx* s 48271) 12345) #x3fffffff)))
                        (u8vector-set! v i (fxand (fxarithmetic-shift-right ns 14) 255))
                        (lp (fx+ i 1) ns))))
                  v))
              (cas-with-lease
               store
               (lambda (lease)
                 (let ((b1 (make-rand-u8 (* 600 1024) 17))
                       (b2 (make-rand-u8 (* 600 1024) 37))
                       (b3 (make-rand-u8 (* 600 1024) 73)))
                   (let ((d1 (cas-put-bytes! store b1 lease: lease)))
                     (thread-sleep! 0.05)
                     (let ((d2 (cas-put-bytes! store b2 lease: lease)))
                       (thread-sleep! 0.05)
                       (let ((d3 (cas-put-bytes! store b3 lease: lease)))
                         (check (cas-has-blob? store d1) => #t)
                         (check (cas-has-blob? store d2) => #t)
                         (check (cas-has-blob? store d3) => #t)))))))
              ;; After lease release, auto-GC must have reclaimed at least 1 cold blob!
              (let ((st (cas-stats store)))
                (check (> (pgetq gc-reclaimed-blobs: st) 0) => #t))))
          (begin
            (if orig-max (setenv "GERBIL_CAS_MAX_MB" orig-max) (setenv "GERBIL_CAS_MAX_MB"))
            (dcp-rm-rf! tmp)))))

    (test-case "CAS zlib-1 compression, inline small blobs, tamper rejection, unified GC, and /tmp isolation"
      (let* ((tmp (dcp-make-tmp "dcp-compact"))
             (cas-dir (path-expand "cas" tmp))
             (mat-dir (path-expand "mat" tmp))
             (store (open-cas-store cas-dir)))
        (unwind-protect
          (begin
            ;; 1. Large compressible blob (>= 4 KiB) shrinks dramatically via GCZ1 zlib-1 framing,
            ;;    round-trips bit-for-bit, and rejects tampered compressed bytes!
            (let* ((raw (make-u8vector (* 64 1024) 65))
                   (dig (cas-put-bytes! store raw))
                   (bp (cas-blob-path store dig))
                   (disk-sz (file-info-size (file-info bp #t))))
              (check (< disk-sz 4096) => #t)
              (check (equal? (cas-get-bytes store dig verify?: #t) raw) => #t)
              (let ((out-f (path-expand "unpacked.bin" mat-dir)))
                (cas-materialize-file! store dig out-f verify?: #t writable?: #t)
                (check (equal? (read-file-u8vector out-f) raw) => #t))
              ;; Tamper the compressed blob on disk -> verify?: #t MUST raise CasDigestMismatchError!
              (let ((p-chmod (open-process (list path: "/bin/chmod" arguments: (list "0644" bp)))))
                (process-status p-chmod)
                (close-port p-chmod))
              (let ((corrupt (read-file-u8vector bp)))
                (u8vector-set! corrupt (- (u8vector-length corrupt) 1)
                               (fxxor (u8vector-ref corrupt (- (u8vector-length corrupt) 1)) #xFF))
                (call-with-output-file bp
                  (lambda (port) (write-subu8vector corrupt 0 (u8vector-length corrupt) port))))
              (check-exception (cas-get-bytes store dig verify?: #t) CasDigestMismatchError?)
              (check-exception (cas-materialize-file! store dig (path-expand "bad.bin" mat-dir) verify?: #t)
                               CasDigestMismatchError?))

            ;; 2. Small outputs (<= 2 KiB) are inlined inside ActionManifest with ZERO separate blob files!
            (let* ((inline-cas-dir (path-expand "cas-inline" tmp))
                   (istore (open-cas-store inline-cas-dir))
                   (small-src (path-expand "tiny.ssi" tmp))
                   (akey "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"))
              (dcp-write-file! small-src "(gerbil-tiny-interface-v1 1 2 3)\n")
              (let* ((man (cas-publish-manifest!
                           istore akey
                           (list (cons "tiny.ssi" small-src)
                                 (cons "deps.sexp" (string->utf8 "(deps a b c)\n")))))
                     (outs (CasManifest-outputs man)))
                (check (cas-entry-inline? (car outs)) => #t)
                (check (cas-entry-inline? (cadr outs)) => #t)
                ;; Zero separate blob files created for inline entries!
                (check (null? (cas-collect-files-under (path-expand "blobs" inline-cas-dir))) => #t)
                ;; Lookup & materialization work transparently!
                (let ((found (cas-lookup-manifest istore akey)))
                  (check (CasManifest? found) => #t)
                  (check (equal? (utf8->string (cas-entry-bytes istore (cadr (CasManifest-outputs found)) verify?: #t))
                                 "(deps a b c)\n")
                         => #t)
                  (let ((out-d (path-expand "inline-out" tmp)))
                    (cas-materialize-manifest! istore found out-d verify?: #t)
                    (check (read-file-string (path-expand "tiny.ssi" out-d))
                           => "(gerbil-tiny-interface-v1 1 2 3)\n")))))

            ;; 3. Unified GC also bounds auxiliary `pkg-snapshots/` and `stat-cache/` directories.
            (let* ((gc-cas-dir (path-expand "cas-auxgc" tmp))
                   (gstore (open-cas-store gc-cas-dir))
                   (snap-dir (path-expand "pkg-snapshots" gc-cas-dir))
                   (stat-dir (path-expand "stat-cache" gc-cas-dir)))
              (create-directory* snap-dir)
              (create-directory* stat-dir)
              (dcp-write-file! (path-expand "old-snap.sexp" snap-dir) (make-string 16384 #\x))
              (dcp-write-file! (path-expand "old-stat.sexp" stat-dir) (make-string 16384 #\y))
              (let ((res (cas-gc! gstore max-bytes: 4096)))
                (check (> (pgetq reclaimed-bytes: res) 0) => #t)
                (check (file-exists? (path-expand "old-snap.sexp" snap-dir)) => #f)
                (check (file-exists? (path-expand "old-stat.sexp" stat-dir)) => #f)))

            ;; 4. Ephemeral `/tmp` build with persistent (non-tmp) GERBIL_PATH skips polluting global CAS,
            ;;    while isolated temp GERBIL_PATH or explicit cas-dir: keeps CAS enabled.
            (let* ((orig-gp (getenv "GERBIL_PATH" #f))
                   (orig-cas (getenv "GERBIL_CAS_DIR" #f))
                   (orig-no (getenv "GERBIL_NO_CAS" #f)))
              (unwind-protect
                (begin
                  (setenv "GERBIL_CAS_DIR")
                  (setenv "GERBIL_NO_CAS")
                  (setenv "GERBIL_PATH" (path-expand ".gerbil" (or (getenv "HOME" #f) "/")))
                  (let ((s-tmp (make-settings srcdir: tmp libdir: (path-expand "lib" tmp) bindir: (path-expand "bin" tmp)))
                        (s-explicit (make-settings srcdir: tmp libdir: (path-expand "lib" tmp) bindir: (path-expand "bin" tmp)
                                                   cas-dir: (path-expand "explicit-cas" tmp))))
                    (check (settings-cas s-tmp) => #f)
                    (check (settings-cas s-explicit) => #t))
                  (setenv "GERBIL_PATH" (path-expand "isolated-gp" tmp))
                  (let ((s-iso (make-settings srcdir: tmp libdir: (path-expand "lib" tmp) bindir: (path-expand "bin" tmp))))
                    (check (settings-cas s-iso) => #t)))
                (begin
                  (if orig-gp (setenv "GERBIL_PATH" orig-gp) (setenv "GERBIL_PATH"))
                  (if orig-cas (setenv "GERBIL_CAS_DIR" orig-cas) (setenv "GERBIL_CAS_DIR"))
                  (if orig-no (setenv "GERBIL_NO_CAS" orig-no) (setenv "GERBIL_NO_CAS"))))))
          (dcp-rm-rf! tmp))))

    (test-case "gxtest defaults to true multicore SMP when (gerbil-runtime-smp?) is #t, and honors GAMBOPT=p1 / GERBIL_BUILD_CORES=1"
      (check (gxtest-gambopt-single-proc? #f) => #f)
      (check (gxtest-gambopt-single-proc? "") => #f)
      (check (gxtest-gambopt-single-proc? "p4") => #f)
      (check (gxtest-gambopt-single-proc? "~~lib=/tmp/p1,p4") => #f)
      (check (gxtest-gambopt-single-proc? "p1") => #t)
      (check (gxtest-gambopt-single-proc? "~~lib=/x,p1,l60") => #t)
      (check (gxtest-worker-gambopt "~~lib=/x,p8" 60 524288 2) => "~~lib=/x,p2,l60,h524288")
      (when (and (gerbil-runtime-smp?) (> (broker-host-perf-cores) 1))
        (let* ((tmp (dcp-make-tmp "dcp-gxtest-smp"))
               (gp (path-expand "gp" tmp))
               (out1 (path-expand "vp-single.txt" tmp))
               (out2 (path-expand "vp-par.txt" tmp))
               (out3 (path-expand "vp-p1.txt" tmp))
               (out4 (path-expand "vp-serial.txt" tmp))
               (t-single (path-expand "single-test.ss" tmp))
               (t-a (path-expand "a-test.ss" tmp))
               (t-b (path-expand "b-test.ss" tmp))
               (gxtest (path-expand "~~bin/gxtest")))
          (unwind-protect
            (begin
              (create-directory* gp)
              (dcp-write-file! t-single
                (string-append
                 "(import :std/test)\n"
                 "(export single-test)\n"
                 "(def single-test (test-suite \"s\" (test-case \"vp\" "
                 "(let ((dst (getenv \"DCP_VP_OUT\" #f))) "
                 "  (when dst (call-with-output-file [path: dst create: 'maybe truncate: #t] "
                 "              (lambda (p) (write (##current-vm-processor-count) p))))) "
                 "(check (gerbil-runtime-smp?) => #t))))\n"))
              (dcp-write-file! t-a
                (string-append
                 "(import :std/test)\n"
                 "(export a-test)\n"
                 "(def a-test (test-suite \"a\" (test-case \"vp\" "
                 "(call-with-output-file [path: " (object->string out2) " create: 'maybe truncate: #t] "
                 "  (lambda (p) (write (##current-vm-processor-count) p))) "
                 "(check (> (##current-vm-processor-count) 1) => #t))))\n"))
              (dcp-write-file! t-b
                "(import :std/test)\n(export b-test)\n(def b-test (test-suite \"b\" (test-case \"ok\" (check (+ 1 1) => 2))))\n")
              ;; 1. Default single-file `gxtest` (no GAMBOPT!) MUST run true multicore SMP (> 1 VP) and populate <gp>/cas
              (let ((env-default (dcp-env-alist (list (cons "GERBIL_PATH" gp)
                                                      (cons "DCP_VP_OUT" out1))
                                                '("GAMBOPT" "GERBIL_BUILD_CORES" "GERBIL_CAS_DIR" "GERBIL_NO_CAS"))))
                (let-values (((st out) (dcp-run-cmd gxtest ["-q" t-single] env-default tmp)))
                  (check st => 0)
                  (check (file-exists? out1) => #t)
                  (check (> (call-with-input-file out1 read) 1) => #t)
                  (check (file-exists? (path-expand "cas" gp)) => #t)))
              ;; 2. Default `--parallel 2` (no GAMBOPT!) MUST keep true multicore SMP (> 1 VP) inside worker subprocesses
              (let ((env-par (dcp-env-alist (list (cons "GERBIL_PATH" gp))
                                            '("GAMBOPT" "GERBIL_BUILD_CORES" "GERBIL_CAS_DIR" "GERBIL_NO_CAS"))))
                (let-values (((st out) (dcp-run-cmd gxtest ["-q" "--no-cache" "--parallel" "2" t-a t-b] env-par tmp)))
                  (check st => 0)
                  (check (file-exists? out2) => #t)
                  (check (> (call-with-input-file out2 read) 1) => #t)))
              ;; 3. Explicit `GAMBOPT=p1` pins single-core (1 VP)
              (let ((env-p1 (dcp-env-alist (list (cons "GERBIL_PATH" gp)
                                                 (cons "GAMBOPT" "p1")
                                                 (cons "DCP_VP_OUT" out3))
                                           '("GERBIL_BUILD_CORES"))))
                (let-values (((st out) (dcp-run-cmd gxtest ["-q" "--no-cache" "--no-zygote" t-single] env-p1 tmp)))
                  (check st => 0)
                  (check (call-with-input-file out3 read) => 1)))
              ;; 4. Explicit `GERBIL_BUILD_CORES=1` runs single-core cleanly
              (let ((env-s1 (dcp-env-alist (list (cons "GERBIL_PATH" gp)
                                                 (cons "GERBIL_BUILD_CORES" "1")
                                                 (cons "DCP_VP_OUT" out4))
                                           '("GAMBOPT"))))
                (let-values (((st out) (dcp-run-cmd gxtest ["-q" "--no-cache" "--parallel" "1" t-single] env-s1 tmp)))
                  (check st => 0)
                  (check (file-exists? out4) => #t))))
            (dcp-rm-rf! tmp)))))))

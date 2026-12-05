;;; -*- Gerbil -*-
;;; SMP Verification Test Suite (Model 45):
;;;   1. Deterministic `manifest.lock` extending upstream's `manifest.ss` family:
;;;      - Exact commit SHA pinning even after remote repo advances HEAD (`inv_LockedCheckoutMatchesExactCommit`);
;;;      - Zero-network-RTT warm locked install skips git fetch/pull (`inv_LockedLocalCommitSkipsNetworkFetch`);
;;;      - `--frozen` CI mode rejects missing lockfile, undeclared dep, and local SHA drift (`inv_FrozenFailsOnMissingOrDriftedLock`);
;;;      - Explicit `gxpkg deps -u` advances & atomically refreshes `manifest.lock` (`inv_LockfileAtomicNoTornRead`).
;;;   2. Watch-Safe `manifest.ss` & Unified `gerbil build`:
;;;      - Repeated `gxpkg build` leaves `manifest.ss` mtime strictly untouched (`inv_ManifestWriteIfChangedNoWatchStorm`);
;;;      - Unified `gxpkg build` auto-attaches to live `WorkspaceDaemon` via `(ping)` + `(build)` RPC;
;;;      - `--no-daemon` / `--no-cas` overrides strictly bypass daemon (`inv_BuildOverrideBypassesDaemon`);
;;;      - Stale dead `daemon.endpoint` falls back cleanly to in-process compiler-graph CAS (`inv_BuildAutoAttachProbesLiveness`);
;;;      - Custom dynamic `build.ss` falls back cleanly to subprocess execution.

(import :std/test
        :std/list/plist
        :std/misc/process
        :std/misc/ports
        :std/os/pid
        :std/make/vfs
        :std/make/cas
        :std/make/daemon)
(export deterministic-manifest-lock-and-attach-test)

(def (dml-write-file! path content (exec? #f))
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p)))
  (when exec?
    (run-process ["chmod" "+x" path] coprocess: void)))

(def (dml-make-tmp-root tag)
  (let* ((base (getenv "TMPDIR" "/tmp"))
         (dir (vfs-canonicalize-path
               (path-expand
                (string-append "gerbil-dml-" tag "-"
                               (number->string (getpid)) "-"
                               (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                base))))
    (create-directory* dir)
    dir))

(def (dml-init-git-repo! dir)
  (run-process ["git" "init" "-q" "-b" "main"] directory: dir coprocess: void)
  (run-process ["git" "config" "user.email" "test@gerbil.local"] directory: dir coprocess: void)
  (run-process ["git" "config" "user.name" "Gerbil Test"] directory: dir coprocess: void)
  (run-process ["git" "add" "."] directory: dir coprocess: void)
  (run-process ["git" "commit" "-q" "-m" "init"] directory: dir coprocess: void))

(def (dml-git-head dir)
  (run-process ["git" "rev-parse" "HEAD"] directory: dir coprocess: read-line))

(def (dml-gxpkg-bin)
  (let* ((gh (getenv "GERBIL_HOME" #f))
         (cand (and gh (path-expand "bin/gxpkg" gh))))
    (if (and cand (file-exists? cand))
      cand
      (path-expand "~~bin/gxpkg"))))

(def (dml-run-gxpkg dir env-vars args)
  (let ((cmd (cons (dml-gxpkg-bin) args)))
    (run-process cmd
                 directory: dir
                 environment: env-vars
                 stderr-redirection: #t
                 coprocess: read-all-as-string
                 check-status: #f)))

(def (dml-run-gxpkg-status dir env-vars args)
  (let* ((cmd (cons (dml-gxpkg-bin) args))
         (out #f)
         (st (with-catch
              (lambda (_) 1)
              (lambda ()
                (let ((p (open-process
                          [path: (car cmd)
                           arguments: (cdr cmd)
                           directory: dir
                           environment: env-vars
                           stderr-redirection: #t])))
                  (set! out (read-all-as-string p))
                  (let ((status (process-status p)))
                    (close-port p)
                    status))))))
    (values st (or out ""))))

(def (dml-make-env gerbil-path-val)
  (let ((path-val (getenv "PATH" "/usr/bin:/bin"))
        (home-val (getenv "HOME" "/tmp"))
        (gh-val   (getenv "GERBIL_HOME" #f))
        (cores    (getenv "GERBIL_BUILD_CORES" #f)))
    (append
     (list (string-append "PATH=" path-val)
           (string-append "HOME=" home-val)
           (string-append "GERBIL_PATH=" gerbil-path-val))
     (if gh-val (list (string-append "GERBIL_HOME=" gh-val)) '())
     (if cores (list (string-append "GERBIL_BUILD_CORES=" cores)) '()))))

(def deterministic-manifest-lock-and-attach-test
  (test-suite "Deterministic manifest.lock, Watch-Safe manifest.ss & Unified gerbil build Auto-Attach"

    ;; ------------------------------------------------------------------------
    ;; Test 1: Deterministic `manifest.lock` & `--frozen` CI Mode (Model 45)
    (test-case "manifest.lock exact commit pinning, zero-network warm install & --frozen drift rejection"
      (let* ((root   (dml-make-tmp-root "lock"))
             (repos  (path-expand "repos" root))
             (r-base (path-expand "dep-base" repos))
             (r-mid  (path-expand "dep-mid" repos))
             (r-ext  (path-expand "dep-extra" repos))
             (spec-base (string-append "local" r-base))
             (spec-mid  (string-append "local" r-mid))
             (spec-ext  (string-append "local" r-ext))
             (cas-dir   (path-expand "shared-cas" root))
             (proj-a    (path-expand "proj-a" root))
             (proj-b    (path-expand "proj-b" root))
             (proj-c    (path-expand "proj-c" root)))
        (unwind-protect
          (begin
            ;; Create 3 real local Git dependency repos
            (dml-write-file! (path-expand "gerbil.pkg" r-base) "(package: dmlbase)\n")
            (dml-write-file! (path-expand "build.ss" r-base)
                             "#!/usr/bin/env gxi\n(import :std/build-script)\n(defbuild-script '(\"val\"))\n" #t)
            (dml-write-file! (path-expand "val.ss" r-base)
                             "(export base-val)\n(def (base-val) 10)\n")
            (dml-init-git-repo! r-base)

            (dml-write-file! (path-expand "gerbil.pkg" r-mid)
                             (string-append "(package: dmlmid depend: (\"" spec-base "\"))\n"))
            (dml-write-file! (path-expand "build.ss" r-mid)
                             "#!/usr/bin/env gxi\n(import :std/build-script)\n(defbuild-script '(\"mid\"))\n" #t)
            (dml-write-file! (path-expand "mid.ss" r-mid)
                             "(import :dmlbase/val)\n(export mid-val)\n(def (mid-val) (+ (base-val) 5))\n")
            (dml-init-git-repo! r-mid)

            (dml-write-file! (path-expand "gerbil.pkg" r-ext) "(package: dmlext)\n")
            (dml-write-file! (path-expand "build.ss" r-ext)
                             "#!/usr/bin/env gxi\n(import :std/build-script)\n(defbuild-script '(\"ext\"))\n" #t)
            (dml-write-file! (path-expand "ext.ss" r-ext)
                             "(export ext-val)\n(def (ext-val) 7)\n")
            (dml-init-git-repo! r-ext)

            (let ((sha-base-1 (dml-git-head r-base))
                  (sha-mid-1  (dml-git-head r-mid))
                  (env-a (dml-make-env (path-expand ".gerbil" proj-a)))
                  (env-b (dml-make-env (path-expand ".gerbil" proj-b)))
                  (env-c (dml-make-env (path-expand ".gerbil" proj-c))))
              ;; 1a. Project A initial `gxpkg deps -i` creates `manifest.lock`
              (dml-write-file! (path-expand "gerbil.pkg" proj-a)
                               (string-append "(package: proja depend: (\"" spec-mid "\"))\n"))
              (let-values (((st out) (dml-run-gxpkg-status proj-a env-a
                                                           ["deps" "-i" "--no-tags" "--cas-dir" cas-dir])))
                (check st => 0)
                (check (file-exists? (path-expand "manifest.lock" proj-a)) => #t))

              (let ((lock-data (call-with-input-file (path-expand "manifest.lock" proj-a) read)))
                (check (car lock-data) => 'gerbil-manifest-lock-v1)
                (let ((e-base (assoc spec-base (cdr lock-data)))
                      (e-mid  (assoc spec-mid (cdr lock-data))))
                  (check (and e-base (pgetq commit: (cdr e-base))) => sha-base-1)
                  (check (and e-mid  (pgetq commit: (cdr e-mid)))  => sha-mid-1)))

              ;; 1b. Zero-network-RTT warm locked install (`inv_LockedLocalCommitSkipsNetworkFetch`):
              ;; Running `gxpkg deps -i --frozen` when local HEAD == locked SHA skips ALL git fetch/clone/pull!
              (let-values (((st out) (dml-run-gxpkg-status proj-a env-a
                                                           ["deps" "-i" "--frozen" "--no-tags" "--cas-dir" cas-dir])))
                (check st => 0)
                (check (not (string-contains out "... fetching ")) => #t)
                (check (not (string-contains out "... cloning ")) => #t)
                (check (not (string-contains out "... pulling")) => #t))

              ;; 1c. Advance remote `dep-base` to commit 2 (`sha-base-2`), then install into fresh Cold Project B
              ;; using Project A's `manifest.lock` -> MUST pin exact `sha-base-1` (`inv_LockedCheckoutMatchesExactCommit`)!
              (dml-write-file! (path-expand "val.ss" r-base)
                               "(export base-val)\n(def (base-val) 999)\n")
              (run-process ["git" "add" "."] directory: r-base coprocess: void)
              (run-process ["git" "commit" "-q" "-m" "v2"] directory: r-base coprocess: void)
              (let ((sha-base-2 (dml-git-head r-base)))
                (check (not (equal? sha-base-1 sha-base-2)) => #t)

                (dml-write-file! (path-expand "gerbil.pkg" proj-b)
                                 (string-append "(package: projb depend: (\"" spec-mid "\"))\n"))
                (dml-write-file! (path-expand "manifest.lock" proj-b)
                                 (read-file-string (path-expand "manifest.lock" proj-a)))
                (let-values (((st out) (dml-run-gxpkg-status proj-b env-b
                                                             ["deps" "-i" "--frozen" "--no-tags" "--cas-dir" cas-dir])))
                  (check st => 0)
                  (check (dml-git-head (path-expand spec-base (path-expand ".gerbil/pkg" proj-b))) => sha-base-1))

                ;; 1d. `--frozen` rejects missing lockfile (`inv_FrozenFailsOnMissingOrDriftedLock`)
                (dml-write-file! (path-expand "gerbil.pkg" proj-c)
                                 (string-append "(package: projc depend: (\"" spec-mid "\"))\n"))
                (let-values (((st out) (dml-run-gxpkg-status proj-c env-c
                                                             ["deps" "-i" "--frozen" "--no-tags" "--cas-dir" cas-dir])))
                  (check (not (= st 0)) => #t)
                  (check (not (not (string-contains out "manifest.lock"))) => #t))

                ;; 1e. `--frozen` rejects undeclared extra dep in `gerbil.pkg` not in `manifest.lock`
                (dml-write-file! (path-expand "gerbil.pkg" proj-b)
                                 (string-append "(package: projb depend: (\"" spec-mid "\" \"" spec-ext "\"))\n"))
                (let-values (((st out) (dml-run-gxpkg-status proj-b env-b
                                                             ["deps" "-i" "--frozen" "--no-tags" "--cas-dir" cas-dir])))
                  (check (not (= st 0)) => #t))
                ;; Restore proj-b gerbil.pkg
                (dml-write-file! (path-expand "gerbil.pkg" proj-b)
                                 (string-append "(package: projb depend: (\"" spec-mid "\"))\n"))

                ;; 1f. `--frozen` rejects local SHA drift (local checkout moved to sha-base-2 while lock pins sha-base-1)
                (let ((local-base (path-expand spec-base (path-expand ".gerbil/pkg" proj-b))))
                  (run-process ["git" "checkout" "-q" sha-base-2] directory: local-base coprocess: void)
                  (let-values (((st out) (dml-run-gxpkg-status proj-b env-b
                                                               ["deps" "-i" "--frozen" "--no-tags" "--cas-dir" cas-dir])))
                    (check (not (= st 0)) => #t)
                    ;; Zero mutation: local checkout was NOT silently rewritten!
                    (check (dml-git-head local-base) => sha-base-2)))

                ;; 1g. Explicit `gxpkg deps -u` advances dep-base to sha-base-2 and refreshes `manifest.lock`
                (let-values (((st out) (dml-run-gxpkg-status proj-a env-a
                                                             ["deps" "-u" "--no-tags" "--cas-dir" cas-dir spec-base])))
                  (check st => 0)
                  (let* ((lock2 (call-with-input-file (path-expand "manifest.lock" proj-a) read))
                         (e-base (assoc spec-base (cdr lock2))))
                    (check (and e-base (pgetq commit: (cdr e-base))) => sha-base-2))))))
          (when (file-exists? root) (delete-file-or-directory root #t)))))

    ;; ------------------------------------------------------------------------
    ;; Test 2: Watch-Safe `manifest.ss` + Unified `gerbil build` Daemon Auto-Attach & Fallbacks
    (test-case "Watch-safe manifest.ss, unified gxpkg build daemon auto-attach, override bypass & fallbacks"
      (let* ((root    (dml-make-tmp-root "build"))
             (proj    (path-expand "app-static" root))
             (proj-dy (path-expand "app-dynamic" root))
             (cas-dir (path-expand "cas" root))
             (gpath   (path-expand ".gerbil" proj))
             (libdir  (path-expand "lib" gpath))
             (sdir    (path-expand "daemon" gpath))
             (env-p   (dml-make-env gpath)))
        (unwind-protect
          (begin
            ;; Static defbuild-script project
            (dml-write-file! (path-expand "gerbil.pkg" proj) "(package: dmlapp)\n")
            (dml-write-file! (path-expand "build.ss" proj)
                             "#!/usr/bin/env gxi\n(import :std/build-script)\n(defbuild-script '(\"lib\"))\n" #t)
            (dml-write-file! (path-expand "lib.ss" proj)
                             "(export app-double)\n(def (app-double x) (+ x x))\n")

            ;; 2a. First `gxpkg build` runs in-process compiler-graph CAS build by default!
            (let-values (((st out) (dml-run-gxpkg-status proj env-p ["build" "--cas-dir" cas-dir])))
              (check st => 0)
              (check (file-exists? (path-expand "manifest.ss" proj)) => #t)
              (check (file-exists? (path-expand "dmlapp/lib.ssi" libdir)) => #t))

            ;; 2b. Watch-safe `manifest.ss`: repeated `gxpkg build` leaves mtime strictly unchanged!
            (let* ((mf (path-expand "manifest.ss" proj))
                   (mt1 (time->seconds (file-info-last-modification-time (file-info mf)))))
              (thread-sleep! 0.05)
              (let-values (((st out) (dml-run-gxpkg-status proj env-p ["build" "--cas-dir" cas-dir])))
                (check st => 0)
                (let ((mt2 (time->seconds (file-info-last-modification-time (file-info mf)))))
                  (check (= mt1 mt2) => #t))))

            ;; 2c. Live WorkspaceDaemon auto-attach + `--no-daemon`/`--no-cas` override bypass!
            (let* ((cas (open-cas-store cas-dir))
                   (d (open-workspace-daemon
                       workspace-root: proj
                       srcdir: proj
                       libdir: libdir
                       state-dir: sdir
                       module-specs: '("lib")
                       cas: cas)))
              (unwind-protect
                (begin
                  (workspace-daemon-start-rpc! d)
                  ;; Default `gxpkg build` auto-attaches to live daemon!
                  (let-values (((st out) (dml-run-gxpkg-status proj env-p ["build"])))
                    (check st => 0)
                    (check (not (not (string-contains out "[daemon] built"))) => #t))
                  ;; `--no-daemon` strictly bypasses daemon (`inv_BuildOverrideBypassesDaemon`)!
                  (let-values (((st out) (dml-run-gxpkg-status proj env-p ["build" "--no-daemon" "--cas-dir" cas-dir])))
                    (check st => 0)
                    (check (not (string-contains out "[daemon] built")) => #t))
                  ;; `--no-cas` strictly bypasses daemon (`inv_BuildOverrideBypassesDaemon`)!
                  (let-values (((st out) (dml-run-gxpkg-status proj env-p ["build" "--no-cas"])))
                    (check st => 0)
                    (check (not (string-contains out "[daemon] built")) => #t)))
                (workspace-daemon-stop! d)))

            ;; 2d. Stale dead `daemon.endpoint` falls back cleanly (`inv_BuildAutoAttachProbesLiveness`)!
            (dml-write-file! (path-expand "daemon.endpoint" sdir)
                             "(gerbil-daemon-v1 999999 1 \"dead\")\n")
            (let-values (((st out) (dml-run-gxpkg-status proj env-p ["build"])))
              (check st => 0)
              (check (not (string-contains out "[daemon] built")) => #t))

            ;; 2e. Dynamic custom `build.ss` falls back cleanly to subprocess execution!
            (let ((env-dy (dml-make-env (path-expand ".gerbil" proj-dy))))
              (dml-write-file! (path-expand "gerbil.pkg" proj-dy) "(package: dmldyn)\n")
              (dml-write-file! (path-expand "dyn.ss" proj-dy) "(export d)\n(def d 1)\n")
              (dml-write-file! (path-expand "build.ss" proj-dy)
                               (string-append
                                "#!/usr/bin/env gxi\n"
                                "(import :std/build-script)\n"
                                "(call-with-output-file \"dynamic-marker.txt\" (lambda (p) (display \"ran\" p)))\n"
                                "(defbuild-script '(\"dyn\"))\n")
                               #t)
              (let-values (((st out) (dml-run-gxpkg-status proj-dy env-dy ["build" "--cas-dir" cas-dir])))
                (check st => 0)
                (check (file-exists? (path-expand "dynamic-marker.txt" proj-dy)) => #t))))
          (when (file-exists? root) (delete-file-or-directory root #t)))))))

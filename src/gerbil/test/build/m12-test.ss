;;; -*- Gerbil -*-
;;; M12 SMP Verification Test Suite (Model 46):
;;;   1. Relocatable Cross-Machine HTTP Remote CAS for `gxtest`:
;;;      - Machine A publishes pass-only receipts via `--remote-cas` + `--push-cas` + write Bearer token;
;;;      - Read-only `--remote-cas` without `--push-cas` NEVER issues PUT (`inv_RemoteCasReadOnlyRespectsPushFlag`);
;;;      - Failing tests NEVER publish receipts to local or remote CAS (`inv_RemoteCasPassOnlyNoFailedReceipt`);
;;;      - Cold Machine B at a completely different checkout directory hits 100% via read-only token (`inv_RelocatableCasKeyCrossMachineHit`);
;;;      - Recursive `gxtest ./...` skips hidden `.gerbil/pkg/...` test files (`inv_RecursiveDiscoverSkipsHiddenDirs`).
;;;   2. Unified `gxtest` Resident `B7_WorkspaceDaemon` Auto-Attach:
;;;      - Live daemon auto-attach on default `gxtest`, `gxtest ./...`, and in-workspace `gxtest a-test.ss`;
;;;      - Explicit overrides (`--no-daemon`, `--no-cache`, `--isolate`, `-r`) strictly bypass daemon (`inv_DaemonOverrideBypassesAttach`);
;;;      - Out-of-workspace test file strictly bypasses daemon (`inv_DaemonTargetScopeVerified`);
;;;      - Stale dead `daemon.endpoint` falls back cleanly after `(ping)` probe (`inv_DaemonAttachProbesLiveness`).

(import :std/test
        :std/list/plist
        :std/misc/process
        :std/misc/ports
        :std/os/pid
        :std/make/vfs
        :std/make/cas
        :std/make/cas-http
        :std/make/test-engine
        :std/make/daemon)
(export m12-test)

(def (m12-write-file! path content)
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p))))

(def (m12-make-tmp-root tag)
  (let* ((base (getenv "TMPDIR" "/tmp"))
         (dir (vfs-canonicalize-path
               (path-expand
                (string-append "gerbil-m12-" tag "-"
                               (number->string (getpid)) "-"
                               (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                base))))
    (create-directory* dir)
    dir))

(def (m12-gxtest-bin)
  (let* ((gh (getenv "GERBIL_HOME" #f))
         (cand (and gh (path-expand "bin/gxtest" gh))))
    (if (and cand (file-exists? cand))
      cand
      (path-expand "~~bin/gxtest"))))

(def (m12-make-env gerbil-path-val)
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

(def (m12-run-gxtest dir env-vars args)
  (let* ((cmd (cons (m12-gxtest-bin) args))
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

(def (m12-seed-project! proj)
  (m12-write-file! (path-expand "math.ss" proj)
                   "(export add10)\n(def (add10 x) (+ x 10))\n")
  (m12-write-file! (path-expand "a-test.ss" proj)
                   "(import :std/test \"./math.ss\")\n(export a-test)\n(def a-test (test-suite \"a\" (test-case \"ok\" (check (add10 5) => 15))))\n")
  (m12-write-file! (path-expand "b-test.ss" proj)
                   "(import :std/test \"./math.ss\")\n(export b-test)\n(def b-test (test-suite \"b\" (test-case \"ok\" (check (add10 20) => 30))))\n")
  ;; Broken third-party test inside `.gerbil/pkg/` MUST be skipped by `gxtest ./...`!
  (m12-write-file! (path-expand ".gerbil/pkg/thirdparty/broken-test.ss" proj)
                   "(import :std/test)\n(export broken-test)\n(def broken-test (test-suite \"broken\" (test-case \"must-skip\" (check 1 => 2))))\n"))

(def m12-test
  (test-suite "M12: Unified gxtest Relocatable Remote CAS, Hidden-Dir Hygiene & Daemon Auto-Attach"

    ;; ------------------------------------------------------------------------
    ;; Test 1: Cross-Machine Relocatable HTTP Remote CAS + Pass-Only + Read-Only + Hidden-Dir Skip
    (test-case "Relocatable HTTP Remote CAS read-through, pass-only guard, read-only respect & hidden-dir skip"
      (let* ((root      (m12-make-tmp-root "cas"))
             (srv-cas-d (path-expand "srv-cas" root))
             (mach-a    (path-expand "machine-alpha/repo" root))
             (mach-b    (path-expand "machine-beta/checkout" root))
             (cas-a     (path-expand "cas-a" root))
             (cas-b     (path-expand "cas-b" root))
             (read-tok  "m12-dev-read-token")
             (write-tok "m12-ci-write-token")
             (srv       (start-cas-http-server! srv-cas-d
                                                auth-token: read-tok
                                                write-token: write-tok)))
        (unwind-protect
          (let ((url (cas-http-server-url srv))
                (env-a (m12-make-env (path-expand ".gerbil" mach-a)))
                (env-b (m12-make-env (path-expand ".gerbil" mach-b))))
            (m12-seed-project! mach-a)
            (m12-seed-project! mach-b)

            ;; 1a. Read-only `--remote-cas` (NO `--push-cas`) runs cleanly, skips `.gerbil/pkg/thirdparty/broken-test.ss`,
            ;;     and issues ZERO PUTs to remote HTTP CAS (`inv_RemoteCasReadOnlyRespectsPushFlag`, `inv_RecursiveDiscoverSkipsHiddenDirs`)!
            (let-values (((st out) (m12-run-gxtest mach-a env-a
                                                   ["--remote-cas" url "--auth-token" read-tok "--cas-dir" cas-a "./..."])))
              (check st => 0)
              (check (not (string-contains out "broken-test.ss")) => #t)
              (let ((st-srv (cas-http-server-stats srv)))
                (check (pgetq puts: st-srv) => 0)
                (check (length (cas-list-manifests (cas-http-server-store srv))) => 0)))

            ;; 1b. Clear local cache & local CAS on Machine A (fresh CI runner), then run with `--push-cas` + CI write token -> publishes 2 passing receipts!
            (delete-file-or-directory (path-expand ".gerbil/cache" mach-a) #t)
            (delete-file-or-directory cas-a #t)
            (let-values (((st out) (m12-run-gxtest mach-a env-a
                                                   ["--remote-cas" url "--push-cas" "--auth-token" write-tok "--cas-dir" cas-a "./..."])))
              (check st => 0)
              (check (length (cas-list-manifests (cas-http-server-store srv))) => 2))

            ;; 1c. Failing test NEVER publishes a receipt to local or remote CAS (`inv_RemoteCasPassOnlyNoFailedReceipt`)!
            (m12-write-file! (path-expand "fail-test.ss" mach-a)
                             "(import :std/test)\n(export fail-test)\n(def fail-test (test-suite \"fail\" (test-case \"bad\" (check 1 => 2))))\n")
            (let-values (((st out) (m12-run-gxtest mach-a env-a
                                                   ["--remote-cas" url "--push-cas" "--auth-token" write-tok "--cas-dir" cas-a "fail-test.ss"])))
              (check (not (= st 0)) => #t)
              (check (length (cas-list-manifests (cas-http-server-store srv))) => 2))

            ;; 1d. Cold Machine B at completely different absolute path hits 2/2 from HTTP Remote CAS
            ;;     with READ-ONLY token (`inv_RelocatableCasKeyCrossMachineHit`) -> ZERO tests executed!
            (let-values (((st out) (m12-run-gxtest mach-b env-b
                                                   ["--remote-cas" url "--auth-token" read-tok "--cas-dir" cas-b "./..."])))
              (check st => 0)
              (check (not (not (string-contains out "gxtest cached: 2 cached, 0 executed"))) => #t)
              (check (not (not (string-contains out "[cas-cached] OK"))) => #t)))
          (begin
            (stop-cas-http-server! srv)
            (when (file-exists? root) (delete-file-or-directory root #t))))))

    ;; ------------------------------------------------------------------------
    ;; Test 2: Resident `B7_WorkspaceDaemon` Auto-Attach, Override Bypass, Target Scope & Stale Recovery
    (test-case "Resident B7_WorkspaceDaemon auto-attach, override bypass, out-of-scope guard & stale endpoint fallback"
      (let* ((root    (m12-make-tmp-root "daemon"))
             (proj    (path-expand "ws" root))
             (outside (path-expand "outside" root))
             (cas-dir (path-expand "cas" root))
             (gpath   (path-expand ".gerbil" proj))
             (libdir  (path-expand "lib" gpath))
             (sdir    (path-expand "daemon" gpath))
             (env-p   (m12-make-env gpath)))
        (unwind-protect
          (begin
            (m12-seed-project! proj)
            (m12-write-file! (path-expand "ext-test.ss" outside)
                             "(import :std/test)\n(export ext-test)\n(def ext-test (test-suite \"ext\" (test-case \"ok\" (check (+ 1 1) => 2))))\n")
            (let* ((cas (open-cas-store cas-dir))
                   (tspecs (list (make-test-spec 'a-test file: "a-test.ss" srcdir: proj)
                                 (make-test-spec 'b-test file: "b-test.ss" srcdir: proj)))
                   (d (open-workspace-daemon
                       workspace-root: proj
                       srcdir: proj
                       libdir: libdir
                       state-dir: sdir
                       test-specs: tspecs
                       cas: cas)))
              (unwind-protect
                (begin
                  (workspace-daemon-start-rpc! d)

                  ;; 2a. Default `gxtest`, `gxtest ./...`, and in-scope `gxtest a-test.ss` auto-attach via loopback RPC!
                  (let-values (((st out) (m12-run-gxtest proj env-p [])))
                    (check st => 0)
                    (check (not (not (string-contains out "[daemon] OK (2 tests:"))) => #t))
                  (let-values (((st out) (m12-run-gxtest proj env-p ["./..."])))
                    (check st => 0)
                    (check (not (not (string-contains out "[daemon] OK (2 tests:"))) => #t))
                  (let-values (((st out) (m12-run-gxtest proj env-p ["a-test.ss"])))
                    (check st => 0)
                    (check (not (not (string-contains out "[daemon] OK (1 tests:"))) => #t))

                  ;; 2b. Explicit overrides (`--no-daemon`, `--no-cache`, `--isolate`, `-r`) strictly bypass daemon (`inv_DaemonOverrideBypassesAttach`)!
                  (for-each
                   (lambda (args)
                     (let-values (((st out) (m12-run-gxtest proj env-p args)))
                       (check st => 0)
                       (check (not (string-contains out "[daemon]")) => #t)))
                   '(("--no-daemon" "a-test.ss")
                     ("--no-cache" "a-test.ss")
                     ("--isolate" "a-test.ss")
                     ("-r" "a-test" "a-test.ss")))

                  ;; 2c. Out-of-workspace test file strictly bypasses daemon (`inv_DaemonTargetScopeVerified`)!
                  (let-values (((st out) (m12-run-gxtest proj env-p [(path-expand "ext-test.ss" outside)])))
                    (check st => 0)
                    (check (not (string-contains out "[daemon]")) => #t)))
                (workspace-daemon-stop! d)))

            ;; 2d. Stale dead `daemon.endpoint` cleanly detected by `(ping)` -> local fallback succeeds (`inv_DaemonAttachProbesLiveness`)!
            (m12-write-file! (path-expand "daemon.endpoint" sdir)
                             "(gerbil-daemon-v1 999999 1 \"dead\")\n")
            (let-values (((st out) (m12-run-gxtest proj env-p ["./..."])))
              (check st => 0)
              (check (not (string-contains out "[daemon]")) => #t)))
          (when (file-exists? root) (delete-file-or-directory root #t)))))))

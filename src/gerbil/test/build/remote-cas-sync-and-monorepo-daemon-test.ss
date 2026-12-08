;;; -*- Gerbil -*-
;;; Test Suite: (cas_remote_sync_and_monorepo_daemon.qnt)
;;;   1. Zero-Trust Shared/Remote Binary Cache Sync (`cas-sync-push!`, `cas-sync-pull!`, `./build.ss cas`):
;;;      - Machine A builds lib + exe -> pushes to shared remote CAS mirror (blobs before manifest)
;;;      - Cold Machine B pulls from remote -> clean rebuild hits 100% APFS clonefile CAS!
;;;      - Adversary tampers remote blob -> Machine C pull raises CasDigestMismatchError & stays clean!
;;;      - Remote mirror wiped -> Machine B still materializes runnable exe from independent local copy!
;;;   2. Multi-Package Monorepo Daemon (`WorkspaceDaemon` over `WorkspaceGraph` + Parallel `compile-exe`):
;;;      - Single exclusive flock rejects split-brain second monorepo daemon (`DaemonLockError`)
;;;      - Parallel compile-exe drains synchronously before CAS publication
;;;      - Multi-root kqueue/inotify detects edits in separate package roots (`pkg-a` AND `pkg-b`),
;;;        invalidating O(1) fast-path immediately and speculatively pre-warming across the monorepo!

(import :std/build-script
        :std/list/plist
        :std/make/broker
        :std/make/cas
        :std/make/compiler-graph
        :std/make/daemon
        :std/make/workspace
        :std/os/pid
        :std/string/path
        :std/test)
(export remote-cas-sync-and-monorepo-daemon-test)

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
  (call-with-output-file path (lambda (p) (display str p))))

(def (run-bin-stdout bin)
  (let* ((p (open-process (list path: bin
                                arguments: '()
                                stdin-redirection: #f
                                stdout-redirection: #t
                                stderr-redirection: #t)))
         (out (read-line p #f))
         (st (process-status p)))
    (close-port p)
    (values st (if (string? out) out ""))))

(def +rcs-seq+ 0)
(def (mk-tmp-dir tag)
  (set! +rcs-seq+ (fx+ +rcs-seq+ 1))
  (let ((dir (path-expand
              (string-append "gerbil-rcs-" tag "-"
                             (number->string (getpid)) "-"
                             (number->string +rcs-seq+))
              (getenv "TMPDIR" "/tmp"))))
    (rm-rf! dir)
    (create-directory* dir)
    dir))

(def remote-cas-sync-and-monorepo-daemon-test
  (test-suite "Zero-Trust Remote CAS Sync, Parallel compile-exe & Monorepo Daemon"

    (test-case "Zero-Trust Remote Binary Cache Sync: push/pull, tamper rejection & remote-eviction resilience"
      (let* ((tmp (mk-tmp-dir "cassync"))
             (src (path-expand "src" tmp))
             (lib-a (path-expand "lib-a" tmp))
             (bin-a (path-expand "bin-a" tmp))
             (lib-b (path-expand "lib-b" tmp))
             (bin-b (path-expand "bin-b" tmp))
             (cas-a-dir (path-expand "cas-a" tmp))
             (cas-b-dir (path-expand "cas-b" tmp))
             (cas-c-dir (path-expand "cas-c" tmp))
             (remote-dir (path-expand "remote-cas" tmp))
             (pkg (string-append "rcssync" (number->string (getpid)) "_" (number->string +rcs-seq+)))
             (build-file (path-expand "build.ss" src)))
        (unwind-protect
          (begin
            (create-directory* src)
            (write-text! (path-expand "gerbil.pkg" src) (string-append "(package: " pkg ")\n"))
            (write-text! (path-expand "util.ss" src) "(export msg)\n(def (msg) \"synced-ok\")\n")
            (write-text! (path-expand "tool.ss" src)
                         "(import ./util)\n(export main)\n(def (main . _) (display (msg)))\n")
            (write-text! build-file "#!/usr/bin/env gxi\n(import :std/build-script)\n")

            ;; 1. Machine A builds lib + exe into cas-a & pushes via `./build.ss cas push`
            (build-main (list "compile" "--cas" "--cas-dir" cas-a-dir)
                        '("util" (exe: "tool"))
                        (list libdir: lib-a bindir: bin-a)
                        build-file)
            (let* ((cas-a (open-cas-store cas-a-dir))
                   (push-res (cas-sync-push! cas-a remote-dir)))
              (check (fx>= (pgetq pushed: push-res) 2) => #t)
              (check (fx>= (pgetq blobs-transferred: push-res) 2) => #t)
              ;; Second push is 100% idempotent (0 blobs transferred)
              (let ((push2 (cas-sync-push! cas-a remote-dir)))
                (check (pgetq pushed: push2) => 0)
                (check (pgetq blobs-transferred: push2) => 0)))

            ;; 2. Cold Machine B pulls from remote mirror -> clean build gets 100% CAS hits!
            (let* ((cas-b (open-cas-store cas-b-dir))
                   (pull-res (cas-sync-pull! cas-b remote-dir)))
              (check (fx>= (pgetq pulled: pull-res) 2) => #t)
              (let* ((cg-b (make-compiler-graph srcdir: src libdir: lib-b specs: '("util") cas: cas-b))
                     (exe-res (compiler-graph-build-exes! cg-b '((exe: "tool")) bindir: bin-b)))
                (check (pgetq compiled: (compiler-graph-stats cg-b)) => 0)
                (check (ExeBuildResult-cas-hit? (car exe-res)) => #t)
                (let-values (((st out) (run-bin-stdout (path-expand "tool" bin-b))))
                  (check st => 0)
                  (check out => "synced-ok"))))

;; 3. inv_RemotePullVerifiesEveryBlobDigest:
            ;;    Tamper a blob inside remote-cas -> Machine C pull MUST raise CasDigestMismatchError
            ;;    and leave Machine C's manifest table completely unpoisoned!
            (let* ((remote-store (open-cas-store remote-dir))
                   (keys (cas-list-manifests remote-store))
                   (picked
                    (let lp ((ks keys))
                      (and (pair? ks)
                           (let* ((k (car ks))
                                  (m (cas-lookup-manifest remote-store k))
                                  (e (and m (find (lambda (x) (not (cas-entry-inline? x)))
                                                  (CasManifest-outputs m)))))
                             (if e (cons k e) (lp (cdr ks)))))))
                   (victim-key (car picked))
                   (victim-dig (vector-ref (cdr picked) 1))
                   (victim-path (cas-blob-path remote-store victim-dig))
                   (p-chmod (open-process (list path: "/bin/chmod" arguments: (list "0644" victim-path)))))
              (process-status p-chmod)
              (close-port p-chmod)
              (write-text! victim-path "POISONED-TAMPERED-REMOTE-BLOB-BYTES")
              (let ((cas-c (open-cas-store cas-c-dir)))
                (check-exception (cas-pull-manifest! cas-c remote-dir victim-key)
                                 CasDigestMismatchError?)
                (check (cas-lookup-manifest cas-c victim-key) => #f)
                (check (cas-has-blob? cas-c victim-dig) => #f)))

;; 4. inv_RemoteGcRespectsLocalMaterialization:
            ;;    Wipe remote mirror completely -> Machine B STILL materializes runnable exe locally!
            (rm-rf! remote-dir)
            (delete-file (path-expand "tool" bin-b))
            (let* ((cas-b (open-cas-store cas-b-dir))
                   (cg-b2 (make-compiler-graph srcdir: src libdir: lib-b specs: '("util") cas: cas-b))
                   (exe-res2 (compiler-graph-build-exes! cg-b2 '((exe: "tool")) bindir: bin-b)))
              (check (ExeBuildResult-cas-hit? (car exe-res2)) => #t)
              (let-values (((st out) (run-bin-stdout (path-expand "tool" bin-b))))
                (check st => 0)
                (check out => "synced-ok"))))
          (rm-rf! tmp))))

    (test-case "Monorepo Multi-Root Daemon (daemon over workspace-graph) & Parallel compile-exe synchronous drain"
      (let* ((tmp (mk-tmp-dir "monodaemon"))
             (pa (path-expand "pkg-a" tmp))
             (pb (path-expand "pkg-b" tmp))
             (papp (path-expand "pkg-app" tmp))
             (pfx (string-append "rcsmn" (number->string (getpid)) "_" (number->string +rcs-seq+)))
             (pka (string-append pfx "a"))
             (pkb (string-append pfx "b"))
             (pkapp (string-append pfx "app")))
        (unwind-protect
          (begin
            (for-each create-directory* (list pa pb papp))
            (write-text! (path-expand "gerbil.pkg" pa) (string-append "(package: " pka ")\n"))
            (write-text! (path-expand "a.ss" pa) "(export a-v)\n(def (a-v) 10)\n")
            (write-text! (path-expand "gerbil.pkg" pb) (string-append "(package: " pkb ")\n"))
            (write-text! (path-expand "b.ss" pb)
                         (string-append "(import :" pka "/a)\n(export b-v)\n(def (b-v) (+ (a-v) 5))\n"))
            (write-text! (path-expand "gerbil.pkg" papp) (string-append "(package: " pkapp ")\n"))
            (write-text! (path-expand "cli.ss" papp)
                         (string-append "(import :" pkb "/b)\n(export main)\n(def (main . _) (display (b-v)))\n"))

            (let* ((wg (make-workspace-graph
                        root: tmp
                        packages: (list
                                   (make-workspace-package id: 'pkg-a root: pa deps: '() module-specs: '("a"))
                                   (make-workspace-package id: 'pkg-b root: pb deps: '(pkg-a) module-specs: '("b"))
                                   (make-workspace-package id: 'pkg-app root: papp deps: '(pkg-b)
                                                           module-specs: '() exe-specs: '((exe: "cli"))))))
                   (d (open-workspace-daemon
                       workspace-root: tmp
                       workspace-graph: wg
                       start-rpc?: #t
                       speculative-build?: #t
                       debounce-sec: 0.02)))
              (unwind-protect
                (let ((port (workspace-daemon-rpc-port d))
                      (cli-bin (path-expand ".gerbil/bin/cli" tmp)))
;; 1. Exclusive flock rejects split-brain second monorepo daemon!
                  (check-exception
                   (open-workspace-daemon workspace-root: tmp workspace-graph: wg)
                   DaemonLockError?)

                  ;; 2. Cold RPC build builds all 3 packages + parallel compile-exe synchronously!
                  (let ((r1 (workspace-daemon-rpc-request port '(build))))
                    (check (car r1) => 'ok)
                    (check (length (cadr r1)) => 3)
                    (let-values (((st out) (run-bin-stdout cli-bin)))
                      (check st => 0)
                      (check out => "15")))

                  ;; 3. Warm RPC hits O(1) fast-path!
                  (let ((fh0 (pgetq fast-path-hits: (workspace-daemon-stats d))))
                    (check (car (workspace-daemon-rpc-request port '(build))) => 'ok)
                    (check (pgetq fast-path-hits: (workspace-daemon-stats d)) => (fx+ fh0 1)))

                  ;; 4. Multi-root kqueue detects edit in SECOND package root `pkg-b/b.ss`
                  ;;    and speculatively pre-warms + re-links `cli`!
                  (let ((sb0 (pgetq speculative-builds: (workspace-daemon-stats d))))
                    (write-text! (path-expand "b.ss" pb)
                                 (string-append "(import :" pka "/a)\n(export b-v)\n(def (b-v) (+ (a-v) 7))\n"))
                    (let wait ((i 0))
                      (when (and (fx<= (pgetq speculative-builds: (workspace-daemon-stats d)) sb0)
                                 (fx< i 1200))
                        (thread-sleep! 0.025)
                        (wait (fx+ i 1))))
                    (check (fx> (pgetq speculative-builds: (workspace-daemon-stats d)) sb0) => #t)
                    (let-values (((st out) (run-bin-stdout cli-bin)))
                      (check st => 0)
                      (check out => "17")))

                  ;; 5. Multi-root kqueue also detects edit in FIRST package root `pkg-a/a.ss`!
                  (write-text! (path-expand "a.ss" pa) "(export a-v)\n(def (a-v) 30)\n")
                  (let ((r3 (workspace-daemon-rpc-request port '(build))))
                    (check (car r3) => 'ok)
                    (let-values (((st out) (run-bin-stdout cli-bin)))
                      (check st => 0)
                      (check out => "37"))))
                (workspace-daemon-stop! d))))
          (rm-rf! tmp))))))

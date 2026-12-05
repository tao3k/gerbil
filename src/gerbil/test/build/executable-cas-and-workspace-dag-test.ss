;;; -*- Gerbil -*-
;;; Test Suite: Model 40 (workspace_pkg_dag_and_exe_cas.qnt)
;;;   1. Executable CAS (`exe:`, `optimized-exe:`, `defbuild-script compile --cas`):
;;;      - Clean rebuild materializes runnable binary via APFS clonefile CAS (`cas-hit? == #t`)
;;;      - Transitive library runtime-body-only edit invalidates exe CAS (`cas-hit? == #f`)
;;;      - Flag switch (`optimized?: #t`) uses distinct CAS key (`cas-hit? == #f`)
;;;   2. WorkspaceGraph (`:std/make/workspace`):
;;;      - Deterministic Kahn topological layers & cycle rejection (`WorkspaceCycleError`)
;;;      - Parallel multi-package build under ONE global SMP Broker (`peak-cpu <= max-cpu`)
;;;      - Cross-package Early Cutoff on upstream runtime-body edit (library dep skips compile,
;;;        downstream executable still re-links with updated runtime body!)
;;;      - Upstream interface edit invalidates & rebuilds downstream library package
;;;      - Upstream build failure blocks dependent package from building/publishing
;;;   3. WorkspaceDaemon O(1) Warm No-Op Fast-Path (Model 40 + Model 37):
;;;      - Warm build/test/build-and-test & 16 concurrent TCP RPC clients hit `fast-path-hits`
;;;      - Live FS edit invalidates fast-path immediately on next RPC (`poll-watch!`)
;;;      - Failing test is NEVER cached in fast-path

(import :std/build-script
        :std/list/plist
        :std/make/broker
        :std/make/cas
        :std/make/compiler-graph
        :std/make/daemon
        :std/make/test-engine
        :std/make/workspace
        :std/os/pid
        :std/string/path
        :std/sync/nursery
        :std/test)
(export executable-cas-and-workspace-dag-test)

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

(def +ecw-seq+ 0)
(def (mk-tmp-dir tag)
  (set! +ecw-seq+ (fx+ +ecw-seq+ 1))
  (let ((dir (path-expand
              (string-append "gerbil-ecw-" tag "-"
                             (number->string (getpid)) "-"
                             (number->string +ecw-seq+))
              (getenv "TMPDIR" "/tmp"))))
    (rm-rf! dir)
    (create-directory* dir)
    dir))

(def executable-cas-and-workspace-dag-test
  (test-suite "Executable CAS, WorkspaceGraph Parallel DAG & Daemon O(1) Fast-Path (Model 40)"

    (test-case "Executable CAS & defbuild-script exe: clonefile hit, transitive runtime invalidation & flags"
      (let* ((tmp (mk-tmp-dir "execas"))
             (src (path-expand "src" tmp))
             (lib (path-expand "lib" tmp))
             (bin (path-expand "bin" tmp))
             (cas-dir (path-expand "cas" tmp))
             (pkg (string-append "ecwexepkg" (number->string (getpid)) "_" (number->string +ecw-seq+)))
             (build-file (path-expand "build.ss" src)))
        (unwind-protect
          (begin
            (create-directory* src)
            (write-text! (path-expand "gerbil.pkg" src) (string-append "(package: " pkg ")\n"))
            (write-text! (path-expand "util.ss" src)
                         "(export greeting)\n(def (greeting) \"v1\")\n")
            (write-text! (path-expand "app.ss" src)
                         "(import ./util)\n(export main)\n(def (main . _args) (display (greeting)))\n")
            (write-text! build-file "#!/usr/bin/env gxi\n(import :std/build-script)\n")

            ;; 1. Cold build via defbuild-script `compile --cas` builds both library & executable into CAS
            (build-main (list "compile" "--cas" "--cas-dir" cas-dir)
                        '("util" (exe: "app"))
                        (list libdir: lib bindir: bin)
                        build-file)
            (let ((app-bin (path-expand "app" bin)))
              (check (file-exists? app-bin) => #t)
              (let-values (((st out) (run-bin-stdout app-bin)))
                (check st => 0)
                (check out => "v1"))

              ;; 2. Clean bin/ -> rebuild via CompilerGraph -> ZERO-COPY CAS HIT (`cas-hit? == #t`)!
              (delete-file app-bin)
              (check (file-exists? app-bin) => #f)
              (let* ((cas (open-cas-store cas-dir))
                     (cg (make-compiler-graph srcdir: src libdir: lib specs: '("util") cas: cas))
                     (res1 (compiler-graph-build-exes! cg '((exe: "app")) bindir: bin)))
                (check (length res1) => 1)
                (check (ExeBuildResult-cas-hit? (car res1)) => #t)
                (let-values (((st out) (run-bin-stdout app-bin)))
                  (check st => 0)
                  (check out => "v1"))

                ;; 3. Model 40 inv_ExeCasKeyIncludesTransitiveRuntimeAndFlags:
                ;;    Edit util.ss runtime body ONLY (interface unchanged!) -> exe MUST re-link!
                (write-text! (path-expand "util.ss" src)
                             "(export greeting)\n(def (greeting) \"v2\")\n")
                (compiler-graph-advance-epoch! cg (list (path-expand "util.ss" src)))
                (let ((res2 (compiler-graph-build-exes! cg '((exe: "app")) bindir: bin)))
                  (check (ExeBuildResult-cas-hit? (car res2)) => #f)
                  (let-values (((st out) (run-bin-stdout app-bin)))
                    (check st => 0)
                    (check out => "v2")))

                ;; 4. Flag switch (`optimized?: #t`) -> distinct CAS key (`cas-hit? == #f`),
                ;;    then delete bin -> second optimized build hits CAS (`cas-hit? == #t`)!
                (let ((res3 (compiler-graph-build-exes! cg '((exe: "app")) bindir: bin optimized?: #t)))
                  (check (ExeBuildResult-cas-hit? (car res3)) => #f))
                (delete-file app-bin)
                (let ((res4 (compiler-graph-build-exes! cg '((exe: "app")) bindir: bin optimized?: #t)))
                  (check (ExeBuildResult-cas-hit? (car res4)) => #t)
                  (let-values (((st out) (run-bin-stdout app-bin)))
                    (check st => 0)
                    (check out => "v2"))))))
          (rm-rf! tmp))))

    (test-case "WorkspaceGraph: parallel DAG, cycle rejection, cross-pkg Early Cutoff, exe runtime tracking & upstream failure"
      (let* ((tmp (mk-tmp-dir "wsdag"))
             (pa (path-expand "pkg-a" tmp))
             (pb (path-expand "pkg-b" tmp))
             (pc (path-expand "pkg-c" tmp))
             (papp (path-expand "pkg-app" tmp))
             (pfx (string-append "ecwws" (number->string (getpid)) "_" (number->string +ecw-seq+)))
             (pka (string-append pfx "a"))
             (pkb (string-append pfx "b"))
             (pkc (string-append pfx "c"))
             (pkapp (string-append pfx "app")))
        (unwind-protect
          (begin
            (for-each create-directory* (list pa pb pc papp))
            (write-text! (path-expand "gerbil.pkg" pa) (string-append "(package: " pka ")\n"))
            (write-text! (path-expand "base.ss" pa)
                         "(export base-val)\n(def (base-val) 10)\n")
            (write-text! (path-expand "gerbil.pkg" pb) (string-append "(package: " pkb ")\n"))
            (write-text! (path-expand "mid.ss" pb)
                         (string-append "(import :" pka "/base)\n(export mid-val)\n(def (mid-val) (+ (base-val) 5))\n"))
            (write-text! (path-expand "gerbil.pkg" pc) (string-append "(package: " pkc ")\n"))
            (write-text! (path-expand "indep.ss" pc)
                         "(export indep-val)\n(def (indep-val) 99)\n")
            (write-text! (path-expand "gerbil.pkg" papp) (string-append "(package: " pkapp ")\n"))
            (write-text! (path-expand "cli.ss" papp)
                         (string-append "(import :" pkb "/mid :" pkc "/indep)\n(export main)\n(def (main . _) (display (+ (mid-val) (indep-val))))\n"))

            ;; 1. Deterministic cycle detection (Model 40 inv_CycleDetectedNoDeadlock)
            (check-exception
             (make-workspace-graph
              root: tmp
              packages: (list (make-workspace-package id: 'x root: pa deps: '(y) module-specs: '("base"))
                              (make-workspace-package id: 'y root: pb deps: '(x) module-specs: '("mid"))))
             WorkspaceCycleError?)

            ;; 2. Valid 4-package DAG over ONE shared global SMP Broker (max-cpu: 2)
            (let* ((broker (make-resource-broker max-cpu: 2))
                   (wg (make-workspace-graph
                        root: tmp
                        broker: broker
                        packages: (list
                                   (make-workspace-package id: 'pkg-a root: pa deps: '() module-specs: '("base"))
                                   (make-workspace-package id: 'pkg-c root: pc deps: '() module-specs: '("indep"))
                                   (make-workspace-package id: 'pkg-b root: pb deps: '(pkg-a) module-specs: '("mid"))
                                   (make-workspace-package id: 'pkg-app root: papp deps: '(pkg-b pkg-c)
                                                           module-specs: '() exe-specs: '((exe: "cli"))))))
                   (layers (workspace-graph-topo-layers wg)))
              ;; Layer 0 has independent (pkg-a pkg-c) running in parallel!
              (check (length layers) => 3)
              (check (car layers) => '(pkg-a pkg-c))
              (check (cadr layers) => '(pkg-b))
              (check (caddr layers) => '(pkg-app))

              ;; Initial full parallel build
              (let* ((res1 (workspace-graph-build! wg))
                     (st1 (workspace-graph-stats wg))
                     (cli-bin (path-expand ".gerbil/bin/cli" tmp)))
                (check (length res1) => 4)
                (check (fx<= (pgetq peak-active-cpu: (pgetq broker: st1)) 2) => #t)
                (check (pgetq physical-running: (pgetq broker: st1)) => 0)
                (let-values (((st out) (run-bin-stdout cli-bin)))
                  (check st => 0)
                  (check out => "114")) ; 10 + 5 + 99

                ;; 3. Cross-Package Early Cutoff (Model 40 inv_CrossPkgEarlyCutoffSound):
                ;;    Edit pkg-a runtime body ONLY (10 -> 20, same interface!)
                ;;    -> pkg-a recompiles, pkg-b CUTS OFF (only 1 module compiled across whole workspace!),
                ;;    -> yet pkg-app's executable `cli` RE-LINKS and prints 124 (20 + 5 + 99)!
                (let ((pb-before (pgetq pkg-builds: st1)))
                  (write-text! (path-expand "base.ss" pa)
                               "(export base-val)\n(def (base-val) 20)\n")
                  (workspace-graph-advance-epoch! wg (list (path-expand "base.ss" pa)))
                  (workspace-graph-build! wg)
                  (let ((st2 (workspace-graph-stats wg)))
                    ;; pkg-a rebuilt, pkg-b cut off -> cross-pkg-cutoffs >= 1!
                    (check (fx>= (pgetq cross-pkg-cutoffs: st2) 1) => #t)
                    ;; Only pkg-a ran pkg-lib rebuild (+1), NOT pkg-b or pkg-c!
                    (check (fx- (pgetq pkg-builds: st2) pb-before) => 1)
                    (let-values (((st out) (run-bin-stdout cli-bin)))
                      (check st => 0)
                      (check out => "124")))))

              ;; 4. Upstream interface edit -> pkg-b invalidates and rebuilds cleanly!
              (let ((pb-before (pgetq pkg-builds: (workspace-graph-stats wg))))
                (write-text! (path-expand "base.ss" pa)
                             "(export base-val extra-val)\n(def (base-val) 30)\n(def (extra-val) 1)\n")
                (workspace-graph-advance-epoch! wg (list (path-expand "base.ss" pa)))
                (workspace-graph-build! wg)
                (let ((pb-after (pgetq pkg-builds: (workspace-graph-stats wg))))
                  ;; Both pkg-a AND downstream pkg-b rebuilt (+2)!
                  (check (fx- pb-after pb-before) => 2)
                  (let-values (((st out) (run-bin-stdout (path-expand ".gerbil/bin/cli" tmp))))
                    (check st => 0)
                    (check out => "134"))))

              ;; 5. Failed upstream package blocks dependent from building (Model 40)!
              (let ((pb-before (pgetq pkg-builds: (workspace-graph-stats wg))))
                (write-text! (path-expand "base.ss" pa)
                             "(export base-val)\n(def (base-val) (unbound-broken-sym-xyz))\n")
                (workspace-graph-advance-epoch! wg (list (path-expand "base.ss" pa)))
                (check-exception (workspace-graph-build! wg) true)
                ;; Neither pkg-a nor pkg-b succeeded/incremented pkg-builds!
                (check (pgetq pkg-builds: (workspace-graph-stats wg)) => pb-before))))
          (rm-rf! tmp))))

    (test-case "WorkspaceDaemon O(1) warm No-Op fast-path soundness after edit & failed-test non-caching"
      (let* ((tmp (mk-tmp-dir "fastpath"))
             (src (path-expand "src" tmp))
             (pkg (string-append "ecwfp" (number->string (getpid)) "_" (number->string +ecw-seq+))))
        (unwind-protect
          (begin
            (create-directory* src)
            (write-text! (path-expand "gerbil.pkg" src) (string-append "(package: " pkg ")\n"))
            (write-text! (path-expand "m.ss" src) "(export val)\n(def (val) 1)\n")
            (write-text! (path-expand "m-test.ss" src)
                         "(import ./m :std/test)\n(export m-test)\n(def m-test (test-suite \"m\" (test-case \"v\" (check (val) => 1))))\n")
            (let* ((ts (list (make-test-spec 'm-test file: "m-test.ss" srcdir: src)))
                   (d (open-workspace-daemon workspace-root: tmp
                                             srcdir: src
                                             module-specs: '("m")
                                             test-specs: ts
                                             start-rpc?: #t)))
              (unwind-protect
                (let ((port (workspace-daemon-rpc-port d)))
                  ;; Warm epoch 1 (cold miss)
                  (workspace-daemon-build-and-test! d)
                  ;; 16 concurrent RPC clients hit O(1) fast-path!
                  (with-nursery
                   (lambda (nur)
                     (for-each
                      (lambda (_)
                        (nursery-spawn/name nur 'fp-rpc
                          (lambda ()
                            (let ((r (workspace-daemon-rpc-request port '(build-and-test))))
                              (check (car r) => 'ok)))))
                      (iota 16)))
                   name: 'ecw-fastpath-rpc)
                  (let ((fh1 (pgetq fast-path-hits: (workspace-daemon-stats d))))
                    (check (fx>= fh1 16) => #t)

                    ;; Model 40 inv_DaemonFastPathSoundAfterEdit:
                    ;; Live edit breaking test (val -> 2, test expects 1) MUST invalidate fast-path!
                    (write-text! (path-expand "m.ss" src) "(export val)\n(def (val) 2)\n")
                    (let ((res-fail (workspace-daemon-rpc-request port '(build-and-test))))
                      (check (car res-fail) => 'ok)
                      ;; Test verdict MUST be 'fail (not stale cached 'pass!)
                      (let ((trow (car (pgetq test: (cdr res-fail)))))
                        (check (cadr trow) => 'fail)))

                    ;; Model 37 inv_FailedTestNeverCached:
                    ;; A second call with the failing test MUST NOT hit fast-path!
                    (let ((fh-before (pgetq fast-path-hits: (workspace-daemon-stats d))))
                      (workspace-daemon-rpc-request port '(build-and-test))
                      (check (pgetq fast-path-hits: (workspace-daemon-stats d)) => fh-before))))
                (workspace-daemon-stop! d))))
          (rm-rf! tmp))))))

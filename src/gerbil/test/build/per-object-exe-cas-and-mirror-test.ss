;;; -*- Gerbil -*-
;;; SMP Verification Test Suite:
;;;   1. Per-object (.c, .o) CAS reuse in compile-exe (unchanged transitive modules
;;;      hit APFS clonefile CAS; edited module & flag changes miss cleanly; private temp
;;;      cleanup leaves CAS blobs intact).
;;;   2. Transparent read-through & write-through Remote CAS mirror (zero manual pull
;;;      on cold machine; tampered remote blob raises CasDigestMismatchError & never
;;;      poisons local CAS).
;;;   3. Zero-config multi-package monorepo auto-discovery (`workspace-discover-packages`
;;;      & `open-discovered-workspace`: parses gerbil.pkg + build.ss + *-test.ss, builds
;;;      exes, runs tests, and rejects cyclic discovered workspaces with WorkspaceCycleError).

(import :std/test
        :std/list/plist
        :std/misc/process
        :std/misc/ports
        :std/os/pid
        :std/make/vfs
        :std/make/cas
        :std/make/broker
        :std/make/compiler-graph
        :std/make/test-engine
        :std/make/workspace)
(export per-object-exe-cas-and-mirror-test)

(def (poe-write-file! path content)
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file path (lambda (p) (display content p))))

(def (poe-make-tmp-root tag)
  (let* ((base (getenv "TMPDIR" "/tmp"))
         (dir (vfs-canonicalize-path
               (path-expand
                (string-append "gerbil-poe-" tag "-"
                               (number->string (getpid)) "-"
                               (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                base))))
    (create-directory* dir)
    dir))

(def (poe-run-bin bin-path)
  (run-process [bin-path] coprocess: read-line))

(def (poe-find-first-blob cas-root)
  (let ((blobs-dir (path-expand "blobs" cas-root))
        (found #f))
    (for-each
     (lambda (fan)
       (unless found
         (let ((fp (path-expand fan blobs-dir)))
           (when (and (file-exists? fp) (eq? (file-info-type (file-info fp #f)) 'directory))
             (for-each
              (lambda (nm)
                (unless found
                  (let ((bp (path-expand nm fp)))
                    (when (and (file-exists? bp) (eq? (file-info-type (file-info bp #f)) 'regular))
                      (set! found bp)))))
              (directory-files fp))))))
     (directory-files blobs-dir))
    found))

(def per-object-exe-cas-and-mirror-test
  (test-suite "Per-Object Exe CAS, Read-Through/Write-Through Mirror & Monorepo Discovery"

    ;; ------------------------------------------------------------------------
;; Test 1: Per-object (.c,.o) CAS Hook in compile-exe
    (test-case "per-object .c/.o CAS reuse on incremental compile-exe edits & flag sensitivity"
      (let* ((root (poe-make-tmp-root "objcas"))
             (src  (path-expand "src" root))
             (lib  (path-expand "lib" root))
             (bin  (path-expand "bin" root))
             (casd (path-expand "cas" root)))
        (unwind-protect
          (begin
            (poe-write-file! (path-expand "gerbil.pkg" src) "(package: poeobj)\n")
            (poe-write-file! (path-expand "m1.ss" src)
                            "(export f1)\n(def (f1) 10)\n")
            (poe-write-file! (path-expand "m2.ss" src)
                            "(export f2)\n(def (f2) 20)\n")
            (poe-write-file! (path-expand "app.ss" src)
                            "(import ./m1 ./m2)\n(export main)\n(def (main . _) (displayln (+ (f1) (f2))))\n")
            (let* ((cas (open-cas-store casd))
                   (cg  (make-compiler-graph
                         srcdir: src libdir: lib
                         specs: '("m1" "m2")
                         cas: cas)))
              ;; Cold executable build -> populates per-object (.c, .o) CAS for m1, m2, app
              (let* ((res1 (compiler-graph-build-exes! cg '((exe: "app" bin: "app")) bindir: bin))
                     (r1 (car res1))
                     (st1 (compiler-graph-stats cg))
                     (hits1 (pgetq exe-obj-cas-hits: st1))
                     (misses1 (pgetq exe-obj-cas-misses: st1)))
                (check (ExeBuildResult-cas-hit? r1) => #f)
                (check (poe-run-bin (ExeBuildResult-bin-path r1)) => "30")
                (check hits1 => 0)
                (check (>= misses1 3) => #t)
                ;; Private .objects temp dirs must be cleaned up (inv_ExeObjCacheIsolatedFromTempCleanup)
                (check (null? (filter (lambda (f) (string-suffix? ".objects" f)) (directory-files bin))) => #t))

              ;; Incremental edit to ONLY m1.ss -> m2 & app MUST hit per-object (.c, .o) CAS!
              (poe-write-file! (path-expand "m1.ss" src)
                              "(export f1)\n(def (f1) 100)\n")
              (compiler-graph-advance-epoch! cg (list (path-expand "m1.ss" src)))
              (let* ((res2 (compiler-graph-build-exes! cg '((exe: "app" bin: "app")) bindir: bin))
                     (r2 (car res2))
                     (st2 (compiler-graph-stats cg))
                     (hits2 (pgetq exe-obj-cas-hits: st2)))
                (check (ExeBuildResult-cas-hit? r2) => #f)
                (check (poe-run-bin (ExeBuildResult-bin-path r2)) => "120")
                ;; Both unchanged m2 and unchanged app reused cached (.c, .o) pairs from CAS!
                (check (>= hits2 2) => #t))

              ;; Flag change (debug?: #t) -> MUST miss per-object CAS (inv_ExeObjKeyIncludesScmAndFlagsAndAbi)!
              (let* ((st-before (compiler-graph-stats cg))
                     (misses-before (pgetq exe-obj-cas-misses: st-before))
                     (res3 (compiler-graph-build-exes! cg '((exe: "app" bin: "app")) bindir: bin debug?: #t))
                     (r3 (car res3))
                     (st-after (compiler-graph-stats cg))
                     (misses-after (pgetq exe-obj-cas-misses: st-after)))
                (check (ExeBuildResult-cas-hit? r3) => #f)
                (check (poe-run-bin (ExeBuildResult-bin-path r3)) => "120")
                (check (>= (- misses-after misses-before) 3) => #t))))
          (when (file-exists? root) (delete-file-or-directory root #t)))))

    ;; ------------------------------------------------------------------------
    ;; Test 2: Transparent Read-Through & Write-Through Remote CAS Mirror + Zero-Trust Tamper Reject
    (test-case "transparent read-through & write-through remote CAS mirror + tamper rejection"
      (let* ((root     (poe-make-tmp-root "mirror"))
             (src      (path-expand "src" root))
             (remote-d (path-expand "remote-cas" root))
             (lib-a    (path-expand "lib-a" root))
             (bin-a    (path-expand "bin-a" root))
             (cas-a-d  (path-expand "cas-a" root))
             (lib-b    (path-expand "lib-b" root))
             (bin-b    (path-expand "bin-b" root))
             (cas-b-d  (path-expand "cas-b" root))
             (cas-c-d  (path-expand "cas-c" root)))
        (unwind-protect
          (begin
            (poe-write-file! (path-expand "gerbil.pkg" src) "(package: poemir)\n")
            (poe-write-file! (path-expand "lib.ss" src)
                            "(export greet)\n(def (greet) \"hello-mirror\")\n")
            (poe-write-file! (path-expand "cli.ss" src)
                            "(import ./lib)\n(export main)\n(def (main . _) (displayln (greet)))\n")
            ;; Machine A builds with write-through?: #t -> auto-pushes all manifests & blobs to remote!
            (let* ((cas-a (open-cas-store cas-a-d remote: remote-d write-through?: #t))
                   (cg-a  (make-compiler-graph srcdir: src libdir: lib-a specs: '("lib") cas: cas-a))
                   (exes-a (compiler-graph-build-exes! cg-a '((exe: "cli" bin: "cli")) bindir: bin-a))
                   (st-a (cas-stats cas-a)))
              (check (poe-run-bin (ExeBuildResult-bin-path (car exes-a))) => "hello-mirror")
              (check (> (pgetq remote-pushes: st-a) 0) => #t))

            ;; Cold Machine B (completely empty local CAS) builds with read-through remote mirror!
            ;; ZERO manual cas-sync-pull! -> 100% transparent on-demand pull & clonefile materialization!
            (let* ((cas-b (open-cas-store cas-b-d remote: remote-d write-through?: #f))
                   (cg-b  (make-compiler-graph srcdir: src libdir: lib-b specs: '("lib") cas: cas-b))
                   (exes-b (compiler-graph-build-exes! cg-b '((exe: "cli" bin: "cli")) bindir: bin-b))
                   (cg-st-b (compiler-graph-stats cg-b))
                   (cas-st-b (cas-stats cas-b)))
              (check (ExeBuildResult-cas-hit? (car exes-b)) => #t)
              (check (pgetq compiled: cg-st-b) => 0)
              (check (> (pgetq remote-hits: cas-st-b) 0) => #t)
              (check (poe-run-bin (ExeBuildResult-bin-path (car exes-b))) => "hello-mirror"))

            ;; Zero-Trust Tamper Test (inv_TamperedRemoteNeverPoisonsLocal):
            ;; Corrupt a blob in remote-cas -> Cold Machine C MUST raise CasDigestMismatchError
            ;; and leave Machine C's local CAS completely unpoisoned (0 manifests)!
            (let* ((remote-store (open-cas-store remote-d))
                   (mans (cas-list-manifests remote-store))
                   (picked
                    (let lp ((ks mans))
                      (and (pair? ks)
                           (let* ((k (car ks))
                                  (m (cas-lookup-manifest remote-store k))
                                  (e (and m (find (lambda (x) (not (cas-entry-inline? x)))
                                                  (CasManifest-outputs m)))))
                             (if e (cons k e) (lp (cdr ks)))))))
                   (target-key (car picked))
                   (target-dig (vector-ref (cdr picked) 1))
                   (bp (cas-blob-path remote-store target-dig)))
              (run-process ["chmod" "644" bp])
              (poe-write-file! bp "CORRUPTED-BY-ADVERSARY")
              (run-process ["chmod" "444" bp])
              (let ((cas-c (open-cas-store cas-c-d remote: remote-d)))
                (check-exception (cas-lookup-manifest cas-c target-key) CasDigestMismatchError?)
                (check (null? (cas-list-manifests cas-c)) => #t))))
          (when (file-exists? root) (delete-file-or-directory root #t)))))

    ;; ------------------------------------------------------------------------
;; Test 3: Zero-Config Multi-Package Monorepo Auto-Discovery
    (test-case "zero-config monorepo auto-discovery builds exes, runs tests & rejects cycles"
      (let* ((root (poe-make-tmp-root "discover"))
             (mono (path-expand "mono" root))
             (cyc  (path-expand "cyc" root)))
        (unwind-protect
          (begin
            ;; 3-package monorepo: poecore -> poemid -> poeapp (with exe + *-test.ss)
            (let ((pcore (path-expand "pkg-core" mono))
                  (pmid  (path-expand "pkg-mid" mono))
                  (papp  (path-expand "pkg-app" mono)))
              (poe-write-file! (path-expand "gerbil.pkg" pcore) "(package: poecore)\n")
              (poe-write-file! (path-expand "build.ss" pcore)
                              "#!/usr/bin/env gxi\n(import :std/build-script)\n(defbuild-script '(\"core\"))\n")
              (poe-write-file! (path-expand "core.ss" pcore)
                              "(export base-val)\n(def (base-val) 40)\n")
              (poe-write-file! (path-expand "core-test.ss" pcore)
                              "(import :std/test :poecore/core)\n(export core-test)\n(def core-test (test-suite \"core\" (test-case \"val\" (check (base-val) => 40))))\n")

              (poe-write-file! (path-expand "gerbil.pkg" pmid)
                              "(package: poemid depend: (\"poecore\"))\n")
              (poe-write-file! (path-expand "build.ss" pmid)
                              "#!/usr/bin/env gxi\n(import :std/build-script)\n(defbuild-script '(\"mid\"))\n")
              (poe-write-file! (path-expand "mid.ss" pmid)
                              "(import :poecore/core)\n(export mid-val)\n(def (mid-val) (+ (base-val) 2))\n")

              (poe-write-file! (path-expand "gerbil.pkg" papp)
                              "(package: poeapp depend: (\"poemid\"))\n")
              (poe-write-file! (path-expand "build.ss" papp)
                              "#!/usr/bin/env gxi\n(import :std/build-script)\n(defbuild-script '((exe: \"main\" bin: \"poecli\")))\n")
              (poe-write-file! (path-expand "main.ss" papp)
                              "(import :poemid/mid)\n(export main)\n(def (main . _) (displayln (mid-val)))\n")

              ;; Zero-config discovery!
              (let* ((wg (open-discovered-workspace root: mono))
                     (layers (workspace-graph-topo-layers wg)))
                (check layers => '((poecore) (poemid) (poeapp)))
                (let* ((res (workspace-graph-build! wg))
                       (app-res (find (lambda (r) (eq? (WorkspacePkgResult-id r) 'poeapp)) res))
                       (exe-r (car (WorkspacePkgResult-exe-results app-res))))
                  (check (poe-run-bin (ExeBuildResult-bin-path exe-r)) => "42"))
                (let ((tres (workspace-graph-test! wg)))
                  (check (length tres) => 1)
                  (check (TestRunResult-verdict (car tres)) => 'pass))))

            ;; Cyclic discovered monorepo MUST raise WorkspaceCycleError immediately!
            (let ((ca (path-expand "cyc-a" cyc))
                  (cb (path-expand "cyc-b" cyc)))
              (poe-write-file! (path-expand "gerbil.pkg" ca) "(package: cyca depend: (\"cycb\"))\n")
              (poe-write-file! (path-expand "a.ss" ca) "(export a)\n(def a 1)\n")
              (poe-write-file! (path-expand "gerbil.pkg" cb) "(package: cycb depend: (\"cyca\"))\n")
              (poe-write-file! (path-expand "b.ss" cb) "(export b)\n(def b 2)\n")
              (check-exception (open-discovered-workspace root: cyc) WorkspaceCycleError?)))
          (when (file-exists? root) (delete-file-or-directory root #t)))))))

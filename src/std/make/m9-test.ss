;;; -*- Gerbil -*-
;;; M9 SMP Verification Test Suite (Model 43):
;;;   1. Zero-Trust HTTP/1.1 Remote CAS Server + Write-Through & Read-Through Client
;;;      (HEAD dedup, 412 dangling manifest reject, 400 upload tamper reject,
;;;      client-side SHA-256 pull tamper reject with zero local CAS poisoning).
;;;   2. Cross-Package Monorepo Test Guard + B7 Monorepo Daemon
;;;      (upstream runtime-only edit triggers library Early Cutoff while invalidating
;;;      downstream package test CAS & reloading ~0.scm in-process; failed verdict
;;;      never cached; O(1) daemon fast-path epoch-bound).
;;;   3. Native `gxpkg workspace` CLI (`status`, `build`, `test`) over zero-config
;;;      discovered monorepo & live HTTP CAS server.

(import :std/test
        :std/list/plist
        :std/misc/process
        :std/misc/ports
        (only-in :std/net/http/client http-put Request-status Request-close)
        :std/os/pid
        :std/make/vfs
        :std/make/cas
        :std/make/cas-http
        :std/make/broker
        :std/make/compiler-graph
        :std/make/test-engine
        :std/make/workspace
        :std/make/daemon)
(export m9-test)

(def (m9-write-file! path content)
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file path (lambda (p) (display content p))))

(def (m9-make-tmp-root tag)
  (let* ((base (getenv "TMPDIR" "/tmp"))
         (dir (vfs-canonicalize-path
               (path-expand
                (string-append "gerbil-m9-" tag "-"
                               (number->string (getpid)) "-"
                               (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                base))))
    (create-directory* dir)
    dir))

(def (m9-run-bin bin-path)
  (run-process [bin-path] coprocess: read-line))

(def m9-test
  (test-suite "M9: Zero-Trust HTTP CAS Transport, Monorepo Test Guard & gxpkg workspace"

    ;; ------------------------------------------------------------------------
    ;; Test 1: Zero-Trust HTTP/1.1 Remote CAS Server & Read-Through / Write-Through Client
    (test-case "zero-trust HTTP/1.1 remote CAS mirror + 400/412 server guards + client tamper reject"
      (let* ((root     (m9-make-tmp-root "httpcas"))
             (src      (path-expand "src" root))
             (srv-casd (path-expand "srv-cas" root))
             (lib-a    (path-expand "lib-a" root))
             (bin-a    (path-expand "bin-a" root))
             (cas-a-d  (path-expand "cas-a" root))
             (lib-b    (path-expand "lib-b" root))
             (bin-b    (path-expand "bin-b" root))
             (cas-b-d  (path-expand "cas-b" root))
             (cas-c-d  (path-expand "cas-c" root))
             (srv      (start-cas-http-server! srv-casd)))
        (unwind-protect
          (let ((url (cas-http-server-url srv)))
            ;; 1a. Server 400 SHA-256 upload tamper rejection
            (let* ((fake-dig "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef")
                   (req (http-put (string-append url "/cas/blobs/" fake-dig)
                                  body: (string->utf8 "wrong-content"))))
              (unwind-protect
                (check (Request-status req) => 400)
                (Request-close req)))

            ;; 1b. Server 412 dangling manifest rejection (Model 43 inv_HttpServerNoDanglingManifest)
            (let* ((fake-key "abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789")
                   (fake-dig "fedcba9876543210fedcba9876543210fedcba9876543210fedcba9876543210")
                   (payload (string->utf8
                             (call-with-output-string
                              (lambda (p)
                                (write (list 'gerbil-cas-manifest-v1 fake-key
                                             (list (vector "x.o1" fake-dig 10 #f)) '()) p)))))
                   (req (http-put (string-append url "/cas/manifests/" fake-key) body: payload)))
              (unwind-protect
                (check (Request-status req) => 412)
                (Request-close req)))

            ;; 1c. Machine A write-through build over HTTP/1.1
            (m9-write-file! (path-expand "gerbil.pkg" src) "(package: m9http)\n")
            (m9-write-file! (path-expand "lib.ss" src)
                            "(export msg)\n(def (msg) \"http-cas-ok\")\n")
            (m9-write-file! (path-expand "cli.ss" src)
                            "(import ./lib)\n(export main)\n(def (main . _) (displayln (msg)))\n")
            (let* ((cas-a (open-cas-store cas-a-d remote: url write-through?: #t))
                   (cg-a  (make-compiler-graph srcdir: src libdir: lib-a specs: '("lib") cas: cas-a))
                   (exes-a (compiler-graph-build-exes! cg-a '((exe: "cli" bin: "cli")) bindir: bin-a))
                   (st-a (cas-stats cas-a)))
              (check (m9-run-bin (ExeBuildResult-bin-path (car exes-a))) => "http-cas-ok")
              (check (> (pgetq remote-pushes: st-a) 0) => #t))

            ;; 1d. Cold Machine B read-through build over HTTP/1.1 (0 compiles!)
            (let* ((cas-b (open-cas-store cas-b-d remote: url write-through?: #f))
                   (cg-b  (make-compiler-graph srcdir: src libdir: lib-b specs: '("lib") cas: cas-b))
                   (exes-b (compiler-graph-build-exes! cg-b '((exe: "cli" bin: "cli")) bindir: bin-b))
                   (cg-st-b (compiler-graph-stats cg-b))
                   (cas-st-b (cas-stats cas-b)))
              (check (ExeBuildResult-cas-hit? (car exes-b)) => #t)
              (check (pgetq compiled: cg-st-b) => 0)
              (check (> (pgetq remote-hits: cas-st-b) 0) => #t)
              (check (m9-run-bin (ExeBuildResult-bin-path (car exes-b))) => "http-cas-ok"))

            ;; 1e. Client Zero-Trust SHA-256 Pull Tamper Reject (inv_HttpPullVerifiesSha256NoPoison)
            (let* ((srv-store (cas-http-server-store srv))
                   (mans (cas-list-manifests srv-store))
                   (target-key (car mans))
                   (target-man (cas-lookup-manifest srv-store target-key))
                   (target-dig (vector-ref (car (CasManifest-outputs target-man)) 1))
                   (bp (cas-blob-path srv-store target-dig)))
              (run-process ["chmod" "644" bp])
              (m9-write-file! bp "MITM-CORRUPTED-HTTP-BLOB")
              (run-process ["chmod" "444" bp])
              (let ((cas-c (open-cas-store cas-c-d remote: url)))
                (check-exception (cas-lookup-manifest cas-c target-key) CasDigestMismatchError?)
                ;; Local CAS MUST stay 100% unpoisoned (0 manifests)!
                (check (null? (cas-list-manifests cas-c)) => #t))))
          (begin
            (stop-cas-http-server! srv)
            (when (file-exists? root) (delete-file-or-directory root #t))))))

    ;; ------------------------------------------------------------------------
    ;; Test 2: Cross-Package Monorepo Test Guard + B7 Monorepo Daemon (Model 43)
    (test-case "cross-pkg runtime edit invalidates downstream test CAS & B7 monorepo daemon fast-path"
      (let* ((root (m9-make-tmp-root "monotest"))
             (mono (path-expand "mono" root))
             (pbase (path-expand "pkg-base" mono))
             (pmid  (path-expand "pkg-mid" mono))
             (d #f))
        (unwind-protect
          (begin
            (m9-write-file! (path-expand "gerbil.pkg" pbase) "(package: m9base)\n")
            (m9-write-file! (path-expand "build.ss" pbase)
                            "#!/usr/bin/env gxi\n(import :std/build-script)\n(defbuild-script '(\"base\"))\n")
            (m9-write-file! (path-expand "base.ss" pbase)
                            "(export base-fn)\n(def (base-fn) 100)\n")

            (m9-write-file! (path-expand "gerbil.pkg" pmid)
                            "(package: m9mid depend: (\"m9base\"))\n")
            (m9-write-file! (path-expand "build.ss" pmid)
                            "#!/usr/bin/env gxi\n(import :std/build-script)\n(defbuild-script '(\"mid\"))\n")
            (m9-write-file! (path-expand "mid.ss" pmid)
                            "(import :m9base/base)\n(export mid-fn)\n(def (mid-fn) (+ (base-fn) 1))\n")
            (m9-write-file! (path-expand "mid-test.ss" pmid)
                            "(import :std/test :m9mid/mid)\n(export mid-test)\n(def mid-test (test-suite \"mid\" (test-case \"val\" (check (mid-fn) => 101))))\n")

            (let ((wg (open-discovered-workspace root: mono)))
              (set! d (open-workspace-daemon workspace-root: mono workspace-graph: wg start-rpc?: #t))
              ;; Epoch 1: PASS -> caches in Test CAS & daemon O(1) fast-path!
              (let ((r1 (workspace-daemon-test! d)))
                (check (length r1) => 1)
                (check (TestRunResult-verdict (car r1)) => 'pass)
                (check (TestRunResult-cas-hit? (car r1)) => #f))
              (let ((fh0 (pgetq fast-path-hits: (workspace-daemon-stats d)))
                    (r1-fast (workspace-daemon-test! d))
                    (fh1 (pgetq fast-path-hits: (workspace-daemon-stats d))))
                (check (TestRunResult-verdict (car r1-fast)) => 'pass)
                (check (> fh1 fh0) => #t))

              ;; Epoch 2: Runtime-only edit to upstream m9base/base.ss (100 -> 999)!
              ;; Interface unchanged -> m9mid lib cuts off, YET m9mid's mid-test MUST miss CAS,
              ;; reload base~0.scm in-process, re-run, and return FAIL (NEVER stale PASS)!
              (m9-write-file! (path-expand "base.ss" pbase)
                              "(export base-fn)\n(def (base-fn) 999)\n")
              (workspace-daemon-poll-watch! d)
              (let* ((fh-before (pgetq fast-path-hits: (workspace-daemon-stats d)))
                     (r2 (workspace-daemon-test! d))
                     (fh-after (pgetq fast-path-hits: (workspace-daemon-stats d))))
                (check (TestRunResult-verdict (car r2)) => 'fail)
                (check (TestRunResult-cas-hit? (car r2)) => #f)
                (check fh-after => fh-before))

              ;; Re-running failed test MUST NOT hit fast-path or CAS (inv_FailedCrossPkgTestNeverCached)!
              (let* ((fh-before (pgetq fast-path-hits: (workspace-daemon-stats d)))
                     (r2b (workspace-daemon-test! d))
                     (fh-after (pgetq fast-path-hits: (workspace-daemon-stats d))))
                (check (TestRunResult-verdict (car r2b)) => 'fail)
                (check (TestRunResult-cas-hit? (car r2b)) => #f)
                (check fh-after => fh-before))

              ;; Epoch 3: Restore m9base/base.ss (999 -> 100) -> hits original Epoch-1 PASS CAS receipt!
              (m9-write-file! (path-expand "base.ss" pbase)
                              "(export base-fn)\n(def (base-fn) 100)\n")
              (workspace-daemon-poll-watch! d)
              (let ((r3 (workspace-daemon-test! d)))
                (check (TestRunResult-verdict (car r3)) => 'pass)
                (check (TestRunResult-cas-hit? (car r3)) => #t))))
          (begin
            (when d (workspace-daemon-stop! d))
            (when (file-exists? root) (delete-file-or-directory root #t))))))

    ;; ------------------------------------------------------------------------
    ;; Test 3: Native `gxpkg workspace` CLI (`status`, `build`, `test`) over HTTP CAS
    (test-case "gxpkg workspace status/build/test CLI with HTTP remote CAS"
      (let* ((root (m9-make-tmp-root "gxpkgws"))
             (mono (path-expand "mono" root))
             (srv-casd (path-expand "srv-cas" root))
             (pa (path-expand "pkg-a" mono))
             (pb (path-expand "pkg-b" mono))
             (srv (start-cas-http-server! srv-casd)))
        (unwind-protect
          (let ((url (cas-http-server-url srv)))
            (m9-write-file! (path-expand "gerbil.pkg" pa) "(package: m9clia)\n")
            (m9-write-file! (path-expand "build.ss" pa)
                            "#!/usr/bin/env gxi\n(import :std/build-script)\n(defbuild-script '(\"a\"))\n")
            (m9-write-file! (path-expand "a.ss" pa) "(export a-val)\n(def (a-val) 7)\n")

            (m9-write-file! (path-expand "gerbil.pkg" pb)
                            "(package: m9clib depend: (\"m9clia\"))\n")
            (m9-write-file! (path-expand "build.ss" pb)
                            "#!/usr/bin/env gxi\n(import :std/build-script)\n(defbuild-script '(\"b\"))\n")
            (m9-write-file! (path-expand "b.ss" pb)
                            "(import :m9clia/a)\n(export b-val)\n(def (b-val) (* (a-val) 6))\n")
            (m9-write-file! (path-expand "b-test.ss" pb)
                            "(import :std/test :m9clib/b)\n(export b-test)\n(def b-test (test-suite \"b\" (test-case \"mul\" (check (b-val) => 42))))\n")

            (let ((out-status (run-process ["gxpkg" "workspace" "--root" mono "status"]
                                           coprocess: read-all-as-string)))
              (check (and (string-contains out-status "m9clia")
                          (string-contains out-status "m9clib")
                          #t) => #t))
            (let ((out-build (run-process ["gxpkg" "workspace" "--root" mono
                                           "--remote-cas" url "--push-cas" "build"]
                                          coprocess: read-all-as-string)))
              (check (and (string-contains out-build "Built 2 workspace package(s)") #t) => #t))
            (let ((out-test (run-process ["gxpkg" "workspace" "--root" mono
                                          "--remote-cas" url "--push-cas" "test"]
                                         coprocess: read-all-as-string)))
              (check (and (string-contains out-test "OK (1 workspace tests: 1 passed, 0 failed") #t) => #t))
            (check (> (length (cas-list-manifests (cas-http-server-store srv))) 0) => #t))
          (begin
            (stop-cas-http-server! srv)
            (when (file-exists? root) (delete-file-or-directory root #t))))))))

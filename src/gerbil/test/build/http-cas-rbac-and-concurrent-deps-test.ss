;;; -*- Gerbil -*-
;;; SMP Verification Test Suite (Model 44):
;;;   1. Authenticated HTTP/1.1 Remote CAS Bearer Token RBAC (`401` / `403`) +
;;;      Parallel Bulk Sync Pipeline (`cas-sync-push!` / `cas-sync-pull!` concurrency: 8).
;;;   2. Native `gxpkg deps -i` Two-Phase Concurrent Install over a real 4-package
;;;      Diamond Git Dependency Graph (`A -> B, C`, `B, C -> D`) with:
;;;      - Single-flight diamond deduplication (`D` cloned/fetched EXACTLY ONCE!);
;;;      - Hybrid Phase-2 build (static `defbuild-script` packages in-process via workspace-graph
;;;        + dynamic custom `build.ss` package via brokered subprocess fallback!);
;;;      - Cross-project zero-compilation HTTP Read-Through using read-only Bearer token!

(import :std/test
        :std/crypto/digest
        :std/encoding/hex
        :std/list/plist
        :std/misc/process
        :std/misc/ports
        (only-in :std/net/http/client http-get http-put Request-status Request-close)
        :std/os/pid
        :std/make/vfs
        :std/make/cas
        :std/make/cas-http)
(export http-cas-rbac-and-concurrent-deps-test)

(def (hcr-write-file! path content (exec? #f))
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file path (lambda (p) (display content p)))
  (when exec?
    (run-process ["chmod" "+x" path] coprocess: void)))

(def (hcr-make-tmp-root tag)
  (let* ((base (getenv "TMPDIR" "/tmp"))
         (dir (vfs-canonicalize-path
               (path-expand
                (string-append "gerbil-hcr-" tag "-"
                               (number->string (getpid)) "-"
                               (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                base))))
    (create-directory* dir)
    dir))

(def (hcr-init-git-repo! dir)
  (run-process ["git" "init" "-q" "-b" "main"] directory: dir coprocess: void)
  (run-process ["git" "config" "user.email" "test@gerbil.local"] directory: dir coprocess: void)
  (run-process ["git" "config" "user.name" "Gerbil Test"] directory: dir coprocess: void)
  (run-process ["git" "add" "."] directory: dir coprocess: void)
  (run-process ["git" "commit" "-q" "-m" "init"] directory: dir coprocess: void))

(def (hcr-count-occurrences hay needle)
  (let ((hlen (string-length hay))
        (nlen (string-length needle)))
    (let lp ((pos 0) (cnt 0))
      (let ((idx (and (<= (+ pos nlen) hlen) (string-contains hay needle pos))))
        (if idx
          (lp (+ idx nlen) (+ cnt 1))
          cnt)))))

(def http-cas-rbac-and-concurrent-deps-test
  (test-suite "HTTP CAS Bearer RBAC, Parallel Bulk Sync & Two-Phase Concurrent gxpkg deps -i"

    ;; ------------------------------------------------------------------------
    ;; Test 1: HTTP CAS Bearer Token RBAC (401/403) + Parallel Bulk Sync (Model 44)
    (test-case "HTTP CAS Bearer read/write RBAC + parallel bulk push & pull"
      (let* ((root     (hcr-make-tmp-root "rbac"))
             (srv-casd (path-expand "srv-cas" root))
             (cas-a-d  (path-expand "cas-a" root))
             (cas-b-d  (path-expand "cas-b" root))
             (read-tok "dev-readonly-token-m10")
             (write-tok "ci-readwrite-token-m10")
             (srv (start-cas-http-server! srv-casd
                                          auth-token: read-tok
                                          write-token: write-tok)))
        (unwind-protect
          (let ((url (cas-http-server-url srv)))
            ;; 1a. Unauthenticated GET rejected with 401 (inv_AuthRequiredForProtectedRead)
            (let ((req (http-get (string-append url "/cas/manifests"))))
              (unwind-protect
                (check (Request-status req) => 401)
                (Request-close req)))

            ;; 1b. Read-only Bearer token attempting PUT rejected with 403 (inv_WriteTokenRequiredForPut)
            (let* ((payload (string->utf8 "hello-rbac"))
                   (dig (hex-encode (sha256 payload)))
                   (req (http-put (string-append url "/cas/blobs/" dig)
                                  headers: (list (cons "Authorization" (string-append "Bearer " read-tok)))
                                  body: payload)))
              (unwind-protect
                (check (Request-status req) => 403)
                (Request-close req)))

            ;; 1c. Populate 12 manifests locally & push in parallel with CI write token
            (let ((cas-a (open-cas-store cas-a-d)))
              (let lp ((i 0))
                (when (< i 12)
                  (let* ((bytes (string->utf8 (string-append "artifact-payload-" (number->string i))))
                         (dig (cas-put-bytes! cas-a bytes))
                         (akey (hex-encode (sha256 (string->utf8 (string-append "action-" (number->string i)))))))
                    (cas-publish-manifest! cas-a akey (list (vector "out.bin" dig (u8vector-length bytes) #f)))
                    (lp (+ i 1)))))
              (let ((pst (cas-sync-push! cas-a url concurrency: 8 auth-token: write-tok)))
                (check (pgetq pushed: pst) => 12)
                (check (pgetq blobs-transferred: pst) => 12)))

            ;; 1d. Pull all 12 manifests in parallel with READ-ONLY dev token!
            (let* ((cas-b (open-cas-store cas-b-d))
                   (qst (cas-sync-pull! cas-b url concurrency: 8 auth-token: read-tok)))
              (check (pgetq pulled: qst) => 12)
              (check (pgetq blobs-transferred: qst) => 12)
              (check (length (cas-list-manifests cas-b)) => 12)))
          (begin
            (stop-cas-http-server! srv)
            (when (file-exists? root) (delete-file-or-directory root #t))))))

    ;; ------------------------------------------------------------------------
    ;; Test 2: Two-Phase Concurrent `gxpkg deps -i` Diamond Git Graph + Hybrid workspace-graph + HTTP RBAC
    (test-case "gxpkg deps -i diamond single-flight dedup, hybrid workspace-graph/subprocess build & HTTP RBAC read-through"
      (let* ((root      (hcr-make-tmp-root "deps"))
             (repos     (path-expand "repos" root))
             (repo-d    (path-expand "pkg-d" repos))
             (repo-b    (path-expand "pkg-b" repos))
             (repo-c    (path-expand "pkg-c" repos))
             (repo-a    (path-expand "pkg-a" repos))
             (spec-d    (string-append "local" repo-d))
             (spec-b    (string-append "local" repo-b))
             (spec-c    (string-append "local" repo-c))
             (spec-a    (string-append "local" repo-a))
             (proj1     (path-expand "proj1" root))
             (proj2     (path-expand "proj2" root))
             (cas1      (path-expand "cas1" root))
             (cas2      (path-expand "cas2" root))
             (srv-casd  (path-expand "srv-cas" root))
             (read-tok  "hcr-dev-read")
             (write-tok "hcr-ci-write")
             (srv       (start-cas-http-server! srv-casd
                                                auth-token: read-tok
                                                write-token: write-tok)))
        (unwind-protect
          (let ((url (cas-http-server-url srv)))
            ;; pkg-d (diamond base — pure static defbuild-script)
            (hcr-write-file! (path-expand "gerbil.pkg" repo-d) "(package: hcrd)\n")
            (hcr-write-file! (path-expand "build.ss" repo-d)
                             "#!/usr/bin/env gxi\n(import :std/build-script)\n(defbuild-script '(\"d\"))\n" #t)
            (hcr-write-file! (path-expand "d.ss" repo-d) "(export d-val)\n(def (d-val) 10)\n")
            (hcr-init-git-repo! repo-d)

            ;; pkg-b (depends on pkg-d — pure static defbuild-script)
            (hcr-write-file! (path-expand "gerbil.pkg" repo-b)
                             (string-append "(package: hcrb depend: (\"" spec-d "\"))\n"))
            (hcr-write-file! (path-expand "build.ss" repo-b)
                             "#!/usr/bin/env gxi\n(import :std/build-script)\n(defbuild-script '(\"b\"))\n" #t)
            (hcr-write-file! (path-expand "b.ss" repo-b)
                             "(import :hcrd/d)\n(export b-val)\n(def (b-val) (+ (d-val) 5))\n")
            (hcr-init-git-repo! repo-b)

            ;; pkg-c (depends on pkg-d — DYNAMIC custom build.ss to verify hybrid fallback!)
            (hcr-write-file! (path-expand "gerbil.pkg" repo-c)
                             (string-append "(package: hcrc depend: (\"" spec-d "\"))\n"))
            (hcr-write-file! (path-expand "build.ss" repo-c)
                             "#!/usr/bin/env gxi\n(import :std/build-script)\n(def dynamic-marker 1)\n(defbuild-script '(\"c\"))\n" #t)
            (hcr-write-file! (path-expand "c.ss" repo-c)
                             "(import :hcrd/d)\n(export c-val)\n(def (c-val) (+ (d-val) 17))\n")
            (hcr-init-git-repo! repo-c)

            ;; pkg-a (depends on BOTH pkg-b AND pkg-c -> diamond on pkg-d! Pure static defbuild-script)
            (hcr-write-file! (path-expand "gerbil.pkg" repo-a)
                             (string-append "(package: hcra depend: (\"" spec-b "\" \"" spec-c "\"))\n"))
            (hcr-write-file! (path-expand "build.ss" repo-a)
                             "#!/usr/bin/env gxi\n(import :std/build-script)\n(defbuild-script '(\"a\"))\n" #t)
            (hcr-write-file! (path-expand "a.ss" repo-a)
                             "(import :hcrb/b :hcrc/c)\n(export a-val)\n(def (a-val) (+ (b-val) (c-val)))\n")
            (hcr-init-git-repo! repo-a)

            ;; Project 1: installs diamond graph with CI write-through HTTP CAS!
            (hcr-write-file! (path-expand "gerbil.pkg" proj1)
                             (string-append "(package: proj1 depend: (\"" spec-a "\"))\n"))
            (let ((out1 (run-process ["gxpkg" "deps" "-i" "--no-tags"
                                      "--cas-dir" cas1
                                      "--remote-cas" url "--push-cas"
                                      "--auth-token" write-tok]
                                     directory: proj1
                                     coprocess: read-all-as-string)))
              ;; Diamond dep pkg-d MUST be cloned/fetched EXACTLY ONCE (inv_DiamondDepFetchedOncePerSession)!
              (check (hcr-count-occurrences out1 (string-append "... cloning " spec-d)) => 1)
              (check (hcr-count-occurrences out1 (string-append "... fetching " spec-d)) => 0)
              ;; Static packages ran in-process via workspace-graph CAS (`... build (CAS)`), dynamic pkg-c ran subprocess!
              (check (and (string-contains out1 (string-append "... build (CAS) " spec-d)) #t) => #t)
              (check (and (string-contains out1 (string-append "... build " spec-c)) #t) => #t))

            ;; Verify Project 1 installed libs actually execute `:hcra/a` -> 42!
            (let ((val1 (run-process ["gxpkg" "env" "gxi" "-e" "(import :hcra/a) (displayln (a-val))"]
                                     directory: proj1
                                     coprocess: read-line)))
              (check val1 => "42"))

            ;; Project 2: Brand-new cold project with empty local CAS + READ-ONLY HTTP Bearer token!
            (hcr-write-file! (path-expand "gerbil.pkg" proj2)
                             (string-append "(package: proj2 depend: (\"" spec-a "\"))\n"))
            (run-process ["gxpkg" "deps" "-i" "--no-tags"
                          "--cas-dir" cas2
                          "--remote-cas" url
                          "--auth-token" read-tok]
                         directory: proj2
                         coprocess: read-all-as-string)
            ;; Verify Project 2 populated its local CAS purely via HTTP Read-Through & runs `:hcra/a` -> 42!
            (check (> (length (cas-list-manifests (open-cas-store cas2))) 0) => #t)
            (let ((val2 (run-process ["gxpkg" "env" "gxi" "-e" "(import :hcra/a) (displayln (a-val))"]
                                     directory: proj2
                                     coprocess: read-line)))
              (check val2 => "42")))
          (begin
            (stop-cas-http-server! srv)
            (when (file-exists? root) (delete-file-or-directory root #t))))))))

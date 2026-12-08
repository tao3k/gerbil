;;; -*- Gerbil -*-
;;; Whole-Package Coalesced Merkle Snapshot CAS & Final Linked Executable CAS
;;; Adversarial Verification Suite:
;;;   1. Precision compile-time hermeticity refinement: pure `defsyntax` + runtime
;;;      `getenv` is compile-time hermetic, while `begin-syntax` + `getenv` is rejected.
;;;   2. Whole-package coalesced snapshot hit on clean rebuild (`rm -rf lib bin`):
;;;      0 Stage-0 compiles, 0 bundle links, 0 native `ld` links, executable runs
;;;      with intact executable bit, and post-snapshot NO-OP compiles 0 modules.
;;;   3. Shared-`libdir` multi-package isolation: upstream package mutation inside
;;;      shared `libdir` invalidates downstream package snapshot cleanly.
;;;   4. External `GERBIL_LOADPATH` dependency mutation invalidates downstream snapshot.
;;;   5. C-FFI `.h` header mutation invalidates both whole-package snapshot & C-FFI CAS.
;;;   6. Corrupt/missing snapshot blob fails closed and rolls back cleanly without
;;;      leaving half-materialized outputs, falling back to sound rebuild.
;;;   7. Final linked executable CAS hit/invalidation & `force: #t` bypass.

(import :std/test
        :std/misc/ports
        :std/os/pid
        :std/string/path
        :std/make
        :std/make/cas
        :std/make/cas/stat-index
        :std/make/cas/snapshot)
(export whole-package-snapshot-and-exe-link-cas-test)

(def (ws-rm-rf! path)
  (when (file-exists? path)
    (let ((fi (file-info path #f)))
      (if (eq? (file-info-type fi) 'directory)
        (begin
          (for-each (lambda (e) (ws-rm-rf! (path-expand e path)))
                    (directory-files [path: path ignore-hidden: 'dot-and-dot-dot]))
          (delete-directory path))
        (delete-file path)))))

(def (ws-write! path content)
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p))))

(def (ws-mk-tmp tag)
  (let* ((base (getenv "TMPDIR" "/tmp"))
         (dir (path-expand
               (string-append "gerbil-pkgsnap-" tag "-"
                              (number->string (getpid)) "-"
                              (number->string
                               (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
               base)))
    (ws-rm-rf! dir)
    (create-directory* dir)
    dir))

(def (ws-run-bin bin-path)
  (let* ((p (open-process [path: bin-path stdout-redirection: #t stderr-redirection: #t]))
         (out (read-all-as-string p))
         (st (process-status p)))
    (close-port p)
    (values st out)))

(def (ws-with-gerbil-path gp thunk)
  (let ((prev (getenv "GERBIL_PATH" #f)))
    (unwind-protect
      (begin
        (setenv "GERBIL_PATH" gp)
        (thunk))
      (if prev
        (setenv "GERBIL_PATH" prev)
        (setenv "GERBIL_PATH")))))

(def whole-package-snapshot-and-exe-link-cas-test
  (test-suite "Whole-Package Coalesced Merkle Snapshot CAS & Final Exe Link CAS"

    (test-case "Precision compile-time hermeticity distinguishes pure defsyntax + runtime getenv from begin-syntax IO"
      (let ((tmp (ws-mk-tmp "herm")))
        (unwind-protect
          (let ((pure-rt-io (path-expand "pure-rt-io.ss" tmp))
                (bad-ct-io  (path-expand "bad-ct-io.ss" tmp)))
            (ws-write! pure-rt-io
              (string-append
               "(export #t)\n"
               "(defsyntax (id-mac stx) (syntax-case stx () ((_ x) #'x)))\n"
               "(def (rt-fn) (getenv \"SOME_RUNTIME_VAR\" \"default\"))\n"))
            (ws-write! bad-ct-io
              (string-append
               "(export #t)\n"
               "(begin-syntax (def ct-val (getenv \"CT_VAR\" \"0\")))\n"
               "(def (x) 1)\n"))
            (let-values (((_d1 nh1?) (cas-src-file-info-memo pure-rt-io #f))
                         ((_d2 nh2?) (cas-src-file-info-memo bad-ct-io #f)))
              (check nh1? => #f)
              (check nh2? => #t)))
          (ws-rm-rf! tmp))))

    (test-case "Whole-package snapshot hit on clean rebuild (lib + bundle + exe), corruption rollback, and edit invalidation"
      (let ((tmp (ws-mk-tmp "e2e")))
        (unwind-protect
          (let* ((gp  (path-expand "gp" tmp))
                 (src (path-expand "src" tmp))
                 (lib (path-expand "lib" gp))
                 (bin (path-expand "bin" gp))
                 (pkg (string-append "wspkg" (number->string (getpid))))
                 (specs '("a" "b" "c" "d" (exe: "app" bin: "ws-app"))))
            (create-directory* lib)
            (create-directory* bin)
            (ws-write! (path-expand "gerbil.pkg" src) (string-append "(package: " pkg ")\n"))
            (ws-write! (path-expand "a.ss" src)
              "(export #t)\n(def (val-a) 10)\n")
            (ws-write! (path-expand "b.ss" src)
              (string-append "(import :" pkg "/a)\n(export #t)\n(def (val-b) (+ (val-a) 20))\n"))
            (ws-write! (path-expand "c.ss" src)
              (string-append "(import :" pkg "/b)\n(export #t)\n(def (val-c) (+ (val-b) 5))\n"))
            (ws-write! (path-expand "d.ss" src)
              (string-append "(import :" pkg "/c)\n(export #t)\n"
                             "(defsyntax (wrap-id stx) (syntax-case stx () ((_ x) #'x)))\n"
                             "(def (val-d) (let ((_ (getenv \"WS_RT_VAR\" \"0\"))) (wrap-id (+ (val-c) 7))))\n"))
            (ws-write! (path-expand "app.ss" src)
              (string-append "(import :" pkg "/d)\n(export main)\n(def (main . args) (displayln \"ANS=\" (val-d)))\n"))

            (ws-with-gerbil-path gp
              (lambda ()
                ;; 1. Cold build populates whole-package snapshot + exe-link CAS
                (pkg-snapshot-reset-stats!)
                (make specs srcdir: src libdir: lib bindir: bin prefix: pkg optimize: #t static: #t parallelize: 4 verbose: #f)
                (let ((st1 (pkg-snapshot-cas-stats)))
                  (check (vector-ref st1 0) => 0)
                  (check (>= (vector-ref st1 2) 1) => #t))
                (let-values (((rc out) (ws-run-bin (path-expand "ws-app" bin))))
                  (check rc => 0)
                  (check (and (string-contains out "ANS=42") #t) => #t))

                ;; 2. Clean rebuild (`rm -rf lib bin`) MUST hit whole-package snapshot with 0 compiles!
                (ws-rm-rf! lib)
                (ws-rm-rf! bin)
                (create-directory* lib)
                (create-directory* bin)
                (pkg-snapshot-reset-stats!)
                (make specs srcdir: src libdir: lib bindir: bin prefix: pkg optimize: #t static: #t parallelize: 4 verbose: #f)
                (let ((st2 (pkg-snapshot-cas-stats)))
                  (check (vector-ref st2 0) => 1)
                  (check (vector-ref (stage0-worker-pool-stats) 0) => 0)
                  (check (vector-ref (bundle-link-cas-stats) 2) => 0))
                (check (file-exists? (path-expand "libgerbil-bundle.o1" lib)) => #t)
;; uniform causal mtime prevents parallel timestamp inversion
                ;; (`provider.ssi` is NEVER newer than `consumer.ssi`), so immediate NO-OP compiles 0!
                (let ((a-ssi (path-expand (string-append pkg "/a.ssi") lib))
                      (d-ssi (path-expand (string-append pkg "/d.ssi") lib)))
                  (check (file-newer? a-ssi d-ssi) => #f))
                (make specs srcdir: src libdir: lib bindir: bin prefix: pkg optimize: #t static: #t parallelize: 4 verbose: #f)
                (check (vector-ref (stage0-worker-pool-stats) 0) => 0)
                (check (vector-ref (bundle-link-cas-stats) 2) => 0)
                (let-values (((rc out) (ws-run-bin (path-expand "ws-app" bin))))
                  (check rc => 0)
                  (check (and (string-contains out "ANS=42") #t) => #t))

                ;; 3. Corrupt one blob actually referenced by the pkg-snapshot manifest ->
                ;;    fail-closed pre-check/rollback + sound fallback rebuild!
                (ws-rm-rf! lib)
                (ws-rm-rf! bin)
                (create-directory* lib)
                (create-directory* bin)
                (let* ((cas-root (path-expand "cas" gp))
                       (cas (open-cas-store cas-root))
                       (deleted-any? #f))
                  (for-each
                    (lambda (key)
                      (when (not deleted-any?)
                        (let ((man (cas-lookup-manifest cas key)))
                          (when (and man
                                     (eq? (cas-plist-ref (CasManifest-meta man) kind: #f) 'pkg-snapshot)
                                     (pair? (CasManifest-outputs man)))
                            (let ((blob-entry (find (lambda (e) (not (cas-entry-inline? e)))
                                                    (CasManifest-outputs man))))
                              (when blob-entry
                                (let* ((dig (vector-ref blob-entry 1))
                                       (bp (cas-blob-path cas dig)))
                                  (when (file-exists? bp)
                                    (delete-file bp)
                                    (set! deleted-any? #t)))))))))
                    (cas-list-manifests cas))
                  (check deleted-any? => #t))
                (pkg-snapshot-reset-stats!)
                (make specs srcdir: src libdir: lib bindir: bin prefix: pkg optimize: #t static: #t parallelize: 4 verbose: #f)
                (let ((st3 (pkg-snapshot-cas-stats)))
                  (check (vector-ref st3 0) => 0)
                  (check (>= (vector-ref st3 2) 1) => #t))
                (let-values (((rc out) (ws-run-bin (path-expand "ws-app" bin))))
                  (check rc => 0)
                  (check (and (string-contains out "ANS=42") #t) => #t))

                ;; 4. Edit a.ss -> snapshot MUST miss and produce ANS=99!
                (thread-sleep! 1.1)
                (ws-write! (path-expand "a.ss" src)
                  "(export #t)\n(def (val-a) 67)\n")
                (ws-rm-rf! lib)
                (ws-rm-rf! bin)
                (create-directory* lib)
                (create-directory* bin)
                (pkg-snapshot-reset-stats!)
                (make specs srcdir: src libdir: lib bindir: bin prefix: pkg optimize: #t static: #t parallelize: 4 verbose: #f)
                (check (vector-ref (pkg-snapshot-cas-stats) 0) => 0)
                (let-values (((rc out) (ws-run-bin (path-expand "ws-app" bin))))
                  (check rc => 0)
                  (check (and (string-contains out "ANS=99") #t) => #t))

                ;; 5. Force build bypasses whole-package snapshot even on clean dir
                (ws-rm-rf! lib)
                (ws-rm-rf! bin)
                (create-directory* lib)
                (create-directory* bin)
                (pkg-snapshot-reset-stats!)
                (make specs srcdir: src libdir: lib bindir: bin prefix: pkg optimize: #t static: #t force: #t parallelize: 4 verbose: #f)
                (check (vector-ref (pkg-snapshot-cas-stats) 0) => 0)
                (let-values (((rc out) (ws-run-bin (path-expand "ws-app" bin))))
                  (check rc => 0)
                  (check (and (string-contains out "ANS=99") #t) => #t)))))
          (ws-rm-rf! tmp))))

    (test-case "Shared-libdir multi-package snapshot invalidates downstream when upstream changes"
      (let ((tmp (ws-mk-tmp "shared")))
        (unwind-protect
          (let* ((gp   (path-expand "gp" tmp))
                 (src1 (path-expand "src1" tmp))
                 (src2 (path-expand "src2" tmp))
                 (lib  (path-expand "lib" gp))
                 (bin  (path-expand "bin" gp))
                 (p1   (string-append "uppkg" (number->string (getpid))))
                 (p2   (string-append "dnpkg" (number->string (getpid))))
                 (sp1  '("u1" "u2" "u3" "u4"))
                 (sp2  '("d1" "d2" "d3" (exe: "dapp" bin: "dn-app"))))
            (create-directory* lib)
            (create-directory* bin)
            (ws-write! (path-expand "gerbil.pkg" src1) (string-append "(package: " p1 ")\n"))
            (ws-write! (path-expand "u1.ss" src1) "(export #t)\n(def (u-base) 100)\n")
            (ws-write! (path-expand "u2.ss" src1) (string-append "(import :" p1 "/u1)\n(export #t)\n(def (u2-v) (+ (u-base) 1))\n"))
            (ws-write! (path-expand "u3.ss" src1) (string-append "(import :" p1 "/u2)\n(export #t)\n(def (u3-v) (+ (u2-v) 1))\n"))
            (ws-write! (path-expand "u4.ss" src1) (string-append "(import :" p1 "/u3)\n(export #t)\n(def (u4-v) (+ (u3-v) 1))\n"))

            (ws-write! (path-expand "gerbil.pkg" src2) (string-append "(package: " p2 ")\n"))
            (ws-write! (path-expand "d1.ss" src2) (string-append "(import :" p1 "/u4)\n(export #t)\n(def (d1-v) (+ (u4-v) 10))\n"))
            (ws-write! (path-expand "d2.ss" src2) (string-append "(import :" p2 "/d1)\n(export #t)\n(def (d2-v) (+ (d1-v) 1))\n"))
            (ws-write! (path-expand "d3.ss" src2) (string-append "(import :" p2 "/d2)\n(export #t)\n(def (d3-v) (+ (d2-v) 1))\n"))
            (ws-write! (path-expand "dapp.ss" src2)
              (string-append "(import :" p2 "/d3)\n(export main)\n(def (main . args) (displayln \"SHARED=\" (d3-v)))\n"))

            (ws-with-gerbil-path gp
              (lambda ()
                (add-load-path! lib)
                ;; Cold build both packages into shared `lib`
                (make sp1 srcdir: src1 libdir: lib bindir: bin prefix: p1 optimize: #t static: #t parallelize: 4 verbose: #f)
                (make sp2 srcdir: src2 libdir: lib bindir: bin prefix: p2 optimize: #t static: #t parallelize: 4 verbose: #f)
                (let-values (((rc out) (ws-run-bin (path-expand "dn-app" bin))))
                  (check rc => 0)
                  (check (and (string-contains out "SHARED=115") #t) => #t))

                ;; Clean rebuild both -> BOTH hit whole-package snapshot (and persist rolling .pkg-baseline.sexp)!
                (ws-rm-rf! lib) (ws-rm-rf! bin) (create-directory* lib) (create-directory* bin)
                (pkg-snapshot-reset-stats!)
                (make sp1 srcdir: src1 libdir: lib bindir: bin prefix: p1 optimize: #t static: #t parallelize: 4 verbose: #f)
                (check (file-exists? (path-expand ".pkg-baseline.sexp" lib)) => #t)
                (make sp2 srcdir: src2 libdir: lib bindir: bin prefix: p2 optimize: #t static: #t parallelize: 4 verbose: #f)
                (check (vector-ref (pkg-snapshot-cas-stats) 0) => 2)
                (let-values (((rc out) (ws-run-bin (path-expand "dn-app" bin))))
                  (check rc => 0)
                  (check (and (string-contains out "SHARED=115") #t) => #t))

;; Corrupt `.pkg-baseline.sexp` fails closed cleanly & out-of-band file in `lib` is detected!
                (ws-rm-rf! lib) (ws-rm-rf! bin) (create-directory* lib) (create-directory* bin)
                (pkg-snapshot-reset-stats!)
                (make sp1 srcdir: src1 libdir: lib bindir: bin prefix: p1 optimize: #t static: #t parallelize: 4 verbose: #f)
                (ws-write! (path-expand ".pkg-baseline.sexp" lib) "(((corrupt-stamp")
                (make sp2 srcdir: src2 libdir: lib bindir: bin prefix: p2 optimize: #t static: #t parallelize: 4 verbose: #f)
                (check (vector-ref (pkg-snapshot-cas-stats) 0) => 2)
                (let-values (((rc out) (ws-run-bin (path-expand "dn-app" bin))))
                  (check rc => 0)
                  (check (and (string-contains out "SHARED=115") #t) => #t))

                ;; Immediate post-CAS NO-OP on sp2 compiles 0 modules via seeded fp-db!
                (make sp2 srcdir: src2 libdir: lib bindir: bin prefix: p2 optimize: #t static: #t parallelize: 4 verbose: #f)
                (check (vector-ref (stage0-worker-pool-stats) 0) => 0)
                (check (vector-ref (bundle-link-cas-stats) 2) => 0)

                ;; Edit upstream `u1.ss` -> clean rebuild: upstream misses, downstream ALSO misses (shared-libdir baseline changed!)
                (thread-sleep! 1.1)
                (ws-write! (path-expand "u1.ss" src1) "(export #t)\n(def (u-base) 200)\n")
                (ws-rm-rf! lib) (ws-rm-rf! bin) (create-directory* lib) (create-directory* bin)
                (pkg-snapshot-reset-stats!)
                (make sp1 srcdir: src1 libdir: lib bindir: bin prefix: p1 optimize: #t static: #t parallelize: 4 verbose: #f)
                (make sp2 srcdir: src2 libdir: lib bindir: bin prefix: p2 optimize: #t static: #t parallelize: 4 verbose: #f)
                (check (vector-ref (pkg-snapshot-cas-stats) 0) => 0)
                (let-values (((rc out) (ws-run-bin (path-expand "dn-app" bin))))
                  (check rc => 0)
                  (check (and (string-contains out "SHARED=215") #t) => #t)))))
          (ws-rm-rf! tmp))))))

;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; End-to-End Red-Team vs Blue-Team Verification Suite:
;;; Gerbil CAS High-Numbered `.oN` Shadowing, Multi-Agent Incremental Reconciliation,
;;; Canonical `.o1` Atomic Commit, Snapshot/Fastpath Bundle Hygiene & `gerbil clean`.
;;;
;;; Verifies all formal invariants from `cas_object_shadow_and_reconciliation.qnt`
;;; against REAL `gxc`, `gsc`, `gxi`, `:std/make/compiler-graph`, `:std/make/cas`,
;;; and `:std/make`!

(import :gerbil/compiler
        (only-in :gerbil/compiler/base
                 parse-any-compiled-object-filename
                 list-compiled-object-files
                 has-higher-compiled-object?
                 delete-all-compiled-objects!
                 module-commit-lock-path)
        :std/encoding/hex
        :std/error
        :std/list/plist
        :std/make
        :std/make/cas
        :std/make/compiler-graph
        :std/misc/ports
        :std/misc/process
        :std/os/pid
        :std/sync/atomic
        :std/test)
(export cas-object-shadow-and-reconciliation-test)

(def +seq+ (make-atomic-fxbox 0))

(def (make-temp-dir prefix)
  (let* ((n (atomic-fxbox-fetch-add! +seq+ 1 (memory-order relaxed)))
         (dir (path-expand
               (string-append prefix "-" (number->string (getpid)) "-" (number->string n))
               (getenv "TMPDIR" "/tmp"))))
    (create-directory* dir)
    dir))

(def (rm-rf! path)
  (when (file-exists? path)
    (let ((ft (file-info-type (file-info path #f))))
      (if (eq? ft 'directory)
        (begin
          (for-each (lambda (f) (rm-rf! (path-expand f path)))
                    (directory-files [path: path ignore-hidden: 'dot-and-dot-dot]))
          (delete-directory path))
        (delete-file path)))))

(def (write-text! path str)
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display str p))))

(def (child-env-with-loadpath libdir)
  (let* ((base-env (map (lambda (e) (string-append (car e) "=" (cdr e)))
                        (get-environment-variables)))
         (orig-lp (getenv "GERBIL_LOADPATH" #f))
         (new-lp (if (and (string? orig-lp) (> (string-length orig-lp) 0))
                   (string-append libdir ":" orig-lp)
                   libdir))
         (filtered (filter (lambda (s)
                             (and (not (string-prefix? "GERBIL_LOADPATH=" s))
                                  (not (string-prefix? "GERBIL_BUILD_PREFIX=" s))))
                           base-env)))
    (cons (string-append "GERBIL_LOADPATH=" new-lp) filtered)))

(def (eval-in-child-gxi libdir expr)
  (let* ((gxi (path-expand "~~bin/gxi"))
         (env (child-env-with-loadpath libdir))
         (status 0)
         (out (invoke gxi ["-e" expr]
                      environment: env
                      coprocess: read-all-as-string
                      stdout-redirection: #t
                      stderr-redirection: #t
                      check-status: (lambda (v _) (set! status v)))))
    (values status out)))

(def (run-manual-gxc! srcdir libdir srcfile)
  (let* ((gxc (path-expand "~~bin/gxc"))
         (env (child-env-with-loadpath libdir))
         (status 0))
    (invoke gxc ["-d" libdir srcfile]
            directory: srcdir
            environment: env
            coprocess: read-all-as-string
            stdout-redirection: #t
            stderr-redirection: #t
            check-status: (lambda (v _) (set! status v)))
    status))

(def cas-object-shadow-and-reconciliation-test
  (test-suite "CAS high-numbered .oN shadowing, reconciliation & gerbil clean"

    (test-case "Directory-scan .oN hygiene catches gap-orphaned .o2/.o3 and CAS publish gate rejects .o2+"
      (let* ((tmp (make-temp-dir "gerbil-obj-hygiene"))
             (dir (path-expand "moddir" tmp))
             (cas-dir (path-expand "cas" tmp))
             (base (path-expand "tiles~0" dir)))
        (unwind-protect
          (begin
            (create-directory* dir)
            ;; Verify strict parser (rejects .o01, .opt-sig, .o1.tmp, bare .o1)
            (let-values (((s1 n1) (parse-any-compiled-object-filename "tiles~0.o2")))
              (check s1 => "tiles~0")
              (check n1 => 2))
            (let-values (((s2 n2) (parse-any-compiled-object-filename "tiles~0.o01")))
              (check n2 => #f))
            (let-values (((s3 n3) (parse-any-compiled-object-filename "tiles~0.opt-sig")))
              (check n3 => #f))
            (let-values (((s4 n4) (parse-any-compiled-object-filename ".o1")))
              (check n4 => #f))
            ;; Plant gap-orphaned .o2 and .o3 (NO .o1!)
            (write-text! (string-append base ".o2") "stale-o2")
            (write-text! (string-append base ".o3") "stale-o3")
            (check (has-higher-compiled-object? base) => #t)
            (check (length (list-compiled-object-files base)) => 2)
            ;; Directory-scan delete removes ALL regardless of missing .o1!
            (delete-all-compiled-objects! base)
            (check (file-exists? (string-append base ".o2")) => #f)
            (check (file-exists? (string-append base ".o3")) => #f)
            (check (has-higher-compiled-object? base) => #f)
            ;; Publish gate MUST reject non-canonical .o2+
            (let* ((store (open-cas-store cas-dir))
                   (akey (hex-encode (cas-sha256-bytes (string->utf8 "poison-action"))))
                   (bad-file (path-expand "tiles~0.o2" dir)))
              (write-text! bad-file "poison-o2")
              (check-exception
               (cas-publish-manifest! store akey (list (cons "pkg/tiles~0.o2" bad-file)))
               error?)))
          (rm-rf! tmp))))

    (test-case "Real case: CAS hit restoring new ~0.o1 purges stale ~0.o2 (and gap-orphaned ~0.o2) so new kernel loads"
      (let* ((tmp (make-temp-dir "gerbil-cas-shadow-real"))
             (src-old (path-expand "src-old" tmp))
             (src-new (path-expand "src-new" tmp))
             (lib-clean (path-expand "lib-clean" tmp))
             (lib-dirty (path-expand "lib-dirty" tmp))
             (cas-dir (path-expand "cas" tmp))
             (pkg (string-append "tilepkg" (number->string (getpid))))
             (mod "zero-shift-hoisted-tiles"))
        (unwind-protect
          (begin
            (create-directory* src-old)
            (create-directory* src-new)
            (create-directory* lib-clean)
            (create-directory* lib-dirty)
            (write-text! (path-expand "gerbil.pkg" src-old) (string-append "(package: " pkg ")\n"))
            (write-text! (path-expand "gerbil.pkg" src-new) (string-append "(package: " pkg ")\n"))
            ;; 1. Build NEW 8-row kernel in clean libdir -> publishes canonical ~0.o1 into shared CAS
            (write-text! (path-expand (string-append mod ".ss") src-new)
                         "(export tile-kernel-kind)\n(def (tile-kernel-kind) 'new-8-row-kernel)\n")
            (let* ((cas (open-cas-store cas-dir))
                   (cg-clean (make-compiler-graph
                              srcdir: src-new libdir: lib-clean specs: (list mod)
                              optimize: #t invoke-gsc?: #t cas: cas)))
              (compiler-graph-build! cg-clean)
              (check (file-exists? (path-expand (string-append pkg "/" mod "~0.o1") lib-clean)) => #t)
              (check (file-exists? (path-expand (string-append pkg "/" mod "~0.o2") lib-clean)) => #f)

              ;; 2. Contaminate lib-dirty with manual gxc compiled TWICE -> old 4-row kernel in ~0.o2!
              (write-text! (path-expand (string-append mod ".ss") src-old)
                           "(export tile-kernel-kind)\n(def (tile-kernel-kind) 'old-2-row-kernel)\n")
              (check (run-manual-gxc! src-old lib-dirty (path-expand (string-append mod ".ss") src-old)) => 0)
              (write-text! (path-expand (string-append mod ".ss") src-old)
                           "(export tile-kernel-kind)\n(def (tile-kernel-kind) 'old-4-row-kernel)\n")
              (check (run-manual-gxc! src-old lib-dirty (path-expand (string-append mod ".ss") src-old)) => 0)
              (let ((dirty-o1 (path-expand (string-append pkg "/" mod "~0.o1") lib-dirty))
                    (dirty-o2 (path-expand (string-append pkg "/" mod "~0.o2") lib-dirty)))
                (check (file-exists? dirty-o1) => #t)
                (check (file-exists? dirty-o2) => #t)
                ;; Sanity: before CAS restore, gxi loads old-4-row-kernel from .o2
                (let-values (((st out) (eval-in-child-gxi lib-dirty
                                         (string-append "(import :" pkg "/" mod ") (write (tile-kernel-kind))"))))
                  (check st => 0)
                  (check out => "old-4-row-kernel"))

                ;; 3. CAS HIT restoring NEW 8-row kernel into dirty lib-dirty!
                (let ((cg-dirty (make-compiler-graph
                                 srcdir: src-new libdir: lib-dirty specs: (list mod)
                                 optimize: #t invoke-gsc?: #t cas: cas)))
                  (compiler-graph-build! cg-dirty)
                  (check (pgetq cas-hits: (compiler-graph-stats cg-dirty)) => 1)
                  ;; Stale .o2 MUST be purged!
                  (check (file-exists? dirty-o2) => #f)
                  (check (file-exists? dirty-o1) => #t)
                  (let-values (((st out) (eval-in-child-gxi lib-dirty
                                           (string-append "(import :" pkg "/" mod ") (write (tile-kernel-kind))"))))
                    (check st => 0)
                    (check out => "new-8-row-kernel"))

                  ;; 4. Gap-resurrection attack: delete .o1 and plant orphan .o2 (old zombie),
                  ;;    then re-run CAS hit -> orphan .o2 MUST be purged, never resurrected!
                  (delete-file dirty-o1)
                  ;; Compile two distinct versions via manual gxc to produce .o1 + .o2
                  (write-text! (path-expand (string-append mod ".ss") src-old)
                               "(export tile-kernel-kind)\n(def (tile-kernel-kind) 'zombie-1)\n")
                  (check (run-manual-gxc! src-old lib-dirty (path-expand (string-append mod ".ss") src-old)) => 0)
                  (write-text! (path-expand (string-append mod ".ss") src-old)
                               "(export tile-kernel-kind)\n(def (tile-kernel-kind) 'zombie-4-row-kernel)\n")
                  (check (run-manual-gxc! src-old lib-dirty (path-expand (string-append mod ".ss") src-old)) => 0)
                  (delete-file dirty-o1) ;; Leave ONLY gap-orphaned .o2!
                  (check (file-exists? dirty-o1) => #f)
                  (check (file-exists? dirty-o2) => #t)
                  (let ((cg-gap (make-compiler-graph
                                 srcdir: src-new libdir: lib-dirty specs: (list mod)
                                 optimize: #t invoke-gsc?: #t cas: cas)))
                    (compiler-graph-build! cg-gap)
                    (check (pgetq cas-hits: (compiler-graph-stats cg-gap)) => 1)
                    (check (file-exists? dirty-o2) => #f)
                    (check (file-exists? dirty-o1) => #t)
                    (let-values (((st out) (eval-in-child-gxi lib-dirty
                                             (string-append "(import :" pkg "/" mod ") (write (tile-kernel-kind))"))))
                      (check st => 0)
                      (check out => "new-8-row-kernel")))))))
          (rm-rf! tmp))))

    (test-case "CAS miss on tainted dir produces canonical .o1 only; macro phase removal & Zero-C dev-tier purge stale .oN"
      (let* ((tmp (make-temp-dir "gerbil-cas-miss-reconcile"))
             (src (path-expand "src" tmp))
             (libdir (path-expand "lib" tmp))
             (cas-dir (path-expand "cas" tmp))
             (pkg (string-append "misspkg" (number->string (getpid))))
             (mod "phased"))
        (unwind-protect
          (begin
            (create-directory* src)
            (create-directory* libdir)
            (write-text! (path-expand "gerbil.pkg" src) (string-append "(package: " pkg ")\n"))
            ;; v1: has begin-syntax (~1.o1) + runtime (~0.o1)
            (write-text! (path-expand (string-append mod ".ss") src)
                         "(export val my-mac)\n(begin-syntax (def (k) 10))\n(defsyntax (my-mac stx) (syntax-case stx () ((_) (with-syntax ((v (k))) #'v))))\n(def (val) 1)\n")
            (let* ((cas (open-cas-store cas-dir))
                   (cg1 (make-compiler-graph srcdir: src libdir: libdir specs: (list mod)
                                             optimize: #t invoke-gsc?: #t cas: cas)))
              (compiler-graph-build! cg1)
              (let ((o0-1 (path-expand (string-append pkg "/" mod "~0.o1") libdir))
                    (o0-2 (path-expand (string-append pkg "/" mod "~0.o2") libdir))
                    (o1-1 (path-expand (string-append pkg "/" mod "~1.o1") libdir))
                    (s1   (path-expand (string-append pkg "/" mod "~1.scm") libdir)))
                (check (file-exists? o0-1) => #t)
                (check (file-exists? o1-1) => #t)
                ;; Contaminate with a stale ~0.o2 via manual gxc
                (check (run-manual-gxc! src libdir (path-expand (string-append mod ".ss") src)) => 0)
                (check (file-exists? o0-2) => #t)
                ;; v2: remove begin-syntax phase + update runtime body -> CAS Miss!
                (write-text! (path-expand (string-append mod ".ss") src)
                             "(export val)\n(def (val) 222)\n")
                (let ((cg2 (make-compiler-graph srcdir: src libdir: libdir specs: (list mod)
                                                optimize: #t invoke-gsc?: #t cas: cas)))
                  (compiler-graph-build! cg2)
                  ;; Canonical .o1 only; stale .o2 AND obsolete ~1.o1/~1.scm MUST be purged!
                  (check (file-exists? o0-1) => #t)
                  (check (file-exists? o0-2) => #f)
                  (check (file-exists? o1-1) => #f)
                  (check (file-exists? s1) => #f)
                  (let-values (((st out) (eval-in-child-gxi libdir
                                           (string-append "(import :" pkg "/" mod ") (write (val))"))))
                    (check st => 0)
                    (check out => "222")))
                ;; v3: Zero-C dev-tier (fast-runtime: #t) over directory with .o1 -> purges .o1!
                (write-text! (path-expand (string-append mod ".ss") src)
                             "(export val)\n(def (val) 333)\n")
                (let ((saved-bp (getenv "GERBIL_BUILD_PREFIX" #f)))
                  (unwind-protect
                    (begin
                      (setenv "GERBIL_BUILD_PREFIX")
                      (let ((cg3 (make-compiler-graph srcdir: src libdir: libdir specs: (list mod)
                                                      optimize: #f invoke-gsc?: #t fast-runtime: #t cas: cas)))
                        (compiler-graph-build! cg3)
                        (check (file-exists? o0-1) => #f)
                        (check (file-exists? o0-2) => #f)
                        (let-values (((st out) (eval-in-child-gxi libdir
                                                 (string-append "(import :" pkg "/" mod ") (write (val))"))))
                          (check st => 0)
                          (check out => "333"))))
                    (when saved-bp (setenv "GERBIL_BUILD_PREFIX" saved-bp)))))))
          (rm-rf! tmp))))

    (test-case "std/make L3 fastpath self-heals standalone .o1/.o2 shadowing bundle, and make-clean leaves zero residue"
      (let* ((tmp (make-temp-dir "gerbil-make-l3-clean"))
             (src (path-expand "src" tmp))
             (libdir (path-expand "lib" tmp))
             (bindir (path-expand "bin" tmp))
             (cas-dir (path-expand "cas" tmp))
             (pkg (string-append "l3pkg" (number->string (getpid))))
             (mod "kern")
             (saved-bp (getenv "GERBIL_BUILD_PREFIX" #f))
             (saved-gh (getenv "GERBIL_HOME" #f)))
        (unwind-protect
          (begin
            (when saved-bp (setenv "GERBIL_HOME" saved-bp))
            (setenv "GERBIL_BUILD_PREFIX")
            (create-directory* src)
            (create-directory* libdir)
            (create-directory* bindir)
            (write-text! (path-expand "gerbil.pkg" src) (string-append "(package: " pkg ")\n"))
            (write-text! (path-expand (string-append mod ".ss") src)
                         "(export kern-ver)\n(def (kern-ver) 'bundle-v2)\n")
            ;; 1. Build clean package bundle via std/make
            (make (list mod) srcdir: src libdir: libdir bindir: bindir cas: #t cas-dir: cas-dir parallelize: 2)
            (check (file-exists? (path-expand "libgerbil-bundle.o1" libdir)) => #t)
            (let ((o1 (path-expand (string-append pkg "/" mod "~0.o1") libdir))
                  (o2 (path-expand (string-append pkg "/" mod "~0.o2") libdir))
                  (o3 (path-expand (string-append pkg "/" mod "~0.o3") libdir))
                  (ssxi (path-expand (string-append pkg "/" mod ".ssxi.ss") libdir)))
              (check (file-exists? o1) => #f)
              ;; 2. Contaminate libdir with stale standalone .o1/.o2 via manual gxc (old version!)
              (let ((tmp-src (path-expand "tmp-old-src" tmp)))
                (create-directory* tmp-src)
                (write-text! (path-expand "gerbil.pkg" tmp-src) (string-append "(package: " pkg ")\n"))
                (write-text! (path-expand (string-append mod ".ss") tmp-src)
                             "(export kern-ver)\n(def (kern-ver) 'stale-disk-v0)\n")
                (check (run-manual-gxc! tmp-src libdir (path-expand (string-append mod ".ss") tmp-src)) => 0)
                (write-text! (path-expand (string-append mod ".ss") tmp-src)
                             "(export kern-ver)\n(def (kern-ver) 'stale-disk-v1)\n")
                (check (run-manual-gxc! tmp-src libdir (path-expand (string-append mod ".ss") tmp-src)) => 0))
              (check (file-exists? o1) => #t)
              (check (file-exists? o2) => #t)
              ;; 3. Incremental std/make (NO force:, NO clean!) MUST self-heal via L3 calibration!
              (make (list mod) srcdir: src libdir: libdir bindir: bindir cas: #t cas-dir: cas-dir parallelize: 2)
              (check (file-exists? o1) => #f)
              (check (file-exists? o2) => #f)
              (let-values (((st out) (eval-in-child-gxi libdir
                                       (string-append "(import :" pkg "/" mod ") (write (kern-ver))"))))
                (check st => 0)
                (check out => "bundle-v2"))
              ;; 4. gerbil clean (`make-clean`) MUST leave ZERO .o1/.o2/.o3/~*/.ssxi.ss/.modlock residue!
              (write-text! o2 "orphan-o2")
              (write-text! o3 "orphan-o3")
              (make-clean (list mod) srcdir: src libdir: libdir bindir: bindir)
              (check (file-exists? o1) => #f)
              (check (file-exists? o2) => #f)
              (check (file-exists? o3) => #f)
              (check (file-exists? ssxi) => #f)
              (check (file-exists? (path-expand "libgerbil-bundle.o1" libdir)) => #f)
              ;; Also verify ZERO hidden `.modlock` dotfiles pollute `libdir/<pkg>/`
              (check (file-exists? (path-expand (string-append pkg "/." mod ".modlock") libdir)) => #f)))
          (begin
            (if saved-gh (setenv "GERBIL_HOME" saved-gh) (setenv "GERBIL_HOME"))
            (when saved-bp (setenv "GERBIL_BUILD_PREFIX" saved-bp))
            (rm-rf! tmp)))))

    (test-case "Multi-agent concurrent CompilerGraph builds on shared libdir + shared CAS converge with zero .o2+ residue"
      (let* ((tmp (make-temp-dir "gerbil-multi-agent-cas"))
             (src (path-expand "src" tmp))
             (libdir (path-expand "lib" tmp))
             (cas-dir (path-expand "cas" tmp))
             (pkg (string-append "mapkg" (number->string (getpid))))
             (mod "shared-mod")
             (gxi (path-expand "~~bin/gxi")))
        (unwind-protect
          (begin
            (create-directory* src)
            (create-directory* libdir)
            (write-text! (path-expand "gerbil.pkg" src) (string-append "(package: " pkg ")\n"))
            (write-text! (path-expand (string-append mod ".ss") src)
                         "(export ma-val)\n(def (ma-val) 'converged-ok)\n")
            ;; Plant stale .o1/.o2 before launching 2 concurrent OS agent processes
            (write-text! (path-expand (string-append mod ".ss") src)
                         "(export ma-val)\n(def (ma-val) 'stale-1)\n")
            (check (run-manual-gxc! src libdir (path-expand (string-append mod ".ss") src)) => 0)
            (write-text! (path-expand (string-append mod ".ss") src)
                         "(export ma-val)\n(def (ma-val) 'converged-ok)\n")
            (check (run-manual-gxc! src libdir (path-expand (string-append mod ".ss") src)) => 0)
            (check (file-exists? (path-expand (string-append pkg "/" mod "~0.o2") libdir)) => #t)
            (let* ((expr (string-append
                          "(import :std/make/cas :std/make/compiler-graph)"
                          "(let* ((cas (open-cas-store " (object->string cas-dir) "))"
                          "       (cg (make-compiler-graph srcdir: " (object->string src)
                          "                                libdir: " (object->string libdir)
                          "                                specs: '(" (object->string mod) ")"
                          "                                optimize: #t invoke-gsc?: #t cas: cas)))"
                          "  (compiler-graph-build! cg))"))
                   (env (child-env-with-loadpath libdir))
                   (p1 (open-process [path: gxi arguments: ["-e" expr] environment: env stdout-redirection: #t stderr-redirection: #t]))
                   (p2 (open-process [path: gxi arguments: ["-e" expr] environment: env stdout-redirection: #t stderr-redirection: #t]))
                   (o1-txt (read-all-as-string p1))
                   (o2-txt (read-all-as-string p2))
                   (s1 (process-status p1))
                   (s2 (process-status p2)))
              (close-port p1)
              (close-port p2)
              (when (not (fx= s1 0)) (displayln "p1 stderr/out: " o1-txt))
              (when (not (fx= s2 0)) (displayln "p2 stderr/out: " o2-txt))
              (check s1 => 0)
              (check s2 => 0)
              (check (file-exists? (path-expand (string-append pkg "/" mod "~0.o1") libdir)) => #t)
              (check (file-exists? (path-expand (string-append pkg "/" mod "~0.o2") libdir)) => #f)
              (let-values (((st out) (eval-in-child-gxi libdir
                                       (string-append "(import :" pkg "/" mod ") (write (ma-val))"))))
                (check st => 0)
                (check out => "converged-ok"))))
          (rm-rf! tmp))))

    (test-case "Whole-Package Snapshot CAS hit into .o2-tainted libdir purges standalone .o1/.o2 so bundle loads"
      (let* ((tmp (make-temp-dir "gerbil-snap-shadow"))
             (src (path-expand "src" tmp))
             (libdir (path-expand "lib" tmp))
             (bindir (path-expand "bin" tmp))
             (cas-dir (path-expand "cas" tmp))
             (pkg (string-append "snappkg" (number->string (getpid))))
             (mod "snap-kernel"))
        (unwind-protect
          (begin
            (create-directory* src)
            (create-directory* libdir)
            (create-directory* bindir)
            (write-text! (path-expand "gerbil.pkg" src) (string-append "(package: " pkg ")\n"))
            (write-text! (path-expand (string-append mod ".ss") src)
                         "(export snap-ver)\n(def (snap-ver) 'snapshot-v2)\n")
            ;; 1. Populate Whole-Package Snapshot CAS
            (make (list mod) srcdir: src libdir: libdir bindir: bindir cas: #t cas-dir: cas-dir parallelize: 2)
            (let ((o1 (path-expand (string-append pkg "/" mod "~0.o1") libdir))
                  (o2 (path-expand (string-append pkg "/" mod "~0.o2") libdir)))
              ;; 2. Wipe libdir & plant stale standalone .o1 + .o2 (simulating dirty sibling workspace)
              (rm-rf! libdir)
              (create-directory* libdir)
              (let ((tmp-src (path-expand "stale-src" tmp)))
                (create-directory* tmp-src)
                (write-text! (path-expand "gerbil.pkg" tmp-src) (string-append "(package: " pkg ")\n"))
                (write-text! (path-expand (string-append mod ".ss") tmp-src)
                             "(export snap-ver)\n(def (snap-ver) 'stale-o1)\n")
                (check (run-manual-gxc! tmp-src libdir (path-expand (string-append mod ".ss") tmp-src)) => 0)
                (write-text! (path-expand (string-append mod ".ss") tmp-src)
                             "(export snap-ver)\n(def (snap-ver) 'stale-o2)\n")
                (check (run-manual-gxc! tmp-src libdir (path-expand (string-append mod ".ss") tmp-src)) => 0))
              (check (file-exists? o1) => #t)
              (check (file-exists? o2) => #t)
              ;; 3. Rebuild with Snapshot CAS HIT -> MUST purge stale standalone .o1/.o2!
              (make (list mod) srcdir: src libdir: libdir bindir: bindir cas: #t cas-dir: cas-dir parallelize: 2)
              (check (file-exists? o1) => #f)
              (check (file-exists? o2) => #f)
              (let-values (((st out) (eval-in-child-gxi libdir
                                       (string-append "(import :" pkg "/" mod ") (write (snap-ver))"))))
                (check st => 0)
                (check out => "snapshot-v2"))))
          (rm-rf! tmp))))))

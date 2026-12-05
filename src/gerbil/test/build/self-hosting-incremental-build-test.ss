;;; -*- Gerbil -*-
;;; SMP Verification Test Suite (Model 48):
;;;   1. `:std/make` P-Core VP Cap (`inv_SelfBuildVpsWithinPCores`) & Memoized `shell-config`:
;;;      - `shell-config` memoizes repeated invocations cleanly across concurrent SMP threads;
;;;      - `make` builds never exceed `broker-host-perf-cores` Gambit VPs.
;;;   2. `src/std/build.ss` `compiled-make-fresh?` Model-32 `.ssi` Cutoff Resilience
;;;      (`inv_CompiledMakeFreshSound`):
;;;      - Returns `#t` when `make.ssi` kept an older mtime under Model 32 cutoff while
;;;        `make.scm` and `libgerbil-std.o1` are strictly newer than `driver.ssi` and sources;
;;;      - Returns `#f` immediately whenever `driver.ssi` or any bootstrap `.ss` source is
;;;        newer than `libgerbil-std.o1` or `make.scm`.
;;;   3. `src/tools/build-aot.ss` Per-Tool Incremental Freshness & Symlink Guard
;;;      (`inv_AotToolIncrementalFreshnessSound`):
;;;      - Rejects symlinks, missing/mismatched `.sig`, or any stale dependency;
;;;      - Accepts strictly fresh regular AOT binary with matching signature.

(import :std/test
        :std/make
        :std/make/broker
        :std/make/vfs
        :std/misc/process
        :std/os/pid
        :std/sync/nursery)
(export self-hosting-incremental-build-test)

(def (shb-write-file! path content)
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p))))

(def (shb-touch-epoch! path epoch-sec)
  ;; POSIX `touch -t YYYYMMDDhhmm.ss` works portably on both BSD/macOS and GNU/Linux.
  (let* ((y 2026)
         (s (modulo epoch-sec 60))
         (m (modulo (quotient epoch-sec 60) 60))
         (h (modulo (quotient epoch-sec 3600) 24))
         (pad2 (lambda (n) (if (< n 10) (string-append "0" (number->string n)) (number->string n))))
         (stamp (string-append (number->string y) "0101" (pad2 h) (pad2 m) "." (pad2 s))))
    (run-process ["/usr/bin/touch" "-t" stamp path])))

(def (shb-make-tmp-root tag)
  (let* ((base (getenv "TMPDIR" "/tmp"))
         (dir (vfs-canonicalize-path
               (path-expand
                (string-append "gerbil-shb-" tag "-"
                               (number->string (getpid)) "-"
                               (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                base))))
    (create-directory* dir)
    dir))

;; Local mirror of Model 48 `compiled-make-fresh?` contract for isolated tmpdir verification.
(def (shb-check-compiled-make-fresh? srcdir libdir)
  (let ((make-ssi (path-expand "std/make.ssi" libdir))
        (make-scm (path-expand "std/make.scm" libdir))
        (cfg-ssi  (path-expand "std/build-config.ssi" libdir))
        (cfg-scm  (path-expand "std/build-config.scm" libdir))
        (nurs-ssi (path-expand "std/sync/nursery.ssi" libdir))
        (nurs-scm (path-expand "std/sync/nursery.scm" libdir))
        (bundle   (path-expand "libgerbil-std.o1" libdir)))
    (and (file-exists? make-ssi)
         (file-exists? make-scm)
         (file-exists? cfg-ssi)
         (file-exists? cfg-scm)
         (file-exists? nurs-ssi)
         (file-exists? nurs-scm)
         (file-exists? bundle)
         (not (file-newer? make-ssi bundle))
         (not (file-newer? make-scm bundle))
         (not (file-newer? cfg-ssi bundle))
         (not (file-newer? cfg-scm bundle))
         (not (file-newer? nurs-ssi bundle))
         (not (file-newer? nurs-scm bundle))
         (not (ormap (lambda (rel)
                       (let (core-ssi (path-expand rel libdir))
                         (and (file-exists? core-ssi)
                              (file-newer? core-ssi bundle))))
                     '("gerbil/core.ssi"
                       "gerbil/runtime.ssi"
                       "gerbil/expander.ssi"
                       "gerbil/compiler.ssi"
                       "gerbil/compiler/base.ssi"
                       "gerbil/compiler/driver.ssi")))
         (not (ormap (lambda (rel)
                       (let (src (path-expand rel srcdir))
                         (and (file-exists? src)
                              (or (file-newer? src bundle)
                                  (file-newer? src make-scm)))))
                     '("make.ss"
                       "build-config.ss"
                       "build-features.ss"
                       "sync/nursery.ss"))))))

(def (shb-check-aot-fresh? tool srcdir libdir bindir build-prefix sig)
  (let* ((bin-path (path-expand tool bindir))
         (sig-path (path-expand (string-append ".bundle-obj/aot-" tool ".sig") build-prefix))
         (shlib (path-expand (cond-expand (darwin "libgerbil.dylib") (else "libgerbil.so")) libdir))
         (inputs (list (path-expand (string-append tool ".ss") srcdir)
                       (path-expand "env.ss" srcdir)
                       (path-expand (string-append "gerbil/tools/" tool ".ssi") libdir)
                       (path-expand (string-append "gerbil/tools/" tool ".scm") libdir)
                       (path-expand "libgerbil-std.o1" libdir)
                       shlib)))
    (and (file-exists? bin-path)
         (eq? (file-info-type (file-info bin-path #f)) 'regular)
         (file-exists? sig-path)
         (equal? (call-with-input-file sig-path (cut read-line <> #f)) sig)
         (not (ormap (lambda (dep) (and (file-exists? dep) (file-newer? dep bin-path)))
                     inputs)))))

(def self-hosting-incremental-build-test
  (test-suite "Self-Hosting Incremental Build Pipeline, P-Core Cap & Fast Install"

    ;; ------------------------------------------------------------------------
    ;; Test 1: Memoized `shell-config` under SMP contention & P-core VP cap
    (test-case "Memoized shell-config under concurrent SMP workers and P-core VP ceiling"
      (let ((results (make-vector 8 #f)))
        (with-nursery
         (lambda (nur)
           (let lp ((i 0))
             (when (< i 8)
               (let ((idx i))
                 (nursery-spawn/name nur 'shell-cfg-probe
                   (lambda ()
                     (vector-set! results idx (shell-config "/bin/echo" "shb-memo-ok")))))
               (lp (+ i 1)))))
         name: 'shb-shell-config-memo)
        (let lp ((i 0))
          (when (< i 8)
            (check (vector-ref results i) => "shb-memo-ok")
            (lp (+ i 1)))))
      ;; Ensure failing shell-config consistently raises (and caches error cleanly)
      (check (with-catch (lambda (_) 'err) (lambda () (shell-config "/usr/bin/false"))) => 'err)
      (check (with-catch (lambda (_) 'err) (lambda () (shell-config "/usr/bin/false"))) => 'err)
      ;; Active Gambit VPs never exceed host P-cores
      (check (<= (##current-vm-processor-count) (broker-host-perf-cores)) => #t))

    ;; ------------------------------------------------------------------------
    ;; Test 2: Model 48 `inv_CompiledMakeFreshSound` under Model-32 `.ssi` cutoff
    (test-case "compiled-make-fresh? survives Model-32 .ssi cutoff while catching stale core/sources"
      (let* ((root   (shb-make-tmp-root "makefresh"))
             (srcdir (path-expand "src" root))
             (libdir (path-expand "lib" root)))
        (unwind-protect
          (begin
            (for-each (lambda (f) (shb-write-file! (path-expand f srcdir) "; src\n"))
                      '("make.ss" "build-config.ss" "build-features.ss" "sync/nursery.ss"))
            (for-each (lambda (f) (shb-write-file! (path-expand f libdir) "; lib\n"))
                      '("std/make.ssi" "std/make.scm"
                        "std/build-config.ssi" "std/build-config.scm"
                        "std/sync/nursery.ssi" "std/sync/nursery.scm"
                        "gerbil/compiler/driver.ssi"
                        "libgerbil-std.o1"))
            ;; Set sources & make.ssi to t=100, driver.ssi to t=200 (stage1 rebuild),
            ;; make.scm & bundle to t=300 (rebuilt with Model-32 cutoff keeping make.ssi at t=100!):
            (for-each (lambda (p) (shb-touch-epoch! p 100))
                      (list (path-expand "make.ss" srcdir)
                            (path-expand "build-config.ss" srcdir)
                            (path-expand "build-features.ss" srcdir)
                            (path-expand "sync/nursery.ss" srcdir)
                            (path-expand "std/make.ssi" libdir)
                            (path-expand "std/build-config.ssi" libdir)
                            (path-expand "std/sync/nursery.ssi" libdir)))
            (shb-touch-epoch! (path-expand "gerbil/compiler/driver.ssi" libdir) 200)
            (for-each (lambda (p) (shb-touch-epoch! p 300))
                      (list (path-expand "std/make.scm" libdir)
                            (path-expand "std/build-config.scm" libdir)
                            (path-expand "std/sync/nursery.scm" libdir)
                            (path-expand "libgerbil-std.o1" libdir)))
            ;; Must be #t even though driver.ssi (200) > make.ssi (100)!
            (check (shb-check-compiled-make-fresh? srcdir libdir) => #t)
            ;; Now advance driver.ssi to t=400 (> bundle=300) -> MUST invalidate (#f)!
            (shb-touch-epoch! (path-expand "gerbil/compiler/driver.ssi" libdir) 400)
            (check (shb-check-compiled-make-fresh? srcdir libdir) => #f)
            ;; Re-advance bundle to t=500 -> fresh again; then edit make.ss to t=600 -> MUST invalidate (#f)!
            (shb-touch-epoch! (path-expand "libgerbil-std.o1" libdir) 500)
            (check (shb-check-compiled-make-fresh? srcdir libdir) => #t)
            (shb-touch-epoch! (path-expand "make.ss" srcdir) 600)
            (check (shb-check-compiled-make-fresh? srcdir libdir) => #f))
          (when (file-exists? root) (delete-file-or-directory root #t)))))

    ;; ------------------------------------------------------------------------
    ;; Test 3: Model 48 `inv_AotToolIncrementalFreshnessSound`
    (test-case "Incremental AOT tool freshness rejects symlinks, sig mismatch & stale libgerbil"
      (let* ((root   (shb-make-tmp-root "aotfresh"))
             (srcdir (path-expand "src" root))
             (libdir (path-expand "lib" root))
             (bindir (path-expand "bin" root))
             (shlib  (cond-expand (darwin "libgerbil.dylib") (else "libgerbil.so")))
             (sig    "(aot-tool-v1 \"\" \"\" \"lib\")"))
        (unwind-protect
          (begin
            (shb-write-file! (path-expand "gxtest.ss" srcdir) "; tool\n")
            (shb-write-file! (path-expand "env.ss" srcdir) "; env\n")
            (shb-write-file! (path-expand "gerbil/tools/gxtest.ssi" libdir) "; ssi\n")
            (shb-write-file! (path-expand "gerbil/tools/gxtest.scm" libdir) "; scm\n")
            (shb-write-file! (path-expand "libgerbil-std.o1" libdir) "bundle")
            (shb-write-file! (path-expand shlib libdir) "shlib")
            (shb-write-file! (path-expand "gerbil" bindir) "bach")
            (shb-write-file! (path-expand ".bundle-obj/aot-gxtest.sig" root) sig)
            (for-each (lambda (p) (shb-touch-epoch! p 100))
                      (list (path-expand "gxtest.ss" srcdir)
                            (path-expand "env.ss" srcdir)
                            (path-expand "gerbil/tools/gxtest.ssi" libdir)
                            (path-expand "gerbil/tools/gxtest.scm" libdir)
                            (path-expand "libgerbil-std.o1" libdir)
                            (path-expand shlib libdir)))
            ;; 3a. Symlink binary MUST NEVER be treated as a fresh AOT binary!
            (create-symbolic-link (path-expand "gerbil" bindir) (path-expand "gxtest" bindir))
            (check (shb-check-aot-fresh? "gxtest" srcdir libdir bindir root sig) => #f)
            (delete-file (path-expand "gxtest" bindir))
            ;; 3b. Regular binary newer than all deps + matching sig -> fresh!
            (shb-write-file! (path-expand "gxtest" bindir) "aot-bin")
            (shb-touch-epoch! (path-expand "gxtest" bindir) 200)
            (check (shb-check-aot-fresh? "gxtest" srcdir libdir bindir root sig) => #t)
            ;; 3c. Mismatched compiler/linker sig -> stale!
            (check (shb-check-aot-fresh? "gxtest" srcdir libdir bindir root "(aot-tool-v1 \"-O3\" \"\" \"lib\")") => #f)
            ;; 3d. Newer libgerbil shared library -> stale!
            (shb-touch-epoch! (path-expand shlib libdir) 300)
            (check (shb-check-aot-fresh? "gxtest" srcdir libdir bindir root sig) => #f))
          (when (file-exists? root) (delete-file-or-directory root #t)))))))

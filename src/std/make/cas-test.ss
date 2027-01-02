;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; End-to-End Verification Suite for Typed `:std/make/cas`:
;;;   1. Polyglot Backends & Two-Stage PCH (GCC 16+ `.gch` & LLVM Clang `.pch`)
;;;   2. GVM Multi-Host Shard-Level Partial-Hit CAS (`parallel-map` + `ld -r`)
;;;   3. Cross-Worktree Stage-0 Relocation & `.ssi`/`.ssxi` Semantic Early Cutoff
;;;   4. Two-Level `-MD -MF` C-FFI Header Depfile Tracking & Invalidation
;;;   5. Multi-Agent Zero-`gerbil clean` Incremental Workspace Projection Ledger
;;;   6. Generational (`Nursery` / `Tenured`) Worktree-Rooted Incremental Bucket GC
;;;   7. 3-Agent Shared-Worktree Concurrency (Cooperative Lock, Partial Build Sibling
;;;      Preservation, Conflict Isolation, Mid-Flight Torn-Commit Gate & Orphan Self-Clean)
;;;   8. OS-Level Cross-Process PID Leases, Fail-Open Self-Healing, Refresh Drift Repair,
;;;      External Library & Env-Key Digestion, Glob Extra Inputs & Binary `.ssib`/`.ssxi.ssb`

(import :std/test
        :std/io/tempfile
        :std/list/plist
        :std/misc/ports
        :std/misc/process
        :std/os/pid
        :std/string/misc
        :std/string/path
        :std/make
        :std/make/cas)
(export cas-test)

(def (with-temp-dir (tag : :string) (proc : :procedure))
  (call-with-temporary-directory tag
    (lambda (dir)
      (proc (path-normalize dir)))))

(def (with-isolated-cas (proc : :procedure))
  (with-temp-dir "gerbil-cas-test-"
    (lambda (cas-dir)
      (let ((old-cas     (getenv "GERBIL_CAS" #f))
            (old-cas-dir (getenv "GERBIL_CAS_DIR" #f))
            (old-lock-t  (getenv "GERBIL_BUILD_LOCK_TIMEOUT" #f)))
        (unwind-protect
          (begin
            (setenv "GERBIL_CAS" "1")
            (setenv "GERBIL_CAS_DIR" cas-dir)
            (setenv "GERBIL_BUILD_LOCK_TIMEOUT" "120")
            (cas-reset-toolchain-cache!)
            (proc cas-dir (open-cas-store cas-dir)))
          (if old-cas (setenv "GERBIL_CAS" old-cas) (setenv "GERBIL_CAS"))
          (if old-cas-dir (setenv "GERBIL_CAS_DIR" old-cas-dir) (setenv "GERBIL_CAS_DIR"))
          (if old-lock-t (setenv "GERBIL_BUILD_LOCK_TIMEOUT" old-lock-t) (setenv "GERBIL_BUILD_LOCK_TIMEOUT"))
          (cas-reset-toolchain-cache!))))))

(def (command-available? (prog : :string))
  => :boolean
  (:- (with-catch
       (lambda (_) #f)
       (lambda ()
         (run-process ["sh" "-c" "command -v \"$1\" >/dev/null 2>&1" "sh" prog]
                      coprocess: void)
         #t))
      :boolean))

(def cas-test
  (test-suite "typed content-addressed build subsystem (:std/make/cas)"

    (test-case "polyglot toolchain detection & two-stage PCH (GCC 16 .gch & Clang .pch)"
      (with-isolated-cas
       (lambda (cas-dir _store)
         (using (tc (cas-detect-toolchain) :- CasToolchain)
           (check (cas-valid-hex-key? tc.abi-key) => #t)
           (check tc.prefix-map-supported? => #t))

         ;; Verify GCC 16 preserve_none -O1 safety invariant vs Clang -O0 fast track
         (when (command-available? "gcc-16")
           (using (gtc (cas-detect-toolchain #f "gcc-16") :- CasToolchain)
             (check gtc.cc-family => 'gcc)
             (check (>= gtc.cc-major 16) => #t)
             (when gtc.preserve-none?
               (check (cas-track-opt-flags gtc 'fast) => '("-O1")))))

         ;; Verify real two-stage PCH precompilation on both Clang (.pch) and GCC 16 (.gch)
         (with-temp-dir "cas-pch-inc-"
           (lambda (fake-inc)
             (write-file-string
              (path-expand "gambit.h" fake-inc)
              (string-append
               "#ifndef ___GAMBIT_CORE_PCH_LOADED\n"
               "typedef long ___WORD;\n"
               "#endif\n"
               "#ifdef ___GAMBIT_PCH_BUILD\n"
               "#undef ___GAMBIT_PCH_BUILD\n"
               "#define ___GAMBIT_CORE_PCH_LOADED\n"
               "#else\n"
               "#ifndef ___MODULE_VAL\n"
               "#define ___MODULE_VAL 1\n"
               "#endif\n"
               "#endif\n"))
             (write-file-string
              (path-expand "gambit-pch.h" fake-inc)
              "#define ___GAMBIT_PCH_BUILD\n#include \"gambit.h\"\n")
             (for-each
               (lambda (cc-name expected-mode)
                 (when (command-available? cc-name)
                   (using (raw-tc (cas-detect-toolchain #f cc-name) :- CasToolchain)
                     (let* ((tc (CasToolchain
                                 (cas-sha256-hex-string (string-append raw-tc.abi-key ":" cc-name))
                                 raw-tc.gsc-path raw-tc.gambuild-path
                                 fake-inc raw-tc.gambit-libdir
                                 cc-name expected-mode raw-tc.cc-major raw-tc.cc-version #t
                                 #f #f
                                 '("-fPIC") '("-fPIC") '() '("-O1")
                                 '() '("-D___DYNAMIC") '() '()
                                 #f #t
                                 (if (eq? expected-mode 'clang) 'include-pch 'include-gch)
                                 raw-tc.shard-ld-r raw-tc.shard-localize #t
                                 #f #f #f #f))
                            (pch-flags (cas-ensure-two-stage-pch! tc cas-dir 'obj))
                            (test-c    (path-expand (string-append "tu-" cc-name ".c") fake-inc))
                            (test-o    (path-expand (string-append "tu-" cc-name ".o") fake-inc)))
                       (check (pair? pch-flags) => #t)
                       (write-file-string
                        test-c
                        "#define ___MODULE_VAL 77\n#include \"gambit.h\"\n___WORD f(void) { return ___MODULE_VAL; }\n")
                       (run-process [cc-name "-O1" "-fPIC" (string-append "-I" fake-inc)
                                     pch-flags ... "-c" "-o" test-o test-c]
                                    coprocess: void)
                       (check (file-exists? test-o) => #t)))))
               '("clang" "gcc-16")
               '(clang gcc)))))))

    (test-case "GVM multi-host shard-level partial-hit CAS (3 hits + 1 miss + ld -r merge)"
      (with-isolated-cas
       (lambda (_cas-dir store)
         (with-temp-dir "cas-gvm-shards-"
           (lambda (wdir)
             (def (make-sharded-c mod-tag lp-val shard2-val)
               (string-append
                "#ifdef ___LINKER_INFO\n"
                " #|*/\"*/\"host-shards|#\"4\"\n"
                "#else\n"
                "#undef ___SHARD_HIDDEN\n"
                "#undef ___SHARD_DATA\n"
                "#ifdef ___GAMBIT_SHARD\n"
                "#define ___SHARD_HIDDEN __attribute__((visibility(\"hidden\")))\n"
                "#if ___GAMBIT_SHARD == 0\n"
                "#define ___SHARD_DATA ___SHARD_HIDDEN\n"
                "#else\n"
                "#define ___SHARD_DATA extern ___SHARD_HIDDEN\n"
                "#endif\n"
                "#else\n"
                "#define ___SHARD_HIDDEN static\n"
                "#define ___SHARD_DATA static\n"
                "#endif\n"
                "___SHARD_DATA int ___lp;\n"
                "___SHARD_HIDDEN int ___H_helper(int x);\n"
                "#if !defined(___GAMBIT_SHARD) || ___GAMBIT_SHARD == 0\n"
                "___SHARD_HIDDEN int ___lp = " (number->string lp-val) ";\n"
                "int " mod-tag "_s0(void) { return 90 + ___H_helper(0); }\n"
                "#endif /* ___GAMBIT_SHARD */\n"
                "#if !defined(___GAMBIT_SHARD) || ___GAMBIT_SHARD == 1\n"
                "___SHARD_HIDDEN int ___H_helper(int x) { return ___lp + x; }\n"
                "int " mod-tag "_s1(void) { return 180 + ___H_helper(10); }\n"
                "#endif /* ___GAMBIT_SHARD */\n"
                "#if !defined(___GAMBIT_SHARD) || ___GAMBIT_SHARD == 2\n"
                "int " mod-tag "_s2(void) { return " (number->string shard2-val) "; }\n"
                "#endif /* ___GAMBIT_SHARD */\n"
                "#if !defined(___GAMBIT_SHARD) || ___GAMBIT_SHARD == 3\n"
                "int " mod-tag "_s3(void) { return 400; }\n"
                "#endif /* ___GAMBIT_SHARD */\n"
                "#endif\n"))
             (let* ((tc      (cas-current-toolchain))
                    (c-file  (path-expand "big_mod.c" wdir))
                    (o-file  (path-expand "big_mod.o" wdir))
                    (c2-file (path-expand "peer_mod.c" wdir))
                    (o2-file (path-expand "peer_mod.o" wdir))
                    (main-c  (path-expand "driver.c" wdir))
                    (bin     (path-expand "driver_bin" wdir))
                    (s0      (cas-shard-stats)))
               (write-file-string c-file (make-sharded-c "m1" 10 300))
               (cas-compile-sharded-c-to-obj! store tc c-file o-file)
               (check (file-exists? o-file) => #t)
               (let (s1 (cas-shard-stats))
                 (check (- (pgetq shard-misses: s1) (pgetq shard-misses: s0)) => 4)
                 ;; Mutate ONLY Shard 2 (300 -> 333); Shards 0, 1, 3 MUST hit CAS!
                 (write-file-string c-file (make-sharded-c "m1" 10 333))
                 (cas-compile-sharded-c-to-obj! store tc c-file o-file)
                 (let (s2 (cas-shard-stats))
                   (check (- (pgetq shard-hits: s2) (pgetq shard-hits: s1)) => 3)
                   (check (- (pgetq shard-misses: s2) (pgetq shard-misses: s1)) => 1)))
               ;; Compile a SECOND sharded module defining identical hidden `___lp` & `___H_helper`
               ;; symbols (per Gambit configure.ac:3503-3536), then link BOTH merged `.o` files together!
               (write-file-string c2-file (make-sharded-c "m2" 20 500))
               (cas-compile-sharded-c-to-obj! store tc c2-file o2-file)
               (write-file-string
                main-c
                (string-append
                 "#include <stdio.h>\n"
                 "extern int m1_s0(void), m1_s1(void), m1_s2(void), m1_s3(void);\n"
                 "extern int m2_s0(void), m2_s1(void), m2_s2(void), m2_s3(void);\n"
                 "int main(void) {\n"
                 "  int a = m1_s0()+m1_s1()+m1_s2()+m1_s3();\n"
                 "  int b = m2_s0()+m2_s1()+m2_s2()+m2_s3();\n"
                 "  printf(\"%d:%d\", a, b);\n"
                 "  return 0;\n"
                 "}\n"))
               (using (ctc tc :- CasToolchain)
                 (run-process [ctc.cc "-o" bin main-c o-file o2-file] coprocess: void))
               (check (run-process [bin]) => "1033:1220")))))))

    (test-case "cross-worktree Stage-0 relocation & .ssi/.ssxi semantic interface Early Cutoff"
      (with-isolated-cas
       (lambda (_cas-dir _store)
         (with-temp-dir "cas-wt-a-"
           (lambda (wt-a)
             (with-temp-dir "cas-wt-b-"
               (lambda (wt-b)
                 (def (setup-wt! root body-delta)
                   (let ((src (path-expand "src" root))
                         (lib (path-expand "lib" root))
                         (bin (path-expand "bin" root)))
                     (for-each create-directory* [src lib bin])
                     (write-file-string (path-expand "gerbil.pkg" src) "(package: demo)\n")
                     (write-file-string
                      (path-expand "provider.ss" src)
                      (string-append
                       "(export compute-val)\n"
                       "(def (compute-val (x : :fixnum)) => :fixnum\n"
                       "  ;; implementation body edit only\n"
                       "  (fx+ x " (number->string body-delta) "))\n"))
                     (write-file-string
                      (path-expand "consumer.ss" src)
                      "(import ./provider)\n(export run-consumer)\n(def (run-consumer) (compute-val 10))\n")
                     [src lib bin]))
                 (let* ((a-dirs (setup-wt! wt-a 5))
                        (b-dirs (setup-wt! wt-b 5)))
                   ;; 1. Cold build in Worktree A
                   (make '("provider" "consumer")
                         srcdir: (car a-dirs) libdir: (cadr a-dirs) bindir: (caddr a-dirs)
                         debug: #t parallelize: 2)
                   (let ((p0 (cas-projection-stats))
                         (s0 (cas-shard-stats)))
                     ;; 2. Build identical project at completely different path Worktree B -> 100% Stage-0 & .o1 hits!
                     (make '("provider" "consumer")
                           srcdir: (car b-dirs) libdir: (cadr b-dirs) bindir: (caddr b-dirs)
                           debug: #t parallelize: 2)
                     (let ((p1 (cas-projection-stats))
                           (s1 (cas-shard-stats)))
                       (check (>= (- (pgetq stage0-hits: p1) (pgetq stage0-hits: p0)) 2) => #t)
                       (check (>= (- (pgetq whole-hits: s1) (pgetq whole-hits: s0)) 2) => #t)
                       ;; 3. Edit ONLY provider.ss body (5 -> 90); consumer.ss interface digest is unchanged -> Early Cutoff Stage-0 hit!
                       (thread-sleep! 0.05)
                       (setup-wt! wt-b 90)
                       (make '("provider" "consumer")
                             srcdir: (car b-dirs) libdir: (cadr b-dirs) bindir: (caddr b-dirs)
                             debug: #t parallelize: 2)
                       (let (p2 (cas-projection-stats))
                         (check (- (pgetq stage0-hits: p2) (pgetq stage0-hits: p1)) => 1)
                         (check (- (pgetq stage0-misses: p2) (pgetq stage0-misses: p1)) => 1))
                       ;; Verify live runtime execution in Worktree B reflects updated provider (10 + 90 = 100)
                       (let (out (run-process
                                  ["env" (string-append "GERBIL_LOADPATH=" (cadr b-dirs) ":" (getenv "GERBIL_LOADPATH" ""))
                                   (path-expand "bin/gxi" (getenv "GERBIL_HOME" (gerbil-home)))
                                   "-e" "(import :demo/consumer)"
                                   "-e" "(display (run-consumer))"]))
                         (check out => "100"))))))))))))

    (test-case "two-level -MD -MF C-FFI header depfile invalidation"
      (with-isolated-cas
       (lambda (_cas-dir _store)
         (with-temp-dir "cas-ffi-proj-"
           (lambda (root)
             (let ((src  (path-expand "src" root))
                   (lib1 (path-expand "lib1" root))
                   (lib2 (path-expand "lib2" root))
                   (bin  (path-expand "bin" root)))
               (for-each create-directory* [src lib1 lib2 bin])
               (def hdr (path-expand "ffi_magic.h" src))
               (write-file-string (path-expand "gerbil.pkg" src) "(package: ffidemo)\n")
               (write-file-string hdr "#define FFI_MAGIC_NUMBER 42\n")
               (write-file-string
                (path-expand "cmod.ss" src)
                (string-append
                 "(import :std/ffi)\n"
                 "(export get-ffi-magic)\n"
                 "(C-include \"\\\"ffi_magic.h\\\"\")\n"
                 "(C-declare \"static int read_magic(void) { return FFI_MAGIC_NUMBER; }\")\n"
                 "(def-C-lambda (get-ffi-magic) => int \"read_magic\")\n"))
               (def spec `((gxc: "cmod" "-cc-options" ,(string-append "-I" src))))
               (make spec srcdir: src libdir: lib1 bindir: bin parallelize: 1)
               ;; Warm hit into lib2 before header change
               (let (s0 (cas-shard-stats))
                 (make spec srcdir: src libdir: lib2 bindir: bin parallelize: 1)
                 (check (>= (- (pgetq whole-hits: (cas-shard-stats)) (pgetq whole-hits: s0)) 1) => #t))
               ;; Mutate ONLY `ffi_magic.h` (42 -> 777), force rebuild into clean lib3 -> MUST miss & recompile C!
               (let (lib3 (path-expand "lib3" root))
                 (create-directory* lib3)
                 (thread-sleep! 0.05)
                 (write-file-string hdr "#define FFI_MAGIC_NUMBER 777\n")
                 (make spec srcdir: src libdir: lib3 bindir: bin parallelize: 1)
                 (let (out (run-process
                            ["env" (string-append "GERBIL_LOADPATH=" lib3 ":" (getenv "GERBIL_LOADPATH" ""))
                             (path-expand "bin/gxi" (getenv "GERBIL_HOME" (gerbil-home)))
                             "-e" "(import :ffidemo/cmod)"
                             "-e" "(display (get-ffi-magic))"]))
                   (check out => "777")))))))))

    (test-case "multi-agent zero-`gerbil clean` declarative workspace reconciliation"
      (with-isolated-cas
       (lambda (_cas-dir _store)
         (with-temp-dir "cas-reconcile-"
           (lambda (root)
             (let ((src (path-expand "src" root))
                   (lib (path-expand "lib" root))
                   (bin (path-expand "bin" root)))
               (for-each create-directory* [src lib bin])
               (write-file-string (path-expand "gerbil.pkg" src) "(package: churn)\n")
               (write-file-string (path-expand "keep.ss" src) "(export keep-fn)\n(def (keep-fn) 'kept)\n")
               (write-file-string
                (path-expand "evolving.ss" src)
                "(export my-mac)\n(defsyntax (my-mac stx) (syntax-case stx () ((_) #'123)))\n")
               (write-file-string (path-expand "ephemeral.ss" src) "(export gone-fn)\n(def (gone-fn) 'gone)\n")
               ;; Generation 1: builds all 3 modules (evolving emits phase-1 `evolving~1.o1`)
               (make '("keep" "evolving" "ephemeral")
                     srcdir: src libdir: lib bindir: bin parallelize: 2)
               (check (file-exists? (path-expand "churn/evolving~1.o1" lib)) => #t)
               (check (file-exists? (path-expand "churn/ephemeral.ssi" lib)) => #t)
               (check (file-exists? (path-expand "static/churn__ephemeral.scm" lib)) => #t)

               ;; Generation 2 (NO `gerbil clean`!):
               ;; Agent removes macro from `evolving.ss` AND deletes `ephemeral.ss` from buildspec!
               (thread-sleep! 0.05)
               (write-file-string
                (path-expand "evolving.ss" src)
                "(export runtime-only)\n(def (runtime-only) 456)\n")
               (delete-file (path-expand "ephemeral.ss" src))
               (make '("keep" "evolving")
                     srcdir: src libdir: lib bindir: bin parallelize: 2)

               ;; Retired phase-1 artifacts & deleted module artifacts MUST be surgically gone!
               (check (file-exists? (path-expand "churn/evolving~1.o1" lib)) => #f)
               (check (file-exists? (path-expand "churn/evolving~1.scm" lib)) => #f)
               (check (file-exists? (path-expand "churn/evolving~0.o1" lib)) => #t)
               (check (file-exists? (path-expand "churn/ephemeral.ssi" lib)) => #f)
               (check (file-exists? (path-expand "churn/ephemeral~0.o1" lib)) => #f)
               (check (file-exists? (path-expand "static/churn__ephemeral.scm" lib)) => #f)
               (check (file-exists? (path-expand "churn/keep~0.o1" lib)) => #t)))))))

    (test-case "generational Nursery -> Tenured promotion & worktree-rooted GC"
      (with-isolated-cas
       (lambda (cas-dir store)
         (with-temp-dir "cas-gc-wt-"
           (lambda (wt)
             (let ((live-lib  (path-expand "live-lib" wt))
                   (dead-lib  (path-expand "dead-lib" wt))
                   (dead-proj (path-expand (string-append "dead-lib/" +cas-projection-filename+) wt))
                   (live-key  (cas-sha256-hex-string "live-tenured-action"))
                   (dead-key  (cas-sha256-hex-string "dead-worktree-action"))
                   (big-live  (make-u8vector 8192 7))
                   (big-dead  (make-u8vector 8192 9)))
               (create-directory* (path-directory (path-expand +cas-projection-filename+ live-lib)))
               (write-file-string (path-expand +cas-projection-filename+ live-lib) "(gerbil-cas-projection ())\n")
               ;; Publish live & dead worktree manifests
               (let ((live-man (cas-publish-manifest! store live-key [(cons "live.bin" big-live)]))
                     (dead-man (cas-publish-manifest! store dead-key [(cons "dead.bin" big-dead)])))
                 (using ((lm live-man :- CasManifest)
                         (dm dead-man :- CasManifest))
                   (let ((live-blob (: (vector-ref (car lm.outputs) 1) :string))
                         (dead-blob (: (vector-ref (car dm.outputs) 1) :string)))
                     ;; Pin `live-lib` as an active worktree root (auto-promotes `live-key` to Tenured!)
                     (cas-register-worktree-roots!
                      store live-lib (path-expand +cas-projection-filename+ live-lib)
                      [live-key] [live-blob])
                     ;; Register a second worktree root whose directory is subsequently deleted by an agent
                     (create-directory* (path-directory dead-proj))
                     (write-file-string dead-proj "(gerbil-cas-projection ())\n")
                     (cas-register-worktree-roots! store dead-lib dead-proj
                                                   [dead-key] [dead-blob])
                     (delete-file-or-directory dead-lib #t)

                     ;; Flood Nursery with 20 unpinned ephemeral agent-draft blobs
                     (let lp ((i 0 :- :fixnum))
                       (when (fx< i 20)
                         (let ((dk (cas-sha256-hex-string (string-append "draft-" (number->string i))))
                               (bv (make-u8vector 16384 (fxand (fx+ i 30) 255))))
                           (cas-publish-manifest! store dk [(cons "draft.bin" bv)] tier: 'nursery)
                           (lp (fx1+ i)))))

                     ;; Run full generational GC under tight 4 KiB budgets:
                     ;; MUST reclaim unpinned drafts & deleted worktree's blobs while preserving live root!
                     (let (gc-res (cas-gc! store nursery-max-bytes: 4096 tenured-max-bytes: 4096 min-age: 0))
                       (check (> (pgetq reclaimed-blobs: gc-res) 0) => #t)
                       (check (cas-has-blob? store live-blob) => #t)
                       (check (CasManifest? (cas-lookup-manifest store live-key promote-on-hit?: #f)) => #t)
                       ;; Dead worktree root record was automatically pruned from `<cas>/roots/`!
                       (check (length (directory-files [path: (path-expand "roots" cas-dir)
                                                        ignore-hidden: 'dot-and-dot-dot]))
                              => 1))))))))))

    (test-case "3-agent shared-worktree concurrency: cooperative lock, partial build, torn-commit gate & conflict isolation"
      (with-isolated-cas
       (lambda (_cas-dir store)
         (with-temp-dir "cas-3agents-wt-"
           (lambda (wt)
             (let ((src (path-expand "src" wt))
                   (lib (path-expand "lib" wt))
                   (bin (path-expand "bin" wt)))
               (for-each create-directory* [src lib bin])
               (def m1-path (path-expand "m1.ss" src))
               (def m2-path (path-expand "m2.ss" src))
               (def m3-path (path-expand "m3.ss" src))
               (write-file-string (path-expand "gerbil.pkg" src) "(package: agents3)\n")
               (write-file-string m1-path "(export m1-val)\n(def (m1-val) => :fixnum 10)\n")
               (write-file-string m2-path "(export m2-val)\n(def (m2-val) => :fixnum 20)\n")
               (write-file-string m3-path "(export m3-val)\n(def (m3-val) => :fixnum 30)\n")

               ;; 1. 3 concurrent agents invoke `make` simultaneously on ONE shared worktree:
               ;;    cooperative blocking build epoch lock serializes cleanly with 0 lock crashes!
               (let* ((run-agent-make
                       (lambda (targets)
                         (spawn
                          (lambda ()
                            (make targets srcdir: src libdir: lib bindir: bin parallelize: 1)
                            'ok))))
                      (t1 (run-agent-make '("m1" "m2" "m3")))
                      (t2 (run-agent-make '("m2")))
                      (t3 (run-agent-make '("m1" "m3"))))
                 (check (thread-join! t1) => 'ok)
                 (check (thread-join! t2) => 'ok)
                 (check (thread-join! t3) => 'ok))

               (check (file-exists? (path-expand "agents3/m1~0.o1" lib)) => #t)
               (check (file-exists? (path-expand "agents3/m2~0.o1" lib)) => #t)
               (check (file-exists? (path-expand "agents3/m3~0.o1" lib)) => #t)

               ;; 2. Agent 2 edits `m2.ss` and runs a PARTIAL single-module build `("m2")`:
               ;;    healthy sibling projections `m1` & `m3` MUST remain intact!
               (thread-sleep! 0.05)
               (write-file-string m2-path "(export m2-val)\n(def (m2-val) => :fixnum 200)\n")
               (make '("m2") srcdir: src libdir: lib bindir: bin parallelize: 1)
               (check (file-exists? (path-expand "agents3/m1.ssi" lib)) => #t)
               (check (file-exists? (path-expand "agents3/m1~0.o1" lib)) => #t)
               (check (file-exists? (path-expand "agents3/m3.ssi" lib)) => #t)
               (check (file-exists? (path-expand "agents3/m3~0.o1" lib)) => #t)

               ;; 3. Git merge-conflict marker isolation:
               ;;    rejected upfront with `CasConflictMarkerError`, leaving healthy `.o1` intact!
               (thread-sleep! 0.05)
               (write-file-string
                m2-path
                (string-append
                 "(export m2-val)\n"
                 "<<<<<<< HEAD\n"
                 "(def (m2-val) => :fixnum 201)\n"
                 "=======\n"
                 "(def (m2-val) => :fixnum 202)\n"
                 ">>>>>>> agent-2\n"))
               (check (cas-source-has-conflict? m2-path store) => #t)
               (check (with-catch
                       (lambda (e) (CasConflictMarkerError? e))
                       (lambda ()
                         (cas-make-stage0-try-hit! "agents3" 'agents3/m2 m2-path src lib
                                                   '() '() '() '(#t #f ()))
                         #f))
                      => #t)
               ;; Healthy projected `m2~0.o1` (returning 200) is still intact for Agent 3's reader!
               (check (run-process
                       ["env" (string-append "GERBIL_LOADPATH=" lib ":" (getenv "GERBIL_LOADPATH" ""))
                        (path-expand "bin/gxi" (getenv "GERBIL_HOME" (gerbil-home)))
                        "-e" "(import :agents3/m2)"
                        "-e" "(display (m2-val))"])
                      => "200")

               ;; 4. Pre-Snapshot Torn-Commit Gate:
               ;;    Agent 1 captures `pre-key` for v=222; Agent 2 edits `m2.ss` mid-flight to v=999;
               ;;    `cas-make-stage0-record!` MUST abort CAS admission (zero poisoning of v=999)!
               (thread-sleep! 0.05)
               (write-file-string m2-path "(export m2-val)\n(def (m2-val) => :fixnum 222)\n")
               (let* ((p-before (cas-projection-stats))
                      (pre-try  (cas-make-stage0-try-hit! "agents3" 'agents3/m2 m2-path src lib
                                                          '() '() '() '(#t #f ())))
                      (pre-key  (and (eq? (car pre-try) 'miss) (cadr pre-try))))
                 (check (string? pre-key) => #t)
                 ;; Mid-flight edit by Agent 2 before Agent 1 commits!
                 (thread-sleep! 0.05)
                 (write-file-string m2-path "(export m2-val)\n(def (m2-val) => :fixnum 999)\n")
                 (let ((committed (cas-make-stage0-record!
                                   "agents3" 'agents3/m2 m2-path src lib
                                   '() '() '() '(#t #f ())
                                   [(path-expand "agents3/m2.ssi" lib)
                                    (path-expand "agents3/m2~0.scm" lib)]
                                   [['gsc 1 (path-expand "agents3/m2~0.scm" lib) lib "gsc" '()]]
                                   pre-key))
                       (p-after (cas-projection-stats)))
                   (check committed => #f)
                   (check (- (pgetq stage0-torn-aborts: p-after)
                             (pgetq stage0-torn-aborts: p-before))
                          => 1)
                   ;; Verify v=999 was NOT poisoned in CAS!
                   (let (try-999 (cas-make-stage0-try-hit! "agents3" 'agents3/m2 m2-path src lib
                                                           '() '() '() '(#t #f ())))
                     (check (car try-999) => 'miss))))

               ;; 5. Agent 2 deletes `m3.ss` and runs partial `make '("m2")` (NO `gerbil clean`!):
               ;;    `m3` self-cleans automatically, `m1` stays intact, and `m2` converges to 999!
               (delete-file m3-path)
               (make '("m2") srcdir: src libdir: lib bindir: bin parallelize: 1)
               (check (file-exists? (path-expand "agents3/m3.ssi" lib)) => #f)
               (check (file-exists? (path-expand "agents3/m3~0.o1" lib)) => #f)
               (check (file-exists? (path-expand "static/agents3__m3.scm" lib)) => #f)
               (check (file-exists? (path-expand "agents3/m1~0.o1" lib)) => #t)
               (check (run-process
                       ["env" (string-append "GERBIL_LOADPATH=" lib ":" (getenv "GERBIL_LOADPATH" ""))
                        (path-expand "bin/gxi" (getenv "GERBIL_HOME" (gerbil-home)))
                        "-e" "(import :agents3/m1 :agents3/m2)"
                        "-e" "(display (+ (m1-val) (m2-val)))"])
                      => "1009")

               ;; 6. Aggressive Multi-Round 3-Agent Shared-Worktree Storm:
               ;;    - Agent 1: repeated full & multi-module `make` builds across rounds
               ;;    - Agent 2: high-frequency source edits + branch-switch delete/recreate + partial `make`
               ;;    - Agent 3: concurrent live `gxi` `.o1` reader + aggressive Generational `cas-gc!` sweeps
               (let* ((edit-mx (make-mutex 'storm-edit))
                      (agent1
                       (spawn
                        (lambda ()
                          (let lp ((r 0 :- :fixnum))
                            (when (fx< r 5)
                              (let (spec (with-lock edit-mx
                                           (lambda ()
                                             (if (file-exists? m3-path)
                                               '("m1" "m2" "m3")
                                               '("m1" "m2")))))
                                (make spec srcdir: src libdir: lib bindir: bin parallelize: 2))
                              (lp (fx1+ r))))
                          'a1-ok)))
                      (agent2
                       (spawn
                        (lambda ()
                          (let lp ((r 1 :- :fixnum))
                            (when (fx<= r 5)
                              (with-lock edit-mx
                                (lambda ()
                                  (write-file-string
                                   m2-path
                                   (string-append "(export m2-val)\n(def (m2-val) => :fixnum "
                                                  (number->string (fx* r 100)) ")\n"))
                                  (if (fxodd? r)
                                    (write-file-string
                                     m3-path
                                     (string-append "(export m3-val)\n(def (m3-val) => :fixnum "
                                                    (number->string (fx* r 10)) ")\n"))
                                    (when (file-exists? m3-path)
                                      (delete-file m3-path)))))
                              ;; Partial build on `m2` only while `m1` & `m3` churn!
                              (make '("m2") srcdir: src libdir: lib bindir: bin parallelize: 1)
                              (lp (fx1+ r))))
                          'a2-ok)))
                      (agent3
                       (spawn
                        (lambda ()
                          (let lp ((r 0 :- :fixnum))
                            (when (fx< r 5)
                              (let (out (run-process
                                         ["env" (string-append "GERBIL_LOADPATH=" lib ":" (getenv "GERBIL_LOADPATH" ""))
                                          (path-expand "bin/gxi" (getenv "GERBIL_HOME" (gerbil-home)))
                                          "-e" "(import :agents3/m1 :agents3/m2)"
                                          "-e" "(display (> (+ (m1-val) (m2-val)) 0))"]))
                                (unless (string=? out "#t")
                                  (error "live reader observed invalid projected module" out)))
                              (cas-gc! store nursery-max-bytes: 8192 tenured-max-bytes: 65536 min-age: 0)
                              (lp (fx1+ r))))
                          'a3-ok))))
                 (check (thread-join! agent1) => 'a1-ok)
                 (check (thread-join! agent2) => 'a2-ok)
                 (check (thread-join! agent3) => 'a3-ok)
                 ;; Final convergence check after storm (`r = 5` is odd -> `m2 = 500`, `m3 = 50` recreated!)
                 (make '("m1" "m2" "m3") srcdir: src libdir: lib bindir: bin parallelize: 2)
                 (check (file-exists? (path-expand "agents3/m1~0.o1" lib)) => #t)
                 (check (file-exists? (path-expand "agents3/m2~0.o1" lib)) => #t)
                 (check (file-exists? (path-expand "agents3/m3~0.o1" lib)) => #t)
                 (check (run-process
                         ["env" (string-append "GERBIL_LOADPATH=" lib ":" (getenv "GERBIL_LOADPATH" ""))
                          (path-expand "bin/gxi" (getenv "GERBIL_HOME" (gerbil-home)))
                          "-e" "(import :agents3/m1 :agents3/m2 :agents3/m3)"
                          "-e" "(display (+ (m1-val) (m2-val) (m3-val)))"])
                        => "560")))))))))

    (test-case "Gambit C meta-info extraction + static module & executable link CAS"
      (with-isolated-cas
       (lambda (root store)
         (let ((tc   (cas-current-toolchain))
               (linfo (string-append
                       "#ifdef ___LINKER_INFO\n"
                       "; File: \"m.c\", produced by Gambit v4.9.8\n"
                       "( #|*/\"*/\"meta-info|#\n"
                       "(cc-options\n"
                       " #|*/\"*/\"cc-options|#\"-D___SINGLE_HOST -D___SINGLE_HOST_LIMIT=4096\"\n"
                       ")\n"
                       "(ld-options\n"
                       " #|*/\"*/\"ld-options|#(when unix \"-lm\")\n"
                       " #|*/\"*/\"ld-options|#(when windows \"-lws2_32\")\n"
                       ")\n"
                       ") #|*/\"*/\"meta-info|#\n")))
           (let-values (((mcc mldp mld mpc?) (cas-extract-c-meta-info linfo tc)))
             (check mcc => '("-D___SINGLE_HOST" "-D___SINGLE_HOST_LIMIT=4096"))
             (check mldp => '())
             (check mld => '("-lm"))
             (check mpc? => #f)))
         (let* ((wdir    (path-expand "static-exe-test" root))
                (scm     (path-expand "st_mod.scm" wdir))
                (c1      (path-expand "out1/st_mod.c" wdir))
                (o1      (path-expand "out1/st_mod.o" wdir))
                (c2      (path-expand "out2/st_mod.c" wdir))
                (o2      (path-expand "out2/st_mod.o" wdir))
                (main-c  (path-expand "main_stub.c" wdir))
                (main-o  (path-expand "main_stub.o" wdir))
                (bin1    (path-expand "bin1/app" wdir))
                (bin2    (path-expand "bin2/app" wdir))
                (tc      (cas-current-toolchain)))
           (create-directory* wdir)
           (write-file-string scm
             "(##meta-info cc-options \"-D___SINGLE_HOST -D___SINGLE_HOST_LIMIT=4096\")\n(define (st-inc x) (+ x 1))\n")
           ;; Pass GSC-style `-cc-options` with single-quoted include path (matching `driver.ss`!)
           (let (gsc-cc-flags ["-cc-options" (string-append "-I '" wdir "'")])
             (check (cas-driver-compile-static-module! scm c1 o1 "st_mod" '() gsc-cc-flags) => #t)
             (check (file-exists? c1) => #t)
             (check (file-exists? o1) => #t)
             ;; Second destination hits static-module CAS!
             (let (s-before (cas-shard-stats))
               (check (cas-driver-compile-static-module! scm c2 o2 "st_mod" '() gsc-cc-flags) => #t)
               (check (> (pgetq whole-hits: (cas-shard-stats))
                         (pgetq whole-hits: s-before))
                      => #t)))
           ;; Test `cas-driver-link-executable!` miss -> hit + execution!
           (write-file-string main-c "#include <stdio.h>\nint main(void){ printf(\"linked-ok\"); return 0; }\n")
           (run-process [tc.cc "-c" "-o" main-o main-c] coprocess: void stdout-redirection: #f)
           (create-directory* (path-directory bin1))
           (create-directory* (path-directory bin2))
           (check (cas-driver-link-executable!
                   tc.cc [main-o] [] bin1
                   (lambda ()
                     (run-process [tc.cc "-o" bin1 main-o] coprocess: void stdout-redirection: #f)))
                  => 'built)
           (check (run-process [bin1]) => "linked-ok")
           (check (cas-driver-link-executable!
                   tc.cc [main-o] [] bin2
                   (lambda () (error "link-thunk must not run on CAS hit!")))
                  => 'hit)
           (check (run-process [bin2]) => "linked-ok"))))

    (test-case "OS-level cross-process PID leases and dead-PID reclamation"
      (with-isolated-cas
       (lambda (root store)
         (let* ((lease-dir (path-expand "leases" root))
                (bv        (string->utf8 "os-lease-protected-payload-data-0123456789"))
                (dig       (cas-put-bytes! store bv))
                ;; Spawn and immediately reap a short-lived child process to obtain a guaranteed dead PID.
                (dead-pid-str (run-process ["sh" "-c" "echo $$"]))
                (dead-pid     (string->number (string-trim dead-pid-str)))
                (dead-lease   (path-expand (string-append (number->string dead-pid) ".999.lease")
                                           lease-dir)))
           (check (= (ffi-cas-pid-alive (getpid)) 1) => #t)
           (check (= (ffi-cas-pid-alive dead-pid) 0) => #t)
           ;; Plant a stale lease left behind by a SIGKILL'd process.
           (call-with-output-file dead-lease
             (lambda (p)
               (write (list 'gerbil-cas-lease pid: dead-pid id: 999 updated: 0 pins: [dig]) p)
               (newline p)))
           (check (file-exists? dead-lease) => #t)
           ;; Acquire a live OS lease pinning `dig` in this process.
           (let (live-lease (cas-acquire-lease! store))
             (unwind-protect
               (begin
                 (cas-lease-pin! live-lease dig store: store)
                 (let-values (((pins live-n dead-n) (cas-prune-dead-leases! store)))
                   (check (file-exists? dead-lease) => #f)
                   (check (>= dead-n 1) => #t)
                   (check (>= live-n 1) => #t)
                   (check (hash-get pins dig) => #t)))
               (cas-release-lease! store live-lease)))
           ;; After release, zero lease files remain.
           (let-values (((_pins live-n _dead-n) (cas-prune-dead-leases! store)))
             (check live-n => 0))))))

    (test-case "Fail-Open self-healing on corrupted and missing CAS blobs"
      (with-isolated-cas
       (lambda (root store)
         (let* ((wdir   (path-expand "heal-test" root))
                (main-c (path-expand "heal_main.c" wdir))
                (main-o (path-expand "heal_main.o" wdir))
                (bin1   (path-expand "b1/app" wdir))
                (bin2   (path-expand "b2/app" wdir))
                (bin3   (path-expand "b3/app" wdir))
                (tc     (cas-current-toolchain)))
           (create-directory* wdir)
           (create-directory* (path-directory bin1))
           (create-directory* (path-directory bin2))
           (create-directory* (path-directory bin3))
           (write-file-string main-c
             "#include <stdio.h>\nint main(void){ printf(\"self-healed-ok\"); return 0; }\n")
           (run-process [tc.cc "-c" "-o" main-o main-c] coprocess: void stdout-redirection: #f)
           ;; 1. Cold build populates CAS blob + manifest.
           (check (cas-driver-link-executable!
                   tc.cc [main-o] [] bin1
                   (lambda ()
                     (run-process [tc.cc "-o" bin1 main-o] coprocess: void stdout-redirection: #f)))
                  => 'built)
           (let* ((bin-dig   (cas-sha256-hex-file bin1))
                  (blob-path (cas-blob-path store bin-dig))
                  (heals-0   (pgetq heals: (cas-stats store))))
             (check (file-exists? blob-path) => #t)
             ;; 2. Adversarially corrupt the on-disk blob bytes!
             (ffi-cas-chmod blob-path #o644)
             (write-file-string blob-path "CORRUPTED-BLOB-PAYLOAD")
             ;; 3. Build MUST NOT fail: detects SHA-256 mismatch, evicts corrupt blob+manifest,
             ;;    rebuilds cleanly via link-thunk, and repairs CAS!
             (check (cas-driver-link-executable!
                     tc.cc [main-o] [] bin2
                     (lambda ()
                       (run-process [tc.cc "-o" bin2 main-o] coprocess: void stdout-redirection: #f)))
                    => 'built)
             (check (run-process [bin2]) => "self-healed-ok")
             (check (> (pgetq heals: (cas-stats store)) heals-0) => #t)
             ;; 4. Next build hits the repaired healthy CAS entry!
             (check (cas-driver-link-executable!
                     tc.cc [main-o] [] bin3
                     (lambda () (error "must hit repaired CAS!")))
                    => 'hit)
             (check (run-process [bin3]) => "self-healed-ok"))))))

    (test-case "GERBIL_CAS=refresh write-through drift detection and repair"
      (with-isolated-cas
       (lambda (root store)
         (let* ((akey     (cas-sha256-hex-string "drift-test-action-key"))
                (old-bv   (string->utf8 "stale-drifted-artifact-bytes-012345678901234567890123456789"))
                (fresh-bv (string->utf8 "fresh-healthy-artifact-bytes-012345678901234567890123456789"))
                (drifts-0 (pgetq drifts: (cas-stats store))))
           (cas-publish-manifest! store akey [(cons "out.bin" old-bv)] meta: [kind: 'test])
           ;; Publish fresh output with detect-drift?: #t (as used under GERBIL_CAS=refresh).
           (cas-publish-manifest! store akey [(cons "out.bin" fresh-bv)]
                                  meta: [kind: 'test] detect-drift?: #t)
           (check (> (pgetq drifts: (cas-stats store)) drifts-0) => #t)
           ;; Subsequent lookup returns repaired fresh artifact bytes!
           (let (m (cas-lookup-manifest store akey))
             (check (CasManifest? m) => #t)
             (check (equal? (cas-entry-bytes store (car (CasManifest-outputs m))) fresh-bv) => #t))
           ;; Verify GERBIL_CAS=refresh env mode detection + receipt format.
           (let (old-mode (getenv "GERBIL_CAS" #f))
             (unwind-protect
               (begin
                 (setenv "GERBIL_CAS" "refresh")
                 (check (cas-mode) => 'refresh)
                 (check (cas-refresh-mode?) => #t)
                 (check (string-prefix? "[cas mode=refresh]" (cas-format-receipt store)) => #t))
               (if old-mode (setenv "GERBIL_CAS" old-mode) (setenv "GERBIL_CAS"))))))))

    (test-case "External .a/.dylib library hashing and GERBIL_CAS_ENV_KEYS invalidation"
      (with-isolated-cas
       (lambda (root store)
         (let* ((wdir   (path-expand "extlib-test" root))
                (libdir (path-expand "extlib" wdir))
                (lib-c  (path-expand "extmath.c" wdir))
                (lib-o  (path-expand "extmath.o" wdir))
                (lib-a  (path-expand "libextmath.a" libdir))
                (main-c (path-expand "main.c" wdir))
                (main-o (path-expand "main.o" wdir))
                (bin1   (path-expand "b1/app" wdir))
                (bin2   (path-expand "b2/app" wdir))
                (bin3   (path-expand "b3/app" wdir))
                (tc     (cas-current-toolchain))
                (largs  [(string-append "-L" libdir) "-lextmath"]))
           (create-directory* libdir)
           (create-directory* (path-directory bin1))
           (create-directory* (path-directory bin2))
           (create-directory* (path-directory bin3))
           (write-file-string lib-c "int ext_val(void) { return 11; }\n")
           (write-file-string main-c
             "#include <stdio.h>\nint ext_val(void);\nint main(void){ printf(\"%d\", ext_val()); return 0; }\n")
           (run-process [tc.cc "-c" "-o" lib-o lib-c] coprocess: void stdout-redirection: #f)
           (run-process ["ar" "rcs" lib-a lib-o] coprocess: void stdout-redirection: #f)
           (run-process [tc.cc "-c" "-o" main-o main-c] coprocess: void stdout-redirection: #f)
           ;; Verify external lib resolver finds & hashes `libextmath.a`.
           (let (digs1 (cas-resolve-external-lib-digests store largs))
             (check (= (length digs1) 1) => #t)
             (check (cas-driver-link-executable!
                     tc.cc [main-o] largs bin1
                     (lambda ()
                       (run-process [tc.cc "-o" bin1 main-o largs ...]
                                    coprocess: void stdout-redirection: #f)))
                    => 'built)
             (check (run-process [bin1]) => "11")
             (check (cas-driver-link-executable!
                     tc.cc [main-o] largs bin2
                     (lambda () (error "must hit when libextmath.a unchanged")))
                    => 'hit)
             ;; Rebuild external `libextmath.a` in-place at the SAME path returning 99!
             (write-file-string lib-c "int ext_val(void) { return 99; }\n")
             (run-process [tc.cc "-c" "-o" lib-o lib-c] coprocess: void stdout-redirection: #f)
             (delete-file lib-a)
             (run-process ["ar" "rcs" lib-a lib-o] coprocess: void stdout-redirection: #f)
             (let (digs2 (cas-resolve-external-lib-digests store largs))
               (check (not (equal? digs1 digs2)) => #t))
             (check (cas-driver-link-executable!
                     tc.cc [main-o] largs bin3
                     (lambda ()
                       (run-process [tc.cc "-o" bin3 main-o largs ...]
                                    coprocess: void stdout-redirection: #f)))
                    => 'built)
             (check (run-process [bin3]) => "99"))
           ;; Verify `GERBIL_CAS_ENV_KEYS` invalidates toolchain ABI key.
           (let ((old-keys (getenv "GERBIL_CAS_ENV_KEYS" #f))
                 (old-val  (getenv "CAS_TEST_CUSTOM_KEY" #f)))
             (unwind-protect
               (begin
                 (setenv "GERBIL_CAS_ENV_KEYS" "CAS_TEST_CUSTOM_KEY")
                 (setenv "CAS_TEST_CUSTOM_KEY" "alpha")
                 (let (abi1 (CasToolchain-abi-key (cas-current-toolchain)))
                   (setenv "CAS_TEST_CUSTOM_KEY" "beta")
                   (let (abi2 (CasToolchain-abi-key (cas-current-toolchain)))
                     (check (not (string=? abi1 abi2)) => #t))))
               (if old-keys (setenv "GERBIL_CAS_ENV_KEYS" old-keys) (setenv "GERBIL_CAS_ENV_KEYS"))
               (if old-val  (setenv "CAS_TEST_CUSTOM_KEY" old-val)  (setenv "CAS_TEST_CUSTOM_KEY"))
               (cas-reset-toolchain-cache!)))))))

    (test-case "Glob/directory extra inputs and binary .ssib/.ssxi.ssb tracking"
      (with-isolated-cas
       (lambda (root store)
         (let* ((src   (path-expand "glob-src" root))
                (lib   (path-expand "glob-lib" root))
                (docs  (path-expand "docs/sub" src))
                (rt1   (path-expand "runtime/cpu" src))
                (rt2   (path-expand "runtime/gpu" src))
                (m-ss  (path-expand "mod.ss" src))
                (org1  (path-expand "contract.org" docs))
                (if1   (path-expand "interface.ss" rt1))
                (if2   (path-expand "interface.ss" rt2))
                (globs '("docs/**/*.org" "runtime/*/interface.ss")))
           (for-each create-directory* [src lib docs rt1 rt2])
           (write-file-string m-ss "(export x)\n(def x 1)\n")
           (write-file-string org1 "* Contract A\n")
           (write-file-string if1 "(export cpu-if)\n")
           ;; Verify expected relpaths include binary expander artifacts (.ssib/.ssxi.ss/.ssxi.ssb).
           (let (rels (expected-module-relpaths-from-stage0 'pkg/mod lib '() '()))
             (check (and (member "pkg/mod.ssib" rels) #t) => #t)
             (check (and (member "pkg/mod.ssxi.ss" rels) #t) => #t)
             (check (and (member "pkg/mod.ssxi.ssb" rels) #t) => #t))
           ;; Stage-0 key MUST change when a matched glob file is edited OR a new file matches!
           (let ((k1 (cadr (cas-make-stage0-try-hit! "pkg" 'pkg/mod m-ss src lib [] '() globs '()))))
             (check (string? k1) => #t)
             ;; Editing matched `docs/sub/contract.org` invalidates key.
             (write-file-string org1 "* Contract edited\n")
             (let ((k2 (cadr (cas-make-stage0-try-hit! "pkg" 'pkg/mod m-ss src lib [] '() globs '()))))
               (check (not (string=? k1 k2)) => #t)
               ;; Adding new matched `runtime/gpu/interface.ss` invalidates key again!
               (write-file-string if2 "(export gpu-if)\n")
               (let ((k3 (cadr (cas-make-stage0-try-hit! "pkg" 'pkg/mod m-ss src lib [] '() globs '()))))
                 (check (not (string=? k2 k3)) => #t))))))))

    (test-case "LLVM ThinLTO cache scope routing and opt-out guards"
      (with-isolated-cas
       (lambda (root store)
         (using (tc (cas-current-toolchain) :- CasToolchain)
           (when (eq? tc.cc-family 'clang)
             (let* ((lto-dir (cas-thinlto-cache-dir root tc.abi-key))
                    (flags   (cas-thinlto-cache-flags tc root '("-flto=thin" "-fuse-ld=lld"))))
               (check (pair? flags) => #t)
               (check (and (string-contains (car flags) lto-dir) #t) => #t)
               (check (file-exists? lto-dir) => #t)
               ;; Never duplicate an explicit caller-provided ThinLTO cache flag.
               (check (cas-thinlto-cache-flags tc root
                        ["-flto=thin" (string-append "-Wl,-cache_path_lto," lto-dir)])
                      => '())
               ;; Honor explicit GERBIL_CAS_THINLTO_CACHE=0 opt-out.
               (let (old (getenv "GERBIL_CAS_THINLTO_CACHE" #f))
                 (unwind-protect
                   (begin
                     (setenv "GERBIL_CAS_THINLTO_CACHE" "0")
                     (check (cas-thinlto-cache-flags tc root '("-flto=thin" "-fuse-ld=lld"))
                            => '()))
                   (if old (setenv "GERBIL_CAS_THINLTO_CACHE" old) (setenv "GERBIL_CAS_THINLTO_CACHE"))))
               ;; Verify executable link hook injects ThinLTO cache flag when accepts-extra-args? is #t.
               (let* ((wdir   (path-expand "thinlto-exe" root))
                      (obj-f  (path-expand "stub.o" wdir))
                      (bin-f  (path-expand "app" wdir))
                      (seen   #f))
                 (create-directory* wdir)
                 (write-file-string obj-f "stub-object-bytes")
                 (check (cas-driver-link-executable!
                         tc.cc [obj-f] '("-flto=thin" "-fuse-ld=lld") bin-f
                         (lambda ((extra '()))
                           (set! seen extra)
                           (write-file-string bin-f "fake-bin"))
                         #t)
                        => 'built)
                 (check (pair? seen) => #t)
                 (check (and (string-contains (car seen) lto-dir) #t) => #t))))))))

    (test-case "Scoped atomic quarantine (L0..L3), epoch invalidation, lease-aware grace purge, and zero collateral"
      (with-isolated-cas
       (lambda (root store)
         (let* ((bytes-a (make-u8vector 4096 65))
                (bytes-b (make-u8vector 4096 66))
                (dig-a   (cas-put-bytes! store bytes-a))
                (dig-b   (cas-put-bytes! store bytes-b)))
           ;; L0 Artifact Scope: quarantining blob A moves ONLY A to quarantine/, leaving B intact!
           (let (lease (cas-acquire-lease! store))
             (cas-lease-pin! lease dig-a store: store)
             (cas-evict-blob! store dig-a)
             (check (file-exists? (cas-blob-path store dig-a)) => #f)
             (check (file-exists? (cas-blob-path store dig-b)) => #t)
             (check (> (cadr (memq quarantines: (cas-stats store))) 0) => #t)
             ;; While live OS lease pins `dig-a`, quarantine purge MUST NOT delete it!
             (check (cas-purge-quarantine! store grace-seconds: 0) => 0)
             (cas-release-lease! store lease)
             ;; Once unpinned and grace elapsed, deferred purge reclaims it cleanly.
             (check (>= (cas-purge-quarantine! store grace-seconds: 0) 1) => #t)))
         ;; L2 Toolchain Scope: 3 consecutive faults on tc-alpha quarantine ONLY tc-alpha,
         ;; bumping its epoch while tc-beta's pch/thinlto and epoch remain 100% intact!
         (let* ((tc-a    "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa")
                (tc-b    "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb")
                (a-pch   (path-expand "pch" (cas-toolchain-scope-dir root tc-a)))
                (a-lto   (cas-thinlto-cache-dir root tc-a))
                (b-pch   (path-expand "pch" (cas-toolchain-scope-dir root tc-b)))
                (b-lto   (cas-thinlto-cache-dir root tc-b)))
           (for-each create-directory* [a-pch a-lto b-pch b-lto])
           (write-file-string (path-expand "stamp" a-pch) "alpha-pch")
           (write-file-string (path-expand "stamp" a-lto) "alpha-lto")
           (write-file-string (path-expand "stamp" b-pch) "beta-pch")
           (write-file-string (path-expand "stamp" b-lto) "beta-lto")
           (check (cas-toolchain-epoch root tc-a) => 1)
           (check (cas-toolchain-epoch root tc-b) => 1)
           (check (cas-record-toolchain-fault! store tc-a threshold: 3) => #f)
           (check (cas-record-toolchain-fault! store tc-a threshold: 3) => #f)
           (check (cas-record-toolchain-fault! store tc-a threshold: 3) => #t)
           (check (file-exists? a-pch) => #f)
           (check (file-exists? a-lto) => #f)
           (check (cas-toolchain-epoch root tc-a) => 2)
           ;; Zero Cross-Toolchain Collateral: tc-beta is completely untouched!
           (check (file-exists? (path-expand "stamp" b-pch)) => #t)
           (check (file-exists? (path-expand "stamp" b-lto)) => #t)
           (check (cas-toolchain-epoch root tc-b) => 1))
         ;; L2 Epoch Action-Key Invalidation: bumping live toolchain epoch changes Stage-0 key!
         (using (tc (cas-current-toolchain) :- CasToolchain)
           (let* ((ep-src (path-expand "ep-src" root))
                  (ep-lib (path-expand "ep-lib" root))
                  (ep-ss  (path-expand "m.ss" ep-src)))
             (for-each create-directory* [ep-src ep-lib])
             (write-file-string ep-ss "(export v)\n(def v 42)\n")
             (let (k1 (cadr (cas-make-stage0-try-hit! "ep" 'ep/m ep-ss ep-src ep-lib [] '() '() '())))
               (check (string? k1) => #t)
               (cas-quarantine-toolchain-scope! store tc.abi-key reason: 'test-epoch)
               (let (k2 (cadr (cas-make-stage0-try-hit! "ep" 'ep/m ep-ss ep-src ep-lib [] '() '() '())))
                 (check (string? k2) => #t)
                 (check (not (string=? k1 k2)) => #t)))))
         ;; L3 Workspace Scope: corrupt stat-cache shard & corrupt projection ledger auto-quarantine
         ;; without touching any shared CAS blobs!
         (let* ((ws-lib    (path-expand "ws-corrupt-lib" root))
                (ws-proj   (path-expand +cas-projection-filename+ ws-lib))
                (ws-src    (path-expand "ws-corrupt-src" root))
                (ws-file   (path-expand "probe.ss" ws-src))
                (shared-d  (cas-put-bytes! store (make-u8vector 4096 67))))
           (for-each create-directory* [ws-src ws-lib (path-directory ws-proj)])
           (write-file-string ws-file "(export z)\n(def z 7)\n")
           ;; Seed & corrupt the local stat-cache shard for `ws-src`.
           (let* ((dig1 (cas-file-sha256-memo ws-file store))
                  (stat-dir (path-expand "stat-cache" root)))
             (cas-stat-cache-flush! store)
             (let (shards (directory-files [path: stat-dir ignore-hidden: 'dot-and-dot-dot]))
               (for-each (lambda (f)
                           (when (string-suffix? ".sexp" f)
                             (write-file-string (path-expand f stat-dir) "(((corrupt-stat")))
                         shards))
             ;; Opening a fresh store instance (new root? No, clear in-memory table via new subpath)
             ;; Instead corrupt projection ledger directly and invoke reconcile -> auto-quarantine!
             (write-file-string ws-proj "(((corrupt-projection-ledger")
             (check (cas-projection-reconcile-buildspec! store ws-lib "ws" '() srcdir: ws-src) => 0)
             ;; Projection ledger was atomically quarantined and cleanly rewritten!
             (let (mfiles (directory-files [path: (path-directory ws-proj) ignore-hidden: 'dot-and-dot-dot]))
               (check (and (ormap (lambda (f) (string-contains f ".quarantine.")) mfiles) #t) => #t))
             ;; Shared CAS blob remains 100% intact!
             (check (file-exists? (cas-blob-path store shared-d)) => #t)
             (check (string? dig1) => #t)))
         ;; Compile-only flag filter strips linker-only flags (-L, -l, -Wl,, -bundle, -framework)
         ;; while preserving compile flags (-O1, -fPIC, -I, -D, -march=native).
         (check (cas-filter-compile-only-flags
                 '("-O1" "-L/opt/homebrew/opt/openssl@3/lib" "-L" "/tmp/lib"
                   "-Wl,-rpath,/tmp/lib" "-bundle" "-shared" "-dynamiclib"
                   "-lssl" "-l" "crypto" "-framework" "Security"
                   "-I/tmp/inc" "-D___DYNAMIC" "-fPIC" "-march=native"))
                => '("-O1" "-I/tmp/inc" "-D___DYNAMIC" "-fPIC" "-march=native"))
         ;; PCH mode resolution respects explicit GAMBIT_PCH_MODE="" disable in gambuild-C
         ;; and gates heuristic GCC .gch fallback strictly on GCC >= 16.
         (check (cas-resolve-pch-mode "include-pch" #t 'clang 17) => 'include-pch)
         (check (cas-resolve-pch-mode "include-gch" #t 'gcc 16) => 'include-gch)
         (check (cas-resolve-pch-mode "" #t 'gcc 13) => #f)
         (check (cas-resolve-pch-mode "" #t 'clang 17) => #f)
         (check (cas-resolve-pch-mode #f #t 'gcc 13) => #f)
         (check (cas-resolve-pch-mode #f #t 'gcc 16) => 'include-gch)
         (check (cas-resolve-pch-mode #f #t 'clang 17) => 'include-pch)
         (check (cas-resolve-pch-mode #f #f 'clang 17) => #f)
         ;; GERBIL_CAS_QUARANTINE_GRACE_SEC env configurability
         (let (saved (getenv "GERBIL_CAS_QUARANTINE_GRACE_SEC" #f))
           (unwind-protect
             (begin
               (setenv "GERBIL_CAS_QUARANTINE_GRACE_SEC" "0")
               (check (cas-quarantine-grace-seconds) => 0)
               (setenv "GERBIL_CAS_QUARANTINE_GRACE_SEC" "42")
               (check (cas-quarantine-grace-seconds) => 42)
               (setenv "GERBIL_CAS_QUARANTINE_GRACE_SEC" "invalid")
               (check (> (cas-quarantine-grace-seconds) 0) => #t))
             (if saved
               (setenv "GERBIL_CAS_QUARANTINE_GRACE_SEC" saved)
               (setenv "GERBIL_CAS_QUARANTINE_GRACE_SEC")))))))

    (test-case "Gambit LLVM codegen: PCH/sharding guards, Direct-MIR #!GMIRB, c2m sidecars & sub-header stamps"
      (with-isolated-cas
       (lambda (root cas-dir)
         (let (store (open-cas-store cas-dir))
           ;; 1. PCH override flags stay 1:1 aligned with Gambit gambuild-C.unix.in
           (for-each
             (lambda (flag)
               (check (cas-is-pch-override-flag? flag) => #t))
             '("-flto" "-flto=thin" "-fno-lto"
               "-D" "-U"
               "-D_GNU_SOURCE" "-D_GNU_SOURCE=1" "-U_GNU_SOURCE"
               "-D_POSIX_C_SOURCE=200809L" "-D_XOPEN_SOURCE=700"
               "-D_DEFAULT_SOURCE" "-D_BSD_SOURCE" "-D_SVID_SOURCE"
               "-D_FILE_OFFSET_BITS=64" "-D_LARGEFILE64_SOURCE"
               "-D_DARWIN_C_SOURCE" "-D_ALL_SOURCE"
               "-D___GENERATIONAL_GC=1" "-U___GENERATIONAL_GC"
               "-D___DYNAMIC_TLS" "-U___DYNAMIC_TLS"
               "-D___GC_SCHEDULER" "-U___GC_SCHEDULER"
               "-D___SINGLE_HOST" "-O2"))
           (check (cas-is-pch-override-flag? "-g") => #f)
           (check (cas-is-pch-override-flag? "-Wall") => #f)
           (check (cas-is-pch-override-flag? "-DMY_APP_FLAG=1") => #f)

           ;; 2. Sharding guard honors GAMBIT_SHARD_LD_R="" and blocks -flto / -D___SINGLE_HOST / c2m
           (check (cas-resolve-shard-ld-r "" "clang" 'clang) => #f)
           (check (cas-resolve-shard-ld-r "${C_COMPILER} -r -nostdlib" "clang" 'clang)
                  => "clang -r -nostdlib")
           (check (cas-resolve-shard-ld-r #f "clang" 'clang) => "clang -r -nostdlib")
           (check (cas-c2m-compiler? "/usr/local/bin/c2m" 'other) => #t)
           (check (cas-c2m-compiler? "clang" 'clang) => #f)

           (using (raw-tc (cas-current-toolchain) :- CasToolchain)
             (let ((clang-tc (CasToolchain
                              raw-tc.abi-key raw-tc.gsc-path raw-tc.gambuild-path
                              raw-tc.gambit-incdir raw-tc.gambit-libdir
                              "clang" 'clang 19 "clang 19" #t #f #f
                              '("-fPIC") '("-fPIC") '() '("-O1")
                              '() '("-D___DYNAMIC") '() '()
                              #t #t 'include-pch "clang -r -nostdlib" #f #t
                              #f #f #f #f))
                   (noshard-tc (CasToolchain
                                raw-tc.abi-key raw-tc.gsc-path raw-tc.gambuild-path
                                raw-tc.gambit-incdir raw-tc.gambit-libdir
                                "clang" 'clang 19 "clang 19" #t #f #f
                                '("-fPIC") '("-fPIC") '() '("-O1")
                                '() '("-D___DYNAMIC") '() '()
                                #t #t 'include-pch #f #f #t
                                #f #f #f #f))
                   (c2m-tc (CasToolchain
                            raw-tc.abi-key raw-tc.gsc-path raw-tc.gambuild-path
                            raw-tc.gambit-incdir raw-tc.gambit-libdir
                            "/opt/mir/bin/c2m" 'c2mir 1 "c2m 1.0" #f #f #f
                            '() '() '() '("-O1")
                            '() '() '() '()
                            #f #f #f "clang -r -nostdlib" #f #f
                            #t 'all #f #f)))
               (check (cas-sharding-allowed? clang-tc 'obj '()) => #t)
               (check (cas-sharding-allowed? clang-tc 'obj '("-flto=thin")) => #f)
               (check (cas-sharding-allowed? clang-tc 'dyn '("-flto")) => #f)
               (check (cas-sharding-allowed? clang-tc 'obj '("-D___SINGLE_HOST")) => #f)
               (check (cas-sharding-allowed? clang-tc 'obj '("-D___GAMBIT_SHARD=0")) => #f)
               (check (cas-sharding-allowed? noshard-tc 'obj '()) => #f)
               (check (cas-sharding-allowed? c2m-tc 'obj '()) => #f)

               ;; 3. Direct-MIR .o1 format detection (#!GMIRX / #!GMIRB / #!GMIR1 / native) & compatibility
               (let* ((fmt-dir (path-expand "mir-fmt" root))
                      (f-gmirx (path-expand "x.o1" fmt-dir))
                      (f-gmirb (path-expand "a.o1" fmt-dir))
                      (f-gmir1 (path-expand "b.o1" fmt-dir))
                      (f-nat   (path-expand "c.o1" fmt-dir))
                      (fake-libmir (path-expand "libmir.so" fmt-dir)))
                 (create-directory* fmt-dir)
                 (write-file-u8vector f-gmirx (u8vector-append '#u8(35 33 71 77 73 82 88 10) '#u8(1 2 3 4)))
                 (write-file-u8vector f-gmirb (u8vector-append '#u8(35 33 71 77 73 82 66 10) '#u8(1 2 3 4)))
                 (write-file-u8vector f-gmir1 (string->utf8 "#!GMIR1\nmodule m:\nendmodule\n"))
                 (write-file-u8vector f-nat '#u8(#x7f #x45 #x4c #x46 2 1 1 0))
                 (write-file-string fake-libmir "fake-libmir-v1")
                 (check (cas-detect-o1-format f-gmirx) => 'gmirx)
                 (check (cas-detect-o1-format f-gmirb) => 'gmirb)
                 (check (cas-detect-o1-format f-gmir1) => 'gmir1)
                 (check (cas-detect-o1-format f-nat) => 'native)
                 (let ((mir-ready-tc (CasToolchain
                                      raw-tc.abi-key raw-tc.gsc-path raw-tc.gambuild-path
                                      raw-tc.gambit-incdir raw-tc.gambit-libdir
                                      "clang" 'clang 19 "clang 19" #t #f #f
                                      '() '() '() '("-O1") '() '() '() '()
                                      #t #t 'include-pch #f #f #t
                                      #t 'dyn fake-libmir "deadbeef")))
                   (check (cas-o1-format-compatible? 'gmirx mir-ready-tc) => #t)
                   (check (cas-o1-format-compatible? 'gmirb mir-ready-tc) => #t)
                   (check (cas-o1-format-compatible? 'gmir1 mir-ready-tc) => #t)
                   (check (cas-o1-format-compatible? 'native mir-ready-tc) => #t)
                   (check (cas-o1-format-compatible? 'gmirx clang-tc) => #f)
                   (check (cas-o1-format-compatible? 'gmirb clang-tc) => #f)
                   (check (cas-o1-format-compatible? 'gmir1 clang-tc) => #f)
                   (check (cas-o1-format-compatible? 'native clang-tc) => #t))

                 ;; 4. GAMBIT_DIRECT_MIR + GAMBIT_LIBMIR + GAMBIT_MIR_OPT isolate abi-key
                 (let ((saved-dm  (getenv "GAMBIT_DIRECT_MIR" #f))
                       (saved-lm  (getenv "GAMBIT_LIBMIR" #f))
                       (saved-opt (getenv "GAMBIT_MIR_OPT" #f)))
                   (unwind-protect
                     (begin
                       (setenv "GAMBIT_DIRECT_MIR" "1")
                       (setenv "GAMBIT_LIBMIR" fake-libmir)
                       (setenv "GAMBIT_MIR_OPT" "2")
                       (cas-reset-toolchain-cache!)
                       (let* ((tc1 (cas-current-toolchain))
                              (abi1 (CasToolchain-abi-key tc1)))
                         (check (CasToolchain-direct-mir-mode tc1) => 'all)
                         (check (string? (CasToolchain-libmir-digest tc1)) => #t)
                         (write-file-string fake-libmir "fake-libmir-rebuilt")
                         (cas-reset-toolchain-cache!)
                         (let* ((tc2 (cas-current-toolchain))
                                (abi2 (CasToolchain-abi-key tc2)))
                           (check (not (string=? abi1 abi2)) => #t))
                         (setenv "GAMBIT_MIR_OPT" "1")
                         (cas-reset-toolchain-cache!)
                         (let (abi3 (CasToolchain-abi-key (cas-current-toolchain)))
                           (check (not (string=? abi1 abi3)) => #t))
                         ;; GAMBIT_NATIVE_OBJ toggles direct native .o emission and must isolate abi-key
                         (let (saved-no (getenv "GAMBIT_NATIVE_OBJ" #f))
                           (unwind-protect
                             (begin
                               (setenv "GAMBIT_NATIVE_OBJ" "0")
                               (cas-reset-toolchain-cache!)
                               (let (abi-no0 (CasToolchain-abi-key (cas-current-toolchain)))
                                 (setenv "GAMBIT_NATIVE_OBJ" "1")
                                 (cas-reset-toolchain-cache!)
                                 (let (abi-no1 (CasToolchain-abi-key (cas-current-toolchain)))
                                   (check (not (string=? abi-no0 abi-no1)) => #t))))
                             (if saved-no
                               (setenv "GAMBIT_NATIVE_OBJ" saved-no)
                               (setenv "GAMBIT_NATIVE_OBJ"))))))
                     (begin
                       (if saved-dm (setenv "GAMBIT_DIRECT_MIR" saved-dm) (setenv "GAMBIT_DIRECT_MIR"))
                       (if saved-lm (setenv "GAMBIT_LIBMIR" saved-lm) (setenv "GAMBIT_LIBMIR"))
                       (if saved-opt (setenv "GAMBIT_MIR_OPT" saved-opt) (setenv "GAMBIT_MIR_OPT"))
                       (cas-reset-toolchain-cache!)))))

               ;; 5. Modular Gambit sub-header edit (`include/_gambit/*.h`) invalidates prebuilt PCH validity
               (let* ((inc-dir (path-expand "mod-inc" root))
                      (sub-dir (path-expand "_gambit" inc-dir))
                      (top-h   (path-expand "gambit.h" inc-dir))
                      (sub-h   (path-expand "module_generation.h" sub-dir))
                      (pch-f   (path-expand "gambit-dyn.h.pch" inc-dir))
                      (pch-h   (path-expand "gambit-dyn-pch.h" inc-dir))
                      (stamp-f (path-expand "gambit-dyn.pch.dir" inc-dir)))
                 (create-directory* sub-dir)
                 (write-file-string top-h "/* gambit.h */\n")
                 (write-file-string sub-h "/* v1 */\n")
                 (let (sub-mt1 (time->seconds (file-info-last-modification-time (file-info sub-h #t))))
                   (let lp ((i 0))
                     (write-file-string pch-h "#define ___GAMBIT_PCH_BUILD\n#include \"gambit.h\"\n")
                     (write-file-string pch-f "pch-bytes")
                     (write-file-string stamp-f (string-append inc-dir "\n"))
                     (let (pch-mt (time->seconds (file-info-last-modification-time (file-info pch-f #t))))
                       (when (and (< pch-mt sub-mt1) (fx< i 50))
                         (thread-yield!)
                         (lp (fx1+ i)))))
                   (check (cas-prebuilt-gambit-pch-valid? inc-dir pch-f stamp-f hdr: pch-h) => #t)
                   ;; A sibling generated `*-pch.h` wrapper (e.g. `gambit-pch.h`) written after
                   ;; `gambit-dyn.h.pch` MUST NOT invalidate `gambit-dyn.h.pch`!
                   (let ((sib-pch-h (path-expand "gambit-pch.h" inc-dir))
                         (pch-mt    (time->seconds (file-info-last-modification-time (file-info pch-f #t)))))
                     (let lp ((i 0))
                       (write-file-string sib-pch-h "#define ___GAMBIT_PCH_BUILD\n#include \"gambit.h\"\n")
                       (let (sib-mt (time->seconds (file-info-last-modification-time (file-info sib-pch-h #t))))
                         (when (and (<= sib-mt pch-mt) (fx< i 60))
                           (thread-sleep! 0.01)
                           (lp (fx1+ i)))))
                     (check (cas-prebuilt-gambit-pch-valid? inc-dir pch-f stamp-f hdr: pch-h) => #t))
                   ;; Editing ONLY `include/_gambit/module_generation.h` MUST invalidate prebuilt PCH!
                   (let (pch-mt (time->seconds (file-info-last-modification-time (file-info pch-f #t))))
                     (let lp ((i 0))
                       (write-file-string sub-h (string-append "/* edited " (number->string i) " */\n"))
                       (let (sub-mt2 (time->seconds (file-info-last-modification-time (file-info sub-h #t))))
                         (when (and (<= sub-mt2 pch-mt) (fx< i 120))
                           (thread-sleep! 0.01)
                           (lp (fx1+ i)))))
                     (check (cas-prebuilt-gambit-pch-valid? inc-dir pch-f stamp-f hdr: pch-h) => #f))))

               ;; 6. `c2m` `.o.mir.bmir` sidecar discovery, link forwarding & exe cache key sensitivity
               (let* ((c2m-dir  (path-expand "c2m-link" root))
                      (obj-f    (path-expand "m.o" c2m-dir))
                      (bmir-f   (string-append obj-f ".mir.bmir"))
                      (exe-f    (path-expand "app.bin" c2m-dir))
                      (seen-arg #f)
                      (builds   0))
                 (create-directory* c2m-dir)
                 (write-file-string obj-f "obj-v1")
                 (write-file-string bmir-f "bmir-v1")
                 (check (cas-c2m-sidecar-paths [obj-f]) => [bmir-f])
                 (check (cas-link-executable-cached!
                         store "/opt/mir/bin/c2m" [obj-f] '() exe-f
                         (lambda ((extra '()))
                           (set! builds (fx1+ builds))
                           (set! seen-arg extra)
                           (write-file-string exe-f "exe-v1"))
                         accepts-extra-args?: #t)
                        => 'built)
                 (check builds => 1)
                 (check (and (pair? seen-arg) (member bmir-f seen-arg) #t) => #t)
                 ;; Warm hit with unchanged sidecar
                 (check (cas-link-executable-cached!
                         store "/opt/mir/bin/c2m" [obj-f] '() exe-f
                         (lambda ((extra '())) (set! builds (fx1+ builds)))
                         accepts-extra-args?: #t)
                        => 'hit)
                 (check builds => 1)
                 ;; Mutating ONLY `.o.mir.bmir` sidecar MUST invalidate exe cache key!
                 (write-file-string bmir-f "bmir-changed")
                 (check (cas-link-executable-cached!
                         store "/opt/mir/bin/c2m" [obj-f] '() exe-f
                         (lambda ((extra '()))
                           (set! builds (fx1+ builds))
                           (write-file-string exe-f "exe-rebuilt"))
                         accepts-extra-args?: #t)
                        => 'built)
                 (check builds => 2))))))))

    (test-case "Adversarial self-healing & atomicity: transitive GC pins, concurrent L2 monotonicity, zero-torn materialization, dead-PID tmp reap"
           (with-temp-dir "gerbil-cas-selfheal-adv-"
             (lambda (root)
               (let* ((store   (open-cas-store (path-expand "cas" root)))
                      (wt-lib  (path-expand "wt-lib" root))
                      (proj-f  (path-expand ".make/cas-projection.sexp" wt-lib))
                      ;; 3000-byte payloads exceed +cas-inline-max-bytes+ (2048) so they become external blobs
                      (pin-bv  (string->utf8 (make-string 3072 #\P)))
                      (unp-bv  (string->utf8 (make-string 3072 #\U)))
                      (k-pin   (cas-sha256-hex-string "pinned-worktree-action"))
                      (k-unp   (cas-sha256-hex-string "unpinned-ephemeral-action")))
                 (create-directory* (path-directory proj-f))
                 (write-file-string proj-f "(gerbil-cas-projection ())\n")

                 ;; 1. Transitive GC Pinning: worktree root pins ONLY action key (`blobs: '()`),
                 ;;    yet aggressive zero-budget `cas-gc!` MUST preserve its external output blobs
                 ;;    while reclaiming unpinned manifests & blobs!
                 (let ((m-pin (cas-publish-manifest! store k-pin [(cons "pinned.o1" pin-bv)]))
                       (m-unp (cas-publish-manifest! store k-unp [(cons "unpinned.o1" unp-bv)])))
                   (let ((pin-dig (vector-ref (car (CasManifest-outputs m-pin)) 1))
                         (unp-dig (vector-ref (car (CasManifest-outputs m-unp)) 1)))
                     (cas-register-worktree-roots! store wt-lib proj-f [k-pin] '())
                     (cas-gc! store nursery-max-bytes: 0 tenured-max-bytes: 0 min-age: 0)
                     (check (cas-has-blob? store pin-dig) => #t)
                     (check (CasManifest? (cas-lookup-manifest store k-pin)) => #t)
                     (check (cas-has-blob? store unp-dig) => #f)))

                 ;; 2. Concurrent L2 Toolchain Escalation Monotonicity & Peer Isolation:
                 ;;    4 threads racing on `abi-a` MUST advance epoch strictly 1 -> 5 (zero lost updates),
                 ;;    while sibling toolchain `abi-b` remains completely untouched!
                 (let* ((abi-a   (cas-sha256-hex-string "toolchain-race-a"))
                        (abi-b   (cas-sha256-hex-string "toolchain-peer-b"))
                        (b-pch   (path-expand "pch/keep.pch" (cas-toolchain-scope-dir (cas-store-root store) abi-b)))
                        (threads #f))
                   (create-directory* (path-directory b-pch))
                   (write-file-string b-pch "peer-pch-intact")
                   (check (cas-toolchain-epoch (cas-store-root store) abi-a) => 1)
                   (set! threads
                     (map (lambda (i)
                            (spawn/name `(l2-race ,i)
                              (lambda () (cas-quarantine-toolchain-scope! store abi-a reason: 'concurrent-race))))
                          '(1 2 3 4)))
                   (for-each thread-join! threads)
                   (check (cas-toolchain-epoch (cas-store-root store) abi-a) => 5)
                   (check (cas-toolchain-epoch (cas-store-root store) abi-b) => 1)
                   (check (file-exists? b-pch) => #t))

                 ;; 3. Two-Phase Zero-Torn-Workspace Materialization Self-Heal:
                 ;;    Corrupting the 2nd external blob of a multi-file manifest MUST fail pre-verification
                 ;;    and quarantine the corrupt blob BEFORE touching ANY file in target `libdir`!
                 (let* ((k-multi  (cas-sha256-hex-string "multi-file-torn-check"))
                        (bv1      (string->utf8 (make-string 3072 #\A)))
                        (bv2      (string->utf8 (make-string 3072 #\B)))
                        (man      (cas-publish-manifest! store k-multi
                                                         [(cons "part1.ssi" bv1)
                                                          (cons "part2.scm" bv2)]))
                        (dig2     (vector-ref (cadr (CasManifest-outputs man)) 1))
                        (bp2      (cas-blob-path store dig2))
                        (mat-dir  (path-expand "clean-ws" root)))
                   (create-directory* mat-dir)
                   ;; Inject silent bit-flip into 2nd external blob (same size, corrupt payload)
                   (ffi-cas-chmod bp2 #o644)
                   (write-file-u8vector bp2 (string->utf8 (make-string 3072 #\X)))
                   (ffi-cas-chmod bp2 #o444)
                   (let (ok? (with-catch
                              (lambda (e)
                                (check (CasDigestMismatchError? e) => #t)
                                #f)
                              (lambda ()
                                (cas-verify-manifest-entries! store man)
                                #t)))
                     (check ok? => #f)
                     ;; Corrupt blob quarantined, zero partial files written into `mat-dir`!
                     (check (file-exists? bp2) => #f)
                     (check (file-exists? (path-expand "part1.ssi" mat-dir)) => #f)
                     (check (file-exists? (path-expand "part2.scm" mat-dir)) => #f)))

                 ;; 4. Dead-PID Crash-Artifact Reclamation & Unique L3 Quarantine Filenames:
                 ;;    Dead-PID staging files/dirs in `tmp/` are reaped on `cas-gc!`; live-PID
                 ;;    staging files survive; repeated L3 quarantines never clobber prior evidence!
                 (let* ((tmp-dir   (path-expand "tmp" (cas-store-root store)))
                        (dead-f    (path-expand ".blob.999999.1.tmp" tmp-dir))
                        (dead-dir  (path-expand ".dyn.999999.crashed.7" tmp-dir))
                        (dead-sub  (path-expand "partial.c" dead-dir))
                        (live-f    (path-expand (string-append ".blob." (number->string (getpid)) ".999.tmp") tmp-dir))
                        (ws-dir    (path-expand "ws-q" root))
                        (ws-stat   (path-expand "shard.sexp" ws-dir)))
                   (create-directory* dead-dir)
                   (create-directory* ws-dir)
                   (write-file-string dead-f "orphaned-blob")
                   (write-file-string dead-sub "orphaned-c")
                   (write-file-string live-f "active-staging")
                   (cas-gc! store)
                   (check (file-exists? dead-f) => #f)
                   (check (file-exists? dead-dir) => #f)
                   (check (file-exists? live-f) => #t)
                   (delete-file live-f)
                   ;; Repeated L3 quarantines in same PID preserve distinct evidence files
                   (write-file-string ws-stat "corrupt-1")
                   (check (cas-quarantine-workspace-scope! ws-stat) => #t)
                   (write-file-string ws-stat "corrupt-2")
                   (check (cas-quarantine-workspace-scope! ws-stat) => #t)
                   (let (qfiles (filter (lambda (n) (string-prefix? "shard.sexp.quarantine." n))
                                        (directory-files ws-dir)))
                     (check (length qfiles) => 2)))))))

    (test-case "Time-skew & multi-agent chaos: GC birth-grace, corrupt external blob convergence, stat-index merge, backward clock-jump guard"
           (with-temp-dir "gerbil-cas-time-chaos-"
             (lambda (root)
               (let* ((store (open-cas-store (path-expand "cas" root))))
                 ;; 1. GC Birth-Grace Protection: freshly written unpinned blob & manifest
                 ;;    MUST survive zero-budget `cas-gc!` under default birth-grace (`min-age: 60`),
                 ;;    and are reclaimed cleanly only when `min-age: 0` is explicitly requested!
                 (let* ((fresh-bv  (string->utf8 (make-string 4096 #\G)))
                        (fresh-key (cas-sha256-hex-string "inflight-peer-action"))
                        (man       (cas-publish-manifest! store fresh-key [(cons "fresh.bin" fresh-bv)]))
                        (dig       (vector-ref (car (CasManifest-outputs man)) 1)))
                   (check (cas-gc-min-age-seconds) => 60)
                   (let (res1 (cas-gc! store nursery-max-bytes: 0 tenured-max-bytes: 0 min-age: 60))
                     (check (pgetq reclaimed-blobs: res1) => 0)
                     (check (cas-has-blob? store dig) => #t)
                     (check (CasManifest? (cas-lookup-manifest store fresh-key promote-on-hit?: #f)) => #t))
                   (let (res2 (cas-gc! store nursery-max-bytes: 0 tenured-max-bytes: 0 min-age: 0))
                     (check (> (pgetq reclaimed-blobs: res2) 0) => #t)
                     (check (cas-has-blob? store dig) => #f)))

                 ;; 2. External (>2KiB) Corrupt Blob Self-Heal Convergence (Zero Livelock):
                 ;;    (a) Same-size bit-flip detected in `cas-get-bytes` MUST atomically quarantine
                 ;;        the corrupt blob BEFORE raising `CasDigestMismatchError`, so subsequent
                 ;;        `cas-put-bytes!` writes a fresh healthy blob (no corrupt dedup livelock!).
                 ;;    (b) Truncated existing blob on disk MUST NOT be deduped by `cas-put-bytes!`.
                 (let* ((good-bv (string->utf8 (make-string 4096 #\H)))
                        (dig     (cas-put-bytes! store good-bv))
                        (bp      (cas-blob-path store dig)))
                   ;; (a) Same-size silent bit-flip
                   (ffi-cas-chmod bp #o644)
                   (write-file-u8vector bp (string->utf8 (make-string 4096 #\Z)))
                   (ffi-cas-chmod bp #o444)
                   (let (caught? (with-catch
                                  (lambda (e) (CasDigestMismatchError? e))
                                  (lambda () (cas-get-bytes store dig) #f)))
                     (check caught? => #t)
                     ;; Corrupt blob was atomically evicted out of blobs/!
                     (check (file-exists? bp) => #f))
                   ;; Republish heals in 1 cycle with zero livelock
                   (check (cas-put-bytes! store good-bv) => dig)
                   (check (equal? (cas-get-bytes store dig) good-bv) => #t)
                   ;; (b) Truncated blob on disk must be quarantined & rewritten by `cas-put-bytes!`
                   (ffi-cas-chmod bp #o644)
                   (write-file-string bp "TRUNC")
                   (ffi-cas-chmod bp #o444)
                   (check (cas-put-bytes! store good-bv) => dig)
                   (check (equal? (cas-get-bytes store dig) good-bv) => #t))

                 ;; 3. Cross-Process `stat-index.ss` Flock-Merged Flush (Zero Lost Updates):
                 ;;    Two agents hashing disjoint files in the SAME directory must BOTH survive
                 ;;    on disk after `cas-stat-cache-flush!`!
                 (let* ((sdir (path-expand "shared-src" root))
                        (fa   (path-expand "alpha.ss" sdir))
                        (fb   (path-expand "beta.ss" sdir)))
                   (create-directory* sdir)
                   (write-file-string fa "(export a) (def a 1)\n")
                   (write-file-string fb "(export b) (def b 2)\n")
                   ;; Hash & flush `alpha.ss` first via store
                   (let* ((da  (cas-file-sha256-memo fa store))
                          (_   (cas-stat-cache-flush! store))
                          (sc  (path-expand "stat-cache" (cas-store-root store)))
                          (sfs (filter (lambda (n) (string-suffix? ".sexp" n))
                                       (directory-files [path: sc ignore-hidden: 'dot-and-dot-dot]))))
                     (check (length sfs) => 1)
                     (let* ((sf       (path-expand (car sfs) sc))
                            (peer-key "sha256:peer-agent-file.ss")
                            (peer-row (vector peer-key (make-u8vector 56 1) "deadbeef"))
                            (disk-d   (call-with-input-file sf read)))
                       ;; Simulate concurrent peer agent flushing `peer-agent-file.ss` into the same shard!
                       (call-with-output-file sf
                         (lambda (p)
                           (write (list (car disk-d) (cons peer-row (cadr disk-d)) (caddr disk-d)) p)
                           (newline p)))
                       ;; Now THIS agent hashes `beta.ss` and flushes: MUST merge, preserving `peer-key`!
                       (let (db (cas-file-sha256-memo fb store))
                         (check (string? da) => #t)
                         (check (string? db) => #t)
                         (cas-stat-cache-flush! store)
                         (let* ((after-d (call-with-input-file sf read))
                                (keys    (map (lambda (r) (vector-ref r 0)) (cadr after-d))))
                           (check (and (member peer-key keys) #t) => #t)
                           (check (and (member "sha256:beta.ss" keys) #t) => #t))))))

                 ;; 4. Backward Clock-Jump (`clock-hwm` + `skew-floor`) Stat-Cache Invalidation:
                 ;;    Planting a future `clock-hwm` (simulating NTP jumping clock backward by 600s)
                 ;;    MUST force re-hashing instead of trusting a poisoned cached digest!
                 (let* ((skew-cas (open-cas-store (path-expand "cas-skew" root)))
                        (sdir     (path-expand "skew-src" root))
                        (fs       (path-expand "skew.ss" sdir)))
                   (create-directory* sdir)
                   (write-file-string fs "(export s) (def s 'real-content)\n")
                   (let* ((real-dig (cas-sha256-hex-file fs))
                          (sig      (cas-file-stat-sig fs))
                          (sc-dir   (path-expand "stat-cache" (cas-store-root skew-cas)))
                          (norm-dir (path-directory (path-normalize (path-expand fs))))
                          (sf       (path-expand (string-append (substring (cas-sha256-hex-string norm-dir) 0 20) ".sexp")
                                                 sc-dir))
                          (future-hwm (+ (time->seconds (current-time)) 600.0)))
                     (create-directory* sc-dir)
                     ;; Plant poisoned digest with exact matching 56-byte `sig` + future `clock-hwm`!
                     (call-with-output-file sf
                       (lambda (p)
                         (write (list 'gerbil-cas-stat
                                      (list (vector "sha256:skew.ss" sig "0000000000000000poisoned"))
                                      future-hwm)
                                p)
                         (newline p)))
                     ;; Reading via `cas-file-sha256-memo` MUST detect `now < future-hwm - 1.0`,
                     ;; reject the poisoned cached digest, and return `real-dig`!
                     (check (cas-file-sha256-memo fs skew-cas) => real-dig)))

                 ;; 5. Backward Clock-Jump Quarantine Grace Protection:
                 ;;    A quarantined entry whose mtime is in the future (simulating NTP backward jump
                 ;;    so `now - mt < 0`) MUST NOT be deleted by `cas-purge-quarantine! grace-seconds: 0`!
                 (let* ((q-bv  (string->utf8 (make-string 3072 #\Q)))
                        (q-dig (cas-put-bytes! store q-bv))
                        (qdir  (path-expand "quarantine" (cas-store-root store))))
                   (cas-evict-blob! store q-dig)
                   (let* ((qfs (filter (lambda (n) (string-prefix? (string-append "l0-blob-" q-dig) n))
                                       (directory-files [path: qdir ignore-hidden: 'dot-and-dot-dot]))))
                     (check (length qfs) => 1)
                     (let* ((qp     (path-expand (car qfs) qdir))
                            (fut-ts (seconds->time (+ (time->seconds (current-time)) 120.0))))
                       (file-last-access-and-modification-times-set! qp fut-ts fut-ts)
                       ;; `now - mt = -120 < 0`: MUST NOT purge!
                       (check (cas-purge-quarantine! store grace-seconds: 0) => 0)
                       (check (file-exists? qp) => #t)))))

                 ;; 6. Native Zero-Dependency SHA-256 FIPS 180-4 Test Vectors (bytes + streaming file):
                 (check (cas-sha256-hex-string "")
                        => "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855")
                 (check (cas-sha256-hex-string "abc")
                        => "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad")
                 (check (cas-sha256-hex-string "abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq")
                        => "248d6a61d20638b8e5c026930c3e6039a33ce45964ff2167f6ecedd419db06c1")
                 (let* ((big-f   (path-expand "sha256-1m.bin" root))
                        (chunk   (make-u8vector 1000000 (char->integer #\a))))
                   (call-with-output-file big-f
                     (lambda (p) (write-subu8vector chunk 0 1000000 p)))
                   (check (cas-sha256-hex-bytes chunk)
                          => "cdc76e5c9914fb9281a1c7e284d73e67f1809a48a497200e046d39ccc7112cd0")
                   (check (cas-sha256-hex-file big-f)
                          => "cdc76e5c9914fb9281a1c7e284d73e67f1809a48a497200e046d39ccc7112cd0"))

                 ;; 7. Semantic `.ssi` empty `(%#begin)` stripping & alpha-canonical `~1.scm` gensym invariance:
                 (let (store (open-cas-store (path-expand "cas-opt" root)))
                   (let* ((sem-dir (path-expand "sem-canon" root))
                          (ssi1    (path-expand "a.ssi" sem-dir))
                          (ssi2    (path-expand "b.ssi" sem-dir))
                          (phi1a   (path-expand "m1~1.scm" sem-dir))
                          (phi1b   (path-expand "m2~1.scm" sem-dir)))
                     (create-directory* sem-dir)
                     (write-file-string ssi1 "(%#begin (%#export #t) (%#define-runtime foo m#foo))\n")
                     (write-file-string ssi2 "(%#begin (%#export #t) (%#begin) (%#define-runtime foo m#foo) (%#begin))\n")
                     (check (cas-semantic-interface-digest ssi1 store)
                            => (cas-semantic-interface-digest ssi2 store))
                     (write-file-string phi1a "(define m#mac (lambda (_%$stx101%_) (let ((__tmp55 _%$stx101%_) (_g13656_ 1)) (cons __tmp55 _g13656_))))\n")
                     (write-file-string phi1b "(define m#mac (lambda (_%$stx999%_) (let ((__tmp888 _%$stx999%_) (_g9776_ 1)) (cons __tmp888 _g9776_))))\n")
                     (check (cas-alpha-canonical-scm-digest phi1a store)
                            => (cas-alpha-canonical-scm-digest phi1b store)))

                   ;; 8. Stat-Validated `ModuleDependencies` Cache (native Scheme `(include ...)`,
                   ;;    `gerbil.pkg`, and build-context isolation across prefix/libdir/loadpath/epoch):
                   (let* ((md-src  (path-expand "mdeps-src" root))
                          (md-lib  (path-expand "mdeps-lib" root))
                          (md-lib2 (path-expand "mdeps-lib2" root))
                          (md-ss   (path-expand "owner.ss" md-src))
                          (md-inc  (path-expand "defs.inc" md-src))
                          (md-pkg  (path-expand "gerbil.pkg" md-src)))
                     (create-directory* md-src)
                     (create-directory* md-lib)
                     (create-directory* md-lib2)
                     (write-file-string md-inc "(import :std/error)\n")
                     (write-file-string md-ss "(include \"defs.inc\")\n(export v)\n(def v 1)\n")
                     (cas-make-module-deps-store! md-ss md-src md-lib #f '() 'owner '(std/error) '())
                     (let (hit1 (cas-make-module-deps-lookup md-ss md-src md-lib #f '()))
                       (check (vector? hit1) => #t)
                       (check (vector-ref hit1 0) => 'owner)
                       (check (vector-ref hit1 1) => '(std/error)))
                     ;; Changing pkg-prefix, libdir, or search-paths MUST miss (no context confusion)!
                     (check (cas-make-module-deps-lookup md-ss md-src md-lib "otherpkg" '()) => #f)
                     (check (cas-make-module-deps-lookup md-ss md-src md-lib2 #f '()) => #f)
                     (check (cas-make-module-deps-lookup md-ss md-src md-lib #f [md-lib2]) => #f)
                     ;; Modifying included file `defs.inc` MUST invalidate cached ModuleDependencies!
                     (write-file-string md-inc "(import :std/error :std/iter)\n")
                     (check (cas-make-module-deps-lookup md-ss md-src md-lib #f '()) => #f)
                     ;; Re-store and verify creating `gerbil.pkg` also invalidates!
                     (cas-make-module-deps-store! md-ss md-src md-lib #f '() 'owner '(std/error std/iter) '())
                     (check (vector? (cas-make-module-deps-lookup md-ss md-src md-lib #f '())) => #t)
                     (write-file-string md-pkg "(package: mdeps)\n")
                     (check (cas-make-module-deps-lookup md-ss md-src md-lib #f '()) => #f)
                     ;; Re-store and verify L2 toolchain epoch quarantine invalidates cached ModuleDependencies!
                     (cas-make-module-deps-store! md-ss md-src md-lib "mdeps" '() 'mdeps/owner '(std/error std/iter) '())
                     (check (vector? (cas-make-module-deps-lookup md-ss md-src md-lib "mdeps" '())) => #t)
                     (using (tc (cas-current-toolchain) :- CasToolchain)
                       (cas-quarantine-toolchain-scope! (open-cas-store) tc.abi-key reason: 'mdeps-epoch-test))
                     (check (cas-make-module-deps-lookup md-ss md-src md-lib "mdeps" '()) => #f))

                   ;; 9. Re-entrant `cas-with-lease` reuses active OS PID lease for same store:
                   (cas-with-lease store
                     (lambda (outer)
                       (cas-with-lease store
                         (lambda (inner)
                           (check (eq? outer inner) => #t)))))

                   ;; 10. Native POSIX `cas-physical-memory` & `cas-call-with-build-lock` fail-fast:
                   (let (mem (cas-physical-memory))
                     (check (and (exact-integer? mem) (> mem 0)) => #t))
                   (let (ldir (path-expand "flock-test" root))
                     (create-directory* ldir)
                     (check (cas-call-with-build-lock ldir (lambda () 'locked-ok) 0) => 'locked-ok)
                     (cas-call-with-build-lock ldir
                       (lambda ()
                         (check-exception
                          (cas-call-with-build-lock ldir (lambda () 'should-not-run) 0)
                          (lambda (e)
                            (and (error? e)
                                 (equal? (Error-message e) "Cannot acquire build directory lock")))))
                       0))

                   ;; 11. Zero-config Direct-MIR auto-resolution & release/opt-out track guards:
                   (let ((s-dm   (getenv "GAMBIT_DIRECT_MIR" #f))
                         (s-rel  (getenv "GERBIL_BUILD_RELEASE" #f))
                         (s-opt  (getenv "GERBIL_BUILD_OPTIMIZED" #f))
                         (s-fast (getenv "GERBIL_BUILD_FAST" #f))
                         (s-trk  (getenv "GERBIL_CAS_TRACK" #f)))
                     (unwind-protect
                       (begin
                         (setenv "GAMBIT_DIRECT_MIR")
                         (setenv "GERBIL_BUILD_RELEASE")
                         (setenv "GERBIL_BUILD_OPTIMIZED")
                         (setenv "GERBIL_BUILD_FAST")
                         (setenv "GERBIL_CAS_TRACK")
                         ;; Auto-enables 'dyn ONLY when BOTH Gambit MIR loader & libmir are available
                         (check (cas-resolve-direct-mir-mode "cc" 'clang #t #t) => 'dyn)
                         (check (cas-resolve-direct-mir-mode "cc" 'clang #t #f) => #f)
                         (check (cas-resolve-direct-mir-mode "cc" 'clang #f #t) => #f)
                         ;; Release and optimized builds automatically stay on full native C track
                         (setenv "GERBIL_BUILD_RELEASE" "t")
                         (check (cas-resolve-direct-mir-mode "cc" 'clang #t #t) => #f)
                         (setenv "GERBIL_BUILD_RELEASE")
                         (setenv "GERBIL_BUILD_OPTIMIZED" "t")
                         (check (cas-resolve-direct-mir-mode "cc" 'clang #t #t) => #f)
                         (setenv "GERBIL_BUILD_OPTIMIZED")
                         ;; Explicit GAMBIT_DIRECT_MIR=0 / off always disables
                         (setenv "GAMBIT_DIRECT_MIR" "0")
                         (check (cas-resolve-direct-mir-mode "cc" 'clang #t #t) => #f)
                         ;; Explicit GAMBIT_DIRECT_MIR=1 forces 'all
                         (setenv "GAMBIT_DIRECT_MIR" "1")
                         (check (cas-resolve-direct-mir-mode "cc" 'clang #f #f) => 'all)
                         ;; GERBIL_BUILD_FAST=1 activates 'fast track
                         (setenv "GERBIL_BUILD_FAST" "1")
                         (check (cas-current-track) => 'fast))
                       (if s-dm   (setenv "GAMBIT_DIRECT_MIR" s-dm)        (setenv "GAMBIT_DIRECT_MIR"))
                       (if s-rel  (setenv "GERBIL_BUILD_RELEASE" s-rel)    (setenv "GERBIL_BUILD_RELEASE"))
                       (if s-opt  (setenv "GERBIL_BUILD_OPTIMIZED" s-opt)  (setenv "GERBIL_BUILD_OPTIMIZED"))
                       (if s-fast (setenv "GERBIL_BUILD_FAST" s-fast)      (setenv "GERBIL_BUILD_FAST"))
                       (if s-trk  (setenv "GERBIL_CAS_TRACK" s-trk)        (setenv "GERBIL_CAS_TRACK"))))

                   ;; 12. Silent persistent `gxc -compile-source` RPC + zero-import `:std/build-script`
                   ;;     + sibling AOT tool dispatch in `gerbil` CLI:
                   (let* ((gxc-bin (path-expand "~~bin/gxc"))
                          (gerbil-bin (path-expand "~~bin/gerbil"))
                          (gxi-bin (path-expand "~~bin/gxi")))
                     ;; 12a. Silent `gxc -compile-source` worker handshake and clean EOF shutdown
                     (let* ((p (open-process [path: gxc-bin
                                              arguments: ["-compile-source"]
                                              stdin-redirection: #t
                                              stdout-redirection: #t
                                              stderr-redirection: #f]))
                            (ready (read p)))
                       (close-output-port p)
                       (let (st (process-status p))
                         (close-port p)
                         (check ready => 'ready)
                         (check st => 0)))
                     ;; 12b. Multi-module build via persistent `gxc` pool (`dependency-processes: 'package`)
                     (let* ((pdir (path-expand "gxc-pool-test" root))
                            (psrc (path-expand "src" pdir))
                            (plib (path-expand "lib" pdir)))
                       (for-each create-directory* [psrc plib])
                       (write-file-string (path-expand "gerbil.pkg" psrc) "(package: gpooltest)\n")
                       (write-file-string (path-expand "a.ss" psrc) "(export a-val)\n(def a-val 11)\n")
                       (write-file-string (path-expand "b.ss" psrc) "(import ./a)\n(export b-val)\n(def b-val (+ a-val 31))\n")
                       (make '("a" "b") srcdir: psrc libdir: plib
                             parallelize: 2 dependency-processes: 'package debug: #f)
                       (check (file-exists? (path-expand "gpooltest/a.ssi" plib)) => #t)
                       (check (file-exists? (path-expand "gpooltest/b.ssi" plib)) => #t)
                       ;; 12c. Zero-import `:std/build-script` meta/spec/compile/clean roundtrip
                       (let ((bscript (path-expand "build.ss" psrc)))
                         (write-file-string bscript
                           (string-append
                            "#!/usr/bin/env gxi\n(import :std/build-script)\n"
                            "(defbuild-script '(\"a\" \"b\") libdir: "
                            (object->string plib) " debug: #f)\n"))
                         (let ((meta-out (run-process [gxi-bin bscript "meta"] directory: psrc)))
                           (check (string-contains meta-out "compile") ? number?))
                         (run-process [gxi-bin bscript "clean"] directory: psrc)
                         (check (file-exists? (path-expand "gpooltest/a.ssi" plib)) => #f)
                         (run-process [gxi-bin bscript "compile" "--fast"] directory: psrc)
                         (check (file-exists? (path-expand "gpooltest/a.ssi" plib)) => #t)))
                     ;; 12d. `gerbil` sibling AOT tool dispatch (`test -h`, `pkg version`, symlink `prof -h`)
                     (when (file-exists? gerbil-bin)
                       (check (string-contains (run-process [gerbil-bin "test" "-h"]) "gxtest") ? number?)
                       (check (string-contains (run-process [gerbil-bin "pkg" "version"]) "Gerbil") ? number?)
                       (check (string-contains (run-process [gerbil-bin "prof" "-h"]) "gxprof") ? number?)))

                   ;; 13. Single-step unsharded direct `.c -> .o1` (track: 'fast + FFI -MD -MF),
                   ;;     pooled `fallback-run` Scheme->C routing, and memoized PCH validation:
                   (let* ((ddir  (path-expand "direct-single-step" root))
                          (scm1  (path-expand "direct_mod.scm" ddir))
                          (o1-1  (path-expand "direct_mod.o1" ddir))
                          (hdr   (path-expand "direct_ffi.h" ddir))
                          (scm2  (path-expand "direct_ffi.scm" ddir))
                          (o1-2  (path-expand "direct_ffi.o1" ddir))
                          (gxi-bin (path-expand "~~bin/gxi"))
                          (tc    (cas-current-toolchain))
                          (c-calls 0)
                          (spy-run
                           (lambda (prog args)
                             (when (member "-c" args)
                               (set! c-calls (+ c-calls 1)))
                             (run-process [prog args ...]
                                          stdin-redirection: #f
                                          stdout-redirection: #f
                                          stderr-redirection: #f
                                          coprocess: void))))
                     (create-directory* ddir)
                     ;; 13a. Memoized prebuilt PCH validation matches live check and survives cache reset
                     (let ((v1 (cas-toolchain-prebuilt-pch-valid? tc "-dyn"))
                           (v2 (cas-toolchain-prebuilt-pch-valid? tc "-dyn")))
                       (check v1 => v2)
                       (cas-reset-toolchain-cache!)
                       (check (cas-toolchain-prebuilt-pch-valid? (cas-current-toolchain) "-dyn") => v1))
                     ;; 13b. Unsharded 'fast track (without GAMBIT_NATIVE_OBJ) routes `-c` through fallback-run
                     (write-file-string scm1 "(define direct-fast-val 99)\n")
                     (let (saved-no (getenv "GAMBIT_NATIVE_OBJ" #f))
                       (unwind-protect
                         (begin
                           (setenv "GAMBIT_NATIVE_OBJ" "0")
                           (cas-reset-toolchain-cache!)
                           (let* ((s0 (cas-shard-stats))
                                  (r1 (cas-compile-dynamic-o1-cached!
                                       store scm1 o1-1 "direct_mod" "direct_mod.o1" '() '()
                                       track: 'fast fallback-run: spy-run))
                                  (s1 (cas-shard-stats))
                                  (r2 (cas-compile-dynamic-o1-cached!
                                       store scm1 o1-1 "direct_mod" "direct_mod.o1" '() '()
                                       track: 'fast fallback-run: spy-run)))
                             (check r1 => 'direct-built)
                             (check r2 => 'whole-hit)
                             (check c-calls => 1)
                             (check (- (pgetq shard-misses: s1) (pgetq shard-misses: s0)) => 0)
                             (check (file-exists? o1-1) => #t)
                             (let (out (run-process [gxi-bin "-e" (object->string `(load ,o1-1))
                                                     "-e" "(write direct-fast-val)"]))
                               (check out => "99"))))
                         (if saved-no
                           (setenv "GAMBIT_NATIVE_OBJ" saved-no)
                           (setenv "GAMBIT_NATIVE_OBJ"))
                         (cas-reset-toolchain-cache!)))
                     ;; 13c. Single-step FFI `.c -> .o1` captures `-MD -MF` header deps and invalidates on edit
                     (write-file-string hdr "#define DIRECT_FFI_VAL 71\n")
                     (write-file-string scm2
                       "(c-declare \"#include \\\"direct_ffi.h\\\"\")\n(define direct-ffi-val (c-lambda () int \"___return(DIRECT_FFI_VAL);\"))\n")
                     (let* ((r1 (cas-compile-dynamic-o1-cached!
                                 store scm2 o1-2 "direct_ffi" "direct_ffi.o1" '() '()
                                 track: 'prod fallback-run: spy-run))
                            (r2 (cas-compile-dynamic-o1-cached!
                                 store scm2 o1-2 "direct_ffi" "direct_ffi.o1" '() '()
                                 track: 'prod fallback-run: spy-run)))
                       (check r1 => 'direct-built)
                       (check r2 => 'whole-hit)
                       (check (run-process [gxi-bin "-e" (object->string `(load ,o1-2))
                                            "-e" "(write (direct-ffi-val))"]) => "71")
                       ;; Mutate included C header: two-level FFI manifest must miss and rebuild with new value!
                       (write-file-string hdr "#define DIRECT_FFI_VAL 88\n")
                       (let (r3 (cas-compile-dynamic-o1-cached!
                                 store scm2 o1-2 "direct_ffi" "direct_ffi.o1" '() '()
                                 track: 'prod fallback-run: spy-run))
                         (check r3 => 'direct-built)
                         (check (run-process [gxi-bin "-e" (object->string `(load ,o1-2))
                                              "-e" "(write (direct-ffi-val))"]) => "88"))))

                   ;; 14. O(1) append-only OS lease pin log (incl. truncated tail recovery) &
                   ;;     scoped in-memory projection session (deferred flush + error unwind):
                   (let* ((lstore (open-cas-store (path-expand "cas-lease-log" root)))
                          (k1     (cas-sha256-hex-string "lease-append-k1"))
                          (k2     (cas-sha256-hex-string "lease-append-k2"))
                          (k3     (cas-sha256-hex-string "lease-append-k3"))
                          (lease  (cas-acquire-lease! lstore)))
                     (unwind-protect
                       (begin
                         (cas-lease-pin-many! lease [k1 k2] store: lstore)
                         (cas-lease-pin! lease k3 store: lstore)
                         ;; Simulate a truncated trailing append line from an abrupt crash
                         (let* ((ldir  (path-expand "leases" (cas-store-root lstore)))
                                (files (directory-files [path: ldir ignore-hidden: 'dot-and-dot-dot]))
                                (lfile (path-expand (car files) ldir)))
                           (let (p (open-output-file [path: lfile append: #t]))
                             (display "(pin \"truncated-without-close" p)
                             (close-port p)))
                         ;; Live lease reader must recover k1, k2, k3 despite truncated trailing line
                         (let-values (((pins live-cnt dead-cnt) (cas-prune-dead-leases! lstore)))
                           (check live-cnt => 1)
                           (check dead-cnt => 0)
                           (check (hash-key? pins k1) => #t)
                           (check (hash-key? pins k2) => #t)
                           (check (hash-key? pins k3) => #t)))
                       (cas-release-lease! lstore lease)))

                   ;; 14b. Projection session defers disk flush, unlinks retired files immediately,
                   ;;      and flushes partial progress via unwind-protect on build error:
                   (let* ((plib   (path-expand "proj-sess-lib" root))
                          (pf     (path-expand ".make/cas-projection.sexp" plib))
                          (retired (path-expand "ps/a~1.o1" plib))
                          (active  (path-expand "ps/a~0.o1" plib)))
                     (create-directory* (path-expand "ps" plib))
                     (write-file-string retired "stale-phase1")
                     (write-file-string active "live-phase0")
                     (check-exception
                      (cas-with-projection-session
                        (lambda ()
                          (cas-projection-record-module!
                           plib "ps" 'ps/a (cas-sha256-hex-string "ps/a")
                           expected-rels: '("ps/a~0.o1"))
                          ;; Retired phase file is unlinked immediately even while disk flush is deferred
                          (check (file-exists? retired) => #f)
                          (check (file-exists? active) => #t)
                          (check (file-exists? pf) => #f)
                          (error "simulated mid-build failure")))
                      (lambda (e) (and (error? e) (equal? (Error-message e) "simulated mid-build failure"))))
                     ;; unwind-protect must have flushed the recorded module to cas-projection.sexp
                     (check (file-exists? pf) => #t)
                     (check (string-contains (read-file-string pf) "ps/a") ? number?))

                   ;; 15. Clean no-op reconcile avoids disk rewrite when ledger & root match,
                   ;;     yet still detects & prunes deleted modules:
                   (let* ((nstore (open-cas-store (path-expand "cas-noop-rec" root)))
                          (nsrc   (path-expand "noop-rec-src" root))
                          (nlib   (path-expand "noop-rec-lib" root))
                          (npf    (path-expand ".make/cas-projection.sexp" nlib)))
                     (for-each create-directory* [nsrc (path-expand "nr" nlib)])
                     (write-file-string (path-expand "a.ss" nsrc) "(export a)\n(def a 1)\n")
                     (write-file-string (path-expand "b.ss" nsrc) "(export b)\n(def b 2)\n")
                     (write-file-string (path-expand "nr/a~0.o1" nlib) "bin-a")
                     (write-file-string (path-expand "nr/b~0.o1" nlib) "bin-b")
                     (let ((entries (list (cons 'nr/a (path-expand "a.ss" nsrc))
                                          (cons 'nr/b (path-expand "b.ss" nsrc)))))
                       (cas-projection-reconcile-buildspec! nstore nlib "nr" entries srcdir: nsrc)
                       (let ((sig0 (cas-file-stat-sig npf)))
                         ;; Clean no-op with identical active modules skips rewriting ledger
                         (check (cas-projection-reconcile-buildspec! nstore nlib "nr" entries
                                                                     srcdir: nsrc clean-noop?: #t) => 0)
                         (check (equal? (cas-file-stat-sig npf) sig0) => #t))
                       ;; Delete b.ss: clean-noop? MUST still detect missing source and prune nr/b!
                       (delete-file (path-expand "b.ss" nsrc))
                       (check (cas-projection-reconcile-buildspec! nstore nlib "nr"
                                                                   (list (cons 'nr/a (path-expand "a.ss" nsrc)))
                                                                   srcdir: nsrc clean-noop?: #t) => 1)
                       (check (file-exists? (path-expand "nr/b~0.o1" nlib)) => #f)
                       (check (file-exists? (path-expand "nr/a~0.o1" nlib)) => #t)))

                   ;; 16. Pure-Scheme PATH resolution & coalesced gambuild + cc --version detection:
                   (let* ((tc-def   (cas-detect-toolchain))
                          (bin-dir  (path-expand "fake-tc-bin" root))
                          (fake-cc  (path-expand "fake-clang-wrapper" bin-dir))
                          (saved-p  (getenv "PATH" #f)))
                     (check (string? (CasToolchain-cc-version tc-def)) => #t)
                     (check (not (equal? (CasToolchain-cc-version tc-def) "unknown-cc-version")) => #t)
                     (create-directory* bin-dir)
                     (write-file-string fake-cc
                       "#!/bin/sh\necho 'clang version 19.1.7 (cas-test-coalesced)'\n")
                     (shell-command (string-append "chmod +x " (object->string fake-cc)))
                     (unwind-protect
                       (begin
                         (setenv "PATH" (if saved-p (string-append bin-dir ":" saved-p) bin-dir))
                         ;; Passing bare executable name exercises pure-Scheme PATH lookup + coalesced --version
                         (let ((tc-ovr (cas-detect-toolchain #f "fake-clang-wrapper")))
                           (check (CasToolchain-cc-family tc-ovr) => 'clang)
                           (check (CasToolchain-cc-major tc-ovr) => 19)
                           (check (CasToolchain-cc-version tc-ovr) => "clang version 19.1.7 (cas-test-coalesced)")))
                       (if saved-p (setenv "PATH" saved-p) (setenv "PATH"))))

                   ;; 17. ProjectionSession flock-merged delta flush & reconcile preserve concurrent peer packages:
                   (let* ((mstore (open-cas-store (path-expand "cas-proj-merge" root)))
                          (msrcA  (path-expand "merge-src-a" root))
                          (msrcB  (path-expand "merge-src-b" root))
                          (mlib   (path-expand "merge-shared-lib" root))
                          (mpf    (path-expand ".make/cas-projection.sexp" mlib)))
                     (for-each create-directory*
                               [msrcA msrcB (path-expand "pkgA" mlib) (path-expand "pkgB" mlib)])
                     (write-file-string (path-expand "m1.ss" msrcA) "(export m1)\n(def m1 1)\n")
                     (write-file-string (path-expand "m2.ss" msrcB) "(export m2)\n(def m2 2)\n")
                     (write-file-string (path-expand "pkgA/m1~0.o1" mlib) "bin-a1")
                     (write-file-string (path-expand "pkgB/m2~0.o1" mlib) "bin-b2")
                     (cas-with-projection-session
                       (lambda ()
                         ;; Agent A records pkgA/m1 inside its buffered session
                         (cas-projection-record-module! mlib "pkgA" 'pkgA/m1
                                                        (cas-sha256-hex-string "key-a1")
                                                        srcdir: msrcA srcpath: (path-expand "m1.ss" msrcA)
                                                        expected-rels: '("pkgA/m1~0.o1"))
                         ;; Peer Agent B (independent OS process!) records pkgB/m2 into the same libdir concurrently
                         (let* ((peer-expr
                                 (object->string
                                  `(cas-projection-record-module!
                                    ,mlib "pkgB" 'pkgB/m2 ,(cas-sha256-hex-string "key-b2")
                                    srcdir: ,msrcB srcpath: ,(path-expand "m2.ss" msrcB)
                                    expected-rels: '("pkgB/m2~0.o1"))))
                                (p (open-process
                                    [path: (path-expand "~~bin/gxi")
                                     stderr-redirection: #t
                                     arguments: ["-e" "(import :std/make/cas)" "-e" peer-expr]])))
                           (check (process-status p) => 0)
                           (close-port p))
                         ;; Agent A reconciles pkgA: MUST reload & merge, NEVER clobbering pkgB/m2!
                         (cas-projection-reconcile-buildspec! mstore mlib "pkgA"
                                                              (list (cons 'pkgA/m1 (path-expand "m1.ss" msrcA)))
                                                              srcdir: msrcA)))
                     (let (txt (read-file-string mpf))
                       (check (string-contains txt "pkgA/m1") ? number?)
                       (check (string-contains txt "pkgB/m2") ? number?)))

                   ;; 18. GC birth-grace protects older deduplicated blobs referenced by young manifests:
                   (let* ((dstore (open-cas-store (path-expand "cas-dedup-gc" root)))
                          (payload (make-u8vector 24576 91))
                          (dig    (cas-put-bytes! dstore payload))
                          (bp     (cas-blob-path dstore dig))
                          (akey   (cas-sha256-hex-string "young-man-dedup-blob"))
                          (old-t  (seconds->time (- (time->seconds (current-time)) 7200.0))))
                     ;; Backdate blob to 2 hours ago, then publish fresh young manifest referencing it
                     (file-last-access-and-modification-times-set! bp old-t old-t)
                     (cas-publish-manifest! dstore akey [(cons "dedup.bin" payload)])
                     ;; Dedup hit must have refreshed blob mtime near now
                     (check (< (- (time->seconds (current-time))
                                  (time->seconds (file-info-last-modification-time (file-info bp #t))))
                               10.0)
                            => #t)
                     ;; Even if blob mtime is explicitly backdated again, young manifest birth-grace
                     ;; MUST transitively protect the blob from GC eviction!
                     (file-last-access-and-modification-times-set! bp old-t old-t)
                     (cas-gc! dstore nursery-max-bytes: 1 tenured-max-bytes: 1 min-age: 60)
                     (check (file-exists? bp) => #t)
                     (check (CasManifest? (cas-lookup-manifest dstore akey)) => #t))

                   ;; 19. Append-only OS lease self-heals missing lease file & guards live-PID leases:
                   (let* ((lstore (open-cas-store (path-expand "cas-lease-heal" root)))
                          (ldir   (path-expand "leases" (cas-store-root lstore)))
                          (lease  (cas-acquire-lease! lstore))
                          (k1     (cas-sha256-hex-string "lease-k1"))
                          (k2     (cas-sha256-hex-string "lease-k2"))
                          (lfiles (filter (lambda (f) (string-suffix? ".lease" f))
                                          (directory-files [path: ldir ignore-hidden: 'dot-and-dot-dot])))
                          (lpath  (path-expand (car lfiles) ldir)))
                     (unwind-protect
                       (begin
                         (cas-lease-pin! lease k1 store: lstore)
                         ;; Simulate external removal of the .lease file before next pin append
                         (delete-file lpath)
                         (check (file-exists? lpath) => #f)
                         (cas-lease-pin! lease k2 store: lstore)
                         ;; Must self-heal with valid header + BOTH k1 and k2 (never headerless!)
                         (check (file-exists? lpath) => #t)
                         (let (hdr (call-with-input-file lpath read))
                           (check (and (pair? hdr) (eq? (car hdr) 'gerbil-cas-lease)) => #t))
                         (let-values (((pins live-n _dead-n) (cas-prune-dead-leases! lstore)))
                           (check (>= live-n 1) => #t)
                           (check (hash-get pins k1) => #t)
                           (check (hash-get pins k2) => #t))
                         ;; A malformed lease file with a LIVE PID must NOT be unlinked by prune,
                         ;; whereas a malformed lease file with a DEAD PID IS reaped.
                         (let* ((dead-pid-str (run-process ["sh" "-c" "echo $$"]))
                                (dead-pid     (string->number (string-trim dead-pid-str)))
                                (live-bad     (path-expand (string-append (number->string (getpid)) ".888.lease")
                                                           (path-expand "leases" (cas-store-root lstore))))
                                (dead-bad     (path-expand (string-append (number->string dead-pid) ".889.lease")
                                                           (path-expand "leases" (cas-store-root lstore)))))
                           (write-file-string live-bad "(pin \"orphan\")\n")
                           (write-file-string dead-bad "(pin \"orphan\")\n")
                           (unwind-protect
                             (let-values (((_p _ln dead-n) (cas-prune-dead-leases! lstore)))
                               (check (file-exists? live-bad) => #t)
                               (check (file-exists? dead-bad) => #f)
                               (check (>= dead-n 1) => #t))
                             (when (file-exists? live-bad) (delete-file live-bad)))))
                       (cas-release-lease! lstore lease)))

                   ;; 20. Two-level C-FFI depfile parser: missing header aborts (#f), $$ unescapes,
                   ;;     and allow-missing-c?: #t only tolerates transient .c files:
                   (let* ((ddir   (path-expand "depfile-test" root))
                          (src-c  (path-expand "mod.c" ddir))
                          (hdr-a  (path-expand "hdr$1.h" ddir))
                          (hdr-b  (path-expand "missing.h" ddir))
                          (dep1   (path-expand "ok.d" ddir))
                          (dep2   (path-expand "torn.d" ddir))
                          (dep3   (path-expand "gsc-tmp.d" ddir)))
                     (create-directory* ddir)
                     (write-file-string src-c "int x = 1;\n")
                     (write-file-string hdr-a "#define A 1\n")
                     (write-file-string dep1
                       (string-append "mod.o: " src-c " " (path-expand "hdr$$1.h" ddir) "\n"))
                     (check (cas-parse-cc-depfile dep1 src-c) => (list (path-normalize hdr-a)))
                     ;; Torn edit: hdr-b vanished before depfile parse -> MUST abort with #f
                     (write-file-string dep2
                       (string-append "mod.o: " src-c " " hdr-a " " hdr-b "\n"))
                     (check (cas-parse-cc-depfile dep2 src-c) => #f)
                     ;; gsc fallback: missing transient .c allowed when allow-missing-c?: #t,
                     ;; but missing .h still aborts with #f!
                     (write-file-string dep3
                       (string-append "mod.o1: " (path-expand "ephemeral.c" ddir) " " hdr-a "\n"))
                     (check (cas-parse-cc-depfile dep3 "" allow-missing-c?: #t)
                            => (list (path-normalize hdr-a)))
                     (check (cas-parse-cc-depfile dep2 "" allow-missing-c?: #t) => #f))

                   ;; 21. Stat-index backward clock-jump nadir poisoning guard:
                   ;;     Even when a file's mtime predates `now - 2.0` (edited at the
                   ;;     unobserved nadir of a backward NTP jump), a shard with future
                   ;;     `clock-hwm` MUST be quarantined and never return stale digests:
                   (let* ((nadir-cas (open-cas-store (path-expand "cas-nadir" root)))
                          (ndir      (path-expand "nadir-src" root))
                          (nf        (path-expand "nadir.ss" ndir)))
                     (create-directory* ndir)
                     (write-file-string nf "(def nadir-v 2)\n")
                     (run-process ["touch" "-t" "202401010000" nf]
                                  stdin-redirection: #f stdout-redirection: #f stderr-redirection: #f
                                  coprocess: void)
                     (let* ((norm-nf  (path-normalize (path-expand nf)))
                            (sig      (cas-file-stat-sig norm-nf))
                            (real-dig (cas-sha256-hex-file norm-nf))
                            (sc-dir   (path-expand "stat-cache" (cas-store-root nadir-cas)))
                            (sf       (path-expand
                                       (string-append (substring (cas-sha256-hex-string (path-directory norm-nf)) 0 20)
                                                      ".sexp")
                                       sc-dir))
                            (fut-hwm  (+ (time->seconds (current-time)) 600.0)))
                       (create-directory* sc-dir)
                       (call-with-output-file sf
                         (lambda (p)
                           (write (list 'gerbil-cas-stat
                                        (list (vector "sha256:nadir.ss" sig "deadbeef00000000nadirpoison"))
                                        fut-hwm)
                                  p)
                           (newline p)))
                       (check (cas-file-sha256-memo nf nadir-cas) => real-dig)
                       (cas-stat-cache-flush! nadir-cas)
                       ;; Quarantine evidence created & fresh shard now holds real-dig:
                       (let (qfiles (filter (lambda (n) (string-contains n ".quarantine."))
                                            (directory-files [path: sc-dir ignore-hidden: 'dot-and-dot-dot])))
                         (check (pair? qfiles) => #t))))

                   ;; 22. Epoch-versioned L2 PCH/ThinLTO quarantine isolation + dead `.shards` tmp reap:
                   (let* ((ep-cas   (open-cas-store (path-expand "cas-ep-iso" root)))
                          (ep-root  (cas-store-root ep-cas))
                          (tc-key   "e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2e2")
                          (lto-e1   (cas-thinlto-cache-dir ep-root tc-key))
                          (scope-d  (cas-toolchain-scope-dir ep-root tc-key))
                          (pch-e1   (path-expand "pch/e1/obj-prod-aaa" scope-d))
                          (pch-e2   (path-expand "pch/e2/obj-prod-aaa" scope-d))
                          (lto-e2   (path-expand "thinlto/e2" scope-d)))
                     (check (string-suffix? "/thinlto/e1" lto-e1) => #t)
                     (for-each create-directory* [lto-e1 pch-e1 pch-e2 lto-e2])
                     (write-file-string (path-expand "p1" pch-e1) "ep1")
                     (write-file-string (path-expand "p2" pch-e2) "ep2")
                     (write-file-string (path-expand "l1" lto-e1) "lto1")
                     (write-file-string (path-expand "l2" lto-e2) "lto2")
                     (cas-quarantine-toolchain-scope! ep-cas tc-key reason: 'epoch-isolation-test)
                     ;; Epoch advanced to 2; e1 dirs quarantined; e2 dirs 100% untouched!
                     (check (cas-toolchain-epoch ep-root tc-key) => 2)
                     (check (file-exists? (path-expand "pch/e1" scope-d)) => #f)
                     (check (file-exists? lto-e1) => #f)
                     (check (file-exists? (path-expand "p2" pch-e2)) => #t)
                     (check (file-exists? (path-expand "l2" lto-e2)) => #t)
                     (check (cas-thinlto-cache-dir ep-root tc-key) => lto-e2)
                     ;; Dead-PID `.shards.<dead-pid>.*` tmp dir must be reaped:
                     (let* ((dead-pid-str (run-process ["sh" "-c" "echo $$"]))
                            (dead-pid     (string->number (string-trim dead-pid-str)))
                            (shard-tmp    (path-expand (string-append ".shards." (number->string dead-pid) ".99.m.o")
                                                       (path-expand "tmp" ep-root))))
                       (create-directory* shard-tmp)
                       (write-file-string (path-expand "s0.o" shard-tmp) "orphan")
                       (check (>= (cas-prune-dead-tmp! ep-cas) 1) => #t)
                       (check (file-exists? shard-tmp) => #f)))

                   ;; 23. Executable link Pre/Post Torn-Commit Gate:
                   ;;     Mutating an input `.o` mid-link MUST abort CAS publication!
                   (let* ((lk-cas (open-cas-store (path-expand "cas-lk-torn" root)))
                          (lk-dir (path-expand "lk-torn" root))
                          (in-o   (path-expand "input.o" lk-dir))
                          (out-b  (path-expand "app.bin" lk-dir)))
                     (create-directory* lk-dir)
                     (write-file-string in-o "OBJ-V1-BYTES")
                     (check (cas-link-executable-cached!
                             lk-cas "cc" [in-o] '() out-b
                             (lambda ()
                               ;; Concurrent agent mutates input.o mid-link!
                               (write-file-string in-o "OBJ-V2-TORN-MID-LINK")
                               (write-file-string out-b "TORN-BIN")))
                            => 'built)
                     ;; Restore V1 bytes and link again: MUST NOT hit the torn V1 key!
                     (write-file-string in-o "OBJ-V1-BYTES")
                     (check (cas-link-executable-cached!
                             lk-cas "cc" [in-o] '() out-b
                             (lambda () (write-file-string out-b "CLEAN-V1-BIN")))
                            => 'built)
                     ;; Now clean V1 IS cached and hits:
                     (check (cas-link-executable-cached!
                             lk-cas "cc" [in-o] '() out-b
                             (lambda () (error "should hit clean V1")))
                            => 'hit)
                     (check (read-file-string out-b) => "CLEAN-V1-BIN"))

                   ;; 24. `cas-gxtest-fresh-memo-context` re-reads `tc-epoch` & symlinked `extra-in-digs`:
                   (let* ((tc-cas   (open-cas-store (path-expand "cas-gx-fresh" root)))
                          (gx-dir   (path-expand "gx-fresh" root))
                          (tfile    (path-expand "sample-test.ss" gx-dir))
                          (fix-real (path-expand "fixture-real.txt" gx-dir))
                          (fix-link (path-expand "fixture-link.txt" gx-dir))
                          (old-ext  (getenv "GERBIL_CAS_EXTRA_INPUTS" #f)))
                     (create-directory* gx-dir)
                     (write-file-string tfile "(import :std/test)\n(export t-test)\n(def t-test (test-suite \"s\" (test-case \"c\" (check 1 => 1))))\n")
                     (write-file-string fix-real "fixture-v1\n")
                     (create-symbolic-link fix-real fix-link)
                     (unwind-protect
                       (begin
                         (setenv "GERBIL_CAS_EXTRA_INPUTS" fix-link)
                         (let* ((ctx1 (make-gxtest-cas-context tc-cas))
                                (k1   (cas-gxtest-pass-key ctx1 tfile)))
                           (check (string? k1) => #t)
                           ;; Mutate symlink target mid-test -> fresh memo context MUST yield a new key!
                           (write-file-string fix-real "fixture-v2-changed\n")
                           (let* ((ctx2 (cas-gxtest-fresh-memo-context ctx1))
                                  (k2   (cas-gxtest-pass-key ctx2 tfile)))
                             (check (string? k2) => #t)
                             (check (not (string=? k1 k2)) => #t)
                             ;; L2 toolchain quarantine mid-test -> fresh memo context MUST bump epoch & key!
                             (using (tc (cas-current-toolchain) :- CasToolchain)
                               (cas-quarantine-toolchain-scope! tc-cas tc.abi-key reason: 'gxtest-epoch-test))
                             (let* ((ctx3 (cas-gxtest-fresh-memo-context ctx2))
                                    (k3   (cas-gxtest-pass-key ctx3 tfile)))
                               (check (string? k3) => #t)
                               (check (not (string=? k2 k3)) => #t)))))
                       (if old-ext
                         (setenv "GERBIL_CAS_EXTRA_INPUTS" old-ext)
                         (setenv "GERBIL_CAS_EXTRA_INPUTS"))))

                   ;; 25. Phase-Tower Soundness in Stage-0 Semantic Early Cutoff:
                   ;;     A pure runtime phi-0 library imported via `(for-syntax :ptower/helper)`
                   ;;     MUST invalidate consumer Stage-0 CAS when `helper~0.o1` changes (even
                   ;;     with unchanged `helper.ssi`/`helper.ssxi`), while normal phi-0 sibling
                   ;;     `:ptower/peer` STILL enjoys Semantic Early Cutoff!
                   (let* ((pt-src  (path-expand "ptower-src" root))
                          (pt-lib1 (path-expand "ptower-lib1" root))
                          (pt-lib2 (path-expand "ptower-lib2" root))
                          (pt-lib3 (path-expand "ptower-lib3" root))
                          (pt-bin  (path-expand "ptower-bin" root))
                          (helper-ss (path-expand "helper.ss" pt-src))
                          (peer-ss   (path-expand "peer.ss" pt-src))
                          (cons-ss   (path-expand "consumer.ss" pt-src)))
                     (for-each create-directory* [pt-src pt-lib1 pt-lib2 pt-lib3 pt-bin])
                     (write-file-string (path-expand "gerbil.pkg" pt-src) "(package: ptower)\n")
                     (write-file-string helper-ss "(export magic-num)\n(def (magic-num) 42)\n")
                     (write-file-string peer-ss "(export peer-val)\n(def (peer-val) 1)\n")
                     (write-file-string cons-ss
                       (string-append
                        "(import :ptower/peer (for-syntax :ptower/helper))\n"
                        "(export expanded-magic)\n"
                        "(defsyntax (emit-magic stx)\n"
                        "  (datum->syntax stx (magic-num)))\n"
                        "(def (expanded-magic) (+ (emit-magic) (peer-val)))\n"))
                     ;; Build 1: cold compile into lib1 -> 42 + 1 = 43
                     (make '("helper" "peer" "consumer")
                           srcdir: pt-src libdir: pt-lib1 bindir: pt-bin parallelize: 1)
                     (let (out1 (run-process
                                 ["env" (string-append "GERBIL_LOADPATH=" pt-lib1 ":" (getenv "GERBIL_LOADPATH" ""))
                                  (path-expand "bin/gxi" (getenv "GERBIL_HOME" (gerbil-home)))
                                  "-e" "(import :ptower/consumer)"
                                  "-e" "(display (expanded-magic))"]))
                       (check out1 => "43"))
                     ;; Build 2: mutate ONLY phi-0 runtime `peer.ss` (1 -> 2, same interface) ->
                     ;; `helper` & `consumer` MUST HIT Stage-0 CAS (Semantic Early Cutoff preserved!)
                     (write-file-string peer-ss "(export peer-val)\n(def (peer-val) 2)\n")
                     (let (s0-before (cas-projection-stats))
                       (make '("helper" "peer" "consumer")
                             srcdir: pt-src libdir: pt-lib2 bindir: pt-bin parallelize: 1)
                       (let (s0-after (cas-projection-stats))
                         ;; helper + consumer = 2 Stage-0 hits; only peer missed!
                         (check (- (pgetq stage0-hits: s0-after) (pgetq stage0-hits: s0-before)) => 2)
                         (check (- (pgetq stage0-misses: s0-after) (pgetq stage0-misses: s0-before)) => 1)))
                     ;; Build 3: mutate ONLY `(for-syntax :ptower/helper)` runtime body (42 -> 99,
                     ;; same `.ssi`/`.ssxi`, NO macros in `helper.ss`!) -> `consumer` MUST MISS Stage-0!
                     (write-file-string helper-ss "(export magic-num)\n(def (magic-num) 99)\n")
                     (let (s0-before (cas-projection-stats))
                       (make '("helper" "peer" "consumer")
                             srcdir: pt-src libdir: pt-lib3 bindir: pt-bin parallelize: 1)
                       (let (s0-after (cas-projection-stats))
                         ;; peer hits (1); helper & consumer BOTH miss (2)!
                         (check (- (pgetq stage0-hits: s0-after) (pgetq stage0-hits: s0-before)) => 1)
                         (check (- (pgetq stage0-misses: s0-after) (pgetq stage0-misses: s0-before)) => 2)))
                     ;; Live runtime check in lib3: 99 + 2 = 101!
                     (let (out3 (run-process
                                 ["env" (string-append "GERBIL_LOADPATH=" pt-lib3 ":" (getenv "GERBIL_LOADPATH" ""))
                                  (path-expand "bin/gxi" (getenv "GERBIL_HOME" (gerbil-home)))
                                  "-e" "(import :ptower/consumer)"
                                  "-e" "(display (expanded-magic))"]))
                       (check out3 => "101")))

                   ;; 26. Tenured Inline-Manifest Quota Conservation in `cas-gc!`:
                   ;;     Unpinned aged tenured manifests with inline-only outputs (zero external
                   ;;     blobs) MUST be reclaimed under tight `tenured-max-bytes`, while pinned
                   ;;     worktree root manifests survive!
                   (let* ((gc-store (open-cas-store (path-expand "cas-tenured-inline" root)))
                          (wt-lib   (path-expand "ti-wt-lib" root))
                          (proj-f   (path-expand ".make/cas-projection.sexp" wt-lib))
                          (pin-k    (cas-sha256-hex-string "pinned-tenured-inline"))
                          (unp-keys '()))
                     (create-directory* (path-directory proj-f))
                     (write-file-string proj-f "(gerbil-cas-projection ())\n")
                     (cas-publish-manifest! gc-store pin-k [(cons "tiny.sexp" (string->utf8 "(pinned)"))]
                                            tier: 'tenured)
                     (cas-register-worktree-roots! gc-store wt-lib proj-f [pin-k] '())
                     (let lp ((i 0 :- :fixnum))
                       (when (fx< i 8)
                         (let (k (cas-sha256-hex-string (string-append "unpinned-tenured-inline-" (number->string i))))
                           (cas-publish-manifest! gc-store k [(cons "tiny.sexp" (string->utf8 "(inline-payload)"))]
                                                  tier: 'tenured)
                           (set! unp-keys (cons k unp-keys))
                           (lp (fx1+ i)))))
                     (let (gc-res (cas-gc! gc-store nursery-max-bytes: 0 tenured-max-bytes: 0 min-age: 0))
                       (check (>= (pgetq reclaimed-manifests: gc-res) 8) => #t)
                       (check (CasManifest? (cas-lookup-manifest gc-store pin-k promote-on-hit?: #f)) => #t)
                       (for-each
                         (lambda (k)
                           (check (cas-lookup-manifest gc-store k promote-on-hit?: #f) => #f))
                         unp-keys)))

                   ;; 27. Symlinked `extra-inputs` (directory & glob) in Stage-0 CAS:
                   ;;     Editing the target behind a symlinked extra-input MUST invalidate Stage-0!
                   (let* ((sy-src  (path-expand "sym-extra-src" root))
                          (sy-real (path-expand "sym-extra-real" root))
                          (sy-link (path-expand "assets" sy-src))
                          (sy-data (path-expand "data.txt" sy-real))
                          (sy-lib1 (path-expand "sym-extra-lib1" root))
                          (sy-lib2 (path-expand "sym-extra-lib2" root))
                          (sy-bin  (path-expand "sym-extra-bin" root)))
                     (for-each create-directory* [sy-src sy-real sy-lib1 sy-lib2 sy-bin])
                     (write-file-string (path-expand "gerbil.pkg" sy-src) "(package: symex)\n")
                     (write-file-string sy-data "v1\n")
                     (create-symbolic-link sy-real sy-link)
                     (write-file-string (path-expand "mod.ss" sy-src) "(export ok)\n(def (ok) 1)\n")
                     (def sym-spec '((gxc: "mod" (extra-inputs: ("assets" "assets/*.txt")))))
                     (make sym-spec srcdir: sy-src libdir: sy-lib1 bindir: sy-bin parallelize: 1)
                     ;; Mutate symlink target -> Stage-0 MUST miss when building into lib2!
                     (write-file-string sy-data "v2-mutated\n")
                     (let (s0-before (cas-projection-stats))
                       (make sym-spec srcdir: sy-src libdir: sy-lib2 bindir: sy-bin parallelize: 1)
                       (let (s0-after (cas-projection-stats))
                         (check (- (pgetq stage0-misses: s0-after) (pgetq stage0-misses: s0-before)) => 1)
                         (check (- (pgetq stage0-hits: s0-after) (pgetq stage0-hits: s0-before)) => 0))))

                   ;; 28. Cross-Process Manifest Cache Coherence (`sh.man-cache` stat-sig):
                   ;;     Atomic on-disk replacement by a peer agent (e.g. drift repair or
                   ;;     tenured shadowing nursery) MUST immediately invalidate `sh.man-cache`.
                   (let* ((coh-store (open-cas-store (path-expand "cas-coherence" root)))
                          (k1        (cas-sha256-hex-string "coh-tenured-replace"))
                          (k2        (cas-sha256-hex-string "coh-nursery-shadow"))
                          (b1        (string->utf8 "payload-v1"))
                          (b2        (string->utf8 "payload-v2"))
                          (d2        (cas-sha256-hex-bytes b2)))
                     ;; 28a. Peer replaces tenured manifest atomically via tmp + rename
                     (cas-publish-manifest! coh-store k1 [(cons "out.txt" b1)] tier: 'tenured)
                     (let (m1 (cas-lookup-manifest coh-store k1 promote-on-hit?: #f))
                       (check (CasManifest? m1) => #t)
                       (check (utf8->string (cas-entry-bytes coh-store (car (CasManifest-outputs m1)))) => "payload-v1"))
                     (let* ((tp  (cas-manifest-path coh-store k1 'tenured))
                            (tmp (string-append tp ".peer.tmp")))
                       (call-with-output-file tmp
                         (lambda (p)
                           (write (list +cas-manifest-magic+ k1 [(vector "out.txt" d2 (u8vector-length b2) #f b2)] '()) p)
                           (newline p)))
                       (rename-file tmp tp #t))
                     (let (m2 (cas-lookup-manifest coh-store k1 promote-on-hit?: #f))
                       (check (CasManifest? m2) => #t)
                       (check (utf8->string (cas-entry-bytes coh-store (car (CasManifest-outputs m2)))) => "payload-v2"))
                     ;; 28b. Peer publishes tenured manifest shadowing cached nursery manifest
                     (cas-publish-manifest! coh-store k2 [(cons "out.txt" b1)] tier: 'nursery)
                     (let (mn (cas-lookup-manifest coh-store k2 promote-on-hit?: #f))
                       (check (CasManifest? mn) => #t)
                       (check (CasManifest-tier mn) => 'nursery))
                     (let* ((tp  (cas-manifest-path coh-store k2 'tenured))
                            (tmp (string-append tp ".peer.tmp")))
                       (create-directory* (path-directory tp))
                       (call-with-output-file tmp
                         (lambda (p)
                           (write (list +cas-manifest-magic+ k2 [(vector "out.txt" d2 (u8vector-length b2) #f b2)] '()) p)
                           (newline p)))
                       (rename-file tmp tp #t))
                     (let (mt (cas-lookup-manifest coh-store k2 promote-on-hit?: #f))
                       (check (CasManifest? mt) => #t)
                       (check (CasManifest-tier mt) => 'tenured)
                       (check (utf8->string (cas-entry-bytes coh-store (car (CasManifest-outputs mt)))) => "payload-v2")))

                   ;; 29. CasStore Monotonic Clock HWM: backward wall-clock jump clears
                   ;;     `sh.blob-sigs` and forces full cryptographic SHA-256 verification.
                   (let* ((ck-store (open-cas-store (path-expand "cas-clock-skew" root)))
                          (big-bv   (make-u8vector 4096 65))
                          (dig      (cas-put-bytes! ck-store big-bv))
                          (dst1     (path-expand "ck-out1.bin" root))
                          (dst2     (path-expand "ck-out2.bin" root))
                          (bp       (cas-blob-path ck-store dig)))
                     (cas-materialize-file! ck-store dig dst1 verify?: #t)
                     (check (cas-store-observe-clock! ck-store (- (time->seconds (current-time)) 120.0)) => #f)
                     ;; Corrupt blob in-place keeping identical size (4096 bytes)
                     (ffi-cas-chmod bp #o644)
                     (let (bad-bv (make-u8vector 4096 66))
                       (call-with-output-file bp (lambda (p) (write-subu8vector bad-bv 0 4096 p))))
                     (ffi-cas-chmod bp #o444)
                     (let (caught?
                           (with-catch
                            (lambda (e) (CasDigestMismatchError? e))
                            (lambda ()
                              (cas-materialize-file! ck-store dig dst2 verify?: #t)
                              #f)))
                       (check caught? => #t)
                       (check (file-exists? bp) => #f)))

                   ;; 30. Same-Thread Re-Entrant `cas-call-with-build-lock` & Cross-Thread Exclusion:
                   (let* ((lk-dir (path-expand "reentrant-lock-dir" root))
                          (owner-f (path-expand ".make/lock.owner" lk-dir)))
                     (create-directory* lk-dir)
                     (let (res
                           (cas-call-with-build-lock lk-dir
                             (lambda ()
                               (let ((inner (cas-call-with-build-lock lk-dir
                                              (lambda ()
                                                (check (file-exists? owner-f) => #t)
                                                'nested-ok)
                                              0)))
                                 ;; Outer lock.owner MUST survive inner re-entrant exit!
                                 (check (file-exists? owner-f) => #t)
                                 ;; Distinct thread MUST still be excluded by flock!
                                 (let* ((other-failed?
                                         (thread-join!
                                          (thread-start!
                                           (make-thread
                                            (lambda ()
                                              (with-catch
                                               (lambda (_) #t)
                                               (lambda ()
                                                 (cas-call-with-build-lock lk-dir (lambda () #f) 0)
                                                 #f))))))))
                                   (check other-failed? => #t))
                                 inner))
                             0))
                       (check res => 'nested-ok)
                       (check (file-exists? owner-f) => #f)))

                   ;; 31. External Library Digestion (`-Wl,-force_load,...`, `-l:<exact>`) &
                   ;;     Embedded `(##meta-info ld-options ...)` Two-Level CAS Invalidation:
                   (let* ((el-dir   (path-expand "extlib-wl" root))
                          (ar1      (path-expand "libforce.a" el-dir))
                          (ar2      (path-expand "custom-exact.a" el-dir))
                          (el-store (open-cas-store (path-expand "cas-extlib-wl" root))))
                     (create-directory* el-dir)
                     (write-file-string ar1 "archive-v1")
                     (write-file-string ar2 "exact-v1")
                     (let ((d1 (cas-resolve-external-lib-digests
                                el-store [(string-append "-Wl,-force_load," ar1)
                                          (string-append "-Wl,-L," el-dir ",-l,:custom-exact.a")])))
                       (check (length d1) => 2)
                       (write-file-string ar1 "archive-v2")
                       (let ((d2 (cas-resolve-external-lib-digests
                                  el-store [(string-append "-Wl,-force_load," ar1)
                                            (string-append "-Wl,-L," el-dir ",-l,:custom-exact.a")])))
                         (check (length d2) => 2)
                         (check (not (equal? d1 d2)) => #t))))

                   ;; 32. Projection Reconcile `clean-noop?` Self-Heal on Corrupt Root or
                   ;;     Externally Deleted Module Artifact:
                   (let* ((rc-store (open-cas-store (path-expand "cas-reconcile-noop" root)))
                          (rc-src   (path-expand "rc-src" root))
                          (rc-lib   (path-expand "rc-lib" root))
                          (ssi-f    (path-expand "rcpkg/m.ssi" rc-lib))
                          (src-f    (path-expand "m.ss" rc-src)))
                     (for-each create-directory* [rc-src (path-directory ssi-f)])
                     (write-file-string src-f "(export x) (def x 1)\n")
                     (write-file-string ssi-f "prelude: :gerbil/core\n")
                     (cas-projection-record-module! rc-lib "rcpkg" 'rcpkg/m
                                                    (cas-sha256-hex-string "rc-m-k1")
                                                    srcdir: rc-src srcpath: src-f)
                     (cas-projection-reconcile-buildspec! rc-store rc-lib "rcpkg"
                                                          [(cons 'rcpkg/m src-f)]
                                                          srcdir: rc-src clean-noop?: #f)
                     (let (rp (cas-worktree-root-path rc-store rc-lib))
                       (check (file-exists? rp) => #t)
                       ;; Corrupt the worktree root file -> clean-noop?: #t MUST NOT skip and MUST repair it!
                       (write-file-string rp "((corrupt-unclosed")
                       (cas-projection-reconcile-buildspec! rc-store rc-lib "rcpkg"
                                                            [(cons 'rcpkg/m src-f)]
                                                            srcdir: rc-src clean-noop?: #t)
                       (let (repaired (call-with-input-file rp read))
                         (check (and (pair? repaired) (eq? (car repaired) 'gerbil-cas-root)) => #t))))

                   ;; 33. Unified CasStore <-> StatIndex Clock-Skew Coherence &
                   ;;     Future-HWM Shard Quarantine:
                   (let* ((u-store  (open-cas-store (path-expand "cas-unified-skew-1" root)))
                          (u-store2 (open-cas-store (path-expand "cas-unified-skew-2" root)))
                          (u-dir    (path-expand "skew-files" root))
                          (f1       (path-expand "f1.ss" u-dir))
                          (f2       (path-expand "f2.ss" u-dir)))
                     (create-directory* u-dir)
                     (write-file-string f1 "(def a 1)\n")
                     (write-file-string f2 "(def b 2)\n")
                     ;; 33a. Future-HWM on-disk stat shard in u-store2 quarantines shard,
                     ;;      computes true digest, AND propagates clock-skew into CasStore!
                     (let* ((np2    (path-normalize (path-expand f2)))
                            (sig2   (cas-file-stat-sig np2))
                            (dir2   (path-directory np2))
                            (sdir   (path-expand "stat-cache" (cas-store-root u-store2)))
                            (sf     (path-expand (string-append (substring (cas-sha256-hex-string dir2) 0 20) ".sexp") sdir))
                            (future (+ (time->seconds (current-time)) 3600.0))
                            (real-d (cas-sha256-hex-file np2)))
                       (create-directory* sdir)
                       (call-with-output-file sf
                         (lambda (p)
                           (write (list 'gerbil-cas-stat
                                        (list (vector "sha256:f2.ss" sig2 "0000000000000000000000000000000000000000000000000000000000000000"))
                                        future)
                                  p)
                           (newline p)))
                       (check (cas-store-clock-skewed? u-store2) => #f)
                       (check (cas-file-sha256-memo f2 u-store2) => real-d)
                       (check (cas-store-clock-skewed? u-store2) => #t))
                     ;; 33b. Backward clock jump in CasStore immediately invalidates
                     ;;      StatIndex `mod-deps` lookups without disk-shard thrash.
                     (cas-module-deps-store! u-store f1 "abi-test" 'skew/f1 '() '() [f1])
                     (check (vector? (cas-module-deps-lookup u-store f1 "abi-test")) => #t)
                     (check (cas-store-observe-clock! u-store (- (time->seconds (current-time)) 120.0)) => #f)
                     (check (cas-store-clock-skewed? u-store) => #t)
                     (check (cas-module-deps-lookup u-store f1 "abi-test") => #f))

                   ;; 34. Live-Stamp Invalidation in `cas-current-toolchain` &
                   ;;     Transient-Signal vs Deterministic-Rejection PCH Governance:
                   (let* ((tc-root  (path-expand "fake-tc" root))
                          (tc-bin   (path-expand "bin" tc-root))
                          (tc-inc   (path-expand "include" tc-root))
                          (tc-lib   (path-expand "lib/gerbil" tc-root))
                          (fake-gsc (path-expand "gsc" tc-bin))
                          (fake-gb  (path-expand "gambuild-C" tc-bin))
                          (fake-h   (path-expand "gambit.h" tc-inc))
                          (fake-ph  (path-expand "gambit-pch.h" tc-inc))
                          (fake-cc  (path-expand "fake-cc.sh" tc-bin))
                          (pch-cas  (path-expand "cas-pch-gov" root))
                          (saved-bp  (getenv "GERBIL_BUILD_PREFIX" #f))
                          (saved-gsc (getenv "GERBIL_GSC" #f))
                          (saved-cc  (getenv "CC" #f))
                          (saved-dir (getenv "GERBIL_CAS_DIR" #f)))
                     (for-each create-directory* [tc-bin tc-inc tc-lib pch-cas])
                     (write-file-string fake-gsc "#!/bin/sh\nexit 0\n")
                     (ffi-cas-chmod fake-gsc #o755)
                     (write-file-string fake-gb
                       (string-append "C_COMPILER=\"" fake-cc "\"\n"
                                      "FLAGS_OBJ=\"-fPIC\"\nFLAGS_DYN=\"-fPIC\"\n"
                                      "FLAGS_EXE=\"\"\nFLAGS_OPT=\"-O2\"\n"
                                      "DEFS_OBJ=\"\"\nDEFS_DYN=\"\"\nDEFS_EXE=\"\"\nLIBS=\"\"\n"
                                      "GAMBIT_PCH_MODE=\"include-pch\"\n"))
                     (ffi-cas-chmod fake-gb #o755)
                     (write-file-string fake-h "/* ___GAMBIT_PCH_BUILD v1 */\n")
                     (write-file-string fake-ph "#include \"gambit.h\"\n")
                     (write-file-string (path-expand "core.ssi" tc-lib) "prelude: :gerbil/core\n")
                     (write-file-string (path-expand "builtin.ssxi" tc-lib) "prelude: :gerbil/core\n")
                     ;; Start with a fake compiler that terminates via SIGTERM (transient abort)
                     (write-file-string fake-cc
                       "#!/bin/sh\nif [ \"$1\" = \"--version\" ]; then echo \"clang version 19.0.0\"; exit 0; fi\nkill -TERM $$\n")
                     (ffi-cas-chmod fake-cc #o755)
                     (unwind-protect
                       (begin
                         (setenv "GERBIL_BUILD_PREFIX" tc-root)
                         (setenv "GERBIL_GSC" fake-gsc)
                         (setenv "CC" fake-cc)
                         (setenv "GERBIL_CAS_DIR" pch-cas)
                         (cas-reset-toolchain-cache!)
                         (let* ((tc1  (cas-current-toolchain))
                                (abi1 (CasToolchain-abi-key tc1)))
                           ;; 34a. Transient signal abort MUST NOT write `pch.unsupported`!
                           (check (cas-ensure-two-stage-pch! tc1 pch-cas 'obj track: 'prod) => '())
                           (let* ((inc-tag (substring (cas-sha256-hex-string (CasToolchain-gambit-incdir tc1)) 0 12))
                                  (fail-f  (path-expand (string-append "pch/e1/obj-prod-" inc-tag "/pch.unsupported")
                                                        (cas-toolchain-scope-dir pch-cas abi1))))
                             (check (file-exists? fail-f) => #f)
                             ;; 34b. Deterministic compiler exit 1 MUST atomically write `pch.unsupported`!
                             (write-file-string fake-cc
                               "#!/bin/sh\nif [ \"$1\" = \"--version\" ]; then echo \"clang version 19.0.0\"; exit 0; fi\nexit 1\n")
                             (ffi-cas-chmod fake-cc #o755)
                             (check (cas-ensure-two-stage-pch! tc1 pch-cas 'obj track: 'prod) => '())
                             (check (file-exists? fail-f) => #t))
                           ;; 34c. In-place edit to `gambit.h` (without `cas-reset-toolchain-cache!`)
                           ;;      MUST immediately invalidate `+cached-toolchain+` and update `abi-key`!
                           (write-file-string fake-h "/* ___GAMBIT_PCH_BUILD v2 extended header */\n")
                           (let* ((tc2  (cas-current-toolchain))
                                  (abi2 (CasToolchain-abi-key tc2)))
                             (check (not (string=? abi1 abi2)) => #t))))
                       (if saved-bp  (setenv "GERBIL_BUILD_PREFIX" saved-bp)  (setenv "GERBIL_BUILD_PREFIX"))
                       (if saved-gsc (setenv "GERBIL_GSC" saved-gsc)          (setenv "GERBIL_GSC"))
                       (if saved-cc  (setenv "CC" saved-cc)                   (setenv "CC"))
                       (if saved-dir (setenv "GERBIL_CAS_DIR" saved-dir)      (setenv "GERBIL_CAS_DIR"))
                       (cas-reset-toolchain-cache!)))

                   ;; 35. Depfile Colon-in-Target / Escaped-Colon Parsing &
                   ;;     Executable Link Toolchain-Fault Reset:
                   (let* ((dep-dir  (path-expand "dep:colon-dir" root))
                          (hdr-file (path-expand "inc:hdr.h" dep-dir))
                          (dep-file (path-expand "s0.d" dep-dir))
                          (lnk-store (open-cas-store (path-expand "cas-link-fault-reset" root)))
                          (obj-file (path-expand "dummy.o" root))
                          (bin-file (path-expand "dummy.bin" root)))
                     (create-directory* dep-dir)
                     (write-file-string hdr-file "#define X 1\n")
                     (write-file-string dep-file
                       (string-append dep-dir "/s0.o: inc\\:hdr.h \\\n  "
                                      (path-normalize hdr-file) "\n"))
                     (let (parsed (cas-parse-cc-depfile dep-file "" base-dir: dep-dir))
                       (check (list? parsed) => #t)
                       (check parsed => (list (path-normalize hdr-file))))
                     ;; Verify `cas-link-executable-cached!` resets consecutive toolchain faults
                     (write-file-string obj-file "obj-bytes")
                     (let* ((tc (cas-current-toolchain))
                            (abi (CasToolchain-abi-key tc)))
                       (check (cas-record-toolchain-fault! lnk-store abi) => #f)
                       (check (cas-link-executable-cached!
                               lnk-store "cc" [obj-file] '() bin-file
                               (lambda () (write-file-string bin-file "linked-bin")))
                              => 'built)
                       ;; One fault after successful link must NOT trigger epoch 2 quarantine
                       (check (cas-record-toolchain-fault! lnk-store abi) => #f)
                       (check (cas-toolchain-epoch (cas-store-root lnk-store) abi) => 1)))

                   ;; 36. Same-Size Bit-Flip Dedup Self-Heal & Read-Only Hardlink Exec-Bit Guard:
                   (let* ((heal-store (open-cas-store (path-expand "cas-bitflip-heal" root)))
                          (payload    (string->utf8 "same-size-integrity-payload-0123456789"))
                          (dig        (cas-put-bytes! heal-store payload executable?: #f))
                          (bp         (cas-blob-path heal-store dig))
                          (mat-exec   (path-expand "mat-ro-exec.bin" root)))
                     ;; Corrupt 1 byte in-place (preserving exact length) without changing size
                     (ffi-cas-chmod bp #o644)
                     (write-file-string bp "Xame-size-integrity-payload-0123456789")
                     (ffi-cas-chmod bp #o444)
                     ;; Re-putting the valid bytes MUST detect same-size bit-flip, quarantine
                     ;; the corrupt blob, and atomically rewrite intact bytes!
                     (check (cas-put-bytes! heal-store payload executable?: #f) => dig)
                     (check (cas-get-bytes heal-store dig verify?: #t) => payload)
                     ;; Materializing non-exec blob as `writable?: #f executable?: #t` MUST
                     ;; set execute bit on dst without mutating shared blob permissions.
                     (cas-materialize-file! heal-store dig mat-exec executable?: #t writable?: #f)
                     (check (= (ffi-cas-is-executable mat-exec) 1) => #t)
                     (check (= (ffi-cas-is-executable bp) 0) => #t))

                   ;; 37. Non-CAS Local Error L2-Quarantine Isolation, `begin-syntax` Include Watch,
                   ;;     & Cross-Process OS-Lease Symmetry in Incremental Background GC:
                   (let* ((iso-dir   (path-expand "cas-r16-iso" root))
                          (iso-store (open-cas-store iso-dir))
                          (saved-dir (getenv "GERBIL_CAS_DIR" #f))
                          (tc        (cas-current-toolchain))
                          (abi       (CasToolchain-abi-key tc))
                          (syn-src   (path-expand "syn-mod.ss" root))
                          (syn-inc   (path-expand "syn-inc.ss" root))
                          (syn-lib   (path-expand "syn-lib" root)))
                     (create-directory* syn-lib)
                     (write-file-string syn-inc "(def syn-v 1)\n")
                     (write-file-string syn-src "(begin-syntax (include \"syn-inc.ss\"))\n(def x 1)\n")
                     (unwind-protect
                       (begin
                         (setenv "GERBIL_CAS_DIR" iso-dir)
                         ;; 37a. Repeated non-CAS local failures in Stage-0 lookup/reconcile MUST NOT
                         ;;      escalate L2 toolchain quarantine (epoch stays 1).
                         (let (ep0 (cas-toolchain-epoch iso-dir abi))
                           (for-each
                             (lambda (_)
                               (check (car (cas-make-stage0-try-hit!
                                            "p" 'p/bad (path-expand "no-such-src.ss" root)
                                            root syn-lib '() '() '() '()))
                                      => 'miss))
                             '(1 2 3 4))
                           (check (cas-toolchain-epoch iso-dir abi) => ep0))
                         ;; 37b. `begin-syntax` static include MUST be watched by module-deps cache.
                         (cas-make-module-deps-store! syn-src root syn-lib #f '() 'syn-mod '() '())
                         (check (vector? (cas-make-module-deps-lookup syn-src root syn-lib #f '())) => #t)
                         (write-file-string syn-inc "(def syn-v 2-modified-include)\n")
                         (check (cas-make-module-deps-lookup syn-src root syn-lib #f '()) => #f))
                       (if saved-dir (setenv "GERBIL_CAS_DIR" saved-dir) (setenv "GERBIL_CAS_DIR")))
                     ;; 37c. Incremental background GC defers on cross-process live OS lease,
                     ;;      while explicit full `cas-gc!` still reclaims unpinned blobs.
                     (let* ((b1 (cas-put-bytes! iso-store (make-u8vector 2048 65)))
                            (b2 (cas-put-bytes! iso-store (make-u8vector 2048 66)))
                            (ext-lease (path-expand (string-append (number->string (cas-getpid)) ".999999.lease")
                                                    (path-expand "leases" iso-dir))))
                       (unwind-protect
                         (begin
                           (call-with-output-file ext-lease
                             (lambda (p)
                               (write (list 'gerbil-cas-lease pid: (cas-getpid) id: 999999
                                            updated: (time->seconds (current-time))
                                            pins: (list b1))
                                      p)
                               (newline p)))
                           (let (inc-res (cas-gc-incremental! iso-store buckets: 2
                                                              nursery-max-bytes: 0 tenured-max-bytes: 0
                                                              min-age: 0))
                             (check (cadr (memq deferred?: inc-res)) => #t)
                             (check (cas-has-blob? iso-store b2) => #t))
                           (let (full-res (cas-gc! iso-store nursery-max-bytes: 0 tenured-max-bytes: 0
                                                   min-age: 0))
                             (check (cadr (memq deferred?: full-res)) => #f)
                             (check (cas-has-blob? iso-store b1) => #t)
                             (check (cas-has-blob? iso-store b2) => #f)))
                         (when (file-exists? ext-lease)
                           (with-catch void (lambda () (delete-file ext-lease)))))))

                   ;; 38. Phase-Shifted `.ssi` `(spec: (:mod) (1 fn 0 fn))` & `(%#module ...)`
                   ;;     Runtime Tracking + Nested `_gambit/*.h` Prebuilt PCH Stamp Invalidation:
                   (let* ((p16-store (open-cas-store (path-expand "cas-r16-spec" root)))
                          (p16-src   (path-expand "p16-src" root))
                          (p16-lib   (path-expand "p16-lib" root))
                          (pkg-dir   (path-expand "r16" p16-lib)))
                     (for-each create-directory* [p16-src pkg-dir])
                     ;; Helper module with runtime ~0.o1
                     (write-file-string (path-expand "helper.ssi" pkg-dir)
                       "prelude: :gerbil/core\npackage: r16\n(%#begin (%#export #t) (%#define-runtime get-val r16/helper#get-val))\n")
                     (write-file-string (path-expand "helper~0.o1" pkg-dir) "rt-v1")
                     ;; Sub-helper imported inside `(%#module Sub (%#begin (%#import (phi: 1 :r16/subh))))`
                     (write-file-string (path-expand "subh.ssi" pkg-dir)
                       "prelude: :gerbil/core\npackage: r16\n(%#begin (%#export #t) (%#define-runtime sub-v r16/subh#sub-v))\n")
                     (write-file-string (path-expand "subh~0.o1" pkg-dir) "sub-rt-v1")
                     ;; Macro module whose `.ssi` uses `(spec: (:r16/helper) (1 get-val 0 get-val))` and `%#module`
                     (write-file-string (path-expand "mac.ssi" pkg-dir)
                       (string-append "prelude: :gerbil/core\npackage: r16\n"
                                      "(%#begin (%#import (spec: (:r16/helper) (1 get-val 0 get-val)))\n"
                                      "  (%#module Sub (%#begin (%#import (phi: 1 :r16/subh))))\n"
                                      "  (%#export #t))\n"))
                     (write-file-string (path-expand "mac~1.scm" pkg-dir) "(define m 1)\n")
                     (let ((user-ss (path-expand "user.ss" p16-src)))
                       (write-file-string user-ss "(import :r16/mac)\n(export x)\n(def x 1)\n")
                       (let-values (((_h1 k1 _j1)
                                     (cas-stage0-lookup! p16-store "r16" 'r16/user user-ss p16-src p16-lib
                                                         '() '(r16/mac) '() '())))
                         (check (string? k1) => #t)
                         ;; Mutate ONLY `helper~0.o1` (interface `.ssi` untouched) -> Stage-0 key MUST change!
                         (write-file-string (path-expand "helper~0.o1" pkg-dir) "rt-v2-changed")
                         (let-values (((_h2 k2 _j2)
                                       (cas-stage0-lookup! p16-store "r16" 'r16/user user-ss p16-src p16-lib
                                                           '() '(r16/mac) '() '())))
                           (check (string? k2) => #t)
                           (check (not (string=? k1 k2)) => #t)
                           ;; Mutate ONLY `subh~0.o1` (imported inside `%#module`) -> Stage-0 key MUST change!
                           (write-file-string (path-expand "subh~0.o1" pkg-dir) "sub-rt-v2-changed")
                           (let-values (((_h3 k3 _j3)
                                         (cas-stage0-lookup! p16-store "r16" 'r16/user user-ss p16-src p16-lib
                                                             '() '(r16/mac) '() '())))
                             (check (string? k3) => #t)
                             (check (not (string=? k2 k3)) => #t))))))
                     ;; Nested `_gambit/sub.h` edit MUST invalidate `cas-toolchain-prebuilt-pch-valid?`
                     ;; even when called repeatedly on the SAME `CasToolchain` instance.
                     (let* ((pch-inc (path-expand "pch-nested-inc" root))
                            (pch-sub (path-expand "_gambit" pch-inc))
                            (top-h   (path-expand "gambit.h" pch-inc))
                            (sub-h   (path-expand "sub.h" pch-sub))
                            (pch-f   (path-expand "gambit.h.pch" pch-inc))
                            (base-tc (cas-current-toolchain))
                            (fake-tc (CasToolchain
                                      "r16-fake-pch-abi"
                                      (CasToolchain-gsc-path base-tc)
                                      (CasToolchain-gambuild-path base-tc)
                                      pch-inc
                                      (CasToolchain-gambit-libdir base-tc)
                                      (CasToolchain-cc base-tc)
                                      'clang 19 "clang 19" #t
                                      #f #f '() '() '() '() '() '() '() '()
                                      #f #t 'include-pch #f #f #f #f #f #f #f)))
                       (create-directory* pch-sub)
                       (write-file-string top-h "/* top */\n")
                       (write-file-string sub-h "/* sub v1 */\n")
                       (write-file-string pch-f "pch-binary")
                       (let ((old-t (seconds->time (- (time->seconds (current-time)) 20.0)))
                             (mid-t (seconds->time (- (time->seconds (current-time)) 10.0)))
                             (new-t (seconds->time (+ (time->seconds (current-time)) 2.0))))
                         (file-last-access-and-modification-times-set! top-h old-t old-t)
                         (file-last-access-and-modification-times-set! sub-h old-t old-t)
                         (file-last-access-and-modification-times-set! pch-f mid-t mid-t)
                         (check (cas-toolchain-prebuilt-pch-valid? fake-tc "") => #t)
                         ;; Edit ONLY nested `_gambit/sub.h` newer than `gambit.h.pch` -> MUST return #f!
                         (write-file-string sub-h "/* sub v2 newer */\n")
                         (file-last-access-and-modification-times-set! sub-h new-t new-t)
                         (check (cas-toolchain-prebuilt-pch-valid? fake-tc "") => #f))))

                   ;; 39. Embedded `(##meta-info ...)` FFI Detection, CLI `-pkg-config` Fail-Closed,
                   ;;     `-cc-options "-include hdr.h"` Header Tracking, & Linker `-Bstatic`/`-framework`:
                   (let* ((meta-store (open-cas-store (path-expand "cas-meta-linker" root)))
                          (meta-dir   (path-expand "meta-linker-work" root))
                          (meta-scm   (path-expand "meta_only.scm" meta-dir))
                          (inc-scm    (path-expand "inc_mod.scm" meta-dir))
                          (inc-hdr    (path-expand "forced.h" meta-dir))
                          (lib-dir    (path-expand "extlibs" meta-dir))
                          (fw-dir     (path-expand "frameworks" meta-dir))
                          (fw-bin     (path-expand "MyAct.framework/MyAct" fw-dir)))
                     (for-each create-directory* [meta-dir lib-dir (path-expand "MyAct.framework" fw-dir)])
                     ;; 39a. Pure `.scm` with `(##meta-info ...)` MUST be marked `ffi? = #t`
                     (write-file-string meta-scm
                       "(##meta-info ld-options \"-L/tmp -lfoo\")\n(define (m x) (+ x 1))\n")
                     (let-values (((dig ffi? _nh) (cas-scm-file-info meta-scm meta-store)))
                       (check (string? dig) => #t)
                       (check ffi? => #t))
                     ;; 39b. CLI `-pkg-config` in `cas-compile-dynamic-o1-cached!` MUST fail closed
                     ;;      (returns `'pkg-config-built`, never publishes into shared CAS).
                     (let ((pc-scm (path-expand "pc_mod.scm" meta-dir))
                           (pc-o1  (path-expand "pc_mod.o1" meta-dir))
                           (calls  0))
                       (write-file-string pc-scm "(define (p x) (+ x 1))\n")
                       (let ((fake-run (lambda (_prog args)
                                         (set! calls (fx1+ calls))
                                         (let lp ((xs args))
                                           (when (and (pair? xs) (pair? (cdr xs)))
                                             (if (string=? (car xs) "-o")
                                               (write-file-string (cadr xs) (string-append "pc-build-" (number->string calls)))
                                               (lp (cdr xs))))))))
                         (check (cas-compile-dynamic-o1-cached!
                                 meta-store pc-scm pc-o1 "pc_mod" "pc_mod.o1" '() '("-pkg-config" "fake-pkg")
                                 fallback-run: fake-run)
                                => 'pkg-config-built)
                         (check (cas-compile-dynamic-o1-cached!
                                 meta-store pc-scm pc-o1 "pc_mod" "pc_mod.o1" '() '("-pkg-config" "fake-pkg")
                                 fallback-run: fake-run)
                                => 'pkg-config-built)
                         (check calls => 2)
                         (check (read-file-string pc-o1) => "pc-build-2")))
                     ;; 39c. `-cc-options "-include <hdr>"` MUST invalidate dynamic `.o1` when `<hdr>` changes
                     (write-file-string inc-hdr "#define FORCED_INCLUDE_TAG 111\n")
                     (write-file-string inc-scm
                       "(declare (standard-bindings) (extended-bindings))\n(define forced-include-val 1)\n")
                     (let ((o1-a (path-expand "inc_mod_a.o1" meta-dir))
                           (o1-b (path-expand "inc_mod_b.o1" meta-dir))
                           (o1-c (path-expand "inc_mod_c.o1" meta-dir))
                           (cc-o ["-cc-options" (string-append "-include " inc-hdr)]))
                       (let ((r1 (cas-compile-dynamic-o1-cached!
                                  meta-store inc-scm o1-a "inc_mod" "inc_mod.o1" '() cc-o))
                             (r2 (cas-compile-dynamic-o1-cached!
                                  meta-store inc-scm o1-b "inc_mod" "inc_mod.o1" '() cc-o)))
                         (check (not (eq? r1 'whole-hit)) => #t)
                         (check r2 => 'whole-hit))
                       ;; Mutate forced-included header -> MUST miss cache and rebuild!
                       (write-file-string inc-hdr "#define FORCED_INCLUDE_TAG 222\n")
                       (let ((r3 (cas-compile-dynamic-o1-cached!
                                  meta-store inc-scm o1-c "inc_mod" "inc_mod.o1" '() cc-o)))
                         (check (not (eq? r3 'whole-hit)) => #t)))
                     ;; 39d. Linker `-Wl,-Bstatic -lfoo -Wl,-Bdynamic` selects `.a` over `.dylib`/`.so`,
                     ;;      and `-F <dir> -framework <Name>` digests local framework binaries.
                     (let ((foo-dylib (path-expand "libfoo.dylib" lib-dir))
                           (foo-a     (path-expand "libfoo.a" lib-dir))
                           (bar-dylib (path-expand "libbar.dylib" lib-dir)))
                       (write-file-string foo-dylib "dylib-foo-v1")
                       (write-file-string foo-a     "archive-foo-v1")
                       (write-file-string bar-dylib "dylib-bar-v1")
                       (write-file-string fw-bin    "framework-bin-v1")
                       (let* ((args ["-L" lib-dir "-Wl,-Bstatic" "-lfoo" "-Wl,-Bdynamic" "-lbar"
                                     "-F" fw-dir "-framework" "MyAct"])
                              (d1   (cas-resolve-external-lib-digests meta-store args))
                              (paths (map car d1)))
                         (check (and (member (path-normalize foo-a) paths) #t) => #t)
                         (check (not (member (path-normalize foo-dylib) paths)) => #t)
                         (check (and (member (path-normalize bar-dylib) paths) #t) => #t)
                         (check (and (member (path-normalize fw-bin) paths) #t) => #t)
                         ;; Mutating static archive or framework binary MUST change digest list!
                         (write-file-string foo-a "archive-foo-v2")
                         (let (d2 (cas-resolve-external-lib-digests meta-store args))
                           (check (not (equal? d1 d2)) => #t)
                           (write-file-string fw-bin "framework-bin-v2")
                           (let (d3 (cas-resolve-external-lib-digests meta-store args))
                             (check (not (equal? d2 d3)) => #t))))))

                   ;; 40. Shared-Static `(c, o, bmir)` Publication Serialization under `o.lock`:
                   (let* ((st-store (open-cas-store (path-expand "cas-static-lock" root)))
                          (st-dir   (path-expand "static-lock-work" root))
                          (st-scm   (path-expand "st_lock.scm" st-dir))
                          (st-c     (path-expand "st_lock.c" st-dir))
                          (st-o     (path-expand "st_lock.o" st-dir))
                          (st-lock  (string-append st-o ".lock"))
                          (st-bmir  (string-append st-o ".mir.bmir")))
                     (create-directory* st-dir)
                     (write-file-string st-scm "(declare (standard-bindings))\n(define (st-f x) (+ x 7))\n")
                     (write-file-string st-bmir "stale-sidecar")
                     ;; Miss builds & publishes under lock-path, cleaning stale sidecar
                     (check (cas-compile-static-module-cached!
                             st-store st-scm st-c st-o "st_lock" '() '()
                             lock-path: st-lock)
                            => #t)
                     (check (file-exists? st-c) => #t)
                     (check (file-exists? st-o) => #t)
                     (check (file-exists? st-lock) => #t)
                     (check (file-exists? st-bmir) => #f)
                     ;; Hit serializes placement against an active peer holding `st-lock`:
                     ;; verify placement waits for lock release before overwriting `st-o`.
                     (let* ((done-box (box #f))
                            (t #f))
                       (cas-with-file-lock st-lock
                         (lambda ()
                           (set! t
                             (thread-start!
                              (make-thread
                               (lambda ()
                                 (let (ok (cas-compile-static-module-cached!
                                           st-store st-scm st-c st-o "st_lock" '() '()
                                           lock-path: st-lock))
                                   (set-box! done-box ok))))))
                           (thread-sleep! 0.05)
                           ;; Still blocked while we hold `st-lock`!
                           (check (unbox done-box) => #f)))
                       (thread-join! t)
                       (check (unbox done-box) => #t)))

                   ;; 41. Structural PCH Flag Gate, Module-Deps Search-Path Shadowing,
                   ;;     and Arbitrary Syntax-Phase Tower (`~3.scm`) Stage-0 Invalidation:
                   (begin
                     ;; 41a. Structural PCH classifier fails closed on ABI/codegen/target/reserved flags
                     (for-each
                       (lambda (flag)
                         (check (cas-is-pch-override-flag? flag) => #t))
                       '("-fexceptions" "-fno-exceptions" "-fwrapv" "-funsigned-char"
                         "-fsigned-char" "-fshort-enums" "-fgnu89-inline"
                         "-pthread" "-undef" "-nostdinc" "-isysroot" "-imacros"
                         "-mcpu=apple-m1" "-march=armv8-a" "-mmacosx-version-min=13.0"
                         "-Wp,-DFOO" "-D_REENTRANT" "-U_THREAD_SAFE" "-g3" "-ggdb"))
                     (for-each
                       (lambda (flag)
                         (check (cas-is-pch-override-flag? flag) => #f))
                       '("-g" "-w" "-pipe" "-Wall" "-Wno-unused" "-I/opt/inc" "/opt/inc"
                         "-isystem" "-F/opt/fw" "-L/opt/lib" "-lfoo" "-Wl,-rpath,/opt/lib"
                         "-ffile-prefix-map=/a=/b" "-DMY_APP_FLAG=1" "-UMY_APP_FLAG"))

                     ;; 41b. `ModuleDependencies` cache invalidates when a higher-precedence
                     ;;      search-path directory introduces a shadowing `.ssi` (or local `.ss`).
                     (let* ((sh-cas  (path-expand "cas-shadow-deps" root))
                            (sh-src  (path-expand "shadow-src" root))
                            (sh-lib  (path-expand "shadow-lib" root))
                            (hi-lib  (path-expand "shadow-hi" root))
                            (lo-lib  (path-expand "shadow-lo" root))
                            (a-ss    (path-expand "a.ss" sh-src))
                            (lo-ssi  (path-expand "ext/dep.ssi" lo-lib))
                            (hi-ssi  (path-expand "ext/dep.ssi" hi-lib))
                            (saved-d (getenv "GERBIL_CAS_DIR" #f)))
                       (for-each create-directory*
                                 [sh-src sh-lib (path-expand "ext" hi-lib) (path-expand "ext" lo-lib)])
                       (write-file-string a-ss "(import :ext/dep)\n(export x)\n(def x 1)\n")
                       (write-file-string lo-ssi "prelude: :gerbil/base\n(%#begin)\n")
                       (let (old-t (seconds->time (- (time->seconds (current-time)) 5.0)))
                         (file-last-access-and-modification-times-set! a-ss old-t old-t)
                         (file-last-access-and-modification-times-set! lo-ssi old-t old-t))
                       (unwind-protect
                         (begin
                           (setenv "GERBIL_CAS_DIR" sh-cas)
                           (cas-make-module-deps-store!
                            a-ss sh-src sh-lib "shpkg" [hi-lib lo-lib]
                            'shpkg/a '(ext/dep) '() #f #f)
                           (check (vector? (cas-make-module-deps-lookup
                                            a-ss sh-src sh-lib "shpkg" [hi-lib lo-lib]))
                                  => #t)
                           ;; Introduce higher-precedence shadowing `.ssi` in `hi-lib` -> MUST invalidate!
                           (write-file-string hi-ssi "prelude: :gerbil/base\n(%#begin (%#import :ext/extra))\n")
                           (check (cas-make-module-deps-lookup
                                   a-ss sh-src sh-lib "shpkg" [hi-lib lo-lib])
                                  => #f))
                         (if saved-d
                           (setenv "GERBIL_CAS_DIR" saved-d)
                           (setenv "GERBIL_CAS_DIR"))))

                     ;; 41c. Arbitrary positive syntax-phase tower (`~3.scm`) invalidates Stage-0 CAS!
                     (let* ((p3-store (open-cas-store (path-expand "cas-phase3" root)))
                            (p3-src   (path-expand "p3-src" root))
                            (p3-lib   (path-expand "p3-lib" root))
                            (dep-dir  (path-expand "p3" p3-lib))
                            (dep-ssi  (path-expand "dep.ssi" dep-dir))
                            (dep-p3   (path-expand "dep~3.scm" dep-dir))
                            (use-ss   (path-expand "use.ss" p3-src))
                            (use-ssi  (path-expand "p3/use.ssi" p3-lib))
                            (use-scm  (path-expand "p3/use~0.scm" p3-lib)))
                       (for-each create-directory* [p3-src dep-dir])
                       (write-file-string dep-ssi "prelude: :gerbil/base\n(%#begin)\n")
                       (write-file-string dep-p3 "(define (meta-level-3) 1)\n")
                       (write-file-string use-ss "(import :p3/dep)\n(export y)\n(def y 1)\n")
                       (write-file-string use-ssi "prelude: :gerbil/base\n(%#begin)\n")
                       (write-file-string use-scm "(define y 1)\n")
                       (let-values (((h0 pre0 _j0)
                                     (cas-stage0-lookup! p3-store "p3" 'p3/use use-ss p3-src p3-lib
                                                         '() '(p3/dep) '() '(#t #f ()))))
                         (check h0 => #f)
                         (check (string? pre0) => #t)
                         (check (string? (cas-stage0-commit! p3-store "p3" 'p3/use use-ss p3-src p3-lib
                                                             '() '(p3/dep) '() '(#t #f ())
                                                             [use-ssi use-scm] '()
                                                             expected-pre-key: pre0))
                                => #t)
                         ;; Same `dep~3.scm` -> Stage-0 hit
                         (let-values (((h1 _o1 _j1)
                                       (cas-stage0-lookup! p3-store "p3" 'p3/use use-ss p3-src p3-lib
                                                           '() '(p3/dep) '() '(#t #f ()))))
                           (check h1 => pre0))
                         ;; Mutate `dep~3.scm` (phase 3 > 2!) -> MUST miss Stage-0 cache!
                         (write-file-string dep-p3 "(define (meta-level-3) 2)\n")
                         (let-values (((h2 pre2 _j2)
                                       (cas-stage0-lookup! p3-store "p3" 'p3/use use-ss p3-src p3-lib
                                                           '() '(p3/dep) '() '(#t #f ()))))
                           (check h2 => #f)
                           (check (string? pre2) => #t)
                           (check (not (string=? pre0 pre2)) => #t)))))

                   ;; 42. Stage-0 Exact Projection Pruning (`.ssxi`/`.ssxi.ss`), Static/Dynamic
                   ;;     `meta-cc` Header Tracking, Linker `-Xlinker`/`@rsp`/Script Digestion,
                   ;;     Structural Dead-PID Tmp Reaper, & Two-Level FFI Leaf GC Pinning:
                   (begin
                     ;; 42a. Stage-0 projection prunes retired `.ssxi`/`.ssxi.ss`, omits phantom
                     ;;      paths, and `cas-stage0-commit!` refuses stale `.ssxi.ss` absorption.
                     (let* ((ep-store (open-cas-store (path-expand "cas-exact-proj" root)))
                            (ep-src   (path-expand "ep-src" root))
                            (ep-lib   (path-expand "ep-lib" root))
                            (ep-mod   (path-expand "ep" ep-lib))
                            (ep-ss    (path-expand "m.ss" ep-src))
                            (ep-ssi   (path-expand "m.ssi" ep-mod))
                            (ep-ssxi  (path-expand "m.ssxi" ep-mod))
                            (ep-ssxiss (path-expand "m.ssxi.ss" ep-mod))
                            (ep-scm0  (path-expand "m~0.scm" ep-mod)))
                       (for-each create-directory* [ep-src ep-mod])
                       (write-file-string ep-ss "(export v)\n(def v 1)\n")
                       (write-file-string ep-ssi "prelude: :gerbil/base\n(%#begin)\n")
                       (write-file-string ep-ssxi ";;; stale opt ssxi\n")
                       (write-file-string ep-ssxiss ";;; stale opt ssxi.ss\n")
                       (write-file-string ep-scm0 "(define v 1)\n")
                       ;; Commit without `.ssxi`/`.ssxi.ss` in emitted-outputs -> must NOT absorb stale `.ssxi.ss`!
                       (let-values (((h0 pre0 _j0)
                                     (cas-stage0-lookup! ep-store "ep" 'ep/m ep-ss ep-src ep-lib
                                                         '() '() '() '(#f #f ()))))
                         (check h0 => #f)
                         (let (ck (cas-stage0-commit! ep-store "ep" 'ep/m ep-ss ep-src ep-lib
                                                      '() '() '() '(#f #f ())
                                                      [ep-ssi ep-scm0] '()
                                                      expected-pre-key: pre0))
                           (check (string? ck) => #t)
                           (let (man (cas-lookup-manifest ep-store ck))
                             (check (CasManifest? man) => #t)
                             (let (rels (map (lambda (e) (vector-ref e 0)) (CasManifest-outputs man)))
                               (check (member "ep/m.ssxi.ss" rels) => #f)))
                           ;; Expected relpaths must contain ONLY emitted outputs (zero phantom files)
                           ;; and recording MUST unlink stale `.ssxi` & `.ssxi.ss` immediately!
                           (let (expected (expected-module-relpaths-from-stage0 'ep/m ep-lib [ep-ssi ep-scm0] '()))
                             (check (filter (lambda (r) (not (file-exists? (path-expand r ep-lib)))) expected)
                                    => '())
                             (cas-projection-record-module! ep-lib "ep" 'ep/m ck
                                                            srcdir: ep-src srcpath: ep-ss
                                                            expected-rels: expected)
                             (check (file-exists? ep-ssxi) => #f)
                             (check (file-exists? ep-ssxiss) => #f)
                             (check (file-exists? ep-ssi) => #t)
                             (check (file-exists? ep-scm0) => #t)))))

                     ;; 42b. Static native CAS tracks headers introduced via `___LINKER_INFO` `meta-cc`
                     ;;      (e.g. `(##meta-info cc-options "-include ...")` inside an included `.scm`).
                     (let* ((mc-store (open-cas-store (path-expand "cas-meta-cc-static" root)))
                            (mc-dir   (path-expand "mc-static" root))
                            (mc-hdr   (path-expand "cfg.h" mc-dir))
                            (mc-meta  (path-expand "meta.scm" mc-dir))
                            (mc-scm   (path-expand "main.scm" mc-dir))
                            (mc-c     (path-expand "main.c" mc-dir))
                            (mc-o     (path-expand "main.o" mc-dir)))
                       (create-directory* mc-dir)
                       (write-file-string mc-hdr "#define MC_VAL 101\n")
                       (write-file-string mc-meta
                         (string-append "(##meta-info cc-options \"-include " mc-hdr "\")\n"))
                       (write-file-string mc-scm
                         "(include \"meta.scm\")\n(define (mc-fn x) (+ x 1))\n")
                       (check (cas-compile-static-module-cached!
                               mc-store mc-scm mc-c mc-o "mc_static_mod" '() '())
                              => #t)
                       ;; Same header -> 2-level static hit!
                       (let ((hits0 (cadr (memq whole-hits: (cas-shard-stats)))))
                         (check (cas-compile-static-module-cached!
                                 mc-store mc-scm mc-c mc-o "mc_static_mod" '() '())
                                => #t)
                         (check (> (cadr (memq whole-hits: (cas-shard-stats))) hits0) => #t))
                       ;; Mutate header included via `meta-cc` -> MUST miss & recompile!
                       (write-file-string mc-hdr "#define MC_VAL 202\n")
                       (let ((hits1 (cadr (memq whole-hits: (cas-shard-stats)))))
                         (check (cas-compile-static-module-cached!
                                 mc-store mc-scm mc-c mc-o "mc_static_mod" '() '())
                                => #t)
                         (check (= (cadr (memq whole-hits: (cas-shard-stats))) hits1) => #t)))

                     ;; 42c. Linker `-Xlinker`, `@responsefile` (with cycle guard), `--version-script=`,
                     ;;      `-exported_symbols_list`, `-filelist`, `--library-path=`, `--library=`:
                     (let* ((lk-store (open-cas-store (path-expand "cas-xlinker-rsp" root)))
                            (lk-dir   (path-expand "lk-libs" root))
                            (lk-a     (path-expand "libalpha.a" lk-dir))
                            (lk-obj   (path-expand "extra.o" lk-dir))
                            (lk-rsp   (path-expand "args.rsp" root))
                            (lk-cyc   (path-expand "cycle.rsp" root))
                            (lk-vmap  (path-expand "ver.map" root))
                            (lk-exp   (path-expand "exports.list" root))
                            (lk-fl    (path-expand "objs.filelist" root)))
                       (create-directory* lk-dir)
                       (write-file-string lk-a "ALPHA_ARCHIVE_V1")
                       (write-file-string lk-obj "EXTRA_OBJ_V1")
                       (write-file-string lk-rsp (string-append "--library-path=" lk-dir " --library=alpha\n"))
                       (write-file-string lk-cyc (string-append "@" lk-cyc " -L" lk-dir " -lalpha\n"))
                       (write-file-string lk-vmap "{ global: main; local: *; };\n")
                       (write-file-string lk-exp "_main\n")
                       (write-file-string lk-fl (string-append lk-obj "\n"))
                       (let ((d-xl (cas-resolve-external-lib-digests
                                    lk-store ["-Xlinker" "-L" "-Xlinker" lk-dir "-Xlinker" "-l" "-Xlinker" "alpha"]))
                             (d-rsp1 (cas-resolve-external-lib-digests lk-store [(string-append "@" lk-rsp)]))
                             (d-cyc  (cas-resolve-external-lib-digests lk-store [(string-append "@" lk-cyc)]))
                             (d-aux  (cas-resolve-external-lib-digests
                                      lk-store [(string-append "-Wl,--version-script=" lk-vmap)
                                                "-Wl,-exported_symbols_list" lk-exp
                                                "-filelist" lk-fl])))
                         (check (length d-xl) => 1)
                         (check (length d-rsp1) => 2)
                         (check (length d-cyc) => 2)
                         (check (length d-aux) => 4)
                         ;; Mutate library referenced through `@rsp` -> digest changes!
                         (write-file-string lk-a "ALPHA_ARCHIVE_V2")
                         (let ((d-rsp2 (cas-resolve-external-lib-digests lk-store [(string-append "@" lk-rsp)])))
                           (check (not (equal? d-rsp1 d-rsp2)) => #t))))

                     ;; 42d. Structural dead-PID tmp reaper (`.dynpc.<dead-pid>`) &
                     ;;      two-level FFI `leaf:` transitive GC pinning under live OS lease:
                     (let* ((gc2-dir   (path-expand "cas-ffi-leaf-gc" root))
                            (gc2-store (open-cas-store gc2-dir))
                            (dead-dynpc (path-expand ".dynpc.999999.mod.42" (path-expand "tmp" gc2-dir)))
                            (live-dynpc (path-expand (string-append ".dynpc." (number->string (cas-getpid)) ".mod.42")
                                                     (path-expand "tmp" gc2-dir)))
                            (non-pid    (path-expand "keep-regular-file" (path-expand "tmp" gc2-dir))))
                       (create-directory* dead-dynpc)
                       (create-directory* live-dynpc)
                       (write-file-string non-pid "keep")
                       (check (>= (cas-prune-dead-tmp! gc2-store) 1) => #t)
                       (check (file-exists? dead-dynpc) => #f)
                       (check (file-exists? live-dynpc) => #t)
                       (check (file-exists? non-pid) => #t)
                       (delete-file-or-directory live-dynpc #t)
                       ;; Two-level FFI index manifest with `leaf: fk` pinned by live OS lease
                       ;; MUST transitively protect `fk` and its >2 KiB external blob from `cas-gc!`.
                       (let* ((base-k   (cas-sha256-hex-string "ffi-gc-pin-base"))
                              (leaf-k   (cas-sha256-hex-string "ffi-gc-pin-leaf"))
                              (big-o1   (make-u8vector 4096 77))
                              (deps-bv  (string->utf8 "(gerbil-ffi-deps (\"/tmp/a.h\"))\n"))
                              (os-lease (path-expand (string-append (number->string (cas-getpid)) ".888888.lease")
                                                     (path-expand "leases" gc2-dir))))
                         (cas-publish-manifest! gc2-store leaf-k [(cons "mod.o1" big-o1)]
                                                meta: [kind: 'dyn-ffi-o1])
                         (cas-publish-manifest! gc2-store base-k [(cons "deps.sexp" deps-bv)]
                                                meta: [kind: 'ffi-deps leaf: leaf-k])
                         (unwind-protect
                           (begin
                             (call-with-output-file os-lease
                               (lambda (p)
                                 (write (list 'gerbil-cas-lease pid: (cas-getpid) id: 888888
                                              updated: (time->seconds (current-time))
                                              pins: (list base-k))
                                        p)
                                 (newline p)))
                             (cas-gc! gc2-store nursery-max-bytes: 0 tenured-max-bytes: 0 min-age: 0)
                             (check (CasManifest? (cas-lookup-manifest gc2-store base-k)) => #t)
                             (let (lm (cas-lookup-manifest gc2-store leaf-k))
                               (check (CasManifest? lm) => #t)
                               (check (cas-entry-bytes gc2-store (car (CasManifest-outputs lm)) verify?: #t)
                                      => big-o1)))
                           (when (file-exists? os-lease)
                             (with-catch void (lambda () (delete-file os-lease))))))

                     ;; 43. CC-matching gambuild-C preserves fast path & GAMBIT_NATIVE_OBJ=1 routes
                     ;;     both dynamic .o1 (prod + fast tracks) and static .o directly through gsc:
                     (let* ((no-store (open-cas-store (path-expand "cas-native-obj" root)))
                            (no-dir   (path-expand "native-obj-work" root))
                            (no-scm   (path-expand "nat_mod.scm" no-dir))
                            (no-o1    (path-expand "nat_mod.o1" no-dir))
                            (no-c     (path-expand "nat_static.c" no-dir))
                            (no-o     (path-expand "nat_static.o" no-dir))
                            (fake-cc  (path-expand "fake-other-cc" no-dir))
                            (gxi-bin  (path-expand "~~bin/gxi"))
                            (saved-no (getenv "GAMBIT_NATIVE_OBJ" #f))
                            (saved-cc (getenv "CC" #f))
                            (saved-gg (getenv "GERBIL_GCC" #f)))
                       (create-directory* no-dir)
                       (write-file-string no-scm "(define (nat-add x) (+ x 41))\n")
                       (write-file-string fake-cc "#!/bin/sh\necho 'fakecc 1.0'\n")
                       (run-process ["chmod" "+x" fake-cc] coprocess: void)
                       (unwind-protect
                         (begin
                           ;; Same CC as gambuild-C -> gambuild-cc-matches? stays #t!
                           (setenv "CC")
                           (setenv "GERBIL_GCC")
                           (let (base-cc (CasToolchain-cc (cas-detect-toolchain)))
                             (setenv "CC" base-cc)
                             (setenv "GERBIL_GCC" base-cc)
                             (setenv "GAMBIT_NATIVE_OBJ" "1")
                             (cas-reset-toolchain-cache!)
                             (let (tc-match (cas-current-toolchain))
                               (check (CasToolchain-gambuild-cc-matches? tc-match) => #t)
                               (check (cas-toolchain-native-obj-enabled? tc-match) => #t))
                             ;; Dynamic .o1 routes through gsc native path on BOTH 'prod and 'fast tracks
                             (check (cas-compile-dynamic-o1-cached!
                                     no-store no-scm no-o1 "nat_mod" "nat_mod.o1" '() '() track: 'fast)
                                    => 'gsc-native-built)
                             (check (cas-compile-dynamic-o1-cached!
                                     no-store no-scm no-o1 "nat_mod" "nat_mod.o1" '() '() track: 'prod)
                                    => 'whole-hit)
                             (check (run-process [gxi-bin "-e" (object->string `(load ,no-o1))
                                                  "-e" "(write (nat-add 1))"])
                                    => "42")
                             ;; Static module emits linker-info .c stub + native .o in one shot and caches!
                             (let (hits0 (cadr (memq whole-hits: (cas-shard-stats))))
                               (check (cas-compile-static-module-cached!
                                       no-store no-scm no-c no-o "nat_static" '() '())
                                      => #t)
                               (check (file-exists? no-c) => #t)
                               (check (file-exists? no-o) => #t)
                               (check (cas-compile-static-module-cached!
                                       no-store no-scm no-c no-o "nat_static" '() '())
                                      => #t)
                               (check (> (cadr (memq whole-hits: (cas-shard-stats))) hits0) => #t))
                             ;; Distinct CC override -> fails closed (gambuild-cc-matches? = #f)!
                             (setenv "CC" fake-cc)
                             (setenv "GERBIL_GCC" fake-cc)
                             (cas-reset-toolchain-cache!)
                             (let (tc-diff (cas-current-toolchain))
                               (check (CasToolchain-gambuild-cc-matches? tc-diff) => #f)
                               (check (cas-toolchain-native-obj-enabled? tc-diff) => #f))))
                         (if saved-no (setenv "GAMBIT_NATIVE_OBJ" saved-no) (setenv "GAMBIT_NATIVE_OBJ"))
                         (if saved-cc (setenv "CC" saved-cc) (setenv "CC"))
                         (if saved-gg (setenv "GERBIL_GCC" saved-gg) (setenv "GERBIL_GCC"))
                         (cas-reset-toolchain-cache!)))

                     ;; 44. Stage-0 `for-syntax-rt` Non-Interference:
                     ;;     Async arrival or backend change of pure-Scheme `~0.o1` MUST NOT perturb
                     ;;     consumer Stage-0 keys or trigger torn-commit aborts, while FFI `~0.o1`
                     ;;     mutations STILL invalidate the consumer key (fail-closed).
                     (let* ((fs-store  (open-cas-store (path-expand "cas-fs-noninterf" root)))
                            (fs-src    (path-expand "fs-ni-src" root))
                            (fs-lib    (path-expand "fs-ni-lib" root))
                            (fs-pkg    (path-expand "fsni" fs-lib))
                            (h-ssi     (path-expand "helper.ssi" fs-pkg))
                            (h-scm     (path-expand "helper~0.scm" fs-pkg))
                            (h-o1      (path-expand "helper~0.o1" fs-pkg))
                            (f-ssi     (path-expand "ffihelper.ssi" fs-pkg))
                            (f-scm     (path-expand "ffihelper~0.scm" fs-pkg))
                            (f-o1      (path-expand "ffihelper~0.o1" fs-pkg))
                            (cons-ss   (path-expand "consumer.ss" fs-src))
                            (fcons-ss  (path-expand "fficonsumer.ss" fs-src)))
                       (create-directory* fs-src)
                       (create-directory* fs-pkg)
                       (write-file-string h-ssi "prelude: :gerbil/core\npackage: fsni\nnamespace: fsni/helper\n")
                       (write-file-string h-scm "(define (fsni/helper#val) 42)\n")
                       (write-file-string cons-ss
                         "(import (for-syntax :fsni/helper))\n(export x)\n(def x 1)\n")
                       ;; Pre-key BEFORE async `helper~0.o1` exists:
                       (let-values (((hit1 k-before _j1)
                                     (cas-stage0-lookup! fs-store "fsni" 'fsni/consumer cons-ss fs-src fs-lib
                                                         '() '(fsni/helper) '() '())))
                         (check hit1 => #f)
                         (check (string? k-before) => #t)
                         ;; Async native worker writes `helper~0.o1` mid-compile:
                         (write-file-string h-o1 "simulated-clang-o1-bytes")
                         (let-values (((hit2 k-after-o1 _j2)
                                       (cas-stage0-lookup! fs-store "fsni" 'fsni/consumer cons-ss fs-src fs-lib
                                                           '() '(fsni/helper) '() '())))
                           (check hit2 => #f)
                           (check k-after-o1 => k-before))
                         ;; Switching backend (different `helper~0.o1` bytes, same `helper~0.scm`) keeps key invariant:
                         (write-file-string h-o1 "simulated-native-o1-bytes-different-length")
                         (let-values (((hit3 k-after-native _j3)
                                       (cas-stage0-lookup! fs-store "fsni" 'fsni/consumer cons-ss fs-src fs-lib
                                                           '() '(fsni/helper) '() '())))
                           (check hit3 => #f)
                           (check k-after-native => k-before))
                         ;; Mutating pure-Scheme `helper~0.scm` MUST invalidate key!
                         (write-file-string h-scm "(define (fsni/helper#val) 99)\n")
                         (let-values (((hit4 k-after-edit _j4)
                                       (cas-stage0-lookup! fs-store "fsni" 'fsni/consumer cons-ss fs-src fs-lib
                                                           '() '(fsni/helper) '() '())))
                           (check hit4 => #f)
                           (check (not (string=? k-after-edit k-before)) => #t)))
                       ;; FFI `for-syntax` helper: mutating `ffihelper~0.o1` MUST invalidate key!
                       (write-file-string f-ssi "prelude: :gerbil/core\npackage: fsni\nnamespace: fsni/ffihelper\n")
                       (write-file-string f-scm "(c-declare \"#include <stdint.h>\")\n(define (fsni/ffihelper#v) 1)\n")
                       (write-file-string f-o1 "ffi-o1-build-A")
                       (write-file-string fcons-ss
                         "(import (for-syntax :fsni/ffihelper))\n(export y)\n(def y 2)\n")
                       (let-values (((_hA k-ffi-A _jA)
                                     (cas-stage0-lookup! fs-store "fsni" 'fsni/fficonsumer fcons-ss fs-src fs-lib
                                                         '() '(fsni/ffihelper) '() '())))
                         (write-file-string f-o1 "ffi-o1-build-B-header-changed")
                         (let-values (((_hB k-ffi-B _jB)
                                       (cas-stage0-lookup! fs-store "fsni" 'fsni/fficonsumer fcons-ss fs-src fs-lib
                                                           '() '(fsni/ffihelper) '() '())))
                           (check (string? k-ffi-A) => #t)
                           (check (string? k-ffi-B) => #t)
                           (check (not (string=? k-ffi-A k-ffi-B)) => #t))))

                     ;; 45. Scoped `cas-projection-clean-modules!` for `make-clean`:
                     ;;     Cleaning a partial buildspec removes ONLY targeted modules
                     ;;     (including CAS-tracked `.ssib` / `.ldd`), while preserving
                     ;;     extant sibling modules and their worktree GC roots.
                     (let* ((cl-store  (open-cas-store (path-expand "cas-scoped-clean" root)))
                            (cl-src    (path-expand "sc-src" root))
                            (cl-lib    (path-expand "sc-lib" root))
                            (cl-pkg    (path-expand "scpkg" cl-lib))
                            (cl-static (path-expand "static" cl-lib))
                            (a-ss      (path-expand "alpha.ss" cl-src))
                            (b-ss      (path-expand "beta.ss" cl-src))
                            (c-ss      (path-expand "sub/gamma.ss" cl-src))
                            (a-ssi     (path-expand "alpha.ssi" cl-pkg))
                            (a-ssib    (path-expand "alpha.ssib" cl-pkg))
                            (a-ldd     (path-expand "scpkg__alpha.ldd" cl-static))
                            (b-ssi     (path-expand "beta.ssi" cl-pkg))
                            (b-o1      (path-expand "beta~0.o1" cl-pkg))
                            (c-ssi     (path-expand "sub/gamma.ssi" cl-pkg))
                            (ak-a      (make-string 64 #\a))
                            (ak-b      (make-string 64 #\b))
                            (ak-c      (make-string 64 #\c)))
                       (for-each create-directory* [cl-src (path-expand "sub" cl-src)
                                                    cl-pkg (path-expand "sub" cl-pkg) cl-static])
                       (write-file-string a-ss "(export a)\n(def a 1)\n")
                       (write-file-string b-ss "(export b)\n(def b 2)\n")
                       (write-file-string c-ss "(export c)\n(def c 3)\n")
                       (write-file-string a-ssi "alpha ssi")
                       (write-file-string a-ssib "alpha ssib")
                       (write-file-string a-ldd "alpha ldd")
                       (write-file-string b-ssi "beta ssi")
                       (write-file-string b-o1 "beta o1")
                       (write-file-string c-ssi "gamma ssi")
                       (cas-projection-record-module! cl-lib "scpkg" 'scpkg/alpha ak-a
                                                      srcdir: cl-src srcpath: a-ss
                                                      expected-rels: '("scpkg/alpha.ssi" "scpkg/alpha.ssib"
                                                                       "static/scpkg__alpha.ldd"))
                       (cas-projection-record-module! cl-lib "scpkg" 'scpkg/beta ak-b
                                                      srcdir: cl-src srcpath: b-ss
                                                      expected-rels: '("scpkg/beta.ssi" "scpkg/beta~0.o1"))
                       ;; Module with custom package ID recorded under same `pkg-prefix`, matched by rel-src/ssi:
                       (cas-projection-record-module! cl-lib "scpkg" 'custom/gamma ak-c
                                                      srcdir: cl-src srcpath: c-ss
                                                      expected-rels: '("scpkg/sub/gamma.ssi"))
                       ;; Empty clean is a strict no-op:
                       (check (cas-projection-clean-modules! cl-store cl-lib "scpkg" '() srcdir: cl-src) => 0)
                       (check (file-exists? a-ssi) => #t)
                       (check (file-exists? b-ssi) => #t)
                       (check (file-exists? c-ssi) => #t)
                       ;; Partial clean of `alpha` removes alpha's outputs (incl. `.ssib` / `.ldd`) ONLY:
                       (check (cas-projection-clean-modules!
                               cl-store cl-lib "scpkg"
                               [(vector 'scpkg/alpha a-ss a-ssi)]
                               srcdir: cl-src)
                              => 1)
                       (check (file-exists? a-ssi) => #f)
                       (check (file-exists? a-ssib) => #f)
                       (check (file-exists? a-ldd) => #f)
                       (check (file-exists? b-ssi) => #t)
                       (check (file-exists? b-o1) => #t)
                       (check (file-exists? c-ssi) => #t)
                       ;; Worktree root still pins surviving siblings `ak-b` and `ak-c`, not `ak-a`:
                       (let ((root-datum (call-with-input-file (cas-worktree-root-path cl-store cl-lib) read)))
                         (check (member ak-a (cadr (memq action-keys: (cdr root-datum)))) => #f)
                         (check (and (member ak-b (cadr (memq action-keys: (cdr root-datum)))) #t) => #t)
                         (check (and (member ak-c (cadr (memq action-keys: (cdr root-datum)))) #t) => #t))
                       ;; Partial clean of `sub/gamma` matches via rel-src / ssi even if derived mod-id differs:
                       (check (cas-projection-clean-modules!
                               cl-store cl-lib "scpkg"
                               [(vector 'scpkg/sub/gamma c-ss c-ssi)]
                               srcdir: cl-src)
                              => 1)
                       (check (file-exists? c-ssi) => #f)
                       (check (file-exists? b-ssi) => #t)
                       (check (file-exists? b-o1) => #t))

                   ;; 46. Prefix-free (`pkg-prefix = #f` / `""`) reconcile MUST NOT prune
                   ;;     unlisted modules in the shared `""` bucket when a narrower or
                   ;;     unrelated prefix-free `srcdir` omits their `.ss` source:
                   (let* ((pf-store  (open-cas-store (path-expand "cas-pf-reconcile" root)))
                          (pf-src    (path-expand "pf-src" root))
                          (pf-lib    (path-expand "pf-lib" root))
                          (p-ss      (path-expand "prod/value.ss" pf-src))
                          (c-ss      (path-expand "cons/main.ss" pf-src))
                          (p-ssi     (path-expand "prod/value.ssi" pf-lib))
                          (c-ssi     (path-expand "cons/main.ssi" pf-lib))
                          (c-static  (path-expand "static/cons__main.scm" pf-lib))
                          (ak-p      (make-string 64 #\d))
                          (ak-c      (make-string 64 #\e)))
                     (for-each create-directory* [(path-directory p-ss) (path-directory c-ss)
                                                  (path-directory p-ssi) (path-directory c-ssi)
                                                  (path-directory c-static)])
                     (write-file-string p-ss "(export value) (def value 1)\n")
                     (write-file-string c-ss "(export answer) (def answer 1)\n")
                     (write-file-string p-ssi "prod ssi")
                     (write-file-string c-ssi "cons ssi")
                     (write-file-string c-static "cons static")
                     (cas-projection-record-module! pf-lib #f 'prod/value ak-p
                                                    srcdir: pf-src srcpath: p-ss
                                                    expected-rels: '("prod/value.ssi"))
                     (cas-projection-record-module! pf-lib #f 'cons/main ak-c
                                                    srcdir: pf-src srcpath: c-ss
                                                    expected-rels: '("cons/main.ssi" "static/cons__main.scm"))
                     ;; Narrower prefix-free view drops `cons/main.ss` from transient `srcdir`:
                     (delete-file c-ss)
                     (check (cas-projection-reconcile-buildspec!
                             pf-store pf-lib #f
                             [(cons 'prod/value "prod/value.ss")]
                             srcdir: pf-src)
                            => 0)
                     (check (file-exists? p-ssi) => #t)
                     (check (file-exists? c-ssi) => #t)
                     (check (file-exists? c-static) => #t))

                   ;; 47. Non-relocatable Stage-0 output embedding absolute `srcdir`
                   ;;     (e.g. `(this-source-file)` / `(yuanxu!)`) MUST NOT be published
                   ;;     to cross-worktree CAS, while relocatable siblings ARE published:
                   (let* ((nr-store  (open-cas-store (path-expand "cas-nonreloc" root)))
                          (nr-src    (path-expand "nr-src" root))
                          (nr-lib    (path-expand "nr-lib" root))
                          (bad-ss    (path-expand "init.ss" nr-src))
                          (ok-ss     (path-expand "pure.ss" nr-src))
                          (bad-scm   (path-expand "nrpkg/init~0.scm" nr-lib))
                          (bad-ssi   (path-expand "nrpkg/init.ssi" nr-lib))
                          (ok-scm    (path-expand "nrpkg/pure~0.scm" nr-lib))
                          (ok-ssi    (path-expand "nrpkg/pure.ssi" nr-lib)))
                     (for-each create-directory* [nr-src (path-expand "nrpkg" nr-lib)])
                     (write-file-string bad-ss "(export origin) (def origin (this-source-file))\n")
                     (write-file-string ok-ss "(export x) (def x 42)\n")
                     (write-file-string bad-scm
                       (string-append "(define nrpkg/init#origin \"" (path-normalize bad-ss) "\")\n"))
                     (write-file-string bad-ssi "prelude: :gerbil/core\npackage: nrpkg\n")
                     (write-file-string ok-scm "(define nrpkg/pure#x 42)\n")
                     (write-file-string ok-ssi "prelude: :gerbil/core\npackage: nrpkg\n")
                     (check (cas-stage0-commit! nr-store "nrpkg" 'nrpkg/init bad-ss nr-src nr-lib
                                                '() '() '() '(O1) [bad-scm bad-ssi] '())
                            => #f)
                     (check (string? (cas-stage0-commit! nr-store "nrpkg" 'nrpkg/pure ok-ss nr-src nr-lib
                                                         '() '() '() '(O1) [ok-scm ok-ssi] '()))
                            => #t))))))))))

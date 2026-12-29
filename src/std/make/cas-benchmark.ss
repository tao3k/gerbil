;;; -*- Gerbil -*-
;;; © tao3k
;;; End-to-End Multi-Scenario Benchmark for Typed Gerbil v0.19.1 `:std/make/cas` v2
;;;
;;; Measures:
;;; 1. Uncached 12-module 4-layer typed + C-FFI DAG baseline (`GERBIL_CAS=0`)
;;; 2. Cold CAS v2 populate (`GERBIL_CAS=1`, fresh store)
;;; 3. Cross-worktree warm CAS v2 hit on a fresh worktree (Stage-0 + native zero-copy)
;;; 4. Semantic early-cutoff rebuild after root provider body-only edit (`.ssi`/`.ssxi` unchanged)
;;; 5. Fast-track (`GERBIL_CAS_TRACK=fast`) rapid leaf edit-test iteration
;;; 6. 8-shard GVM multi-host C module cold compile vs 1/8 shard partial-hit recompile

(import :std/make
        :std/make/cas
        :std/misc/ports
        :std/misc/process
        :std/string/path
        :std/io/tempfile)
(export main
        run-cas-v2-benchmark)

(def (now-ms)
  => :flonum
  (* 1000.0 (time->seconds (current-time))))

(def (restore-env-var! (name : :string) val)
  (if (string? val)
    (setenv name val)
    ;; Gambit `setenv` with omitted value unsets the environment variable
    (##setenv name)))

(def (write-core-types! (srcdir : :string) (provider-body-salt : :fixnum))
  => :void
  (write-file-string (path-expand "core_types.ss" srcdir)
    (string-append
     "(export BenchPacket BenchPacket? BenchPacket-id BenchPacket-payload compute-seed)\n"
     "(defstruct BenchPacket ((id :- :fixnum) (payload :- :fixnum)) final: #t)\n"
     "(def (compute-seed (x : :fixnum))\n"
     "  => :fixnum\n"
     "  (let lp ((i 0 :- :fixnum) (acc x :- :fixnum))\n"
     "    (if (fx>= i 16)\n"
     "      acc\n"
     "      (lp (fx1+ i) (fxxor (fx+ acc " (number->string provider-body-salt) ") i)))))\n")))

(def (write-agg-leaf! (srcdir : :string) (k : :fixnum) (leaf-salt : :fixnum))
  => :void
  (let (ks (number->string k))
    (write-file-string (path-expand (string-append "agg" ks ".ss") srcdir)
      (string-append
       "(import ./pipe1 ./pipe2 ./pipe3 ./pipe4)\n"
       "(export agg" ks "-total)\n"
       "(def (agg" ks "-total (x : :fixnum))\n"
       "  => :integer\n"
       "  (+ (pipe1-eval x) (pipe2-eval x) (pipe3-eval x) (pipe4-eval x) "
       (number->string (* k leaf-salt)) "))\n"))))

(def (generate-12-mod-dag! (srcdir : :string)
                           (provider-body-salt : :fixnum)
                           (leaf-salt : :fixnum := 100))
  => List
  (create-directory* srcdir)
  (write-file-string (path-expand "gerbil.pkg" srcdir) "(package: bench)\n")
  (write-file-string (path-expand "native_math.h" srcdir)
    "#ifndef BENCH_NATIVE_MATH_H\n#define BENCH_NATIVE_MATH_H\nstatic inline long bench_fma(long a, long b, long c) { return a * b + c; }\n#endif\n")
  ;; Layer 0: root typed struct provider + C-FFI provider
  (write-core-types! srcdir provider-body-salt)
  (write-file-string (path-expand "ffi_ops.ss" srcdir)
    (string-append
     "(import :std/ffi)\n"
     "(export c-bench-fma)\n"
     "(C-ffi-macrology)\n"
     "(C-declare \"#include \\\"native_math.h\\\"\")\n"
     "(def-C-lambda c-bench-fma (int64 int64 int64) int64 \"bench_fma\")\n"))
  ;; Layer 1: 4 service modules importing core_types & ffi_ops
  (for-each
    (lambda (k)
      (let (ks (number->string k))
        (write-file-string (path-expand (string-append "svc" ks ".ss") srcdir)
          (string-append
           "(import ./core_types ./ffi_ops)\n"
           "(export svc" ks "-run)\n"
           "(def (svc" ks "-run (n : :fixnum))\n"
           "  => :integer\n"
           "  (let* ((seed (compute-seed n))\n"
           "         (pkt  (BenchPacket " ks " seed)))\n"
           "    (+ (BenchPacket-id pkt) (c-bench-fma (BenchPacket-payload pkt) " ks " 7))))\n"))))
    '(1 2 3 4))
  ;; Layer 2: 4 pipeline modules importing all 4 svc modules
  (for-each
    (lambda (k)
      (let (ks (number->string k))
        (write-file-string (path-expand (string-append "pipe" ks ".ss") srcdir)
          (string-append
           "(import ./svc1 ./svc2 ./svc3 ./svc4)\n"
           "(export pipe" ks "-eval)\n"
           "(def (pipe" ks "-eval (x : :fixnum))\n"
           "  => :integer\n"
           "  (+ (svc1-run x) (svc2-run (+ x 1)) (svc3-run (+ x 2)) (svc4-run (+ x 3)) " ks "))\n"))))
    '(1 2 3 4))
  ;; Layer 3: 2 aggregator modules importing all 4 pipe modules
  (for-each (lambda (k) (write-agg-leaf! srcdir k leaf-salt)) '(1 2))
  '("core_types"
    (copy: "native_math.h")
    (gxc: "ffi_ops" "-cc-options" "-I./bench")
    "svc1" "svc2" "svc3" "svc4"
    "pipe1" "pipe2" "pipe3" "pipe4"
    "agg1" "agg2"))

(def (generate-8-shard-gvm-c (salt-last-shard : :fixnum))
  => :string
  (call-with-output-string
   (lambda (p)
     (display "#ifdef ___LINKER_INFO\n; 409008 \"gvm_8shard\"\n #|*/\"*/\"host-shards|#\"8\"\n#else\n" p)
     (display "#include <stdint.h>\n" p)
     (display "int64_t gvm_s1(int64_t);\nint64_t gvm_s2(int64_t);\nint64_t gvm_s3(int64_t);\n" p)
     (display "int64_t gvm_s4(int64_t);\nint64_t gvm_s5(int64_t);\nint64_t gvm_s6(int64_t);\nint64_t gvm_s7(int64_t);\n" p)
     ;; Shard 0: host entry dispatcher
     (display "#if !defined(___GAMBIT_SHARD) || ___GAMBIT_SHARD == 0\n" p)
     (display "int64_t gvm_entry(int64_t x) { return gvm_s1(x)+gvm_s2(x)+gvm_s3(x)+gvm_s4(x)+gvm_s5(x)+gvm_s6(x)+gvm_s7(x); }\n" p)
     (display "#endif /* ___GAMBIT_SHARD */\n" p)
     ;; Shards 1..7: arithmetic loops exercising C backend register allocation & instruction selection
     (for-each
       (lambda (idx)
         (let ((is (number->string idx))
               (salt (if (= idx 7) salt-last-shard (* idx 17))))
           (display (string-append "#if !defined(___GAMBIT_SHARD) || ___GAMBIT_SHARD == " is "\n") p)
           (display (string-append "int64_t gvm_s" is "(int64_t x) {\n  int64_t a = x ^ " (number->string salt) ";\n") p)
           (let lp ((k 0))
             (when (< k 180)
               (display (string-append "  a = (a * 6364136223846793005ULL) + " (number->string (+ k salt 1)) "ULL ^ (a >> 13);\n") p)
               (lp (+ k 1))))
           (display "  return a;\n}\n#endif /* ___GAMBIT_SHARD */\n" p)))
       '(1 2 3 4 5 6 7))
     (display "#endif\n" p))))

(def (fmt-ratio (num : :flonum) (den : :flonum))
  => :flonum
  (fl/ (flround (fl* 100.0 (fl/ num (flmax 1.0 den)))) 100.0))

(def (run-cas-v2-benchmark (parallelism : :fixnum := 4))
  (let ((saved-cas   (getenv "GERBIL_CAS" #f))
        (saved-dir   (getenv "GERBIL_CAS_DIR" #f))
        (saved-track (getenv "GERBIL_CAS_TRACK" #f)))
    (unwind-protect
      (call-with-temporary-directory
       "cas-v2-bench"
       (lambda (root)
         (let ((cas-dir (path-expand "cas-store" root))
               (wt-base (path-expand "wt-uncached" root))
               (wt-a    (path-expand "wt-alpha" root))
               (wt-b    (path-expand "wt-beta" root)))
           ;; 1. Uncached Baseline (`GERBIL_CAS=0`) on 12-module 4-layer DAG
           (setenv "GERBIL_CAS" "0")
           (restore-env-var! "GERBIL_CAS_TRACK" #f)
           (let* ((src0  (path-expand "src" wt-base))
                  (lib0  (path-expand "lib" wt-base))
                  (bin0  (path-expand "bin" wt-base))
                  (spec0 (generate-12-mod-dag! src0 11))
                  (t0    (now-ms))
                  (_     (make spec0 srcdir: src0 libdir: lib0 bindir: bin0
                               prefix: "bench" parallelize: parallelism))
                  (dt-uncached (- (now-ms) t0))
                  ;; Uncached root provider body-only edit rebuild (only core_types.ss edited)
                  (_     (thread-sleep! 0.02))
                  (_     (write-core-types! src0 29))
                  (t0b   (now-ms))
                  (_     (make spec0 srcdir: src0 libdir: lib0 bindir: bin0
                               prefix: "bench" parallelize: parallelism))
                  (dt-uncached-edit (- (now-ms) t0b)))

             ;; 2. Cold CAS v2 Populate (`GERBIL_CAS=1`, fresh `cas-dir`) on Worktree Alpha
             (setenv "GERBIL_CAS" "1")
             (setenv "GERBIL_CAS_DIR" cas-dir)
             (let* ((src-a  (path-expand "src" wt-a))
                    (lib-a  (path-expand "lib" wt-a))
                    (bin-a  (path-expand "bin" wt-a))
                    (spec-a (generate-12-mod-dag! src-a 11))
                    (t1     (now-ms))
                    (_      (make spec-a srcdir: src-a libdir: lib-a bindir: bin-a
                                  prefix: "bench" parallelize: parallelism))
                    (dt-cold-cas (- (now-ms) t1))

                    ;; 3. Cross-Worktree Warm CAS v2 Build on Brand-New Worktree Beta (`empty lib-b`)
                    (src-b  (path-expand "src" wt-b))
                    (lib-b  (path-expand "lib" wt-b))
                    (bin-b  (path-expand "bin" wt-b))
                    (spec-b (generate-12-mod-dag! src-b 11))
                    (p-pre-warm (cas-projection-stats))
                    (t2     (now-ms))
                    (_      (make spec-b srcdir: src-b libdir: lib-b bindir: bin-b
                                  prefix: "bench" parallelize: parallelism))
                    (dt-warm-xwt (- (now-ms) t2))
                    (p-post-warm (cas-projection-stats))

                    ;; 4. Semantic Early Cutoff: Body-Only Edit to Root Provider `core_types.ss`
                    ;;    in Worktree Alpha (10 downstream transitive consumers skip Stage-0)
                    (_      (thread-sleep! 0.02))
                    (_      (write-core-types! src-a 29))
                    (t3     (now-ms))
                    (_      (make spec-a srcdir: src-a libdir: lib-a bindir: bin-a
                                  prefix: "bench" parallelize: parallelism))
                    (dt-early-cutoff (- (now-ms) t3))

                    ;; 5. Fast-Track (`GERBIL_CAS_TRACK=fast`, `-O0` C backend) Single-Leaf Edit (`agg2.ss`)
                    (_      (setenv "GERBIL_CAS_TRACK" "fast"))
                    (_      (cas-ensure-two-stage-pch! (cas-current-toolchain) cas-dir 'dyn track: 'fast))
                    (_      (thread-sleep! 0.02))
                    (_      (write-agg-leaf! src-a 2 303))
                    (t4     (now-ms))
                    (_      (make spec-a srcdir: src-a libdir: lib-a bindir: bin-a
                                  prefix: "bench" parallelize: parallelism))
                    (dt-fast-leaf (- (now-ms) t4))
                    (_      (restore-env-var! "GERBIL_CAS_TRACK" #f))

                    ;; 6. 8-Shard GVM Multi-Host Partial-Hit Benchmark (Cold 8 shards vs 1/8 shard edit)
                    (store  (open-cas-store cas-dir))
                    (tc     (cas-current-toolchain))
                    (sh-dir (path-expand "gvm8" root))
                    (c8     (path-expand "gvm8.c" sh-dir))
                    (o8-a   (path-expand "gvm8_a.o" sh-dir))
                    (o8-b   (path-expand "gvm8_b.o" sh-dir)))
               (create-directory* sh-dir)
               ;; Ensure Two-Stage PCH is warm before measuring pure shard compile vs partial hit
               (cas-ensure-two-stage-pch! tc cas-dir 'obj)
               (write-file-string c8 (generate-8-shard-gvm-c 101))
               (let* ((ts0 (now-ms))
                      (_   (cas-compile-sharded-c-to-obj! store tc c8 o8-a))
                      (dt-shard-cold (- (now-ms) ts0))
                      (_   (write-file-string c8 (generate-8-shard-gvm-c 777)))
                      (sh-pre (cas-shard-stats))
                      (ts1 (now-ms))
                      (_   (cas-compile-sharded-c-to-obj! store tc c8 o8-b))
                      (dt-shard-partial (- (now-ms) ts1))
                      (sh-post (cas-shard-stats)))
                 (displayln "=== CAS_V2_BENCHMARK_RESULTS ===")
                 (displayln "toolchain_cc=" (CasToolchain-cc tc)
                            " family=" (CasToolchain-cc-family tc)
                            " major=" (CasToolchain-cc-major tc)
                            " preserve_none=" (CasToolchain-preserve-none? tc)
                            " pch_mode=" (CasToolchain-pch-mode tc))
                 (displayln "dag12_uncached_full_ms=" (round dt-uncached))
                 (displayln "dag12_cold_cas_populate_ms=" (round dt-cold-cas))
                 (displayln "dag12_cross_worktree_warm_hit_ms=" (round dt-warm-xwt)
                            " speedup_vs_uncached=" (fmt-ratio dt-uncached dt-warm-xwt) "x"
                            " stage0_hits_delta=" (- (pgetq stage0-hits: p-post-warm)
                                                     (pgetq stage0-hits: p-pre-warm)))
                 (displayln "dag12_uncached_provider_edit_ms=" (round dt-uncached-edit))
                 (displayln "dag12_cas_early_cutoff_edit_ms=" (round dt-early-cutoff)
                            " speedup_vs_uncached_edit=" (fmt-ratio dt-uncached-edit dt-early-cutoff) "x")
                 (displayln "dag12_fast_track_leaf_edit_ms=" (round dt-fast-leaf))
                 (displayln "gvm8_cold_8shards_ms=" (round dt-shard-cold))
                 (displayln "gvm8_1of8_edit_7hits_ms=" (round dt-shard-partial)
                            " speedup_vs_cold_shards=" (fmt-ratio dt-shard-cold dt-shard-partial) "x"
                            " shard_hits_delta=" (- (pgetq shard-hits: sh-post) (pgetq shard-hits: sh-pre))
                            " shard_misses_delta=" (- (pgetq shard-misses: sh-post) (pgetq shard-misses: sh-pre)))
                 (displayln "cas_store_stats=" (cas-stats store))))))))
      (begin
        (restore-env-var! "GERBIL_CAS" saved-cas)
        (restore-env-var! "GERBIL_CAS_DIR" saved-dir)
        (restore-env-var! "GERBIL_CAS_TRACK" saved-track)))))

(def (main . args)
  (let (p (if (and (pair? args) (string->number (car args)))
            (inexact->exact (floor (string->number (car args))))
            4))
    (run-cas-v2-benchmark p)))

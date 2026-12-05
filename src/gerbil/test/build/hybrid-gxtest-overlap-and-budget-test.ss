;;; -*- Gerbil -*-
;;; Regression Tests (Model 52):
;;;   1. `gxtest-hybrid-budget` P-core, RAM-cap, core-sum, and 1c non-overlap invariants.
;;;   2. Concurrent hybrid `gxtest` pure+proc overlap:
;;;      - all-pass concurrent run + atomic pass-receipt caching + 2nd-run cache hit;
;;;      - global-cap `proc-files` failure propagation (never dropped on nursery merge);
;;;      - crashed pure test quarantine + isolated retry + zero cached failure receipt.
(import :std/test
        :std/os/pid
        :gerbil/tools/gxtest)
(export hybrid-gxtest-overlap-and-budget-test)

(def (write-file! path content)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (port) (display content port))))

(def (has-sub? s pat)
  (and (string? s)
       (let ((n (string-length s)) (m (string-length pat)))
         (let lp ((i 0))
           (and (<= (+ i m) n)
                (or (string=? (substring s i (+ i m)) pat)
                    (lp (+ i 1))))))))

(def (find-gxtest)
  (let ((cand (path-expand "bin/gxtest" (gerbil-home))))
    (if (file-exists? cand) cand "gxtest")))

(def (run-gxtest-status args dir)
  (let* ((prog (find-gxtest))
         (p (open-process [path: prog
                           arguments: args
                           directory: dir
                           stdout-redirection: #t
                           stderr-redirection: #t]))
         (out (read-line p #f))
         (st (process-status p)))
    (close-port p)
    (values (quotient st 256) (if (string? out) out ""))))

(def hybrid-gxtest-overlap-and-budget-test
  (test-suite "concurrent hybrid gxtest overlap & memory-aware budgeting"
    (test-case "gxtest-hybrid-budget satisfies P-core, RAM-cap, core-sum & 1c non-overlap invariants"
      (check (> (gxtest-mem-proc-cap) 0) => #t)
      (for-each
       (lambda (cores)
         (for-each
          (lambda (pcores)
            (for-each
             (lambda (mem-cap)
               (for-each
                (lambda (n-pure)
                  (for-each
                   (lambda (n-proc)
                     (let-values (((pw prw ov?) (gxtest-hybrid-budget cores pcores mem-cap n-pure n-proc)))
                       (check (<= pw pcores) => #t)
                       (check (<= prw mem-cap) => #t)
                       (check (<= pw n-pure) => #t)
                       (check (<= prw n-proc) => #t)
                       (when (> n-pure 0) (check (>= pw 1) => #t))
                       (when (> n-proc 0) (check (>= prw 1) => #t))
                       (if (= cores 1)
                         (check ov? => #f)
                         (begin
                           (check (<= (+ pw prw) cores) => #t)
                           (check ov? => (and (> n-pure 0) (> n-proc 0)))))))
                   '(0 1 6 20)))
                '(0 1 6 20)))
             '(1 2 4 8 32)))
          '(4 8)))
       '(1 2 4 8 12)))

    (test-case "concurrent hybrid overlap passes, caches atomically, and propagates pure & proc failures"
      (let* ((root (path-expand
                    (string-append "gerbil-hgo-hyb-"
                                   (number->string (getpid)) "-"
                                   (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                    (getenv "TMPDIR" "/tmp")))
             (cdir1 (path-expand "cache1" root))
             (cdir2 (path-expand "cache2" root))
             (pure1 (path-expand "pure1-test.ss" root))
             (pure2 (path-expand "pure2-test.ss" root))
             (proc1 (path-expand "proc1-test.ss" root)))
        (create-directory* root)
        (unwind-protect
          (begin
            (write-file! pure1
                         "(import :std/test)\n(export pure1-test)\n(def pure1-test (test-suite \"p1\" (test-case \"ok\" (thread-sleep! 0.15) (check (+ 1 1) => 2))))\n")
            (write-file! pure2
                         "(import :std/test)\n(export pure2-test)\n(def pure2-test (test-suite \"p2\" (test-case \"ok\" (thread-sleep! 0.15) (check (* 2 3) => 6))))\n")
            (write-file! proc1
                         "(import :std/test)\n(export proc1-test)\n(def proc1-test (test-suite \"pr1\" (test-case \"ok\" (let ((p (open-process [path: \"/bin/echo\" arguments: '(\"hi\") stdout-redirection: #t]))) (let ((l (read-line p))) (process-status p) (close-port p) (check l => \"hi\"))))))\n")
            ;; 1. All-pass concurrent hybrid run + atomic receipt write + 2nd-run full cache hit
            (let-values (((rc1 out1) (run-gxtest-status ["--no-daemon" "--cache-dir" cdir1 pure1 pure2 proc1] root)))
              (check rc1 => 0))
            (let-values (((rc2 out2) (run-gxtest-status ["--no-daemon" "--cache-dir" cdir1 pure1 pure2 proc1] root)))
              (check rc2 => 0)
              (check (has-sub? out2 "3 cached, 0 executed") => #t))
            ;; 2. Global-cap proc failure MUST propagate non-zero exit even when pure tests pass
            (write-file! proc1
                         "(import :std/test)\n(export proc1-test)\n(def proc1-test (test-suite \"pr1\" (test-case \"fail\" (let ((p (open-process [path: \"/bin/echo\" arguments: '(\"no\") stdout-redirection: #t]))) (let ((l (read-line p))) (process-status p) (close-port p) (check l => \"hi\"))))))\n")
            (let-values (((rc3 _out3) (run-gxtest-status ["--no-daemon" "--no-cache" pure1 pure2 proc1] root)))
              (check rc3 => 42))
            ;; 3. Pure test failure MUST quarantine/retry isolated, return 42, and NEVER cache failure
            (write-file! proc1
                         "(import :std/test)\n(export proc1-test)\n(def proc1-test (test-suite \"pr1\" (test-case \"ok\" (let ((p (open-process [path: \"/bin/echo\" arguments: '(\"hi\") stdout-redirection: #t]))) (let ((l (read-line p))) (process-status p) (close-port p) (check l => \"hi\"))))))\n")
            (write-file! pure2
                         "(import :std/test)\n(export pure2-test)\n(def pure2-test (test-suite \"p2\" (test-case \"fail\" (check 1 => 2))))\n")
            (let-values (((rc4 _out4) (run-gxtest-status ["--no-daemon" "--cache-dir" cdir2 pure1 pure2 proc1] root)))
              (check rc4 => 42))
            ;; Re-running with same cache dir must STILL fail (pure2 failure was NOT cached!)
            (let-values (((rc5 _out5) (run-gxtest-status ["--no-daemon" "--cache-dir" cdir2 pure1 pure2 proc1] root)))
              (check rc5 => 42)))
          (delete-file-or-directory root #t))))))

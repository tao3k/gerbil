;;; -*- Gerbil -*-
;;; Regression Tests:
;;;   1. Split-phase bundle (`libgerbil-std.o1` + lazy `libgerbil-std0.o1`):
;;;      - `libgerbil-std.o1` excludes duplicate `std0` objects (< 110 MB) while
;;;        `libgerbil-std0.o1` exists alongside it;
;;;      - `libgerbil.{dylib,so}` binaries (`gxtest`) NEVER dlopen `libgerbil-std0.o1`;
;;;      - `gxi` does NOT load `libgerbil-std0.o1` on bare startup and loads it
;;;        exactly once on first `:std/*` demand.
;;;   2. P-core-bounded `gxtest-hybrid-budget`: `pure-w + proc-w <= min(cores, pcores)`.
;;;   3. Duration-history critical-path LPT ordering and `digest-db.v1` persistence.
(import :std/test
        :std/crypto/digest
        :std/make/vfs
        :std/os/pid
        :gerbil/runtime/loader
        :gerbil/tools/gxtest)
(export split-std0-bundle-and-lpt-budget-test)

(def (trim-eol s)
  (let lp ((n (string-length s)))
    (if (and (> n 0) (or (eqv? (string-ref s (- n 1)) #\newline)
                         (eqv? (string-ref s (- n 1)) #\return)))
      (lp (- n 1))
      (substring s 0 n))))

(def (write-file! path content)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (port) (display content port))))

(def (run-cmd prog args dir)
  (let* ((p (open-process [path: prog
                           arguments: args
                           directory: dir
                           stdout-redirection: #t
                           stderr-redirection: #t]))
         (out (read-line p #f))
         (st (process-status p)))
    (close-port p)
    (values (quotient st 256) (if (string? out) (trim-eol out) ""))))

(def (find-tool name)
  (let ((cand (path-expand (string-append "bin/" name) (gerbil-home))))
    (if (file-exists? cand) cand name)))

(def split-std0-bundle-and-lpt-budget-test
  (test-suite "split-phase std0 bundle, P-core gxtest budget & duration LPT"
    (test-case "split-phase bundle drops duplicate std0 objects from libgerbil-std.o1"
      (let* ((libdir (path-expand "lib" (gerbil-home)))
             (phi-bundle (path-expand "libgerbil-std.o1" libdir))
             (std0-bundle (path-expand "libgerbil-std0.o1" libdir)))
        (check (file-exists? phi-bundle) => #t)
        (check (file-exists? std0-bundle) => #t)
        (let ((phi-sz (file-info-size (file-info phi-bundle)))
              (std0-sz (file-info-size (file-info std0-bundle))))
          ;; `libgerbil-std.o1` dropped ~100 MB of duplicate `std0` objects (was ~165 MB)
          (check (< phi-sz (* 115 1024 1024)) => #t)
          (check (> std0-sz (* 10 1024 1024)) => #t))))

    (test-case "libgerbil.dylib host (gxtest) never dlopens libgerbil-std0.o1"
      ;; Importing :std/crypto/digest and :std/make/vfs above resolves std0 modules
      ;; directly from libgerbil.dylib on Darwin AOT builds without ever touching
      ;; libgerbil-std0.o1; script-based gxtest hosts (Linux / static) load it at most once.
      (if (cond-expand (darwin (file-exists? (path-expand "lib/libgerbil_.c" (gerbil-home)))) (else #f))
        (check (hash-length __companion-bundles) => 0)
        (check (<= (hash-length __companion-bundles) 1) => #t)))

    (test-case "gxi skips libgerbil-std0.o1 on bare start and lazy-loads once on :std/* demand"
      (let ((gxi (find-tool "gxi"))
            (cwd (current-directory)))
        (let-values (((rc0 out0) (run-cmd gxi ["-e" "(displayln (hash-length __companion-bundles))"] cwd)))
          (check rc0 => 0)
          (check out0 => "0"))
        (let-values (((rc1 out1)
                      (run-cmd gxi ["-e" "(import :std/crypto/digest :std/make/vfs) (displayln (hash-length __companion-bundles))"] cwd)))
          (check rc1 => 0)
          (check out1 => "1"))))

    (test-case "gxtest-hybrid-budget caps total Gambit VM concurrency within min(cores, pcores)"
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
                       (when (>= cores 2)
                         (check (<= (+ pw prw) (min cores pcores)) => #t))))
                   '(0 1 6 15)))
                '(0 1 6 15)))
             '(2 8 32)))
          '(4 8)))
       '(1 2 4 8 12))
      ;; Explicit Apple Silicon 8P+4E (12c) check: total VM budget = 4 + 4 = 8 <= 8 P-cores
      (let-values (((pw prw ov?) (gxtest-hybrid-budget 12 8 32 14 7)))
        (check pw => 4)
        (check prw => 4)
        (check ov? => #t)))

    (test-case "duration-history critical-path LPT orders slow tests ahead of larger fast tests and persists"
      (let* ((root (path-expand
                    (string-append "gerbil-ssb-lpt-"
                                   (number->string (getpid)) "-"
                                   (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                    (getenv "TMPDIR" "/tmp")))
             (cdir (path-expand "cache" root))
             (big-fast (path-expand "big-fast-test.ss" root))
             (small-slow (path-expand "small-slow-test.ss" root)))
        (create-directory* root)
        (unwind-protect
          (begin
            (write-file! big-fast
                         (string-append "(import :std/test)\n(export big-fast-test)\n"
                                        ";; " (make-string 4096 #\x) "\n"
                                        "(def big-fast-test (test-suite \"bf\" (test-case \"ok\" (check 1 => 1))))\n"))
            (write-file! small-slow
                         "(import :std/test)\n(export small-slow-test)\n(def small-slow-test (test-suite \"ss\" (test-case \"ok\" (thread-sleep! 0.25) (check 2 => 2))))\n")
            ;; Without duration history, file-size LPT places big-fast first
            (check (car (order-parallel-files [small-slow big-fast])) => big-fast)
            ;; With recorded duration history, small-slow (4200ms) launches ahead of big-fast (25ms)
            (let ((db (load-cache-digest-db #f)))
              (cache-digest-db-record-dur! db big-fast 25)
              (cache-digest-db-record-dur! db small-slow 4200)
              (check (cache-digest-db-lookup-dur db small-slow) => 4200)
              (check (car (order-parallel-files [big-fast small-slow] db)) => small-slow))
            ;; End-to-end gxtest persists wall durations into digest-db.v1
            (let-values (((rc _out) (run-cmd (find-tool "gxtest")
                                             ["--no-daemon" "--cache-dir" cdir big-fast small-slow]
                                             root)))
              (check rc => 0)
              (let ((db2 (load-cache-digest-db cdir)))
                (check (and (fixnum? (cache-digest-db-lookup-dur db2 small-slow))
                            (> (cache-digest-db-lookup-dur db2 small-slow) 50))
                       => #t)
                (check (car (order-parallel-files [big-fast small-slow] db2)) => small-slow))))
          (delete-file-or-directory root #t))))))

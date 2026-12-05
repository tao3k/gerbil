;;; -*- Gerbil -*-
;;; SMP Verification Test Suite (Model 64):
;;;   1. Canonical POSIX FIFO token-bucket jobserver (`jobserver-with-root`,
;;;      `jobserver-try-acquire!`, `jobserver-release!`, `jobserver-with-token`):
;;;      token conservation, saturation, exception safety, self-token zero-deadlock,
;;;      re-entrancy, and root FIFO unlink on normal & error exit.
;;;   2. Nested cross-process `compile-executor` obeys parent jobserver under
;;;      zero-token saturation (no deadlock, bounded to 1 self-token) and dynamically
;;;      reclaims freed tokens to burst across freed cores.
;;;   3. Nested cross-process `broker-run-process` obeys parent jobserver even when
;;;      hardcoded with higher local `max-cpu`, bounding physical OS subprocesses.
;;;   4. High-core `gxtest` (`cores >= 3`, `n > 2`) uses shared-nothing `p1`
;;;      persistent workers across all host cores with active `GERBIL_JOBSERVER`,
;;;      dynamic `GERBIL_BUILD_CORES` tail reclamation, Tier-B `fresh-proc`
;;;      isolation, and zero leaked FIFOs on exit.

(import :std/test
        :std/iter
        :std/misc/ports
        :std/os/pid
        :std/make/broker
        (only-in :gerbil/compiler/base
                 jobserver-active?
                 jobserver-try-acquire!
                 jobserver-release!
                 jobserver-with-token
                 jobserver-with-root))
(export jobserver-fifo-and-shared-nothing-gxtest-test)

(def (jfs-rm-rf! path)
  (when (file-exists? path)
    (let ((info (file-info path #f)))
      (if (eq? (file-info-type info) 'directory)
        (begin
          (for-each (lambda (e) (jfs-rm-rf! (path-expand e path)))
                    (directory-files path))
          (delete-directory path))
        (delete-file path)))))

(def (jfs-write-file! path content)
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p))))

(def (jfs-mk-tmp tag)
  (let* ((base (getenv "TMPDIR" "/tmp"))
         (dir (path-expand
               (string-append "gerbil-jfs-" tag "-"
                              (number->string (getpid)) "-"
                              (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
               base)))
    (jfs-rm-rf! dir)
    (create-directory* dir)
    dir))

(def (jfs-run-cmd prog args dir (extra-env '()))
  (let* ((override-keys (map (lambda (s)
                               (let ((i (string-index s #\=)))
                                 (if i (substring s 0 i) s)))
                             extra-env))
         (base-env (for/fold (acc '()) (e (get-environment-variables))
                     (if (member (car e) override-keys)
                       acc
                       (cons (string-append (car e) "=" (cdr e)) acc))))
         (env (append extra-env base-env))
         (p (open-process [path: prog
                           arguments: args
                           directory: dir
                           environment: env
                           stdin-redirection: #f
                           stdout-redirection: #t
                           stderr-redirection: #t]))
         (out (read-all-as-string p))
         (st (process-status p)))
    (close-port p)
    (values st out)))

(def jobserver-fifo-and-shared-nothing-gxtest-test
  (test-suite "Cross-Process POSIX FIFO Jobserver & Shared-Nothing p1 gxtest Pool (Model 64)"

    (test-case "POSIX FIFO jobserver: token conservation, self-token deadlock freedom, exception safety & FIFO cleanup"
      (let ((captured-fifo #f))
        (jobserver-with-root 3
          (lambda ()
            (check (jobserver-active?) => #t)
            (set! captured-fifo (getenv "GERBIL_JOBSERVER" #f))
            (check (and (string? captured-fifo) (file-exists? captured-fifo)) => #t)

            ;; Capacity 3 => 1 implicit self-token + 2 FIFO tokens
            (check (jobserver-try-acquire!) => #t)
            (check (jobserver-try-acquire!) => #t)
            (check (jobserver-try-acquire!) => #f)

            ;; Slot 0 (self-token) NEVER blocks even when FIFO has 0 free tokens!
            (let ((ran0? #f))
              (jobserver-with-token 0 (lambda () (set! ran0? #t)))
              (check ran0? => #t))

            ;; Re-entrant nested jobserver-with-root preserves parent FIFO without creating a second budget
            (jobserver-with-root 8
              (lambda ()
                (check (getenv "GERBIL_JOBSERVER" #f) => captured-fifo)
                (check (jobserver-try-acquire!) => #f)))

            ;; Return both tokens -> exact conservation
            (jobserver-release!)
            (jobserver-release!)

            ;; Exception inside jobserver-with-token returns token exact-once
            (let ((caught? #f))
              (with-catch
               (lambda (_) (set! caught? #t))
               (lambda ()
                 (jobserver-with-token 1 (lambda () (error "simulated-failure")))))
              (check caught? => #t))

            ;; Both tokens still intact (neither leaked nor double-returned)
            (check (jobserver-try-acquire!) => #t)
            (check (jobserver-try-acquire!) => #t)
            (check (jobserver-try-acquire!) => #f)
            (jobserver-release!)
            (jobserver-release!))
          #t)
        ;; Root exit unlinks private FIFO
        (check (file-exists? captured-fifo) => #f))

      ;; Exception exit from root also unlinks private FIFO cleanly
      (let ((err-fifo #f)
            (caught? #f))
        (with-catch
         (lambda (_) (set! caught? #t))
         (lambda ()
           (jobserver-with-root 2
             (lambda ()
               (set! err-fifo (getenv "GERBIL_JOBSERVER" #f))
               (check (file-exists? err-fifo) => #t)
               (error "root-boom"))
             #t)))
        (check caught? => #t)
        (check (and (string? err-fifo) (not (file-exists? err-fifo))) => #t)))

    (test-case "nested cross-process compile-executor bounds concurrency under saturation and bursts on freed tokens"
      (let* ((tmp (jfs-mk-tmp "compexec"))
             (gxi (path-expand "~~bin/gxi"))
             (script
              (string-append
               "(import :gerbil/compiler/base)\n"
               "(let ((mx (make-mutex)) (cur 0) (peak 0) (done 0))\n"
               "  (for-each\n"
               "    (lambda (i)\n"
               "      (add-compile-job!\n"
               "        (lambda ()\n"
               "          (with-lock mx (lambda () (set! cur (+ cur 1)) (when (> cur peak) (set! peak cur))))\n"
               "          (thread-sleep! 0.12)\n"
               "          (with-lock mx (lambda () (set! cur (- cur 1)) (set! done (+ done 1)))))\n"
               "        (list 'j i)))\n"
               "    '(1 2 3 4))\n"
               "  (execute-pending-compile-jobs!)\n"
               "  (displayln \"DONE=\" done \" PEAK=\" peak))\n")))
        (unwind-protect
          (jobserver-with-root 3
            (lambda ()
              ;; Case A: Parent holds all 2 FIFO tokens (0 free) -> child MUST NOT deadlock and stays at PEAK=1!
              (check (jobserver-try-acquire!) => #t)
              (check (jobserver-try-acquire!) => #t)
              (unwind-protect
                (let-values (((st out) (jfs-run-cmd gxi ["-e" script] tmp '("GERBIL_BUILD_CORES=4"))))
                  (check st => 0)
                  (check (and (string-contains out "DONE=4 PEAK=1") #t) => #t))
                (begin
                  (jobserver-release!)
                  (jobserver-release!)))
              ;; Case B: Parent releases both tokens (2 free) -> child dynamically bursts across freed tokens (PEAK >= 2)!
              (let-values (((st out) (jfs-run-cmd gxi ["-e" script] tmp '("GERBIL_BUILD_CORES=4"))))
                (check st => 0)
                (check (and (string-contains out "DONE=4 PEAK=") #t) => #t)
                (check (and (or (string-contains out "PEAK=2")
                                (string-contains out "PEAK=3"))
                            #t)
                       => #t)))
            #t)
          (jfs-rm-rf! tmp))))

    (test-case "nested cross-process broker-run-process obeys parent jobserver even with higher local max-cpu"
      (let* ((tmp (jfs-mk-tmp "brokerjs"))
             (gxi (path-expand "~~bin/gxi"))
             (script
              (string-append
               "(import :std/make/broker :std/sync/nursery :std/list/plist)\n"
               "(let ((b (make-resource-broker max-cpu: 4)))\n"
               "  (with-nursery\n"
               "    (lambda (n)\n"
               "      (for-each\n"
               "        (lambda (i)\n"
               "          (nursery-spawn n\n"
               "            (lambda ()\n"
               "              (broker-run-process b \"/bin/sleep\" '(\"0.12\") gxexec: #f))))\n"
               "        '(1 2 3))))\n"
               "  (displayln \"PEAK_PHYS=\" (pgetq peak-physical: (broker-stats b))))\n")))
        (unwind-protect
          (jobserver-with-root 2
            (lambda ()
              ;; Parent holds the 1 FIFO token -> child broker with max-cpu: 4 MUST stay at PEAK_PHYS=1!
              (check (jobserver-try-acquire!) => #t)
              (unwind-protect
                (let-values (((st out) (jfs-run-cmd gxi ["-e" script] tmp '("GERBIL_BUILD_CORES=4"))))
                  (check st => 0)
                  (check (and (string-contains out "PEAK_PHYS=1") #t) => #t))
                (jobserver-release!))
              ;; Parent releases the 1 FIFO token -> child broker dynamically reaches PEAK_PHYS=2!
              (let-values (((st out) (jfs-run-cmd gxi ["-e" script] tmp '("GERBIL_BUILD_CORES=4"))))
                (check st => 0)
                (check (and (string-contains out "PEAK_PHYS=2") #t) => #t)))
            #t)
          (jfs-rm-rf! tmp))))

    (test-case "gxtest cores>=3 uses shared-nothing p1 pool, propagates jobserver + dynamic cores, isolates Tier-B & unlinks FIFO"
      (let* ((tmp (jfs-mk-tmp "gxtestjs"))
             (gxtest (path-expand "~~bin/gxtest")))
        (unwind-protect
          (begin
            (for-each
             (lambda (name)
               (jfs-write-file!
                (path-expand (string-append name "-test.ss") tmp)
                (string-append
                 "(import :std/test :std/os/pid)\n"
                 "(export " name "-test)\n"
                 "(def " name "-test\n"
                 "  (test-suite \"" name "\"\n"
                 "    (test-case \"observes active jobserver and dynamic build cores\"\n"
                 "      (let ((js (getenv \"GERBIL_JOBSERVER\" #f))\n"
                 "            (bc (getenv \"GERBIL_BUILD_CORES\" #f)))\n"
                 "        (check (and (string? js) (file-exists? js)) => #t)\n"
                 "        (check bc => \"4\")\n"
                 "        (call-with-output-file \"" name ".info\"\n"
                 "          (lambda (p) (display (getpid) p) (display \" \" p) (display js p)))))))\n")))
             '("p1" "p2" "p3" "p4"))
            ;; Tier-B fresh-proc test (imports :std/os/signal)
            (jfs-write-file!
             (path-expand "sig-test.ss" tmp)
             (string-append
              "(import :std/test :std/os/pid :std/os/signal)\n"
              "(export sig-test)\n"
              "(def sig-test\n"
              "  (test-suite \"sig\"\n"
              "    (test-case \"runs in fresh isolated process\"\n"
              "      (check (fixnum? SIGTERM) => #t)\n"
              "      (call-with-output-file \"sig.info\"\n"
              "        (lambda (p) (display (getpid) p))))))\n"))
            (let-values (((st out)
                          (jfs-run-cmd gxtest
                                       ["--no-cache" "-q"
                                        "p1-test.ss" "p2-test.ss" "p3-test.ss" "p4-test.ss" "sig-test.ss"]
                                       tmp
                                       '("GERBIL_BUILD_CORES=4" "GERBIL_JOBSERVER="))))
              (check st => 0)
              (let* ((read-info (lambda (fn)
                                  (call-with-input-file (path-expand fn tmp) read-line)))
                     (p-infos (map (lambda (n) (string-split (read-info (string-append n ".info")) #\space))
                                   '("p1" "p2" "p3" "p4")))
                     (p-pids (map car p-infos))
                     (js-path (cadr (car p-infos)))
                     (sig-pid (read-info "sig.info")))
                ;; All 4 pure suites observed the SAME root jobserver FIFO
                (check (andmap (lambda (row) (equal? (cadr row) js-path)) p-infos) => #t)
                ;; Tier-B fresh-proc test got its own distinct PID (never shared a persistent worker!)
                (check (member sig-pid p-pids) => #f)
                ;; Root FIFO was cleanly unlinked on gxtest exit!
                (check (file-exists? js-path) => #f))))
          (jfs-rm-rf! tmp))))))

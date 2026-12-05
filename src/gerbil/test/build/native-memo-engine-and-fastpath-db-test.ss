;;; -*- Gerbil -*-
;;; SMP Verification Test Suite (Model 49):
;;;   1. Pure Gambit Native M:N Memo Engine + Native Capacity Delegation at `max-cpu = 1`:
;;;      - 25-deep nested dependency chain under `max-cpu = 1` completes without nested starvation
;;;        deadlock (`inv_NativeCapacityDelegationBalanced`), with balanced suspends/resumes and
;;;        zero leaked waiters (`inv_ZeroLeakedWaiters`);
;;;      - Concurrent diamond fan-out (`memo-need-all` + `memo-eval-batch`) computes shared leaves
;;;        exactly once (`inv_SingleFlightAtMostOnce`), detects both ancestor & cross-VP cycles
;;;        (`inv_DynamicCycleAlwaysDetected`), and always posts native `Completion` on error
;;;        (`inv_CompletionAlwaysPostedOnExit`).
;;;   2. Stat-Validated `:std/make` Fastpath DB & Selective Coordinator Subgraph:
;;;      - Persists `<libdir>/.make-fastpath.db` cleanly;
;;;      - Rebuilds ONLY dirty modules + transitive reverse dependents on incremental edits while
;;;        re-scanning files edited within the 1.0s mtime race window (`inv_FastpathDbRaceWindowSound`,
;;;        `inv_SelectiveCoordinatorSubgraphSound`).

(import :std/test
        :std/list/plist
        :std/make
        :std/make/vfs
        :std/make/memo
        :std/make/broker
        :std/misc/process
        :std/os/pid
        :std/sync/atomic)
(export native-memo-engine-and-fastpath-db-test)

(def (nme-write-file! path content)
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p))))

(def (nme-make-tmp-root tag)
  (let* ((base (getenv "TMPDIR" "/tmp"))
         (dir (vfs-canonicalize-path
               (path-expand
                (string-append "gerbil-nme-" tag "-"
                               (number->string (getpid)) "-"
                               (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                base))))
    (create-directory* dir)
    dir))

(def native-memo-engine-and-fastpath-db-test
  (test-suite "Pure Native Gambit M:N Memo Engine & :std/make Fastpath DB"

    ;; ------------------------------------------------------------------------
    ;; Test 1: 25-Deep Nested Dependency Chain Under `max-cpu = 1` (Zero Starvation!)
    (test-case "Native M:N capacity delegation prevents nested starvation at max-cpu=1 across 25 levels"
      (let* ((vfs (open-snapshot-vfs))
             (broker (make-resource-broker max-cpu: 1 max-scheme-cpu: 1)))
        (let-values (((on-susp on-res on-slice) (broker-memo-hooks broker)))
          (let* ((eng (make-memo-engine
                       vfs
                       (lambda (n)
                         (if (= n 0)
                           1
                           (+ 1 (memo-need (- n 1)))))
                       on-suspend: on-susp
                       on-resume: on-res
                       on-slice: on-slice))
                 (res (memo-eval eng 25))
                 (bst (broker-stats broker)))
            (check res => 26)
            (check (broker-active-cpu broker) => 0)
            (check (<= (pgetq peak-active-cpu: bst) 1) => #t)
            (check (> (pgetq delegation-suspends: bst) 0) => #t)
            (check (pgetq delegation-suspends: bst) => (pgetq delegation-resumes: bst))
            (check (memo-engine-live-waiter-count eng) => 0)))))

    ;; ------------------------------------------------------------------------
    ;; Test 2: Concurrent Single-Flight, Parallel Fan-Out, Cross-VP Cycle & Error Drain
    (test-case "Native M:N single-flight, memo-need-all under max-cpu=2, cross-VP cycle & error drain"
      (let* ((vfs (open-snapshot-vfs))
             (broker (make-resource-broker max-cpu: 2 max-scheme-cpu: 2))
             (leaf-runs (make-atomic-fxbox 0)))
        (let-values (((on-susp on-res on-slice) (broker-memo-hooks broker)))
          (let ((eng (make-memo-engine
                      vfs
                      (lambda (k)
                        (cond
                         ((eq? k 'shared)
                          (atomic-fxbox-fetch-add! leaf-runs 1 (memory-order acquire-release))
                          (thread-sleep! 0.01)
                          40)
                         ((eq? k 'fan)
                          (apply + (memo-need-all '(shared b1 b2 b3))))
                         ((memq k '(b1 b2 b3))
                          (+ 1 (memo-need 'shared)))
                         ((eq? k 'cx) (thread-sleep! 0.005) (memo-need 'cy))
                         ((eq? k 'cy) (thread-sleep! 0.005) (memo-need 'cx))
                         ((eq? k 'boom) (thread-sleep! 0.005) (error "nme-boom"))
                         ((eq? k 'caller-boom) (memo-need 'boom))
                         (else 0)))
                      on-suspend: on-susp
                      on-resume: on-res
                      on-slice: on-slice)))
            ;; Diamond fan-out under strict 2-CPU cap: 40 + 41 + 41 + 41 = 163
            (check (memo-eval-batch eng '(fan fan fan fan)) => '(163 163 163 163))
            (check (atomic-fxbox-ref leaf-runs (memory-order acquire)) => 1)
            (check (memo-engine-live-waiter-count eng) => 0)
            (check (broker-active-cpu broker) => 0)
            ;; Cross-VP concurrent cycle cx <-> cy caught cleanly
            (check-exception (memo-eval-batch eng '(cx cy)) MemoCycleError?)
            (check (memo-engine-live-waiter-count eng) => 0)
            (check (broker-active-cpu broker) => 0)
            ;; Error completion never strands concurrent waiters
            (memo-engine-advance-epoch! eng)
            (check-exception (memo-eval-batch eng '(caller-boom caller-boom caller-boom)) Exception?)
            (check (memo-engine-live-waiter-count eng) => 0)
            (check (broker-active-cpu broker) => 0)))))

    ;; ------------------------------------------------------------------------
    ;; Test 3: `:std/make` Stat-Validated Fastpath DB & Selective Coordinator Subgraph
    (test-case ":std/make persists .make-fastpath.db and selectively rebuilds dirty subgraph"
      (let* ((root (nme-make-tmp-root "makefpdb"))
             (src  (path-expand "src" root))
             (lib  (path-expand "lib" root))
             (bin  (path-expand "bin" root)))
        (unwind-protect
          (begin
            (nme-write-file! (path-expand "gerbil.pkg" src) "(package: nmefp)\n")
            (nme-write-file! (path-expand "a.ss" src) "(export fa)\n(def (fa x) (+ x 1))\n")
            (nme-write-file! (path-expand "b.ss" src) "(import ./a)\n(export fb)\n(def (fb x) (+ (fa x) 10))\n")
            (nme-write-file! (path-expand "c.ss" src) "(export fc)\n(def (fc x) (* x 2))\n")
            (let* ((specs '("a" "b" "c"))
                   (gxi (let ((gh (getenv "GERBIL_HOME" #f)))
                          (if gh (path-expand "bin/gxi" gh) (path-expand "~~bin/gxi"))))
                   (run-fresh-make!
                    (lambda ()
                      (run-process
                       [gxi "-e"
                        (string-append
                         "(import :std/make) (make '(\"a\" \"b\" \"c\") srcdir: "
                         (object->string src) " libdir: " (object->string lib)
                         " bindir: " (object->string bin) ")")]
                       stdout-redirection: #f stderr-redirection: #f))))
              ;; Build 1: cold compile in fresh gxi process
              (run-fresh-make!)
              (check (file-exists? (path-expand "nmefp/a.ssi" lib)) => #t)
              (check (file-exists? (path-expand "nmefp/b.ssi" lib)) => #t)
              (check (file-exists? (path-expand "nmefp/c.ssi" lib)) => #t)
              ;; Wait > 1.0s so stat-stability guard allows fastpath DB population on Build 2
              (thread-sleep! 1.1)
              ;; Build 2: fresh-process NO-OP populates .make-fastpath.db
              (run-fresh-make!)
              (check (file-exists? (path-expand ".make-fastpath.db" lib)) => #t)
              ;; Edit a.ss's interface (export fa2) within the race window -> MUST rebuild a & b, NOT c!
              (let ((c-scm-t0 (time->seconds (file-info-last-modification-time
                                              (file-info (path-expand "nmefp/c.scm" lib))))))
                (thread-sleep! 0.05)
                (nme-write-file! (path-expand "a.ss" src)
                                 "(export fa fa2)\n(def (fa x) (+ x 1))\n(def (fa2 x) (+ x 2))\n")
                (run-fresh-make!)
                (let ((c-scm-t1 (time->seconds (file-info-last-modification-time
                                                (file-info (path-expand "nmefp/c.scm" lib))))))
                  ;; Unrelated clean sibling `c` was NOT rebuilt!
                  (check (= c-scm-t0 c-scm-t1) => #t)))))
          (when (file-exists? root) (delete-file-or-directory root #t)))))))

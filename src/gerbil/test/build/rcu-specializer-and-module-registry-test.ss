;;; -*- Gerbil -*-
;;; Regression Tests (Model 55):
;;;   1. Lock-free RCU `__method-specializers` concurrent read+write linearizability
;;;      and immutable prior-snapshot preservation (`raw-table-copy`).
;;;   2. Lock-free RCU `__module-registry` & `__module-pkg-cache` concurrent cached
;;;      lookups and atomic `core-invalidate-module!` (zero post-invalidation ghost hits).
;;;   3. Single-source `available-perf-cores` parity across `:gerbil/compiler/base` and
;;;      `:std/make/broker`.
;;;   4. Single-source `workspace-daemon-try-port` parity & safe stale-endpoint handling.
(import :std/test
        :std/iter
        :std/os/pid
        :std/sync/nursery
        :gerbil/runtime/mop
        :gerbil/expander
        (only-in :gerbil/compiler/base available-perf-cores)
        (only-in :std/make/broker broker-host-perf-cores)
        (only-in :std/make/daemon workspace-daemon-try-port)
        (only-in :gerbil/tools/gxtest gxtest-try-daemon-port))
(export rcu-specializer-and-module-registry-test)

(def (write-file! path content)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (port) (display content port))))

(def rcu-specializer-and-module-registry-test
  (test-suite "lock-free RCU specializer & module-registry + single-source probes"
    (test-case "RCU __method-specializers supports lock-free concurrent reads and COW writes"
      (let* ((base-proc (lambda (x) x))
             (base-spec (lambda (k mt) base-proc))
             (snap-before (##vector-ref __method-specializers-cell 0)))
        (bind-specializer! base-proc base-spec)
        (let ((snap-after (##vector-ref __method-specializers-cell 0)))
          ;; COW publish creates a new table; old snapshot is untouched
          (check (eq? snap-before snap-after) => #f)
          (check (method-specializer-table-ref snap-before base-proc #f) => #f)
          (check (__lookup-method-specializer base-proc) => base-spec))
        ;; Concurrent 8-reader + 2-writer SMP stress
        (let* ((writer-procs (for/collect (i (in-range 40)) (lambda (x) (fx+ x i))))
               (writer-specs (map (lambda (p) (lambda (k mt) p)) writer-procs))
               (read-ok (make-vector 8 #f)))
          (with-nursery
           (lambda (n)
             (for (r (in-range 8))
               (nursery-spawn n
                 (lambda ()
                   (let lp ((i 0) (ok? #t))
                     (if (fx< i 4000)
                       (let ((hit (__lookup-method-specializer base-proc)))
                         (lp (fx1+ i) (and ok? (eq? hit base-spec))))
                       (vector-set! read-ok r ok?))))))
             (nursery-spawn n
               (lambda ()
                 (for-each (lambda (p s) (bind-specializer! p s))
                           (take writer-procs 20) (take writer-specs 20))))
             (nursery-spawn n
               (lambda ()
                 (for-each (lambda (p s) (bind-specializer! p s))
                           (drop writer-procs 20) (drop writer-specs 20))))))
          (for (r (in-range 8))
            (check (vector-ref read-ok r) => #t))
          ;; Every concurrently bound specializer must be visible (zero lost updates)
          (for-each
           (lambda (p s)
             (check (__lookup-method-specializer p) => s))
           writer-procs writer-specs))))

    (test-case "RCU __module-registry & __module-pkg-cache serve lock-free reads and atomic invalidation"
      (let* ((root (path-expand
                    (string-append "gerbil-rsm-modreg-"
                                   (number->string (getpid)) "-"
                                   (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                    (getenv "TMPDIR" "/tmp")))
             (pkg-file (path-expand "gerbil.pkg" root))
             (mod-file (path-expand "alpha.ss" root)))
        (create-directory* root)
        (unwind-protect
          (begin
            (write-file! pkg-file "(package: rsmprobe)\n")
            (write-file! mod-file "(export val)\n(def val 42)\n")
            ;; Import module and verify cached + pkg-cache hit
            (let ((ctx (import-module mod-file)))
              (check (module-context? ctx) => #t)
              (check (core-module-cached? mod-file) => #t)
              (check (pgetq package: (core-library-package-plist root)) => 'rsmprobe)
              ;; Concurrent SMP readers hitting lock-free __module-registry & __module-pkg-cache
              (let ((hits (make-vector 8 #f)))
                (with-nursery
                 (lambda (n)
                   (for (r (in-range 8))
                     (nursery-spawn n
                       (lambda ()
                         (let lp ((i 0) (ok? #t))
                           (if (fx< i 1500)
                             (let ((c1 (core-module-cached? mod-file))
                                   (c2 (eq? (import-module mod-file) ctx))
                                   (p1 (eq? (pgetq package: (core-library-package-plist root)) 'rsmprobe)))
                               (lp (fx1+ i) (and ok? c1 c2 p1)))
                             (vector-set! hits r ok?))))))))
                (for (r (in-range 8))
                  (check (vector-ref hits r) => #t)))
              ;; Atomic invalidation: prior snapshot stays immutable, new snapshot drops module immediately
              (let ((snap-before (##vector-ref gx#__module-registry-cell 0))
                    (nmod (path-normalize mod-file)))
                (core-invalidate-module! mod-file)
                (let ((snap-after (##vector-ref gx#__module-registry-cell 0)))
                  (check (eq? snap-before snap-after) => #f)
                  (check (and (hash-get snap-before nmod) #t) => #t)
                  (check (hash-get snap-after nmod) => #f)
                  (check (core-module-cached? mod-file) => #f)))))
          (delete-file-or-directory root #t))))

    (test-case "single-source available-perf-cores & workspace-daemon-try-port parity"
      (let ((pc (available-perf-cores)))
        (check (and (fixnum? pc) (> pc 0) (<= pc (##core-count))) => #t)
        (check (broker-host-perf-cores) => pc))
      (let* ((root (path-expand
                    (string-append "gerbil-rsm-daemon-"
                                   (number->string (getpid)) "-"
                                   (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                    (getenv "TMPDIR" "/tmp"))))
        (create-directory* root)
        (unwind-protect
          (begin
            ;; Absent endpoint -> #f
            (check (workspace-daemon-try-port root) => #f)
            (check (gxtest-try-daemon-port root) => #f)
            ;; Stale unreachable endpoint -> #f (never throws)
            (write-file! (path-expand "daemon.endpoint" root) "(gerbil-daemon-v1 999999 1 \"dead\")\n")
            (check (workspace-daemon-try-port root) => #f)
            (check (gxtest-try-daemon-port root) => #f))
          (delete-file-or-directory root #t))))))

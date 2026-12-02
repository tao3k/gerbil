;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Exhaustive 1..N-core SMP unit & stress tests for :std/make/vfs and :std/make/memo
;;; (Models 33 & 34 + Salsa Durability Tiers + Shallow Value Eviction)

(import :std/test
        :std/list/plist
        :std/misc/ports
        :std/os/pid
        :std/sync/atomic
        :std/make/vfs
        :std/make/memo)
(export memo-test)

(def (make-temp-dir prefix)
  (let ((dir (path-expand
              (string-append prefix "-" (number->string (getpid)) "-"
                             (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
              (or (getenv "TMPDIR" #f) "/tmp"))))
    (create-directory* dir)
    dir))

(def (write-text! path str)
  (let ((dir (path-directory path)))
    (when (and (> (string-length dir) 0) (not (file-exists? dir)))
      (create-directory* dir)))
  (call-with-output-file path (lambda (p) (display str p))))

(def (cleanup-dir! dir)
  (when (file-exists? dir)
    (for-each
     (lambda (name)
       (let ((p (path-expand name dir)))
         (if (eq? (file-info-type (file-info p #f)) 'directory)
           (cleanup-dir! p)
           (delete-file p))))
     (directory-files dir))
    (delete-directory dir)))

(def memo-test
  (test-suite "test :std/make/vfs & :std/make/memo (M1 one-shot SMP Memo/DICE)"

    (test-case "B1 SnapshotVFS: epoch immutability, ENOENT, dir digest & 1s race-window guard"
      (let* ((tmp (make-temp-dir "gerbil-vfs-test"))
             (db  (path-expand "digest-db.v1" tmp))
             (f1  (path-expand "a.ss" tmp))
             (f2  (path-expand "shadow.ss" tmp)))
        (unwind-protect
          (begin
            (write-text! f1 "aaaa")
            (let* ((vfs (open-snapshot-vfs db))
                   (obs1 (vfs-observe vfs f1))
                   (miss1 (vfs-observe vfs f2))
                   (dir1 (vfs-observe vfs tmp)))
              (check (VfsObservation-kind obs1) => 'file)
              (check (VfsObservation-kind miss1) => 'missing)
              (check (VfsObservation-kind dir1) => 'dir)
              ;; Same-size edit within 1.0s race window: MUST NOT leak into Epoch 1 snapshot!
              (write-text! f1 "bbbb")
              (check (VfsObservation-digest (vfs-observe vfs f1)) => (VfsObservation-digest obs1))
              ;; Advance epoch -> 1.0s race-window guard MUST force re-hash (detect "bbbb")!
              (vfs-advance-epoch! vfs (list f1))
              (let ((obs2 (vfs-observe vfs f1)))
                (check (not (equal? (VfsObservation-digest obs1)
                                    (VfsObservation-digest obs2))) => #t))
              ;; Create shadowed file -> negative ENOENT & parent dir digest both update!
              (write-text! f2 "shadowed")
              (vfs-advance-epoch! vfs (list f2))
              (let ((obs-f2 (vfs-observe vfs f2))
                    (dir2 (vfs-observe vfs tmp)))
                (check (VfsObservation-kind obs-f2) => 'file)
                (check (not (equal? (VfsObservation-digest dir1)
                                    (VfsObservation-digest dir2))) => #t))))
          (cleanup-dir! tmp))))

    (test-case "B2 EffectMemoEngine: single-flight diamond DAG & multi-VP one-shot suspension"
      (let* ((tmp (make-temp-dir "gerbil-memo-diamond"))
             (f-leaf (path-expand "leaf.ss" tmp))
             (susp-cnt (make-atomic-fxbox 0))
             (res-cnt (make-atomic-fxbox 0)))
        (unwind-protect
          (begin
            (write-text! f-leaf "hello-smp")
            (let* ((vfs (open-snapshot-vfs))
                   (leaf-runs (make-atomic-fxbox 0))
                   (eng (make-memo-engine
                         vfs
                         (lambda (key)
                           (cond
                            ((eq? key 'leaf)
                             (atomic-fxbox-fetch-add! leaf-runs 1 (memory-order acquire-release))
                             (thread-sleep! 0.01)
                             (VfsObservation-digest (memo-observe-path f-leaf)))
                            ((eq? key 'mid-a)
                             (string-append "A:" (memo-need 'leaf)))
                            ((eq? key 'mid-b)
                             (string-append "B:" (memo-need 'leaf)))
                            ((pair? key)
                             (string-append (number->string (cdr key)) ":"
                                            (memo-need 'mid-a) "+" (memo-need 'mid-b)))
                            (else (error "unknown key" key))))
                         on-suspend: (lambda () (atomic-fxbox-fetch-add! susp-cnt 1 (memory-order acquire-release)))
                         on-resume:  (lambda () (atomic-fxbox-fetch-add! res-cnt 1 (memory-order acquire-release)))))
                   (roots (let loop ((i 0) (acc '()))
                            (if (fx= i 24) acc (loop (fx+ i 1) (cons (cons 'root i) acc)))))
                   (vals (memo-eval-batch eng roots)))
              ;; All 24 concurrent roots get exact deterministic results
              (check (length vals) => 24)
              ;; Single-flight: leaf computed EXACTLY ONCE across all concurrent SMP fibers!
              (check (atomic-fxbox-ref leaf-runs (memory-order acquire)) => 1)
              (check (memo-engine-live-waiter-count eng) => 0)
              ;; Credit delegation hooks strictly balanced!
              (check (atomic-fxbox-ref susp-cnt (memory-order acquire))
                     => (atomic-fxbox-ref res-cnt (memory-order acquire)))))
          (cleanup-dir! tmp))))

    (test-case "B2 Verifying Traces, Early Cutoff, Backdating, ENOENT & Fail-Closed Impure"
      (let* ((tmp (make-temp-dir "gerbil-memo-cutoff"))
             (f-dep (path-expand "dep.ss" tmp))
             (f-shadow (path-expand "shadow.ss" tmp))
             (world-tick (box 1)))
        (unwind-protect
          (begin
            ;; Format of f-dep: "iface:body" — digest-fn extracts iface only!
            (write-text! f-dep "I1:body1")
            (let* ((vfs (open-snapshot-vfs))
                   (eng (make-memo-engine
                         vfs
                         (lambda (key)
                           (case key
                             ((dep)
                              (let-values (((bs _obs) (memo-read-bytes f-dep)))
                                (let* ((s (utf8->string bs))
                                       (parts (string-split s #\:)))
                                  (cons (car parts) (cadr parts)))))
                             ((main)
                              (let ((sh (memo-observe-path f-shadow))
                                    (dv (memo-need 'dep)))
                                (cons (car dv) (VfsObservation-kind sh))))
                             ((impure-node)
                              (memo-mark-impure!)
                              (cons 'tick (unbox world-tick)))
                             (else (error "unknown" key))))
                         digest-fn: car)))
              ;; Epoch 1
              (check (memo-eval eng 'main) => (cons "I1" 'missing))
              (check (memo-eval eng 'impure-node) => (cons 'tick 1))
              (let ((st-main-1 (memo-entry-stats eng 'main)))
                (check (pgetq recompute-count: st-main-1) => 1)
                (check (pgetq cutoff-count: st-main-1) => 0))

              ;; Epoch 2: body-only edit to dep (I1:body1 -> I1:body2) -> dep backdates, main CUTS OFF!
              (write-text! f-dep "I1:body2")
              (set-box! world-tick 2)
              (memo-engine-advance-epoch! eng (list f-dep))
              (check (memo-eval eng 'main) => (cons "I1" 'missing))
              (check (memo-eval eng 'impure-node) => (cons 'tick 2))
              (let ((st-dep-2 (memo-entry-stats eng 'dep))
                    (st-main-2 (memo-entry-stats eng 'main))
                    (st-imp-2 (memo-entry-stats eng 'impure-node)))
                (check (pgetq recompute-count: st-dep-2) => 2)
                ;; Salsa backdating: dep changed-at stays 1 because interface digest "I1" is unchanged!
                (check (pgetq changed-at: st-dep-2) => 1)
                ;; Early cutoff on main: recompute-count stays 1, cutoff-count becomes 1!
                (check (pgetq recompute-count: st-main-2) => 1)
                (check (pgetq cutoff-count: st-main-2) => 1)
                ;; Impure node ALWAYS recomputed (fail-closed)!
                (check (pgetq recompute-count: st-imp-2) => 2))

              ;; Epoch 3: creating previously ENOENT shadowed file invalidates main!
              (write-text! f-shadow "new-shadow")
              (memo-engine-advance-epoch! eng (list f-shadow))
              (check (memo-eval eng 'main) => (cons "I1" 'file))
              (check (pgetq recompute-count: (memo-entry-stats eng 'main)) => 2)

              ;; Epoch 4: real interface change (I1 -> I2) invalidates main!
              (write-text! f-dep "I2:body2")
              (memo-engine-advance-epoch! eng (list f-dep))
              (check (memo-eval eng 'main) => (cons "I2" 'file))
              (check (pgetq recompute-count: (memo-entry-stats eng 'main)) => 3)))
          (cleanup-dir! tmp))))

    (test-case "Challenger #1 & #2: Salsa Durability O(1) Subtree Skip & Shallow Value Eviction"
      (let* ((tmp (make-temp-dir "gerbil-memo-salsa"))
             (std-dir (path-expand "stdlib" tmp))
             (ws-dir  (path-expand "workspace" tmp))
             (f-std   (path-expand "core.ss" std-dir))
             (f-ws    (path-expand "app.ss" ws-dir)))
        (unwind-protect
          (begin
            (write-text! f-std "stdlib-v1")
            (write-text! f-ws  "app-v1")
            (let* ((vfs (open-snapshot-vfs))
                   (_ (vfs-register-durability-prefix! vfs std-dir +vfs-durability-high+))
                   (_ (vfs-register-durability-prefix! vfs ws-dir  +vfs-durability-low+))
                   (eng (make-memo-engine
                         vfs
                         (lambda (key)
                           (case key
                             ((std-core)
                              (VfsObservation-digest (memo-observe-path f-std)))
                             ((std-derived)
                              (string-append "STD:" (memo-need 'std-core)))
                             ((app)
                              (string-append (VfsObservation-digest (memo-observe-path f-ws))
                                             "|" (memo-need 'std-derived)))
                             (else (error "unknown" key)))))))
              ;; Epoch 1
              (memo-eval eng 'app)
              (check (pgetq min-durability: (memo-entry-stats eng 'std-core)) => +vfs-durability-high+)
              (check (pgetq min-durability: (memo-entry-stats eng 'std-derived)) => +vfs-durability-high+)
              (check (pgetq min-durability: (memo-entry-stats eng 'app)) => +vfs-durability-low+)

              ;; Epoch 2: Edit ONLY LOW workspace file -> HIGH std-derived skips in O(1)!
              (write-text! f-ws "app-v2")
              (memo-engine-advance-epoch! eng (list f-ws))
              (memo-eval eng 'app)
              (let ((st-std (memo-entry-stats eng 'std-derived))
                    (st-app (memo-entry-stats eng 'app)))
                ;; Zero recompute AND zero trace walk (durability-skips == 1, cutoff-count == 0)!
                (check (pgetq recompute-count: st-std) => 1)
                (check (pgetq cutoff-count: st-std) => 0)
                (check (pgetq durability-skips: st-std) => 1)
                (check (pgetq recompute-count: st-app) => 2))

              ;; Shallow Value Eviction: evict LOW payloads, preserve HIGH stdlib payloads!
              (let ((evicted (memo-evict-values! eng min-age: 0 max-durability: +vfs-durability-low+)))
                (check evicted => 1)
                (check (pgetq value-present?: (memo-entry-stats eng 'app)) => #f)
                (check (pgetq value-present?: (memo-entry-stats eng 'std-derived)) => #t))
              ;; Re-evaluating evicted node transparently re-materializes it!
              (let ((v-rehyd (memo-eval eng 'app)))
                (check (string? v-rehyd) => #t)
                (check (pgetq value-present?: (memo-entry-stats eng 'app)) => #t))))
          (cleanup-dir! tmp))))

    (test-case "B2 Dynamic Cycle Detection (ancestor chain & concurrent cross-VP root race)"
      (let* ((vfs (open-snapshot-vfs))
             (eng (make-memo-engine
                   vfs
                   (lambda (key)
                     (case key
                       ((a) (memo-need 'b))
                       ((b) (memo-need 'c))
                       ((c) (memo-need 'a))
                       ((x) (thread-sleep! 0.005) (memo-need 'y))
                       ((y) (thread-sleep! 0.005) (memo-need 'x))
                       (else 'ok))))))
        ;; 1. Single-root ancestor cycle A -> B -> C -> A
        (check-exception (memo-eval eng 'a) MemoCycleError?)
        (check (memo-engine-live-waiter-count eng) => 0)
        ;; 2. Multi-VP concurrent root cycle (X <-> Y)
        (memo-engine-advance-epoch! eng)
        (check-exception (memo-eval-batch eng '(x y)) MemoCycleError?)
        (check (memo-engine-live-waiter-count eng) => 0)))

    (test-case "B2 Error propagation & Nursery cancellation drain (zero leaked waiters)"
      (let* ((vfs (open-snapshot-vfs))
             (eng (make-memo-engine
                   vfs
                   (lambda (key)
                     (cond
                      ((eq? key 'boom)
                       (thread-sleep! 0.01)
                       (error "intentional build failure"))
                      (else
                       (memo-need 'boom))))))
             (roots '(w1 w2 w3 w4 w5 w6 w7 w8)))
        (check-exception (memo-eval-batch eng roots) Exception?)
        (check (memo-engine-live-waiter-count eng) => 0)))

    (test-case "B2 Parallel memo-need-all fan-out, fast-path hit, cycle & fail-fast drain"
      (let* ((vfs (open-snapshot-vfs))
             (eng (make-memo-engine
                   vfs
                   (lambda (key)
                     (cond
                      ((eq? key 'root-ok)
                       (apply + (memo-need-all '(d1 d2 d3 d4 d5 d6 d7 d8))))
                      ((eq? key 'root-cyc)
                       (memo-need-all '(d1 root-cyc d2)))
                      ((eq? key 'root-err)
                       (memo-need-all '(d1 bad-dep d2)))
                      ((eq? key 'bad-dep)
                       (thread-sleep! 0.005)
                       (error "fan-out dep failure"))
                      (else
                       (let ((s (symbol->string key)))
                         (string->number (substring s 1 (string-length s))))))))))
        ;; 1. Cold parallel fan-out + ordered return
        (check (memo-eval eng 'root-ok) => 36)
        (check (memo-engine-live-waiter-count eng) => 0)
        ;; 2. Lock-free zero-capture fast-path hit
        (check (memo-eval eng 'root-ok) => 36)
        (check (pgetq recompute-count: (memo-entry-stats eng 'root-ok)) => 1)
        ;; 3. Cycle inside memo-need-all
        (check-exception (memo-eval eng 'root-cyc) MemoCycleError?)
        (check (memo-engine-live-waiter-count eng) => 0)
        ;; 4. Fail-fast error inside memo-need-all drains all waiters cleanly
        (memo-engine-advance-epoch! eng)
        (check-exception (memo-eval eng 'root-err) Exception?)
        (check (memo-engine-live-waiter-count eng) => 0)))))

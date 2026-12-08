;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Gate 3 integration tests for Phase 2 Event-Driven Cross-Agent DRR +
;;; Memory-Weighted Host Resource Coordinator (:std/make/host-scheduler):
;;;   1. Self-token floor (`inv_DeadlockFreeSelfTokenFloor`) under full saturation;
;;;   2. Strict DRR anti-starvation & interactive `'test` tie-break (`inv_BoundedOvertakeNoConvoyStarvation`);
;;;   3. Memory-weighted `(CPU_CAP, MEM_CAP)` backpressure (`inv_CpuAndMemoryWithinBudget`);
;;;   4. Kernel `POLLHUP` atomic reclamation on `SIGKILL` (`inv_CrashReclaimsResourcesAtomically`);
;;;   5. Coordinator crash fail-open (`inv_BrokerFailOpenNoHang`) + mixed 4-agent Broker + gxtest stress.

(import :std/test
        :std/io
        :std/io/tempfile
        :std/make/broker
        :std/make/host-scheduler
        :std/make/memo
        :std/make/vfs
        :std/os/pid
        :std/os/process
        :std/os/zygote)

(export host-scheduler-drr-and-backpressure-test)

(def (write-text-file path content)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (p) (display content p))))

(def (with-isolated-host-scheduler cpu-cap mem-cap thunk)
  (let* ((pid (number->string (getpid)))
         (seq (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
         (sock (string-append "/tmp/ghs-t-" pid "-" seq ".sock"))
         (lock (string-append sock ".lock"))
         (orig-sock (getenv "GERBIL_HOST_SCHED_SOCK" #f))
         (orig-cores (getenv "GERBIL_HOST_CORES" #f))
         (orig-mem (getenv "GERBIL_HOST_MEM_MB" #f))
         (orig-en (getenv "GERBIL_HOST_SCHEDULER" #f)))
    (unwind-protect
      (begin
        (setenv "GERBIL_HOST_SCHED_SOCK" sock)
        (setenv "GERBIL_HOST_CORES" (number->string cpu-cap))
        (setenv "GERBIL_HOST_MEM_MB" (number->string mem-cap))
        (setenv "GERBIL_HOST_SCHEDULER" "1")
        (thunk sock lock))
      (begin
        (with-catch void (lambda () (host-scheduler-shutdown!)))
        (with-catch void (lambda () (when (file-exists? sock) (delete-file sock))))
        (with-catch void (lambda () (when (file-exists? lock) (delete-file lock))))
        (if orig-sock (setenv "GERBIL_HOST_SCHED_SOCK" orig-sock) (setenv "GERBIL_HOST_SCHED_SOCK"))
        (if orig-cores (setenv "GERBIL_HOST_CORES" orig-cores) (setenv "GERBIL_HOST_CORES"))
        (if orig-mem (setenv "GERBIL_HOST_MEM_MB" orig-mem) (setenv "GERBIL_HOST_MEM_MB"))
        (if orig-en (setenv "GERBIL_HOST_SCHEDULER" orig-en) (setenv "GERBIL_HOST_SCHEDULER"))))))

(def (spawn-cmd prog args env-extras)
  (let* ((base-env (get-environment-variables))
         (override-keys (map car env-extras))
         (filtered (filter (lambda (kv) (not (member (car kv) override-keys))) base-env))
         (env-list (append
                    (map (lambda (kv) (string-append (car kv) "=" (cdr kv))) filtered)
                    (map (lambda (kv) (string-append (car kv) "=" (cdr kv))) env-extras))))
    (start-process! prog (cons prog args)
      environment: env-list
      gxexec: #t
      stdin-redirection: #f
      stderr-to-stdout: #t)))

(def (wait-cmd child)
  (using (c child : Process)
    (unwind-protect!
      (let ((out (with-buffered-reader (reader (c.stdout))
                   (let ((acc (open-output-u8vector)))
                     (let lp ()
                       (let ((b (reader.read-u8)))
                         (if (eof-object? b)
                           (utf8->string (get-output-u8vector acc))
                           (begin (write-u8 b acc) (lp)))))))))
        (using (res (c.wait) : ProcessExit)
          (values (if res.signal (+ 128 res.signal) res.code) out)))
      (c.close))))

(def host-scheduler-drr-and-backpressure-test
  (test-suite "Phase 2 Event-Driven Cross-Agent DRR Host Resource Coordinator"

    (test-case "self-token floor grants immediately under CPU/MEM saturation and enforces RAM backpressure"
      (when (zygote-supported?)
        (with-isolated-host-scheduler 2 300
          (lambda (_sock _lock)
            ;; Agent 1001 takes self-token (cpu=1, mem=200)
            (let ((l1 (host-scheduler-acquire! 0 class: 'build mem-mb: 200 agent-id: 1001)))
              (check (vector? l1) => #t)
              (unwind-protect
                (let ((p1 (host-scheduler-ping)))
                  (check (and (pair? p1) (eq? (car p1) 'pong)) => #t)
                  (check (list-ref p1 2) => 2)   ;; cpu-cap
                  (check (list-ref p1 3) => 300) ;; mem-cap
                  (check (list-ref p1 4) => 1)   ;; used-cpu
                  (check (list-ref p1 5) => 200) ;; used-mem
                  ;; Light extra test slot fits (cpu 1->2 <= 2, mem 200+100=300 <= 300)
                  (let ((l2 (host-scheduler-acquire! 1 class: 'test mem-mb: 100 agent-id: 1002)))
                    (check (vector? l2) => #t)
                    (unwind-protect
                      (begin
                        ;; Even while CPU=2/2 and MEM=300/300 are 100% saturated,
                        ;; Agent 1003's self-token (slot 0) MUST grant immediately (zero deadlock!)
                        (let ((l3 (host-scheduler-acquire! 0 class: 'build mem-mb: 200 agent-id: 1003)))
                          (check (vector? l3) => #t)
                          (host-scheduler-release! l3)))
                      (host-scheduler-release! l2))))
                (host-scheduler-release! l1)))
            ;; Wait briefly for release write to be processed, then verify 0 active CPU & RAM
            (thread-sleep! 0.02)
            (let ((p-end (host-scheduler-ping)))
              (check (list-ref p-end 4) => 0)
              (check (list-ref p-end 5) => 0))))))

    (test-case "DRR fair queuing prevents heavy builder convoy from starving interactive gxtest"
      (when (zygote-supported?)
        (with-isolated-host-scheduler 2 1000
          (lambda (_sock _lock)
            ;; Heavy builder 2001 builds up serviceCount=2 via two quick extra grants
            (let ((w1 (host-scheduler-acquire! 1 class: 'build mem-mb: 100 agent-id: 2001)))
              (host-scheduler-release! w1))
            (let ((w2 (host-scheduler-acquire! 1 class: 'build mem-mb: 100 agent-id: 2001)))
              (host-scheduler-release! w2))
            ;; Occupy both host slots now
            (let ((hold1 (host-scheduler-acquire! 0 class: 'build mem-mb: 100 agent-id: 2001))
                  (hold2 (host-scheduler-acquire! 1 class: 'build mem-mb: 100 agent-id: 2001)))
              (unwind-protect
                (let ((order-mx (make-mutex 'drr-order))
                      (grant-order []))
                  (def (record-win! who)
                    (with-lock order-mx
                      (lambda () (set! grant-order (append grant-order (list who))))))
                  ;; Queue BOTH heavy builder 2001 (high serviceCount) AND interactive test 2002 (low serviceCount)
                  (let ((th-heavy
                         (thread-start!
                          (make-thread
                           (lambda ()
                             (let ((l (host-scheduler-acquire! 1 class: 'build mem-mb: 100 agent-id: 2001)))
                               (record-win! 'heavy-builder)
                               (thread-sleep! 0.02)
                               (host-scheduler-release! l))))))
                        (th-test
                         (thread-start!
                          (make-thread
                           (lambda ()
                             (let ((l (host-scheduler-acquire! 1 class: 'test mem-mb: 100 agent-id: 2002)))
                               (record-win! 'interactive-test)
                               (thread-sleep! 0.02)
                               (host-scheduler-release! l)))))))
                    ;; Wait until coordinator sees both waiters queued
                    (let wait-q ((n 0))
                      (let ((p (host-scheduler-ping)))
                        (when (and p (fx< (list-ref p 7) 2) (fx< n 100))
                          (thread-sleep! 0.005)
                          (wait-q (fx1+ n)))))
                    ;; Release 1 slot: DRR MUST grant interactive-test FIRST!
                    (host-scheduler-release! hold2)
                    (set! hold2 #f)
                    (thread-sleep! 0.06)
                    ;; Release remaining slot so heavy builder also completes
                    (host-scheduler-release! hold1)
                    (set! hold1 #f)
                    (thread-join! th-test)
                    (thread-join! th-heavy)
                    (check (car grant-order) => 'interactive-test)
                    (check (length grant-order) => 2)))
                (begin
                  (when hold2 (host-scheduler-release! hold2))
                  (when hold1 (host-scheduler-release! hold1)))))))))

    (test-case "memory-weighted backpressure blocks heavy extra job while admitting light test job"
      (when (zygote-supported?)
        (with-isolated-host-scheduler 4 300
          (lambda (_sock _lock)
            ;; Hold 1 heavy job using 200 MB of 300 MB budget (3 CPU cores still free!)
            (let ((h1 (host-scheduler-acquire! 0 class: 'build mem-mb: 200 agent-id: 3001)))
              (unwind-protect
                (let ((heavy2-done? #f))
                  ;; Heavy extra request needing 200 MB (200+200=400 > 300) MUST wait!
                  (let ((th-h2
                         (thread-start!
                          (make-thread
                           (lambda ()
                             (let ((l (host-scheduler-acquire! 1 class: 'build mem-mb: 200 agent-id: 3002)))
                               (set! heavy2-done? #t)
                               (host-scheduler-release! l)))))))
                    (thread-sleep! 0.04)
                    (check heavy2-done? => #f)
                    ;; Light test job needing 100 MB (200+100=300 <= 300) MUST be admitted immediately!
                    (let ((lt (host-scheduler-acquire! 1 class: 'test mem-mb: 100 agent-id: 3003)))
                      (check (vector? lt) => #t)
                      (host-scheduler-release! lt))
                    (check heavy2-done? => #f)
                    ;; Now release h1 (200 MB freed) -> heavy2 MUST wake and complete immediately!
                    (host-scheduler-release! h1)
                    (set! h1 #f)
                    (thread-join! th-h2)
                    (check heavy2-done? => #t)))
                (when h1 (host-scheduler-release! h1))))))))

    (test-case "SIGKILL of slot-holding agent triggers kernel POLLHUP reclamation and wakes waiting sibling"
      (when (zygote-supported?)
        (with-isolated-host-scheduler 2 1000
          (lambda (sock _lock)
            (call-with-temporary-directory "hs-kill-"
              (lambda (dir)
                ;; Ensure coordinator is booted
                (let ((warm (host-scheduler-acquire! 0 class: 'test mem-mb: 64)))
                  (host-scheduler-release! warm))
                (let* ((ready-f (path-expand "ready" dir))
                       (gxi (path-expand "~~bin/gxi"))
                       (expr
                        (string-append
                         "(let ((l1 (host-scheduler-acquire! 0 class: 'build mem-mb: 200)) "
                         "      (l2 (host-scheduler-acquire! 1 class: 'build mem-mb: 200))) "
                         "  (when (and l1 l2) "
                         "    (call-with-output-file [path: " (object->string ready-f) " create: 'maybe truncate: #t] (lambda (p) (display 1 p))) "
                         "    (thread-sleep! 30.0)))")))
                  (using (victim (spawn-cmd gxi ["-e" "(import :std/make/host-scheduler)" "-e" expr]
                                   (list (cons "GERBIL_HOST_SCHED_SOCK" sock)
                                         (cons "GERBIL_HOST_CORES" "2")
                                         (cons "GERBIL_HOST_MEM_MB" "1000"))) : Process)
                    (unwind-protect!
                      (begin
                        (let wait-r ((n 0))
                          (when (and (not (file-exists? ready-f)) (fx< n 200))
                            (thread-sleep! 0.01)
                            (wait-r (fx1+ n))))
                        (check (file-exists? ready-f) => #t)
                        (let ((p-busy (host-scheduler-ping)))
                          (check (list-ref p-busy 4) => 2)
                          (check (list-ref p-busy 5) => 400))
                        ;; Queue a sibling waiter that blocks while victim holds all 2 slots
                        (let* ((woke? #f)
                               (th-sib
                                (thread-start!
                                 (make-thread
                                  (lambda ()
                                    (let ((l (host-scheduler-acquire! 1 class: 'test mem-mb: 64 agent-id: 4002)))
                                      (set! woke? (vector? l))
                                      (when l (host-scheduler-release! l))))))))
                          (thread-sleep! 0.03)
                          (check woke? => #f)
                          ;; SIGKILL victim -> OS kernel closes AF_UNIX fds -> POLLHUP reclaims 2 slots & wakes sibling!
                          (zygote-kill-pid! (victim.pid) 9)
                          (victim.wait)
                          (thread-join! th-sib)
                          (check woke? => #t)
                          (thread-sleep! 0.02)
                          (let ((p-clean (host-scheduler-ping)))
                            (check (list-ref p-clean 4) => 0)
                            (check (list-ref p-clean 5) => 0))))
                      (victim.close))))))))))

    (test-case "coordinator crash fails open without hanging, and mixed 4-agent Broker + gxtest run cleanly"
      (when (zygote-supported?)
        (with-isolated-host-scheduler 2 2048
          (lambda (sock _lock)
            ;; 1. Coordinator crash mid-wait MUST fail open (zero hang!)
            (let ((h1 (host-scheduler-acquire! 0 class: 'build mem-mb: 100 agent-id: 5001))
                  (h2 (host-scheduler-acquire! 1 class: 'build mem-mb: 100 agent-id: 5001)))
              (let ((th-waiter
                     (thread-start!
                      (make-thread
                       (lambda ()
                         (host-scheduler-with-slot 1 (lambda () 'completed-after-crash)
                                                   class: 'test mem-mb: 64 agent-id: 5002))))))
                (thread-sleep! 0.03)
                ;; Kill coordinator daemon directly!
                (let ((p (host-scheduler-ping)))
                  (when (and p (fixnum? (list-ref p 1)))
                    (zygote-kill-pid! (list-ref p 1) 9)))
                (check (thread-join! th-waiter) => 'completed-after-crash)
                (host-scheduler-release! h1)
                (host-scheduler-release! h2)))
            ;; 2. Mixed 4-agent stress: 2 concurrent SMPResourceBroker builders + 2 concurrent gxtest processes
            (call-with-temporary-directory "hs-mix-"
              (lambda (dir)
                (let* ((t-ss (path-expand "mix-test.ss" dir))
                       (gxtest (path-expand "~~bin/gxtest")))
                  (write-text-file t-ss
                    "(import :std/test)\n(export mix-test)\n(def mix-test (test-suite \"m\" (test-case \"ok\" (thread-sleep! 0.02) (check (+ 2 2) => 4))))\n")
                  (let* ((b1 (make-resource-broker max-cpu: 2))
                         (b2 (make-resource-broker max-cpu: 2))
                         (run-builder
                          (lambda (br)
                            (let ((t1 (thread-start! (make-thread (lambda () (broker-with-credit br (lambda () (thread-sleep! 0.03) 'ok) mem-mb: 128 tier: 'cc)))))
                                  (t2 (thread-start! (make-thread (lambda () (broker-with-credit br (lambda () (thread-sleep! 0.03) 'ok) mem-mb: 128 tier: 'gsc))))))
                              (and (eq? (thread-join! t1) 'ok)
                                   (eq? (thread-join! t2) 'ok)))))
                         (th-b1 (thread-start! (make-thread (lambda () (run-builder b1)))))
                         (th-b2 (thread-start! (make-thread (lambda () (run-builder b2)))))
                         (gp1 (path-expand "gp1" dir))
                         (gp2 (path-expand "gp2" dir)))
                    (create-directory* gp1)
                    (create-directory* gp2)
                    (let ((c1 (spawn-cmd gxtest ["--no-cache" "--no-zygote" "--isolate" "--parallel" "2" t-ss t-ss]
                                         (list (cons "GERBIL_PATH" gp1)
                                               (cons "GAMBOPT" "p1")
                                               (cons "GERBIL_HOST_SCHED_SOCK" sock)
                                               (cons "GERBIL_HOST_CORES" "2")
                                               (cons "GERBIL_HOST_MEM_MB" "2048"))))
                          (c2 (spawn-cmd gxtest ["--no-cache" "--no-zygote" "--isolate" "--parallel" "2" t-ss t-ss]
                                         (list (cons "GERBIL_PATH" gp2)
                                               (cons "GAMBOPT" "p1")
                                               (cons "GERBIL_HOST_SCHED_SOCK" sock)
                                               (cons "GERBIL_HOST_CORES" "2")
                                               (cons "GERBIL_HOST_MEM_MB" "2048")))))
                      (check (thread-join! th-b1) => #t)
                      (check (thread-join! th-b2) => #t)
                      (let-values (((rc1 _o1) (wait-cmd c1)))
                        (check rc1 => 0))
                      (let-values (((rc2 _o2) (wait-cmd c2)))
                        (check rc2 => 0))
                      (thread-sleep! 0.03)
                      (let ((p-fin (host-scheduler-ping)))
                        (when p-fin
                          (check (list-ref p-fin 4) => 0)
                          (check (list-ref p-fin 5) => 0))))))))))))

      (test-case "Dynamic self-token promotion prevents nested Memo DAG deadlock under saturated host scheduler"
        (with-isolated-host-scheduler 2 2048
          (lambda (_sock _lock)
            ;; External sibling agent saturates all 2 CPU slots of the host scheduler
            (let ((ext1 (host-scheduler-acquire! 0 class: 'test mem-mb: 128 agent-id: 9001))
                  (ext2 (host-scheduler-acquire! 1 class: 'test mem-mb: 128 agent-id: 9001)))
              (unwind-protect
                (begin
                  (check (vector? ext1) => #t)
                  (check (vector? ext2) => #t)
                  ;; Run a 6-root depth-3 nested Memo DAG via `broker-memo-hooks` inside our process:
                  ;; without dynamic self-token promotion, suspending Thread A while Thread B is queued
                  ;; behind `ext1`/`ext2` (`used-cpu == 2`) would deadlock permanently!
                  (let*-values (((broker) (make-resource-broker max-cpu: 2))
                                ((on-susp on-res on-slice) (broker-memo-hooks broker)))
                    (let* ((vfs (open-snapshot-vfs))
                           (eng (make-memo-engine
                                 vfs
                                 (lambda (key)
                                   (let ((depth (car key)) (idx (cdr key)))
                                     (if (fx<= depth 0)
                                       (begin (thread-sleep! 0.002) (fx+ idx 1))
                                       (let ((cs (memo-need-all
                                                  (list (cons (fx- depth 1) idx)
                                                        (cons (fx- depth 1) (fxmodulo (fx+ idx 1) 6))))))
                                         (fx+ (car cs) (cadr cs))))))
                                 on-suspend: on-susp
                                 on-resume: on-res
                                 on-slice: on-slice))
                           (roots (let lp ((i 0) (acc '()))
                                    (if (fx= i 6) acc (lp (fx+ i 1) (cons (cons 3 i) acc)))))
                           (vals (memo-eval-batch eng roots)))
                      (check (length vals) => 6)
                      (check (andmap (lambda (v) (and (fixnum? v) (fx> v 0))) vals) => #t)
                      (check (broker-active-cpu broker) => 0))))
                (begin
                  (when ext2 (host-scheduler-release! ext2))
                  (when ext1 (host-scheduler-release! ext1))))))))))

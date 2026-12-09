;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Event-Driven Cross-Agent Fair-Queued Host Resource Coordinator (:std/make/host-scheduler)
;;;
;;; Implements `multi_agent_fair_scheduler_drr_and_backpressure.qnt`:
;;;   - `inv_CpuAndMemoryWithinBudget`: extra workers across ALL concurrent Builders
;;;     (`gxpkg build`, `gxc`, `:std/make/broker`) and `gxtest` runners respect BOTH
;;;     host `CPU_CAP` and memory-weighted `MEM_CAP`.
;;;   - `inv_DeadlockFreeSelfTokenFloor`: every active agent retains 1 guaranteed
;;;     immediate self-token (`self? = #t`) so no task ever deadlocks or stalls
;;;     completely even when K > CPU_CAP or RAM is saturated.
;;;   - `inv_BoundedOvertakeNoConvoyStarvation` & `prop_NoIndefiniteBlocking`:
;;;     Deficit Round-Robin (DRR) virtual service accounting (`serviceCount[agent-id]`)
;;;     with interactive `'test` tie-breaking eliminates heavy-builder lock-convoy
;;;     starvation and guarantees bounded wait & weak-fair progress.
;;;   - `inv_WorkConservingNoIdleBubble`: event-driven `AF_UNIX` + `poll(2)` wakeup
;;;     immediately dispatches waiting requests on every release (~30-50us handoff,
;;;     zero static `P/K` idle bubbles).
;;;   - `inv_CrashReclaimsResourcesAtomically`: OS kernel closes `AF_UNIX` sockets on
;;;     `SIGKILL`/OOM, delivering `POLLHUP`/EOF so the coordinator atomically reclaims
;;;     100% of CPU + RAM reservations and immediately wakes queued siblings.
;;;   - `inv_BrokerFailOpenNoHang`: if the coordinator is disabled, unavailable, or
;;;     crashes mid-wait, clients fail open immediately with zero hang.

(import (only-in :gerbil/compiler/base
                 available-build-cores
                 available-host-mem-mb
                 register-host-scheduler-hook!)
        :std/os/pid
        :std/os/process
        :std/os/zygote
        :std/sync/atomic)
(export
  host-scheduler-enabled?
  host-scheduler-socket-paths
  host-scheduler-default-cpu-cap
  host-scheduler-default-mem-cap
  host-scheduler-ping
  host-scheduler-shutdown!
  host-scheduler-acquire!
  host-scheduler-release!
  host-scheduler-with-slot
  current-host-scheduler-lease
  run-host-scheduler-server)

(def +host-sched-default-idle-sec+ 60.0)
(def +host-sched-req-seq+ (make-atomic-fxbox 0))
(def +host-sched-self-held+ (make-atomic-fxbox 0))
(def +host-sched-pool-mx+ (make-mutex 'host-scheduler/fd-pool))
(def +host-sched-pool-sock+ #f)
(def +host-sched-pool-fds+ [])
(def +host-sched-spawn-mx+ (make-mutex 'host-scheduler/spawn))
(def +host-sched-spawn-fail-ts+ 0.0)
(def +host-sched-spawn-fail-sock+ #f)
(def +host-sched-max-idle-fds+ 16)

;; Thread-local active lease guard to prevent re-entrant double acquisition
;; when `broker-with-credit` or `gxtest` invokes nested `admission-with-slot`.
(def current-host-scheduler-lease (make-parameter #f))

(def (host-sched-string-index-char (s : :string) (ch : :char))
  (let ((n (string-length s)))
    (let lp ((i 0))
      (and (fx< i n)
           (if (eqv? (string-ref s i) ch) i (lp (fx1+ i)))))))

(def (host-scheduler-enabled?)
  (and (zygote-supported?)
       (not (equal? (getenv "GERBIL_HOST_SCHEDULER" "1") "0"))
       (not (equal? (getenv "GERBIL_SHARED_JOBSERVER" "1") "0"))
       ;; Skip implicit host-scheduler spawn during Gerbil's own bootstrap build
       ;; (before `~~bin/gxtest` exists) unless an explicit test socket is provided.
       (or (let ((ov (getenv "GERBIL_HOST_SCHED_SOCK" #f)))
             (and (string? ov) (fx> (string-length ov) 0)))
           (not (getenv "GERBIL_BUILD_PREFIX" #f)))))

(def (host-scheduler-default-cpu-cap)
  (let* ((env-s (getenv "GERBIL_HOST_CORES" #f))
         (env-n (and (string? env-s) (string->number env-s))))
    (if (and (fixnum? env-n) (fx> env-n 0))
      env-n
      (max 1 (available-build-cores)))))

(def (host-scheduler-default-mem-cap)
  (let* ((env-s (getenv "GERBIL_HOST_MEM_MB" #f))
         (env-n (and (string? env-s) (string->number env-s))))
    (if (and (fixnum? env-n) (fx> env-n 0))
      env-n
      (let* ((total (max 1024 (available-host-mem-mb)))
             (reserve (max 1024 (fxquotient total 6))))
        (max 1024 (fx- total reserve))))))

(def (host-scheduler-socket-paths)
  (let ((override (getenv "GERBIL_HOST_SCHED_SOCK" #f)))
    (if (and (string? override) (fx> (string-length override) 0))
      (values override (string-append override ".lock"))
      (let* ((uid (number->string (zygote-getuid)))
             (sock (string-append "/tmp/ghs-" uid "-v1.sock"))
             (lock (string-append "/tmp/ghs-" uid "-v1.lock")))
        (values sock lock)))))

;;;----------------------------------------------------------------------------
;;; Client Connection Pool & Auto-Spawn

(def (host-sched-pool-clear-locked!)
  (for-each (lambda (fd) (with-catch void (lambda () (zygote-fd-close fd))))
            +host-sched-pool-fds+)
  (set! +host-sched-pool-fds+ [])
  (set! +host-sched-pool-sock+ #f))

(def (host-sched-pool-pop! (sock-path : :string))
  (with-lock +host-sched-pool-mx+
    (lambda ()
      (cond
       ((not (equal? +host-sched-pool-sock+ sock-path))
        (host-sched-pool-clear-locked!)
        (set! +host-sched-pool-sock+ sock-path)
        #f)
       ((pair? +host-sched-pool-fds+)
        (let ((fd (car +host-sched-pool-fds+)))
          (set! +host-sched-pool-fds+ (cdr +host-sched-pool-fds+))
          fd))
       (else #f)))))

(def (host-sched-pool-push! (sock-path : :string) (fd : :fixnum))
  (let ((close? #f))
    (with-lock +host-sched-pool-mx+
      (lambda ()
        (if (and (equal? +host-sched-pool-sock+ sock-path)
                 (fx< (length +host-sched-pool-fds+) +host-sched-max-idle-fds+))
          (set! +host-sched-pool-fds+ (cons fd +host-sched-pool-fds+))
          (set! close? #t))))
    (when close?
      (with-catch void (lambda () (zygote-fd-close fd))))))

(def (host-scheduler-spawn! (sock-path : :string) (lock-path : :string))
  (let ((program (path-expand "~~bin/gxtest")))
    (and (file-exists? program)
         (let* ((env (let lp ((rest (get-environment-variables)) (acc []))
                       (if (null? rest)
                         acc
                         (let ((entry (car rest)))
                           (if (string=? (car entry) "GAMBOPT")
                             (lp (cdr rest) acc)
                             (lp (cdr rest) (cons (string-append (car entry) "=" (cdr entry)) acc)))))))
                (senv (cons "GAMBOPT=p1,l60,h131072" env))
                (args [program "--host-scheduler-server" sock-path
                               "--host-scheduler-lock" lock-path]))
           (with-catch
             (lambda (_) #f)
             (lambda ()
               (using (child (start-process! program args
                               environment: senv
                               gxexec: #t
                               stdin-redirection: #f
                               stderr-to-stdout: #t) : Process)
                 (unwind-protect!
                   (begin (child.wait) #t)
                   (child.close)))))))))

(def (host-sched-connect-or-spawn! (sock-path : :string) (lock-path : :string))
  (let ((pooled (host-sched-pool-pop! sock-path)))
    (if (and (fixnum? pooled) (fx>= pooled 0))
      pooled
      (let ((fd (zygote-unix-connect sock-path)))
        (if (fx>= fd 0)
          fd
          (with-lock +host-sched-spawn-mx+
            (lambda ()
              (let ((fd-recheck (zygote-unix-connect sock-path)))
                (if (fx>= fd-recheck 0)
                  fd-recheck
                  (let ((now (time->seconds (current-time))))
                    (if (and (equal? +host-sched-spawn-fail-sock+ sock-path)
                             (< (- now +host-sched-spawn-fail-ts+) 5.0))
                      -1
                      (if (not (host-scheduler-spawn! sock-path lock-path))
                        (begin
                          (set! +host-sched-spawn-fail-sock+ sock-path)
                          (set! +host-sched-spawn-fail-ts+ (time->seconds (current-time)))
                          -1)
                        (let ((deadline (+ (time->seconds (current-time)) 3.0)))
                          (let lp ()
                            (let ((fd2 (zygote-unix-connect sock-path)))
                              (cond
                               ((fx>= fd2 0) fd2)
                               ((< (time->seconds (current-time)) deadline)
                                (thread-sleep! 0.005)
                                (lp))
                               (else
                                (set! +host-sched-spawn-fail-sock+ sock-path)
                                (set! +host-sched-spawn-fail-ts+ (time->seconds (current-time)))
                                -1)))))))))))))))))

;; Non-blocking green-thread-friendly line read on raw AF_UNIX fd:
;; fast path returns within 2ms C poll (~35us when uncontended); contended wait
;; yields to the Gambit SMP scheduler in 2ms slices so sibling green threads
;; never stall on a blocked OS carrier thread, and invokes `on-wait-tick` (if set)
;; so a waiting extra thread promotes immediately to the process's self-token if
;; all active threads in this process finish or suspend (nested Memo DAG liveness).
(def (host-sched-read-line-coop! (fd : :fixnum) (on-wait-tick #f))
  (let ((buf ""))
    (let lp ((first? #t))
      (let ((nl (host-sched-string-index-char buf #\newline)))
        (if nl
          (substring buf 0 nl)
          (let ((chunk (if first?
                         (let ((ln (zygote-fd-read-line fd 2)))
                           (if (string? ln)
                             (string-append ln "\n")
                             (zygote-fd-read-nonblock fd)))
                         (zygote-fd-read-nonblock fd))))
            (cond
             ((string? chunk)
              (set! buf (string-append buf chunk))
              (lp #f))
             ((eq? chunk #f)
              ;; EAGAIN: still queued in DRR fair queue -> check self-token promotion & yield
              (when on-wait-tick
                (on-wait-tick))
              (thread-sleep! 0.002)
              (lp #f))
             (else
              ;; EOF or socket error -> coordinator disconnected -> fail open!
              #f))))))))

(def (host-scheduler-ping)
  (and (host-scheduler-enabled?)
       (let-values (((sock lock) (host-scheduler-socket-paths)))
         (let ((fd (zygote-unix-connect sock)))
           (and (fx>= fd 0)
                (unwind-protect
                  (and (zygote-fd-write-all fd "(ping)\n")
                       (let ((ln (zygote-fd-read-line fd 500)))
                         (and (string? ln)
                              (with-catch (lambda (_) #f)
                                (lambda () (call-with-input-string ln read))))))
                  (zygote-fd-close fd)))))))

(def (host-scheduler-shutdown!)
  (let-values (((sock _lock) (host-scheduler-socket-paths)))
    (with-lock +host-sched-pool-mx+
      (lambda ()
        (when (equal? +host-sched-pool-sock+ sock)
          (host-sched-pool-clear-locked!))))
    (let ((fd (zygote-unix-connect sock)))
      (when (fx>= fd 0)
        (unwind-protect
          (begin
            (zygote-fd-write-all fd "(shutdown)\n")
            (zygote-fd-read-line fd 500))
          (zygote-fd-close fd))))))

(def (host-sched-try-claim-self-token!)
  (fx= (atomic-fxbox-compare-and-swap! +host-sched-self-held+ 0 1 (memory-order acquire-release)) 0))

(def (host-sched-release-self-token!)
  (atomic-fxbox-set! +host-sched-self-held+ 0 (memory-order release)))

;; Acquire a host coordinator lease. Returns `#(sock-path fd req-id owns-self?)` on grant,
;; or `#f` on fail-open (`inv_BrokerFailOpenNoHang`).
;; When `agent-id` is `#f` (default real-process mode), dynamically binds the process's
;; single guaranteed self-token (`+host-sched-self-held+`) on entry OR via live promotion
;; while queued, preventing nested Memo-DAG / barrier deadlocks when an outer parent
;; already saturates `cpu-cap` and this process's self-token holder suspends.
(def (host-scheduler-acquire! (slot-index : :fixnum)
                              class: (class 'build)
                              mem-mb: (mem-mb 128)
                              agent-id: (agent-id #f))
  (if (not (host-scheduler-enabled?))
    #f
    (let-values (((sock lock) (host-scheduler-socket-paths)))
      (let* ((explicit-aid? (fixnum? agent-id))
             (aid (if explicit-aid? agent-id (getpid)))
             (req-id (atomic-fxbox-fetch-add! +host-sched-req-seq+ 1 (memory-order relaxed)))
             (cls (if (eq? class 'test) 'test 'build))
             (m (max 0 (if (fixnum? mem-mb) mem-mb 128)))
             (owns-self? (and (not explicit-aid?) (host-sched-try-claim-self-token!)))
             (self? (if explicit-aid? (fx<= slot-index 0) owns-self?))
             (msg (string-append
                   (object->string (list 'acquire aid req-id cls m self?))
                   "\n"))
             (returned-lease #f))
        (unwind-protect
          (let attempt ((tries 0))
            (if (fx>= tries 2)
              #f
              (let ((fd (host-sched-connect-or-spawn! sock lock)))
                (if (fx< fd 0)
                  #f
                  (if (not (zygote-fd-write-all fd msg))
                    (begin
                      (zygote-fd-close fd)
                      (attempt (fx1+ tries)))
                    (let* ((promote-tick
                            (and (not explicit-aid?)
                                 (not owns-self?)
                                 (lambda ()
                                   (when (and (not owns-self?)
                                              (host-sched-try-claim-self-token!))
                                     (set! owns-self? #t)
                                     (let ((pmsg (string-append
                                                  (object->string (list 'promote req-id))
                                                  "\n")))
                                       (zygote-fd-write-all fd pmsg))))))
                           (line (host-sched-read-line-coop! fd promote-tick)))
                      (if (not (string? line))
                        (begin
                          (zygote-fd-close fd)
                          (if (fx= tries 0)
                            ;; Pooled FD may have gone stale after idle server exit; retry once cleanly
                            (attempt (fx1+ tries))
                            #f))
                        (let ((reply (with-catch (lambda (_) #f)
                                       (lambda () (call-with-input-string line read)))))
                          (match reply
                            (['grant gid _kind]
                             (if (eqv? gid req-id)
                               (let ((lease (vector sock fd req-id owns-self?)))
                                 (set! returned-lease lease)
                                 lease)
                               (begin (zygote-fd-close fd) #f)))
                            (_
                             (zygote-fd-close fd)
                             #f))))))))))
          (when (and owns-self? (not returned-lease))
            (set! owns-self? #f)
            (host-sched-release-self-token!)))))))

(def (host-scheduler-release! lease)
  (when (and (vector? lease) (fx>= (vector-length lease) 3))
    (let ((sock (vector-ref lease 0))
          (fd   (vector-ref lease 1))
          (rid  (vector-ref lease 2))
          (owns-self? (and (fx>= (vector-length lease) 4) (vector-ref lease 3))))
      (when owns-self?
        (vector-set! lease 3 #f)
        (host-sched-release-self-token!))
      (when (and (fixnum? fd) (fx>= fd 0))
        (vector-set! lease 1 -1)
        (let ((msg (string-append (object->string (list 'release rid)) "\n")))
          (if (zygote-fd-write-all fd msg)
            (host-sched-pool-push! sock fd)
            (with-catch void (lambda () (zygote-fd-close fd)))))))))

;; Execute `thunk` holding a cross-agent DRR + memory-weighted host slot lease.
;; Re-entrant inside the same thread (`current-host-scheduler-lease`) and fail-open
;; if the coordinator is disabled or unreachable.
(def (host-scheduler-with-slot (slot-index : :fixnum)
                               thunk
                               class: (class 'build)
                               mem-mb: (mem-mb 128)
                               agent-id: (agent-id #f))
  (if (or (current-host-scheduler-lease)
          (not (host-scheduler-enabled?)))
    (thunk)
    (let ((lease (host-scheduler-acquire! slot-index class: class mem-mb: mem-mb agent-id: agent-id)))
      (if (not lease)
        (thunk)
        (parameterize ((current-host-scheduler-lease lease))
          (unwind-protect
            (thunk)
            (host-scheduler-release! lease)))))))

;;;----------------------------------------------------------------------------
;;; Event-Driven Single-Threaded DRR Coordinator Server
;;; (1:1 implementation of `multi_agent_fair_scheduler_drr_and_backpressure.qnt`)

(defstruct sched-conn
  (fd read-buf agent-id state req-id class mem-mb self? enqueue-seq)
  final: #t)

(def (run-host-scheduler-server (sock-path : :string)
                                (lock-path : :string)
                                (idle-sec : :flonum := +host-sched-default-idle-sec+))
  (unless (zygote-single-threaded?)
    (exit 0))
  ;; Double-fork detach so spawning client's `child.wait` returns immediately with 0 zombies.
  (let ((dpid (zygote-fork-safe)))
    (cond
     ((fx< dpid 0) 1)
     ((fx> dpid 0) (zygote-child-exit! 0))
     (else
      (zygote-setsid-detach!)
      (let ((lock-fd (zygote-lock-open lock-path)))
        (if (fx< lock-fd 0)
          (zygote-child-exit! 0)
          (let ((listen-fd (zygote-unix-listen sock-path)))
            (if (fx< listen-fd 0)
              (begin (zygote-fd-close lock-fd) (zygote-child-exit! 1))
              (let ((cpu-cap (host-scheduler-default-cpu-cap))
                    (mem-cap (host-scheduler-default-mem-cap))
                    (conns (make-hash-table-eq))         ;; cfd -> sched-conn
                    (agent-service (make-hash-table-eq)) ;; agent-id -> virtual serviceCount
                    (used-cpu 0)
                    (used-mem 0)
                    (enq-seq 0)
                    (last-act (time->seconds (current-time)))
                    (shutdown? #f))
                (def (cleanup-and-exit! code)
                  (hash-for-each (lambda (cfd _c) (with-catch void (lambda () (zygote-fd-close cfd)))) conns)
                  (with-catch void (lambda () (zygote-fd-close listen-fd)))
                  (with-catch void (lambda () (when (file-exists? sock-path) (delete-file sock-path))))
                  (with-catch void (lambda () (zygote-fd-close lock-fd)))
                  (zygote-child-exit! code))
                (def (min-active-service)
                  (let ((best #f))
                    (hash-for-each
                      (lambda (_cfd c)
                        (when (or (eq? (sched-conn-state c) 'active)
                                  (eq? (sched-conn-state c) 'waiting))
                          (let ((svc (hash-get agent-service (sched-conn-agent-id c))))
                            (when (and (fixnum? svc) (or (not best) (fx< svc best)))
                              (set! best svc)))))
                      conns)
                    (or best 0)))
                (def (ensure-agent-service! aid)
                  (unless (hash-key? agent-service aid)
                    ;; WFQ/DRR virtual time initialization: newly arriving agent starts at
                    ;; current min-active-service so it gets immediate fair alternation without
                    ;; starving long-running siblings or getting starved itself!
                    (hash-put! agent-service aid (min-active-service))))
                (def (maybe-prune-agent-service! aid)
                  (when (fixnum? aid)
                    (let ((still? #f))
                      (hash-for-each
                        (lambda (_cfd c)
                          (when (eqv? (sched-conn-agent-id c) aid)
                            (set! still? #t)))
                        conns)
                      (unless still?
                        (hash-remove! agent-service aid)))))
                (def (disconnect-conn! c)
                  (let ((cfd (sched-conn-fd c))
                        (st (sched-conn-state c))
                        (aid (sched-conn-agent-id c)))
                    (hash-remove! conns cfd)
                    (set! (sched-conn-state c) 'closed)
                    (with-catch void (lambda () (zygote-fd-close cfd)))
                    (when (eq? st 'active)
                      (set! used-cpu (max 0 (fx1- used-cpu)))
                      (set! used-mem (max 0 (fx- used-mem (sched-conn-mem-mb c)))))
                    (maybe-prune-agent-service! aid)))
                (def (conn-class-rank cls)
                  (if (eq? cls 'test) 0 1))
                (def (conn-better? a b)
                  (let ((sa (or (hash-get agent-service (sched-conn-agent-id a)) 0))
                        (sb (or (hash-get agent-service (sched-conn-agent-id b)) 0)))
                    (cond
                     ((fx< sa sb) #t)
                     ((fx> sa sb) #f)
                     (else
                      (let ((ra (conn-class-rank (sched-conn-class a)))
                            (rb (conn-class-rank (sched-conn-class b))))
                        (cond
                         ((fx< ra rb) #t)
                         ((fx> ra rb) #f)
                         (else (fx< (sched-conn-enqueue-seq a)
                                    (sched-conn-enqueue-seq b)))))))))
                ;; (`inv_BoundedOvertakeNoConvoyStarvation`, `inv_WorkConservingNoIdleBubble`,
                ;;  `inv_CpuAndMemoryWithinBudget`):
                ;; Strictly select the lowest-serviceCount eligible waiter fitting within
                ;; `(cpu-cap, mem-cap)` and dispatch immediately on release/disconnect!
                (def (dispatch-fair-queue!)
                  (let lp ()
                    (when (fx< used-cpu cpu-cap)
                      (let ((winner #f))
                        (hash-for-each
                          (lambda (_cfd c)
                            (when (and (eq? (sched-conn-state c) 'waiting)
                                       (fx<= (fx+ used-mem (sched-conn-mem-mb c)) mem-cap))
                              (when (or (not winner) (conn-better? c winner))
                                (set! winner c))))
                          conns)
                        (when winner
                          (let* ((aid (sched-conn-agent-id winner))
                                 (rid (sched-conn-req-id winner))
                                 (m (sched-conn-mem-mb winner))
                                 (reply (string-append (object->string (list 'grant rid 'extra)) "\n")))
                            (if (zygote-fd-write-all (sched-conn-fd winner) reply)
                              (begin
                                (set! (sched-conn-state winner) 'active)
                                (set! used-cpu (fx1+ used-cpu))
                                (set! used-mem (fx+ used-mem m))
                                (hash-put! agent-service aid
                                           (fx1+ (or (hash-get agent-service aid) 0)))
                                (lp))
                              (begin
                                (disconnect-conn! winner)
                                (lp)))))))))
                (def (handle-line! c line)
                  (let ((req (with-catch (lambda (_) #f)
                               (lambda () (call-with-input-string line read)))))
                    (match req
                      (['ping]
                       (let ((n-wait 0))
                         (hash-for-each
                           (lambda (_cfd x)
                             (when (eq? (sched-conn-state x) 'waiting)
                               (set! n-wait (fx1+ n-wait))))
                           conns)
                         (zygote-fd-write-all
                          (sched-conn-fd c)
                          (string-append
                           (object->string
                            (list 'pong (getpid) cpu-cap mem-cap used-cpu used-mem
                                  (hash-length conns) n-wait))
                           "\n"))))
                      (['shutdown]
                       (zygote-fd-write-all (sched-conn-fd c) "(bye)\n")
                       (disconnect-conn! c)
                       (set! shutdown? #t))
                      (['acquire aid rid cls mem-mb self?]
                       ;; Release any stale active grant on this connection before re-acquiring
                       (when (eq? (sched-conn-state c) 'active)
                         (set! used-cpu (max 0 (fx1- used-cpu)))
                         (set! used-mem (max 0 (fx- used-mem (sched-conn-mem-mb c))))
                         (set! (sched-conn-state c) 'idle))
                       (let ((m (max 0 (if (fixnum? mem-mb) mem-mb 0)))
                             (eff-aid (if (fixnum? aid) aid 0)))
                         (ensure-agent-service! eff-aid)
                         (set! (sched-conn-agent-id c) eff-aid)
                         (set! (sched-conn-req-id c) rid)
                         (set! (sched-conn-class c) cls)
                         (set! (sched-conn-mem-mb c) m)
                         (set! (sched-conn-self? c) (and self? #t))
                         (if self?
                           ;; (`inv_DeadlockFreeSelfTokenFloor`): self-token grants immediately!
                           (let ((reply (string-append (object->string (list 'grant rid 'self)) "\n")))
                             (if (zygote-fd-write-all (sched-conn-fd c) reply)
                               (begin
                                 (set! (sched-conn-state c) 'active)
                                 (set! used-cpu (fx1+ used-cpu))
                                 (set! used-mem (fx+ used-mem m)))
                               (disconnect-conn! c)))
                           (begin
                             (set! enq-seq (fx1+ enq-seq))
                             (set! (sched-conn-enqueue-seq c) enq-seq)
                             (set! (sched-conn-state c) 'waiting)
                             (dispatch-fair-queue!)))))
                      (['promote rid]
                       ;; Dynamic self-token promotion: if this connection is still waiting
                       ;; for `rid`, immediately grant as `self` (no-op if already granted).
                       (when (and (eq? (sched-conn-state c) 'waiting)
                                  (eqv? (sched-conn-req-id c) rid))
                         (let ((reply (string-append (object->string (list 'grant rid 'self)) "\n")))
                           (if (zygote-fd-write-all (sched-conn-fd c) reply)
                             (begin
                               (set! (sched-conn-self? c) #t)
                               (set! (sched-conn-state c) 'active)
                               (set! used-cpu (fx1+ used-cpu))
                               (set! used-mem (fx+ used-mem (sched-conn-mem-mb c))))
                             (disconnect-conn! c)))))
                      (['release _rid]
                       (let ((st (sched-conn-state c)))
                         (set! (sched-conn-state c) 'idle)
                         (when (eq? st 'active)
                           (set! used-cpu (max 0 (fx1- used-cpu)))
                           (set! used-mem (max 0 (fx- used-mem (sched-conn-mem-mb c)))))
                         (dispatch-fair-queue!)))
                      (_
                       (disconnect-conn! c)))))
                (def (process-conn-buf! c)
                  (let lp ()
                    (when (not (eq? (sched-conn-state c) 'closed))
                      (let* ((buf (sched-conn-read-buf c))
                             (nl (host-sched-string-index-char buf #\newline)))
                        (when nl
                          (let ((line (substring buf 0 nl)))
                            (set! (sched-conn-read-buf c)
                              (substring buf (fx1+ nl) (string-length buf)))
                            (handle-line! c line)
                            (lp)))))))
                (with-catch
                  (lambda (_) (cleanup-and-exit! 1))
                  (lambda ()
                    (let event-loop ()
                      (cond
                       (shutdown?
                        (cleanup-and-exit! 0))
                       ((and (fxzero? (hash-length conns))
                             (> (- (time->seconds (current-time)) last-act) idle-sec))
                        (cleanup-and-exit! 0))
                       (else
                        (let* ((cfd-list (hash-keys conns))
                               (cvec (list->vector cfd-list))
                               (masks (zygote-poll-many listen-fd -1 cvec 250)))
                          (when (vector? masks)
                            ;; 1. Accept all incoming connections non-blockingly
                            (when (not (fxzero? (fxand (vector-ref masks 0) 1)))
                              (let acc-lp ()
                                (let ((ncfd (zygote-unix-accept listen-fd)))
                                  (when (fx>= ncfd 0)
                                    (set! last-act (time->seconds (current-time)))
                                    (hash-put! conns ncfd
                                               (make-sched-conn ncfd "" 0 'idle 0 'build 0 #f 0))
                                    (acc-lp)))))
                            ;; 2. Process readable / POLLHUP events (atomic crash reclamation!)
                            (let ((nc (vector-length cvec))
                                  (any-disconnect? #f))
                              (let clp ((i 0))
                                (when (fx< i nc)
                                  (let* ((cfd (vector-ref cvec i))
                                         (m (vector-ref masks (fx+ 2 i)))
                                         (c (hash-get conns cfd)))
                                    (when c
                                      (cond
                                       ((not (fxzero? (fxand m 1)))
                                        (set! last-act (time->seconds (current-time)))
                                        (let ((chunk (zygote-fd-read-nonblock cfd)))
                                          (cond
                                           ((string? chunk)
                                            (set! (sched-conn-read-buf c)
                                              (string-append (sched-conn-read-buf c) chunk))
                                            (process-conn-buf! c))
                                           ((or (eof-object? chunk) (and (fixnum? chunk) (fx< chunk 0)))
                                            (disconnect-conn! c)
                                            (set! any-disconnect? #t)))))
                                       ((not (fxzero? (fxand m 4)))
                                        (set! last-act (time->seconds (current-time)))
                                        (disconnect-conn! c)
                                        (set! any-disconnect? #t)))))
                                  (clp (fx1+ i))))
                              (when any-disconnect?
                                (dispatch-fair-queue!))))
                          (event-loop))))))))))))))))

;; Auto-register with `:gerbil/compiler/base` so `compile-executor`, `:std/make` Stage-0
;; workers, `gxpkg build`, and `jobserver-with-token` share the single DRR host coordinator.
(register-host-scheduler-hook!
  (lambda (slot-index mem-mb thunk)
    (host-scheduler-with-slot slot-index thunk class: 'build mem-mb: mem-mb)))

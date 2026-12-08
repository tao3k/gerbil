;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; SMPResourceBroker: Single Global SMP CPU Credit Budget, One-Shot Capacity Delegation,
;;; and Monitored OS Process-Group Execution with Physical Waitpid Drain.
;;;
;;; Implements (unified_resource_broker_pipeline.qnt):
;;;   - inv_NoOversubscription:       Single global CPU credit budget bounded solely by
;;;                                   GERBIL_BUILD_CORES / host CPUs across ALL tiers
;;;                                   ('scheme, 'gsc, 'cc, 'link, 'test, 'native).
;;;   - inv_NoNestedStarvationDeadlock: One-shot Capacity Delegation releases held CPU credit
;;;                                   when a Scheme rule suspends on a Memo dependency and
;;;                                   re-acquires on resume on any SMP carrier VP.
;;;   - inv_PhysicalDrain:            External OS subprocesses (via :std/os/process gxexec
;;;                                   monitor + process-group kill) RETAIN their CPU credit
;;;                                   until physical OS termination (waitpid) completes.
;;;   - inv_NoBudgetCorruption:       Every BrokerLease uses exact-once atomic CAS (0 -> 1);
;;;                                   double-release raises a contract violation and NEVER
;;;                                   corrupts the semaphore permit count.

(import (only-in :gerbil/compiler/base
                 available-build-cores
                 available-perf-cores
                 available-host-mem-mb
                 worker-heap-cap-kb
                 worker-gambopt
                 jobserver-active?
                 jobserver-try-acquire!
                 jobserver-release!)
        :gerbil/runtime/util
        :std/error
        :std/io
        :std/os/process
        :std/sync/atomic
        :std/sync/nursery
        :std/sync/semaphore
        :std/time/timeout
        (only-in ./host-scheduler
          host-scheduler-enabled?
          host-scheduler-acquire!
          host-scheduler-release!
          current-host-scheduler-lease)
        (only-in ./memo
          memo-session-closed?
          memo-session-register-cleanup!
          memo-session-unregister-cleanup!
          make-memo-cancelled-error))
(export
  BrokerLease BrokerLease?
  BrokerLease-credits
  BrokerLease-mem-mb
  BrokerLease-tier
  BrokerProcessResult BrokerProcessResult?
  BrokerProcessResult-exit-code
  BrokerProcessResult-signal
  BrokerProcessResult-stdout
  BrokerProcessResult-stderr
  BrokerProcessResult-elapsed-ms
  BrokerProcessResult-timed-out?
  SMPResourceBroker SMPResourceBroker?
  broker-host-perf-cores
  broker-host-total-mem-mb
  broker-worker-heap-cap-kb
  broker-worker-gambopt
  broker-ensure-smp-vps!
  make-resource-broker
  broker-max-cpu
  broker-max-scheme-cpu
  broker-max-mem-mb
  broker-active-cpu
  broker-active-scheme-cpu
  broker-active-mem-mb
  broker-physical-running
  broker-acquire!
  broker-release!
  broker-with-credit
  broker-with-credit-released
  broker-memo-hooks
  broker-memo-key-hooks
  broker-run-process
  broker-stats)

(extern namespace: #f ##cvmr)

;;;----------------------------------------------------------------------------
;;; Native Hardware Topology & Memory Introspection (Single Source, Models 55/57)

;; Delegate directly to canonical cached probes & GAMBOPT helpers in `:gerbil/compiler/base`.
(def (broker-host-perf-cores)
  (available-perf-cores))

(def (broker-host-total-mem-mb)
  (available-host-mem-mb))

(def (broker-worker-heap-cap-kb (slots : :fixnum := 1) (host-mem-mb :? :fixnum := #f))
  => :fixnum
  (worker-heap-cap-kb slots host-mem-mb))

(def (broker-worker-gambopt (existing :? :string)
                            (live-ratio :? :fixnum := #f)
                            (max-heap-kb :? :fixnum := #f)
                            (procs :? :fixnum := 1))
  => :string
  (worker-gambopt existing live-ratio max-heap-kb procs))

;;;----------------------------------------------------------------------------
;;; Data Structures & Atomic Max Helper

(defstruct BrokerLease
  (credits    ; fixnum >= 1
   mem-mb     ; fixnum >= 0 (reserved memory weight in MB)
   tier       ; symbol: 'scheme | 'gsc | 'cc | 'link | 'test | 'native
   released?) ; atomic-fxbox: 0=ACTIVE, 1=RELEASED (exact-once CAS guard)
  final: #t)

(defstruct BrokerProcessResult
  (exit-code  ; fixnum or #f (when killed by signal or timed out)
   signal     ; fixnum or #f
   stdout     ; u8vector
   stderr     ; u8vector
   elapsed-ms ; flonum
   timed-out?); boolean
  final: #t)

(defstruct SMPResourceBroker
  (max-cpu              ; fixnum >= 1 (bounded by GERBIL_BUILD_CORES / host CPUs)
   max-scheme-cpu; fixnum >= 1 (min(max-cpu, perf-cores) for STW-GC P-core affinity)
   max-mem-mb; fixnum >= 1 (dual-dimension RSS memory admission budget in MB)
   cpu-sem;:std/sync/semaphore (lock-free fast-path counting sem)
   scheme-sem;:std/sync/semaphore (P-core cap for in-process Scheme frontend)
   mem-mx               ; mutex protecting memory admission condition wait
   mem-cv               ; condvar waking waiters when memory weight is released
   active-cpu           ; atomic-fxbox: currently held CPU credits
   peak-active-cpu      ; atomic-fxbox: observed max active-cpu (must stay <= max-cpu)
   active-scheme-cpu    ; atomic-fxbox: currently held 'scheme tier credits (must stay <= max-scheme-cpu)
   peak-scheme-cpu      ; atomic-fxbox: observed max active-scheme-cpu
   active-mem-mb        ; atomic-fxbox: currently held memory weight in MB
   peak-mem-mb          ; atomic-fxbox: observed max active-mem-mb
   physical-running     ; atomic-fxbox: currently live OS child processes
   peak-physical        ; atomic-fxbox: observed max physical-running
   total-acquires       ; atomic-fxbox
   delegation-suspends  ; atomic-fxbox
   delegation-resumes   ; atomic-fxbox
   tier-scheme          ; atomic-fxbox
   tier-native          ; atomic-fxbox (gsc/cc/link/native)
   tier-test            ; atomic-fxbox
   phys-self-busy); atomic-fxbox: 0=FREE, 1=HELD (self-token for 1st OS subprocess)
  final: #t)

(def (atomic-fxbox-record-max! box val)
  (let loop ()
    (let ((cur (atomic-fxbox-ref box (memory-order acquire))))
      (when (fx> val cur)
        (unless (fx= (atomic-fxbox-compare-and-swap! box cur val (memory-order acquire-release)) cur)
          (loop))))))

(def (make-resource-broker max-cpu: (max-cpu #f)
                           max-scheme-cpu: (max-scheme-cpu #f)
                           max-mem-mb: (max-mem-mb #f))
  (let* ((cap (max 1 (or max-cpu (available-build-cores))))
         (p-cap (max 1 (min cap (or max-scheme-cpu (broker-host-perf-cores)))))
         (m-cap (max 64 (or max-mem-mb (quotient (broker-host-total-mem-mb) 4)))))
    (SMPResourceBroker
     cap
     p-cap
     m-cap
     (make-semaphore cap 'std/make/broker/cpu)
     (make-semaphore p-cap 'std/make/broker/scheme)
     (make-mutex 'std/make/broker/mem)
     (make-condition-variable 'std/make/broker/mem)
     (make-atomic-fxbox 0)
     (make-atomic-fxbox 0)
     (make-atomic-fxbox 0)
     (make-atomic-fxbox 0)
     (make-atomic-fxbox 0)
     (make-atomic-fxbox 0)
     (make-atomic-fxbox 0)
     (make-atomic-fxbox 0)
     (make-atomic-fxbox 0)
     (make-atomic-fxbox 0)
     (make-atomic-fxbox 0)
     (make-atomic-fxbox 0)
     (make-atomic-fxbox 0)
     (make-atomic-fxbox 0)
     (make-atomic-fxbox 0))))

;; (`inv_SchemeFrontendWithinPCores`):
;; Scale Gambit's SMP virtual processor count (`##cvmr`) monotonically UP to
;; `max-scheme-cpu` (P-cores), preventing slow E-core VPs from stalling STW-GC
;; rendezvous barriers across P-cores while never retiring live VPs mid-process.
(def (broker-ensure-smp-vps! (broker :- SMPResourceBroker))
  (when (gerbil-runtime-smp?)
    (let ((target (SMPResourceBroker-max-scheme-cpu broker)))
      (when (and (fx> target 1)
                 (fx> target (##current-vm-processor-count)))
        (##cvmr target)))))

(def (broker-max-cpu (broker :- SMPResourceBroker))
  (SMPResourceBroker-max-cpu broker))

(def (broker-max-scheme-cpu (broker :- SMPResourceBroker))
  (SMPResourceBroker-max-scheme-cpu broker))

(def (broker-max-mem-mb (broker :- SMPResourceBroker))
  (SMPResourceBroker-max-mem-mb broker))

(def (broker-active-cpu (broker :- SMPResourceBroker))
  (atomic-fxbox-ref (SMPResourceBroker-active-cpu broker) (memory-order acquire)))

(def (broker-active-scheme-cpu (broker :- SMPResourceBroker))
  (atomic-fxbox-ref (SMPResourceBroker-active-scheme-cpu broker) (memory-order acquire)))

(def (broker-active-mem-mb (broker :- SMPResourceBroker))
  (atomic-fxbox-ref (SMPResourceBroker-active-mem-mb broker) (memory-order acquire)))

(def (broker-physical-running (broker :- SMPResourceBroker))
  (atomic-fxbox-ref (SMPResourceBroker-physical-running broker) (memory-order acquire)))

;;;----------------------------------------------------------------------------
;;; Credit + Memory Acquire / Release (Exact-Once CAS Guard: +)

(def (broker-bump-tier! (broker :- SMPResourceBroker) tier)
  (cond
   ((eq? tier 'scheme)
    (atomic-fxbox-fetch-add! (SMPResourceBroker-tier-scheme broker) 1 (memory-order relaxed)))
   ((eq? tier 'test)
    (atomic-fxbox-fetch-add! (SMPResourceBroker-tier-test broker) 1 (memory-order relaxed)))
   (else
    (atomic-fxbox-fetch-add! (SMPResourceBroker-tier-native broker) 1 (memory-order relaxed)))))

(extern namespace: #f
  __runtime-mx-lock-into!
  __runtime-mx-unlock-if-held!
  __runtime-cv-wait!
  __runtime-cv-broadcast!)

(def (broker-acquire-mem! (broker :- SMPResourceBroker) (mem-mb : :fixnum))
  (when (fx> mem-mb 0)
    (let ((mx (SMPResourceBroker-mem-mx broker))
          (cv (SMPResourceBroker-mem-cv broker))
          (cap (SMPResourceBroker-max-mem-mb broker))
          (box (SMPResourceBroker-active-mem-mb broker))
          (self (##current-thread)))
      (let loop ()
        (let* ((state (##vector 0))
               (eh (##current-exception-handler))
               (acquired?
                (##with-exception-handler
                 (lambda (e)
                   (declare (not interrupts-enabled))
                   (__runtime-mx-unlock-if-held! mx self state)
                   (eh e))
                 (lambda ()
                   (__runtime-mx-lock-into! mx self state)
                   (let ((cur (atomic-fxbox-ref box (memory-order acquire))))
                     (if (or (fx<= (fx+ cur mem-mb) cap) (fx= cur 0))
                       (let ((now (fx+ cur mem-mb)))
                         (atomic-fxbox-set! box now (memory-order release))
                         (atomic-fxbox-record-max! (SMPResourceBroker-peak-mem-mb broker) now)
                         (__runtime-mx-unlock-if-held! mx self state)
                         #t)
                       (begin
                         (let ()
                           (declare (not interrupts-enabled))
                           (##vector-set! state 0 3)
                           (__runtime-cv-wait! mx cv))
                         #f)))))))
          (unless acquired?
            (loop)))))))

(def (broker-release-mem! (broker :- SMPResourceBroker) (mem-mb : :fixnum))
  (when (fx> mem-mb 0)
    (let ((mx (SMPResourceBroker-mem-mx broker))
          (cv (SMPResourceBroker-mem-cv broker))
          (box (SMPResourceBroker-active-mem-mb broker)))
      (with-lock mx
        (lambda ()
          (let ((cur (atomic-fxbox-ref box (memory-order acquire))))
            (atomic-fxbox-set! box (max 0 (fx- cur mem-mb)) (memory-order release))
            (__runtime-cv-broadcast! cv)))))))

(def (broker-acquire! (broker :- SMPResourceBroker)
                      credits: (credits 1)
                      mem-mb: (mem-mb 0)
                      tier: (tier 'scheme)
                      pre-lease: (pre-lease #f))
  (let* ((cap (SMPResourceBroker-max-cpu broker))
         (n (max 1 (min credits cap)))
         (m (max 0 mem-mb))
         (is-scheme? (eq? tier 'scheme))
         (scheme-cap (SMPResourceBroker-max-scheme-cpu broker))
         (scheme-n (if is-scheme? (min n scheme-cap) 0))
         (sem (SMPResourceBroker-cpu-sem broker))
         (ssem (SMPResourceBroker-scheme-sem broker))
         (mem-acquired? #f)
         (scheme-acquired 0)
         (cpu-acquired 0)
         (ok? #f))
    ;; Strict deadlock-free hierarchy: memory -> scheme-sem (P-core cap) -> cpu-sem
    (unwind-protect
      (begin
        (when (fx> m 0)
          (broker-acquire-mem! broker m)
          (set! mem-acquired? #t))
        (when is-scheme?
          (let sloop ()
            (when (fx< scheme-acquired scheme-n)
              (semaphore-acquire! ssem)
              (set! scheme-acquired (fx+ scheme-acquired 1))
              (sloop))))
        (let cloop ()
          (when (fx< cpu-acquired n)
            (semaphore-acquire! sem)
            (set! cpu-acquired (fx+ cpu-acquired 1))
            (cloop)))
        ;; Truly zero-safepoint 3-state commit: calls only `(declare (not interrupts-enabled))`
        ;; `__atomic-fx-*` primitives from `:gerbil/runtime/util` so `thread-group-kill!` can
        ;; NEVER split `CAS 2 -> 0` from `active-cpu += n`!
        (let ((committed? #t)
              (now-active 0)
              (now-scheme 0)
              (pre-cell (and pre-lease (##unchecked-structure-ref (BrokerLease-released? pre-lease) 1 #f #f)))
              (ac-cell  (##unchecked-structure-ref (SMPResourceBroker-active-cpu broker) 1 #f #f))
              (asc-cell (##unchecked-structure-ref (SMPResourceBroker-active-scheme-cpu broker) 1 #f #f)))
          (let ()
            (declare (not interrupts-enabled))
            (if pre-cell
              (if (##fx= (__atomic-fx-cas! pre-cell 0 2 0 (__memory-order-code acquire-release)) 2)
                (begin
                  (set! now-active (##fx+ (__atomic-fx-fetch-add! ac-cell 0 n (__memory-order-code acquire-release)) n))
                  (when is-scheme?
                    (set! now-scheme (##fx+ (__atomic-fx-fetch-add! asc-cell 0 scheme-n (__memory-order-code acquire-release)) scheme-n)))
                  (set! ok? #t))
                (set! committed? #f))
              (begin
                (set! now-active (##fx+ (__atomic-fx-fetch-add! ac-cell 0 n (__memory-order-code acquire-release)) n))
                (when is-scheme?
                  (set! now-scheme (##fx+ (__atomic-fx-fetch-add! asc-cell 0 scheme-n (__memory-order-code acquire-release)) scheme-n)))
                (set! ok? #t))))
          (unless committed?
            (raise (make-memo-cancelled-error 0)))
          (atomic-fxbox-record-max! (SMPResourceBroker-peak-active-cpu broker) now-active)
          (when is-scheme?
            (atomic-fxbox-record-max! (SMPResourceBroker-peak-scheme-cpu broker) now-scheme))
          (atomic-fxbox-fetch-add! (SMPResourceBroker-total-acquires broker) 1 (memory-order relaxed))
          (broker-bump-tier! broker tier)
          (or pre-lease (BrokerLease n m tier (make-atomic-fxbox 0)))))
      (unless ok?
        (let rloop ((i 0))
          (when (fx< i cpu-acquired)
            (semaphore-release! sem)
            (rloop (fx+ i 1))))
        (let srloop ((i 0))
          (when (fx< i scheme-acquired)
            (semaphore-release! ssem)
            (srloop (fx+ i 1))))
        (when mem-acquired?
          (broker-release-mem! broker m))))))

;; 3-state exact-once release/cancel (`2 = PENDING`, `0 = ACTIVE`, `1 = RELEASED/CANCELLED`):
;; Uses zero-safepoint `__atomic-fx-*` primitives under `(declare (not interrupts-enabled))`
;; to atomically cancel a PENDING pre-lease (`2 -> 1`, never touching counters) or release an
;; ACTIVE lease (`0 -> 1` paired uninterruptibly with `active-cpu -= n`).
(def (broker-try-release! (broker :- SMPResourceBroker) (lease :- BrokerLease))
  (let ((released-active? #f)
        (n (BrokerLease-credits lease))
        (m (BrokerLease-mem-mb lease))
        (is-scheme? (eq? (BrokerLease-tier lease) 'scheme))
        (sn (min (BrokerLease-credits lease) (SMPResourceBroker-max-scheme-cpu broker)))
        (r-cell   (##unchecked-structure-ref (BrokerLease-released? lease) 1 #f #f))
        (ac-cell  (##unchecked-structure-ref (SMPResourceBroker-active-cpu broker) 1 #f #f))
        (asc-cell (##unchecked-structure-ref (SMPResourceBroker-active-scheme-cpu broker) 1 #f #f)))
    (let ()
      (declare (not interrupts-enabled))
      (let loop ()
        (let ((st (__atomic-fx-load r-cell 0 (__memory-order-code acquire))))
          (cond
           ((##fx= st 0)
            (if (##fx= (__atomic-fx-cas! r-cell 0 0 1 (__memory-order-code acquire-release)) 0)
              (begin
                (__atomic-fx-fetch-sub! ac-cell 0 n (__memory-order-code acquire-release))
                (when is-scheme?
                  (__atomic-fx-fetch-sub! asc-cell 0 sn (__memory-order-code acquire-release)))
                (set! released-active? #t))
              (loop)))
           ((##fx= st 2)
            (unless (##fx= (__atomic-fx-cas! r-cell 0 2 1 (__memory-order-code acquire-release)) 2)
              (loop)))
           (else (void))))))
    (if (not released-active?)
      #f
      (let ((sem (SMPResourceBroker-cpu-sem broker))
            (ssem (SMPResourceBroker-scheme-sem broker)))
        (let loop ((i 0))
          (when (fx< i n)
            (semaphore-release! sem)
            (loop (fx+ i 1))))
        (when is-scheme?
          (let ((sn (min n (SMPResourceBroker-max-scheme-cpu broker))))
            (let sloop ((i 0))
              (when (fx< i sn)
                (semaphore-release! ssem)
                (sloop (fx+ i 1))))))
        (when (fx> m 0)
          (broker-release-mem! broker m))
        #t))))

(def (broker-release! (broker :- SMPResourceBroker) (lease :- BrokerLease))
  (unless (broker-try-release! broker lease)
    (raise-contract-violation broker-release!
                              "double release of SMPResourceBroker lease"
                              lease)))

;;;----------------------------------------------------------------------------
;;; Native M:N Capacity Delegation (`inv_NativeCapacityDelegationBalanced`)
;;;
;;; Thread-local active lease slot: `#(broker credits mem-mb tier lease-box)`.
;;; Allows a Gambit native green thread inside `broker-with-credit` to release its
;;; held CPU/RSS lease before blocking on a child `Completion` or `with-nursery`
;;; and re-acquire atomically on resume — eliminating nested starvation deadlocks
;;; even at `max-cpu = 1` with zero userspace Fiber trampoline!
;;; Every active lease is pre-registered in PENDING state (`2`) with the enclosing
;;; `MemoSession` cleanup table BEFORE semaphore/counter acquisition so Gambit's
;;; unwind-skipping `thread-group-kill!` can never leak a credit.

(def current-broker-lease-slot (make-parameter #f))

(def (broker-acquire-tracked! (broker :- SMPResourceBroker)
                              credits: (credits 1)
                              mem-mb: (mem-mb 0)
                              tier: (tier 'scheme))
  (when (memo-session-closed?)
    (raise (make-memo-cancelled-error 0)))
  (let* ((cap (SMPResourceBroker-max-cpu broker))
         (n (max 1 (min credits cap)))
         (m (max 0 mem-mb))
         (pre (BrokerLease n m tier (make-atomic-fxbox 2)))
         (reg (memo-session-register-cleanup!
               pre
               (lambda () (broker-try-release! broker pre)))))
    (cond
     ((eq? reg 'closed)
      (raise (make-memo-cancelled-error 0)))
     ((eq? reg #t)
      (broker-acquire! broker credits: n mem-mb: m tier: tier pre-lease: pre))
     (else
      ;; Outside a MemoSession: plain untracked acquire
      (broker-acquire! broker credits: n mem-mb: m tier: tier)))))

(def (broker-release-tracked! (broker :- SMPResourceBroker) (lease :- BrokerLease))
  ;; Release lease FIRST, unregister from outer session SECOND (subset invariant):
  ;; if async `thread-group-kill!` strikes between the two lines, the lease is
  ;; already released and outer cleanup's `broker-try-release!` is an idempotent no-op!
  (broker-try-release! broker lease)
  (memo-session-unregister-cleanup! lease))

;; Execute `thunk` holding `credits` + `mem-mb` from `broker`, coordinated across
;; sibling Coding Agents / Builders / `gxtest` processes via `:std/make/host-scheduler`.
;; Slot `#(broker credits mem-mb tier lbox owner-thread hbox)` is strictly owned by
;; `(current-thread)` so child green threads spawned via `with-nursery` can never
;; touch or overwrite their parent's suspended lease boxes.
(def (broker-acquire-host-lease! (broker :- SMPResourceBroker) (mem-mb : :fixnum) tier)
  (and (fx> (SMPResourceBroker-max-cpu broker) 1)
       (not (current-host-scheduler-lease))
       (host-scheduler-enabled?)
       (let ((slot-idx (broker-active-cpu broker))
             (cls (if (eq? tier 'test) 'test 'build))
             (m (if (fx> mem-mb 0) mem-mb 128)))
         (host-scheduler-acquire! slot-idx class: cls mem-mb: m))))

;; Acquire local `broker` credit FIRST, then cross-agent DRR host lease SECOND,
;; preventing lock-order inversion where a thread holds a global host slot while
;; blocked on a local broker semaphore.
(def (broker-with-credit (broker :- SMPResourceBroker)
                         thunk
                         credits: (credits 1)
                         mem-mb: (mem-mb 0)
                         tier: (tier 'scheme))
  (let ((lbox (box (broker-acquire-tracked! broker credits: credits mem-mb: mem-mb tier: tier))))
    (unwind-protect
      (let* ((hlease (broker-acquire-host-lease! broker mem-mb tier))
             (hbox (box hlease))
             (slot (vector broker credits mem-mb tier lbox (current-thread) hbox)))
        (unwind-protect
          (parameterize ((current-broker-lease-slot slot)
                         (current-host-scheduler-lease (or hlease (current-host-scheduler-lease))))
            (thunk))
          (let ((h (unbox hbox)))
            (when h
              (set-box! hbox #f)
              (host-scheduler-release! h)))))
      (let ((held (unbox lbox)))
        (when held
          (set-box! lbox #f)
          (broker-release-tracked! broker held))))))

;; Returns #t iff this call actually released a held lease belonging to `(current-thread)`.
(def (broker-suspend-current-credit! (expected-broker :- SMPResourceBroker))
  (let ((slot (current-broker-lease-slot)))
    (if (and slot
             (eq? (vector-ref slot 0) expected-broker)
             (eq? (vector-ref slot 5) (current-thread)))
      (let* ((lbox (vector-ref slot 4))
             (hbox (vector-ref slot 6))
             (held (unbox lbox)))
        (if held
          (begin
            (set-box! lbox #f)
            (broker-release-tracked! expected-broker held)
            (let ((h (unbox hbox)))
              (when h
                (set-box! hbox #f)
                (host-scheduler-release! h)))
            (atomic-fxbox-fetch-add! (SMPResourceBroker-delegation-suspends expected-broker)
                                     1 (memory-order relaxed))
            #t)
          #f))
      #f)))

(def (broker-resume-current-credit! (expected-broker :- SMPResourceBroker))
  (let ((slot (current-broker-lease-slot)))
    (when (and slot
               (eq? (vector-ref slot 0) expected-broker)
               (eq? (vector-ref slot 5) (current-thread)))
      (let ((lbox (vector-ref slot 4))
            (hbox (vector-ref slot 6)))
        (unless (unbox lbox)
          (let ((new-lease (broker-acquire-tracked! expected-broker
                                                    credits: (vector-ref slot 1)
                                                    mem-mb:  (vector-ref slot 2)
                                                    tier:    (vector-ref slot 3))))
            (set-box! lbox new-lease)
            (unless (unbox hbox)
              (let ((nh (broker-acquire-host-lease! expected-broker
                                                    (vector-ref slot 2)
                                                    (vector-ref slot 3))))
                (when nh (set-box! hbox nh))))
            (atomic-fxbox-fetch-add! (SMPResourceBroker-delegation-resumes expected-broker)
                                     1 (memory-order relaxed))))))))

(def (broker-with-credit-released (broker :- SMPResourceBroker) thunk)
  (let ((suspended? (broker-suspend-current-credit! broker)))
    (if suspended?
      (unwind-protect
        (thunk)
        (broker-resume-current-credit! broker))
      (thunk))))

;; Returns `(values on-suspend on-resume on-slice)` hooks for `make-memo-engine`.
(def (broker-memo-hooks (broker :- SMPResourceBroker))
  (let ((on-suspend (lambda () (broker-suspend-current-credit! broker)))
        (on-resume  (lambda () (broker-resume-current-credit! broker)))
        (on-slice
         (lambda (thunk)
           (broker-with-credit broker thunk credits: 1 tier: 'scheme))))
    (values on-suspend on-resume on-slice)))

;; Key-aware tier & memory-weight hooks for `make-memo-engine` (`on-key-slice:`).
;; Allows Scheme frontend rules (`'scheme`, bounded to P-cores) and external native C/gsc jobs
;; (`'native`, full CPU budget bounded by `max-mem-mb`) to coexist cleanly in one Memo graph!
(def (broker-memo-key-hooks (broker :- SMPResourceBroker)
                            tier-fn: (tier-fn (lambda (_key) 'scheme))
                            mem-fn: (mem-fn (lambda (_key) 0)))
  (let ((on-suspend (lambda () (broker-suspend-current-credit! broker)))
        (on-resume  (lambda () (broker-resume-current-credit! broker)))
        (on-key-slice
         (lambda (key thunk)
           (broker-with-credit broker thunk
                               credits: 1
                               mem-mb: (mem-fn key)
                               tier: (tier-fn key)))))
    (values on-suspend on-resume on-key-slice)))

;;;----------------------------------------------------------------------------
;;; Monitored OS Subprocess Execution with Physical Waitpid Drain (inv_PhysicalDrain)

(def (drain-reader-u8vector (reader : Reader))
  (let ((out (open-output-u8vector))
        (buf (make-u8vector 4096)))
    (let loop ()
      (let ((n (reader.read buf 0 4096 0)))
        (if (fx= n 0)
          (get-output-u8vector out)
          (begin
            (write-subu8vector buf 0 n out)
            (loop)))))))

;; Run an external OS subprocess under the single global broker CPU credit budget.
;; Credit is acquired BEFORE spawn and released ONLY AFTER physical OS termination (waitpid)
;; and process-group cleanup via `:std/os/process` (`gxexec: #t` by default when available).
(def (broker-run-process (broker :- SMPResourceBroker)
                         (path : :string)
                         argv
                         tier: (tier 'native)
                         credits: (credits 1)
                         directory: (directory (current-directory))
                         environment: (environment #f)
                         timeout: (timeout #f)
                         grace: (grace 2)
                         gxexec: (gxexec? #t)
                         stderr-to-stdout: (merged? #f)
                         inherit-credit?: (inherit-credit? #f))
  (let ((lease (if inherit-credit?
                 (begin (broker-bump-tier! broker tier) #f)
                 (broker-acquire! broker credits: credits tier: tier)))
        (js-mode #f)
        (t0 (* 1000.0 (time->seconds (current-time)))))
    (unwind-protect
      (begin
;; Gate concurrent OS subprocesses across nested brokers via
        ;; the global POSIX FIFO jobserver. The 1st active subprocess claims the
        ;; process's implicit self-token (`phys-self-busy` CAS 0->1, zero deadlock);
        ;; 2nd+ concurrent subprocesses acquire a FIFO token and return it strictly
        ;; after physical `waitpid` drain completes.
        (when (jobserver-active?)
          (let ((self-box (SMPResourceBroker-phys-self-busy broker)))
            (let jloop ()
              (cond
               ((not (jobserver-active?))
                (void))
               ((fx= (atomic-fxbox-compare-and-swap! self-box 0 1 (memory-order acquire-release)) 0)
                (set! js-mode 'self))
               ((jobserver-try-acquire!)
                (set! js-mode 'fifo))
               (else
                (thread-sleep! 0.01)
                (jloop))))))
        (let* ((now-phys (fx+ (atomic-fxbox-fetch-add! (SMPResourceBroker-physical-running broker)
                                                       1 (memory-order acquire-release))
                              1))
               (_ (atomic-fxbox-record-max! (SMPResourceBroker-peak-physical broker) now-phys))
               (proc #f)
               (out-bytes (u8vector))
               (err-bytes (u8vector))
               (timed-out? #f)
               (exit-info #f))
          (unwind-protect
            (begin
              (set! proc
                (if environment
                  (start-process! path argv
                                  environment: environment
                                  directory: directory
                                  stdin-redirection: #f
                                  stderr-to-stdout: merged?
                                  grace: grace
                                  gxexec: gxexec?)
                  (start-process! path argv
                                  directory: directory
                                  stdin-redirection: #f
                                  stderr-to-stdout: merged?
                                  grace: grace
                                  gxexec: gxexec?)))
              (using (p proc : Process)
                ;; Drain stdout & stderr concurrently while waiting for physical exit!
                (with-nursery
                 (lambda (nur)
                   (nursery-spawn/name nur 'broker-stdout
                     (lambda () (set! out-bytes (drain-reader-u8vector (p.stdout)))))
                   (let ((er (p.stderr)))
                     (when er
                       (nursery-spawn/name nur 'broker-stderr
                         (lambda () (set! err-bytes (drain-reader-u8vector er))))))
                   (with-catch
                    (lambda (exn)
                      (if (timeout-error? exn)
                        (begin
                          (set! timed-out? #t)
                          (p.stop)
                          (set! exit-info (p.wait)))
                        (begin
                          (p.stop)
                          (p.wait)
                          (raise exn))))
                    (lambda ()
                      (set! exit-info (p.wait timeout: timeout)))))
                 name: 'std/make/broker/proc))
              (let ((t1 (* 1000.0 (time->seconds (current-time)))))
                (BrokerProcessResult
                 (and exit-info (ProcessExit-code exit-info))
                 (and exit-info (ProcessExit-signal exit-info))
                 out-bytes
                 err-bytes
                 (- t1 t0)
                 timed-out?)))
            (begin
              (when proc
                (using (p proc : Process)
                  (unless exit-info
                    (with-catch
                     (lambda (e)
                       (unless (io-closed-error? e)
                         (raise e)))
                     (lambda () (p.stop) (p.wait))))
                  (p.close)))
              ;; Physical drain complete BEFORE decrementing physical-running!
              (atomic-fxbox-fetch-sub! (SMPResourceBroker-physical-running broker)
                                       1 (memory-order acquire-release))))))
      ;; Jobserver token & broker credit released strictly AFTER physical OS process termination!
      (begin
        (let ((m js-mode))
          (set! js-mode #f)
          (cond
           ((eq? m 'fifo) (jobserver-release!))
           ((eq? m 'self)
            (atomic-fxbox-set! (SMPResourceBroker-phys-self-busy broker) 0 (memory-order release)))))
        (when lease
          (broker-release! broker lease))))))

(def (broker-stats (broker :- SMPResourceBroker))
  (list max-cpu: (SMPResourceBroker-max-cpu broker)
        max-scheme-cpu: (SMPResourceBroker-max-scheme-cpu broker)
        max-mem-mb: (SMPResourceBroker-max-mem-mb broker)
        active-cpu: (broker-active-cpu broker)
        peak-active-cpu: (atomic-fxbox-ref (SMPResourceBroker-peak-active-cpu broker) (memory-order acquire))
        active-scheme-cpu: (broker-active-scheme-cpu broker)
        peak-scheme-cpu: (atomic-fxbox-ref (SMPResourceBroker-peak-scheme-cpu broker) (memory-order acquire))
        active-mem-mb: (broker-active-mem-mb broker)
        peak-mem-mb: (atomic-fxbox-ref (SMPResourceBroker-peak-mem-mb broker) (memory-order acquire))
        physical-running: (broker-physical-running broker)
        peak-physical: (atomic-fxbox-ref (SMPResourceBroker-peak-physical broker) (memory-order acquire))
        total-acquires: (atomic-fxbox-ref (SMPResourceBroker-total-acquires broker) (memory-order acquire))
        delegation-suspends: (atomic-fxbox-ref (SMPResourceBroker-delegation-suspends broker) (memory-order acquire))
        delegation-resumes: (atomic-fxbox-ref (SMPResourceBroker-delegation-resumes broker) (memory-order acquire))
        tier-scheme: (atomic-fxbox-ref (SMPResourceBroker-tier-scheme broker) (memory-order acquire))
        tier-native: (atomic-fxbox-ref (SMPResourceBroker-tier-native broker) (memory-order acquire))
        tier-test: (atomic-fxbox-ref (SMPResourceBroker-tier-test broker) (memory-order acquire))))

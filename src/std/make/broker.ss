;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; B4_SMPResourceBroker: Single Global SMP CPU Credit Budget, One-Shot Capacity Delegation,
;;; and Monitored OS Process-Group Execution with Physical Waitpid Drain.
;;;
;;; Implements Model 36 (unified_resource_broker_pipeline.qnt):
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

(import (only-in :gerbil/compiler/base available-build-cores)
        :std/error
        :std/io
        :std/os/process
        :std/sync/atomic
        :std/sync/nursery
        :std/sync/semaphore
        :std/time/timeout)
(export
  BrokerLease BrokerLease?
  BrokerLease-credits
  BrokerLease-tier
  BrokerProcessResult BrokerProcessResult?
  BrokerProcessResult-exit-code
  BrokerProcessResult-signal
  BrokerProcessResult-stdout
  BrokerProcessResult-stderr
  BrokerProcessResult-elapsed-ms
  BrokerProcessResult-timed-out?
  SMPResourceBroker SMPResourceBroker?
  make-resource-broker
  broker-max-cpu
  broker-active-cpu
  broker-physical-running
  broker-acquire!
  broker-release!
  broker-with-credit
  broker-memo-hooks
  broker-run-process
  broker-stats)

;;;----------------------------------------------------------------------------
;;; Data Structures & Atomic Max Helper

(defstruct BrokerLease
  (credits    ; fixnum >= 1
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
   cpu-sem              ; :std/sync/semaphore (Model 6 lock-free fast-path counting sem)
   active-cpu           ; atomic-fxbox: currently held CPU credits
   peak-active-cpu      ; atomic-fxbox: observed max active-cpu (must stay <= max-cpu)
   physical-running     ; atomic-fxbox: currently live OS child processes
   peak-physical        ; atomic-fxbox: observed max physical-running
   total-acquires       ; atomic-fxbox
   delegation-suspends  ; atomic-fxbox
   delegation-resumes   ; atomic-fxbox
   tier-scheme          ; atomic-fxbox
   tier-native          ; atomic-fxbox (gsc/cc/link/native)
   tier-test)           ; atomic-fxbox
  final: #t)

(def (atomic-fxbox-record-max! box val)
  (let loop ()
    (let ((cur (atomic-fxbox-ref box (memory-order acquire))))
      (when (fx> val cur)
        (unless (fx= (atomic-fxbox-compare-and-swap! box cur val (memory-order acquire-release)) cur)
          (loop))))))

(def (make-resource-broker max-cpu: (max-cpu #f))
  (let ((cap (max 1 (or max-cpu (available-build-cores)))))
    (SMPResourceBroker
     cap
     (make-semaphore cap 'std/make/broker/cpu)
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

(def (broker-max-cpu (broker :- SMPResourceBroker))
  (SMPResourceBroker-max-cpu broker))

(def (broker-active-cpu (broker :- SMPResourceBroker))
  (atomic-fxbox-ref (SMPResourceBroker-active-cpu broker) (memory-order acquire)))

(def (broker-physical-running (broker :- SMPResourceBroker))
  (atomic-fxbox-ref (SMPResourceBroker-physical-running broker) (memory-order acquire)))

;;;----------------------------------------------------------------------------
;;; Credit Acquire / Release (Exact-Once CAS Guard: inv_NoBudgetCorruption)

(def (broker-bump-tier! (broker :- SMPResourceBroker) tier)
  (cond
   ((eq? tier 'scheme)
    (atomic-fxbox-fetch-add! (SMPResourceBroker-tier-scheme broker) 1 (memory-order relaxed)))
   ((eq? tier 'test)
    (atomic-fxbox-fetch-add! (SMPResourceBroker-tier-test broker) 1 (memory-order relaxed)))
   (else
    (atomic-fxbox-fetch-add! (SMPResourceBroker-tier-native broker) 1 (memory-order relaxed)))))

(def (broker-acquire! (broker :- SMPResourceBroker)
                      credits: (credits 1)
                      tier: (tier 'scheme))
  (let* ((cap (SMPResourceBroker-max-cpu broker))
         (n (max 1 (min credits cap)))
         (sem (SMPResourceBroker-cpu-sem broker))
         (acquired 0)
         (ok? #f))
    (unwind-protect
      (begin
        (let loop ()
          (when (fx< acquired n)
            (semaphore-acquire! sem)
            (set! acquired (fx+ acquired 1))
            (loop)))
        (let ((now-active (fx+ (atomic-fxbox-fetch-add! (SMPResourceBroker-active-cpu broker)
                                                        n (memory-order acquire-release))
                               n)))
          (atomic-fxbox-record-max! (SMPResourceBroker-peak-active-cpu broker) now-active)
          (atomic-fxbox-fetch-add! (SMPResourceBroker-total-acquires broker) 1 (memory-order relaxed))
          (broker-bump-tier! broker tier)
          (set! ok? #t)
          (BrokerLease n tier (make-atomic-fxbox 0))))
      (unless ok?
        (let rloop ((i 0))
          (when (fx< i acquired)
            (semaphore-release! sem)
            (rloop (fx+ i 1))))))))

(def (broker-release! (broker :- SMPResourceBroker) (lease :- BrokerLease))
  (let ((prev (atomic-fxbox-compare-and-swap! (BrokerLease-released? lease)
                                              0 1 (memory-order acquire-release))))
    (unless (fx= prev 0)
      (raise-contract-violation broker-release!
                                "double release of SMPResourceBroker lease"
                                lease))
    (let ((n (BrokerLease-credits lease))
          (sem (SMPResourceBroker-cpu-sem broker)))
      (atomic-fxbox-fetch-sub! (SMPResourceBroker-active-cpu broker) n (memory-order acquire-release))
      (let loop ((i 0))
        (when (fx< i n)
          (semaphore-release! sem)
          (loop (fx+ i 1)))))))

;;;----------------------------------------------------------------------------
;;; Lock-Free Credit Scope & One-Shot Capacity Delegation (inv_NoNestedStarvationDeadlock)

;; Execute `thunk` holding `credits` from `broker` (100% lock-free fast path via semaphore CAS).
(def (broker-with-credit (broker :- SMPResourceBroker)
                         thunk
                         credits: (credits 1)
                         tier: (tier 'scheme))
  (let ((lease (broker-acquire! broker credits: credits tier: tier)))
    (unwind-protect
      (thunk)
      (broker-release! broker lease))))

;; Returns `(values on-suspend on-resume on-slice)` hooks for `make-memo-engine`.
;; `on-slice` wraps each active rule execution slice OUTSIDE the delimited effect prompt:
;;   - When a rule suspends via MemoNeed / MemoNeedAll, the prompt returns #!void normally,
;;     immediately releasing the CPU credit back to the broker BEFORE the carrier moves on.
;;   - When the dependency completes, the resumed slice re-enters `on-slice`, acquiring a fresh
;;     CPU credit on the resuming VP until completion or the next suspension.
;; Zero continuation barriers, zero thread-local lock tables, zero nested starvation deadlock!
(def (broker-memo-hooks (broker :- SMPResourceBroker))
  (let ((on-suspend
         (lambda ()
           (atomic-fxbox-fetch-add! (SMPResourceBroker-delegation-suspends broker)
                                    1 (memory-order relaxed))))
        (on-resume
         (lambda ()
           (atomic-fxbox-fetch-add! (SMPResourceBroker-delegation-resumes broker)
                                    1 (memory-order relaxed))))
        (on-slice
         (lambda (thunk)
           (broker-with-credit broker thunk credits: 1 tier: 'scheme))))
    (values on-suspend on-resume on-slice)))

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
        (t0 (* 1000.0 (time->seconds (current-time)))))
    (unwind-protect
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
                                     1 (memory-order acquire-release)))))
      ;; Credit released strictly AFTER physical OS process termination!
      (when lease
        (broker-release! broker lease)))))

(def (broker-stats (broker :- SMPResourceBroker))
  (list max-cpu: (SMPResourceBroker-max-cpu broker)
        active-cpu: (broker-active-cpu broker)
        peak-active-cpu: (atomic-fxbox-ref (SMPResourceBroker-peak-active-cpu broker) (memory-order acquire))
        physical-running: (broker-physical-running broker)
        peak-physical: (atomic-fxbox-ref (SMPResourceBroker-peak-physical broker) (memory-order acquire))
        total-acquires: (atomic-fxbox-ref (SMPResourceBroker-total-acquires broker) (memory-order acquire))
        delegation-suspends: (atomic-fxbox-ref (SMPResourceBroker-delegation-suspends broker) (memory-order acquire))
        delegation-resumes: (atomic-fxbox-ref (SMPResourceBroker-delegation-resumes broker) (memory-order acquire))
        tier-scheme: (atomic-fxbox-ref (SMPResourceBroker-tier-scheme broker) (memory-order acquire))
        tier-native: (atomic-fxbox-ref (SMPResourceBroker-tier-native broker) (memory-order acquire))
        tier-test: (atomic-fxbox-ref (SMPResourceBroker-tier-test broker) (memory-order acquire))))

;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Host sizing and automatic-budget tests
(import (for-syntax (only-in :gerbil/expander core-resolve-path))
        :std/test
        :std/error
        :std/ensemble/network/config
        (only-in ./supervisor/interface SupervisorConfig)
        (only-in ./resolver/interface ResolverConfig)
        (only-in ./publisher/interface PublisherConfig)
        :std/io/msg/util
        ./config)
(export config-test)

;; Instrument only the OS boundary; production has no public test hook.
(defsyntax (config-test-module stx)
  (syntax-case stx ()
    ((_ name)
     (let (probes 0)
       (def (instrument form)
         (cond
          ((equal? form '(available-memory))
           (set! probes (1+ probes))
           '((current-memory-probe)))
          ((and (pair? form) (eq? (car form) 'export)) '(begin))
          ((pair? form) (cons (instrument (car form)) (instrument (cdr form))))
          (else form)))
       (let (forms
             (call-with-input-file (core-resolve-path "config.ss" (stx-source stx))
               (lambda (port)
                 (let loop ((result []))
                   (let (form (read port))
                     (if (eof-object? form) (reverse result)
                         (loop (cons (instrument form) result))))))))
         (unless (= probes 1) (error "Config probe boundary changed" probes))
         (datum->syntax #'name
           `(module ,(stx-e #'name)
              (export #t)
              (def current-memory-probe (make-parameter (lambda () (error "Unexpected probe"))))
              ,@forms)))))))
(config-test-module instrumented)
(import (prefix-in instrumented fixture/))

(def config-test
  (test-suite "test :std/ensemble/host/config"
    (test-case "normalization retains nested component configuration"
      (let ((supervisor (SupervisorConfig shutdown-order: 'dependency))
            (resolver (ResolverConfig rpc-timeout: 12))
            (publisher (PublisherConfig publication-interval: 900)))
        (using (config (normalize-host-config
                       (HostConfig memory-budget: 6570036
                                   supervisor-config: supervisor
                                   resolver-config: resolver
                                   publisher-config: publisher)) : HostConfig)
          (check (eq? config.supervisor-config supervisor) => #t)
          (check (eq? config.resolver-config resolver) => #t)
          (check (eq? config.publisher-config publisher) => #t)))
      (using (config (normalize-host-config
                     (HostConfig memory-budget: 6570036 resolver-config: #f publisher-config: #f))
                     : HostConfig)
        (check config.resolver-config => #f)
        (check config.publisher-config => #f)))
    (test-case "address book defaults and persistent configuration"
      (using (defaults (normalize-host-config (HostConfig memory-budget: 6570036)) :- HostConfig)
        (check defaults.address-book-path => ":memory:")
        (check defaults.address-book-cleanup-interval => 60))
      (using (custom (normalize-host-config
                     (HostConfig memory-budget: 6570036
                                 address-book-path: "/tmp/host-addresses.db"
                                 address-book-cleanup-interval: 120)) :- HostConfig)
        (check custom.address-book-path => "/tmp/host-addresses.db")
        (check custom.address-book-cleanup-interval => 120))
      (check-exception
       (normalize-host-config (HostConfig memory-budget: 6570036 address-book-path: ""))
       ContractViolation?))
    (test-case "minimum useful capacity and input preservation"
      (def input (HostConfig memory-budget: 6570036 total-connections: 99 connection-memory: 1))
      (using (config (normalize-host-config input) :- HostConfig)
        (check config.memory-budget => 6570036)
        (check config.estimated-memory => 6570036)
        (check config.connection-memory => 663578)
        (check config.stream-memory => 1310720)
        (check config.message-buffer-size => 262144)
        (check config.total-connections => 2)
        (check config.inbound-connections => 1)
        (check config.total-streams => 4)
        (check config.inbound-streams => 3))
      (check (HostConfig-total-connections input) => 99))
    (test-case "remote lifetime and recovery settings normalize unchanged"
      (using (defaults (normalize-host-config (HostConfig memory-budget: 6570036)) :- HostConfig)
        (check defaults.message-ttl => 60)
        (check defaults.actor-output-timeout => 10)
        (check defaults.outbound-queue-limit => 256)
        (check defaults.recovery-attempts => 3)
        (check defaults.retry-delay-initial => .25)
        (check defaults.retry-delay-maximum => 2)
        (check defaults.cooldown-initial => 5)
        (check defaults.cooldown-maximum => 60))
      (using (custom
              (normalize-host-config
               (HostConfig memory-budget: 6570036 message-ttl: 17
                           actor-output-timeout: 3/2 outbound-queue-limit: 7
                           recovery-attempts: 9
                           retry-delay-initial: 1/8 retry-delay-maximum: 3/2
                           cooldown-initial: 7/2 cooldown-maximum: 41))
              :- HostConfig)
        ;; Check supplied values independently of the normalization under test.
        (check custom.message-ttl => 17)
        (check custom.actor-output-timeout => 3/2)
        (check custom.outbound-queue-limit => 7)
        (check custom.recovery-attempts => 9)
        (check custom.retry-delay-initial => 1/8)
        (check custom.retry-delay-maximum => 3/2)
        (check custom.cooldown-initial => 7/2)
        (check custom.cooldown-maximum => 41)
        (for-each
         (lambda ((accessor :- :procedure))
           (check (accessor (normalize-host-config custom)) => (accessor custom)))
         [HostConfig-message-ttl HostConfig-actor-output-timeout
          HostConfig-outbound-queue-limit HostConfig-recovery-attempts
          HostConfig-retry-delay-initial HostConfig-retry-delay-maximum
          HostConfig-cooldown-initial HostConfig-cooldown-maximum])))
    (test-case "invalid remote lifetime and recovery settings are rejected"
      (for-each
       (lambda ((construct :- :procedure))
         (check-exception (normalize-host-config (construct)) ContractViolation?))
       [(lambda () (HostConfig memory-budget: 6570036 message-ttl: 0))
        (lambda () (HostConfig memory-budget: 6570036 message-ttl: 1.0))
        (lambda () (HostConfig memory-budget: 6570036 actor-output-timeout: 0))
        (lambda () (HostConfig memory-budget: 6570036 actor-output-timeout: +inf.0))
        (lambda () (HostConfig memory-budget: 6570036 outbound-queue-limit: 0))
        (lambda () (HostConfig memory-budget: 6570036 outbound-queue-limit: -1))
        (lambda () (HostConfig memory-budget: 6570036 outbound-queue-limit: 65537))
        (lambda () (HostConfig memory-budget: 6570036 outbound-queue-limit: 17.0))
        (lambda () (HostConfig memory-budget: 6570036 recovery-attempts: 0))
        (lambda () (HostConfig memory-budget: 6570036 recovery-attempts: 1025))
        (lambda () (HostConfig memory-budget: 6570036 retry-delay-initial: 2 retry-delay-maximum: 1))
        (lambda () (HostConfig memory-budget: 6570036 cooldown-initial: 61 cooldown-maximum: 60))]))
    (test-case "each remote duration rejects nonpositive and nonfinite values"
      (for-each
       (lambda (field)
         (for-each
          (lambda (value)
            ;; Change one field at a time; all other inputs remain valid defaults.
            (def config (HostConfig memory-budget: 6570036))
            (slot-set! config field value)
            (check-exception (normalize-host-config config) ContractViolation?))
          [0 -1 +inf.0 -inf.0 +nan.0]))
       '(address-book-cleanup-interval actor-output-timeout retry-delay-initial retry-delay-maximum
         cooldown-initial cooldown-maximum)))
    (test-case "reject insufficient and negative budgets"
      (for-each
       (lambda (budget)
         (check-exception (normalize-host-config (HostConfig memory-budget: budget)) ContractViolation?))
       [-1 0 1 6570035]))
    (test-case "ceiling requires sufficient budget, including bignums"
      (for-each
       (lambda (budget)
         (using (config (normalize-host-config (HostConfig memory-budget: budget)) :- HostConfig)
           (check config.total-connections => 512)
           (check config.inbound-connections => 384)
           (check config.outbound-connections => 512)
           (check config.total-streams => 4096)
           (check config.inbound-streams => 3072)
           (check config.outbound-streams => 4096)
           (check config.estimated-memory => 5708461056)))
       [5708461056 1152921504606846976]))
    (test-case "budget and directional invariants across sizing boundaries"
      (for-each
       (lambda (budget)
         (using (config (normalize-host-config (HostConfig memory-budget: budget)) :- HostConfig)
           (check (<= config.estimated-memory budget) => #t)
           (check (<= 2 config.total-connections 512) => #t)
           (check (<= 4 config.total-streams 4096) => #t)
           (check config.outbound-connections => config.total-connections)
           (check config.outbound-streams => config.total-streams)
           (check config.inbound-connections => (quotient (* 3 config.total-connections) 4))
           (check config.inbound-streams => (quotient (* 3 config.total-streams) 4))
           (check config.estimated-memory
                  => (+ (* config.connection-memory config.total-connections)
                        (* config.stream-memory config.total-streams)))))
       [6570036 6570037 22298675 22298676 33448013 33448014 1073741824 5708461055]))
    (test-case "caller ceilings can exceed defaults or reduce capacity"
      (using (config (normalize-host-config
                      (HostConfig memory-budget: 1152921504606846976)
                      max-connections: 4096 max-streams: 32768) :- HostConfig)
        (check config.total-connections => 4096)
        (check config.total-streams => 32768)
        (check config.inbound-connections => 3072)
        (check config.inbound-streams => 24576)
        (check config.outbound-connections => 4096)
        (check config.outbound-streams => 32768)
        (check config.estimated-memory => (+ (* 4096 663578) (* 32768 1310720))))
      (using (config (normalize-host-config
                      (HostConfig memory-budget: 1152921504606846976)
                      max-connections: 2 max-streams: 4) :- HostConfig)
        (check config.total-connections => 2)
        (check config.total-streams => 4))
      (using (config (normalize-host-config
                      (HostConfig memory-budget: 6570036)
                      max-connections: 4096 max-streams: 32768) :- HostConfig)
        (check config.total-connections => 2)
        (check config.total-streams => 4)))
    (test-case "invalid overrides and incompatible local capacity are rejected"
      (def input (HostConfig memory-budget: 1073741824))
      (check-exception (normalize-host-config input max-connections: 1) ContractViolation?)
      (check-exception (normalize-host-config input max-streams: 3) ContractViolation?)
      (check-exception (normalize-host-config input max-streams: 4.0) ContractViolation?)
      (check-exception (normalize-host-config input memory-divisor: 0) ContractViolation?)
      (check-exception (normalize-host-config input memory-divisor: -1) ContractViolation?)
      (check-exception (normalize-host-config input memory-divisor: 1/2) ContractViolation?)
      (check-exception
       (normalize-host-config
        (HostConfig memory-budget: 1073741824
                    network-limits: (NetworkLimits connection-limits: (ConnectionLimits total-streams: 1)))
        max-connections: 3)
       ContractViolation?))
    (test-case "aggregate retains user settings without mutating them"
      (def network (NetworkConfig connection-ttl: 90))
      (def limits (NetworkLimits pending-connections: 7 election-history: 8))
      (def input (HostConfig network-config: network network-limits: limits
                             maximum-message-size: 65532 memory-budget: 1073741824))
      (using (config (normalize-host-config input) :- HostConfig)
        (check (eq? config.network-config network) => #t)
        (check (eq? config.network-limits limits) => #t)
        (check config.maximum-message-size => 65532)
        (check config.message-buffer-size => 65536)
        (check config.stream-memory => 1114112)
        (check (HostConfig-estimated-memory input) => 0)
        (check (NetworkLimits-pending-connections limits) => 7)
        (check (NetworkConfig-connection-ttl network) => 90)
        (using (again (normalize-host-config config) :- HostConfig)
          (check again.estimated-memory => config.estimated-memory)
          (check (eq? again.network-limits limits) => #t))))
    (test-case "configured network buffers and message capacity determine unit costs"
      (def limits
        (NetworkLimits
         connection-limits:
         (ConnectionLimits hello-payload: 8192 data-payload: 131072 control-payload: 32768
                           pending-control-bytes: 524288
                           stream-limits: (StreamLimits recv-window: 65536 outbound-buffer: 131072))))
      (using (config (normalize-host-config
                      (HostConfig network-limits: limits maximum-message-size: 65532
                                  memory-budget: 1073741824)) :- HostConfig)
        (check config.connection-memory => 933914)
        (check config.stream-memory => 786432)
        (check config.estimated-memory
               => (+ (* 933914 config.total-connections) (* 786432 config.total-streams))))
      (using ((small (normalize-host-config (HostConfig memory-budget: 1073741824)) :- HostConfig)
              (large (normalize-host-config
                       (HostConfig memory-budget: 1073741824
                                   network-limits:
                                   (NetworkLimits connection-limits:
                                     (ConnectionLimits stream-limits:
                                       (StreamLimits recv-window: 1048576 outbound-buffer: 1048576)))))
                     :- HostConfig))
        (check (- large.stream-memory small.stream-memory) => 1572864)
        (check (< large.total-streams small.total-streams) => #t)
        (check (< large.total-connections small.total-connections) => #t)))
    (test-case "message limit includes the prefix and follows allocation rounding"
      (using ((small (normalize-host-config
                       (HostConfig maximum-message-size: 262140 memory-budget: 1073741824)) :- HostConfig)
              (large (normalize-host-config
                       (HostConfig maximum-message-size: 262141 memory-budget: 1073741824)) :- HostConfig))
        (check small.message-buffer-size => 262144)
        (check large.message-buffer-size => 524288)
        (check (- large.stream-memory small.stream-memory) => 262144)
        (check (< large.total-streams small.total-streams) => #t))
      (for-each
       (lambda (limit)
         (check-exception
          (normalize-host-config (HostConfig maximum-message-size: limit memory-budget: 1073741824))
          ContractViolation?))
       [-1 268435453])
      (check (HostConfig-message-buffer-size
              (normalize-host-config (HostConfig maximum-message-size: 0 memory-budget: 1073741824))) => 4)
      (check (HostConfig-message-buffer-size
              (normalize-host-config
               (HostConfig maximum-message-size: maximum-message-size-limit
                           memory-budget: 1152921504606846976))) => 268435456))
    (test-case "configured receive window must fit native capacity"
      (def input
        (HostConfig memory-budget: 1152921504606846976
                    network-limits: (NetworkLimits connection-limits:
                                      (ConnectionLimits stream-limits:
                                        (StreamLimits recv-window: #x80000000)))))
      (if (fixnum? #x80000000)
        (check (> (HostConfig-stream-memory (normalize-host-config input)) #x80000000) => #t)
        (check-exception (normalize-host-config input) ContractViolation?)))
    (test-case "local stream caps constrain the ratio and aggregate capacity"
      (for-each
       (lambda (limit)
         (using (config (normalize-host-config
                         (HostConfig memory-budget: 1152921504606846976
                                     network-limits: (NetworkLimits connection-limits:
                                                       (ConnectionLimits total-streams: limit)))) :- HostConfig)
           (check config.total-connections => 512)
           (check config.total-streams => (* 512 limit))))
       [1 2 4 8])
      (using (config (normalize-host-config
                      (HostConfig memory-budget: 7897192
                                  network-limits: (NetworkLimits connection-limits:
                                                    (ConnectionLimits total-streams: 1)))) :- HostConfig)
        (check config.total-connections => 4)
        (check config.total-streams => 4))
      (check-exception
       (normalize-host-config
        (HostConfig memory-budget: 1073741824
                    network-limits: (NetworkLimits connection-limits: (ConnectionLimits total-streams: 0))))
       ContractViolation?))
    (test-case "explicit budget bypasses the probe"
      (def config (fixture/normalize-host-config (fixture/HostConfig memory-budget: 6570036)))
      (check (fixture/HostConfig-memory-budget config) => 6570036)
      (check-exception
       (fixture/normalize-host-config (fixture/HostConfig memory-budget: 0)) ContractViolation?))
    (test-case "automatic budget resolves once and normalization is stable"
      (def calls 0)
      (parameterize ((fixture/current-memory-probe
                      (lambda () (set! calls (1+ calls)) 26280147)))
        (def config (fixture/normalize-host-config (fixture/HostConfig)))
        (check (fixture/HostConfig-memory-budget config) => 6570036)
        (check calls => 1)
        (check (fixture/HostConfig-memory-budget (fixture/normalize-host-config config)) => 6570036)
        (check calls => 1)))
    (test-case "memory divisor changes only automatic budgets"
      (def calls 0)
      (parameterize ((fixture/current-memory-probe
                      (lambda () (set! calls (1+ calls)) 26280147)))
        (def config (fixture/normalize-host-config (fixture/HostConfig) memory-divisor: 2))
        (check (fixture/HostConfig-memory-budget config) => 13140073)
        (check calls => 1)
        (check (fixture/HostConfig-memory-budget
                (fixture/normalize-host-config config memory-divisor: 8)) => 13140073)
        (check calls => 1))
      (check (fixture/HostConfig-memory-budget
              (fixture/normalize-host-config
               (fixture/HostConfig memory-budget: 6570036) memory-divisor: 1024)) => 6570036))
    (test-case "automatic probe failure is propagated"
      (parameterize ((fixture/current-memory-probe (lambda () (raise 'probe-failed))))
        (check (with-catch values (lambda () (fixture/normalize-host-config (fixture/HostConfig))))
               => 'probe-failed)))))

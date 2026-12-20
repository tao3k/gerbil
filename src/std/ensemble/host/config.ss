;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Host memory-budget sizing; no admission enforcement
(import ./util
        :std/error
        :std/serde/interface
        :std/serde/deserialize
        :std/os/memory
        :std/io/msg/util
        (only-in :std/io/bio/cache default-buffer-size)
        :std/ensemble/network/config
        (only-in ./supervisor/interface SupervisorConfig)
        (only-in ./resolver/interface ResolverConfig)
        (only-in ./publisher/interface PublisherConfig)
        (only-in :std/ensemble/network/wire frame-header-size))
(export (struct-out HostConfig)
        normalize-host-config)

;; Network settings and the payload limit are input policy, alongside the budget.
;; Treat the aggregate and its shared nested configuration as immutable in use.
(defclass HostConfig
  ((address-book-path             : :string := ":memory:")
   (address-book-cleanup-interval : :real := 60)
   (network-config                : NetworkConfig := (NetworkConfig))
   (network-limits                : NetworkLimits := (NetworkLimits))
   (supervisor-config             : SupervisorConfig := (SupervisorConfig))
   (resolver-config               :? ResolverConfig := (ResolverConfig))
   (publisher-config              :? PublisherConfig := (PublisherConfig))
   (maximum-message-size          : :fixnum := 262140)
   (message-ttl                   : :integer := 60)
   (actor-output-timeout          : :real := 10)
   (outbound-queue-limit          : :fixnum := 256)
   (recovery-attempts             : :fixnum := 3)
   (retry-delay-initial           : :real := .25)
   (retry-delay-maximum           : :real := 2)
   (cooldown-initial              : :real := 5)
   (cooldown-maximum              : :real := 60)
   (memory-budget                 :? :integer := #f)
   (message-buffer-size           : :fixnum := 0)
   (connection-memory             : :integer := 0)
   (stream-memory                 : :integer := 0)
   (estimated-memory              : :integer := 0)
   (total-connections             : :fixnum  := 0)
   (inbound-connections           : :fixnum  := 0)
   (outbound-connections          : :fixnum  := 0)
   (total-streams                 : :fixnum  := 0)
   (inbound-streams               : :fixnum  := 0)
   (outbound-streams              : :fixnum  := 0))
  final: #t)

(defobject-untaint HostConfig)

;; Only non-buffer costs remain estimates; configured byte capacities are exact.
;; These allowances are NOT retained-object or RSS bounds; see config.md.
(def host-connection-overhead-estimate 196608)
(def host-stream-overhead-estimate 229376)
(def host-zlib-state-estimate 262144)
(def host-maximum-recovery-attempts 1024)
(def host-maximum-outbound-queue-limit 65536)

(def (validate-host-lifetime-config! (config : HostConfig))
  => :void
  (when (string-empty? config.address-book-path)
    (raise-bad-argument normalize-host-config "nonempty address-book path"))
  (unless (and (exact-integer? config.message-ttl) (positive? config.message-ttl))
    (raise-bad-argument normalize-host-config "positive exact message TTL" config.message-ttl))
  (for-each
   (lambda ((setting :- :pair))
     (unless (positive-finite-real? (cdr setting))
       (raise-bad-argument normalize-host-config "positive finite duration"
                           (car setting) (cdr setting))))
   [[address-book-cleanup-interval: . config.address-book-cleanup-interval]
    [actor-output-timeout: . config.actor-output-timeout]
    [retry-delay-initial: . config.retry-delay-initial]
    [retry-delay-maximum: . config.retry-delay-maximum]
    [cooldown-initial: . config.cooldown-initial]
    [cooldown-maximum: . config.cooldown-maximum]])
  (unless (and (positive? config.recovery-attempts)
               (fx<= config.recovery-attempts host-maximum-recovery-attempts))
    (raise-bad-argument normalize-host-config "bounded positive recovery attempt count"
                        config.recovery-attempts host-maximum-recovery-attempts))
  (unless (and (positive? config.outbound-queue-limit)
               (fx<= config.outbound-queue-limit host-maximum-outbound-queue-limit))
    (raise-bad-argument normalize-host-config "bounded positive outbound queue limit"
                        config.outbound-queue-limit host-maximum-outbound-queue-limit))
  (when (> config.retry-delay-initial config.retry-delay-maximum)
    (raise-bad-argument normalize-host-config "retry initial delay at most maximum"
                        config.retry-delay-initial config.retry-delay-maximum))
  (when (> config.cooldown-initial config.cooldown-maximum)
    (raise-bad-argument normalize-host-config "cooldown initial duration at most maximum"
                        config.cooldown-initial config.cooldown-maximum)))

;; Resolve once; an explicit budget never invokes the OS probe. Keep arithmetic
;; generic until counts have been bounded, including on 32-bit hosts.
(def (normalize-host-config (config : HostConfig)
                            max-connections: (max-connections : :fixnum := 512)
                            max-streams:     (max-streams     : :fixnum := 4096)
                            memory-divisor:  (memory-divisor  : :integer := 4))
  => HostConfig
  (unless (>= max-connections 2)
    (raise-bad-argument normalize-host-config "connection ceiling of at least two" max-connections))
  (unless (>= max-streams 4)
    (raise-bad-argument normalize-host-config "stream ceiling of at least four" max-streams))
  (unless (positive? memory-divisor)
    (raise-bad-argument normalize-host-config "positive memory divisor" memory-divisor))
  (check-message-size-limit normalize-host-config config.maximum-message-size)
  (validate-host-lifetime-config! config)
  (host-config-for-budget
   config
   (or config.memory-budget (quotient (available-memory) memory-divisor))
   max-connections
   max-streams))

;; Aim for eight streams per connection, with useful bidirectional capacity at
;; the minimum budget. Caller-supplied ceilings keep derived counts within fixnums.
(def (host-config-for-budget (config          : HostConfig)
                            (budget          : :integer)
                            (max-connections : :fixnum)
                            (max-streams     : :fixnum))
  => HostConfig
  (using ((network config.network-limits :- NetworkLimits)
          (connection network.connection-limits :- ConnectionLimits)
          (stream connection.stream-limits :- StreamLimits))
    (unless (fixnum? stream.recv-window)
      (raise-bad-argument normalize-host-config "receive window within native capacity"
                          stream.recv-window))
    (unless (positive? connection.total-streams)
      (raise-bad-argument normalize-host-config "positive per-connection stream capacity"
                          connection.total-streams))
    (let* ((message-buffer (message-buffer-capacity (fx+ config.maximum-message-size 4)))
           ;; Control headers and in-flight controls are already charged to Q.
           ;; DATA output borrows a ring; the reader owns one current payload.
           (connection-cost (+ connection.pending-control-bytes
                               (max connection.control-payload connection.data-payload)
                               (* 2 connection.hello-payload)
                               (* 2 connection.control-payload)
                               (* 2 frame-header-size)
                               host-connection-overhead-estimate))
           (stream-cost (+ stream.recv-window stream.outbound-buffer message-buffer
                           default-buffer-size host-zlib-state-estimate
                           host-stream-overhead-estimate))
           (per-connection connection.total-streams)
           (ratio (min 8 per-connection))
           (minimum-connections (max 2 (quotient (+ per-connection 3) per-connection)))
           (minimum (+ (* minimum-connections connection-cost) (* 4 stream-cost))))
      (unless (>= max-connections minimum-connections)
        (raise-bad-argument normalize-host-config
                            "connection ceiling sufficient for four configured streams"
                            max-connections minimum-connections))
      (unless (>= budget minimum)
        (raise-bad-argument normalize-host-config
                            "memory-budget sufficient for configured connections and four streams"
                            budget minimum))
      (let* ((connections (min max-connections (max minimum-connections
                                       (quotient budget (+ connection-cost (* ratio stream-cost))))))
             (streams (min max-streams (* connections per-connection)
                           (quotient (- budget (* connections connection-cost)) stream-cost))))
        (HostConfig
         address-book-path: config.address-book-path
         address-book-cleanup-interval: config.address-book-cleanup-interval
         network-config: config.network-config
         network-limits: config.network-limits
         supervisor-config: config.supervisor-config
         resolver-config: config.resolver-config
         publisher-config: config.publisher-config
         maximum-message-size: config.maximum-message-size
         message-ttl: config.message-ttl
         actor-output-timeout: config.actor-output-timeout
         outbound-queue-limit: config.outbound-queue-limit
         recovery-attempts: config.recovery-attempts
         retry-delay-initial: config.retry-delay-initial
         retry-delay-maximum: config.retry-delay-maximum
         cooldown-initial: config.cooldown-initial
         cooldown-maximum: config.cooldown-maximum
         memory-budget: budget
         message-buffer-size: message-buffer
         connection-memory: connection-cost
         stream-memory: stream-cost
         estimated-memory: (+ (* connections connection-cost) (* streams stream-cost))
         total-connections: connections
         inbound-connections: (quotient (* 3 connections) 4)
         outbound-connections: connections
         total-streams: streams
         inbound-streams: (quotient (* 3 streams) 4)
         outbound-streams: streams)))))

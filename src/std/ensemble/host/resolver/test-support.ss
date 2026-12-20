;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Bounded deterministic test relay and recording actor-host fixture
(import :std/error
        :std/interface
        :std/actor/message
        :std/actor/host
        (only-in :std/actor/state actor-local-name)
        :std/actor/serde
        :std/ensemble/host/addrbook/codec
        ./interface)
(export test-resolver-relay
        test-resolver-relay?
         new-test-resolver-relay
         test-resolver-relay-ingress!
         test-resolver-relay-send!
         test-resolver-relay-receive!
        test-resolver-relay-sent
        test-resolver-relay-drop-next!
        test-resolver-relay-reorder!
        test-resolver-relay-close!
        recording-actor-host
        recording-actor-host?
         recording-actor-host-name
         recording-actor-host-registered
         recording-actor-host-registration-threads
         recording-actor-host-sent
        recording-actor-host-closed?
        new-recording-actor-host)

;; --- Bounded deterministic test relay ---
;; A transport-only fixture that queues wire envelopes, enforces encoded-byte
;; limits in both directions, and provides bounded observation history.  It
;; does NOT implement actor-host semantics, authentication, or routing.
;; Packet capacity is independent of resolver domain configuration.
(defclass test-resolver-relay
  ((maximum-packet-bytes : :fixnum)
   (maximum-queue :  :fixnum)
   (mutex         :  :mutex)
   (front         :  :list)
   (back          :  :list)
   (count         :  :fixnum)
   (sent-log      :  :list)
   (max-history   :  :fixnum)
   (drop-next?    :  :boolean)
   (closed?       :  :boolean))
  final: #t)

(def (new-test-resolver-relay maximum-packet-bytes: (maximum-packet-bytes : :fixnum := 262144)
                              maximum-queue: (maximum-queue : :fixnum := 64))
  => test-resolver-relay
  (unless (fx> maximum-packet-bytes 0)
    (raise-bad-argument new-test-resolver-relay "positive packet byte limit"
                        maximum-packet-bytes))
  (unless (fx> maximum-queue 0)
    (raise-bad-argument new-test-resolver-relay "positive queue capacity"
                        maximum-queue))
  (test-resolver-relay
   maximum-packet-bytes: maximum-packet-bytes
   maximum-queue: maximum-queue
   mutex: (make-mutex 'test-resolver-relay)
   front: []
   back: []
   count: 0
   sent-log: []
   max-history: maximum-queue
   drop-next?: #f
   closed?: #f))

(defrule (with-test-relay self body ...)
  (using (relay self :- test-resolver-relay)
    (do-with-lock relay.mutex
      (when relay.closed?
        (raise-io-closed test-resolver-relay "test relay is closed"))
      body ...)))

(def (test-resolver-relay-enqueue! (self     : test-resolver-relay)
                                   (envelope : Envelope))
  => :void
  (when (fx>= self.count self.maximum-queue)
    (raise-resolver-error test-resolver-relay-enqueue!
                          resolver-error-busy "test relay queue is full"))
  (set! self.back (cons envelope self.back))
  (set! self.count (fx+ self.count 1)))

(def (test-resolver-relay-dequeue! (self : test-resolver-relay))
  => (Maybe Envelope)
  (when (null? self.front)
    (set! self.front (reverse! self.back))
    (set! self.back []))
  (if (null? self.front)
    #f
    (let (envelope (car self.front))
      (set! self.front (cdr self.front))
      (set! self.count (fx- self.count 1))
      envelope)))

;; Bound encoded ingress before generic actor decoding.  This simulates the
;; Host's ingress cap: oversized packets are rejected before enqueue.
(def (test-resolver-relay-ingress! (self      : test-resolver-relay)
                                   (bytes     : :u8vector)
                                   permitted: (permitted? : :boolean := #t))
  => Envelope
  (with-test-relay self
    (unless permitted?
      (raise-resolver-error test-resolver-relay-ingress!
                            resolver-error-denied
                            "test harness denied resolver ingress"))
    (when (fx> (u8vector-length bytes) self.maximum-packet-bytes)
      (raise-resolver-error test-resolver-relay-ingress!
                            resolver-error-invalid-request
                            "resolver payload exceeds ingress limit"
                            (u8vector-length bytes)
                            self.maximum-packet-bytes))
    (using (envelope (unmarshal-envelope bytes) :- Envelope)
      (test-resolver-relay-enqueue! self envelope)
      envelope)))

;; Simulated remote send enforces the encoded cap and records the attempt.
;; Oversized packets are rejected and never recorded as accepted observations.
(def (test-resolver-relay-send! (self     : test-resolver-relay)
                                (bytes    : :u8vector))
  => :void
  (with-test-relay self
    (when (fx> (u8vector-length bytes) self.maximum-packet-bytes)
      (raise-resolver-error test-resolver-relay-send!
                            resolver-error-invalid-request
                            "outbound payload exceeds encoded limit"
                            (u8vector-length bytes)
                            self.maximum-packet-bytes))
    (let (envelope (unmarshal-envelope bytes))
      (if self.drop-next?
        (set! self.drop-next? #f)
        ;; Reject queue-full attempts before recording them as accepted sends.
        (test-resolver-relay-enqueue! self envelope))
      (set! self.sent-log (cons envelope self.sent-log))
      ;; Keep bounded observation history: retain at most max-history recent sends.
      (let ((len (length self.sent-log)))
        (when (fx> len self.max-history)
          (set! self.sent-log (take self.sent-log self.max-history)))))))

(def (test-resolver-relay-receive! (self : test-resolver-relay))
  => (Maybe Envelope)
  (with-test-relay self
    (test-resolver-relay-dequeue! self)))

(def (test-resolver-relay-sent (self : test-resolver-relay))
  => :list
  (do-with-lock self.mutex (reverse self.sent-log)))

(def (test-resolver-relay-drop-next! (self : test-resolver-relay))
  => :void
  (with-test-relay self
    (set! self.drop-next? #t)))

;; Reverse all currently queued deliveries. Combined with explicit receive calls,
;; this supplies deterministic delay and reorder behavior without sleeping.
(def (test-resolver-relay-reorder! (self : test-resolver-relay))
  => :void
  (with-test-relay self
    (set! self.front (reverse! (append self.front (reverse! self.back))))
    (set! self.back [])))

(def (test-resolver-relay-close! (self : test-resolver-relay))
  => :void
  (do-with-lock self.mutex
    (set! self.closed? #t)
    (set! self.front [])
    (set! self.back [])
    (set! self.count 0)
    (set! self.sent-log []))
  #!void)

;; --- Recording actor-host fixture ---
;; A small recording ActorHost that captures send-message!, send-reply! and
;; register-actor! calls for test assertions.  It does NOT simulate remote
;; authentication or alias-to-thread routing.
(defclass recording-actor-host
  ((name        :  :string)
    (sent        :  :list)
    (registered  :  :list)
    (registration-threads : :list)
    (looked-up   :  :list)
   (mutex       :  :mutex)
   (closed?     :  :boolean))
  final: #t)

(def (new-recording-actor-host (host-did : :string))
  => recording-actor-host
  (let (host-did (normalize-host-did host-did))
    (recording-actor-host
     name: host-did
     sent: []
     registered: []
     registration-threads: []
     looked-up: []
     mutex: (make-mutex 'recording-actor-host)
     closed?: #f)))

(defrule (with-recording-host self body ...)
  (using (recorder self :- recording-actor-host)
    (do-with-lock recorder.mutex
      (when recorder.closed?
        (raise-io-closed recording-actor-host "recording host is closed"))
      body ...)))

(def (recording-actor-host-name-impl (self : recording-actor-host))
  => :string
  self.name)

(def (recording-actor-host-register!-impl (self : recording-actor-host) . names)
  => Handle
  (with-recording-host self
    (for-each (lambda ((name : :string)) (void)) names)
    ;; Record supplied aliases and one thread per call, including alias-free calls.
    (set! self.registered (append (reverse names) self.registered))
    (set! self.registration-threads
      (cons (current-thread) self.registration-threads))
    (Handle self.name (actor-local-name))))

(def (recording-actor-host-lookup-impl (self  : recording-actor-host)
                                       (actor : :string))
  => (Maybe Peer)
  (with-recording-host self
    (set! self.looked-up (cons actor self.looked-up))
    #f))

(def (recording-actor-host-actors-impl (self : recording-actor-host))
  => :list
  (with-recording-host self
    (map (lambda ((actor :- :string)) (Handle self.name actor))
         (reverse self.registered))))

(def (recording-actor-host-send!-impl (self     : recording-actor-host)
                                      (envelope : Envelope))
  => :void
  (with-recording-host self
    (set! self.sent (cons envelope self.sent))))

(implement ActorHost recording-actor-host
  (name recording-actor-host-name-impl)
  (register! recording-actor-host-register!-impl)
  (lookup recording-actor-host-lookup-impl)
  (actors recording-actor-host-actors-impl)
  (send! recording-actor-host-send!-impl))

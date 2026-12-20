;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Resolver protocol, wire validation, and deterministic relay tests
(import :std/test
        :std/error
        :std/interface
        (only-in :std/io/interface Closer)
        :std/serde/interface
        :std/actor/message
        :std/actor/host
        :std/actor/state
        :std/actor/serde
        :std/actor/interaction
        :std/net/address/types
        :std/ensemble/host/addrbook/interface
        :std/ensemble/host/addrbook/codec
        :std/ensemble/ucan/did
        ./interface
        ./util
        ./proto
        ./test-support)
(export resolver-proto-test)

(def local-did
  "did:key:u7QG0we2qQbcUezEnguPAkDNCNxlPEH-cLRXWVCYdokueLA")

(def peer-did
  "did:key:u7QEub8zjZwHceRSI4NCxdFzB4zpMHJ_MQcY700Pbvglw5g")

(def result-dids
  (map (lambda (byte)
         (public-key-bytes->did
          DID-KEY-ED25519-code
          (list->u8vector (make-list 32 byte))))
       [1 2 3 4]))

(def default-resolver-config
  (normalize-resolver-config (ResolverConfig)))

(def (dynamic-registration (host      : :string := peer-did)
                           aliases:  (aliases   : :list := ["service"])
                           issued-at: (issued-at : :integer := 100)
                           expire:   (expire    : :integer := 200))
  => HostRegistration
  (HostRegistration
   host: host
   addresses: [(DNSAddress "example.invalid" 443)]
   aliases: aliases
   issued-at: issued-at
   expire: expire))

(def (envelope (message  : :t)
               protocol: (protocol : :string := proto:/ensemble/resolver)
               source:   (source   : Peer := (Handle peer-did "resolver")))
  => Envelope
  (Envelope source: source dest: (Handle local-did "resolver")
            message: message protocol: protocol
            auth: (Auth auth: 'claimed-only)))

(def (wire (registration : HostRegistration := (dynamic-registration)))
  => WireHostRegistration
  (host-registration->wire registration default-resolver-config))

(def (round-trip-message (message  : :t)
                         protocol: (protocol : :string := proto:/ensemble/resolver))
  => :t
  (Envelope-message
   (unmarshal-envelope (marshal-envelope (envelope message protocol: protocol)))))

(def (raised-code (thunk : :procedure))
  => :t
  (with-catch
   (lambda (error)
     (and (ResolverError? error) (ResolverError-code error)))
   (lambda () (thunk) #f)))

(def (malformed-wire-error? (error : :t))
  => :boolean
  (or (ContractViolation? error) (ParseError? error)))

(defstruct bootstrap-book
  ((known    : :string)
   (dynamic? : :boolean))
  final: #t)

(def (bootstrap-close (self : bootstrap-book)) => :void #!void)
(def (bootstrap-limits (self : bootstrap-book)) => AddressBookLimits
  (AddressBookLimits))
(def (bootstrap-hosts (self : bootstrap-book)
                      (host : :string))
  => :list
  (if (string=? host self.known)
    [(if self.dynamic?
       (dynamic-registration host)
       (HostRegistration host: host
                         addresses: [(DNSAddress "example.invalid" 443)]
                         aliases: []))]
    []))
(def (bootstrap-names (self          :  bootstrap-book)
                      (alias         :  :string)
                      limit:        (limit         :? :fixnum := #f)
                      dynamic-only: (dynamic-only? :  :boolean := #f)
                      effective:    (effective?    :  :boolean := #f))
  => :list
  [])
(def (bootstrap-update (self   : bootstrap-book)
                       (record : HostRegistration))
  => HostRegistration
  record)
(def (bootstrap-static (self   :  bootstrap-book)
                       (host   :  :string)
                       (record :? HostRegistration))
  => :void
  #!void)

(implement
 (Closer
  (bootstrap-book
   (close bootstrap-close)))
 (AddressBook
  (bootstrap-book
   (limits bootstrap-limits)
   (host-addresses bootstrap-hosts)
   (name-hosts bootstrap-names)
   (update-host-registration! bootstrap-update)
   (set-static-host-registration! bootstrap-static))))

(def resolver-proto-test
  (test-suite "resolver protocols and relay"
    (test-case "configuration defaults and relationships"
      (check actor:/ensemble/resolver => "/ensemble/resolver/v0")
      (check (ResolverConfig-actor-name default-resolver-config) => actor:/ensemble/resolver)
      (check (ResolverConfig-static-answer-lifetime default-resolver-config) => 300)
      (check (ResolverConfig-rpc-timeout default-resolver-config) => 5)
      (check (ResolverConfig-maximum-query-duration default-resolver-config) => 30)
      (check (ResolverConfig-maximum-response-workers default-resolver-config) => 32)
      (check (ResolverConfig-maximum-response-workers
              (normalize-resolver-config (ResolverConfig maximum-response-workers: 1)))
             => 1)
      (check-exception
       (normalize-resolver-config (ResolverConfig maximum-response-workers: 0))
       ContractViolation?)
      (check (ResolverConfig-maximum-hops default-resolver-config) => 4)
      (check (ResolverConfig-maximum-budget default-resolver-config) => 16)
      (check (ResolverConfig-maximum-actor-name-bytes default-resolver-config) => 256)
      (check (ResolverConfig-maximum-query-id-bytes default-resolver-config) => 256)
      (check (ResolverConfig-maximum-error-bytes default-resolver-config) => 1024)
      (check-exception
       (normalize-resolver-config
        (ResolverConfig static-answer-lifetime: 3601))
       ContractViolation?)
      (check-exception
       (normalize-resolver-config
        (ResolverConfig rpc-timeout: 31 maximum-query-duration: 30))
       ContractViolation?)
      (check-exception
       (normalize-resolver-handle (Handle peer-did "") default-resolver-config)
       ContractViolation?)
      (def book (AddressBook (bootstrap-book peer-did #f)))
      (def dynamic-book (AddressBook (bootstrap-book peer-did #t)))
      (def self (normalize-resolver-handle
                 (Handle local-did "resolver") default-resolver-config))
      (def upstream (normalize-resolver-handle
                     (Handle peer-did "resolver") default-resolver-config))
      (check (admit-resolver-upstream book upstream self) ? Handle?)
      (check-exception
       (admit-resolver-upstream dynamic-book upstream self)
       ContractViolation?)
      (check-exception
       (admit-resolver-upstream book self self)
       ContractViolation?)
      (check-exception
       (admit-resolver-upstream
        book (normalize-resolver-handle (Handle local-did "other") default-resolver-config) self)
       ContractViolation?))

    (test-case "semantic dynamic wire registration round trip"
      (def dns (DNSAddress "Odd_host:syntax-λ" 8443))
      (using (dns :- DNSAddress)
        (set! dns.resolved
          [(InetAddress (IP4Address #u8(192 0 2 1)) 8443)]))
      (def source
        (HostRegistration
         host: peer-did addresses: [dns (UnixAddress "tmp/relay")]
         aliases: ["zeta" "alpha" "alpha"] issued-at: 100 expire: 200))
      (using ((encoded (host-registration->wire source default-resolver-config)
                       :- WireHostRegistration)
              (decoded (wire->host-registration
                        (host-registration->wire source default-resolver-config)
                        default-resolver-config)
                       :- HostRegistration))
        (check encoded.aliases => ["alpha" "zeta"])
        (check (andmap u8vector? encoded.addresses) => #t)
        (check decoded.host => peer-did)
        (check decoded.aliases => ["alpha" "zeta"])
        (check (DNSAddress-resolved (car decoded.addresses)) => []))
      (check-exception
       (host-registration->wire
        (HostRegistration host: peer-did addresses: [(UnixAddress "tmp/static")])
        default-resolver-config)
       ContractViolation?)
      (check-exception
       (host-registration->wire
        (dynamic-registration (string-append peer-did "==ignored"))
        default-resolver-config)
       ContractViolation?))

    (test-case "protocol constants and message hierarchy"
      (def registration (wire))
      (def public-req (!ResolveHost query-id: "q" host: peer-did trace: []
                                    hops: 1 budget: 2 limit: 1 refresh?: #f))
      (def register-req (!RegisterHost registration: registration))
      (def control-req (!ListUpstreams))
      ;; Hierarchy: request branches are disjoint.
      (for-each
        (lambda (entry)
          (with ([request own-predicate] entry)
            (check (!ResolverMessage? request) => #t)
            (for-each
              (lambda (predicate)
                (check (predicate request) => (eq? predicate own-predicate)))
              [!ResolverPublicMessage?
               !ResolverRegistrationMessage?
               !ResolverControlMessage?])))
        [[public-req !ResolverPublicMessage?]
         [register-req !ResolverRegistrationMessage?]
         [control-req !ResolverControlMessage?]])
      ;; Result/error types inherit directly from !ResolverMessage.
      (for-each
        (lambda (result)
          (check (!ResolverMessage? result) => #t)
          (check (!ResolverPublicMessage? result) => #f)
          (check (!ResolverRegistrationMessage? result) => #f)
          (check (!ResolverControlMessage? result) => #f))
        [(!RegisterResult status: resolver-registration-accepted
                          registration: registration)
         (!ResolveResult query-id: "q" status: resolver-result-found
                         registrations: [registration])
         (!UpstreamResult changed?: #f upstreams: [])
         (!ResolverError code: resolver-error-busy message: "busy")])
      ;; Protocol constants.
      (check proto:/ensemble/resolver         => "/ensemble/resolver/v0")
      (check proto:/ensemble/resolver/register => "/ensemble/resolver/register/v0")
      (check proto:/ensemble/resolver/control => "/ensemble/resolver/control/v0"))

    (test-case "all messages survive serde"
      (def registration (wire))
      (def trace [(Handle local-did "resolver")])
      (def messages
        [(!RegisterHost registration: registration)
         (!RegisterResult status: resolver-registration-accepted
                          registration: registration)
         (!ResolveHost query-id: "q1" host: peer-did trace: trace
                       hops: 1 budget: 2 limit: 1 refresh?: #f)
         (!ResolveName query-id: "q2" alias: "service" trace: trace
                       hops: 1 budget: 2 limit: 8 refresh?: #t)
         (!ResolveResult query-id: "q2" status: resolver-result-found
                         registrations: [registration])
         (!ResolverError code: resolver-error-busy message: "busy")
         (!AddUpstream upstream: (Handle peer-did "resolver"))
         (!RemoveUpstream upstream: (Handle peer-did "resolver"))
         (!ListUpstreams)
         (!UpstreamResult changed?: #t
                          upstreams: [(Handle peer-did "resolver")])])
      (def protocols
        [proto:/ensemble/resolver/register
         "/interaction/register/1"
         proto:/ensemble/resolver
         proto:/ensemble/resolver
         "/interaction/query/1"
         "/interaction/error/1"
         proto:/ensemble/resolver/control
         proto:/ensemble/resolver/control
         proto:/ensemble/resolver/control
         "/interaction/control/1"])
      (for-each
        (lambda (message protocol)
          (check (round-trip-message message protocol: protocol) => message))
        messages protocols))

    (test-case "untaint rejects malformed wire slots and cycles"
      (for-each
        (lambda (mutation)
          (def registration (wire))
          (mutation registration)
          (check-exception
           (unmarshal-envelope
            (marshal-envelope
             (envelope (!RegisterHost registration: registration))))
           malformed-wire-error?))
        [(lambda (registration) (slot-set! registration 'host 42))
         (lambda (registration) (slot-set! registration 'addresses '(#u8(1) . bad)))
         (lambda (registration) (slot-set! registration 'issued-at #f))])
      (def cyclic-registration (wire))
      (def cycle [#u8(1)])
      (set-cdr! cycle cycle)
      (slot-set! cyclic-registration 'addresses cycle)
      (check-exception
       (unmarshal-envelope
        (marshal-envelope
         (envelope (!RegisterHost registration: cyclic-registration))))
       malformed-wire-error?)
      (def request
        (!ResolveHost query-id: "q" host: peer-did trace: []
                      hops: 1 budget: 1 limit: 1 refresh?: #f))
      (slot-set! request 'trace '(bad . trace))
      (check-exception
       (unmarshal-envelope (marshal-envelope (envelope request)))
       malformed-wire-error?))

    (test-case "request matrix: each request accepted on own protocol, rejected on others"
      (def registration (wire))
      (def host-req
        (!ResolveHost query-id: "q" host: peer-did trace: []
                      hops: 1 budget: 2 limit: 1 refresh?: #f))
      (def name-req
        (!ResolveName query-id: "q" alias: "service" trace: []
                      hops: 1 budget: 2 limit: 4 refresh?: #f))
      (def register-req (!RegisterHost registration: registration))
      (def add-req (!AddUpstream upstream: (Handle peer-did "resolver")))
      (def remove-req (!RemoveUpstream upstream: (Handle peer-did "resolver")))
      (def list-req (!ListUpstreams))
      ;; Every request is accepted on its own protocol and rejected on both others.
      (for-each
        (lambda (entry)
          (with ([request own-protocol predicate] entry)
            (check (predicate
                    (validate-resolver-envelope
                     (envelope request protocol: own-protocol)
                     default-resolver-config))
                   => #t)
            (for-each
              (lambda (protocol)
                (unless (string=? protocol own-protocol)
                  (check-exception
                   (validate-resolver-envelope
                    (envelope request protocol: protocol)
                    default-resolver-config)
                   ContractViolation?)))
              [proto:/ensemble/resolver
               proto:/ensemble/resolver/register
               proto:/ensemble/resolver/control])))
        [[host-req proto:/ensemble/resolver !ResolveHost?]
         [name-req proto:/ensemble/resolver !ResolveName?]
         [register-req proto:/ensemble/resolver/register !RegisterHost?]
         [add-req proto:/ensemble/resolver/control !AddUpstream?]
         [remove-req proto:/ensemble/resolver/control !RemoveUpstream?]
         [list-req proto:/ensemble/resolver/control !ListUpstreams?]])
      ;; All result/error classes rejected on every fixed request protocol.
      (def reg-result
        (!RegisterResult status: resolver-registration-accepted
                         registration: registration))
      (def resolve-result
        (!ResolveResult query-id: "q" status: resolver-result-found
                        registrations: [registration]))
      (def error (!ResolverError code: resolver-error-busy message: "busy"))
      (def upstream-result
        (!UpstreamResult changed?: #f
                         upstreams: [(Handle peer-did "resolver")]))
      (for-each (lambda (protocol)
                  (for-each (lambda (msg)
                              (check-exception
                               (validate-resolver-envelope (envelope msg protocol: protocol)
                                                           default-resolver-config)
                               ContractViolation?))
                            [reg-result resolve-result error upstream-result]))
                [proto:/ensemble/resolver
                 proto:/ensemble/resolver/register
                 proto:/ensemble/resolver/control])
      ;; Unknown and /interaction/ protocols rejected.
      (check-exception
       (validate-resolver-envelope
        (envelope host-req protocol: "/unknown/protocol/v1")
        default-resolver-config)
       ContractViolation?)
      (check-exception
       (validate-resolver-envelope
        (envelope host-req protocol: "/interaction/abc123/1")
        default-resolver-config)
       ContractViolation?))

    (test-case "request and result semantic validation"
      (def host-request
        (validate-resolver-request
         (!ResolveHost query-id: "host-q" host: peer-did trace: []
                       hops: 2 budget: 4 limit: 1 refresh?: #f)
         default-resolver-config))
      (def name-request
        (validate-resolver-request
         (!ResolveName query-id: "name-q" alias: "service" trace: []
                       hops: 2 budget: 4 limit: 4 refresh?: #f)
         default-resolver-config))
      (check host-request ? !ResolveHost?)
      (check name-request ? !ResolveName?)
      (using (answer
              (validate-resolve-result
               (!ResolveResult query-id: "name-q" status: resolver-result-found
                               registrations: [(wire)])
               name-request 150 default-resolver-config)
              :- ResolutionResult)
        (check answer.status => resolver-result-found)
        (check (length answer.registrations) => 1))
      (check (validate-resolve-result
              (!ResolveResult query-id: "host-q"
                              status: resolver-result-not-found registrations: [])
              host-request 150 default-resolver-config)
             ? ResolutionResult?)
      (for-each
        (lambda (result)
          (check-exception
           (validate-resolve-result result name-request 150 default-resolver-config)
           ContractViolation?))
        [(!ResolveResult query-id: "wrong" status: resolver-result-found
                         registrations: [(wire)])
         (!ResolveResult query-id: "name-q" status: resolver-result-found
                         registrations: [])
         (!ResolveResult query-id: "name-q" status: resolver-result-not-found
                         registrations: [(wire)])
         (!ResolveResult query-id: "name-q" status: resolver-result-found
                         registrations: [(wire) (wire)])
         (!ResolveResult query-id: "name-q" status: resolver-result-found
                         registrations: [(wire (dynamic-registration aliases: ["other"]))])
         (!ResolveResult query-id: "name-q" status: resolver-result-found
                         registrations: [(wire (dynamic-registration expire: 150))])])
      (check-exception
       (validate-resolver-request
        (!ResolveHost query-id: "q" host: peer-did
                      trace: [(Handle local-did "resolver")
                              (Handle local-did "resolver")]
                      hops: 2 budget: 1 limit: 1 refresh?: #f)
        default-resolver-config)
       ContractViolation?))

    (test-case "registration receipts, clock, subject, and errors"
      (def sent-wire (wire))
      (def sent
        (wire->host-registration sent-wire default-resolver-config))
      (def sent-addresses (WireHostRegistration-addresses sent-wire))
      (def sent-aliases (WireHostRegistration-aliases sent-wire))
      (def (raw-receipt (issued-at : :integer)
                        (expire    : :integer))
        => WireHostRegistration
        (WireHostRegistration host: peer-did addresses: sent-addresses
                              aliases: sent-aliases
                              issued-at: issued-at expire: expire))
      ;; Accepted: echoes submitted registration.
      (check (validate-register-result
              (!RegisterResult status: resolver-registration-accepted
                               registration: sent-wire)
              sent 200 default-resolver-config)
             ? HostRegistration?)
      ;; Stale: strictly newer issuance, same host, within future skew.
      (check (validate-register-result
              (!RegisterResult status: resolver-registration-stale
                               registration:
                               (wire (dynamic-registration issued-at: 101 expire: 201)))
              sent 200 default-resolver-config)
             ? HostRegistration?)
      ;; Equal issuance stale rejected.
      (check-exception
       (validate-register-result
        (!RegisterResult status: resolver-registration-stale registration: sent-wire)
        sent 200 default-resolver-config)
       ContractViolation?)
      ;; Wrong host DID rejected for both accepted and stale.
      (check-exception
       (validate-register-result
        (!RegisterResult status: resolver-registration-accepted
                         registration: (wire (dynamic-registration
                                              local-did issued-at: 100)))
        sent 200 default-resolver-config)
       ContractViolation?)
      ;; Older issuance stale rejected.
      (check-exception
       (validate-register-result
        (!RegisterResult status: resolver-registration-stale
                         registration:
                         (wire (dynamic-registration issued-at: 99 expire: 201)))
        sent 200 default-resolver-config)
       ContractViolation?)
      (check-exception
       (validate-register-result
        (!RegisterResult status: resolver-registration-stale
                         registration: (wire (dynamic-registration
                                              local-did issued-at: 101)))
        sent 200 default-resolver-config)
       ContractViolation?)
      ;; Future skew: at boundary accepted, one second beyond rejected.
      (def far-future
        (wire (dynamic-registration issued-at: (+ 200 60) expire: (+ 200 61))))
      (def far-future-sent
        (wire->host-registration far-future default-resolver-config))
      (check (validate-register-result
              (!RegisterResult status: resolver-registration-accepted
                               registration: far-future)
              far-future-sent 200 default-resolver-config)
             ? HostRegistration?)
      (check (validate-register-result
              (!RegisterResult status: resolver-registration-stale
                               registration: (raw-receipt 260 261))
              sent 200 default-resolver-config)
             ? HostRegistration?)
      (def too-far-future
        (raw-receipt 261 262))
      (def too-far-future-result
        (!RegisterResult status: resolver-registration-stale
                         registration: too-far-future))
      (check-exception
       (validate-register-result
        too-far-future-result sent 200 default-resolver-config)
       ContractViolation?)
      (def too-far-accepted
        (!RegisterResult status: resolver-registration-accepted
                         registration: too-far-future))
      (def too-far-sent
        (wire->host-registration too-far-future default-resolver-config))
      (check-exception
       (validate-register-result
        too-far-accepted too-far-sent 200 default-resolver-config)
       ContractViolation?)
      ;; Far-future valid-interval registration rejected by skew, not echo shape.
      (def far-skew-wire (raw-receipt 1000 1100))
      (def far-skew-sent
        (wire->host-registration far-skew-wire default-resolver-config))
      (def far-skew-result
        (!RegisterResult status: resolver-registration-accepted
                         registration: far-skew-wire))
      (check-exception
       (validate-register-result
        far-skew-result far-skew-sent 200 default-resolver-config)
       ContractViolation?)
      ;; Expired but valid newer stale accepted.
      (def expired-stale
        (wire (dynamic-registration issued-at: 101 expire: 150)))
      (check (validate-register-result
              (!RegisterResult status: resolver-registration-stale
                               registration: expired-stale)
              sent 200 default-resolver-config)
             ? HostRegistration?)
      ;; Malformed semantic timestamp fixtures are raw wire values; only the
      ;; receipt validator runs inside these assertions.
      (def M #x7fffffffffffffff)
      (def reversed-result
        (!RegisterResult status: resolver-registration-stale
                         registration: (raw-receipt 101 100)))
      (check-exception
       (validate-register-result reversed-result sent 200 default-resolver-config)
       ContractViolation?)
      (def empty-result
        (!RegisterResult status: resolver-registration-stale
                         registration: (raw-receipt 101 101)))
      (check-exception
       (validate-register-result empty-result sent 200 default-resolver-config)
       ContractViolation?)
      (def excessive-lifetime-result
        (!RegisterResult status: resolver-registration-stale
                         registration: (raw-receipt 101 3702)))
      (check-exception
       (validate-register-result excessive-lifetime-result sent 200 default-resolver-config)
       ContractViolation?)
      (def out-of-range-result
        (!RegisterResult status: resolver-registration-stale
                         registration: (raw-receipt (+ M 1) (+ M 2))))
      (check-exception
       (validate-register-result out-of-range-result sent M default-resolver-config)
       ContractViolation?)
      (def retention-overflow-result
        (!RegisterResult status: resolver-registration-stale
                         registration: (raw-receipt (- M 3599) (- M 3598))))
      (check-exception
       (validate-register-result retention-overflow-result sent M default-resolver-config)
       ContractViolation?)
      (check-exception
       (validate-register-result
        (!RegisterResult status: resolver-registration-accepted
                         registration: sent-wire)
        sent -1 default-resolver-config)
       ContractViolation?)
      (check-exception
       (validate-register-result
        (!RegisterResult status: resolver-registration-accepted
                         registration: sent-wire)
        sent #x8000000000000000 default-resolver-config)
       ContractViolation?)
      (check-exception
       (validate-register-result
        (!RegisterResult status: resolver-registration-accepted
                         registration: sent-wire)
        sent 200.0 default-resolver-config)
       ContractViolation?)
      ;; Altered accepted payload rejected.
      (def altered-payload (wire (dynamic-registration aliases: ["other"])))
      (check-exception
       (validate-register-result
        (!RegisterResult status: resolver-registration-accepted
                         registration: altered-payload)
        sent 200 default-resolver-config)
       ContractViolation?)
      (def altered-address
        (wire (HostRegistration
               host: peer-did addresses: [(DNSAddress "other.invalid" 443)]
               aliases: sent-aliases issued-at: 100 expire: 200)))
      (def altered-address-result
        (!RegisterResult status: resolver-registration-accepted
                         registration: altered-address))
      (check-exception
       (validate-register-result
        altered-address-result sent 200 default-resolver-config)
       ContractViolation?)
      ;; Using error and topology results.
      (using (error
                 (validate-resolver-error
                  (!ResolverError code: resolver-error-storage message: "storage")
                  default-resolver-config)
               :- ResolverError)
        (check error.code => resolver-error-storage))
      (check (validate-upstream-result
              (!UpstreamResult changed?: #f
                               upstreams: [(Handle peer-did "a")
                                           (Handle peer-did "b")])
              default-resolver-config)
             ? !UpstreamResult?)
      (check-exception
       (validate-upstream-result
        (!UpstreamResult changed?: #f
                         upstreams: [(Handle peer-did "b")
                                     (Handle peer-did "a")])
        default-resolver-config)
       ContractViolation?))

    (test-case "relay ingress and queue bounds"
      (check-exception (new-test-resolver-relay maximum-packet-bytes: 0)
                       ContractViolation?)
      (check-exception (new-test-resolver-relay maximum-packet-bytes: -1)
                       ContractViolation?)
      (def tiny
        (new-test-resolver-relay maximum-packet-bytes: 8))
      (check (raised-code
              (lambda ()
                (test-resolver-relay-ingress!
                 tiny (marshal-envelope
                       (envelope
                        (!ResolveHost query-id: "q" host: peer-did trace: []
                                      hops: 1 budget: 1 limit: 1 refresh?: #f))))))
             => resolver-error-invalid-request)
      (test-resolver-relay-close! tiny)
      (def raw (new-test-resolver-relay maximum-queue: 1))
      (def request
        (envelope
         (!ResolveHost query-id: "q" host: peer-did trace: []
                       hops: 1 budget: 1 limit: 1 refresh?: #f)))
      (def request-bytes (marshal-envelope request))
      ;; The default cap is above this packet; a cap equal to its size also accepts it.
      (test-resolver-relay-ingress! raw request-bytes)
      (check (raised-code
              (lambda ()
                (test-resolver-relay-ingress! raw request-bytes)))
             => resolver-error-busy)
      (check (test-resolver-relay-receive! raw) ? Envelope?)
      (check (test-resolver-relay-receive! raw) => #f)
      (test-resolver-relay-ingress! raw request-bytes)
      (check (raised-code
              (lambda ()
                (test-resolver-relay-ingress!
                 raw request-bytes permitted: #f)))
             => resolver-error-denied)
      (check (test-resolver-relay-receive! raw) => request)
      (check (test-resolver-relay-receive! raw) => #f)
      (def exact
        (new-test-resolver-relay
         maximum-packet-bytes: (u8vector-length request-bytes)))
      (test-resolver-relay-ingress! exact request-bytes)
      (check (test-resolver-relay-receive! exact) ? Envelope?)
      (test-resolver-relay-close! exact)
      (test-resolver-relay-close! raw))

    (test-case "relay delay, drop, reorder, and send observation"
      (def raw (new-test-resolver-relay maximum-queue: 3))
      (def first (envelope (!AddUpstream upstream: (Handle peer-did "first"))
                           protocol: proto:/ensemble/resolver/control))
      (def second (envelope (!RemoveUpstream upstream: (Handle peer-did "second"))
                            protocol: proto:/ensemble/resolver/control))
      (test-resolver-relay-send! raw (marshal-envelope first))
      (test-resolver-relay-send! raw (marshal-envelope second))
      (check (test-resolver-relay-sent raw) => [first second])
      (test-resolver-relay-reorder! raw)
      (using (received (test-resolver-relay-receive! raw) :- Envelope)
        (check received.message ? !RemoveUpstream?))
      (using (received (test-resolver-relay-receive! raw) :- Envelope)
        (check received.message ? !AddUpstream?))
      (test-resolver-relay-drop-next! raw)
      (test-resolver-relay-send! raw (marshal-envelope first))
      (check (test-resolver-relay-receive! raw) => #f)
      (check (test-resolver-relay-sent raw) => [first second first])
      (test-resolver-relay-close! raw))

    (test-case "relay history excludes rejected sends and close releases values"
      (def raw (new-test-resolver-relay maximum-queue: 2))
      (def first (envelope "first"))
      (def second (envelope "second"))
      (def third (envelope "third"))
      (test-resolver-relay-send! raw (marshal-envelope first))
      (test-resolver-relay-receive! raw)
      (test-resolver-relay-send! raw (marshal-envelope second))
      (test-resolver-relay-receive! raw)
      (test-resolver-relay-send! raw (marshal-envelope third))
      (test-resolver-relay-send! raw (marshal-envelope first))
      (check (raised-code
              (lambda ()
                (test-resolver-relay-send! raw (marshal-envelope second))))
             => resolver-error-busy)
      (check (map Envelope-message (test-resolver-relay-sent raw))
             => ["third" "first"])
      (test-resolver-relay-drop-next! raw)
      (test-resolver-relay-send! raw (marshal-envelope second))
      (check (map Envelope-message (test-resolver-relay-sent raw))
             => ["first" "second"])
      (check (Envelope-message (test-resolver-relay-receive! raw)) => "third")
      (check (Envelope-message (test-resolver-relay-receive! raw)) => "first")
      (check (test-resolver-relay-receive! raw) => #f)
      ;; Leave both queue buffers populated so close must release queued values.
      (test-resolver-relay-send! raw (marshal-envelope first))
      (test-resolver-relay-send! raw (marshal-envelope second))
      (check (test-resolver-relay-receive! raw) => first)
      (test-resolver-relay-send! raw (marshal-envelope third))
      (using (raw :- test-resolver-relay)
        (check raw.count => 2)
        (check (map Envelope-message raw.front) => ["second"])
        (check (map Envelope-message raw.back) => ["third"]))
      (test-resolver-relay-close! raw)
      (test-resolver-relay-close! raw)
      (def first-bytes (marshal-envelope first))
      (check (test-resolver-relay-sent raw) => [])
      (check-exception (test-resolver-relay-send! raw first-bytes) Closed?)
      (check-exception (test-resolver-relay-ingress! raw first-bytes) Closed?)
      (check-exception (test-resolver-relay-receive! raw) Closed?)
      (check-exception (test-resolver-relay-drop-next! raw) Closed?)
      (check-exception (test-resolver-relay-reorder! raw) Closed?)
      (using (raw :- test-resolver-relay)
        (check raw.count => 0)
        (check raw.front => [])
        (check raw.back => [])
        (check raw.sent-log => [])))

    (test-case "relay encoded caps in both directions"
      (def raw (new-test-resolver-relay maximum-queue: 4))
      ;; Oversized ingress rejected.
      (def big (list->u8vector (append (list 1) (make-list 262145 0))))
      (check (raised-code
              (lambda ()
                (test-resolver-relay-ingress! raw big)))
             => resolver-error-invalid-request)
      ;; Valid multi-record result within count/per-record limits but exceeding
      ;; encoded packet cap is rejected by simulated remote send.
      (def many-records
        (let loop ((i 0) (acc []))
          (if (fx>= i 4) acc
              (loop (fx+ i 1)
                    (cons (wire (dynamic-registration
                                 (list-ref result-dids i)
                                 aliases: ["service"
                                           (string-append "s" (number->string i))]
                                 issued-at: (+ 100 i)
                                 expire: (+ 200 i)))
                          acc)))))
      (def multi-result
        (!ResolveResult query-id: "q" status: resolver-result-found
                        registrations: many-records))
      (check
       (validate-resolve-result
        multi-result
        (!ResolveName query-id: "q" alias: "service" trace: []
                      hops: 1 budget: 1 limit: 4 refresh?: #f)
        150 default-resolver-config)
       ? ResolutionResult?)
      (def multi-bytes (marshal-envelope (envelope multi-result)))
      (def capped-limit (fx- (u8vector-length multi-bytes) 1))
      (def capped
        (new-test-resolver-relay maximum-packet-bytes: capped-limit))
      (check (raised-code
              (lambda () (test-resolver-relay-send! capped multi-bytes)))
             => resolver-error-invalid-request)
      (check (test-resolver-relay-sent capped) => [])
      (check (test-resolver-relay-receive! capped) => #f)
      ;; Valid smaller complete-record packet roundtrips.
      (def small-result
        (!ResolveResult query-id: "q" status: resolver-result-found
                        registrations: [(car many-records)]))
      (def small-envelope (envelope small-result))
      (def small-bytes (marshal-envelope small-envelope))
      (check (fx<= (u8vector-length small-bytes) capped-limit)
             => #t)
      (check (fx< capped-limit (u8vector-length multi-bytes))
             => #t)
      (test-resolver-relay-send! capped small-bytes)
      (check (test-resolver-relay-receive! capped) => small-envelope)
      (test-resolver-relay-close! capped)
      (def exact
        (new-test-resolver-relay
         maximum-packet-bytes: (u8vector-length small-bytes)))
      (test-resolver-relay-send! exact small-bytes)
      (check (test-resolver-relay-receive! exact) => small-envelope)
      (test-resolver-relay-close! exact)
      (test-resolver-relay-close! raw))

    (test-case "ambient host through recording actor-host"
      (def recorder (new-recording-actor-host local-did))
      (def requester (Handle peer-did "requester"))
      (def target (Handle peer-did "target"))
      (def expire 9999999999)
      (def request-auth
        (Auth auth: 'request-proof nonce: #u8(1 2 3)))
      (def cases
        [[(!ResolveHost query-id: "q" host: peer-did trace: []
                        hops: 1 budget: 1 limit: 1 refresh?: #f)
          proto:/ensemble/resolver
          (!ResolveResult query-id: "q" status: resolver-result-not-found
                          registrations: [])
          "/interaction/query/1"
          ["query grant"]]
         [(!RegisterHost registration: (wire))
          proto:/ensemble/resolver/register
          (!RegisterResult status: resolver-registration-accepted
                           registration: (wire))
          "/interaction/register/1"
          ["registration grant"]]
         [(!RegisterHost registration: (wire))
          proto:/ensemble/resolver/register
          (!ResolverError code: resolver-error-storage message: "registration")
          "/interaction/register-error/1"
          ["registration error grant"]]
         [(!ListUpstreams)
          proto:/ensemble/resolver/control
          (!ResolverError code: resolver-error-denied message: "control")
          "/interaction/control-error/1"
          ["control error grant"]]])
      (def worker
        (spawn/name 'resolver-host-recorder
          (lambda ()
            (parameterize ((current-actor-host recorder))
              (def self (actor-local-peer))
              (def canonical (register-actor! "resolver-alias"))
              (send-message!
               (Envelope source: self dest: target message: "outbound"
                         protocol: proto:/ensemble/resolver))
              (for-each
                (lambda (entry)
                  (with ([request request-protocol reply reply-protocol grant] entry)
                    (send-reply!
                     reply
                     (Envelope source: requester dest: self message: request
                               protocol: request-protocol
                               continue: (Continue protocol: reply-protocol auth: grant)
                               expire: expire
                               auth: request-auth))))
                cases)
              [canonical (actor-local-name) self (current-thread)]))))
      (with ([canonical name self actor-thread]
             (thread-join! worker 3 'join-timeout))
        (check canonical => (Handle local-did name))
        (check (recording-actor-host-name recorder) => local-did)
        (check (recording-actor-host-registered recorder) => ["resolver-alias"])
        (check (eq? (car (recording-actor-host-registration-threads recorder))
                    actor-thread)
               => #t)
        (using (self :- LocalActor)
          (check (eq? self.thread actor-thread) => #t))
        (def sent (reverse (recording-actor-host-sent recorder)))
        (check (length sent) => 5)
        (check (length cases) => 4)
        (with ((cons outbound reply-envelopes) sent)
          (using (outbound :- Envelope)
            (check outbound.message => "outbound")
            (check outbound.source => self)
            (check outbound.dest => target))
          (for-each
            (lambda ((reply-envelope :- Envelope) entry)
              (with ([request request-protocol reply reply-protocol grant] entry)
                (check reply-envelope.message => reply)
                (check reply-envelope.protocol => reply-protocol)
                (check reply-envelope.expire => expire)
                (check reply-envelope.source => self)
                (check reply-envelope.dest => requester)
                (check (Auth-auth reply-envelope.auth) => grant)
                (check (Auth-nonce reply-envelope.auth) => #f)
                (check (Auth-auth request-auth) => 'request-proof)
                (check (Envelope-auth reply-envelope) ? Auth?)))
            reply-envelopes cases)
          (using (wire-source (Handle local-did "resolver-alias") :- Handle)
            (using (sample (car reply-envelopes) :- Envelope)
              (def copied
                (Envelope source: wire-source dest: sample.dest
                          message: sample.message protocol: sample.protocol
                          expire: sample.expire auth: sample.auth))
              (using (decoded (unmarshal-envelope (marshal-envelope copied))
                              :- Envelope)
                (check decoded.source => wire-source)
                (check decoded.dest => sample.dest)
                (check decoded.message => sample.message)
                (check decoded.protocol => sample.protocol)
                (check decoded.expire => sample.expire)
                (check (Auth-auth decoded.auth) => (Auth-auth sample.auth))))))
        (def continued
          (Envelope source: requester dest: (Handle local-did "resolver-alias")
                    message: (!ListUpstreams)
                    protocol: proto:/ensemble/resolver/control
                    continue: (Continue protocol: "/interaction/serde/1"
                                        auth: ["continue grant"])
                    expire: expire auth: request-auth))
        (using (decoded (unmarshal-envelope (marshal-envelope continued))
                        :- Envelope)
          (check decoded.continue ? Continue?)
          (check (Continue-protocol decoded.continue)
                 => "/interaction/serde/1")
          (check (Continue-auth decoded.continue) => ["continue grant"]))))
    (test-case "direct local delivery without authentication"
      (def local-target (actor-local-peer))
      (def direct-worker
        (spawn/name 'resolver-direct-local
          (lambda ()
            (send-message!
             (Envelope source: (actor-local-peer) dest: local-target
                       message: "direct-local" protocol: "/local/test"))
            (actor-local-peer))))
      (def source (thread-join! direct-worker 3 'join-timeout))
      (check source ? LocalActor?)
      (using (received (thread-receive 3 'direct-timeout) :- Envelope)
        (check received.message => "direct-local")
        (check received.protocol => "/local/test")
        (check received.dest => local-target)
        (check received.source => source)
        (check received.auth => #f)))))

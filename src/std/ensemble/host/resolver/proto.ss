;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Resolver query, registration, and control protocols with bounded wire values
(import :std/error
        :std/string/utf8
        ../util
        :std/serde/interface
        :std/serde/deserialize
        :std/actor/message
        :std/net/address/types
        :std/ensemble/host/addrbook/interface
        :std/ensemble/host/addrbook/codec
        ./interface
        ./util)
(export proto:/ensemble/resolver
        proto:/ensemble/resolver/register
        proto:/ensemble/resolver/control
        (struct-out WireHostRegistration
                    !ResolverMessage
                    !ResolverPublicMessage
                    !ResolverRegistrationMessage
                    !ResolverControlMessage
                    !RegisterHost
                    !RegisterResult
                    !ResolveHost
                    !ResolveName
                    !ResolveResult
                    !ResolverError
                    !AddUpstream
                    !RemoveUpstream
                    !ListUpstreams
                    !UpstreamResult)
        normalized-host-registration->wire
        host-registration->wire
        wire->host-registration
        validate-resolver-request
        validate-register-result
        validate-resolve-result
        validate-resolver-error
        validate-upstream-result
        validate-resolver-envelope)

(def proto:/ensemble/resolver         "/ensemble/resolver/v0")
(def proto:/ensemble/resolver/register "/ensemble/resolver/register/v0")
(def proto:/ensemble/resolver/control "/ensemble/resolver/control/v0")

;; Resolver message classes.  Public, registration and control are disjoint
;; request branches.  Result/error types inherit directly from !ResolverMessage
;; so they are never accepted by the request-only envelope gate.
(defclass !ResolverMessage ())
(defclass (!ResolverPublicMessage !ResolverMessage) ())
(defclass (!ResolverRegistrationMessage !ResolverMessage) ())
(defclass (!ResolverControlMessage !ResolverMessage) ())

;; Addresses are semantic endpoint blobs. Runtime Address graphs and DNS caches
;; never enter the resolver wire format.
(defclass WireHostRegistration
  ((host      :  :string)
   (addresses :~ (list-of? u8vector?) :- :list)
   (aliases   :~ (list-of? string?)   :- :list)
   (issued-at :  :integer)
   (expire    :  :integer))
  final: #t)

;; --- Registration messages ---

(defclass (!RegisterHost !ResolverRegistrationMessage)
  ((registration : WireHostRegistration))
  final: #t)

(defclass (!RegisterResult !ResolverMessage)
  ((status       :~ resolver-registration-status? :- :fixnum)
   (registration :  WireHostRegistration))
  final: #t)

;; --- Query messages ---

(defclass (!ResolveHost !ResolverPublicMessage)
  ((query-id :  :string)
   (host     :  :string)
   (trace    :~ (list-of? Handle?) :- :list)
   (hops     :  :fixnum)
   (budget   :  :fixnum)
   (limit    :  :fixnum)
   (refresh? :  :boolean))
  final: #t)

(defclass (!ResolveName !ResolverPublicMessage)
  ((query-id :  :string)
   (alias    :  :string)
   (trace    :~ (list-of? Handle?) :- :list)
   (hops     :  :fixnum)
   (budget   :  :fixnum)
   (limit    :  :fixnum)
   (refresh? :  :boolean))
  final: #t)

(defclass (!ResolveResult !ResolverMessage)
  ((query-id      :  :string)
   (status        :~ resolver-result-status?             :- :fixnum)
   (registrations :~ (list-of? WireHostRegistration?)    :- :list))
  final: #t)

;; --- Error messages ---

(defclass (!ResolverError !ResolverMessage)
  ((code    :~ resolver-error-code? :- :fixnum)
   (message :  :string))
  final: #t)

;; --- Control messages ---

(defclass (!AddUpstream !ResolverControlMessage)
  ((upstream : Handle))
  final: #t)

(defclass (!RemoveUpstream !ResolverControlMessage)
  ((upstream : Handle))
  final: #t)

(defclass (!ListUpstreams !ResolverControlMessage) ()
  final: #t)

(defclass (!UpstreamResult !ResolverMessage)
  ((changed? :  :boolean)
   (upstreams :~ (list-of? Handle?) :- :list))
  final: #t)

;; Untaint reconstructs slot contracts only.  It is deliberately not delivery
;; authentication and does not replace the config-dependent checks below.
(defobject-untaint
  WireHostRegistration
  !RegisterHost
  !RegisterResult
  !ResolveHost
  !ResolveName
  !ResolveResult
  !ResolverError
  !AddUpstream
  !RemoveUpstream
  !ListUpstreams
  !UpstreamResult)

(def (check-wire-text! (value   : :string)
                       (maximum : :fixnum)
                       (where   : :t)
                       (label   : :string))
  => :string
  (check-host-text! value maximum where label)
  value)

(def (normalize-trace (trace  :~ (list-of? Handle?) :- :list)
                      (config :  ResolverConfig))
  => :list
  (when (fx> (length trace) config.maximum-hops)
    (raise-bad-argument normalize-trace "trace within hop limit"
                        (length trace) config.maximum-hops))
  (let loop ((rest trace) (seen []) (result []))
    (if (null? rest)
      (reverse! result)
      (using (handle (normalize-resolver-handle (car rest) config) :- Handle)
        (when (ormap (lambda ((prior :- Handle))
                       (equal? prior handle))
                     seen)
          (raise-bad-argument normalize-trace "trace with unique Handles" handle))
        (loop (cdr rest) (cons handle seen) (cons handle result))))))

;; Encode a registration already normalized under the resolver configuration.
(def (normalized-host-registration->wire (registration : HostRegistration)
                                         (config       : ResolverConfig))
  => WireHostRegistration
  (unless (and registration.issued-at registration.expire)
    (raise-bad-argument normalized-host-registration->wire
                        "normalized dynamic registration" registration))
  (WireHostRegistration
   host: registration.host
   addresses: (map (lambda ((address :- Address))
                     (encode-host-address address config.address-book-limits))
                   registration.addresses)
   aliases: registration.aliases
   issued-at: registration.issued-at
   expire: registration.expire))

;; Normalize an external dynamic registration once, then encode its wire snapshot.
(def (host-registration->wire (registration : HostRegistration)
                              (config       : ResolverConfig))
  => WireHostRegistration
  (using (record
          (normalize-host-registration/normalized-limits
           registration config.address-book-limits)
          :- HostRegistration)
    (unless (and record.issued-at
                 (string=? record.host registration.host))
      (raise-bad-argument host-registration->wire
                          "dynamic registration with canonical host DID"
                          registration))
    (normalized-host-registration->wire record config)))

;; Decode and validate one complete canonical dynamic wire registration.
(def (wire->host-registration (wire   : WireHostRegistration)
                              (config : ResolverConfig))
  => HostRegistration
  (when (or (fx> (length wire.addresses)
                 config.address-book-limits.maximum-addresses)
            (fx> (length wire.aliases)
                 config.address-book-limits.maximum-aliases))
    (raise-bad-argument wire->host-registration
                        "bounded wire registration collections"))
  (using (record
          (normalize-host-registration/normalized-limits
           (HostRegistration
            host: wire.host
            addresses: (map (lambda ((bytes :- :u8vector))
                              (decode-host-address
                               bytes config.address-book-limits))
                            wire.addresses)
            aliases: wire.aliases
            issued-at: wire.issued-at
            expire: wire.expire)
           config.address-book-limits)
          :- HostRegistration)
    (unless (and record.issued-at
                 (string=? record.host wire.host)
                 (equal? record.aliases wire.aliases))
      (raise-bad-argument wire->host-registration
                          "canonical dynamic wire registration" wire))
    record))

;; Validate the common query fields and return a normalized trace.
(def (validate-query-common (query-id : :string)
                            (trace    : :list)
                            (hops     : :fixnum)
                            (budget   : :fixnum)
                            (limit    : :fixnum)
                            (config   : ResolverConfig))
  => :list
  (check-wire-text! query-id config.maximum-query-id-bytes
                    validate-resolver-request
                    "nonempty bounded query ID")
  (unless (and (fx<= 0 hops config.maximum-hops)
               (fx<= 0 budget config.maximum-budget)
               (fx<= 1 limit config.address-book-limits.maximum-name-limit))
    (raise-bad-argument validate-resolver-request
                        "bounded hops, budget, and result limit"
                        hops budget limit))
  (normalize-trace trace config))

;; Validate a request and return a fresh canonical message snapshot.  Handles
;; query, registration and control requests.  Result/error classes are rejected.
(def (validate-resolver-request (request : :t)
                                (config  : ResolverConfig))
  => :t
  (cond
   ((!RegisterHost? request)
    (using (request :- !RegisterHost)
      (using (registration
              (wire->host-registration request.registration config)
              :- HostRegistration)
        (!RegisterHost registration:
                       (normalized-host-registration->wire registration config)))))
   ((!ResolveHost? request)
    (using (request :- !ResolveHost)
      (let ((trace (validate-query-common
                    request.query-id request.trace request.hops request.budget
                    request.limit config))
            (host (normalize-host-did
                   request.host config.address-book-limits)))
        (unless (string=? host request.host)
          (raise-bad-argument validate-resolver-request
                              "canonical query host DID" request.host host))
        (!ResolveHost query-id: request.query-id host: host trace: trace
                      hops: request.hops budget: request.budget
                      limit: request.limit refresh?: request.refresh?))))
   ((!ResolveName? request)
    (using (request :- !ResolveName)
      (let (trace (validate-query-common
                   request.query-id request.trace request.hops request.budget
                   request.limit config))
        (check-wire-text! request.alias
                          config.address-book-limits.maximum-alias-bytes
                          validate-resolver-request
                          "nonempty bounded query alias")
        (!ResolveName query-id: request.query-id alias: request.alias trace: trace
                      hops: request.hops budget: request.budget
                      limit: request.limit refresh?: request.refresh?))))
   ((!AddUpstream? request)
    (using (request :- !AddUpstream)
      (!AddUpstream upstream: (normalize-resolver-handle request.upstream config))))
   ((!RemoveUpstream? request)
    (using (request :- !RemoveUpstream)
      (!RemoveUpstream upstream: (normalize-resolver-handle request.upstream config))))
   ((!ListUpstreams? request)
    (!ListUpstreams))
   (else
    (raise-bad-argument validate-resolver-request
                        "resolver request" request))))

;; Registration receipts validate structure but not current liveness: a stale
;; receipt can legitimately carry retained, expired ordering information.
;; Requires wall-now to enforce allowed future skew and subject-DID matching.
(def (validate-register-result (result  : !RegisterResult)
                               (sent    : HostRegistration)
                               (wall-now : :integer)
                               (config  : ResolverConfig))
  => HostRegistration
  (unless (and (exact? wall-now)
               (<= 0 wall-now #x7fffffffffffffff))
    (raise-bad-argument validate-register-result
                        "nonnegative exact wall-now" wall-now))
  (using (record (wire->host-registration result.registration config)
                 :- HostRegistration)
    (unless (string=? record.host sent.host)
      (raise-bad-argument validate-register-result
                          "receipt host matches submitted host"
                          record.host sent.host))
    (unless (<= record.issued-at
                (+ wall-now config.address-book-limits.allowed-future-skew))
      (raise-bad-argument validate-register-result
                          "receipt issuance within allowed future skew"
                          record.issued-at wall-now))
    (if (fx= result.status resolver-registration-accepted)
      (unless (normalized-host-registration-semantic=?
               sent record config.address-book-limits)
        (raise-bad-argument validate-register-result
                            "accepted receipt echoing submitted registration"))
      ;; Stale: require strictly greater issuance than sent.
      (unless (> record.issued-at sent.issued-at)
        (raise-bad-argument validate-register-result
                            "stale receipt with strictly newer issuance"
                            record.issued-at sent.issued-at)))
    record))

(def (request-query-id (request : :t))
  => :string
  (cond
   ((!ResolveHost? request)
    (using (request :- !ResolveHost) request.query-id))
   ((!ResolveName? request)
    (using (request :- !ResolveName) request.query-id))
   (else
    (raise-bad-argument request-query-id "resolver query request" request))))

;; Validate a complete answer before any caller can mutate a cache.  Positive
;; records must be live at wall-now; the address book can impose a later floor.
(def (validate-resolve-result (result   : !ResolveResult)
                              (request  : :t)
                              (wall-now : :integer)
                              (config   : ResolverConfig))
  => ResolutionResult
  (unless (string=? result.query-id (request-query-id request))
    (raise-bad-argument validate-resolve-result "matching query ID"
                        result.query-id (request-query-id request)))
  (unless (if (fx= result.status resolver-result-found)
            (pair? result.registrations)
            (null? result.registrations))
    (raise-bad-argument validate-resolve-result
                        "found with records or negative/exhausted without records"
                        result.status result.registrations))
  (when (fx> (length result.registrations)
             (cond
              ((!ResolveHost? request) 1)
              (else
               (using (request :- !ResolveName) request.limit))))
    (raise-bad-argument validate-resolve-result
                        "answer within requested result limit"))
  (let loop ((rest result.registrations) (seen []) (records []))
    (if (null? rest)
      (ResolutionResult status: result.status registrations: (reverse! records))
      (using (record
              (admit-normalized-dynamic-host-registration
               (wire->host-registration (car rest) config)
               config.address-book-limits wall-now wall-now)
              :- HostRegistration)
        (when (member record.host seen)
          (raise-bad-argument validate-resolve-result
                              "answer with unique host DIDs" record.host))
        (cond
         ((!ResolveHost? request)
          (using (request :- !ResolveHost)
            (unless (string=? record.host request.host)
              (raise-bad-argument validate-resolve-result
                                  "answer matching queried host"
                                  record.host request.host))))
         (else
          (using (request :- !ResolveName)
            (unless (member request.alias record.aliases)
              (raise-bad-argument validate-resolve-result
                                  "answer matching queried alias"
                                  request.alias record.host)))))
        (loop (cdr rest) (cons record.host seen) (cons record records))))))

(def (validate-resolver-error (error  : !ResolverError)
                              (config : ResolverConfig))
  => ResolverError
  (check-wire-text! error.message config.maximum-error-bytes
                    validate-resolver-error
                    "nonempty bounded sanitized error message")
  (ResolverError error.code irritants: [error.message]))

(def (validate-upstream-result (result : !UpstreamResult)
                               (config : ResolverConfig))
  => !UpstreamResult
  (let loop ((rest result.upstreams) (previous #f) (upstreams []))
    (if (null? rest)
      (!UpstreamResult changed?: result.changed? upstreams: (reverse! upstreams))
      (using (handle (normalize-resolver-handle (car rest) config) :- Handle)
        (when (and previous
                   (or (resolver-handle<? handle previous)
                       (equal? handle previous)))
          (raise-bad-argument validate-upstream-result
                              "strictly sorted unique upstream Handles" handle))
        (loop (cdr rest) handle (cons handle upstreams))))))

;; REQUEST gate: accept only the concrete request classes listed in the protocol
;; table on their own fixed protocols.  Reject every result/error class on every
;; fixed request protocol, unknown protocols, and arbitrary /interaction/ strings.
;; This gate does not confer authority; Host authentication precedes it.
(def (validate-resolver-envelope (envelope : Envelope)
                                 (config   : ResolverConfig))
  => :t
  (cond
   ((string=? envelope.protocol proto:/ensemble/resolver)
    (unless (or (!ResolveHost? envelope.message)
                (!ResolveName? envelope.message))
      (raise-bad-argument validate-resolver-envelope
                          "query request on resolver query protocol"
                          envelope.message))
    (validate-resolver-request envelope.message config))
   ((string=? envelope.protocol proto:/ensemble/resolver/register)
    (unless (!RegisterHost? envelope.message)
      (raise-bad-argument validate-resolver-envelope
                          "registration request on resolver registration protocol"
                          envelope.message))
    (validate-resolver-request envelope.message config))
   ((string=? envelope.protocol proto:/ensemble/resolver/control)
    (unless (or (!AddUpstream? envelope.message)
                (!RemoveUpstream? envelope.message)
                (!ListUpstreams? envelope.message))
      (raise-bad-argument validate-resolver-envelope
                          "control request on resolver control protocol"
                          envelope.message))
    (validate-resolver-request envelope.message config))
   (else
    (raise-bad-argument validate-resolver-envelope
                        "known resolver protocol" envelope.protocol))))

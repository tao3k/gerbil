;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Resolver configuration, status, Handle, and bootstrap utilities
(import ../util
        :std/error
        :std/actor/message
        :std/ensemble/host/addrbook/interface
        :std/ensemble/host/addrbook/codec
        ./interface)
(export resolver-registration-status?
        resolver-result-status?
        resolver-error-code?
        normalize-resolver-config
        validate-resolver-actor
        normalize-resolver-handle
        admit-resolver-upstream
        resolver-handle<?)

(defrule (resolver-registration-status? expr)
  (let (value expr)
    (and (fixnum? value)
         (fx<= resolver-registration-accepted value resolver-registration-stale))))

(defrule (resolver-result-status? expr)
  (let (value expr)
    (and (fixnum? value)
         (fx<= resolver-result-found value resolver-result-exhausted))))

(defrule (resolver-error-code? expr)
  (let (value expr)
    (and (fixnum? value)
         (fx<= resolver-error-denied value resolver-error-unadvertisable))))

(def (check-resolver-text! (value   : :string)
                           (maximum : :fixnum)
                           (where   : :t)
                           (label   : :string))
  => :string
  (check-host-text! value maximum where label)
  value)

;; Validate relationships and return an independent effective configuration.
(def (normalize-resolver-config (config : ResolverConfig))
  => ResolverConfig
  (using (limits (normalize-address-book-limits config.address-book-limits)
                 :- AddressBookLimits)
    (unless (and (positive-capacity? config.static-answer-lifetime)
                 (positive-capacity? config.maximum-response-workers)
                 (positive-capacity? config.maximum-hops)
                 (positive-capacity? config.maximum-budget)
                 (positive-capacity? config.maximum-actor-name-bytes)
                 (positive-capacity? config.maximum-query-id-bytes)
                 (positive-capacity? config.maximum-error-bytes)
                 (positive-finite-real? config.rpc-timeout)
                 (positive-finite-real? config.maximum-query-duration))
      (raise-bad-argument normalize-resolver-config
                          "positive finite resolver limits" config))
    (check-resolver-text! config.actor-name config.maximum-actor-name-bytes
                          normalize-resolver-config
                          "nonempty bounded actor name")
    (unless (fx<= config.static-answer-lifetime limits.maximum-lifetime)
      (raise-bad-argument normalize-resolver-config
                          "publication lifetime no greater than address-book lifetime"
                          config.static-answer-lifetime limits.maximum-lifetime))
    (unless (<= config.rpc-timeout config.maximum-query-duration)
      (raise-bad-argument normalize-resolver-config
                          "RPC timeout no greater than maximum query duration"
                          config.rpc-timeout config.maximum-query-duration))
    (ResolverConfig
     actor-name:                config.actor-name
     address-book-limits:       limits
     static-answer-lifetime:   config.static-answer-lifetime
     rpc-timeout:              config.rpc-timeout
     maximum-query-duration:   config.maximum-query-duration
     maximum-response-workers: config.maximum-response-workers
     maximum-hops:             config.maximum-hops
     maximum-budget:           config.maximum-budget
     maximum-actor-name-bytes: config.maximum-actor-name-bytes
     maximum-query-id-bytes:   config.maximum-query-id-bytes
     maximum-error-bytes:      config.maximum-error-bytes)))

;; Validate a semantic resolver Handle without treating it as authenticated.
(def (validate-resolver-actor (actor  : :string)
                              (config : ResolverConfig))
  => :string
  (check-resolver-text! actor config.maximum-actor-name-bytes
                        validate-resolver-actor
                        "nonempty bounded actor name"))

(def (normalize-resolver-handle (handle : Handle)
                                (config : ResolverConfig))
  => Handle
  (let (host (normalize-host-did handle.host config.address-book-limits))
    (unless (string=? host handle.host)
      (raise-bad-argument normalize-resolver-handle "canonical host DID"
                          handle.host host))
    (Handle host (validate-resolver-actor handle.actor config))))

(def (resolver-handle<? (left  : Handle)
                        (right : Handle))
  => :boolean
  (or (string<? left.host right.host)
      (and (string=? left.host right.host)
           (string<? left.actor right.actor))))

;; Validate new runtime membership against passive static bootstrap data.
(def (admit-resolver-upstream (book     : AddressBook)
                              (upstream : Handle)
                              (self     : Handle))
  => Handle
  (when (equal? upstream self)
    (raise-bad-argument admit-resolver-upstream
                        "nonself upstream Handle" upstream))
  (unless (ormap (lambda ((record :- HostRegistration))
                   (and (not record.issued-at)
                        (pair? record.addresses)))
                 (book.host-addresses upstream.host))
    (raise-bad-argument admit-resolver-upstream
                        "upstream with locally usable bootstrap addresses"
                        upstream))
  upstream)

;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Public Host component ownership and delegation
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/interface
          :std/io/interface
          :std/io/tempfile
          :std/time/time
          :std/actor
          :std/net/address
          :std/crypto/pkey
          :std/ensemble/keystore/interface
          :std/ensemble/keystore/memory
          (prefix-in :std/ensemble/host/addrbook addrbook/)
          (prefix-in :std/ensemble/ucan/interface ucan/)
          (only-in :std/ensemble/ucan/context open-capability-context)
          (prefix-in ./resolver/interface resolver/)
          ./api)
  (export components-test)

  ;; Use actual Host/components and in-memory stores, with two signing principals
  ;; to distinguish a Host-bound issuer from arbitrary context signing authority.
  (def (call-with-components (proc : :procedure)
                             resolver: (resolver? : :boolean := #t)
                             path: (path : :string := ":memory:"))
    => :void
    (using (store (make-memory-keystore #u8(1 2 3)) : Keystore)
      (unwind-protect
        (let (dids
              (map (lambda ((seed : :fixnum))
                     (let (key (bytes->ed25519-private-key (make-u8vector 32 seed)))
                       (unwind-protect (store.put-private-key! key)
                         (foreign-release! (PrivKey-key key)))))
                   [41 42]))
          (using (context (open-capability-context ":memory:" store) : ucan/CapabilityContext)
            (unwind-protect
              (using (host (new-host (car dids) context
                                     config: (normalize-host-config
                                              (HostConfig address-book-path: path
                                                          memory-budget: (expt 2 28))
                                              max-connections: 8 max-streams: 32)
                                     resolver-config: (and resolver? (resolver/ResolverConfig)))
                           : Host)
                (unwind-protect
                  ;; Only fault/seed fixtures inspect internal storage; services use Resolver.
                  (proc host context (slot-ref (interface-instance-object host) 'address-book)
                        (car dids) (cadr dids))
                  (host.close)))
              (ucan/CapabilityContext-close context))))
        (store.close)))
    (void))

  (def components-test
    (test-suite "Host public components"
      (test-case "cached facades cannot be widened to owning components"
        (call-with-components
         (lambda ((host : Host) context book did other)
           (def resolver (host.resolver))
           (def capability-context (host.capability-context))
           ;; Owning implementations retain their explicit Closer base; the
           ;; public borrowed facades below deliberately do not implement it.
           (for-each
            (lambda (owner)
              (check (eq? (interface-instance-object (Closer owner))
                          (interface-instance-object owner)) => #t))
            [host book context (slot-ref (interface-instance-object host) 'resolver)])
           (check (eq? resolver (host.resolver)) => #t)
           (check (eq? capability-context (host.capability-context)) => #t)
           (check (Resolver? resolver) => #t)
           (check (CapabilityContext? capability-context) => #t)
           (check (eq? (interface-instance-object capability-context) (interface-instance-object context)) => #f)
           (for-each (lambda (component)
                       (check-exception (Closer component) interface-cast-error?))
                     [resolver capability-context])
           (check-exception (addrbook/AddressBook resolver) interface-cast-error?)
           (check-exception (resolver/Resolver resolver) interface-cast-error?)
           (check-exception (ucan/CapabilityContext capability-context) interface-cast-error?))))

      (test-case "services configure and look up static hosts without registration records"
        (call-with-components
         (lambda ((host : Host) context book did other)
           (def address (DNSAddress "service.example" 8443))
           (def replacement (DNSAddress "replacement.example" 8443))
           (using (view (host.resolver) : Resolver)
             (check (view.lookup-addresses other) => [])
             (check (view.lookup-hosts "service") => [])
             (view.add-host! other [address] aliases: ["service"])
             (check (view.lookup-addresses other) => [address])
             (check (view.lookup-hosts "service") => [other])
             (view.add-host! did [address] aliases: ["service"])
             (check (length (view.lookup-hosts "service")) => 2)
             (check (length (view.lookup-hosts "service" limit: 1)) => 1)
             (view.add-host! other [replacement] aliases: ["replacement"])
             (check (view.lookup-addresses other) => [replacement])
             (check (view.lookup-hosts "service") => [did])
             (check (view.lookup-hosts "replacement") => [other])
             (check-exception (view.add-host! other [address] aliases: [(make-string 257 #\a)])
                              ContractViolation?)
             (check (view.lookup-addresses other) => [replacement])
             (check (view.lookup-hosts "replacement") => [other])
             (view.add-host! other [])
             (check (view.lookup-addresses other) => [])
             (check (view.lookup-hosts "replacement") => [])
             (check-exception (view.lookup-hosts "service" limit: 0) ContractViolation?)))))

      (test-case "address lookup combines live routes while static writes preserve dynamic state"
        (call-with-components
         (lambda ((host : Host) context book did other)
           (def dynamic-address (DNSAddress "dynamic.example" 8443))
           (def shared-address (DNSAddress "shared.example" 8443))
           (def static-address (DNSAddress "static.example" 8443))
           ;; This is internal discovery state, not part of the service-facing API.
           (addrbook/AddressBook-update-host-registration!
            book (addrbook/HostRegistration host: other
                                           addresses: [dynamic-address shared-address]
                                           aliases: ["dynamic"]
                                           issued-at: (current-time-seconds)
                                           expire: (+ (current-time-seconds) 60)))
           (using (view (host.resolver) : Resolver)
             (view.add-host! other [shared-address static-address] aliases: ["static"])
             (check (view.lookup-addresses other) => [dynamic-address shared-address static-address])
             (check (view.lookup-hosts "dynamic") => [other])
             ;; Effective name lookup lets a live dynamic record shadow static aliases.
             (check (view.lookup-hosts "static") => [])
             (view.add-host! other [static-address] aliases: ["dynamic"])
             (check (view.lookup-hosts "dynamic") => [other])
             (view.add-host! other [])
             (check (view.lookup-addresses other) => [dynamic-address shared-address])
             (check (view.lookup-hosts "dynamic") => [other])))))

      (test-case "resolver lookups return addresses and DIDs without ambient Host"
        (call-with-components
         (lambda ((host : Host) context book did other)
           (using (resolver (host.resolver) : Resolver)
             (def address (DNSAddress "service.example" 8443))
             (resolver.add-host! other [address] aliases: ["service"])
             (parameterize ((current-host #f) (current-actor-host #f))
               (check (resolver.upstreams) => [])
               (check (resolver.lookup-addresses other) => [address])
               (check (resolver.lookup-hosts "service" limit: 1) => [other])
               (check (resolver.lookup-addresses did) => [])
               (check (resolver.lookup-hosts "missing") => [])
               (check-exception (resolver.lookup-hosts "service" limit: 0) ContractViolation?)
               (check (current-host) => #f)
               (check (current-actor-host) => #f))))))

      (test-case "disabled discovery retains local lookup and static configuration"
        (call-with-components
         (lambda ((host : Host) context book did other)
           (using (resolver (host.resolver) : Resolver)
             (def address (DNSAddress "local.example" 8443))
             (def upstream (Handle other "/ensemble/resolver/v0"))
             (check (resolver.lookup-addresses other) => [])
             (resolver.add-host! other [address] aliases: ["local"])
             (check (resolver.lookup-addresses other) => [address])
             (check (resolver.lookup-hosts "local") => [other])
             (check (resolver.lookup-hosts "missing") => [])
             (check (resolver.upstreams) => [])
             (check (resolver.remove-upstream! upstream) => #f)
             (check-exception (resolver.add-upstream! upstream) ContractViolation?)
             (host.close)
             (check-exception (resolver.lookup-addresses other) Closed?)
             (check-exception (resolver.lookup-hosts "local") Closed?)
             (check-exception (resolver.upstreams) Closed?)
             (check-exception (resolver.remove-upstream! upstream) Closed?)
             (check-exception (resolver.add-upstream! upstream) Closed?)))
         resolver: #f))

      (test-case "upstream administration requires static bootstrap on every add"
        (call-with-components
         (lambda ((host : Host) context book did other)
           (using (resolver (host.resolver) : Resolver)
             (def address (DNSAddress "registry.example" 8443))
             (def upstream (Handle other "/ensemble/resolver/v0"))
             (check-exception (resolver.add-upstream! upstream) ContractViolation?)
             ;; Learned dynamic data is deliberately insufficient for bootstrap.
             (addrbook/AddressBook-update-host-registration!
              book (addrbook/HostRegistration host: other addresses: [address]
                                             issued-at: (current-time-seconds)
                                             expire: (+ (current-time-seconds) 60)))
             (check-exception (resolver.add-upstream! upstream) ContractViolation?)
             (check (resolver.upstreams) => [])
             (resolver.add-host! other [address] aliases: ["registry"])
             (check (resolver.add-upstream! upstream) => #t)
             (check (resolver.add-upstream! upstream) => #f)
             (check (resolver.upstreams) => [upstream])
             (resolver.add-host! other [])
             (check-exception (resolver.add-upstream! upstream) ContractViolation?)
             (check (resolver.upstreams) => [upstream])
             (resolver.add-host! other [address])
             (check (resolver.remove-upstream! upstream) => #t)
             (check (resolver.remove-upstream! upstream) => #f)
             (check (resolver.upstreams) => [])
             (check (resolver.lookup-addresses other) => [address])
             (resolver.add-host! did [address])
             (check-exception (resolver.add-upstream! (Handle did "/ensemble/resolver/v0"))
                              ContractViolation?)))))

      (test-case "Host constructs persistent storage from its configured path"
        (call-with-temporary-directory "host-components"
          (lambda (dir)
            (let ((path (path-expand "addresses.db" dir))
                  (address (DNSAddress "persistent.example" 8443)))
              (call-with-components
               (lambda ((host : Host) context book did other)
                 (using (resolver (host.resolver) : Resolver)
                   (resolver.add-host! other [address] aliases: ["saved"])))
               path: path)
              (call-with-components
               (lambda ((host : Host) context book did other)
                 (using (resolver (host.resolver) : Resolver)
                   (check (resolver.lookup-addresses other) => [address])
                   (check (resolver.lookup-hosts "saved") => [other])))
               path: path)))))

      (test-case "capability grants bind the Host issuer without saving tokens or trust"
        (call-with-components
         (lambda ((host : Host) context book did other)
           (using (view (host.capability-context) : CapabilityContext)
             (check (view.normalize-did did) => did)
             (check (view.principals) => (ucan/CapabilityContext-principals context))
             (check (eq? (view.public-key did) (ucan/CapabilityContext-public-key context did)) => #t)
             (def roots (view.roots))
             (for-each
              (lambda ((kind : :fixnum))
                (let ((audience (if (fx= kind ucan/BROADCAST) "*" other))
                      (group (and (fx= kind ucan/BROADCAST) "/team"))
                      (expire (+ (current-time-seconds) 60)))
                  (def subject (if (fx= kind ucan/DELEGATE) did audience))
                  (using (token (view.grant! kind audience subject "/service" expire group) : ucan/Token)
                    (check token.type => kind)
                    (check token.issuer => did)
                    (check token.audience => audience)
                    (check token.subject => subject)
                    (check token.protocol => "/service")
                    (check token.expire => expire)
                    (check token.group => group)
                    (check token.chain => #f)
                    (check (view.verify token) => ucan/!VerificationOK))))
              [ucan/DELEGATE ucan/INVOKE ucan/BROADCAST])
             (check (view.roots) => roots)
             (check (ucan/CapabilityContext-list-tokens context (lambda (_) #t)) => [])
             (check (ucan/CapabilityContext-input-anchors context (lambda (_) #t)) => [])
             (check (ucan/CapabilityContext-output-anchors context (lambda (_) #t)) => [])
             (check-exception (view.grant! ucan/REVOKE other "*" "/service" (+ (current-time-seconds) 60))
                              ContractViolation?)
             (check-exception (view.grant! ucan/INVOKE "not-a-did" "not-a-did" "/service" (+ (current-time-seconds) 60))
                              ContractViolation?)
             ;; The owning API permits signing expired tokens; verification rejects them.
             (check (view.verify (view.grant! ucan/INVOKE other other "/service" 0))
                    => ucan/!TokenExpiredVerificationError)))))

      (test-case "retained facades follow backend closure and keep accessor identity"
        (call-with-components
         (lambda ((host : Host) context book did other)
           (using ((resolver (host.resolver) : Resolver)
                   (context (host.capability-context) : CapabilityContext))
             (host.close)
             (check (eq? resolver (host.resolver)) => #t)
             (check (eq? context (host.capability-context)) => #t)
             (check-exception (resolver.lookup-addresses other) Closed?)
             (check-exception (resolver.lookup-hosts "service") Closed?)
             (check-exception (resolver.add-host! other [(DNSAddress "closed.example" 8443)]) Closed?)
             (check-exception (resolver.upstreams) Closed?)
             (check-exception (context.principals) Closed?)
             (check-exception (context.grant! ucan/INVOKE other other "/service" (+ (current-time-seconds) 60)) Closed?)))))))
 ))

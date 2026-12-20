;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Borrowed Host component facades
(import :std/error
        :std/interface
        :std/actor/message
        :std/crypto/pkey
        :std/net/address/types
        (only-in :std/list/list delete-duplicates/hash)
        ./util
        ./addrbook/interface
        ../ucan/interface
        ../ucan/ext
        ./resolver/interface
        (only-in ./resolver/util admit-resolver-upstream)
        (prefix-in ./interface public/))
(export new-resolver-facade
        new-capability-context-facade)

;; These objects implement only the public interfaces. Casting a facade cannot
;; recover the owning interface; only the selected public operations are installed.
;; Host caches each interface instance. Backend lifetime and synchronization stay
;; with the existing components, including calls racing with aggregate shutdown.
(defclass resolver-facade
  ((book    :- AddressBook)
   (backend :? Resolver))
  final: #t transparent: #f)

(defclass capability-context-facade
  ((backend :- CapabilityContext)
   (issuer  :  :string))
  final: #t transparent: #f)

(def (new-resolver-facade (book    :  AddressBook)
                          (backend :? Resolver))
  => public/Resolver
  (public/Resolver (resolver-facade book: book backend: backend)))

;; Issuer is the canonical DID already validated by new-host/new-network.
(def (new-capability-context-facade (backend : CapabilityContext)
                                    (issuer  : :string))
  => public/CapabilityContext
  (public/CapabilityContext (capability-context-facade backend: backend issuer: issuer)))

(def (registration-addresses (records : :list))
  => :list
  (delete-duplicates/hash
   (apply append
          (map (lambda ((record :- HostRegistration)) record.addresses) records))
   from-end?: #t))

(def (registration-hosts (records : :list))
  => :list
  (delete-duplicates/hash
   (map (lambda ((record :- HostRegistration)) record.host) records)
   from-end?: #t))

;; Local reads preserve static fallback and need no actor. Discovery uses the
;; existing resolver RPC and its configured deadline; no additional workers.
;; Both an ordinary miss and exhausted discovery return an empty list.
(def (resolver-lookup-addresses (self : resolver-facade)
                                (host : :string))
  => :list
  (let (local (self.book.host-addresses host))
    (registration-addresses
     (cond
      ((pair? local) local)
      (self.backend
       (using (result (self.backend.resolve-host host) : ResolutionResult)
         result.registrations))
      (else [])))))

(def (resolver-lookup-hosts (self  : resolver-facade)
                            (alias : :string)
                            limit: (limit :? :fixnum := #f))
  => :list
  (let (local (self.book.name-hosts alias limit: limit effective: #t))
    (registration-hosts
     (cond
      ((pair? local) local)
      (self.backend
       (using (result (self.backend.resolve-name alias limit: limit) : ResolutionResult)
         result.registrations))
      (else [])))))

;; Static configuration is a whole-entry replacement, independent of dynamic
;; registration state. The backend validates and commits it atomically.
(def (resolver-add-host! (self      :  resolver-facade)
                         (host      :  :string)
                         (addresses :~ (list-of? Address?) :- :list)
                         aliases: (aliases :~ (list-of? string?) :- :list := []))
  => :void
  (self.book.set-static-host-registration!
   host (HostRegistration host: host addresses: addresses aliases: aliases)))

;; Check bootstrap even for an already configured upstream. The actor repeats
;; admission for new membership and remains the sole owner of its upstream set.
(def (resolver-add-upstream! (self     : resolver-facade)
                             (upstream : Handle))
  => :boolean
  (if self.backend
    (begin
      (admit-resolver-upstream self.book upstream (self.backend.handle))
      (self.backend.add-upstream! upstream))
    (begin
      (self.book.limits)
      (raise-contract-violation resolver-add-upstream! "resolver discovery is disabled"))))

(def (resolver-remove-upstream! (self     : resolver-facade)
                                (upstream : Handle))
  => :boolean
  (if self.backend
    (self.backend.remove-upstream! upstream)
    (begin (self.book.limits) #f)))

(def (resolver-upstreams (self : resolver-facade))
  => :list
  (if self.backend
    (self.backend.upstreams)
    (begin (self.book.limits) [])))

(implement public/Resolver resolver-facade
  (lookup-addresses __resolver-lookup-addresses)
  (lookup-hosts __resolver-lookup-hosts)
  (add-host! __resolver-add-host!)
  (add-upstream! __resolver-add-upstream!)
  (remove-upstream! __resolver-remove-upstream!)
  (upstreams __resolver-upstreams))

(defdelegate (self : capability-context-facade) self.backend capability-context
  (normalize-did ((did : :string)) :string)
  (principals () :list)
  (public-key ((did : :string)) PubKey)
  (verify ((token : Token)) VerificationResult)
  (roots ((implicit? : :boolean)) :list))

;; Reuse UCAN grant construction and signing, binding only the issuer. Signing
;; retains its normal validation; issuing a token neither saves it nor adds trust.
(def (capability-context-grant! (self     :  capability-context-facade)
                               (type     :  :fixnum)
                               (audience :  :string)
                               (subject  :  :string)
                               (protocol :  :string)
                               (expire   :  :integer)
                               (group    :? :string))
  => Token
  (self.backend.grant! type self.issuer audience protocol expire subject: subject group: group))

(implement public/CapabilityContext capability-context-facade
  (normalize-did __capability-context-normalize-did)
  (principals __capability-context-principals)
  (public-key __capability-context-public-key)
  (verify __capability-context-verify)
  (roots __capability-context-roots)
  (grant! __capability-context-grant!))

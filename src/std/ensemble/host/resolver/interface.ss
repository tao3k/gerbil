;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Resolver interfaces, configuration, results, and status values
(import :std/error
        :std/io/interface/base
        :std/serde/interface
        :std/serde/deserialize
        :std/actor/message
        :std/ensemble/host/addrbook/interface)
(export #t)

;; Canonical actor name used by the default resolver configuration.
(def actor:/ensemble/resolver "/ensemble/resolver/v0")

;; These numeric values are part of the version-0 resolver wire contract.
(def resolver-registration-accepted 0)
(def resolver-registration-stale    1)

(def resolver-result-found     0)
(def resolver-result-not-found 1)
(def resolver-result-exhausted 2)

(def resolver-error-denied          0)
(def resolver-error-invalid-request 1)
(def resolver-error-busy            2)
(def resolver-error-conflict        3)
(def resolver-error-storage         4)
(def resolver-error-closed          5)
(def resolver-error-timeout         6)
(def resolver-error-capacity        7)
(def resolver-error-unadvertisable  8)

;; Local result value shared by host and alias lookup convenience procedures.
(defclass ResolutionResult
  ((status        :  :fixnum)
   (registrations :~ (list-of? HostRegistration?)             :- :list))
  final: #t)

;; Resolver limits are immutable by convention. Normalization snapshots the
;; nested address-book policy and checks all cross-field relationships.
(defclass ResolverConfig
  ((actor-name                :  :string                                  := actor:/ensemble/resolver)
   (address-book-limits       :  AddressBookLimits                        := (AddressBookLimits))
   (static-answer-lifetime   :  :fixnum                                  := 300)
   (rpc-timeout              :  :real                                    := 5)
   (maximum-query-duration   :  :real                                    := 30)
   (maximum-response-workers :  :fixnum                                  := 32)
   (maximum-hops             :  :fixnum                                  := 4)
   (maximum-budget           :  :fixnum                                  := 16)
   (maximum-actor-name-bytes :  :fixnum                                  := 256)
   (maximum-query-id-bytes   :  :fixnum                                  := 256)
   (maximum-error-bytes      :  :fixnum                                  := 1024))
  final: #t)

(defobject-untaint ResolverConfig)

(deferror-class ResolverError (code) resolver-error?
  (lambda (self code where: (where #f) irritants: (irritants []))
    (let* ((contextual? where)
           (payload (if contextual? (cdr irritants) irritants))
           (message (car payload))
           (details (cdr payload)))
      (Error:::init! self message where: where
                     irritants: (if contextual?
                                  (cons (car irritants) details)
                                  details))
      (set! self.code code))))

(defraise/context (raise-resolver-error where code message irritants ...)
  (ResolverError code irritants: [message irritants ...]))

;; Resolver actor contract. Phase 3 defines the interface only; construction and
;; actor behavior are implemented after the Host integration review gate.
(interface (Resolver Closer)
  (peer)
  => LocalActor

  (handle)
  => Handle

  (resolve-host (host     :  :string)
                timeout: (timeout  :? :real    := #f)
                expire:  (expire   :? :integer := #f)
                refresh: (refresh? :  :boolean := #f))
  => ResolutionResult

  (resolve-name (alias    :  :string)
                limit:   (limit    :? :fixnum  := #f)
                timeout: (timeout  :? :real    := #f)
                expire:  (expire   :? :integer := #f)
                refresh: (refresh? :  :boolean := #f))
  => ResolutionResult

  (add-upstream! (upstream : Handle))
  => :boolean

  (remove-upstream! (upstream : Handle))
  => :boolean

  (upstreams)
  => :list)

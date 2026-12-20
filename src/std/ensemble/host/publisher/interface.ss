;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Host-owned publication configuration and actor control messages
(import ../util
        :std/error
        :std/io/interface/base
        :std/actor/message
        :std/serde/interface
        :std/serde/deserialize
        :std/ensemble/host/addrbook/interface)
(export #t)

(def actor:/ensemble/publisher "/ensemble/publisher/v0")
(def proto:/ensemble/publisher/control "/ensemble/publisher/control/v0")

;; Immutable by convention once supplied to a Host. Registration TTL is distinct
;; from both RPC expiration and the resolver's finite static-answer lifetime.
(defclass PublisherConfig
  ((publication-interval : :real := 600)
   (registration-ttl     : :integer := 3600)
   (publication-jitter   : :real := .1)
   (rpc-timeout          : :real := 5)
   (retry-delay-initial  : :real := 1)
   (retry-delay-maximum  : :real := 60)
   (maximum-registries   : :fixnum := 32))
  final: #t)

(defobject-untaint PublisherConfig)

(def (normalize-publisher-config (config : PublisherConfig)
                                 (limits : AddressBookLimits))
  => PublisherConfig
  (for-each
   (lambda ((duration :- :real))
     (unless (positive-finite-real? duration)
       (raise-bad-argument normalize-publisher-config "positive finite duration" duration)))
   [config.publication-interval config.rpc-timeout
    config.retry-delay-initial config.retry-delay-maximum])
  (unless (and (finite? config.publication-jitter)
               (<= 0 config.publication-jitter) (< config.publication-jitter 1))
    (raise-bad-argument normalize-publisher-config "jitter fraction in [0,1)"
                        config.publication-jitter))
  (unless (and (exact-integer? config.registration-ttl)
               (<= 1 config.registration-ttl limits.maximum-lifetime)
               (>= config.registration-ttl
                   (+ 1 (ceiling (+ (* (exact config.publication-interval)
                                       (+ 1 (exact config.publication-jitter)))
                                    (exact config.rpc-timeout))))))
    (raise-bad-argument normalize-publisher-config
                        "TTL within book policy with refresh, RPC and timestamp rounding margin"
                        config.registration-ttl))
  (unless (<= config.retry-delay-initial config.retry-delay-maximum)
    (raise-bad-argument normalize-publisher-config "retry initial delay at most maximum"))
  (unless (<= 1 config.maximum-registries 1024)
    (raise-bad-argument normalize-publisher-config "registry capacity in [1,1024]"
                        config.maximum-registries))
  (PublisherConfig
   publication-interval: config.publication-interval
   registration-ttl: config.registration-ttl
   publication-jitter: config.publication-jitter
   rpc-timeout: config.rpc-timeout
   retry-delay-initial: config.retry-delay-initial
   retry-delay-maximum: config.retry-delay-maximum
   maximum-registries: config.maximum-registries))

;; Control messages carry codec endpoint blobs, never runtime Address graphs.
;; Empty announced addresses disable publication; empty registry addresses clear
;; that DID's static bootstrap route. Target membership is a separate command.
(defclass !SetAnnouncement
  ((addresses :~ (list-of? u8vector?) :- :list)
   (aliases   :~ (list-of? string?)   :- :list := []))
  final: #t)

(defclass !SetRegistries
  ((registries :~ (list-of? Handle?) :- :list))
  final: #t)

(defclass !SetRegistryAddresses
  ((registry  :  Handle)
   (addresses :~ (list-of? u8vector?) :- :list))
  final: #t)

(defclass !GetRegistryAddresses
  ((registry : Handle))
  final: #t)

(defclass !GetPublication () final: #t)

(defclass !PublicationState
  ((addresses  :~ (list-of? u8vector?) :- :list)
   (aliases    :~ (list-of? string?)   :- :list)
   (registries :~ (list-of? Handle?)   :- :list))
  final: #t)

(defclass !RegistryAddressesResult
  ((registry  :  Handle)
   (addresses :~ (list-of? u8vector?) :- :list))
  final: #t)

(defobject-untaint
  !SetAnnouncement !SetRegistries !SetRegistryAddresses !GetRegistryAddresses
  !GetPublication !PublicationState !RegistryAddressesResult)

;; Private owning interface used by Host; administration uses actor messages.
;; The public Host API exports configuration/messages, not this owning reference.
(interface (Publisher Closer)
  (peer) => LocalActor
  (handle) => Handle)

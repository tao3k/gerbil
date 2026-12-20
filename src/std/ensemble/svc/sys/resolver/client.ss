;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Remote implementation of the Host Resolver facade
(import :std/actor
        (only-in :std/ensemble/client/interface service-request)
        :std/interface
        ./interface
        ./proto)
(export new-resolver-client)

(defclass resolver-client
  ((peer    : Peer)
   (timeout : :real))
  final: #t)

;; Allow room beyond the default Host resolver RPC deadline. Deployments with
;; longer discovery deadlines should select a correspondingly longer timeout.
(def (new-resolver-client (peer : Peer)
                          timeout: (timeout : :real := 10))
  => Resolver
  (Resolver (resolver-client peer: peer timeout: timeout)))

(defcall-actor (call-resolver (self    : resolver-client)
                             (request : :t))
  (service-request self.peer request proto:/sys/resolver timeout: self.timeout)
  error: "resolver request failed")

(implement Resolver resolver-client
  (lookup-addresses
   (lambda (self host)
     (: (call-resolver self (!LookupAddresses host: host))
        :list)))
  (lookup-hosts
   (lambda (self alias limit: limit)
     (: (call-resolver self (!LookupHosts alias: alias limit: limit))
        :list)))
  (add-host!
   (lambda (self host addresses aliases: aliases)
     (: (call-resolver self (!AddHost host: host addresses: addresses aliases: aliases))
        :void)))
  (add-upstream!
   (lambda (self upstream)
     (: (call-resolver self (!AddUpstream upstream: upstream))
        :boolean)))
  (remove-upstream!
   (lambda (self upstream)
     (: (call-resolver self (!RemoveUpstream upstream: upstream))
        :boolean)))
  (upstreams
   (lambda (self)
     (: (call-resolver self (!Upstreams))
        :list))))

;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Remote Cap facade
(import :std/actor
        (only-in :std/ensemble/client/interface service-request)
        :std/interface
        :std/ensemble/ucan/interface
        ./interface
        ./proto)
(export new-cap-client)

(defclass cap-client
  ((peer    : Peer)
   (timeout : :real))
  final: #t)

(def (new-cap-client (peer : Peer)
                     timeout: (timeout : :real := 30))
  => Cap
  (Cap (cap-client peer: peer timeout: timeout)))

(defcall-actor (call-cap (self    : cap-client)
                        (request : :t))
  (service-request self.peer request proto:/sys/cap timeout: self.timeout)
  error: "capability request failed")

(implement Cap cap-client
  (principals
   (lambda (self)
     (: (call-cap self (!Principals)) :list)))
  (roots
   (lambda (self implicit?)
     (: (call-cap self (!Roots implicit: implicit?)) :list)))
  (add-root!
   (lambda (self did)
     (: (call-cap self (!AddRoot did: did)) :void)))
  (remove-root!
   (lambda (self did)
     (: (call-cap self (!RemoveRoot did: did)) :void)))
  (input-anchors
   (lambda (self)
     (: (call-cap self (!InputAnchors)) :list)))
  (output-anchors
   (lambda (self)
     (: (call-cap self (!OutputAnchors)) :list)))
  (add-input-anchor!
   (lambda (self token)
     (: (call-cap self (!AddInputAnchor token: token)) :void)))
  (remove-input-anchor!
   (lambda (self token)
     (: (call-cap self (!RemoveInputAnchor token: token)) :void)))
  (add-output-anchor!
   (lambda (self token)
     (: (call-cap self (!AddOutputAnchor token: token)) :void)))
  (remove-output-anchor!
   (lambda (self token)
     (: (call-cap self (!RemoveOutputAnchor token: token)) :void)))
  (list-tokens
   (lambda (self)
     (: (call-cap self (!ListTokens)) :list)))
  (grant!
   (lambda (self type audience subject protocol expire group)
     (: (call-cap self
          (!Grant type: type audience: audience subject: subject protocol: protocol expire: expire group: group))
        Token)))
  (delegate!
   (lambda (self parent type audience subject protocol expire group)
     (: (call-cap self
          (!Delegate parent: parent type: type audience: audience subject: subject protocol: protocol
                     expire: expire group: group))
        Token)))
  (verify
   (lambda (self token)
     (: (call-cap self (!Verify token: token)) CapVerification))))

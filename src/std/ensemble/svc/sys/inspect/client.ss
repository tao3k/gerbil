;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Remote inspection facade
(import :std/actor
        (only-in :std/ensemble/client/interface service-request)
        :std/interface
        ./interface
        ./proto)
(export new-inspect-client)

(defclass inspect-client
  ((peer    : Peer)
   (timeout : :real))
  final: #t)

(def (new-inspect-client (peer : Peer)
                         timeout: (timeout : :real := 30))
  => Inspect
  (Inspect (inspect-client peer: peer timeout: timeout)))

(defcall-actor (call-inspect (self    : inspect-client)
                            (request : :t))
  (service-request self.peer request proto:/sys/inspect timeout: self.timeout)
  error: "inspection request failed")

(implement Inspect inspect-client
  (info
   (lambda (self)
     (: (call-inspect self (!Info))
        ServerInfo)))
  (platform
   (lambda (self)
     (: (call-inspect self (!Platform)) :string)))
  (system
   (lambda (self)
     (: (call-inspect self (!System)) :string)))
  (configure-command
   (lambda (self)
     (: (call-inspect self (!ConfigureCommand)) :string)))
  (actors
   (lambda (self)
     (: (call-inspect self (!Actors))
        :list)))
  (services
   (lambda (self)
     (: (call-inspect self (!Services))
        :list)))
  (status
   (lambda (self name)
     (call-inspect self (!ServiceStatus name: name))))
  (supervision
   (lambda (self path)
     (: (call-inspect self (!Supervision path: path))
        :list)))
  (connections
   (lambda (self)
     (: (call-inspect self (!Connections))
        :list)))
  (streams
   (lambda (self)
     (: (call-inspect self (!Streams))
        :list))))

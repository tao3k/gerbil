;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Borrowed process-control facade over ordinary authorized actor calls
(import :std/actor
        (only-in :std/ensemble/client/interface service-request)
        :std/interface
        (only-in :std/ensemble/server/config ServiceModule)
        ./interface
        ./proto)
(export new-control-client)

(defclass control-client
  ((peer    : Peer)
   (timeout : :real))
  final: #t)

(def (new-control-client (peer : Peer)
                         timeout: (timeout : :real := default-reply-timeout))
  => Control
  (Control (control-client peer: peer timeout: timeout)))

(defcall-actor (call-control (self     : control-client)
                            (request  : :t)
                            (protocol : :string := proto:/sys/control))
  (service-request self.peer request protocol timeout: self.timeout)
  error: "server control request failed")

(implement Control control-client
  (status
   (lambda (self)
     (: (call-control self (!Status) proto:/actor/control)
        ControlStatus)))
  (shutdown!
   (lambda (self)
     (: (call-control self (!ShutdownProcess))
        :void)))
  (start-service!
   (lambda (self name spec persist?)
     (: (call-control self (!StartService name: name module: spec persist: persist?))
        Handle)))
  (stop-service!
   (lambda (self name)
     (: (call-control self (!StopService name: name))
        :boolean)))
  (restart!
   (lambda (self params)
     (: (call-control self (!RestartProcess params: params))
        :void))))

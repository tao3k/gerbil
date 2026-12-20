;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Raw remote evaluation facade; expansion lives in the optional frontend
(import :std/actor
        (only-in :std/ensemble/client/interface service-request)
        :std/error
        :std/interface
        :std/io
        :std/time/time
        :std/ensemble/host/interface
        ./interface
        ./proto
        ./code
        ./console)
(export new-repl-client)

(defclass repl-client
  ((host    : Host)
   (peer    : Peer)
   (timeout : :real))
  final: #t)

(defclass session-client
  ((ticket  : ReplTicket)
   (io      : console)
   (timeout : :real)
   (input   : Writer)
   (output  : Reader)
   (error   : Reader)
   (closed  : :boolean := #f))
  final: #t)

(def (new-repl-client (peer : Peer)
                      host: (host : Host := (current-host))
                      timeout: (timeout : :real := 300))
  => Repl
  (Repl (repl-client host: host peer: peer timeout: timeout)))

(defcall-actor (call-repl (self : repl-client)
                         (check-version? : :boolean))
  (service-request self.peer (!Open version: (gerbil-version-string) check-version?: check-version?)
       proto:/sys/repl timeout: self.timeout)
  error: "REPL open failed")

;; An explicit grant accompanies every request to the temporary session protocol.
;; The session lifetime bounds even an otherwise long evaluation timeout.
(defcall-actor (call-session (self : session-client)
                             (request : :t))
  (begin
    (when self.closed (raise-io-closed call-session "REPL session closed"))
    (using (ticket self.ticket : ReplTicket)
      (unless (time-seconds-before? ticket.token.expire)
        (raise-io-closed call-session "REPL session expired"))
      (let* ((protocol (actor-next-interaction-protocol!))
             (deadline (min ticket.token.expire (+ (##current-time-point) self.timeout))))
        (send-message!
         (Envelope source: (actor-local-peer) dest: ticket.peer message: request
                   protocol: ticket.token.protocol auth: (Auth auth: ticket.token)
                   continue: (Continue protocol: protocol) expire: (exact (ceiling deadline))))
        (<- protocol: protocol timeout: (seconds->time deadline)
            (_ @message)))))
  error: "REPL session request failed")

(def (repl-open (self : repl-client)
                check-version: (check-version? : :boolean := #t))
  => ReplSession
  (using ((ticket (call-repl self check-version?) : ReplTicket)
          (control (self.host.network-control) : NetworkControl)
          (io (new-console #f 65536) : console))
    (try
     (using (peer ticket.peer : Handle)
       (console-start! io
         (control.open-stream! peer.host ticket.token.protocol ticket.token
                               expire: ticket.token.expire)
         #f void)
       (console-start! io
         (control.open-stream! peer.host (string-append ticket.token.protocol "/stderr") ticket.token
                               expire: ticket.token.expire)
         #t void))
     (ReplSession
      (session-client ticket: ticket io: io timeout: self.timeout
                       input: (open-output-port-buffered-writer (console-port io 0))
                       output: (open-input-port-buffered-reader (console-port io 1))
                       error: (open-input-port-buffered-reader (console-port io 2))))
     (catch (e) (console-close! io) (raise e)))))

(def (session-close (self : session-client))
  => :void
  (unless self.closed
    (unwind-protect!
      (call-session self (!Shutdown))
      (set! self.closed #t)
      (console-close! self.io)))
  (void))

(implement Repl repl-client
  (open __repl-open))

(implement Closer session-client
  (close __session-close))

(implement ReplSession session-client
  (eval
   (lambda (self code mode: mode pretty: pretty width: width serials: serials
            class-names: class-names debug: debug arguments: arguments)
     (: (call-session self
          (!Eval code: (encode-repl-code code) mode: mode pretty: pretty width: width
                 serials: serials class-names: class-names debug: debug arguments: arguments))
        EvalResult)))
  (inspect
   (lambda (self command target)
     (call-session self (!Inspect command: command target: target))))
  (debug
   (lambda (self command argument)
     (call-session self (!Debug command: command argument: argument))))
  (stdin
   (lambda (self) self.input))
  (stdout
   (lambda (self) self.output))
  (stderr
   (lambda (self) self.error)))

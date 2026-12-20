;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Exec facade and authenticated per-execution control
(import :std/actor
        (only-in :std/ensemble/client/interface service-request)
        :std/error
        :std/interface
        :std/io
        :std/time/time
        :std/ensemble/host/interface
        ./interface
        ./proto)
(export new-exec-client)

(defclass exec-client
  ((peer    : Peer)
   (host    : Host)
   (timeout : :real))
  final: #t)
(defclass execution-client
  ((service : exec-client)
   (ticket  : ExecutionTicket)
   (mutex   :- :mutex := (make-mutex 'execution-client))
   (active  : :t := #f))
  final: #t)
(defclass group-client
  ((service : exec-client)
   (id      : :string))
  final: #t)
(defclass execution-io
  ((owner  : execution-client)
   (id     : :string)
   (start  : ExecutionPosition)
   (input  : Stream)
   (output : Stream)
   (errors :? Stream))
  final: #t)

(def (new-exec-client (peer : Peer) host: (host : Host := (current-host))
                      timeout: (timeout : :real := default-reply-timeout))
  => Exec
  (Exec (exec-client peer: peer host: host timeout: timeout)))

(defcall-actor (call-exec (self : exec-client) request (protocol : :string := proto:/sys/exec))
  (service-request self.peer request protocol timeout: self.timeout)
  error: "Exec request failed")

(defcall-actor (call-execution (self : execution-client) request
                               (requested 'default))
  (using (ticket self.ticket : ExecutionTicket)
    (let* ((timeout (if (eq? requested 'default) self.service.timeout requested))
           (reply (actor-next-interaction-protocol!))
           (expire ticket.token.expire)
           (deadline (if timeout (min expire (+ (##current-time-point) timeout)) expire)))
      (unless (time-seconds-before? expire)
        (raise-io-closed call-execution "execution grant expired"))
      (send-message!
       (Envelope source: (actor-local-peer) dest: ticket.peer message: request
                 protocol: ticket.token.protocol auth: (Auth auth: ticket.token)
                 continue: (Continue protocol: reply) expire: (exact (ceiling deadline))))
      (<- protocol: reply timeout: (seconds->time deadline) (_ @message))))
  error: "execution request failed")

(def (close-streams! (streams : :list))
  (for-each (lambda ((stream : Stream)) (stream.close)) streams))

;; Local serialization prevents a late close from clearing a newer attachment.
(def (release-io! (self : execution-io) (preserve? : :boolean))
  (using (owner self.owner : execution-client)
    (do-with-lock owner.mutex
      (when (eq? self owner.active)
        (unwind-protect!
          (call-execution owner (!Detach attachment: self.id preserve: preserve?))
          (set! owner.active #f)
          (close-streams! (if self.errors [self.input self.output self.errors]
                            [self.input self.output]))))))
  (void))

(def (attach-execution (self : execution-client) resume: (resume :? ExecutionPosition))
  => ExecutionIO
  (do-with-lock self.mutex
    (when self.active (raise-context-error Execution.attach "execution already attached"))
    (using ((ticket (call-execution self (!Attach resume: resume)) : AttachmentTicket)
            (control (self.service.host.network-control) : NetworkControl))
      (def streams [])
      (def (open name)
        (let (stream (control.open-stream! self.ticket.peer.host
                       (string-append ticket.token.protocol "/" name) ticket.token
                       expire: ticket.token.expire))
          (set! streams (cons stream streams))
          stream))
      (try
       (let* ((output (open "stdout")) (input (open "stdin"))
              (errors (and (not ticket.terminal) (open "stderr")))
              (io (execution-io owner: self id: ticket.token.protocol
                                start: ticket.start input: input output: output errors: errors)))
         (set! self.active io)
         (ExecutionIO io))
       (catch (e)
         (unwind-protect!
           (call-execution self (!Detach attachment: ticket.token.protocol preserve: #t))
           (close-streams! streams))
         (raise e))))))

(implement Closer execution-io
  (close
   (lambda (self)
     (release-io! self #f))))
(implement ExecutionIO execution-io
  (start
   (lambda (self)
     self.start))
  (stdin
   (lambda (self)
     (self.input.writer)))
  (stdout
   (lambda (self)
     (self.output.reader)))
  (stderr
   (lambda (self)
     (and self.errors (self.errors.reader))))
  (resize
   (lambda (self rows columns)
     (: (call-execution self.owner (!Resize attachment: self.id rows: rows columns: columns))
        :void))))

(implement Execution execution-client
  (status
   (lambda (self)
     (: (call-execution self (!Status)) ExecutionInfo)))
  (wait
   (lambda (self timeout: timeout)
     (: (call-execution self (!Wait) timeout) ExecutionExit)))
  (signal
   (lambda (self number group: group?)
     (: (call-execution self (!Signal number: number group: group?)) :void)))
  (stop
   (lambda (self)
     (: (call-execution self (!Stop)) :void)))
  (attach __attach-execution)
  (detach
   (lambda (self)
     (alet (active self.active) (release-io! active #t))
     (void))))

(def (execution-handle (client : exec-client) (ticket : ExecutionTicket))
  => Execution
  (Execution (execution-client service: client ticket: ticket)))

(def (execution-group-status (self : group-client))
  => ExecutionGroupStatus
  (: (call-exec self.service (!GroupStatus id: self.id)) ExecutionGroupStatus))

(implement ExecutionGroup group-client
  (status __execution-group-status)
  (members
   (lambda (self)
     (using (status (execution-group-status self) : ExecutionGroupStatus)
       status.members)))
  (execution
   (lambda (self index)
     (execution-handle self.service (call-exec self.service (!GroupMember id: self.id index: index)))))
  (stop
   (lambda (self)
     (: (call-exec self.service (!GroupStop id: self.id)) :void)))
  (restart
   (lambda (self)
     (: (call-exec self.service (!GroupRestart id: self.id)) :void)))
  (remove
   (lambda (self)
     (: (call-exec self.service (!GroupRemove id: self.id)) :void))))

(implement Exec exec-client
  (status
   (lambda (self)
     (: (call-exec self (!Status) proto:/actor/control) ExecStatus)))
  (execute
   (lambda (self params)
     (execution-handle self (call-exec self (!Execute params: params)))))
  (executions
   (lambda (self)
     (: (call-exec self (!Executions)) :list)))
  (execution
   (lambda (self id)
     (execution-handle self (call-exec self (!Execution id: id)))))
  (execute-group
   (lambda (self spec)
     (ExecutionGroup (group-client service: self id: (call-exec self (!ExecuteGroup spec: spec))))))
  (groups
   (lambda (self)
     (: (call-exec self (!Groups)) :list)))
  (group
   (lambda (self name)
     (ExecutionGroup (group-client service: self id: (call-exec self (!Group name: name)))))))

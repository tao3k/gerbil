;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Control admission, acknowledgement ordering and runner ownership
(import :std/test
        :std/error
        :std/actor
        :std/format
        :std/io/tempfile
        :std/serde/marshal
        :std/serde/unmarshal
        :std/sync/completion
        :std/sync/threads
        :std/ensemble/host/supervisor/interface
        ./control
        ./control/proto)
(export control-test)

(def (call-with-control (pending : Completion)
                        (prepare : :procedure)
                        (proc    : :procedure))
  => :void
  (call-with-temporary-directory "control-test"
    (lambda (directory)
      (using (params (new-control-params pending prepare-restart: prepare directory: directory)
                     : ActorParams)
        (let* ((ready (make-completion))
               (worker (spawn/name 'control-test-service (lambda () (params.run ready))))
               (peer (LocalActor worker)))
          (unwind-protect
            (begin
              (completion-wait! ready)
              (proc (new-control-client peer) peer))
            (unless (thread-dead? worker)
              (shutdown-actor peer))
            (thread-join!/error worker))))))
  (void))

(def control-test
  (test-suite "Server process control"
    (test-case "replacement parameters and pending status round trip"
      (using (status (ControlStatus pending:
                       (ControlAction action: 'restart
                                      restart: (RestartParams executable: "/srv/server"
                                                               gerbil-home: "/opt/gerbil")))
                     : ControlStatus)
        (for-each
         (lambda ((copy : ControlStatus))
           (check copy.pending.action => 'restart)
           (check copy.pending.restart.executable => "/srv/server")
           (check copy.pending.restart.gerbil-home => "/opt/gerbil"))
         [(read-object-from-string (format "%s" status))
          (unmarshal (marshal status))])))

    (test-case "shutdown acknowledges before notifying the owner"
      (let (pending (make-completion))
        (call-with-control pending (lambda (_) (error "unexpected restart validation"))
          (lambda ((control : Control) peer)
            (using (status (control.status) : ControlStatus)
              (check status.pending => #f))
            (send-message!
             (Envelope source: (LocalActor (current-thread)) dest: peer
                       message: (!ShutdownProcess) protocol: proto:/sys/control
                       continue: (Continue protocol: "/test/control/reply")))
            (using (action (completion-wait! pending) : ControlAction)
              ;; The reply must already be in the mailbox when the owner wakes.
              (using (reply (thread-receive 0 #f) : Envelope)
                (check reply.protocol => "/test/control/reply")
                (check reply.message => (!OK (void))))
              (check action.action => 'shutdown)
              (check action.restart => #f))
            (check-exception (control.shutdown!) ActorError?)
            (check-exception (control.restart!) ActorError?)
            (using (status (control.status) : ControlStatus)
              (check status.pending.action => 'shutdown))))))

    (test-case "restart without parameters uses the saved launch"
      (let ((pending (make-completion)) (calls 0))
        (call-with-control pending
          (lambda (params)
            (check params => #f)
            (set! calls (fx1+ calls))
            #f)
          (lambda ((control : Control) peer)
            (check (control.restart!) => (void))
            (using (action (completion-wait! pending) : ControlAction)
              (check action.action => 'restart)
              (check action.restart => #f))
            (check calls => 1)))))

    (test-case "invalid replacement leaves admission open; accepted replacement is normalized"
      (let (pending (make-completion))
        (call-with-control pending
          (lambda ((params :? RestartParams))
            (unless (and params (equal? params.executable "server"))
              (raise-bad-argument restart "replacement unavailable"))
            (RestartParams executable: "/srv/server" gerbil-home: "/opt/gerbil"))
          (lambda ((control : Control) peer)
            (check-exception (control.restart! (RestartParams executable: "missing")) ActorError?)
            (check (completion-ready? pending) => #f)
            (using (status (control.status) : ControlStatus)
              (check status.pending => #f))
            (control.restart! (RestartParams executable: "server"))
            (using (action (completion-wait! pending) : ControlAction)
              (check action.restart.executable => "/srv/server")
              (check action.restart.gerbil-home => "/opt/gerbil"))))))

    (test-case "accepted action survives a control actor restart"
      (let ((pending (make-completion)) (calls 0))
        (def (prepare params)
          (set! calls (fx1+ calls))
          params)
        (call-with-control pending prepare
          (lambda ((control : Control) peer)
            (control.restart!)
            (completion-wait! pending)))
        (call-with-control pending prepare
          (lambda ((control : Control) peer)
            (using (status (control.status) : ControlStatus)
              (check status.pending.action => 'restart))
            (check-exception (control.restart!) ActorError?)
            (check calls => 1)))))

    (test-case "terminal failure racing validation wins without crashing the service"
      (let (pending (make-completion))
        (call-with-control pending
          (lambda (_)
            (completion-try-error! pending 'terminal)
            #f)
          (lambda ((control : Control) peer)
            (check (control.restart!) => (void))
            (check-exception (completion-wait! pending) (cut eq? <> 'terminal))
            (check-exception (control.status) ActorError?)
            (check-exception (control.shutdown!) ActorError?)
            (check (ping-actor peer) => 'OK)))))

    (test-case "actor shutdown does not request process shutdown"
      (let (pending (make-completion))
        (call-with-control pending identity
          (lambda ((control : Control) peer)
            (check (ping-actor peer) => 'OK)))
        (check (completion-ready? pending) => #f)))))

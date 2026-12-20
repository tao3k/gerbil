;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Capability-scoped session actor and one-shot console admission
(import :std/actor
        :std/interface
        :std/error
        :std/io
        :std/log
        :std/time/time
        :std/sync/completion
        :std/ensemble/svc/util
        :std/ensemble/host/interface
        (only-in :std/ensemble/ucan/interface DELEGATE)
        ./interface
        ./proto
        ./console
        ./eval
        ./inspect)
(export repl-session-thread)

(deflogger log name: "/ensemble/svc/sys/repl")
(defstruct !Attach
  ((stream : Stream)
   (stderr : :boolean)))
(defstruct !Disconnected ())

(defclass session-handler
  ((owner  : Peer)
   (ready  : Completion)
   (stderr : :boolean))
  final: #t)

(implement StreamHandler session-handler
  (handle-stream!
   (lambda (self stream)
     (-> self.owner (!Attach stream self.stderr) proto:repl/local)
     (completion-wait! self.ready)))
  (on-expire
   (lambda (self) (-> self.owner (!Disconnected) proto:repl/local)))
  (on-remove
   (lambda (self) (-> self.owner (!Disconnected) proto:repl/local))))

(defrule (session-reply request body ...)
  (with-service-reply request
    (e (log.debug "REPL session request failed" exception: (exception->string e)))
    body ...))

(def (repl-session-thread (config : ReplConfig)
                          (initial : Envelope))
  => :void
  (using ((host (current-host) : Host)
          (control (host.network-control) : NetworkControl)
          (context (host.capability-context) : CapabilityContext)
          (io (new-console #t config.io-capacity) : console))
    (let* ((owner (actor-local-peer))
           (protocol (actor-next-interaction-protocol!))
           (stderr-protocol (string-append protocol "/stderr"))
           (expire (+ (current-time-seconds) config.ttl))
           (peer (register-actor!))
           (client (request-source-host initial (control.host)))
           (token (context.grant! DELEGATE client (control.host) protocol expire))
           (ticket (ReplTicket peer: peer token: token)))
      (def worker #f)
      (def pending #f)
      (def closing #f)
      (try
       (control.add-stream-handler! protocol
         (StreamHandler (session-handler owner: owner ready: io.stdio-ready stderr: #f))
         expire: expire one-shot: #t)
       (control.add-stream-handler! stderr-protocol
         (StreamHandler (session-handler owner: owner ready: io.stderr-ready stderr: #t))
         expire: expire one-shot: #t)
       (send-reply! (!OK ticket) initial)
       (log.info "REPL session opened" peer: client)
       (let/cc done
         (while #t
           (<- timeout: (seconds->time expire)
               protocol: protocol
               ((? !Eval?)
                (if worker
                  (--> (!Error "evaluation already running or awaiting debugger abort"))
                  (begin
                    (set! pending @envelope)
                    (set! worker (evaluation))
                    (using (active worker : evaluation)
                      (set! active.thread
                        (spawn/name 'repl-eval repl-eval-thread active owner io @message))))))
               ((!Inspect command: command target: target)
                (session-reply @envelope (inspect-repl-threads command target)))
               ((? !Debug?)
                (if (and worker (using (active worker : evaluation)
                                  (do-with-lock active.lock active.paused)))
                  (using (active worker : evaluation)
                    (-> (LocalActor active.thread) (!DebugRequest @envelope) proto:repl/local))
                  (--> (!Error "no exception debugger is active"))))
               ((!Shutdown)
                (set! closing @envelope)
                (done (void)))
               protocol: proto:repl/local
               ((!Attach stream stderr?)
                (console-start! io stream stderr? (cut -> owner (!Disconnected) proto:repl/local)))
               ((!Disconnected) (done (void)))
               ((!Evaluated result final reply)
                (when final
                  (using (active worker : evaluation)
                    (join-worker! active.thread log.debug "error joining REPL evaluation"))
                  (set! worker #f))
                (when pending
                  (let (request pending)
                    (set! pending #f)
                    (send-reply! (!OK result) request)))
                (when reply (send-reply! (!OK (void)) reply)))
               protocol: proto:/actor/control
               ,(@status
                (session-reply @envelope
                  (if worker
                    (using (active worker : evaluation)
                      (ReplStatus state: (if (do-with-lock active.lock active.paused) 'debugging 'running)
                                   thread: (object->serial-number active.thread)))
                    (ReplStatus state: 'idle))))
               ,(@ping)
               ,(@shutdown (done (void)))
               ,@(@unexpected log.warn))))
       (catch (e)
         (unless (Timeout? e)
           (log.debug "REPL session failed" exception: (exception->string e))))
       (finally
        (control.remove-stream-handler! protocol)
        (control.remove-stream-handler! stderr-protocol)
        (console-close! io)
        (when worker (stop-evaluation! worker))
        (when pending
          (try (send-reply! (!Error "REPL session closed") pending)
               (catch (e) (log.debug "REPL close reply failed" exception: (exception->string e)))))
        (when closing
          (try (send-reply! (!OK (void)) closing)
               (catch (e) (log.debug "REPL close reply failed" exception: (exception->string e)))))
        (log.info "REPL session closed" peer: client))))))

;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Fresh evaluation workers and pre-unwind exception inspection
(import :std/actor
        :std/error
        :std/log
        :std/sync/completion
        :std/ensemble/svc/util
        ./interface
        ./proto
        ./code
        ./console
        ./inspect)
(export (struct-out evaluation)
        (struct-out !Evaluated)
        (struct-out !DebugRequest)
        proto:repl/local
        repl-eval-thread
        stop-evaluation!)

(deflogger log name: "/ensemble/svc/sys/repl")
(def proto:repl/local "/sys/repl/local")

(defclass evaluation
  ((lock     : :mutex := (make-mutex 'repl-evaluation))
   (paused   : :boolean := #f)
   (stopping : :boolean := #f)
   (thread   :? :thread := #f))
  final: #t)

(defstruct !Evaluated
  ((result : EvalResult)
   (final  : :boolean)
   (reply  :? Envelope)))
(defstruct !DebugRequest
  ((request : Envelope)))

;; The worker owns the continuation. Only stop/paused coordination is shared;
;; commands are ordinary actor messages forwarded by the session controller.
(def (repl-eval-thread (self : evaluation)
                       (owner : Peer)
                       (io : console)
                       (request : !Eval))
  => :void
  (def reply #f)
  (def result (EvalResult mode: request.mode error: "evaluation aborted"))
  (def (debugger exception continuation abort)
    (let (inspect?
          (do-with-lock self.lock
            (and request.debug (not self.stopping)
                 (begin (set! self.paused #t) #t))))
      (set! result (EvalResult mode: request.mode error: (exception->string exception)
                               debug: inspect?))
      (log.debug "REPL evaluation failed" exception: (exception->string exception))
      (when inspect?
        (-> owner (!Evaluated result #f #f) proto:repl/local)
        (let (frame 0)
          (while #t
            (<- protocol: proto:repl/local
                ((!DebugRequest envelope)
                 (using ((envelope :- Envelope) (command envelope.message : !Debug))
                   (if (eq? command.command 'abort)
                     (begin (set! reply envelope) (abort (void)))
                     (with-service-reply envelope
                       (e (log.debug "REPL debugger request failed" exception: (exception->string e)))
                       (when (eq? command.command 'frame)
                         (let (next (: command.argument :fixnum))
                           (repl-frame continuation next)
                           (set! frame next)))
                       (inspect-repl-frame continuation
                                           (if (and command.argument
                                                    (memq command.command '(b be bed e ed)))
                                             (: command.argument :fixnum)
                                             frame)
                                           (if (eq? command.command 'frame) 'y command.command)
                                           exception)))))
                protocol: proto:/actor/control
                ,(@ping)
                ,(@shutdown (abort (void)))
                ,@(@unexpected log.warn)))))
      (abort (void))))
  ;; Escape-based aborts need dynamic-wind cleanup, not unwind-protect!.
  (unwind-protect
    (try
     (completion-wait! io.ready)
     (let/cc abort
       (with-exception-handler
        (lambda (exception)
          (##continuation-capture (cut debugger exception <> abort)))
        (lambda ()
          (parameterize ((__scheme-source #t)
                         (current-repl-arguments request.arguments)
                         (current-input-port (console-port io 0))
                         (current-output-port (console-port io 1))
                         (current-error-port (console-port io 2)))
            (let (items (call-with-values
                         (lambda () (##eval (decode-repl-code request.code)))
                         list))
              (force-output (current-output-port))
              (force-output (current-error-port))
              (let ((convert repl-result) (mode request.mode))
                (set! result (convert items mode
                                      pretty: request.pretty width: request.width
                                      serials: request.serials class-names: request.class-names))))))))
     (catch (e)
       (log.debug "REPL evaluation worker failed" exception: (exception->string e))
       (set! result (EvalResult mode: request.mode error: (exception->string e)))))
    (-> owner (!Evaluated result #t reply) proto:repl/local)))

;; Mark stopping before deciding whether a debugger needs a shutdown message.
;; This closes the race between a running evaluation failing and owner shutdown.
(def (stop-evaluation! (self : evaluation))
  => :void
  (let (paused (do-with-lock self.lock
                  (set! self.stopping #t)
                  self.paused))
    (when (and paused self.thread (not (thread-dead? self.thread)))
      (try (shutdown-actor (LocalActor self.thread))
           (catch (e)
             (log.debug "error stopping REPL debugger" exception: (exception->string e)))))
    (when self.thread
      (join-worker! self.thread log.debug "error joining REPL evaluation"))))

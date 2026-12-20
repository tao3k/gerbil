;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Supervised REPL service; session actors own evaluation and console workers
(import :std/actor
        :std/error
        :std/log
        :std/sync/completion
        :std/ensemble/svc/util
        :std/ensemble/server/config
        :std/ensemble/host/supervisor/interface
        (only-in :std/ensemble/svc/sys/loader/interface actor:/sys/loader)
        ./interface
        ./proto
        ./session)
(export new-repl-params)

(deflogger log name: "/ensemble/svc/sys/repl")

(def (repl-thread (ready : Completion)
                  (config : ReplConfig)
                  (directory : :string))
  => :void
  (def sessions [])
  (with-service-error ready log.error "REPL service failed"
    (create-directory* directory)
    (parameterize ((current-directory directory))
      (unwind-protect
        (let/cc done
          (log.info "REPL service started" max-sessions: config.max-sessions)
          (completion-post! ready (void))
          (while #t
            (<- protocol: proto:/sys/repl
                ((!Open version: version check-version?: check-version?)
                 (prune-workers! sessions log.debug "error joining REPL session")
                 (cond
                  ((and check-version? (not (string=? version (gerbil-version-string))))
                   (--> (!Error (string-append "Gerbil version mismatch (client " version
                                              ", server " (gerbil-version-string) ")"))))
                  ((fx>= (length sessions) config.max-sessions)
                   (--> (!Error "REPL session capacity exhausted")))
                  (else
                   (set! sessions
                     (cons (spawn/name 'repl-session repl-session-thread config @envelope)
                           sessions)))))
                protocol: proto:/actor/control
                ,(@status
                 (prune-workers! sessions log.debug "error joining REPL session")
                 (--> (!OK (ReplStatus state: 'idle sessions: (length sessions)))))
                ,(@ping)
                ,(@shutdown (done (void)))
                ,@(@unexpected log.warn))))
        (for-each
         (lambda (thread)
           (unless (thread-dead? thread)
             (try (shutdown-actor (LocalActor thread))
                  (catch (e) (log.debug "error stopping REPL session" exception: (exception->string e))))))
         sessions)
        (join-workers! sessions log.debug "error joining REPL session")
        (log.info "REPL service stopped")))))

(def (new-repl-params (config :? ReplConfig := #f)
                      directory: (directory : :string := (service-directory actor:/sys/repl)))
  => ActorParams
  (let ((config (or config (ReplConfig)))
        (directory (path-expand directory)))
    (ActorParams name: actor:/sys/repl dependencies: [actor:/sys/loader]
                  run: (lambda (ready)
                         (repl-thread ready config directory)))))

;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Loader control actor, persistent uploads, and owned data transfers
(import :std/actor
        :std/error
        :std/interface
        :std/sync/completion
        :std/ensemble/svc/util
        :std/time/time
        :std/ensemble/host/interface
        :std/ensemble/host/supervisor/interface
        (only-in :std/ensemble/host/util with-first-error)
        :std/ensemble/server/config
        :std/ensemble/svc/proto/data
        (except-in ../../proto/transfer log log.error log.warn log.info log.debug log.verbose)
        ./interface
        ./proto
        ./files
        ./runtime)
(export new-loader-params)

(defclass loader-service
  ((host      : Host)
   (peer      : LocalActor)
   (config    : LoaderConfig)
   (directory : :string)
   (transfers : :list := []))
  final: #t)

(def (loader-prune! (self : loader-service))
  => :void
  (set! self.transfers
    (filter (lambda ((entry :- service-transfer))
              (not (do-with-lock entry.mutex (eq? entry.state 'done)))) self.transfers)))

(def (loader-check-reservation! (self : loader-service)
                                (name : :string))
  => :void
  (loader-prune! self)
  (when (find (lambda ((entry :- service-transfer)) (string=? name entry.name)) self.transfers)
    (raise-contract-violation Loader "upload is still in progress" name)))

(def (loader-upload-file (self     : loader-service)
                         (request  : Envelope)
                         (name     : :string)
                         (module   : :string)
                         (loader   : :string)
                         (version  : :string)
                         (arch     : :string)
                         (size     : :integer)
                         (encoding : :symbol))
  => DataTransfer
  (loader-check-reservation! self name)
  (when (and (fxpositive? self.config.max-transfers)
             (>= (length self.transfers) self.config.max-transfers))
    (raise-io-error Loader.upload "transfer capacity exhausted"))
  (when (and (positive? self.config.max-upload) (> size self.config.max-upload))
    (raise-io-error Loader.upload "upload size limit exceeded"))
  (using ((control (self.host.network-control) : NetworkControl)
          (metadata (ModuleUpload name: name module: module loader: loader version: version
                                  arch: arch size: size)
                    : ModuleUpload)
          (entry (service-transfer owner: self.peer name: name operation: 'upload
                   handler: (new-upload-handler (new-loader-upload self.directory metadata)
                                                size encoding: encoding))
                 : service-transfer))
    (set! self.transfers (cons entry self.transfers))
    (let ((client (request-source-host request (control.host)))
          (expire (+ (current-time-seconds) self.config.ttl)))
      (using (ticket (publish-data! self.host client (StreamHandler entry) expire encoding: encoding)
                      : DataTransfer)
        (set! entry.protocol ticket.protocol)
        (log.info "module upload offered" upload: name module: module loader: loader size: size)
        ticket))))

(def (loader-status (self : loader-service))
  => LoaderStatus
  (let ((pending 0) (active 0))
    (for-each
     (lambda ((entry :- service-transfer))
       (case (do-with-lock entry.mutex entry.state)
         ((pending) (set! pending (fx1+ pending)))
         ((active closing) (set! active (fx1+ active)))))
     self.transfers)
    (LoaderStatus version: (gerbil-version-string)
                  arch: (system-type-string)
                  uploads: (length (loader-list-uploads self.directory))
                  pending: pending active: active)))

(defrule (loader-request operation body ...)
  (with-service-reply @envelope
    (e (log.debug "loader request failed" operation: operation exception: (exception->string e)))
    (log.verbose "loader request" operation: operation)
    body ...))

;; Loading is serialized with deletion and other loads. Shutdown waits for an
;; admitted initializer to return; it never interrupts arbitrary module code.
(def (loader-loop (self : loader-service))
  => :void
  (let/cc done
    (while #t
      (<- protocol: proto:/sys/loader
          ((!Upload name: name module: module loader: loader version: version arch: arch size: size encoding: encoding)
           (loader-request 'upload
             (loader-upload-file self @envelope name module loader version arch size encoding)))
          ((!ListUploads)
           (loader-request 'list-uploads (loader-list-uploads self.directory)))
          ((!DeleteUpload name: name)
           (loader-request 'delete-upload
             (loader-check-reservation! self name)
             (let (deleted? (loader-delete-upload self.directory name))
               (when deleted? (log.info "module upload deleted" upload: name))
               deleted?)))
          ((!LoadModule name: name check-version?: check-version?)
           (loader-request 'load-module
             (loader-check-reservation! self name)
             (loader-load-upload! self.directory name check-version: check-version?)))
          ((!ListLoadedModules)
           (loader-request 'list-loaded-modules (loader-list-loaded-modules)))
          ((!EnsureUploads names: names)
           (loader-request 'ensure-uploads
             (for-each
              (lambda (name)
                (loader-check-reservation! self name)
                (loader-load-upload! self.directory name reuse: #t))
              names)))
          ((!ReloadModule name: name check-version?: check-version?)
           (loader-request 'reload-module
             (loader-check-reservation! self name)
             (loader-load-upload! self.directory name reload: #t check-version: check-version?)))
          protocol: proto:transfer/events
          ((!TransferDone transfer: entry)
           (using (entry :- service-transfer)
             (when entry.thread
               (join-worker! entry.thread log.debug "error joining module upload" upload: entry.name))
             (log.debug "module transfer retired" upload: entry.name))
           (set! self.transfers (remq1 entry self.transfers)))
          protocol: proto:/actor/control
          ,(@status (loader-request 'status (loader-status self)))
          ,(@ping)
          ,(@shutdown (done (void)))
          ,@(@unexpected log.warn)))))

(def (loader-close (self : loader-service))
  => :void
  (log.info "loader service stopping")
  (using (control (self.host.network-control) : NetworkControl)
    (with-first-error (attempt failed? failure)
      (for-each (lambda ((entry :- service-transfer))
                  (attempt (lambda () (service-transfer-stop! entry control)))) self.transfers)
      (when failed? (raise failure))))
  (log.info "loader service stopped"))

(def (loader-thread (ready     : Completion)
                    (config    : LoaderConfig)
                    (directory : :string))
  => :void
  (with-service-error ready log.error "loader service failed"
    (create-directory* directory)
    (parameterize ((current-directory directory))
      (using (self (loader-service host: (current-host) peer: (actor-local-peer) config: config
                                  directory: (loader-open-directory directory))
                   : loader-service)
        (unwind-protect!
          (begin
            (log.info "loader service started" uploads: (length (loader-list-uploads self.directory)))
            (completion-post! ready (void))
            (loader-loop self))
          (loader-close self))))))

(def (new-loader-params (config :? LoaderConfig := #f)
                        directory: (directory : :string := (service-directory actor:/sys/loader)))
  => ActorParams
  (let (directory (path-expand directory))
    (ActorParams name: actor:/sys/loader
                 run: (lambda (ready) (loader-thread ready (or config (LoaderConfig)) directory)))))

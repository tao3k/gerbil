;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Outbound-only ensemble clients
(import :std/actor
        :std/crypto/random
        :std/error
        :std/interface
        :std/io/interface
        (only-in :std/log deflogger log-errors)
        :std/os/device
        :std/os/file
        :std/os/flock
        :std/sync/threads
        (only-in :std/ensemble/host/api
                 Host Host-close Host-network-control NetworkControl NetworkControl-ensure-connection!
                 HostConfig normalize-host-config new-host call-with-host)
        :std/ensemble/keystore
        (only-in :std/ensemble/keystore/crypto wipe-keystore-bytes!)
        (only-in :std/ensemble/ucan/context open-capability-context)
        :std/ensemble/ucan/interface
        ./auth
        ./client/config
        ./client/interface)
(export (import: ./client/interface)
        (import: ./client/config)
        (import: ./auth)
        new-client
        new-ephemeral-client
        open-client
        with-client
        call-with-client)

(deflogger log name: "/ensemble/client")

(defclass local-client
  ((directory : :string)
   (config    : ClientConfig)
   (keys      :? Keystore := #f)
   (context   :? CapabilityContext := #f)
   (host      :? Host := #f)
   (lock      :? FileDevice := #f)
   (closed?   : :boolean := #f)
   (close-mx  : :mutex := (make-mutex 'client-close))
   (this      :? Client := #f))
  final: #t)

(def (client-name (self : local-client))
  => :string
  self.config.name)

(def (client-identity (self : local-client))
  => :string
  self.config.identity)

(def (client-home (self : local-client))
  => :string
  self.directory)

(def (client-host (self : local-client))
  => Host
  (when self.closed?
    (raise-io-closed Client.host "client closed"))
  (:- self.host Host))

(def (client-call-with-authorization (self : local-client) (operation : :procedure))
  (when self.closed?
    (raise-io-closed client-call-with-authorization "client closed"))
  (with-agent-authorization (self.context self.config.identity)
    (operation)))

(def (client-connect! (self : local-client)
                      (peer : :string))
  => Closer
  (using ((host (client-host self) : Host)
          (network (host.network-control) : NetworkControl))
    (network.ensure-connection! peer)))

;; Preserve storage if Host shutdown fails; callers can retry close safely.
(def (client-close (self : local-client))
  => :void
  (do-with-lock self.close-mx
    (unless self.closed?
      (when self.host (self.host.close))
      (when self.keys (self.keys.close))
      (when self.lock (device-close self.lock))
      (set! self.closed? #t))))

(implement Closer local-client
  (close __client-close))

(implement Client local-client
  (name __client-name)
  (identity __client-identity)
  (directory __client-home)
  (host __client-host)
  (call-with-authorization __client-call-with-authorization)
  (connect! __client-connect!))

;; A fresh actor avoids inheriting a cached ActorHost from the calling thread.
;; The callback borrows Client/Host; this helper joins it but does not close Client.
(def (with-client (client : Client)
                  (thunk  : :procedure)
                  agent: (agent :? AuthAgent := (current-ensemble-auth-agent)))
  => :t
  (parameterize ((current-ensemble-client client)
                 (current-ensemble-auth-agent agent))
    (call-with-host (client.host)
      (lambda ()
        (thread-join!/error
         (spawn/name 'ensemble-client
           (lambda ()
             (register-actor!)
             (thunk))))))))

;; Resolve a named standalone client and open its existing storage.
(def (open-client (name       :~ client-name? :- :string)
                  (passphrase : :u8vector)
                  root: (root :? :string := #f))
  => Client
  (new-client (client-directory name root: root) passphrase))

;; Own the profile for the callback, including the registered actor's lifetime.
(def (call-with-client (name       :~ client-name? :- :string)
                       (passphrase : :u8vector)
                       (proc       : :procedure)
                       root: (root :? :string := #f)
                       agent: (agent :? AuthAgent := (current-ensemble-auth-agent)))
  => :t
  (using (client (open-client name passphrase root: root) : Client)
    (unwind-protect
      (with-client client (cut proc client) agent: agent)
      (client.close))))

;; Open provisioned storage, never generate identities or create missing databases.
;; The lifetime lock excludes another live Client using the same identity/profile.
(def (new-client (directory  : :string)
                 (passphrase : :u8vector)
                 profile: (profile :? ClientConfig := #f))
  => Client
  (let (directory (path-expand directory))
    (using (self (local-client directory: directory config: (read-client-config directory))
                 : local-client)
      (set! self.this (Client self))
      (try
       (set! self.lock (open-output-file/lock (path-expand "client.lock" directory) 0 mode: #o600))
       (set! self.keys (open-persistent-keystore (client-keystore-path directory) passphrase))
       (unless (member self.config.identity (self.keys.list-keys))
         (raise-contract-violation new-client "configured Client identity is absent from its keystore"
                                   self.config.identity))
       (unless (file-exists? (client-capability-db-path directory))
         (raise-contract-violation new-client "capability database does not exist"))
       (unless (or (equal? self.config.host-config.address-book-path ":memory:")
                   (file-exists? self.config.host-config.address-book-path))
         (raise-contract-violation new-client "address-book database does not exist"))
       (start-client! self (client-capability-db-path directory)
                      (if profile [profile.identity] [])
                      (and profile profile.host-config.address-book-path))
       (catch (e)
         (log-errors log.error (client-close self))
         (raise e))))))

;; Share the profile's contacts and upstreams. The session key and its grants
;; live only as long as this Client. The operator is a root for incoming proofs.
(def (new-ephemeral-client (directory : :string))
  => Client
  (let (directory (path-expand directory))
    (using (profile (read-client-config directory) : ClientConfig)
      (let (passphrase (random-bytes 32))
        (using (keys (unwind-protect (make-memory-keystore passphrase)
                       (wipe-keystore-bytes! passphrase))
                     : Keystore)
          (try
           (using (self (local-client directory: directory keys: keys
                          config: (ClientConfig name: profile.name identity: (keys.generate-key!)
                                    host-config: profile.host-config upstreams: profile.upstreams))
                        : local-client)
             (set! self.this (Client self))
             (start-client! self ":memory:" [profile.identity]))
           (catch (e) (keys.close) (raise e))))))))

(def (start-client! (self : local-client) (database : :string) (roots : :list)
                    (fallback :? :string := #f))
  => Client
  (using (context (open-capability-context database self.keys roots: roots) : CapabilityContext)
    (try
     (set! self.context context)
     (set! self.host
       (new-host self.config.identity context
         contact-fallback: fallback
         config: (normalize-host-config self.config.host-config)
         upstreams: self.config.upstreams))
     (:- self.this Client)
     (catch (e) (context.close) (raise e)))))

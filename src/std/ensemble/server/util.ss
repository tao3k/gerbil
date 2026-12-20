;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Offline Server provisioning and administration
(import :std/error
        :std/crypto/pkey
        :std/ensemble/keystore
        :std/ensemble/ucan/context
        :std/ensemble/ucan/interface
        (only-in :std/ensemble/host/config HostConfig)
        (only-in :std/ensemble/host/components new-resolver-facade)
        :std/ensemble/host/addrbook/interface
        (only-in :std/ensemble/host/addrbook/db new-address-book)
        :std/ensemble/server/config)
(export create-server!
        call-with-server-keystore
        call-with-server-capabilities
        call-with-server-address-book
        (import: :std/ensemble/server/config))

;; Provision without starting a Host. Storage constructors own their schemas and
;; initialization. The final config records the semantic name and durable identity.
;; Failure may leave a partial home; neither creation nor opening overwrites it.
(def (create-server! (name       :~ server-name? :- :string)
                     (passphrase : :u8vector)
                     directory: (directory : :string := (server-directory name))
                     key:       (key :? PrivKey := #f))
  => ServerConfig
  (create-server-directory! directory)
  (using (keys (create-persistent-keystore (server-keystore-path directory) passphrase)
               : Keystore)
    (unwind-protect!
      (using (config (ServerConfig
                      name: name
                      identity: (if key (keys.put-private-key! key) (keys.generate-key!))
                      host-config: (HostConfig address-book-path: (server-address-book-path directory)))
                     : ServerConfig)
        (using (capabilities (open-capability-context (server-capability-db-path directory) keys)
                             : CapabilityContext)
          (capabilities.close))
        (using (book (new-address-book config.host-config.address-book-path) : AddressBook)
          (book.close))
        (write-server-config! directory config)
        config)
      (keys.close))))

;; The callback borrows an authenticated store; returned private keys are
;; independently owned according to Keystore. The recorded identity must exist.
(def (call-with-server-keystore (directory  : :string)
                                (passphrase : :u8vector)
                                (proc       : :procedure))
  => :t
  (using (config (read-server-config directory) : ServerConfig)
    (using (keys (open-persistent-keystore (server-keystore-path directory) passphrase)
                 : Keystore)
      (unwind-protect
        (begin
          (unless (member config.identity (keys.list-keys))
            (raise-contract-violation call-with-server-keystore
              "configured Server identity is absent from its keystore"
              directory config.identity))
          (proc keys))
        (keys.close)))))

;; Reuse the capability context for token, root and anchor operations. It owns
;; its database and borrows the keystore. Opening never creates a missing DB.
(def (call-with-server-capabilities (directory  : :string)
                                    (passphrase : :u8vector)
                                    (proc       : :procedure))
  => :t
  (unless (file-exists? (server-capability-db-path directory))
    (raise-contract-violation call-with-server-capabilities "capability database does not exist"
                              (server-capability-db-path directory)))
  (call-with-server-keystore directory passphrase
    (lambda ((keys : Keystore))
      (using (capabilities (open-capability-context (server-capability-db-path directory) keys)
                           : CapabilityContext)
        (unwind-protect
          (proc capabilities)
          (capabilities.close))))))

;; Offline address administration uses the existing plain-value Resolver facade.
;; There is no resolver actor or network discovery. The callback borrows it only
;; until return; closing the underlying book joins its cleanup worker.
(def (call-with-server-address-book (directory : :string)
                                    (proc      : :procedure))
  => :t
  (using (config (read-server-config directory) : ServerConfig)
    (unless (or (equal? config.host-config.address-book-path ":memory:")
                (file-exists? config.host-config.address-book-path))
      (raise-contract-violation call-with-server-address-book "address-book database does not exist"
                                config.host-config.address-book-path))
    (using (book (new-address-book config.host-config.address-book-path
                                  (if config.host-config.resolver-config
                                    config.host-config.resolver-config.address-book-limits
                                    (AddressBookLimits))
                                  cleanup-interval: config.host-config.address-book-cleanup-interval)
                 : AddressBook)
      (unwind-protect
        (proc (new-resolver-facade book #f))
        (book.close)))))

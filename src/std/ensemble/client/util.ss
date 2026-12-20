;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Offline provisioning of persistent client identities, credentials and routes
(import :std/error
        :std/crypto/pkey
        :std/ensemble/keystore
        :std/ensemble/ucan/context
        :std/ensemble/ucan/interface
        (only-in :std/ensemble/host/config HostConfig)
        (only-in :std/ensemble/host/components new-resolver-facade)
        :std/ensemble/host/addrbook/interface
        (only-in :std/ensemble/host/addrbook new-address-book)
        ./config)
(export create-client!
        call-with-client-keystore
        call-with-client-capabilities
        call-with-client-address-book
        client-contact-aliases
        (import: ./config))

;; Create identity once. Credentials can then be provisioned for this stable DID.
(def (create-client! (name       :~ client-name? :- :string)
                     (passphrase : :u8vector)
                     directory: (directory : :string := (client-directory name))
                     key: (key :? PrivKey := #f))
  => ClientConfig
  (create-client-directory! directory)
  (using (keys (create-persistent-keystore (client-keystore-path directory) passphrase)
               : Keystore)
    (unwind-protect!
      (using (config
              (ClientConfig name: name
                identity: (if key (keys.put-private-key! key) (keys.generate-key!))
                host-config: (HostConfig address-book-path: (client-address-book-path directory)))
              : ClientConfig)
        (using (context (open-capability-context (client-capability-db-path directory) keys)
                        : CapabilityContext)
          (context.close))
        (using (book (new-address-book config.host-config.address-book-path) : AddressBook)
          (book.close))
        (write-client-config! directory config)
        config)
      (keys.close))))

(def (call-with-client-keystore (directory  : :string)
                                (passphrase : :u8vector)
                                (proc       : :procedure))
  => :t
  (using ((config (read-client-config directory) : ClientConfig)
          (keys (open-persistent-keystore (client-keystore-path directory) passphrase) : Keystore))
    (unwind-protect
      (begin
        (unless (member config.identity (keys.list-keys))
          (raise-contract-violation call-with-client-keystore
            "configured Client identity is absent from its keystore" config.identity))
        (proc keys))
      (keys.close))))

;; Callbacks borrow existing component APIs; credentials stay in the profile DB.
(def (call-with-client-capabilities (directory  : :string)
                                    (passphrase : :u8vector)
                                    (proc       : :procedure))
  => :t
  (unless (file-exists? (client-capability-db-path directory))
    (raise-contract-violation call-with-client-capabilities "capability database does not exist"))
  (call-with-client-keystore directory passphrase
    (lambda ((keys : Keystore))
      (using (context (open-capability-context (client-capability-db-path directory) keys)
                      : CapabilityContext)
        (unwind-protect
          (proc context)
          (context.close))))))

(def (call-with-profile-book (directory : :string)
                             (proc      : :procedure))
  => :t
  (using (config (read-client-config directory) : ClientConfig)
    (unless (or (equal? config.host-config.address-book-path ":memory:")
                (file-exists? config.host-config.address-book-path))
      (raise-contract-violation call-with-client-address-book "address-book database does not exist"))
    (using (book
            (new-address-book config.host-config.address-book-path
              (if config.host-config.resolver-config
                config.host-config.resolver-config.address-book-limits
                (AddressBookLimits))
              cleanup-interval: config.host-config.address-book-cleanup-interval)
            : AddressBook)
      (unwind-protect
        (proc book)
        (book.close)))))

(def (call-with-client-address-book (directory : :string)
                                    (proc      : :procedure))
  => :t
  (call-with-profile-book directory
    (lambda ((book : AddressBook))
      (proc (new-resolver-facade book #f)))))

;; In an approval prompt only names saved by the operator identify a contact.
(def (client-contact-aliases (directory : :string)
                             (did       : :string))
  => :list
  (call-with-profile-book directory
    (lambda ((book : AddressBook))
      (or (ormap (lambda ((record :- HostRegistration))
                   (and (not record.issued-at) record.aliases))
                 (book.host-addresses did))
          []))))

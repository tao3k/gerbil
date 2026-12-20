;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Named persistent client profiles
(import :std/os/flock
        :std/serde/interface
        :std/serde/deserialize
        :std/actor/message
        :std/actor/serde
        (only-in :std/ensemble/host/config HostConfig)
        (only-in :std/ensemble/ucan/did canonical-did?)
        (rename-in ../config (ensemble-name? client-name?)))
(export (struct-out ClientConfig)
        client-name?
        client-directory
        client-config-path
        client-keystore-path
        client-capability-db-path
        client-address-book-path
        create-client-directory!
        read-client-config
        write-client-config!)

(defclass ClientConfig
  ((name        :~ client-name? :- :string)
   (identity    :~ canonical-did? :- :string)
   (host-config : HostConfig := (HostConfig address-book-path: "addr/db"))
   (upstreams   :~ (list-of? Handle?) :- :list := []))
  final: #t)

(defobject-untaint ClientConfig)

(def (client-directory (name :~ client-name? :- :string)
                       root: (root :? :string := #f))
  => :string
  (ensemble-directory name 'clients root: root))

(def (client-config-path (base : :string))
  => :string
  (path-expand "config" base))

(def (client-keystore-path (base : :string))
  => :string
  (path-expand "keys" base))

(def (client-capability-db-path (base : :string))
  => :string
  (path-expand "cap/db" base))

(def (client-address-book-path (base : :string))
  => :string
  (path-expand "addr/db" base))

;; Reserve a new profile. Partial provisioning remains visible for explicit cleanup.
(def (create-client-directory! (directory : :string))
  => :void
  (let (directory (path-strip-trailing-directory-separator (path-expand directory)))
    (create-directory* (path-directory directory) #o700)
    (create-directory [path: directory permissions: #o700])
    (for-each
     (lambda ((name :- :string))
       (create-directory [path: (path-expand name directory) permissions: #o700]))
     '("cap" "addr"))))

(def (read-client-config (directory : :string))
  => ClientConfig
  (call-with-config-lock directory LOCK_SH
    (lambda ()
      (using (config (read-config-object (client-config-path directory)) : ClientConfig)
        (unless (or (string-empty? config.host-config.address-book-path)
                    (equal? config.host-config.address-book-path ":memory:"))
          (set! config.host-config.address-book-path
            (path-expand config.host-config.address-book-path directory)))
        config))))

;; Preserve portable paths without modifying the caller's configuration object.
(def (write-client-config! (directory : :string)
                           (config    : ClientConfig))
  => :void
  (call-with-config-lock directory LOCK_EX
    (lambda ()
      (write-config-object! directory (client-config-path directory)
                            (portable-profile-config ClientConfig config directory)))))

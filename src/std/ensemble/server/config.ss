;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Server homes and format-readable configuration objects
(import :std/error
        :std/os/flock
        :std/serde/interface
        :std/serde/deserialize
        :std/actor/message
        :std/actor/serde
        :std/net/address/types
        :std/net/address/serde
        (only-in :std/ensemble/host/config HostConfig)
        (rename-in ../config (ensemble-name? server-name?))
        (only-in :std/ensemble/ucan/did canonical-did?))
(export (struct-out ServerConfig)
        (struct-out ServiceModule)
        current-server-directory
        server-name?
        server-directory
        server-config-path
        server-keystore-path
        server-capability-db-path
        server-address-book-path
        server-share-path
        create-server-directory!
        read-server-config
        write-server-config!
        service-directory
        service-config-path
        create-service-directory!
        read-service-config
        write-service-config!
        list-service-configs
        list-service-modules
        write-service-module!
        remove-service-config!
        execution-name?
        execution-directory
        execution-config-path
        create-execution-directory!
        read-execution-config
        write-execution-config!)

;; A leading slash denotes the actor namespace, not the filesystem root.
(def (service-relative-name (name : :string))
  => :string
  (if (string-prefix? "/" name)
    (substring name 1 (string-length name))
    name))

;; config is reserved for each service's configuration file.
(def (service-name? (name : :string))
  => :boolean
  (and (not (string-empty? (service-relative-name name)))
       (not (string-suffix? "/" name))
       (andmap (lambda (part) (not (member part '("" "." ".." "config"))))
               (string-split (service-relative-name name) #\/))))

(defclass ServerConfig
  ((name        :~ server-name?   :- :string)
   (identity    :~ canonical-did? :- :string)
   (host-config :  HostConfig := (HostConfig address-book-path: "addr/db"))
   (listen      :~ (list-of? Address?) :- :list := [])
   (announce    :~ (list-of? Address?) :- :list := [])
   (aliases     :~ (list-of? string?) :- :list := [])
   (upstreams   :~ (list-of? Handle?) :- :list := [])
   (registries  :~ (list-of? Handle?) :- :list := []))
  final: #t)

(defclass ServiceModule
  ((uploads :~ (list-of? string?) :- :list)
   (entry   :  :symbol))
  final: #t)

(defobject-untaint ServerConfig ServiceModule)

;; Bind an absolute home so service-relative operations survive directory changes.
;; The live Server abstraction will supply this context when starting services.
(def current-server-directory
  (make-parameter #f
    (lambda ((directory :? :string))
      (and directory (path-expand directory)))))

(def (server-directory (name :~ server-name? :- :string)
                        root: (root :? :string := #f))
  => :string
  (ensemble-directory name root: root))

(def (server-config-path (base : :string := (current-server-directory)))
  => :string
  (path-expand "config" base))

(def (server-keystore-path (base : :string := (current-server-directory)))
  => :string
  (path-expand "keys" base))

(def (server-capability-db-path (base : :string := (current-server-directory)))
  => :string
  (path-expand "cap/db" base))

(def (server-address-book-path (base : :string := (current-server-directory)))
  => :string
  (path-expand "addr/db" base))

(def (server-share-path (base : :string := (current-server-directory)))
  => :string
  (path-expand "share" base))

;; Reserve a new home; never reuse an existing directory. The keystore backend
;; creates keys/ itself. Partial creation remains visible for explicit cleanup.
(def (create-server-directory! (directory : :string))
  => :void
  (let (directory (path-strip-trailing-directory-separator (path-expand directory)))
    (create-directory* (path-directory directory) #o700)
    (create-directory [path: directory permissions: #o700])
    (for-each
     (lambda ((name :- :string))
       (create-directory [path: (path-expand name directory) permissions: #o700]))
     '("svc" "cap" "addr" "share"))))

(def (read-server-config (directory : :string))
  => ServerConfig
  (call-with-config-lock directory LOCK_SH
    (lambda ()
      (using (config (read-config-object (server-config-path directory)) : ServerConfig)
        (unless (or (string-empty? config.host-config.address-book-path)
                    (equal? config.host-config.address-book-path ":memory:"))
          (set! config.host-config.address-book-path
            (path-expand config.host-config.address-book-path directory)))
        config))))

;; Save paths under this home relatively without mutating the caller's snapshot.
(def (write-server-config! (directory : :string)
                           (config    : ServerConfig))
  => :void
  (call-with-config-lock directory LOCK_EX
    (lambda ()
      (write-config-object! directory (server-config-path directory)
                            (portable-profile-config ServerConfig config directory)))))

(def (service-directory (name :~ service-name? :- :string)
                         (base : :string := (current-server-directory)))
  => :string
  (path-expand (service-relative-name name) (path-expand "svc" base)))

;; Each component is a DNS-style name. Under a group, keep its application
;; config, replica directories and standard shared directory available.
(def (execution-name? (name : :string))
  => :boolean
  (and (not (string-empty? name))
       (not (string-suffix? "/" name))
       (let (parts (string-split name #\/))
         (and (andmap server-name? parts)
              (not (ormap (cut member <> '("config" "replicas" "share")) (cdr parts)))))))

(def (execution-directory (name :~ execution-name? :- :string)
                          (base : :string := (current-server-directory)))
  => :string
  (path-expand name (path-expand "exec" base)))

;; Both kinds of home use the same atomic config file and Server-wide lock.
(defrule (defdirectory-config name? directory path create! read-config write-config!)
  (begin
    (def (path (name :~ name? :- :string)
               (base : :string := (current-server-directory)))
      => :string
      (path-expand "config" (directory name base)))
    (def (create! (name :~ name? :- :string)
                  (base : :string := (current-server-directory)))
      => :void
      (create-directory* (directory name base) #o700))
    (def (read-config (name :~ name? :- :string)
                      (base : :string := (current-server-directory)))
      => :t
      (call-with-config-lock base LOCK_SH
        (lambda () (read-config-object (path name base)))))
    (def (write-config! (name   :~ name? :- :string)
                        (config : :t)
                        (base   : :string := (current-server-directory)))
      => :void
      (call-with-config-lock base LOCK_EX
        (lambda ()
          (create! name base)
          (write-config-object! base (path name base) config))))))

(defdirectory-config service-name? service-directory service-config-path
  create-service-directory! read-service-config write-service-config!)

(defdirectory-config execution-name? execution-directory execution-config-path
  create-execution-directory! read-execution-config write-execution-config!)

(def (list-service-configs (base : :string := (current-server-directory)))
  => :list
  (call-with-config-lock base LOCK_SH
    (lambda ()
      (list-sort string<?
        (let walk ((path (path-expand "svc" base)) (name "") (names []))
          (foldl
           (lambda (entry names)
             (let (child (path-expand entry path))
               (case (file-info-type (file-info child #f))
                 ((directory)
                  (walk child (string-append name "/" entry) names))
                 ((regular)
                  (if (and (string=? entry "config") (not (string-empty? name)))
                    (cons name names)
                    names))
                 (else names))))
           names
           (directory-files [path: path ignore-hidden: 'dot-and-dot-dot])))))))

;; The ordered manifest is separate from the application-owned service trees.
(def (read-service-modules (base : :string))
  => :list
  (let (path (path-expand "services" base))
    (if (file-exists? path) (: (read-config-object path) :list) [])))

(def (write-service-module! (name  :~ service-name? :- :string)
                            (spec  :  ServiceModule)
                            (base  :  :string := (current-server-directory)))
  => :void
  (call-with-config-lock base LOCK_EX
    (lambda ()
      (let (entries (read-service-modules base))
        (cond
         ((assoc name entries)
          => (lambda (entry)
               (unless (equal? (cadr entry) spec)
                 (raise-contract-violation write-service-module! "conflicting service module" name))))
         (else
          (write-config-object! base (path-expand "services" base)
                                (append entries [[name spec]]))))))))

(def (list-service-modules (base : :string := (current-server-directory)))
  => :list
  (call-with-config-lock base LOCK_SH (cut read-service-modules base)))

(def (remove-service-config! (name :~ service-name? :- :string)
                             (base : :string := (current-server-directory)))
  => :void
  (call-with-config-lock base LOCK_EX
    (lambda ()
      (delete-file (service-config-path name base)))))

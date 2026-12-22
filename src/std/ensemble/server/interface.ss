;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Server interface and ambient runtime context
(import :std/interface
        (only-in :std/net/address/types Address)
        (only-in ./config ServiceModule)
        :std/io/interface/base
        :std/actor/message
        (only-in :std/ensemble/host/interface Host)
        (only-in :std/ensemble/svc/sys/cap/interface Cap))
(export (interface-out Server)
        current-server)

(interface (Server Closer)
  (name)
  => :string
  (aliases)
  => List
  (announce)
  => (List Address)
  (state)
  => :symbol
  ;; Configured roots, including services not yet constructed during startup.
  (services)
  => List
  (directory)
  => :string
  (host)
  => Host
  ;; Borrowed live capability administration; the Host retains ownership.
  (capabilities)
  => Cap
  ;; Local execution bootstrap. The slot is relative to this Server's home.
  (subserver-passphrase (slot : :string) (create? : :boolean := #f))
  => (Maybe :u8vector)
  ;; Permit a live child's transport back to this Server; call the result on exit.
  (register-subserver-peer! (did : :string))
  => :procedure
  (start! (service : :string))
  => :void
  (start-service! (service : :string)
                  (spec :? ServiceModule := #f)
                  (persist? : :boolean := #f))
  => Handle
  (stop! (service : :string))
  => :boolean
  (service (name : :string))
  => (Maybe Handle)
  ;; Query a service through its shared !Status request.
  (status (service : :string)
           timeout: (timeout : :real := 5))
  => :t
  ;; Restart the service and its dependents through their owning supervisor.
  (restart! (service : :string))
  => :void)

;; The live Server interface for this dynamic extent, distinct from its directory.
(def current-server
  (make-parameter #f
    (lambda ((server :? Server))
      server)))

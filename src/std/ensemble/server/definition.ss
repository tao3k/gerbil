;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Evaluated on the deployment machine before a Server identity is allocated.
(import :std/actor/message
        :std/serde/interface
        :std/serde/deserialize
        :std/net/address/types
        (only-in :std/ensemble/host/config HostConfig)
        ./config)
(export (struct-out ServerSettings ServerDefinition ServiceDefinition))

(defclass ServiceDefinition
  ((name     :  :string)
   (module   :  :symbol)
   (factory  :  :symbol)
   (requires :  (List :symbol) := [])
   (config   :  :t := #f)
   (content  :  List := [])
   (external-content : List := []))
  final: #t)

(defclass ServerSettings
  ((name        :~ server-name? :- :string)
   (listen      :  (List Address) := [])
   (announce    :  (List Address) := [])
   (aliases     :  (List :string) := [])
   (host-config :  HostConfig := (HostConfig address-book-path: "addr/db"))
   (upstreams   :  (List Handle) := [])
   (registries  :  (List Handle) := [])
   (registry?   :  :boolean := #f))
  final: #t)

(defobject-untaint ServerSettings)

(defclass ServerDefinition
  ((settings    :  ServerSettings)
   (system      :  List := [])
   (services    :  (List ServiceDefinition) := []))
  final: #t)

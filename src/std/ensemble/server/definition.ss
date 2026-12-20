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
   (requires :~ (list-of? symbol?) :- :list := [])
   (config   :  :t := #f)
   (content  :  :list := [])
   (external-content : :list := []))
  final: #t)

(defclass ServerSettings
  ((name        :~ server-name? :- :string)
   (listen      :~ (list-of? Address?) :- :list := [])
   (announce    :~ (list-of? Address?) :- :list := [])
   (aliases     :~ (list-of? string?) :- :list := [])
   (host-config :  HostConfig := (HostConfig address-book-path: "addr/db"))
   (upstreams   :~ (list-of? Handle?) :- :list := [])
   (registries  :~ (list-of? Handle?) :- :list := [])
   (registry?   :  :boolean := #f))
  final: #t)

(defobject-untaint ServerSettings)

(defclass ServerDefinition
  ((settings    :  ServerSettings)
   (system      :  :list := [])
   (services    :~ (list-of? ServiceDefinition?) :- :list := []))
  final: #t)

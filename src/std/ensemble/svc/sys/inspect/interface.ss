;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Readable administrative snapshots
(import :std/net/address/types
        :std/serde/interface
        :std/serde/deserialize
        :std/ensemble/network/snapshot
        :std/ensemble/host/interface
        (only-in :std/ensemble/host/util positive-finite-real?)
        (only-in :std/os/device DIRECTION-IN DIRECTION-OUT))
(export #t
        (struct-out ActorInfo)
        (import: :std/ensemble/network/snapshot))

(def actor:/sys/inspect "/sys/inspect/v0")
(def proto:/sys/inspect "/sys/inspect/v0")

(defrule (inspect-capacity? x)
  (and (fixnum? x) (fxpositive? x)))

(defclass InspectConfig
  ((max-requests   :~ inspect-capacity? :- :fixnum := 16)
   (status-workers :~ inspect-capacity? :- :fixnum := 4)
   (status-timeout :~ positive-finite-real? :- :real := 5))
  final: #t)

(defclass ServerInfo
  ((name        :  :string)
   (aliases     :~ (list-of? string?) :- :list)
   (host        :  :string)
   (version     :  :string)
   (state       :~ (one-of opening running closing closed))
   (listening   :~ (list-of? Address?) :- :list)
   (actors      :  :fixnum)
   (connections :  :fixnum))
  final: #t)

(defclass ChildInfo
  ((name        :  :string)
   (kind        :~ (one-of actor supervisor))
   (state       :~ (one-of waiting starting running stopping stopped failed))
   (waiting-for :~ (list-of? string?) :- :list)
   (restarts    :  :fixnum)
   (failure     :? :string := #f))
  final: #t)

;; A missing child means its supervisor entry was not observed. Status/error
;; are separate so a successful #f status remains distinguishable from failure.
(defclass ServiceInfo
  ((name   :  :string)
   (child  :? ChildInfo := #f)
   (status :  :t := #f)
   (error  :? :string := #f))
  final: #t)

(defclass ConnectionInfo
  ((peer         :  :string)
   (address      :  Address)
   (peer-address :  Address)
   (direction    :~ (one-of ,DIRECTION-IN ,DIRECTION-OUT) :- :fixnum)
   (expire       :  :integer))
  final: #t)

(defclass InspectStatus
  ((active       : :fixnum)
   (max-requests : :fixnum))
  final: #t)

(defobject-untaint InspectConfig ServerInfo ChildInfo ServiceInfo ConnectionInfo InspectStatus)

(interface Inspect
  (info)
  => ServerInfo
  (platform)
  => :string
  (system)
  => :string
  (configure-command)
  => :string
  (actors)
  => :list
  (services)
  => :list
  (status (name : :string))
  => :t
  (supervision (path :~ (list-of? string?) :- :list := []))
  => :list
  (connections)
  => :list
  (streams)
  => :list)

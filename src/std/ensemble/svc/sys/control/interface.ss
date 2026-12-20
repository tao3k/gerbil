;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Server process control and the accepted action handed to its owner
(import :std/interface
        :std/actor/message
        (only-in :std/ensemble/server/config ServiceModule)
        :std/serde/interface
        :std/serde/deserialize)
(export (interface-out Control)
        (struct-out RestartParams)
        (struct-out ControlAction)
        (struct-out ControlStatus)
        actor:/sys/control
        proto:/sys/control)

(def actor:/sys/control "/sys/control/v0")
(def proto:/sys/control "/sys/control/v0")

;; Omitted fields retain the runner's saved launch configuration. The runner
;; validates and normalizes requested replacements before acceptance.
(defclass RestartParams
  ((executable  :? :string := #f)
   (gerbil-home :? :string := #f))
  final: #t)

(defclass ControlAction
  ((action  :~ (one-of shutdown restart))
   (restart :? RestartParams := #f))
  final: #t)

(defclass ControlStatus
  ((pending :? ControlAction := #f))
  final: #t)

(defobject-untaint RestartParams ControlAction ControlStatus)

(interface Control
  (status)
  => ControlStatus
  (start-service! (name : :string)
                  (spec :? ServiceModule := #f)
                  (persist? : :boolean := #f))
  => Handle
  (stop-service! (name : :string))
  => :boolean
  ;; Success means accepted, not that shutdown or replacement has completed.
  (shutdown!)
  => :void
  (restart! (params :? RestartParams := #f))
  => :void)

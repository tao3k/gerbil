;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Process requests are distinct from the control actor's own shutdown
(import :std/serde/interface
        :std/serde/deserialize
        (only-in :std/ensemble/server/config ServiceModule)
        ./interface)
(export #t)

(defclass !ShutdownProcess () final: #t)

(defclass !RestartProcess
  ((params :? RestartParams := #f))
  final: #t)

(defclass !StartService
  ((name    :  :string)
   (module  :? ServiceModule := #f)
   (persist :  :boolean := #f))
  final: #t)

(defclass !StopService ((name : :string)) final: #t)

(defobject-untaint !ShutdownProcess !RestartProcess !StartService !StopService)

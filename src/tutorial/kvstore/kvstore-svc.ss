;;; -*- Gerbil -*-
;;; © vyzo and Gerbil contributors
(import :std/ensemble/host/supervisor/interface
        (only-in :std/ensemble/server/config service-directory)
        ./proto
        ./server)
(export new-kvstore-params)

(def (new-kvstore-params (config #f)
                         directory: (directory : :string := (service-directory proto:/app/kvstore)))
  => ActorParams
  (let (path (path-expand directory))
    (ActorParams name: proto:/app/kvstore
                 run: (lambda (ready) (run-store ready path)))))

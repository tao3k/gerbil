;;; -*- Gerbil -*-
;;; © vyzo and Gerbil contributors
(import :std/actor
        (only-in :std/ensemble/client/interface service-request))
(export proto:/app/kvstore kvstore-get kvstore-put! kvstore-remove!)

(def proto:/app/kvstore "/app/kvstore/v0")

(defcall-actor (request (store : Peer) message)
  (service-request store message proto:/app/kvstore)
  error: "kvstore request failed")

(def (kvstore-get (store : Peer) (key : :string))
  (request store ['get key]))

(def (kvstore-put! (store : Peer) (key : :string) (value : :u8vector))
  (request store ['put key value]))

(def (kvstore-remove! (store : Peer) (key : :string))
  (request store ['remove key]))

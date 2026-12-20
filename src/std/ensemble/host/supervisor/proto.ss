;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Private Host/supervisor bridge and local-only messages
(import :std/actor/message
        :std/sync/completion
        ./interface)
(export #t)

(def proto:supervisor "/ensemble/supervisor/local")

;; The Host mutex owns this record. Identity, not the string alone, authorizes
;; publication/release. The hold outlives individual actor incarnations.
(defclass actor-reservation
  ((name  :  :string)
   (owner :  LocalActor)
   (peer  :? LocalActor := #f))
  final: #t)

(interface SupervisionRegistry
  (reserve! (name : :string) (owner : LocalActor)) => actor-reservation
  (launch! (hold : actor-reservation) (params : ActorParams) (ready : Completion)) => LocalActor
  (publish! (hold : actor-reservation) (peer : LocalActor) (deadline : :real)) => :void
  (release! (hold : actor-reservation)) => :void)

(defclass !SupervisorRequest
  ((operation :~ (one-of start start-supervisor supervisor stop restart remove lookup children shutdown on-failure))
   (argument  :  :t := #f)
   ;; Enclosing child subtree of a local caller, for dependency self-join checks.
   (caller    :? :string := #f))
  final: #t)

;; Sent by the existing Host lifetime shadow after join and registry retirement.
(defclass !ActorExit
  ((peer    : LocalActor)
   (result  : :t)
   (failure : :t))
  final: #t)

(defclass !ActorReady
  ((peer    : LocalActor)
   (status  :~ (one-of ready failed timeout cancelled))
   (failure : :t := #f))
  final: #t)

;; Initializer results are accepted only from the owned initializer, then joined.
(defclass !SupervisorInitialized
  ((failure : :t := #f))
  final: #t)

;; An owner failure starts cleanup while keeping the subtree alive and tracked.
(defclass !SupervisorFailed
  ((peer    : LocalActor)
   (failure : :t))
  final: #t)

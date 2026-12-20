;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Public local actor supervision contracts
(import :std/actor/message
        :std/serde/interface
        :std/serde/deserialize)
(export #t)

;; run receives a fresh std/sync/completion Completion in each incarnation.
;; Post it once initialization is complete, immediately before the receive loop.
(defclass ActorParams
  ((name             : :string)
   (run              : :procedure)
   (restart          :~ (one-of temporary transient permanent) := 'transient)
   (dependencies     :~ (list-of? string?) :- :list := [])
   (startup-timeout  : :real := 10)
   (shutdown-timeout : :real := 10))
  final: #t)

(defclass SupervisorConfig
  ((restart-limit    : :fixnum := 3)
   (restart-window   : :real := 60)
   (shutdown-timeout : :real := 10)
   (shutdown-order   :~ (one-of parallel dependency) := 'parallel))
  final: #t)

(defobject-untaint SupervisorConfig)

;; initialize receives the new Supervisor in an owned actor. Its successful
;; return establishes readiness; the supervisor owns the main loop and cleanup.
(defclass SupervisorParams
  ((name             : :string)
   (initialize       : :procedure)
   (config           : SupervisorConfig := (SupervisorConfig))
   (restart          :~ (one-of temporary transient permanent) := 'transient)
   (dependencies     :~ (list-of? string?) :- :list := [])
   (startup-timeout  : :real := 10)
   (shutdown-timeout : :real := 10))
  final: #t)

;; Immutable-by-convention snapshot. actor names an exact incarnation; name
;; identifies the specification across restarts. failure is #f for normal exit.
(defclass ChildStatus
  ((name        :  :string)
   (kind        :~ (one-of actor supervisor) := 'actor)
   (state       :~ (one-of waiting starting running stopping stopped failed))
   (actor       :? LocalActor := #f)
   (waiting-for :  :list := [])
   (restarts    :  :fixnum := 0)
   (result      :  :t := #f)
   (failure     :  :t := #f))
  final: #t)

(deftype @Supervisor Supervisor)

;; Borrowed Host facade: no Closer and no access to its owning actor.
(interface Supervisor
  (start! (params : ActorParams)) => LocalActor
  (start-supervisor! (params : SupervisorParams)) => @Supervisor
  (supervisor (name : :string)) => (Maybe @Supervisor)
  (stop! (name : :string)) => :boolean
  (restart! (name : :string)) => LocalActor
  (remove! (name : :string)) => :boolean
  (lookup (name : :string)) => (Maybe ChildStatus)
  (children) => :list)

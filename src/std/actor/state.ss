;;; -*- Gerbil -*-
;;; © vyzo
;;; actor local state
(import :std/error
        (only-in :std/string/uuid
                 random-uuid
                 uuid->string)
        ./message
        ./host)
(export #t)

(defstruct ActorState
  ((host  :- (Maybe ActorHost))
   (name  :  :string)
   (peer  :- LocalActor)
   (seqno :- :integer))
  final: #t
  constructor: :init!)

(defmethod {:init! ActorState}
  (lambda (self)
    (set! self.name (uuid->string (random-uuid)))
    (set! self.peer
      (LocalActor (current-thread)))
    (set! self.seqno 0)))

(def (actor-local-state)
  => ActorState
  (let (thread (current-thread))
    (if (actor-thread? thread)
      (cond
       ((actor-thread-state thread)
        =>        (lambda (x) (:- x ActorState)))
       (else
        (let (state (ActorState))
          (set! (actor-thread-state thread) state)
          state)))
      (cond
       ((thread-local-get 'actor-state)
        =>        (lambda (x) (:- x ActorState)))
       (else
        (let (state (ActorState))
          (thread-local-set! 'actor-state state)
          state))))))

(def (actor-local-host)
  => ActorHost
  (let (state (actor-local-state))
    (cond
     (state.host)
     ((current-actor-host)
      => (lambda (host)
           (let (host (ActorHost host))
             (set! state.host host)
             host)))
     (else
      (raise-contract-violation actor-local-host "actor host not set")))))

(def (actor-local-host?)
  => (Maybe ActorHost)
  (let (state (actor-local-state))
    (or state.host
        (alet (host (current-actor-host))
          (ActorHost host)))))

(def (actor-local-peer)
  => LocalActor
  (let (state (actor-local-state))
    state.peer))

;; Stable identity for this actor state; registration aliases do not replace it.
(def (actor-local-name)
  => :string
  (using (state (actor-local-state) : ActorState)
    state.name))

;; Register canonical identity and any supplied string aliases as one batch.
;; No host means no registration; otherwise return the canonical Handle and let
;; the Host validate the batch. A present host's errors propagate unchanged.
(def (register-actor! . names)
  => (Maybe Handle)
  (using (host (actor-local-host?) :? ActorHost)
    (and host (apply ActorHost-register! host names))))

(def (actor-next-seqno!)
  => :integer
  (let (state (actor-local-state))
    (let (seqno state.seqno)
      (set! state.seqno (1+ seqno))
      seqno)))

;; Protocol names are unique within this actor incarnation and carry no grant by
;; themselves. Authorization is supplied by the Host, not the local actor package.
(def (actor-next-interaction-protocol!)
  => :string
  (string-append "/interaction/" (actor-local-name) "/"
                 (number->string (actor-next-seqno!))))

;;; -*- Gerbil -*-
;;; © vyzo
;;; actor local state
(import :std/error
        ./message
        ./host)
(export #t)

(defstruct ActorState
  ((host  :- (Maybe ActorHost))
   (peer  :- LocalActor)
   (seqno :- :integer))
  final: #t
  constructor: :init!)

(defmethod {:init! ActorState}
  (lambda (self)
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

(def (actor-next-seqno!)
  => :integer
  (let (state (actor-local-state))
    (let (seqno state.seqno)
      (set! state.seqno (1+ seqno))
      seqno)))

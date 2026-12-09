;;; -*- Gerbil -*-
;;; © vyzo
;;; actor local state
(import :std/error
        :gerbil/runtime/util
        :gerbil/runtime/thread
        ./message
        ./host)
(export #t)

(defstruct ActorState
  ((host         :- ActorHost)
   (peer         :- LocalActor)
   (seqno        :- :fixnum)
   (direct-compl :- :t)
   (direct-peer  :- :t)
   (inbox-seq    :- :fixnum))
  final: #t
  constructor: :init!)

(defmethod {:init! ActorState}
  (lambda (self)
    (set! self.peer
      (LocalActor (current-thread)))
    (set! self.seqno 0)
    (set! self.direct-compl #f)
    (set! self.direct-peer #f)
    (set! self.inbox-seq 0)))

(def (actor-local-state)
  => ActorState
  (let (thread (current-thread))
    (if (actor-thread? thread)
      (cond
       ((actor-thread-state-acquire thread)
        =>        (lambda (x) (:- x ActorState)))
       (else
        (let (state (ActorState))
          (actor-thread-state-release-set! thread state)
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
  (cond
   ((current-actor-host)
    => (lambda (host) (: host ActorHost)))
   ((ActorState-host (actor-local-state))
    => (lambda (host) (:- host ActorHost)))
   (else
    (raise-contract-violation actor-local-host "actor host not set"))))

(def (actor-local-host?)
  => (Maybe ActorHost)
  (cond
   ((current-actor-host)
    => (lambda (host) (: host ActorHost)))
   (else
    (ActorState-host (actor-local-state)))))

(def (actor-local-peer)
  => LocalActor
  (using (state (actor-local-state) : ActorState)
    state.peer))

(def (actor-next-seqno!)
  => :integer
  (using (state (actor-local-state) : ActorState)
    (let ((s state.seqno))
      (set! state.seqno (fx+ s 1))
      s)))

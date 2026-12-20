;;; -*- Gerbil -*-
;;; © vyzo
;;; actor host interface
(import ./message)
(export #t)

;; the ActorHost interface provides functionality for ensemble wide
;; host interaction
(interface ActorHost
  ;; the name of the host
  (name)
  => :string

  ;; Register the current actor's canonical UUID plus zero or more string aliases.
  ;; Validate the whole batch before changing registrations; return the canonical
  ;; Handle, not an alias Handle. Repeated names already owned by this actor are OK.
  (register! . names)
  => Handle

  ;; lookup a local actor by name
  ;; returns the locally known peer or #f
  (lookup (name : :string))
  => (Maybe Peer)

  ;; returns a list of Peer values locally known to the host
  (actors)
  => :list

  ;; Attempt to route an envelope without waiting for delivery acknowledgement.
  ;; Operational unreachability returns normally and may produce a best-effort !Error
  ;; through Continue; expired messages are discarded without a late reply. Closed
  ;; hosts and programmer/argument errors remain synchronous exceptions.
  (send! (e : Envelope))
  => :void
  )

;; the actor host in the current dynamic extent
(def current-actor-host
  (make-parameter #f))

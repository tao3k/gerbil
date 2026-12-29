;;; -*- Gerbil -*-
;;; © vyzo
;;; actor messages
(import :std/time/time :std/time/precise)
(export #t)

;; actor peers
;; base class for all actor peers
(defstruct Peer ())

;; Marks peers that can originate messages, independently of destination routing.
(defclass Source ())

;; local thread peers
(defstruct (LocalActor Source Peer)
  ((thread : :thread))               ; the peer actor thread
  final: #t)

;; direct zero-hop in-process reply peer carrying a generation-guarded
;; Completion callback so local actor RPC bypasses reply Envelopes and
;; caller mailbox contention while remaining ABA-free on timeout/reuse
(defstruct (DirectReplyPeer Source Peer)
  ((deliver  :  (Fn (:t :t :fixnum) :boolean))
   (target   :  :t)
   (protocol :  :string)
   (gen      :  :fixnum))
  final: #t)

;; ensemble-wide actor handles
(defstruct (Handle Source Peer)
  ((host  : :string)                 ; the actor host; if empty, implies the local actor host
   (actor : :string))                ; the actor name
  final: #t)

;; ensemble broadcast groups
(defstruct (ActorGroup Peer)
  ((name : :string))                 ; the name of the broadcast group
  final: #t)

;; actor messages
;; Advertise a reply protocol, not authority to invoke the request's protocol.
;; The Host supplies reply grants; actor helpers carry them as opaque auth hints.
(defclass Continue
  ((protocol : :string)
   (auth     : :t := #f))
  final: #t)

;; Caller-side auth is an anchor/hint; the Host fills and verifies credentials
;; at cross-host boundaries. Direct in-process delivery does not require Auth.
(defclass Auth
  ((auth      :  :t            := #f)   ; hint or completed authorization token(s)
   (nonce     :? :u8vector    := #f))  ; authorization nonce; signature is transport-detached
  final: #t)

;; actor message envelope
(defclass Envelope
  ((source   :~ (? (and Source? Peer?)) :- Peer) ; a peer that can originate messages
   (dest     :  Peer)              ; the destination of the message
   (message  :  :t)                ; the message
   (protocol :  :string)           ; dispatch and authorization protocol
   (continue :? Continue := #f)     ; optional reply protocol and grant
   (expire   :? :integer := #f)     ; interaction expiration (unix seconds)
   (auth     :? Auth := #f))        ; optional locally, required across hosts
  final: #t)

;; Fast positional constructors bypassing keyword-dispatch for internal actor
;; hot paths; slot order matches `Continue::t` and `Envelope::t` exactly.
(def (%make-continue (protocol :- :string) (auth : :t := #f))
  => Continue
  (:- (##structure Continue::t protocol auth) Continue))

(def (%make-envelope (source   :- Peer)
                     (dest     :- Peer)
                     (message  :  :t)
                     (protocol :- :string)
                     (continue :- (Maybe Continue) := #f)
                     (expire   :- (Maybe :integer) := #f)
                     (auth     :- (Maybe Auth)     := #f))
  => Envelope
  (:- (##structure Envelope::t source dest message protocol continue expire auth) Envelope))

(def (envelope-expired? (e : Envelope)
                        (now #f :? :integer))
  => :boolean
  (let ((exp e.expire))
    (if exp
      (if now
        (<= exp now)
        (if (and (##fixnum? exp)
                 (fx> exp -1000000000000000)
                 (fx< exp  1000000000000000))
          ;; For any integer `exp` exact in IEEE-754 double, `exp <= floor(t)` iff `exp <= t`.
          (##fl<= (##fixnum->flonum exp) (##current-time-point))
          (<= exp (current-time-seconds))))
      #f)))

;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Capability administration shared by local and remote clients
(import :std/interface
        (only-in :std/number/misc uint64?)
        :std/ensemble/ucan/interface
        :std/serde/interface
        :std/serde/deserialize)
(export #t)

(def actor:/sys/cap "/sys/cap/v0")
(def proto:/sys/cap "/sys/cap/v0")

(defrule (cap-capacity? x)
  (and (fixnum? x) (fxpositive? x)))

(defclass CapConfig
  ((max-requests :~ cap-capacity? :- :fixnum := 16))
  final: #t)

(defclass CapStatus
  ((active       : :fixnum)
   (max-requests : :fixnum))
  final: #t)

;; Verification includes the live context's trust policy, not just signatures.
(defclass CapVerification
  ((valid? :  :boolean)
   (reason :? :string := #f))
  final: #t)

(defobject-untaint CapConfig CapStatus CapVerification)

;; Tokens and inventory entries are immutable borrowed values locally. Issuance
;; uses the Server identity and saves the token before returning. No store or
;; native private key escapes this interface, and it has no close operation.
(interface Cap
  (principals)
  => :list
  (roots (implicit? : :boolean := #t))
  => :list
  (add-root! (did : :string))
  => :void
  (remove-root! (did : :string))
  => :void
  (input-anchors)
  => :list
  (output-anchors)
  => :list
  (add-input-anchor! (token : Token))
  => :void
  (remove-input-anchor! (token : Token))
  => :void
  (add-output-anchor! (token : Token))
  => :void
  (remove-output-anchor! (token : Token))
  => :void
  (list-tokens)
  => :list
  (grant! (type     :~ (one-of ,DELEGATE ,INVOKE ,BROADCAST) :- :fixnum)
          (audience :  :string)
          (subject  :  :string)
          (protocol :  :string)
          (expire   :~ uint64? :- :integer)
          (group    :? :string := #f))
  => Token
  (delegate! (parent   :  Token)
             (type     :~ (one-of ,DELEGATE ,INVOKE ,BROADCAST) :- :fixnum)
             (audience :  :string)
             (subject  :  :string)
             (protocol :  :string)
             (expire   :~ uint64? :- :integer)
             (group    :? :string := #f))
  => Token
  (verify (token : Token))
  => CapVerification)

;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Borrowed administration facade over the Server's live UCAN context
(import :std/interface
        :std/ensemble/ucan/interface
        :std/ensemble/ucan/ext
        :std/ensemble/host/util
        :std/ensemble/svc/sys/cap/interface)
(export new-cap-facade)

(defclass cap-facade
  ((backend : CapabilityContext)
   (issuer  : :string))
  final: #t transparent: #f)

;; The Host owns backend. This view neither exposes private keys nor implements
;; Closer; storage lifetime and synchronization remain with the existing context.
(def (new-cap-facade (backend : CapabilityContext)
                     (issuer  : :string))
  => Cap
  (Cap (cap-facade backend: backend issuer: issuer)))

(defdelegate (self : cap-facade) self.backend cap-facade
  (principals () :list)
  (roots ((implicit? : :boolean)) :list))

;; Normalize only unsigned request fields; signed token graphs are immutable.
;; Mutators discard backend results: :void permits unspecified local values,
;; including cache tables, which must not escape through this facade or the wire.
(def (cap-facade-add-root! (self : cap-facade)
                           (did  : :string))
  => :void
  (self.backend.add-root! (self.backend.normalize-did did))
  (void))

(def (cap-facade-remove-root! (self : cap-facade)
                              (did  : :string))
  => :void
  (self.backend.remove-root! (self.backend.normalize-did did))
  (void))

(def (cap-facade-input-anchors (self : cap-facade))
  => :list
  (self.backend.input-anchors true))

(def (cap-facade-output-anchors (self : cap-facade))
  => :list
  (self.backend.output-anchors true))

(def (cap-facade-list-tokens (self : cap-facade))
  => :list
  (self.backend.list-tokens true))

(def (cap-facade-principal (self     : cap-facade)
                          (audience : :string))
  => :string
  (if (string=? audience "*") audience (self.backend.normalize-did audience)))

;; Sign through the existing extension and persist before publishing the result.
;; Failure to save is reported to the caller; an unsaved token is not returned.
(def (cap-facade-grant! (self     :  cap-facade)
                        (type     :  :fixnum)
                        (audience :  :string)
                        (subject  :  :string)
                        (protocol :  :string)
                        (expire   :  :integer)
                        (group    :? :string))
  => Token
  (using (token (self.backend.grant! type self.issuer (cap-facade-principal self audience)
                                    protocol expire group: group subject: (cap-facade-principal self subject))
                : Token)
    (self.backend.save-token! token)
    token))

(def (cap-facade-delegate! (self     :  cap-facade)
                           (parent   :  Token)
                           (type     :  :fixnum)
                           (audience :  :string)
                           (subject  :  :string)
                           (protocol :  :string)
                           (expire   :  :integer)
                           (group    :? :string))
  => Token
  (using (token (self.backend.delegate! parent type self.issuer (cap-facade-principal self audience)
                                       protocol expire: expire group: group subject: (cap-facade-principal self subject))
                : Token)
    (self.backend.save-token! token)
    token))

(def (cap-facade-verify (self  : cap-facade)
                       (token : Token))
  => CapVerification
  (using (result (self.backend.verify token) : VerificationResult)
    (if (!VerificationOK? result)
      (CapVerification valid?: #t)
      (using (result result : VerificationError)
        (CapVerification valid?: #f reason: result.reason)))))

(implement Cap cap-facade
  (principals __cap-facade-principals)
  (roots __cap-facade-roots)
  (add-root! __cap-facade-add-root!)
  (remove-root! __cap-facade-remove-root!)
  (input-anchors __cap-facade-input-anchors)
  (output-anchors __cap-facade-output-anchors)
  (add-input-anchor!
   (lambda (self token)
     (self.backend.add-input-anchor! token)
     (void)))
  (remove-input-anchor!
   (lambda (self token)
     (self.backend.remove-input-anchor! token)
     (void)))
  (add-output-anchor!
   (lambda (self token)
     (self.backend.add-output-anchor! token)
     (void)))
  (remove-output-anchor!
   (lambda (self token)
     (self.backend.remove-output-anchor! token)
     (void)))
  (list-tokens __cap-facade-list-tokens)
  (grant! __cap-facade-grant!)
  (delegate! __cap-facade-delegate!)
  (verify __cap-facade-verify))

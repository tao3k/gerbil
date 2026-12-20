;;; -*- Gerbil -*-
;;; © vyzo
;;; ucan interface utility extension methods
(import :std/error
        ./interface
        ./cap)
(export #t)

;; Issuers and non-wildcard audiences are canonical DIDs by contract.
;; Signing validates new credentials; extensions never normalize signed fields.
(defrule (defcap-ext head body rest ...)
  (definterface-extension-method CapabilityContext
    head body rest ...))

;; generate a root token of type, granting capabilities from
;; issuer to audience for protocol and sign it
(defcap-ext (grant! ctx
                    (type             :~ (one-of ,DELEGATE ,INVOKE ,BROADCAST)
                                      :- :fixnum)
                    (issuer           :  :string)
                    (audience         :  :string)
                    (protocol         :  :string)
                    (expire           :  :integer)
                    group: (group     :? :string := #f)
                    subject: (subject :  :string := "*"))
  => Token
  (let (token (Token type: type
                     issuer: issuer
                     audience: audience
                     subject: subject
                     protocol: protocol
                     group: group
                     expire: expire))
    (ctx.sign! token)
    token))

;; Delegate from a parent token, clamping expiration to the parent's lifetime.
(defcap-ext (delegate! ctx
                       (t                :  Token)
                       (type             :~ (one-of ,DELEGATE ,INVOKE ,BROADCAST)
                                         :- :fixnum)
                       (issuer           :  :string)
                       (audience         :  :string)
                       (protocol         :  :string)
                       expire: (expire   :  :integer := (Token-expire t))
                       group: (group     :? :string := #f)
                       subject: (subject :  :string := (Token-subject t)))
  => Token
  (unless (fx= t.type DELEGATE)
    (raise-bad-argument delegate! "token does not allow delegation" t))
  (unless (or (equal? t.audience "*")
              (equal? t.audience issuer))
    (raise-bad-argument delegate! "token audience does not allow delegation to issuer" t issuer))
  (unless (capability-includes? t.protocol protocol)
    (raise-bad-argument delegate! "token does not include protocol capability" t protocol))
  (unless (group-capability-includes? t.group group)
    (raise-bad-argument delegate! "token does not include group capability" t group))
  (let (token
        (Token type: type
               issuer: issuer
               audience: audience
               subject: subject
               protocol: protocol
               group: group
               expire: (min t.expire expire)
               chain: t))
    (ctx.sign! token)
    token))

;; invoke from a token as chain root
(defcap-ext (invoke! ctx
                     (t              :  Token)
                     (issuer         :  :string)
                     (audience       :  :string)
                     (protocol       :  :string)
                     expire: (expire :  :integer := (Token-expire t))
                     group: (group   :? :string := #f))
  => Token
  (ctx.delegate! t INVOKE issuer audience protocol expire: expire group: group))

;; broadcast from a token as chain root
(defcap-ext (broadcast! ctx
                        (t              :  Token)
                        (issuer         :  :string)
                        (audience       :  :string)
                        (protocol       :  :string)
                        expire: (expire :  :integer := (Token-expire t))
                        group: (group   :  :string  := (Token-group t)))
  => Token
  (ctx.delegate! t BROADCAST issuer audience protocol expire: expire group: group))

;; Prefer the longest usable proof. Stable sorting preserves ties, including
;; the direct grant's precedence over equally long delegations.
(def (order-auth-tokens (tokens : :list))
  => :list
  (list-sort (lambda ((a : Token) (b : Token)) (> a.expire b.expire)) tokens))

;; The requested expiry caps every child. Lowering the minimum admits shorter
;; live anchors; delegate! clamps each resulting proof to its own parent.
(defcap-ext (provide! ctx
                      (type                   :~ (one-of ,DELEGATE ,INVOKE ,BROADCAST)
                                              :- :fixnum)
                      (issuer                 :  :string)
                      (audience               :  :string)
                      (protocol               :  :string)
                      (expire                 :  :integer)
                      group: (group           :? :string := #f)
                      subject: (subject       :  :string := (if (fx= type INVOKE) audience "*"))
                      min-expire: (min-expire :~ (? (and exact-integer? (cut <= <> expire)))
                                              :- :integer := expire))
  => (List Token)
  (let (anchors
        (ctx.output-anchors
         (lambda ((t :- Token))
           (and (fx= t.type DELEGATE)
                (or (equal? t.audience "*") (equal? t.audience issuer))
                (subject-includes? t.subject subject)
                (<= min-expire t.expire)
                (capability-includes? t.protocol protocol)
                (group-capability-includes? t.group group)))))
    (let (tokens
          (cons (ctx.grant! type issuer audience protocol expire group: group subject: subject)
                (map (lambda ((t :- Token))
                       (ctx.delegate! t type issuer audience protocol expire: expire group: group subject: subject))
                     anchors)))
      (if (= min-expire expire) tokens (order-auth-tokens tokens)))))

;; provide tokens delegating capabilities from issuer to audience
(defcap-ext (provide-delegate! ctx
                               (issuer                 :  :string)
                               (audience               :  :string)
                               (protocol               :  :string)
                               (expire                 :  :integer)
                               group: (group           :? :string := #f)
                               subject: (subject       :  :string := "*")
                               min-expire: (min-expire :  :integer := expire))
  => (List Token)
  (ctx.provide! DELEGATE issuer audience protocol expire group: group subject: subject min-expire: min-expire))

;; provide tokens granting invoke capabilities from issuer to audience
(defcap-ext (provide-invoke! ctx
                             (issuer                 :  :string)
                             (audience               :  :string)
                             (protocol               :  :string)
                             (expire                 :  :integer)
                             group: (group           :? :string := #f)
                             min-expire: (min-expire :  :integer := expire))
  => (List Token)
  (ctx.provide! INVOKE issuer audience protocol expire group: group subject: audience min-expire: min-expire))

;; provide tokens granting broadcast capabilities from issuer to audience
(defcap-ext (provide-broadcast! ctx
                                (issuer                 :  :string)
                                (protocol               :  :string)
                                (expire                 :  :integer)
                                (group                  :  :string)
                                min-expire: (min-expire :  :integer := expire))
  => (List Token)
  (ctx.provide! BROADCAST issuer "*" protocol expire group: group subject: "*" min-expire: min-expire))

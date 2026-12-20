;;; -*- Gerbil -*-
;;; © vyzo
;;; ucan capability utilities
(import :std/error
        :std/crypto/pkey
        :std/crypto/random
        :std/time/time
        ./interface
        ./did
        ./signing)
(export #t)

;; checks whether a capability is confered
(def (capability-includes? (cap   : :string)
                           (other : :string))
  => :boolean
  (if (string-empty? cap)
    (string-empty? other)
    (or (equal? cap "/")
        (equal? cap other)
        (and (fx< (string-length cap) (string-length other))
             (string-prefix? cap other)
             (eq? (##string-ref other (string-length cap))
                  #\/)))))

;; checks whether a group capability is confered
(def (group-capability-includes? (group :? :string)
                                 (other :? :string))
  => :boolean
  (if group
    (and other (capability-includes? group other))
    (not other)))

;; A wildcard can narrow to any subject; concrete subjects can only be retained.
(def (subject-includes? (parent : :string) (child : :string))
  => :boolean
  (or (equal? parent "*") (equal? parent child)))

(def (valid-token-subject? (token : Token))
  => :boolean
  (or (equal? token.subject "*")
      (and (canonical-did? token.subject)
           (not (fx= token.type BROADCAST))
           (or (not (fx= token.type INVOKE))
               (equal? token.subject token.audience)))))

;; Verify signatures, expiration, and delegation narrowing, not root or input
;; anchor trust. CapabilityContext.verify combines this with its trust policy.
;; Success establishes canonical issuer/audience identities throughout the chain.
;; Reject expired tokens before signature work. Signature verification uses
;; token-signing-bytes to reject cycles before traversing a live chain.
(def (verify-token (token : Token)
                   (ctx   : CapabilityContext))
  => VerificationResult
  (let (now (current-time-seconds))
    (if (<= token.expire now)
      !TokenExpiredVerificationError
      (let (result (verify-token-signature token ctx))
        (if (!VerificationOK? result)
          (if token.chain
            (let loop ((next     token.chain    :- Token)
                       (issuer   token.issuer   :- :string)
                       (subject  token.subject  :- :string)
                       (protocol token.protocol :- :string)
                       (group    token.group    :? :string)
                       (expire   token.expire   :- :integer))
              => VerificationResult
              (if (<= next.expire now)
                !TokenExpiredVerificationError
                (let (result (verify-token-signature next ctx))
                  (if (!VerificationOK? result)
                    (if (not (fx= next.type DELEGATE))
                      !DelegationVerificationError
                      (if (not (or (equal? next.audience "*")
                                    (equal? next.audience issuer)))
                        !IssuerVerificationError
                        (if (< next.expire expire)
                          !ExpirationVerificationError
                          (if (not (and (subject-includes? next.subject subject)
                                        (capability-includes? next.protocol protocol)
                                        (group-capability-includes? next.group group)))
                            !CapabilityVerificationError
                            (if next.chain
                              (loop next.chain
                                    next.issuer
                                    next.subject
                                    next.protocol
                                    next.group
                                    next.expire)
                              !VerificationOK)))))
                    result))))
            !VerificationOK)
          result)))))

;; The canonical encoder excludes this token's signature without mutating it.
;; Callers must not mutate token contents concurrently with verification.
(def (verify-token-signature (token : Token)
                             (cap   : CapabilityContext))
  => VerificationResult
  (if (and (canonical-did? token.issuer)
           (or (equal? token.audience "*") (canonical-did? token.audience))
           (valid-token-subject? token)
           token.nonce token.signature)
    (let* ((pubk (cap.public-key token.issuer))
           (data (token-signing-bytes token)))
      (if (digest-verify! pubk data token.signature)
        !VerificationOK
        !SignatureVerificationError))
    !MalformedTokenVerificationError))

(def nonce-length 16)

;; Validate the new delegation edge and sign an unsigned copy. Publish the new
;; nonce and signature only after signing succeeds, preserving the old fields
;; on failure. Callers must serialize concurrent access to the token.
(def (sign-token! (token : Token)
                  (cap   : CapabilityContext))
  => :void
  ;; Signed identity text is never rewritten. Validate before key lookup or any
  ;; mutation; parent verification establishes the same invariant for the chain.
  (unless (and (valid-token-subject? token)
               (canonical-did? token.issuer)
               (or (equal? token.audience "*") (canonical-did? token.audience)))
    (raise-bad-argument sign-token! "invalid token issuer, audience or subject"))
  (when token.chain
    ;; the immediate parent must authorize delegation to this issuer
    (unless (fx= token.chain.type DELEGATE)
      (raise-bad-argument sign-token! "parent token does not confer delegation"
                          token.chain.type))
    (unless (or (equal? token.chain.audience "*")
                 (equal? token.chain.audience token.issuer))
      (raise-bad-argument sign-token! "parent token audience does not match issuer"
                          token.chain.audience token.issuer))
    ;; verify the chain
    (let (result (verify-token token.chain cap))
      (unless (!VerificationOK? result)
        (raise-bad-argument sign-token! "invalid token chain"
                            (VerificationError-reason result))))
    ;; check expiration
    (unless (<= token.expire token.chain.expire)
      (raise-bad-argument sign-token! "invalid token expiration"
                          token.expire token.chain.expire))
    (unless (subject-includes? token.chain.subject token.subject)
      (raise-bad-argument sign-token! "invalid delegation subject" token.subject token.chain.subject))
    ;; check capabilities
    (unless (capability-includes? token.chain.protocol token.protocol)
      (raise-bad-argument sign-token! "invalid token protocol"
                          token.protocol token.chain.protocol))
    (unless (group-capability-includes? token.chain.group token.group)
      (raise-bad-argument sign-token! "invalid token group"
                          token.group token.chain.group)))
  ;; and sign it without altering the original until the operation succeeds
  (using (unsigned (struct-copy token) :- Token)
    (set! unsigned.nonce (random-bytes nonce-length))
    (let* ((privk (cap.get-principal unsigned.issuer))
           (data  (token-signing-bytes unsigned))
           (sig   (digest-sign! privk data)))
      (set! token.nonce unsigned.nonce)
      (set! token.signature sig))))

;; roots are absolute trust anchors.
;; returns true if the token has the root as an issuer,
;; either immediate or at its chain
;; Requires a verified, acyclic canonical chain and a canonical root DID.
(def (token-rooted-at? (token : Token)
                       (did   : :string)
                       (ctx   : CapabilityContext))
  => :boolean
  (let loop ((token token :- Token))
    => :boolean
    (cond
      ((equal? token.issuer did))
     (token.chain => loop)
     (else #f))))

;; anchors confer partial trust for some capability.
;; true if the token or its chain has the anchor's
;; issuer and audience with the proper narrowing
;; of capabilities.
;; Requires an already verified, acyclic chain and canonical anchor identities.
;; The expiration bound applies to
;; the submitted token; matching issuer/audience capabilities are type-independent.
(def (token-anchored-at? (token  : Token)
                         (anchor : Token)
                         (ctx    : CapabilityContext))
  => :boolean
  (and (<= token.expire anchor.expire)
       (let loop ((token token :- Token))
         => :boolean
         (cond
           ((and (equal? token.issuer anchor.issuer)
                 (equal? token.audience anchor.audience)
                 (subject-includes? anchor.subject token.subject)
                 (capability-includes? anchor.protocol token.protocol)
                (group-capability-includes? anchor.group token.group))
           #t)
          (token.chain => loop)
          (else #f)))))

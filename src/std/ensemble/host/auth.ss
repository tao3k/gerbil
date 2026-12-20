;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Envelope credential preparation and receiving Host authorization
(import :std/actor/message
        :std/error
        :std/time/time
        (only-in ../auth AuthorizationRequired)
        ../network/error
        ../ucan/interface
        ../ucan/ext
        ../ucan/cap)
(export prepare-envelope-auth!
        verify-envelope-auth!
        check-envelope-auth)

(defrule (raise-envelope-authorization where message target protocol expire)
  (raise/context (AuthorizationFailure message target: target protocol: protocol expire: expire)
                 where: where))

;; Admission has already selected the lifetime. Never replace or shorten it here.
(def (envelope-auth-expiration (envelope : Envelope))
  => :integer
  (unless (and envelope.expire (> envelope.expire (current-time-seconds)))
    (raise-envelope-authorization envelope-auth-expiration "missing or expired envelope lifetime"
                                  (Handle-host envelope.dest) envelope.protocol envelope.expire))
  (:- envelope.expire :integer))

;; An INVOKE is the selected leaf operation, not a delegation capability. Like
;; Network invocation leaves, its protocol and concrete audience must match exactly.
(def (envelope-invocation-matches? (token    : Token)
                                  (issuer   : :string)
                                  (audience : :string)
                                  (protocol : :string)
                                  (expire   : :integer))
  => :boolean
  (and (fx= token.type INVOKE)
       (not token.group)
       (equal? token.protocol protocol)
       (>= token.expire expire)
        (equal? token.issuer issuer)
        (equal? token.audience audience)))

;; Reply grants convey delegation, not invocation permission at this receiver.
;; Validate the chain, not this context's input trust: the eventual reply receiver
;; owns that trust decision. Explicit grants are borrowed without rewriting them.
(def (check-envelope-reply-grant (ctx      : CapabilityContext)
                                (reply    : Continue)
                                (audience : :string)
                                (subject  : :string)
                                (expire   : :integer))
  => :void
  (unless (Token? reply.auth)
    (raise-envelope-authorization check-envelope-reply-grant "expected continuation delegation token"
                                    audience reply.protocol expire))
  (using (token reply.auth :- Token)
    (unless (and (fx= token.type DELEGATE)
                 (not token.group)
                 (equal? token.audience audience)
                 (equal? token.subject subject)
                 (capability-includes? token.protocol reply.protocol)
                 (>= token.expire expire)
                 (!VerificationOK? (verify-token token ctx)))
      (raise-envelope-authorization check-envelope-reply-grant "invalid continuation delegation"
                                    audience reply.protocol expire))))

;; Called after source normalization/registration and lifetime selection, before
;; codec serialization. Mutates moved wrappers, never tokens or context policy.
;; Host and Handle host identities are canonical; signed hints must verify as-is.
(def (prepare-envelope-auth! (ctx      : CapabilityContext)
                            (host     : :string)
                            (envelope : Envelope))
  => :void
  (using ((source envelope.source : Handle)
          (dest envelope.dest : Handle))
    (let* ((target dest.host)
           (expire (envelope-auth-expiration envelope))
           (hint (and envelope.auth (Auth-auth envelope.auth))))
      (unless (equal? source.host host)
        (raise-envelope-authorization prepare-envelope-auth! "outgoing source is not this Host"
                                              target envelope.protocol expire))
      (let* ((tokens
              (cond
               ((not hint)
                (ctx.provide-invoke! host target envelope.protocol expire))
               ((Token? hint)
                (using (hint :- Token)
                  (cond
                   ((fx= hint.type DELEGATE)
                    ;; invoke! clamps; reject insufficient lifetime before calling it.
                    (when (< hint.expire expire)
                      (raise-envelope-authorization prepare-envelope-auth! "delegation cannot cover envelope lifetime"
                                              target envelope.protocol expire))
                    [(ctx.invoke! hint host target envelope.protocol expire: expire)])
                   ((fx= hint.type INVOKE)
                     (unless (and (envelope-invocation-matches? hint host target envelope.protocol expire)
                                 (!VerificationOK? (verify-token hint ctx)))
                      (raise-envelope-authorization prepare-envelope-auth! "invalid explicit invocation"
                                              target envelope.protocol expire))
                    [hint])
                   (else
                    (raise-envelope-authorization prepare-envelope-auth! "unsupported authorization token kind"
                                              target envelope.protocol expire)))))
               (else
                (raise-contract-violation prepare-envelope-auth! "expected false or a single authorization token"))))
             (grant
              (and envelope.continue
                   (using (reply envelope.continue :- Continue)
                     (if reply.auth
                       (begin
                         (check-envelope-reply-grant ctx reply target host expire)
                         reply.auth)
                       (ctx.grant! DELEGATE host target reply.protocol expire subject: host))))))
        (if envelope.auth
          (using (auth envelope.auth :- Auth)
            (set! auth.auth tokens))
          (set! envelope.auth (Auth auth: tokens)))
        (when envelope.continue
          (using (reply envelope.continue :- Continue)
            (set! reply.auth grant)))))))

;; Called only after codec verification with the authenticated peer's public key.
;; Codec checks establish canonical Handle endpoints, Auth, nonce and a nonempty Token list.
;; Recheck expiration because signature/decoding work consumes the same lifetime.
(def (verify-envelope-auth! (ctx      : CapabilityContext)
                           (host     : :string)
                           (peer     : :string)
                           (envelope : Envelope))
  => :void
  (cond ((check-envelope-auth ctx host peer envelope) => raise))
  (void))

;; Return a refusal only after verifying the return grant. Exceptions raised by
;; a context or by malformed credentials cannot authorize an error reply.
(def (check-envelope-auth (ctx      : CapabilityContext)
                          (host     : :string)
                          (peer     : :string)
                          (envelope : Envelope))
  => :t
  (using ((source envelope.source :- Handle)
          (dest envelope.dest :- Handle)
          (auth envelope.auth :- Auth))
    (let (expire (envelope-auth-expiration envelope))
      (unless (equal? source.host peer)
        (raise-envelope-authorization verify-envelope-auth! "source Host differs from authenticated peer"
                                    host envelope.protocol expire))
      (unless (equal? dest.host host)
        (raise-envelope-authorization verify-envelope-auth! "destination is not this Host"
                                    host envelope.protocol expire))
      (let (untrusted? #f)
        (let (authorized?
              (ormap (lambda ((token :- Token))
                       (and (envelope-invocation-matches? token peer host envelope.protocol expire)
                            (let (result (ctx.verify token))
                              (when (eq? result !AnchorVerificationError)
                                (set! untrusted? #t))
                              (!VerificationOK? result))))
                     (:- auth.auth :list)))
          (unless (or authorized? (and untrusted? envelope.continue))
            (raise-envelope-authorization verify-envelope-auth! "no trusted invocation authorizes envelope"
                                    host envelope.protocol expire))
          (when envelope.continue
            (check-envelope-reply-grant ctx envelope.continue host peer expire))
          (and (not authorized?)
               (AuthorizationRequired "untrusted invocation" host envelope.protocol expire)))))))

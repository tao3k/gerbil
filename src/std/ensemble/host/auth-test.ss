;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Envelope authorization with real isolated trust policies
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/actor/message
          :std/crypto/pkey
          :std/io
          :std/time/time
          :std/encoding/multibase
          (only-in ../auth AuthorizationRequired? AuthorizationError-target
                   AuthorizationError-protocol AuthorizationError-expire)
          ../keystore/interface
          ../keystore/memory
          ../network/error
          ../ucan/interface
          ../ucan/context
          ../ucan/ext
          ../ucan/cap
          ../ucan/util
          ./codec
          ./auth)
  (export auth-test)

  ;; Open before generating keys, avoiding implicit roots from the shared fixture
  ;; keystore. Each context gets only its own Host root; other trust is explicit.
  (def (with-auth-contexts (proc : :procedure))
    => :void
    (using (store (make-memory-keystore #u8(1 2 3)) : Keystore)
      (unwind-protect
        (using (ca (open-capability-context ":memory:" store) : CapabilityContext)
          (unwind-protect
            (using (cb (open-capability-context ":memory:" store) : CapabilityContext)
              (unwind-protect
                (using (cc (open-capability-context ":memory:" store) : CapabilityContext)
                  (unwind-protect
                    (let ((a (store.generate-key!)) (b (store.generate-key!))
                          (c (store.generate-key!)) (root (store.generate-key!)))
                      (ca.add-root! a)
                      (cb.add-root! b)
                      (cc.add-root! c)
                      (proc ca cb cc a b c root (+ (current-time-seconds) 3600)))
                    (cc.close)))
                (cb.close)))
            (ca.close)))
        (store.close))))

  (def (auth-envelope (source : :string)
                     (dest   : :string)
                     (expire : :integer)
                     (hint   : :t := #f))
    => Envelope
    (Envelope source: (Handle source "source-alias") dest: (Handle dest "target-alias")
              message: 'request protocol: "/request/read" expire: expire
              auth: (Auth auth: hint nonce: (make-u8vector 16))))

  (def (auth-did-alias (did : :string))
    => :string
    (string-append "did:key:"
                   (multibase-encode multibase-base58-btc
                                     (multibase-decode (substring did 8 (string-length did))))))

  (def auth-test
    (test-suite "Host envelope authorization"
      (test-case "two servers trust the same root but only the named server accepts its grant"
        (with-auth-contexts
         (lambda ((ctx : CapabilityContext) (dev : CapabilityContext) (site : CapabilityContext)
                  laptop dev-did site-did root expiry)
           (dev.add-root! root)
           (site.add-root! root)
           (using ((fare-key (generate-ed25519-key) : PrivKey))
             (unwind-protect!
               (let* ((fare (ctx.add-principal! fare-key))
                      (grant (ctx.grant! DELEGATE root fare "/request" expiry subject: site-did))
                      (device (ctx.delegate! grant DELEGATE fare laptop "/request/read" expire: expiry)))
                 (ctx.add-output-anchor! device)
                 (let ((allowed (auth-envelope laptop site-did expiry))
                       (denied (auth-envelope laptop dev-did expiry)))
                   (prepare-envelope-auth! ctx laptop allowed)
                   (prepare-envelope-auth! ctx laptop denied)
                   (check (verify-envelope-auth! site site-did laptop allowed) => (void))
                   (check (length (Auth-auth (Envelope-auth denied))) => 1)
                   (check-exception (verify-envelope-auth! dev dev-did laptop denied) AuthorizationFailure?)
                   (check (site.input-anchors true) => [])
                   (check (dev.input-anchors true) => [])))
               (foreign-release! fare-key.key))))))

      (test-case "default credentials and reply grant round trip through codec"
        (with-auth-contexts
         (lambda ((ca : CapabilityContext) (cb : CapabilityContext) cc a b c root expiry)
           (def request (auth-envelope a b expiry))
           (set! (Envelope-auth request) #f)
           (set! (Envelope-continue request) (Continue protocol: "/reply"))
           (prepare-envelope-auth! ca a request)
           (check (length (Auth-auth (Envelope-auth request))) => 1)
           (check (Token-expire (car (Auth-auth (Envelope-auth request)))) => expiry)
           (def grant (Continue-auth (Envelope-continue request)))
           (check (Token-type grant) => DELEGATE)
           (check (Token-issuer grant) => a)
           (check (Token-audience grant) => b)
           (check (Token-subject grant) => a)
           (check (Token-protocol grant) => "/reply")
           (check (Token-expire grant) => expiry)
           (check (ca.output-anchors true) => [])
           (check (cb.roots) => [b])
           (cb.add-root! a)
           (using ((sink (open-buffered-writer #f) : BufferedWriter)
                   (output (open-message-writer sink 8192) : MessageWriter))
             (unwind-protect
               (begin
                 (encode-envelope-frame! output request (ca.get-principal a))
                 (output.flush)
                 (using (input (open-message-reader (open-buffered-reader (get-memory-output-u8vector sink)) 8192)
                               : MessageReader)
                   (unwind-protect
                     (let (received (decode-envelope-frame input (cb.public-key a)))
                       (check (verify-envelope-auth! cb b a received) => (void))
                       (check (Handle-actor (Envelope-source received)) => "source-alias"))
                     (input.close))))
               (output.close)))
           (def reply (auth-envelope b a expiry grant))
           (set! (Envelope-protocol reply) "/reply")
           (prepare-envelope-auth! cb b reply)
           (check (verify-envelope-auth! ca a b reply) => (void))
           (check (eq? (Token-chain (car (Auth-auth (Envelope-auth reply)))) grant) => #t)
           (check (Envelope-continue reply) => #f))))

      (test-case "output alternatives select trusted chain, not the untrusted direct grant"
        (with-auth-contexts
         (lambda ((ca : CapabilityContext) (cb : CapabilityContext) cc a b c root expiry)
           (def anchor (ca.grant! DELEGATE root a "/request" expiry))
           (ca.add-output-anchor! anchor)
           (ca.add-output-anchor! (ca.grant! DELEGATE root a "/request" (- expiry 1)))
           (ca.add-output-anchor! (ca.grant! DELEGATE root a "/other" expiry))
           (cb.add-root! root)
           (def request (auth-envelope a b expiry))
           (prepare-envelope-auth! ca a request)
           (def tokens (Auth-auth (Envelope-auth request)))
           (check (length tokens) => 2)
           (check (!VerificationOK? (cb.verify (car tokens))) => #f)
           (check (!VerificationOK? (cb.verify (cadr tokens))) => #t)
           (check (verify-envelope-auth! cb b a request) => (void))
           (check (Token-expire (cadr tokens)) => expiry)
           (check (marshal-token (Token-chain (cadr tokens))) => (marshal-token anchor)))))

      (test-case "explicit delegation preserves parent and refuses lifetime clamping"
        (with-auth-contexts
         (lambda ((ca : CapabilityContext) (cb : CapabilityContext) cc a b c root expiry)
           (def parent (ca.grant! DELEGATE root a "/request" expiry))
           (def before (marshal-token parent))
           (def request (auth-envelope a b expiry parent))
           (prepare-envelope-auth! ca a request)
           (check (length (Auth-auth (Envelope-auth request))) => 1)
           (check (eq? (Token-chain (car (Auth-auth (Envelope-auth request)))) parent) => #t)
           (check (marshal-token parent) => before)
           (check (Envelope-expire request) => expiry)
           (def short (ca.grant! DELEGATE root a "/request" (- expiry 1)))
           (def rejected (auth-envelope a b expiry short))
           (check-exception (prepare-envelope-auth! ca a rejected) AuthorizationFailure?)
           (check (eq? (Auth-auth (Envelope-auth rejected)) short) => #t)
           (check (Envelope-expire rejected) => expiry)
           (for-each
            (lambda (parent)
              (check-exception (prepare-envelope-auth! ca a (auth-envelope a b expiry parent))
                               ContractViolation?))
            [(ca.grant! DELEGATE root c "/request" expiry)
             (ca.grant! DELEGATE root a "/other" expiry)
             (ca.grant! DELEGATE root a "/request" expiry group: "/group")]))))

      (test-case "explicit invocation is reused without fallback or mutation"
        (with-auth-contexts
         (lambda ((ca : CapabilityContext) cb cc a b c root expiry)
           (def good (ca.grant! INVOKE a b "/request/read" expiry))
           (def before (marshal-token good))
           (def request (auth-envelope a b expiry good))
           (prepare-envelope-auth! ca a request)
           (check (eq? (car (Auth-auth (Envelope-auth request))) good) => #t)
           (check (marshal-token good) => before)
           ;; Default issuance could succeed; explicit failures must not use it.
           (for-each
            (lambda (hint)
              (check-exception (prepare-envelope-auth! ca a (auth-envelope a b expiry hint))
                               AuthorizationFailure?))
            [(ca.grant! INVOKE c b "/request/read" expiry)
             (ca.grant! INVOKE a c "/request/read" expiry)
             (ca.grant! INVOKE a "*" "/request/read" expiry)
             (ca.grant! INVOKE a b "/request" expiry)
             (ca.grant! INVOKE a b "/request/read" (- expiry 1))
             (ca.grant! INVOKE a b "/request/read" expiry group: "/group")
             (ca.grant! BROADCAST a b "/request/read" expiry)])
           (set! (Token-signature good) (make-u8vector 64))
           (check-exception (prepare-envelope-auth! ca a (auth-envelope a b expiry good)) AuthorizationFailure?)
           (for-each
            (lambda (hint)
              (check-exception (prepare-envelope-auth! ca a (auth-envelope a b expiry hint)) ContractViolation?))
            [[good] 'opaque]))))

      (test-case "explicit reply grants require coverage but not local input trust"
        (with-auth-contexts
         (lambda ((ca : CapabilityContext) (cb : CapabilityContext) cc a b c root expiry)
           (def grant (ca.grant! DELEGATE root b "/reply" expiry subject: a))
           (def before (marshal-token grant))
           (def request (auth-envelope a b expiry))
           (set! (Envelope-continue request) (Continue protocol: "/reply/read" auth: grant))
           (prepare-envelope-auth! ca a request)
           (check (eq? (Continue-auth (Envelope-continue request)) grant) => #t)
           (check (marshal-token grant) => before)
           (check (!VerificationOK? (ca.verify grant)) => #f)
           (cb.add-root! a)
           (check (verify-envelope-auth! cb b a request) => (void))
           (for-each
            (lambda (grant)
              (def bad (auth-envelope a b expiry))
              (set! (Envelope-continue bad) (Continue protocol: "/reply/read" auth: grant))
              (check-exception (prepare-envelope-auth! ca a bad) AuthorizationFailure?))
            [(ca.grant! DELEGATE a b "/reply" expiry)
             (ca.grant! DELEGATE a b "/reply" expiry subject: c)
             (ca.grant! DELEGATE a c "/reply" expiry subject: a)
             (ca.grant! DELEGATE a b "/request" expiry subject: a)
             (ca.grant! DELEGATE a b "/reply" (- expiry 1) subject: a)
             (ca.grant! INVOKE a b "/reply" expiry)])
           (set! (Token-signature grant) (make-u8vector 64))
           (check-exception (verify-envelope-auth! cb b a request) AuthorizationFailure?))))

      (test-case "reply authority can be delegated to a third Host"
        (with-auth-contexts
         (lambda ((ca : CapabilityContext) (cb : CapabilityContext) (cc : CapabilityContext) a b c root expiry)
           (def request (auth-envelope a b expiry))
           (set! (Envelope-continue request) (Continue protocol: "/reply"))
           (prepare-envelope-auth! ca a request)
           (def grant (Continue-auth (Envelope-continue request)))
           (def delegated (cb.delegate! grant DELEGATE b c "/reply" expire: expiry))
           (def reply (auth-envelope c a expiry delegated))
           (set! (Envelope-protocol reply) "/reply")
           (set! (Envelope-source reply) (Handle c "another-actor"))
           (prepare-envelope-auth! cc c reply)
           (check (verify-envelope-auth! ca a c reply) => (void))
           (check-exception (verify-envelope-auth! ca a b reply) AuthorizationFailure?)
           (set! (Envelope-protocol reply) "/request/read")
           (check-exception (verify-envelope-auth! ca a c reply) AuthorizationFailure?))))

      (test-case "receiving trust and authenticated endpoints are mandatory"
        (with-auth-contexts
         (lambda ((ca : CapabilityContext) (cb : CapabilityContext) cc a b c root expiry)
           (def request (auth-envelope a b expiry))
           (prepare-envelope-auth! ca a request)
           (check-exception (verify-envelope-auth! cb b a request) AuthorizationFailure?)
           (set! (Envelope-continue request) (Continue protocol: "/reply"))
           (set! (Envelope-auth request) #f)
           (prepare-envelope-auth! ca a request)
           (check-exception (verify-envelope-auth! cb b a request)
             (lambda (e)
               (and (AuthorizationRequired? e)
                    (equal? (AuthorizationError-target e) b)
                    (equal? (AuthorizationError-protocol e) "/request/read")
                    (= (AuthorizationError-expire e) expiry))))
           (cb.add-root! a)
           (check (verify-envelope-auth! cb b a request) => (void))
           (check-exception (verify-envelope-auth! cb b c request) AuthorizationFailure?)
           (check-exception (verify-envelope-auth! cb c a request) AuthorizationFailure?)
           (check-exception (prepare-envelope-auth! ca c (auth-envelope a b expiry)) AuthorizationFailure?)
           (set! (Envelope-dest request) (Handle c "forwarded"))
           (check-exception (verify-envelope-auth! cb b a request) AuthorizationFailure?))))

      (test-case "bad candidates do not defeat a later valid alternative"
        (with-auth-contexts
         (lambda ((ca : CapabilityContext) (cb : CapabilityContext) cc a b c root expiry)
           (cb.add-root! a)
           (def request (auth-envelope a b expiry))
           (prepare-envelope-auth! ca a request)
           (def good (car (Auth-auth (Envelope-auth request))))
           (def corrupt (ca.grant! INVOKE a b "/request/read" expiry))
           (set! (Token-signature corrupt) (make-u8vector 64))
           (def bad [(ca.grant! INVOKE a b "/other" expiry)
                     (ca.grant! INVOKE a b "/request/read" (- expiry 1))
                     (ca.grant! INVOKE c b "/request/read" expiry) corrupt])
           (set! (Auth-auth (Envelope-auth request)) (append bad [good]))
           (check (verify-envelope-auth! cb b a request) => (void))
           (set! (Auth-auth (Envelope-auth request)) bad)
           (check-exception (verify-envelope-auth! cb b a request) AuthorizationFailure?))))

      (test-case "noncanonical signed hints reject without rewriting tokens"
        (with-auth-contexts
         (lambda ((ca : CapabilityContext) (cb : CapabilityContext) cc a b c root expiry)
           (def az (auth-did-alias a))
           (def bz (auth-did-alias b))
           (def hint (Token type: INVOKE issuer: az audience: bz protocol: "/request/read" expire: expiry))
            (set! (Token-nonce hint) (make-u8vector 16 1))
            (set! (Token-signature hint)
              (digest-sign! (ca.get-principal a) (marshal-token hint)))
            (def before (marshal-token hint))
            (def request (auth-envelope a b expiry hint))
            (check-exception (prepare-envelope-auth! ca a request) AuthorizationFailure?)
            (cb.add-root! a)
            (set! (Auth-auth (Envelope-auth request)) [hint])
            (check-exception (verify-envelope-auth! cb b a request) AuthorizationFailure?)
           (check (marshal-token hint) => before))))

      (test-case "missing or expired lifetime is never supplied or refreshed"
        (with-auth-contexts
         (lambda ((ca : CapabilityContext) (cb : CapabilityContext) cc a b c root expiry)
           (for-each
            (lambda (expire)
              (def request (auth-envelope a b expiry))
              (set! (Envelope-expire request) expire)
              (check-exception (prepare-envelope-auth! ca a request) AuthorizationFailure?)
              (check (Envelope-expire request) => expire))
            [#f 0])
           (def request (auth-envelope a b expiry))
           (prepare-envelope-auth! ca a request)
           (set! (Envelope-expire request) 0)
           (check-exception (verify-envelope-auth! cb b a request) AuthorizationFailure?))))

      (test-case "context exceptions including false propagate unchanged"
        (with-auth-contexts
         (lambda ((ca : CapabilityContext) cb cc a b c root expiry)
           (for-each
            (lambda (failure)
              (let (probe (new-instance CapabilityContext::t))
                (apply class-instance-init! probe
                       (list object: ca
                             normalize-did: (lambda ((ctx : CapabilityContext) did) (ctx.normalize-did did))
                             output-anchors: (lambda (_ predicate) (raise failure))
                             verify: (lambda (_ token) (raise failure))))
                (using (probe (: probe CapabilityContext) :- CapabilityContext)
                  (check-exception (prepare-envelope-auth! probe a (auth-envelope a b expiry))
                                   (lambda (e) (eq? e failure)))
                  (let (request (auth-envelope a b expiry))
                    (prepare-envelope-auth! ca a request)
                    (check-exception (verify-envelope-auth! probe b a request)
                                     (lambda (e) (eq? e failure)))))))
            [#f (IOError "context fault")]))))))))

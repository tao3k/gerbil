;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; On-demand authority for outgoing Ensemble operations.
(import :std/error
        :std/interface
        (only-in :std/log deflogger)
        ./ucan/interface
        (only-in ./ucan/cap capability-includes? subject-includes?))
(export (interface-out AuthAgent)
        current-ensemble-auth-agent
        current-ensemble-auth-context
        request-authorization!
        with-agent-authorization
        (struct-out AuthorizationError AuthorizationRequired))

(deflogger log name: "/ensemble/auth")

;; Some failures precede peer identification or selection of a lease. Only a
;; definitive pre-dispatch refusal can be repaired by supplying a new grant.
(deferror-class AuthorizationError
  ((target   :? :string := #f)
   (protocol :? :string := #f)
   (expire   :? :integer := #f)))
(deferror-class (AuthorizationRequired AuthorizationError) () #f
  (lambda (self message (target : :string) (protocol : :string) (expire : :integer))
    (Error:::init! self message target: target protocol: protocol expire: expire)))

;; The peer identifies the operation that triggered the request. The returned
;; delegations name the local identity as audience and can have different roots.
(interface AuthAgent
  (authorize (identity : :string) (request : AuthorizationRequired))
  => :list)

(def current-ensemble-auth-agent
  (make-parameter #f (lambda ((agent :? AuthAgent)) agent)))

;; Bind at the outer user operation. In-process agents can inspect the object;
;; the profile agent sends its printable representation to the approval UI.
(def current-ensemble-auth-context (make-parameter #f))

(def (request-authorization! (ctx : CapabilityContext) (identity : :string)
                             (request : AuthorizationRequired))
  => :boolean
  (using (agent (current-ensemble-auth-agent) :? AuthAgent)
    (and agent
         (let (tokens (agent.authorize identity request))
           (for-each
            (lambda ((token : Token))
              (unless (and (fx= token.type DELEGATE)
                           (subject-includes? token.subject request.target)
                           (or (equal? token.audience identity) (equal? token.audience "*")))
                (raise-contract-violation request-authorization! "unexpected authority grant")))
            tokens)
           ;; The context verifies each signed chain before installing it.
           (for-each (lambda ((token : Token)) (ctx.add-output-anchor! token)) tokens)
           (ormap (lambda ((token : Token))
                    (and (not token.group) (>= token.expire request.expire)
                         (capability-includes? token.protocol request.protocol)))
                  tokens)))))

;; Nested service calls and the agent itself can encounter further requirements.
;; Record each (target . protocol) before calling the agent, including on its
;; own recovery path. Expiration can change on every fresh request.
(def current-ensemble-auth-requests (make-parameter #f))

(def {R} (call-with-agent-authorization (ctx : CapabilityContext) (identity : :string)
                                        (operation : (Fn () R)))
  => (:- R)
  (def (attempt (requested : HashTable) (run : :procedure))
    (try (run)
         (catch (AuthorizationRequired? refusal)
           (using (refusal :- AuthorizationRequired)
             (hash-update! requested (cons refusal.target refusal.protocol)
               (lambda (seen?)
                 (when seen? (raise refusal))
                 #t)
               #f)
             (log.debug "Authorization required" target: refusal.target protocol: refusal.protocol
                        expire: refusal.expire exception: (exception->string refusal))
             (unless (attempt requested (lambda () (request-authorization! ctx identity refusal)))
               (raise refusal))
             (attempt requested run)))))

  (cond
   ((current-ensemble-auth-requests) => (cut attempt <> operation))
   (else
    (let (requested (make-hash-table lock: (make-mutex 'ensemble-auth-requests)))
      (parameterize ((current-ensemble-auth-requests requested))
        (try (attempt requested operation)
             (catch (AuthorizationError? terminal)
               (unless (fxzero? (hash-length requested))
                 (using (terminal :- AuthorizationError)
                   (log.warn "Authorization failed" target: terminal.target protocol: terminal.protocol
                             expire: terminal.expire exception: (exception->string terminal))))
               (raise terminal))))))))

(defrule (with-agent-authorization (context identity) body rest ...)
  (call-with-agent-authorization context identity (lambda () body rest ...)))

;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Local operator profile locations and foreground agent client.
(import :std/error
        :std/interface
        :std/io
        (only-in :std/format format)
        :std/net/address/types
        :std/time/duration
        :std/ensemble/config
        (only-in :std/ensemble/host/util positive-finite-real?)
        (only-in :std/ensemble/ucan/cap capability-includes?)
        :std/ensemble/ucan/did
        (only-in :std/ensemble/ucan/interface Token DELEGATE)
        :std/ensemble/ucan/util
        ./auth
        ./agent/proto)
(export profile-directory
        profile-console-directory
        agent-socket-path
        AgentDenied AgentDenied?
        agent-identity
        current-grant-duration
        with-grant-duration
        agent-authorize
        agent-import-grants!
        new-profile-auth-agent
        server-credential-name?
        call-with-agent-server-passphrase
        agent-new-keystore!
        agent-list-keystores
        agent-attach-keystore!
        agent-export-passphrases!
        agent-create-console!
        call-with-agent-unlock
        agent-forget!)

(def (agent-socket-path (name :~ ensemble-name? :- :string)
                        (home : :string := (profile-directory name)))
  => :string
  (let (runtime (getenv "XDG_RUNTIME_DIR" #f))
    (if (and runtime (not (string-empty? runtime)))
      (path-expand (string-append name ".sock") (path-expand "gerbil/ensemble" runtime))
      (path-expand "agent.sock" home))))

(deferror-class (AgentDenied AuthorizationError ContextError) ())

(def (agent-request (path    : :string)
                    (message : :list)
                    (reply   : :procedure)
                    (target :? :string := #f) (protocol :? :string := #f)
                    (expire :? :integer := #f))
  (check-agent-directory! path)
  (using (socket (unix-connect (UnixAddress path)) : StreamSocket)
    (unwind-protect
      (begin
        (write-agent-message socket message)
        (match (read-agent-message socket)
          (["ok" . result] (reply socket result))
          (["denied"] (raise (AgentDenied "operator denied the request"
                                          target: target protocol: protocol expire: expire)))
          (else (raise-io-error agent-request "agent request failed"))))
      (socket.close))))

;; Returns the public profile name and operator DID as two values.
(def (agent-identity (socket : :string))
  => :t
  (agent-request socket ["identity"]
    (lambda (_ reply)
      (match reply
        ([(? string? name) (? canonical-did? did)] (values name did))))))

;; Bind the lifetime, so every request in a script starts its own clock.
(def current-grant-duration
  (make-parameter 3600
    (lambda (value)
      (let (seconds (if (string? value) (string->duration value) value))
        (unless (positive-finite-real? seconds)
          (raise-bad-argument current-grant-duration "positive finite duration" value))
        seconds))))

(defrule (with-grant-duration duration body rest ...)
  (parameterize ((current-grant-duration duration)) body rest ...))

;; Returns direct and anchored delegations for approved scopes. An explicit Unix expiry
;; takes precedence over the dynamically scoped request duration.
(def (requested-grant-expiry)
  (ceiling (+ (exact (##current-time-point)) (exact (current-grant-duration)))))

(def (agent-authorize (socket    : :string)
                      (audience  :~ canonical-did? :- :string)
                      (protocols :~ (list-of? string?) :- :list)
                      (expiry    : :integer := (requested-grant-expiry))
                      peer: (peer :? :string := #f)
                      required: (required :? :integer := #f))
  => :list
  (agent-request socket
    (let (context (current-ensemble-auth-context))
      (if (or peer required context)
        ["authorize" audience protocols expiry peer required
         (and context (if (string? context) context (format "%s" context)))]
        ["authorize" audience protocols expiry]))
    (lambda (_ reply)
      (map base64->token reply))
    peer (and (pair? protocols) (null? (cdr protocols)) (car protocols)) (or required expiry)))

;; Import the grant file into the live profile context owned by the agent.
(def (agent-import-grants! (socket : :string) (encoded :~ (list-of? string?) :- :list)
                           (kind :~ (one-of require provide) := 'provide))
  => :void
  (agent-request socket ["import-grants" (symbol->string kind) encoded] (lambda _ (void))))

(defstruct profile-auth-agent
  ((socket :- :string))
  final: #t)

(def (new-profile-auth-agent (socket : :string))
  => AuthAgent
  (AuthAgent (profile-auth-agent socket)))

(def (profile-authorize (self : profile-auth-agent) (audience : :string)
                        (request : AuthorizationRequired))
  => :list
  (let* ((expiry (requested-grant-expiry))
         (tokens (agent-authorize self.socket audience [request.protocol] expiry
                                  peer: request.target required: request.expire)))
    (for-each
     (lambda ((token : Token))
       (unless (and (fx= token.type DELEGATE) (not token.group)
                    (equal? token.audience audience) (equal? token.subject request.target)
                    (capability-includes? token.protocol request.protocol)
                    (<= token.expire expiry))
         (raise-io-error profile-authorize "agent returned a grant outside the request")))
     tokens)
    tokens))

(implement AuthAgent profile-auth-agent
  (authorize __profile-authorize))

;; A profile-local server name can be qualified by slash-separated group names.
(def (server-credential-name? (name : :string))
  => :boolean
  (and (not (string-empty? name)) (not (string-suffix? "/" name))
       (andmap ensemble-name? (string-split name #\/))))

(def (call-with-agent-server-passphrase (socket  :  :string)
                                       (name    :~ server-credential-name? :- :string)
                                       (target  :  :string)
                                       (create? :  :boolean)
                                       (proc    :  :procedure))
  => :t
  (agent-request socket ["server-passphrase" name target create?]
    (lambda (peer _) (call-with-agent-frame peer proc))))

(def (agent-new-keystore! (socket : :string) (prefix : :string))
  => :void
  (agent-request socket ["new-keystore" prefix] (lambda _ (void))))

(def (agent-list-keystores (socket : :string))
  => :list
  (agent-request socket ["list-keystores"] (lambda (_ result) result)))

;; Archive and attachment passphrases are entered at the agent terminal.
(def (agent-attach-keystore! (socket : :string) (prefix : :string) (path : :string))
  => :void
  (agent-request socket ["attach-keystore" prefix (path-expand path)] (lambda _ (void))))

(def (agent-export-passphrases! (socket : :string) (prefix : :string) (path : :string))
  => :void
  (agent-request socket ["export-passphrases" prefix (path-expand path)] (lambda _ (void))))

;; Provision a console with a random credential in the operator keystore.
(def (agent-create-console! (socket : :string)
                            (name   :~ ensemble-name? :- :string))
  => (:- :string)
  (agent-request socket ["create-console" name]
    (lambda (_ reply)
      (match reply
        ([(? canonical-did? did)] did)))))

;; Only the callback may use the borrowed passphrase.
(def (call-with-agent-unlock (socket : :string)
                             (name   :~ ensemble-name? :- :string)
                             (proc   : :procedure))
  => :t
  (agent-request socket ["unlock" name]
    (lambda (peer _)
      (call-with-agent-frame peer proc))))

(def (agent-forget! (socket : :string)
                    (name   :~ ensemble-name? :- :string))
  => :void
  (agent-request socket ["forget" name] (lambda _ (void))))

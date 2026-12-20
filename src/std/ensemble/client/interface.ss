;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Client scope and authorization for Ensemble service requests
(import :std/actor
        :std/interface
        :std/io/interface/base
        (only-in ../auth AuthorizationRequired)
        (only-in ../ucan/did normalize-did)
        (only-in ../host/interface Host)
        ../host/proto)
(export (interface-out Client)
        current-ensemble-client
        with-request-authorization
        service-request)

(interface (Client Closer)
  (name)
  => :string
  (identity)
  => :string
  (directory)
  => :string
  (host)
  => Host
  (call-with-authorization (operation : :procedure))
  => :t
  ;; The caller owns this independent peer keepalive and must close it.
  (connect! (peer : :string))
  => Closer)

(def current-ensemble-client
  (make-parameter #f
    (lambda ((client :? Client)) client)))

;; ATTEMPT returns the envelope correlated with one service request.
(defrule (with-request-authorization (dest protocol) attempt)
  (let (peer dest)
    (using (client (current-ensemble-client) :? Client)
      (if (and client (Handle? peer) (not (string-empty? (Handle-host peer))))
        (client.call-with-authorization
         (lambda () (service-reply client peer protocol attempt)))
        (Envelope-message attempt)))))

(def (service-request (dest     :  Peer)
                      (message  :  :t)
                      (protocol :  :string)
                      timeout: (timeo : :real := default-reply-timeout)
                      expire: (expire :? :integer := #f))
  => :t
  (with-request-authorization (dest protocol)
    (->>> dest message protocol timeout: timeo expire: expire)))

;; Only the local transport or the authenticated destination Host can report a
;; refusal before dispatch. A service can return an error after side effects.
(def (service-reply (client   : Client)
                    (dest     : Handle)
                    (protocol : :string)
                    (reply    : Envelope))
  => :t
  (match* (reply.message reply.source reply.dest)
    (((? !TransportAuthorizationError? failure) (Handle local actor) (Handle recipient _))
     (using (cause (!TransportAuthorizationError-cause failure) : AuthorizationRequired)
       (when (and (equal? actor actor:/ensemble/host/root) (equal? local (client.identity))
                  (equal? local recipient) (equal? (normalize-did dest.host) cause.target))
         (raise cause))))
    (((!Error message code _) (Handle peer actor) (Handle local _))
     (when (and (equal? code actor-error-auth-required)
                reply.auth (not reply.continue) (equal? actor actor:/ensemble/host/root)
                (equal? local (client.identity)) (not (equal? peer local))
                (equal? peer (normalize-did dest.host)))
       (raise (AuthorizationRequired message peer protocol reply.expire))))
    (else (void)))
  reply.message)

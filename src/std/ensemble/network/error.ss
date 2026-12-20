;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Typed network resource and admission failures
(import :std/error
        (only-in ../auth AuthorizationError AuthorizationRequired)
        ./wire)
(export ResourceLimitExceeded
        ResourceLimitExceeded?
        raise-resource-limit-exceeded
        AuthorizationFailure
        AuthorizationFailure?
        AuthorizationFailure-reason
        AdmissionRefused
        AdmissionRefused?
        AdmissionRefused-reason
        EstablishmentError
        EstablishmentError?
        EstablishmentError-code
        EstablishmentError-cause
        EstablishmentTimeout
        EstablishmentTimeout?
        raise-establishment-error
        raise-establishment-timeout
        network-rejection-error
        peer-authorization-error)

(deferror-class (ResourceLimitExceeded IOError) ())

(defraise/context (raise-resource-limit-exceeded where message irritants ...)
  (ResourceLimitExceeded message irritants: [irritants ...]))

;; Origin, not a retry decision: connect/resolve/tls identify transport setup;
;; timeout identifies an establishment deadline or timed-out setup IO. Only the
;; audited source boundary creates these errors. Context/callback errors remain
;; unchanged, even when they have the same type as a transport failure.
;; defraise/context supplies the usual message and contextual irritants. Named
;; details initialize the slots without changing that constructor convention.
(deferror-class (EstablishmentError IOError)
  ((code : :symbol)
   (cause : :t))
  #f
  (lambda (self message . args)
    (apply Error:::init! self message args)
    (let* ((irritants (Error-irritants self))
           (details (if (pair? irritants) (cdr irritants) [])))
      (set! self.code (pgetq code: details 'unknown))
      (set! self.cause (pgetq cause: details)))))

(deferror-class (EstablishmentTimeout EstablishmentError Timeout) ()
  #f
  (lambda (self message . args)
    (apply Error:::init! self message args)
    (set! self.code 'timeout)
    (let* ((irritants (Error-irritants self))
           (details (if (pair? irritants) (cdr irritants) [])))
      (set! self.cause (pgetq cause: details)))))

(defraise/context (raise-establishment-error where code cause)
  (EstablishmentError "Network establishment failed" irritants: [code: code cause: cause]))

(defraise/context (raise-establishment-timeout where cause)
  (EstablishmentTimeout "Network establishment timed out" irritants: [cause: cause]))

;; Preserve machine-readable rejection reasons independently of diagnostic text.
;; A non-wire authorization failure (for example TLS identity) may omit reason.
(deferror-class (AuthorizationFailure AuthorizationError IOError)
  ((reason :? :fixnum := #f)))

;; Preserve network reason codes for existing handlers while marking an
;; authenticated rejection of our offer before the operation was admitted.
(deferror-class (NetworkAuthorizationRequired AuthorizationRequired AuthorizationFailure) ())

(def (peer-authorization-error (where : :t) (message : :string) (reason : :fixnum)
                               (target : :string) (protocol : :string) (expire : :integer))
  => Error
  (if (or (fx= reason reason-auth-failed) (fx= reason reason-lifetime))
    (NetworkAuthorizationRequired message where: where reason: reason target: target
                                  protocol: protocol expire: expire irritants: [reason: reason target])
    (network-rejection-error where message reason [target])))

(deferror-class (AdmissionRefused IOError)
  ((reason :? :fixnum := #f))
  #f
  (lambda (self message
                reason: (reason :? :fixnum := #f)
                where: (where #f)
                irritants: (irritants []))
    (Error:::init! self message where: where irritants: irritants)
    (set! self.reason reason)))

;; Translate a protocol rejection, never an exception raised by application code.
;; Keep the wire reason in diagnostics for types without a dedicated reason slot.
(def (network-rejection-error (where     : :t)
                              (message   : :string)
                              (reason    : :fixnum)
                              (irritants : :list := []))
  => Error
  (let (details (cons reason: (cons reason irritants)))
    (cond
     ((or (fx= reason reason-auth-failed) (fx= reason reason-no-credentials)
          (fx= reason reason-lifetime) (fx= reason reason-headroom))
      (AuthorizationFailure message reason: reason where: where irritants: details))
     ((fx= reason reason-refused)
      (AdmissionRefused message reason: reason where: where irritants: details))
     ((fx= reason reason-limit)
      (ResourceLimitExceeded message where: where irritants: details))
     ((fx= reason reason-timeout)
      (Timeout message where: where irritants: details))
     ((or (fx= reason reason-closed) (fx= reason reason-cancelled) (fx= reason reason-duplicate))
      (Closed message where: where irritants: details))
     (else
      (IOError message where: where irritants: details)))))

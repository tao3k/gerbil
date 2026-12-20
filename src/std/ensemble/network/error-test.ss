;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Network failure classification and contextual diagnostics
(import :std/test
        :std/error
        (only-in ../network
                 ResourceLimitExceeded ResourceLimitExceeded?
                  AuthorizationFailure AuthorizationFailure? AuthorizationFailure-reason
                  AdmissionRefused AdmissionRefused? AdmissionRefused-reason
                  EstablishmentError EstablishmentError? EstablishmentError-code EstablishmentError-cause
                  EstablishmentTimeout EstablishmentTimeout?)
        (only-in ./error raise-resource-limit-exceeded network-rejection-error
                 raise-establishment-error raise-establishment-timeout)
        ./wire
        ./config
        ./renewal)
(export network-error-test)

(def network-error-test
  (test-suite "Network classified errors"
    (test-case "establishment raisers preserve code, cause identity and source context"
      (for-each
       (lambda (cause)
         (for-each
          (lambda (code)
            (let (failure (with-catch identity
                           (lambda () (raise-establishment-error establishment-test code cause))))
              (check failure ? EstablishmentError?)
              (check failure ? IOError?)
              (check (EstablishmentTimeout? failure) => #f)
              (check (Timeout? failure) => #f)
              (check (EstablishmentError-code failure) => code)
              (check-eq? (EstablishmentError-cause failure) cause)
              (check (Error-message failure) => "Network establishment failed")
              (check (Error-irritants failure) => ['establishment-test code: code cause: cause])
              (check (Error-where failure) ? string?)))
          '(connect resolve tls))
         (let (failure (with-catch identity
                        (lambda () (raise-establishment-timeout establishment-test cause))))
           (check failure ? EstablishmentError?)
           (check failure ? EstablishmentTimeout?)
           (check failure ? Timeout?)
           (check (EstablishmentError-code failure) => 'timeout)
           (check-eq? (EstablishmentError-cause failure) cause)
           (check (Error-irritants failure) => ['establishment-test cause: cause])
           (check (Error-where failure) ? string?)))
       [(Timeout "original") #f]))
    (test-case "direct message-first constructors retain contextual and named irritants"
      (let* ((cause (Timeout "original"))
             (failure (EstablishmentError "explicit transport message" irritants: ['construction-test code: 'connect cause: cause]))
             (timeout (EstablishmentTimeout "explicit timeout message" irritants: ['construction-test cause: cause])))
        (check (Error-message failure) => "explicit transport message")
        (check (EstablishmentError-code failure) => 'connect)
        (check-eq? (EstablishmentError-cause failure) cause)
        (check (Error-message timeout) => "explicit timeout message")
        (check-eq? (EstablishmentError-cause timeout) cause)
        (check (EstablishmentError-code (EstablishmentError "unclassified" irritants: '(construction-test))) => 'unknown)))
    (test-case "direct constructors default code and cause without irritants"
      (for-each
       (lambda (failure)
         (check (EstablishmentError-code failure) => 'unknown)
         (check (EstablishmentError-cause failure) => #f))
       [(EstablishmentError "no irritants")
        (EstablishmentError "empty irritants" irritants: [])])
      (for-each
       (lambda (failure)
         (check (EstablishmentError-code failure) => 'timeout)
         (check (EstablishmentError-cause failure) => #f))
       [(EstablishmentTimeout "no irritants")
        (EstablishmentTimeout "empty irritants" irritants: [])]))
    (test-case "unclassified and wire errors do not acquire establishment provenance"
      (for-each
       (lambda (cause) (check (EstablishmentError? cause) => #f))
       [(Timeout "context") (Closed "unrelated") (IOError "unknown") #f
        (ResourceLimitExceeded "capacity") (AdmissionRefused "policy")
        (AuthorizationFailure "authority")
        (network-rejection-error 'rejection-test "remote deadline" reason-timeout)]))
    (test-case "authorization and refusal are distinct public IO errors"
      (let ((auth (AuthorizationFailure "credentials" reason: reason-auth-failed))
            (refused (AdmissionRefused "policy" reason: reason-refused)))
        (check (AuthorizationFailure? auth) => #t)
        (check (AdmissionRefused? auth) => #f)
        (check (AuthorizationFailure-reason auth) => reason-auth-failed)
        (check (AdmissionRefused? refused) => #t)
        (check (AuthorizationFailure? refused) => #f)
        (check (AdmissionRefused-reason refused) => reason-refused)
        (for-each
         (lambda (failure)
           (check (IOError? failure) => #t)
           (check (Error? failure) => #t)
           (check (Closed? failure) => #f)
           (check (ResourceLimitExceeded? failure) => #f))
         [auth refused]))
      (check (AuthorizationFailure-reason (AuthorizationFailure "identity")) => #f)
      (check (AdmissionRefused-reason (AdmissionRefused "policy")) => #f))
    (test-case "authorization wire reasons remain inspectable"
      (for-each
       (lambda (reason)
         (let (failure (network-rejection-error 'rejection-test "credentials" reason ['peer]))
           (check (AuthorizationFailure? failure) => #t)
           (check (AuthorizationFailure-reason failure) => reason)
           (check (Error-message failure) => "credentials")
           (check (Error-where failure) => 'rejection-test)
           (check (Error-irritants failure) => [reason: reason 'peer])))
       [reason-auth-failed reason-no-credentials reason-lifetime reason-headroom]))
    (test-case "non-authorization rejections retain their distinct classifications"
      (let (failure (network-rejection-error 'rejection-test "policy" reason-refused))
        (check (AdmissionRefused? failure) => #t)
        (check (AdmissionRefused-reason failure) => reason-refused))
      (check (network-rejection-error 'rejection-test "capacity" reason-limit) ? ResourceLimitExceeded?)
      (check (network-rejection-error 'rejection-test "deadline" reason-timeout) ? Timeout?)
      (for-each
       (lambda (reason)
         (check (network-rejection-error 'rejection-test "closed" reason) ? Closed?))
       [reason-closed reason-cancelled reason-duplicate])
      (for-each
       (lambda (reason)
         (let (failure (network-rejection-error 'rejection-test "protocol" reason))
           (check (IOError? failure) => #t)
           (check (AuthorizationFailure? failure) => #f)
           (check (AdmissionRefused? failure) => #f)
           (check (Closed? failure) => #f)
           (check (Error-irritants failure) => [reason: reason])))
       [reason-version reason-protocol reason-internal 65535]))
    (test-case "public resource exception inherits IOError, not closed state"
      (let (failure (ResourceLimitExceeded "capacity"))
        (check (ResourceLimitExceeded? failure) => #t)
        (check (IOError? failure) => #t)
        (check (Error? failure) => #t)
        (check (Closed? failure) => #f))
      (check (ResourceLimitExceeded? (IOError "invalid data")) => #f)
      (check (ResourceLimitExceeded? (Closed "closed")) => #f)
      (check (ResourceLimitExceeded? #f) => #f))
    (test-case "raising macro retains context, message and irritants"
      (let (failure (with-catch identity
                     (lambda ()
                       (raise-resource-limit-exceeded resource-test "capacity" 2))))
        (check (ResourceLimitExceeded? failure) => #t)
        (check (IOError? failure) => #t)
        (check (Error-message failure) => "capacity")
        (check (Error-irritants failure) => '(resource-test 2))
        (check (string? (Error-where failure)) => #t)))
    (test-case "protected renewal capacity has a resource-specific failure"
      (check-exception
        (renewal-check-capacity! (ConnectionLimits pending-control-frames: 3))
        ResourceLimitExceeded?))))

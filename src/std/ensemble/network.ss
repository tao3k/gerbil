;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Public ensemble networks, connections and authorized streams
(import ./network/interface
        ./network/snapshot
        ./network/config
        (only-in ./network/error
                 ResourceLimitExceeded
                 ResourceLimitExceeded?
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
                 EstablishmentTimeout?)
        (only-in ./network/auth
                 proto:/network/connect
                 proto:/network/connect/v0)
        (only-in ./network/network new-network))
(export (import: ./network/interface)
        (import: ./network/snapshot)
        (import: ./network/config)
        ResourceLimitExceeded
        ResourceLimitExceeded?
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
        proto:/network/connect
        proto:/network/connect/v0
        new-network)

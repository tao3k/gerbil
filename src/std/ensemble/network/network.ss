;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Network orchestration and establishment election facade
(import ./network/owner
        ./network/types
        ./network/setup
        ./network/accept
        ./network/supervisor)
(export new-network
        (struct-out NetworkOwner
                    NetworkOutgoing
                    NetworkReservation)
        make-network-owner
        network-outgoing!
        network-finish-outgoing!
        network-reserve!
        network-identify!
        network-attach!
        network-ready!
        network-claim-opening!
        network-commit!
        network-retire!
        network-shutdown!)

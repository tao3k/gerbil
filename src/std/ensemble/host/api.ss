;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Public ensemble Host API
(import ./interface
        ./config
        ./proto
        ./publisher/interface
        ./supervisor/interface
        ./host)
(export (import: ./interface)
        (import: ./supervisor/interface)
        (import: ./config)
        (import: ./proto)
        actor:/ensemble/publisher
        proto:/ensemble/publisher/control
        (struct-out PublisherConfig
                    !SetAnnouncement
                    !SetRegistries
                    !SetRegistryAddresses
                    !GetRegistryAddresses
                    !GetPublication
                    !PublicationState
                    !RegistryAddressesResult)
        normalize-publisher-config
        new-host
        call-with-host)

;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Capability administration public API
(import ./cap/interface
        ./cap/client
        ./cap/service)
(export (import: ./cap/interface)
        new-cap-client
        new-cap-params)

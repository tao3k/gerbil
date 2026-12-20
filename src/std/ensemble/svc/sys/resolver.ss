;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Resolver administration public API
(import ./resolver/interface
        ./resolver/client
        ./resolver/service)
(export (import: ./resolver/interface)
        new-resolver-client
        new-resolver-params)

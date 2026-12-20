;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Public resolver API
(import ./interface
        ./proto
        (only-in ./util normalize-resolver-config)
        (only-in ./resolver new-resolver))
(export (import: ./interface)
        (import: ./proto)
        normalize-resolver-config
        new-resolver)

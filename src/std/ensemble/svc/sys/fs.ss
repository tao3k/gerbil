;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Filesystem service public API
(import ./fs/interface
        ./fs/client
        ./fs/service)
(export (import: ./fs/interface)
        new-fs-client
        new-fs-params)

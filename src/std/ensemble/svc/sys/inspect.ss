;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Read-only Server inspection public API
(import ./inspect/interface
        ./inspect/client
        ./inspect/service)
(export (import: ./inspect/interface)
        new-inspect-client
        new-inspect-params)

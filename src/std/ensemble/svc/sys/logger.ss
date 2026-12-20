;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Logger service public API
(import ./logger/interface
        ./logger/client
        ./logger/service)
(export (import: ./logger/interface)
        new-logger
        new-logger-params
        logger-exit-on-error
        new-logger-file-sink)

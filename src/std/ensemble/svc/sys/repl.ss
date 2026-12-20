;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; REPL service API; client expansion is an explicit separate import
(import ./repl/interface
        ./repl/client
        ./repl/service
        (only-in ./repl/code repl-result-values))
(export (import: ./repl/interface)
        new-repl-client
        new-repl-params
        repl-result-values)

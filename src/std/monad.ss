;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; Monads
(import ./monad/interface
        ./monad/syntax
        ./monad/identity
        ./monad/list
        ./monad/transformer
        ./monad/state
        ./monad/error
        ./monad/maybe
        ./monad/reader
        ./monad/writer
        ./monad/cont
        ./monad/util)
(export (import: ./monad/interface
                 ./monad/syntax
                 ./monad/identity
                 ./monad/list
                 ./monad/transformer
                 ./monad/state
                 ./monad/error
                 ./monad/maybe
                 ./monad/reader
                 ./monad/writer
                 ./monad/cont
                 ./monad/util))

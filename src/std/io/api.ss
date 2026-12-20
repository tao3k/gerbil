;;; -*- Gerbil -*-
;;; © vyzo
;;; stdio api
(import ./interface
        ./bio/api
        ./msg/api
        ./socket/api
        ./dummy
        ./counter
        ./delimited
        ./detachable
        ./file
        ./util
        ./tempfile)
(export
  (import: ./interface
            ./bio/api
            ./msg/api
            ./socket/api
           ./dummy
           ./counter
           ./delimited
           ./detachable
           ./file
           ./util
           ./tempfile))

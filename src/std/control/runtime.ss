;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Loads Gambit production's compiled native `srfi/226` runtime module before
;;; `:std/control/prompt` and `:std/control/marks` link against `srfi/226#*`.

(export #t)

(let ((mod (##lookup-registered-module 'srfi/226)))
  (if mod
    (##load-module 'srfi/226)
    (load (path-expand "lib/srfi/226/226.o1" (gerbil-home)))))

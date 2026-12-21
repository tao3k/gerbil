;;; -*- Gerbil -*-
;;; The parts of util.ss for the js target, which it includes.

(def (immediate? obj)
  => :boolean
  ;; there are no type tags in js, so we enumerate the immediate objects
  (or (fixnum? obj)
      (char? obj)
      (boolean? obj)
      (null? obj)
      (and (memq obj '(#!void #!eof #!unbound #!unbound2 #!optional #!rest #!key)) #t)
      (eq? obj (macro-unused-obj))
      (eq? obj (macro-deleted-obj))
      (eq? obj (macro-absent-obj))))

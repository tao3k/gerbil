;;; -*- Gerbil -*-
;;; (C) fare
;;; Inner build file for std, as specially imported and called by ./build.ss for bootstrap reasons

(import "build-config" "make")
(include "build-spec.ss")

;; Release the expanded stdlib before starting the compiler workers.
(def (build . args)
  (apply make (apply build-spec args) dependency-processes: #t args))

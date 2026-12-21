;;; What gambit's compiler needs from the runtime, but which gambit only defines
;;; in C; see build.sh

(##include "~~lib/_gambit#.scm")

(define ##os-obj-extension-string-saved ".o")
(define ##default-compile-options-string "(compactness 9)")

;; the compiler and the macros in _gambit#.scm make the special objects from their
;; bit patterns in C
(define (##type obj) 0)
(define (##type-cast obj type)
  (case obj
    ((-5) (##void))
    ((-6) (macro-absent-obj))
    ((-7) (macro-unbound1-obj))
    ((-8) (macro-unbound2-obj))
    ((-14) (macro-unused-obj))
    ((-15) (macro-deleted-obj))
    (else (error "unsupported type-cast" obj))))

;; there is no -:~~lib=... runtime option in js
(let ((lib (##getenv "GAMBIT_LIB" #f)))
  (if lib
    (##gambitdir-map-set! (##cons (##cons "lib" lib) ##gambitdir-map))))

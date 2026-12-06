;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil runtime system related things
prelude: "../core"
package: gerbil/runtime
namespace: #f

(export #t)
(import "gambit" "util" "control")
(include "version.ss")

(def gerbil-system-manifest
  [["Gerbil" :: (gerbil-version-string)]
   ["Gambit" :: (system-version-string)]])

(def __build-manifest-cell
  (vector gerbil-system-manifest))

(def (build-manifest)
  (__atomic-slot-load __build-manifest-cell 0 (__memory-order-code acquire)))

(def/c (build-manifest-set! (new-value : :list))
  (__atomic-slot-exchange! __build-manifest-cell 0 new-value (__memory-order-code release))
  (void))

(def (display-build-manifest (manifest : :list := (build-manifest))
                             (port     : :port := (current-output-port)))
  (let ((p (cut display <> port))
        (l (length manifest))
        (i 0))
    (for-each ;; we can't use for (for ((i (in-range l)) (layer manifest)) ...)
      (lambda (layer)
        (cond
         ((zero? i) (void))
         ((= i 1) (p " on "))
         (else (p ", ")))
        (match layer ([name . version] (p name) (p " ") (p version)))
        (set! i (+ i 1)))
      manifest)))

(def (build-manifest/layer layer)
  (let (l (assoc layer (build-manifest)))
    (if l [l] [])))

(def (build-manifest/head)
  [(car (build-manifest))])

(def (build-manifest-string (manifest : :list := (build-manifest)))
  => :string
  (call-with-output-string [] (lambda (p) (display-build-manifest manifest p))))

(def (gerbil-system-version-string)
  => :string
  (build-manifest-string gerbil-system-manifest))

(def __gerbil-greeting-cell
  (vector (gerbil-system-version-string)))

(def (gerbil-greeting)
  (__atomic-slot-load __gerbil-greeting-cell 0 (__memory-order-code acquire)))

(def/c (gerbil-greeting-set! (new-value : :string))
  (__atomic-slot-exchange! __gerbil-greeting-cell 0 new-value (__memory-order-code release))
  (void))

(def (gerbil-system)
  'gerbil-gambit)

(def (gerbil-home)
  (or (getenv "GERBIL_HOME" #f)
      (path-expand "~~")))

(def (gerbil-path)
  (or (getenv "GERBIL_PATH" #f)
      (path-expand "~/.gerbil")))

(def __smp?
  (delay-atomic
   (and (member "--enable-smp" (string-split (configure-command-string) #\'))
        #t)))

(def (gerbil-runtime-smp?)
  (force __smp?))

(def (os-darwin?)
  (cond-expand (darwin #t) (else #f)))

(def (os-linux?)
  (cond-expand (linux #t) (else #f)))

(def (os-visualc?)
  (cond-expand (visualc #t) (else #f)))

(def __DEBUG
  (getenv "GERBIL_DEBUG" #f))

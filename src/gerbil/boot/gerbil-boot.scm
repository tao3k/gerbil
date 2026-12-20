(define __gerbil-boot-modules
  '("gerbil/runtime/gambit"
    "gerbil/runtime/util"
    "gerbil/runtime/table"
    "gerbil/runtime/control"
    "gerbil/runtime/system"
    "gerbil/runtime/c3"
    "gerbil/runtime/mop"
    "gerbil/runtime/mop-system-classes"
    "gerbil/runtime/error"
    "gerbil/runtime/interface"
    "gerbil/runtime/hash"
    "gerbil/runtime/thread"
    "gerbil/runtime/readtable"
    "gerbil/runtime/repl"
    "gerbil/runtime/loader"
    "gerbil/runtime/init"
    "gerbil/runtime"))

;; The runtime and expander are loaded below.
(define-macro (define-forward-reference proc)
  `(define (,proc . args)
     (error "undefined" ',proc)))

(define-macro (define-forward-references . procs)
  `(begin ,@(map (lambda (p) `(define-forward-reference ,p)) procs)))

(define-forward-references
  load-module
  gerbil-runtime-init!
  gerbil-load-expander!)

;; load runtime
(for-each
  (lambda (mod)
    (let* ((mod0 (string-append mod "~0"))
           (modf (path-expand mod0
                   (path-expand "lib" (getenv "GERBIL_STAGE0")))))
      (load modf)))
  __gerbil-boot-modules)

;; initialize the runtime
(gerbil-runtime-init! __gerbil-boot-modules)

;; load and initialize the expander
(load-module "gerbil/expander")
(gerbil-load-expander!)
(eval '(define-alias ##begin begin))

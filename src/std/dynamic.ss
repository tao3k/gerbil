;;; -*- Gerbil -*-
;;; © Gerbil contributors
(export dynamic-ref
        call-dynamic)

;; Look up a runtime binding in a compiled module using its conventional namespace.
(def (dynamic-ref (modpath : :string)
                  (name    : :symbol))
  => :t
  (load-module modpath)
  (eval (make-symbol modpath "#" name)))

(def (call-dynamic (modpath : :string)
                   (name    : :symbol) . args)
  => :t
  (apply (dynamic-ref modpath name) args))

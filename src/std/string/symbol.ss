;;; -*- Gerbil -*-
;;; © vyzo
;;; symbolic utilities
(export compare-symbolic defsymbolic
        symbol<? symbol<=? symbol>? symbol>=?
        keyword<? keyword<=? keyword>? keyword>=?)

(def {T} (compare-symbolic (string-e : (Fn (T) :string))
                           (cmp-e    : (Fn (:string :string) :boolean)))
  => (Fn (T T) :boolean)
  (lambda (x y)
    (cmp-e (string-e x) (string-e y))))

(defrule (defsymbolic name T string-e string-cmp)
  (def (name (x : T)
             (y : T))
    => :boolean
    (string-cmp (string-e x) (string-e y))))

(defsymbolic symbol<? :symbol symbol->string string<?)
(defsymbolic symbol<=? :symbol symbol->string string<=?)
(defsymbolic symbol>? :symbol symbol->string string>?)
(defsymbolic symbol>=? :symbol symbol->string string>=?)

(defsymbolic keyword<? :keyword keyword->string string<?)
(defsymbolic keyword<=? :keyword keyword->string string<=?)
(defsymbolic keyword>? :keyword keyword->string string>?)
(defsymbolic keyword>=? :keyword keyword->string string>=?)

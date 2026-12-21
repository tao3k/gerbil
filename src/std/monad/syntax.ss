;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; du: do, using a monad
(export du <-)

(defrules <- ())

;; (du m clause ...)                 ; m is already bound by `using`
;; (du (m expr : Monad) clause ...)  ; binds m first
;; (du ((m expr : Monad) ...) clause ...)
;;
;; A clause is `var <- value`, or a value whose result is ignored. The last one is
;; a value, and is the result.
;;
;; Both are >>=, as arguments are evaluated before a call: with >>, the rest would
;; be evaluated even if the monad never gets there.
(defsyntax (du stx)
  (def (expand-clauses id clauses)
    (with-syntax ((bind (stx-identifier id id ".>>=")))
      (let recur ((rest clauses))
        (syntax-case rest (<-)
          ((var <- value)
           (raise-syntax-error #f "bad syntax; the last clause can't be a binding" stx #'var))
          ((var <- value . rest)
           (with-syntax ((body (recur #'rest)))
             #'(bind value (lambda (var) body))))
          ((value) #'value)
          ((value . rest)
           (with-syntax ((body (recur #'rest)))
             #'(bind value (lambda (_) body))))))))

  (syntax-case stx ()
    ((_ id clause clauses ...)
     (identifier? #'id)
     (expand-clauses #'id #'(clause clauses ...)))
    ((_ (id binding ...) clause clauses ...)
     (identifier? #'id)
     #'(using (id binding ...)
         (du id clause clauses ...)))
    ((_ ((id binding ...) bindings ...) clause clauses ...)
     (identifier? #'id)
     #'(using ((id binding ...) bindings ...)
         (du id clause clauses ...)))))

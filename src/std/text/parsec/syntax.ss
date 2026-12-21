;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; the dotted syntax
(import (for-syntax :gerbil/expander)
        :std/monad/syntax
        ./interface
        ./run)
(export do-parsec
        def-parsec
        def-parsec-bnf
        ::=
        <-)

(defrules ::= ())

;; The clauses are those of `du`, in the current-parsec. There, an application
;; (.method arg ...) calls that method of the Parsec, unless .method is bound. .? is .label.
;; %%app-dotted is the usual application: %%app would come back here.
(defrule (do-parsec clause clauses ...)
  (do-parsec/in (current-parsec) clause clauses ...))

(begin-syntax
  (def (method-identifier? id)
    (and (identifier? id)
         (let (str (symbol->string (stx-e id)))
           (and (> (string-length str) 1)
                (eqv? (string-ref str 0) #\.)
                (not (memq (stx-e id) '(... ..)))))
         (not (core-resolve-identifier id))))

  (def (method-name id)
    (if (eq? (stx-e id) '.?) '.label id)))

(defsyntax (do-parsec/in stx)
  (syntax-case stx ()
    ((_ parsec clause ...)
     (with-syntax ((@app (syntax-local-introduce '%%app))
                   (@parsec (syntax-local-introduce '%%parsec)))
       #'(let-syntax ((@app
                       (lambda (stx)
                         (syntax-case stx ()
                           ((_ rator . args)
                            (method-identifier? #'rator)
                            (with-syntax ((method (stx-identifier #'rator '@parsec (method-name #'rator))))
                              (syntax/loc stx (%%app-dotted method . args))))
                           ((_ . args)
                            (syntax/loc stx (%%app-dotted . args)))))))
           (du (@parsec parsec : Parsec)
             clause ...))))))

;; A parser isn't made until it runs for the first time, so it can use itself and
;; those that are defined after it.
(def (lazy-parser (make-parser : :procedure))
  => :procedure
  (let (p #f)
    (lambda (s)
      (unless p (set! p (make-parser)))
      (p s))))

;; (def-parsec name clause ...)
;; (def-parsec (name arg ...) clause ...)
(defrules def-parsec ()
  ((_ (id . args) clause clauses ...)
   (def (id . args)
     (parser-of clause clauses ...)))
  ((_ id clause clauses ...)
   (identifier? #'id)
   (def id
     (parser-of clause clauses ...))))

(defrule (parser-of clause ...)
  (let (parsec (current-parsec))
    (lazy-parser (lambda () (do-parsec/in parsec clause ...)))))

;; (def-parsec-bnf head ::= clause ... head ::= clause ... ...)
(defsyntax (def-parsec-bnf stx)
  ;; splits the forms before the next `head ::=`
  (def (split-rule forms)
    (let loop ((rest forms) (clauses []))
      (syntax-case rest (::=)
        (() (values (reverse clauses) []))
        ((head ::= . _) (values (reverse clauses) rest))
        ((clause . rest) (loop #'rest [#'clause . clauses])))))

  (def (expand-rules forms)
    (syntax-case forms (::=)
      (() [])
      ((head ::= . rest)
       (let ((values clauses rest) (split-rule #'rest))
         (when (null? clauses)
           (raise-syntax-error #f "bad syntax; empty rule" stx #'head))
         (with-syntax (((clause ...) clauses))
           (cons #'(def-parsec head clause ...)
                 (expand-rules rest)))))
      (_ (raise-syntax-error #f "bad syntax; expected head ::= clause ..." stx forms))))

  (syntax-case stx ()
    ((_ . forms)
     (with-syntax (((rule ...) (expand-rules #'forms)))
       #'(begin rule ...)))))

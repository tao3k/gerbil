;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; running parsers
(import :std/monad
        ./interface
        ./transformer
        ./combinators
        ./char)
(export current-parsec
        parse
        parse/rest
        parse-all
        run-parser)

;; The monad of do-parsec, def-parsec and the procedures here. A parser has to
;; run in the one that it was made with.
(def current-parsec
  (make-parameter (Parsec (make-parsecT))))

;; The best result: the first reply, or else the first failed. The list monad has
;; any number of them, and Identity one.
(def (run-best p input user)
  (let (result (Runnable-run (current-parsec) p input user))
    (if (list? result)
      (or (find reply? result)
          (if (pair? result)
            (car result)
            (error "the parser has no results" p)))
      result)))

(def (raise-failed (r : failed))
  (raise (note->error r.reason)))

;; The value of the parser. Raises a ParsecError if it fails. The input is a
;; string, an input port, a list of tokens or a Stream.
(def (parse (p : :procedure) input user: (user #f))
  (let (r (run-best p input user))
    (if (reply? r) (reply-value r) (raise-failed r))))

;; like parse, with the rest of the input as a second value, for another parser
(def (parse/rest (p : :procedure) input user: (user #f))
  (let (r (run-best p input user))
    (if (reply? r)
      (values (reply-value r) (parstate-input (reply-state r)))
      (raise-failed r))))

;; a list of the values of all the ways to parse the input, for a parser that is
;; made with the list monad
(def (parse-all (p : :procedure) input user: (user #f))
  => :list
  (let (result (Runnable-run (current-parsec) p input user))
    (map reply-value (filter reply? (if (list? result) result [result])))))

;; The value of the parser, or #f if it fails. An error of `throw` is raised, or
;; returned if `raise?` is #f.
(def (run-parser (p : :procedure) input (raise? #t))
  (let (r (run-best p input #f))
    (cond
     ((reply? r) (reply-value r))
     ((not (failed-thrown? r)) #f)
     (raise? (raise-failed r))
     (else (note->error (failed-reason r))))))

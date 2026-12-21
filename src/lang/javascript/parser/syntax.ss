;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; what the syntactic grammar of ECMAScript is written with
;;;
;;; The quotes are from ECMA-262, 17th edition.
(import (for-syntax :gerbil/expander)
        :std/text/parsec
        (only-in :std/text/parsec/transformer error-at)
        ./ast
        ./lexical)
(export #t)

;;; 5.1.5.4 Grammatical Parameters
;;;
;;; “Prefixing a parameter name with “?” on a right-hand side nonterminal reference makes that
;;; parameter value dependent upon the occurrence of the parameter name on the reference to the
;;; current production's left-hand side symbol.” So the user state carries them down. It
;;; has the parameters that the spec writes as [In, Yield, Await, Return], as bits. MODULE
;;; isn't a parameter there, but whether the goal symbol is Module.

(def IN     1)
(def YIELD  2)
(def AWAIT  4)
(def RETURN 8)
(def MODULE 16)

(def (parameter? (parameters : :fixnum) (which : :fixnum))
  => :boolean
  (not (fx= 0 (fxand parameters which))))

;; `p`, with other parameters: [+On, ~Off], and [?X] for the rest
(def-parsec (with-parameters on off p)
  saved <- (.user)
  (let (new (fxior on (fxand saved (fxnot off))))
    (if (fx= new saved)
      p
      (do-parsec
        (.user-set! new)
        x <- p
        (.user-set! saved)
        (.return x)))))

;;; terminals

;; (at? token "if" ...): is this token one of these terminals?
(defsyntax (at? stx)
  (syntax-case stx ()
    ((_ tok str ...)
     (with-syntax (((sym ...) (stx-map (lambda (s) (string->symbol (stx-e s))) #'(str ...))))
       #'(and (memq (Token-terminal tok) '(sym ...)) #t)))))

;; (token-case token (("if" ...) expr) ... (else expr)): `case` for terminals
(defsyntax (token-case stx)
  (def (symbols strs)
    (stx-map (lambda (s) (string->symbol (stx-e s))) strs))
  (syntax-case stx ()
    ((_ tok clause ...)
     (with-syntax
         (((clause ...)
           (stx-map (lambda (clause)
                      (syntax-case clause (else)
                        ((else . _) clause)
                        ((strs . body)
                         (with-syntax ((syms (symbols #'strs)))
                           #'(syms . body)))))
                    #'(clause ...))))
       #'(case (Token-terminal tok) clause ...)))))

;; ($ "if"): the parser of this terminal. The value is the token.
(defsyntax ($ stx)
  (syntax-case stx ()
    ((_ str)
     (let (s (stx-e #'str))
       (with-syntax ((sym (string->symbol s))
                     (what (string-append "`" s "`")))
         #'(terminal 'sym 'what))))))

(def (terminal (sym : :symbol) (what : :string))
  (do-parsec
    (.label (.satisfy (lambda (tok) (eq? (Token-terminal tok) sym))) what)))

;; a parser that fails, where `what` is what was expected
(def (expected (what : :string))
  (do-parsec
    (.label (.zero) what)))

;; the token after the next one
(def-parsec <second-token>
  (.look-ahead (.>> (.any-token) (.peek-token))))

;; (again-as goal "}"): reads the next token again as `goal`, if it's this terminal. It only
;; looks at the token: to go past it would read the one after it, with the wrong goal.
(defrule (again-as goal str)
  (read-next-again goal (cut at? <> str) ($ str)))

(def-parsec (read-next-again goal this? terminal)
  tok <- (.peek-token)
  parameters <- (.user)
  (if (this? tok)
    (.input-set! (read-again tok goal (parameter? parameters MODULE)))
    terminal))

;;; nodes

(def-parsec <here>
  tok <- (.peek-token)
  (.return (Token-start tok)))

;; (node start Struct arg ...): a Struct from `start` to the end of the last token
(defrule (node start make arg ...)
  (finish-node (lambda (end) (make start end arg ...))))

(def-parsec (finish-node make)
  tok <- (.peek-token)
  (.return (make (Token-previous-end tok))))

;; a node that is this one token
(defrule (token-node tok make arg ...)
  (make (Token-start tok) (Token-end tok) arg ...))

;; “it is a Syntax Error”
(def (raise-token-error (tok : Token) (message : :string))
  (raise (error-at tok.start message)))

;;; 12.10 Automatic Semicolon Insertion
;;;
;;; “When, as the source text is parsed from left to right, a token (called the offending
;;; token) is encountered that is not allowed by any production of the grammar, then a
;;; semicolon is automatically inserted before the offending token if one or more of the
;;; following conditions is true:
;;;   - The offending token is separated from the previous token by at least one
;;;     |LineTerminator|.
;;;   - The offending token is `}`.
;;;   - The previous token is `)` and the inserted semicolon would then be parsed as the
;;;     terminating semicolon of a do-while statement.
;;;
;;; When [...] the end of the input stream of tokens is encountered [...], then a semicolon
;;; is automatically inserted at the end of the input stream.”
;;;
;;; The parser of what is before the semicolon goes on for as long as it can. So what comes
;;; next isn't allowed there, and this is the only place for the rule. For the “restricted
;;; productions”, see the uses of same-line.
(def-parsec <semicolon>
  tok <- (.peek-token)
  (if (or (Token-newline? tok)
          (eq? (Token-type tok) 'eof)
          (at? tok "}"))
    (.optional ($ ";"))
    ($ ";")))

;; [no LineTerminator here], and then `p`; or else `default`
(def-parsec (same-line default p)
  tok <- (.peek-token)
  (if (Token-newline? tok)
    (.return default)
    (.option default p)))

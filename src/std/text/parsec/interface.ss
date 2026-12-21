;;; -*- Gerbil -*-
;;; (C) me at drewc.ca
;;; the interface of the parser monad
(import :std/monad/interface
        (only-in :std/text/parser/base location))
(export (interface-out Parsec))

;; A parser is a procedure; see transformer.ss. This is one interface instead of a
;; few that inherit, as every interface gets its own code for all the methods that
;; it inherits. With do-parsec, (.method arg ...) calls a method.
(interface (Parsec MonadState MonadError MonadTrans Fail Zero Or Plus)
  ;;; primitives, in transformer.ss

  ;; a token for which `pred` is true; never the eof object
  (satisfy (pred : :procedure))
  ;; the end of the input; the value is the eof object
  (eof)
  ;; the next token, or the eof object, without consuming it
  (peek-token)
  ;; like `p`, but a failure hasn't consumed anything, and can't be a `throw`
  (try (p : :procedure))
  ;; like `p`, but a success hasn't consumed anything
  (look-ahead (p : :procedure))
  ;; succeeds with #t if `p` fails, and never consumes anything
  (not (p : :procedure))
  ;; when `p` fails without consuming input, `what` is what was expected. With
  ;; do-parsec this is also .?
  (label (p : :procedure) (what : :string))
  ;; the number of tokens before this one
  (xoff)
  ;; where this is in the input
  (location)
  ;; the rest of the input as a Stream; a new one can be anything for open-stream
  (input)
  (input-set! input)
  ;; the state of the user
  (user)
  (user-set! value)
  ;; applies `f` to the values of the parsers
  (liftM (f : :procedure) . ps)

  ;;; parsers made of other parsers, in combinators.ss. In these, p, open, close,
  ;;; sep, end and op are parsers. The value of a parser that repeats is a list,
  ;;; unless something else is said

  (any-token)
  ;; zero or more, and one or more
  (many  (p : :procedure))
  (many1 (p : :procedure))
  ;; like many, but the value is how many there were
  (skip-many  (p : :procedure))
  (skip-many1 (p : :procedure))
  ;; as many as there are before `end`, which is consumed but not in the list
  (many-till (p : :procedure) (end : :procedure))
  (count (n : :fixnum) (p : :procedure))
  ;; the first of the parsers that succeeds or consumes input
  (choice . ps)
  ;; the value is `default` if `p` fails without consuming input
  (option default (p : :procedure))
  ;; the value is always void
  (optional (p : :procedure))
  (between (open : :procedure) (close : :procedure) (p : :procedure))
  ;; separated by `sep`; for end-by also after the last one, where it is optional
  ;; for sep-end-by
  (sep-by      (p : :procedure) (sep : :procedure))
  (sep-by1     (p : :procedure) (sep : :procedure))
  (end-by      (p : :procedure) (sep : :procedure))
  (end-by1     (p : :procedure) (sep : :procedure))
  (sep-end-by  (p : :procedure) (sep : :procedure))
  (sep-end-by1 (p : :procedure) (sep : :procedure))
  ;; one or more, with operators between them. The value of `op` is a procedure
  ;; of two arguments: chainl1 applies the first one first, chainr1 the last one
  (chainl1 (p : :procedure) (op : :procedure))
  (chainr1 (p : :procedure) (op : :procedure))

  ;;; characters, in char.ss

  (char (c : :char))
  ;; the characters of `str`; the value is what is there, which can be
  ;; different with another `c=?`, such as char-ci=?
  (string (str : :string) (c=? :- :procedure := char=?))
  (one-of (chars : :string))
  (none-of (chars : :string))
  ;; a string of the characters for which `pred` is true: fast, and at least one
  ;; of them for take-while1
  (take-while  (pred : :procedure))
  (take-while1 (pred : :procedure))
  (letter)
  (digit)
  (alphanumeric)
  ;; one character of white space, and any number of them
  (space)
  (spaces)
  (newline)
  ;; a newline, with or without a return before it, or the end of the input
  (end-of-line)
  ;; an unsigned decimal integer
  (natural))

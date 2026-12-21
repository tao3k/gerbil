;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Where the manual of Gambit isn't true of Gerbil, or has a mistake: what doc/gambit-doc.ss changes in
;;; the text of a definition. Each is (name (old new) ...): name is the first of the definition, and
;;; old is Markdown as in the page, which has to be there once.
(
 ("with-exception-handler"
  ("#<type-exception #2>10"
   "#<RuntimeException #2 continuation: #<continuation #3> exception: #<type-exception #4>>10"))
 ("with-exception-catcher"
  ("#<type-exception #2>5"
   "#<RuntimeException #2 continuation: #<continuation #3> exception: #<type-exception #4>>5")
  ("*** ERROR IN (console)@7.1 -- (Argument 2) OUTPUT PORT expected
(write '#<type-exception #3> 9)"
   "*** ERROR IN (console)@7.1 -- (Argument 2) Object OUTPUT PORT expected
(write '#<RuntimeException #5 continuation: #<continuation #6> exception: #<type-exception #7>> 9)"))
 ("raise"
  ("This procedure tail-calls the current exception-handler with *obj*
as the sole argument.  If the exception-handler returns, the
continuation of the call to `raise` is invoked."
   "This procedure calls the current exception-handler with *obj*
as the sole argument.  In Gerbil, unlike in Gambit, it is noncontinuable: the exception-handler
has to escape, as those of `with-catch` and `try` do.  If it returns, the thread ends with *obj* as
its uncaught exception, and in the primordial thread the program exits with status 70.

`raise-continuable` is for an exception-handler that returns. The result is then that of the call to
`raise-continuable`.")
  ("(+ 1 (raise \"hello\"))))
\"hello\"
101"
   "(+ 1 (raise-continuable \"hello\"))))
\"hello\"
101
> (with-catch
    (lambda (exc)
      (pp exc)
      100)
    (lambda ()
      (+ 1 (raise \"hello\"))))
\"hello\"
100"))
 ("abort"
  ("#<noncontinuable-exception #2>"
   "#<RuntimeException #2
   continuation: #<continuation #3>
   exception: #<noncontinuable-exception #4>>"))
 ("deadlock-exception?"
  ("
#<deadlock-exception #2>"
   "
#<RuntimeException #2
   continuation: #<continuation #3>
   exception: #<deadlock-exception #4>>"))
 ("abandoned-mutex-exception?"
  ("
#<abandoned-mutex-exception #2>"
   "
#<RuntimeException #2
   continuation: #<continuation #3>
   exception: #<abandoned-mutex-exception #4>>"))
 ("uncaught-exception?"
  (" #<wrong-number-of-arguments-exception #4>)"
   " #<RuntimeException #4
    continuation: #<continuation #5>
    exception: #<wrong-number-of-arguments-exception #6>>)"))
 ("expression-parsing-exception?"
  ("Expression-parsing-exception objects are raised by the evaluator and
compiler (i.e. the procedures `eval`, `compile-file`, etc)
when the input does not conform to the grammar for expression."
   "Expression-parsing-exception objects are raised by the evaluator and
compiler of the host when the input does not conform to the grammar for
expression.  Gerbil expands the code before they get it, so its `eval` and its compiler find these
mistakes first, and raise a `SyntaxError` instead.")
  ("(eval '(+ do 1))))
(reserved-used-as-variable (do))"
   "(eval '(+ do 1))))
not-expression-parsing-exception
> (with-exception-catcher
    SyntaxError?
    (lambda ()
      (eval '(+ do 1))))
#t"))
 ("type-exception?"
  ("(#(a b c) foo) 2 exact-integer)"
   "(#(a b c) foo) (2 . k) exact-integer)"))
 ("range-exception?"
  ("(\"abcde\" 10) 2)"
   "(\"abcde\" 10) (2 . k))"))
 ("wrong-number-of-values-exception?"
  ("objects are raised by the
`let-values` and `define-values` forms when"
   "objects are raised by the
`let-values` and `define-values` forms of the host when")
  ("to be bound.  The
parameter"
   "to be bound.  The
forms of Gerbil raise an `Error` instead.  The parameter")
  ("(* a b))))
(11 22 33)"
   "(* a b))))
not-wrong-number-of-values-exception
> (with-exception-catcher
    error-message
    (lambda () (let-values (((a b) (values 11 22 33))) (* a b))))
\"Too many values for context\""))
 ("unknown-keyword-argument-exception?"
  ("Unknown-keyword-argument-exception objects are raised when a procedure
accepting"
   "Unknown-keyword-argument-exception objects are raised when a procedure
of the host accepting")
  ("among those that are expected."
   "among those that are expected.  For a procedure of Gerbil, an `Error` is raised instead.")
  ("((lambda (#!key (foo 5)) foo) bar: 11)))
(#<procedure #2> (bar: 11))"
   "((lambda (foo: (foo 5)) foo) bar: 11)))
not-unknown-keyword-argument-exception
> (with-exception-catcher
    error-message
    (lambda () ((lambda (foo: (foo 5)) foo) bar: 11)))
\"Unexpected keyword argument\""))
 ("keyword-expected-exception?"
  ("Keyword-expected-exception objects are raised when a procedure
accepting"
   "Keyword-expected-exception objects are raised when a procedure
of the host accepting")
  ("where a keyword was expected."
   "where a keyword was expected.  For a procedure of Gerbil, a wrong-number-of-arguments-exception is
raised instead.")
  ("((lambda (#!key (foo 5)) foo) 11 22)))
(#<procedure #2> (11 22))"
   "((lambda (foo: (foo 5)) foo) 11 22)))
not-keyword-expected-exception
> (with-exception-catcher
    wrong-number-of-arguments-exception?
    (lambda () ((lambda (foo: (foo 5)) foo) 11 22)))
#t"))
 ("error-exception?"
  ("objects are raised when the `error` procedure is
called."
   "objects are raised when the `error` procedure of the host,
which Gerbil has as `##error`, is called.  The `error` of Gerbil raises an instance of `Error`
instead, which these procedures are not for: use `error?`, `error-message` and `error-irritants`.")
  ("argument of the call to `error` that"
   "argument of the call to `##error` that")
  ("of the call to
`error` that"
   "of the call to
`##error` that")
  ("The `error` procedure raises an error-exception object whose
message field is *message* and parameters field is the list of
values *obj*…"
   "The `error` procedure raises an `Error` whose
message is *message* and whose irritants are the list of
values *obj*…")
  ("(lambda () (error \"unexpected object:\" 123)))
(\"unexpected object:\" (123))"
   "(lambda () (##error \"unexpected object:\" 123)))
(\"unexpected object:\" (123))
> (with-exception-catcher
    handler
    (lambda () (error \"unexpected object:\" 123)))
not-error-exception
> (with-exception-catcher
    error-message
    (lambda () (error \"unexpected object:\" 123)))
\"unexpected object:\""))
 ("fixnum-overflow-exception?"
  ("(fx* 100000 100000)))"
   "(fx* 10000000000 10000000000)))")
  ("(100000 100000))"
   "(10000000000 10000000000))"))
)

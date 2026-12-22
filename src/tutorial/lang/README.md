# Custom Languages in Gerbil

A prelude chooses the initial bindings of a module. It can also change
how Gerbil expands a procedure call, which definitions a module exports,
or even what the source text looks like. We'll try each of these in turn
and finish with a small language called Scuby.

## Build the preludes

From the root of a Gerbil checkout, run

```sh
cd src/tutorial/lang
gerbil build
```

The [build script](build.ss) compiles the preludes and the Scuby parser.
Stay in this directory for the rest of the tutorial. Start a fresh
`gerbil env gxi` session for each example so that the project libraries
are on the load path and the examples can reuse names like `greet`.

## Custom Module Expansion

### Custom References and Procedure Application

Gerbil's usual [dotted syntax](../../guide/object-system.md) uses the
receiver's type to resolve operations. In [dot-app.ss](dot-app.ss) we'll
give dots a different meaning. Every dotted name requests dynamic method
dispatch, even when the receiver has no type annotation.

| In our language | Expanded form |
| --- | --- |
| `(a.add-x y)` | `{add-x a y}` |
| `a.add-x` | `(lambda args (apply call-method a 'add-x args))` |
| `(a.b.c y)` | `{c {b a} y}` |

The last expression calls `b` on `a` with no arguments, then calls `c`
on the result. A bare dotted reference produces a procedure. Its body
performs the lookup each time the procedure is called.

Gerbil routes applications through `%%app` and identifier references
through `%%ref`. Both hooks receive syntax. We split the identifier at
expansion time and emit the calls that will run at execution time.

```scheme
(defsyntax (my-%%app stx)
  (syntax-case stx ()
    ((_ rator . rands)
     (dotted-identifier? #'rator)
     (with ([hd . chain] (split-dotted-identifier #'rator))
       (let lp ((rest chain) (obj (datum->syntax #'rator hd)))
         (match rest
           ([method]
            (with-syntax ((obj obj) (method method))
              #'{method obj . rands}))
           ([method . rest]
            (with-syntax ((obj obj) (method method))
              (lp rest #'{method obj})))))))
    ((_ rator . rands)
     ;; default -- up the chain to core %%app
     #'(%%app rator . rands))))

(defsyntax (my-%%ref stx)
  (syntax-case stx ()
    ((_ id)
     (dotted-identifier? #'id)
     (with ([hd . chain] (split-dotted-identifier #'id))
       (let lp ((rest chain) (obj (datum->syntax #'id hd)))
         (match rest
           ([method]
            (with-syntax ((obj obj) (method method))
              #'(lambda args (apply call-method obj 'method args))))
           ([method . rest]
            (with-syntax ((obj obj) (method method))
              (lp rest #'{method obj})))))))
    ((_ id)
     ;; default -- up the chain to core %%ref
     #'(%%ref id))))
```

The two transformers have private names so their fallback clauses
can still use the original `%%app` and `%%ref`. Gerbil core already
exports both hooks. Exclude them from the re-export before giving the
new transformers their public names.

```scheme
(import :gerbil/core)
(export (except-out (import: :gerbil/core) %%app %%ref)
        (rename: my-%%app %%app)
        (rename: my-%%ref %%ref))
```

The helpers run at expansion time. In the source they precede the macros.
`datum->syntax` gives the receiver the lexical context of the original
identifier, so the generated call refers to the caller's `a`.

```scheme
(begin-syntax
  (def (dotted-identifier? stx)
    (and (identifier? stx)
         (let (str (symbol->string (stx-e stx)))
           (string-index str #\.))))

  (def (split-dotted-identifier stx)
    (map string->symbol (string-split (symbol->string (stx-e stx)) #\.))))
```

#### Example

The [example module](example/my-app.ss) selects the prelude with
`prelude:`. The method adds the value in slot `x` to its argument.

```scheme
prelude: :tutorial/lang/dot-app

(export #t)

(defstruct A (x))
(defmethod {add-x A}
  (lambda (self y)
    (with ((A x) self)
      (+ x y))))

;; use the dotted %%app from dot-app prelude
(def (add-x a y)
  (a.add-x y))

(def (a-add-x a)
  a.add-x)
```

Start `gerbil env gxi` with the normal prelude. Only the imported module
uses our hooks. The two procedures let us test application and reference
independently.

```scheme
(import "example/my-app")
(def a (make-A 1))
(add-x a 1)                 ; 2
(def add (a-add-x a))
(add 1)                     ; 2
```

### Custom Languages in the REPL

For a language that reads s-expressions we can use its initial bindings
at the prompt. Exit with `,q` and start a fresh session with `--lang`.

```sh
gerbil env gxi --lang :tutorial/lang/dot-app
```

This time we can write the dotted forms directly.

```scheme
(import "example/my-app")
(def a (make-A 1))
(a.add-x 1)                 ; 2
(def add a.add-x)
(add 4)                     ; 5
```

### Custom Body Expansion

The [auto-export prelude](auto-export.ss) illustrates a different hook.
`%%begin-module` receives the entire module body. We can make every
definition public by inserting a single export form.

```scheme
(import :gerbil/core) ;; so that we can re-export
(export (import: :gerbil/core)
        (rename: my-%%begin-module %%begin-module))

(defrules my-%%begin-module ()
  ((_ . body)
   (%%begin-module (export #t) . body)))
```

The generated `%%begin-module` refers to the original hook in the
prelude's own scope. That hook expands the extended body.

#### Example

The [example](example/my-auto-export.ss) defines `greet` without an
explicit export.

```scheme
prelude: :tutorial/lang/auto-export

;; everything is automagically exported, so no export directive needed
(def (greet x)
  (displayln "hello " x))
```

Back in a fresh `gerbil env gxi` session, the import brings `greet` into scope.

```scheme
(import "example/my-auto-export")
(greet "world")             ; prints hello world
```

### Custom Readers

A module that starts with `#lang` can select a reader for the rest of
the file. The expander looks for a procedure named `read-module-body`
exported at phase +1. It hands that procedure the input port and expects
a list of forms in return.

The [sexp prelude](sexp.ss) implements the default behavior explicitly.

```scheme
(import :gerbil/core) ;; so that we can re-export
(export (import: :gerbil/core)
        (phi: +1 read-module-body))

(begin-syntax
  (def (read-module-body port)
    (let lp ((body []))
      (let (next (read-syntax port))
        (if (eof-object? next)
          (reverse body)
          (lp (cons next body)))))))
```
If the prelude leaves out the reader, Gerbil uses this same
`read-syntax` loop. In [my-sexp.ss](example/my-sexp.ss) the first line
selects our reader, and the rest of the file is ordinary Gerbil.

```scheme
#lang :tutorial/lang/sexp
(export #t)

(def (greet x)
  (displayln "hello " x))
```

Try it in a fresh session.

```scheme
(import "example/my-sexp")
(greet "world")             ; prints hello world
```

## Arbitrary Surface Syntax

Now we'll use the reader hook to parse Scuby, a small language with
Ruby-style `end` delimiters. Scuby programs use a custom grammar and
compile to ordinary Gerbil definitions and expressions. This lets us
use Gerbil's lexical scope, closures and module system directly.

The [grammar](scuby-grammar.ss) is itself a `#lang` module. Its prelude,
`:std/text/parser/ebnf/lang`, reads a parser and a lexer specification.
It generates and exports `parse-scuby` and `lex-scuby`. We can try the
parser on its own in `gerbil env gxi`.

```scheme
(import :tutorial/lang/scuby-grammar :std/text/parser/base)
(def input (open-input-string "def (add-one x) (+ x 1) end"))
(token-e (parse-scuby input lex-scuby wrap-identity))
;; => (begin (def (add-one x) (+ x 1)))
```

`wrap-identity` makes the result easy to inspect. The module reader uses
the default wrapper, which preserves source locations for diagnostics.

### Some Scuby Code

The [example module](example/my-scuby.ss) starts with
`#lang :tutorial/lang/scuby`. Scuby uses `def` for functions and variables,
`if` for conditionals and `begin` to group expressions. It accepts
booleans, null, integers and strings as literals.

For instance, here is a function that computes the nth Fibonacci number:
```
def (fibo n)
  def (fibo-r x y k)
    if (< k n)
      (fibo-r (+ x y) x (1+ k))
    else x
    end
  end
  (fibo-r 1 0 1)
end
```

And here are closures with the classic stateful counter:
```
def (make-counter x)
  def (counter)
    def next = x
    (set! x (1+ x))
    next
  end
  counter
end
```

### The Grammar

The grammar starts with a regular Gerbil import. The
[helper module](scuby-etc.ss) interprets escape sequences in strings.

```text
#lang :std/text/parser/ebnf/lang

(import ./scuby-etc)

%%parser parse-scuby lexer: lex-scuby
```

A rule starts with a name and `<-`. Alternatives are separated by `|`.
The action following `=>` is a Gerbil expression. In `(Expr $1)`, `$1`
names the result of matching `Expr`. Under repetition the variable
collects a list of results that we can splice into a form with `...`.

| Pattern | Meaning |
| --- | --- |
| `Expr` | Match the named rule |
| `(Expr $1)` | Match a rule and bind its result |
| `(Expr $1)?`, `(Expr $1)*`, `(Expr $1)+` | Optional, zero or more, one or more |
| `'def'` | Match a token value with `eq?` |
| `"text"` | Match a token value with `equal?` |
| `%` | Match a lexer token with the rule's name |
| `$$` | Match the end of input |

#### The Scuby Parser

The first rule is the entry point. `Program` collects all the forms
and wraps them in one `begin`. Here are the main rules from
[scuby-grammar.ss](scuby-grammar.ss).

```
Program <- (Form $1)* EOF
           => ['begin $1 ...]

Form <- Defn
     |  Expr

Defn <- DEF (VarIdent $1) '=' (Expr $2)
        => ['def $1 $2]
     |  DEF '(' (VarIdent $1) (VarIdent $2)* ')' (Defn $3)* (Expr $4)+ END
        => ['def [$1 $2 ...] $3 ... $4 ...]
     |  DEF
        ;; hard cut to provide better error locality
        => (raise-parse-error 'parse-scuby "malformed definition" @@)

VarIdent <- Reserved
            => (raise-parse-error 'parse-scuby "illegal variable identifier: reserved keyword" @@)
         |  (Ident $1)
            => $1

Expr <- BeginExpr
     |  IfExpr
     |  AppExpr
     |  RefExpr
     |  DatumExpr

BeginExpr <- BEGIN (Expr $1)+ END
             => ['begin $1 ...]

IfExpr <- IF (Expr $1) (Expr $2) ELSE (Expr $3) END
          => ['if $1 $2 $3]
       |  IF (Expr $1) (Expr $2) END
          => ['if $1 $2]

AppExpr <- '(' (Expr $1) (Expr $2)* ')'
           => [$1 $2 ...]

RefExpr <- Reserved
           => !
        |  (Ident $1)
           => $1

Reserved <- DEF
         |  BEGIN
         |  IF
         |  ELSE
         |  END

DatumExpr <- Int
          |  String
          |  TRUE
          |  FALSE
          |  NULL
```

#### The Scuby Lexer

The lexer maps regular expressions to tokens. A lone `$` discards the
match. A pair gives the token type and a Gerbil expression for its value.
In that expression `@@` is the matched text and `@loc` its source location.

```text
%%lexer lex-scuby

[\ \t\n]+                       -> $                             ; whitespace
\;[^\n]*\n                      -> $                             ; comments
true                            -> (TRUE #t)                     ; #t
false                           -> (FALSE #f)                    ; #f
null                            -> (NULL '())                    ; '()
[(]                             -> (LPAREN '|(|)                 ; LPAREN token
[)]                             -> (RPAREN '|)|)                 ; RPAREN token
[-]?[0-9]+                      -> (Int (string->number @@))     ; integers
[-+*/=?<>~!@$%^&:_a-zA-Z0-9]+   -> (Ident (string->symbol @@))   ; identifiers
"([^"]|\\")*"                   -> (String (string-e @@ @loc))   ; strings
```

### The Scuby Prelude

The [Scuby prelude](scuby.ss) needs the parser at expansion time.
It also reuses the auto-export technique because Scuby has no `export`
form. The reader returns a one-element list containing the generated
`begin` form.

```scheme
(import :gerbil/core
        (phi: +1
              :std/text/parser/base
              ./scuby-grammar))

(export (import: :gerbil/core)
        (rename: begin-module%% %%begin-module)
        (phi: +1 read-module-body))

;; scuby has no export, so we export everything
(defrules begin-module%% ()
  ((_ . body)
   (%%begin-module (export #t) . body)))

(begin-syntax
  ;; the module reader: uses the parser defined in scuby-grammar to parse the module
  (def (read-module-body port)
    (try
     (let (progn (parse-scuby port))
       (case (token-t progn)
         ((Program)                     ; we parsed a program
          [(token-e progn)])
         (($$)                          ; the empty program
          [])
         (else                          ; that really shouldn't happen with our grammar
          (raise-syntax-error #f "Bad syntax; unexpected token" (token->syntax progn)))))
     (catch (parse-error? exn)
       (apply raise-syntax-error #f
              (string-append "Bad syntax; " (error-message exn))
              (map token->syntax (error-irritants exn)))))))
```

Try changing a variable definition to `def if = 1`. The `Reserved`
rule rejects the name, and the reader reports a syntax error at `if`
in the Scuby source. Restore the definition before continuing.

#### Example

In a fresh `gerbil env gxi` session, import the Scuby module and
iterate over the first ten positive indices.

```scheme
(import "example/my-scuby")
(import :std/iter)
(for (x (in-range 1 11)) (displayln (fibo x)))
```

```text
1
1
2
3
5
8
13
21
34
55
```

The same module exports `make-counter`. Create one closure outside the
loop so all ten calls share its state.

```scheme
(def my-counter (make-counter 1))
(for (x (in-range 10)) (displayln (my-counter)))
```

```text
1
2
3
4
5
6
7
8
9
10
```

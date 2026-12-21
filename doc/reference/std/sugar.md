# Common Syntactic Sugar

Gerbil v0.19 has no `:std/sugar` module any more: importing it is an error, "cannot find
library module". Its most used forms are now in the prelude, so they need no import, a few
are in other modules, and the rest are gone.

| Form | Now |
|---|---|
| `defrule`, `try`, `while`, `until`, `hash`, `hash-eq`, `hash-eqv`, `with-id` | the prelude, no import |
| `let-hash` | `:std/hash/misc` |
| `ignore-errors`, `check-argument` | `:std/error` |
| `with-id/expr`, `with-destroy`, `defmethod/alias`, `using-method`, `with-methods`, `with-class-methods`, `with-class-method`, `awhen`, `chain`, `is`, `defsyntax/unhygienic`, `if-let`, `when-let`, `defcheck-argument-type`, `check-argument-boolean` and the other `check-argument-` forms, `syntax-eval`, `syntax-call`, `defsyntax-call` | removed |

In a macro that makes identifiers, use `with-identifiers`, which is in the prelude too.

## defrule
```scheme
(defrule (name <pattern> ...) [<condition>] <expansion>)
```

For the simplest macros that fit with a single expansion rule,
`defrule` provides a short-hand compared to writing a `defrules` with a single rewrite rule.

::: tip Examples:
```scheme
> (import :std/format)
> (defrule (show var ...) (begin (printf "  %a = %s\n" 'var var) ...))
> (define-values (x y z) (values 1 [2 3] "4 5"))
> (show x y z)
  x = 1
  y = (2 3)
  z = "4 5"
```
:::

## try
```scheme
(try
  body ...
  [<catch-clause> ...]
  [<finally-clause>])

catch-clause:
  (catch predicate => K)          ; K is a continuation function of 1 argument
  (catch (predicate var) expr ...)
  (catch (var) expr ...)
  (catch _ expr ...)

finally-clause:
  (finally expr ...)
```

Evaluates body with an exception catcher and an unwind finalizer.

::: tip Examples:
```scheme
> (import :std/error)
> (def (global-symbol-bound? sym)
    (try (eval sym) #t
      (catch (unbound-global-exception? e) #f)))
> (global-symbol-bound? 'list)
#t
> (global-symbol-bound? 'this-symbol-is-unbound)
#f

> (def depth 0)
> (def (in-ctx f)
    (try
      (set! depth (1+ depth))
      (f)
      (finally (set! depth (1- depth)))))
> depth
0
> (in-ctx (cut displayln depth))
1
> (in-ctx (cut error "foo"))
ERROR "foo" ...
> depth
0
```
:::

## while
```scheme
(while test body ...)
```

Evaluates body in a loop while the test expression evaluates to true.

::: tip Examples:
```scheme
> (import :std/number/misc)
> (def a #(1 2 3 4 5 6))
> (def i 5)
> (while (<= 0 i)
    (increment! (vector-ref a i))
     (decrement! i))
> a
#(2 3 4 5 6 7)
```
:::

## until
```scheme
(until test body ...)
```

Evaluates body in a loop until the test expression evaluates to true.

::: tip Examples:
```scheme
> (import :std/number/misc)
> (def a #(2 3 4 5 6 7))
> (def i 0)
> (until (= i (vector-length a))
    (increment! (vector-ref a i))
    (increment! i))
> a
#(3 4 5 6 7 8)
```
:::

## hash
```scheme
(hash (key val) ...)
```

Construct a hash table; the keys are quasiquoted while the values are evaluated.

::: tip Examples:
```scheme
> (import :std/hash/misc :std/string/symbol)
> (def key 'aaa)
> (def t (hash (a 1) (,key 2) (k (+ 10 13))))
> (hash->list/sort t symbol<?)
((a . 1) (aaa . 2) (k . 23))
```
:::

## hash-eq
```scheme
(hash-eq (key val) ...)
```

Like `hash`, but constructs hash-eq table.

## hash-eqv
```scheme
(hash-eqv (key val) ...)
```

Like `hash`, but constructs hash-eqv table.

## let-hash
```scheme
(let-hash hash body ...)
```

Evaluates the body within a scope where identifier references starting with a `.`
resolve as hash references.

More specifically, the macro rebinds `%%ref` so that identifiers starting with a `.`
are resolved with the following rules:
- `.x  -> (hash-ref hash 'x)`  ; strong accessor
- `.?x -> (hash-get hash 'x)`  ; weak accessor
- `.$x -> (hash-get hash "x")` ; string weak accessor
- `..x -> (%%ref .x)`          ; escape

::: tip Examples:
```scheme
> (import :std/hash/misc)
> (def .c 4)
> (def h (hash (a 1) (b 2) (c 3) ("d" 5)))
> (let-hash h [.a .?b ..c .$d .?e])
(1 2 4 5 #f)
```
:::

## ignore-errors
```scheme
(import :std/error)
(ignore-errors body ...)
```

Evaluates body with an exception catcher that returns `(void)` if an exception happened.
This is useful when attempting recovery side-effects on a "best effort" basis.

::: tip Examples:
```scheme
> (import :std/error)
> (ignore-errors 1 2 3)
3
> (ignore-errors 1 (error "foo") 3)
> (void? (ignore-errors (error "foo")))
#t
```
:::

## with-id
```scheme
(with-id ((id ctx-id component ...) ...) body ...)
```

`with-id` makes identifiers from parts, in the lexical context of `ctx-id`, and substitutes
them for each `id` in `body`. The components are identifiers, strings or symbols, which are
joined into the name of the identifier, as by `stx-identifier`. So `(H o hell o)` makes the
identifier `hello` in the context of `o`, and `H` in the body stands for it.

A clause can also be `(id 'name)` for a fresh temporary, `` (id `name) `` for a new
identifier, or `(id ,name)` for `name` introduced into the context of the macro.

::: tip Examples:
```scheme
> (def o 0)
> (with-id ((H o hell o))
    (def H "world"))
> hello
"world"
> (def xx 22)
> (def yy 77)
> (def xy 27)
> (let ((xx 11))
    (with-id ((X o x x) (Y o y y) (Z o x y))
      [X Y Z]))
(11 77 27)
```
:::

# Definitions and bindings

A definition gives a name to a binding in the surrounding definition
context. A binding form introduces a new lexical scope. In both cases
the compiler can use a declaration where it sees the binding, including
through a module interface.

Use a definition for a name the rest of the surrounding body should see. Use a
local binding to limit its scope, for example when a temporary value is
meaningful only in one branch.

## Procedures and values

### def

```text
(def name expression)
(def name expression : Type)
(def (name argument ...) body ...)
(def (name argument ...) => Result body ...)
(def {T ...} (name argument ...) => Result body ...)
```

The procedure shorthand binds a lambda. Internal definitions belong to the
body of that lambda. The last expression supplies the results. A declaration
on a variable applies to subsequent assignments too. A result declaration
is a promise to callers, so a body whose inferred result is incompatible
can fail compilation. See [contracts](contracts.md) for the individual
kinds of declaration and the [interpreter](../interpreter.md) for deferred checks.

```scheme
(def (greet (name : :string) (greeting "Hello") end: (end "!"))
  => :string
  (string-append greeting ", " name end))

(greet "Lisp")                      ; "Hello, Lisp!"
(greet "Scheme" "Hi" end: ".")      ; "Hi, Scheme."
```

A bare formal is required. A pair `(name default)` supplies a default
when that position is omitted. A keyword followed by a formal names the
argument at the call site. Use a dotted tail for a list of remaining
arguments. Put positionals before keywords for the common fast path.
A keyword value such as `#f` is still a supplied value.

### define

`(define name expr)` and `(define (name . formals) body ...)` provide
Scheme definition syntax. Use `def` for the full Gerbil signature syntax,
including a type parameter list. A definition introduces a binding even
when an outer scope contains the same spelling.

### lambda and case-lambda

`(lambda formals body ...)` makes a closure over the lexical environment.
The formals can be a list, a dotted list, or a single rest identifier.
Use `(lambda ((x : :string)) => :fixnum (string-length x))` for a typed
anonymous procedure. An inline lambda can also acquire argument information
from a surrounding [Fn contract](contracts.md#fn).

`(case-lambda (formals body ...) ...)` selects a clause by the number of
arguments. Put a catch-all rest clause last. An argument that fails a
contract in the selected clause raises an error. It does not cause a retry
with the next clause.

### def* {#def-star}

```scheme
(def* span
  ((end) (span 0 end))
  ((start end) (- end start)))

(span 12)                           ; 12
(span 5 12)                         ; 7
```

`def*` names a `case-lambda`. Each clause has its own bindings and can
have its own result declaration. Prefer separate clauses when changing
arity changes what an argument means.

### defvalues

`(defvalues (id ...) expr)` binds the results of one evaluation. The
number of results must match the receiving pattern. To consume multiple
values locally, use `let-values` or `let*-values`.

```scheme
(defvalues (q r) (values (quotient 17 5) (remainder 17 5)))
(+ (* 5 q) r)                       ; 17
```

### defconst

`(defconst version 19)` and `(defconst modes '(read write))` introduce
identifier macros. A reference expands to the quoted datum. The definition
requires a literal or a quoted form. For a computed value with runtime
identity use `def` instead. Recompiling clients is necessary when a
constant embedded in their code changes.

### definline

`(definline (name arg ...) => Result body ...)` defines a callable
procedure and makes the body available for expansion at visible direct
calls. The procedure remains usable as a value. The checked signature
applies along both routes. This can save a call across a module boundary
at the cost of more code in clients. Keep the body small and measure
before choosing this over `def`.

## Local scope

### let and let*

```scheme def
(let (x 20) (+ x 2))
(let ((x 20) (y 2)) (+ x y))
(let* ((x 20 : :fixnum) (y (+ x 2))) y)
```

`let` evaluates initializers in the outer scope. Their relative order is
unspecified. `let*` extends the scope after each binding, so later
initializers see earlier variables. A single binding can omit the outer
pair of parentheses. Use `(name expr : Type)` for a checked local and
`(name expr :- Type)` to assert an invariant.

Named `let` binds a local procedure for the body and invokes it with the
initial values. The name is out of scope in the initializers.

```scheme
(let loop ((xs [4 8 15]) (n 0))
  (if (pair? xs) (loop (cdr xs) (+ n 1)) n)) ; 3
```

### letrec and letrec*

All bindings in `(letrec ((id expr) ...) body ...)` are in scope in all
initializers. Use it for mutually recursive procedures. An initializer
must not read a value before initialization. `letrec*` initializes in
sequence and allows a later initializer to read an earlier result.

### let*-values

`(let*-values (((a b) first) ((c d) second)) body ...)` evaluates
`second` in the scope of `a` and `b`. The parallel form `let-values`
evaluates both in the outer scope. Multiple values travel directly from
the producer to the receiving bindings.

### rec

`(rec id expr)` is the expression `(letrec ((id expr)) id)`.
`(rec (id . args) body ...)` constructs a recursive procedure in place.
`(rec (values id ...) expr)` returns the recursive bindings as multiple
values.

```scheme
(map (rec (sum n) (if (zero? n) 0 (+ n (sum (- n 1))))) [1 2 3])
;; (1 3 6)
```

## Assignment

### set!

`(set! id value)` updates an existing binding. The expander records
mutation and rejects assignment to an immutable import. An accessor
application in assignment position selects its setter. For example,
`(set! (vector-ref v i) x)` uses `vector-ref-set!`, an alias of
`vector-set!`. A declared slot supports `(set! point.x 3)`. See
[object access](objects.md) and [setter aliases](runtime-bindings.md).

### values-set!

`(values-set! target ... expr)` captures all results of `expr` into
temporaries before assigning the targets in order. Thus
`(values-set! x y (values y x))` exchanges two variables. If a later
setter raises, earlier writes have already taken effect.

### defmutable and defmutable*

`(defmutable limit 10 : :fixnum)` exposes variable syntax backed by
storage and a setter. Reads use `limit` and writes use `(set! limit 20)`.
`(defmutable* limit 10 : :fixnum)` exposes a getter `(limit)` and
`limit-set!`. Clients can use `(set! (limit) 20)`. Export the public
operations and keep the generated storage private. The setter is the
place to enforce the declared input contract.

# Writing transformers

A macro receives syntax at expansion time and produces syntax to be
expanded in its place. A name from the macro definition keeps its lexical
meaning. A name supplied by the caller keeps the caller's context.
The [expander reference](../expander/README.md) covers the underlying
syntax objects and APIs.

For example, a macro can introduce a temporary named `result` even when the
caller uses the same spelling. Keeping the two contexts distinct is what
prevents the temporary from capturing the caller's reference.

## Pattern transformers

### defrule

```scheme
(defrule (twice expr)
  (let (tmp expr) (+ tmp tmp)))

(let (tmp 10) (twice (+ tmp 1)))     ; 22
```

`defrule` defines a transformer with one pattern. The introduced `tmp`
cannot capture the caller's variable. The initializer ensures that
`expr` runs once. A third part between the pattern and the output
template is a guard evaluated by the expander.

### defrules and define-rules

```scheme
(defrules choose (otherwise)
  ((_ otherwise fallback) fallback)
  ((_ test yes otherwise no)
   (if test yes no)))

(choose #f 1 otherwise 2)            ; 2
```

`(defrules name (literal ...) clause ...)` binds a `syntax-rules`
transformer. The clauses are tried in order. A literal identifier must
match by binding, so a locally rebound `otherwise` can change the match.
`define-rules` is an alias.

### syntax-rules and identifier-rules

A clause has the shape `(pattern template)` or
`(pattern guard template)`. An underscore ignores a position.
`...` repeats the preceding pattern. In the template a repeated pattern
variable must appear under the corresponding repetition. Use
`(define-syntax name (syntax-rules (literal ...) clause ...))` when
constructing the transformer separately.

`identifier-rules` wraps that transformer as a `setq-macro`, allowing
the surrounding assignment machinery to pass it an assignment to an
identifier. Provide patterns for the read and write forms the binding
supports.

## Procedural transformers

### defsyntax and defsyntax%

`(defsyntax (name stx) body ...)` is the procedural shorthand for
`(defsyntax name (lambda (stx) body ...))`. The body runs one phase above
the code it transforms. Use `begin-syntax` for helper definitions or
`(import (for-syntax ...))` to make a library available there. The
bootstrap form `defsyntax%` uses the primitive `lambda%` and can be
used before the ordinary lambda transformer exists.

### syntax-case and defsyntax-case

```scheme
(defsyntax (swap! stx)
  (syntax-case stx ()
    ((_ a b)
     (and (identifier? #'a) (identifier? #'b))
     #'(let (saved a) (set! a b) (set! b saved)))
    (_ (raise-syntax-error #f "expected two identifiers" stx))))

(let ((a 1) (b 2))
  (swap! a b)
  [a b])                             ; (2 1)
```

`(syntax-case input (literal ...) clause ...)` binds pattern variables
in each guard and result expression. The result is computed by ordinary
code at the transformer's phase. A failed guard tries the next pattern.
`(defsyntax-case name (literal ...) clause ...)` supplies the enclosing
transformer and exposes the input as `stx`.

### syntax and syntax/loc

`#'form` abbreviates `(syntax form)`. It substitutes pattern variables
and preserves lexical context for introduced identifiers.
`(syntax/loc source form)` also attaches the source position of
`source` to the generated form. This is useful when an error would
otherwise point to the macro definition. `quasisyntax` is reserved in
this prelude. Use `with-syntax` to splice computed syntax.

### with-syntax and with-syntax*

`(with-syntax ((pattern expression) ...) body ...)` matches computed
syntax against patterns, then evaluates the body with those pattern
variables available. `with-syntax*` nests the bindings so that later
expressions can use earlier patterns.

```scheme
(defsyntax (square stx)
  (syntax-case stx ()
    ((_ expr)
     (with-syntax ((v (genident 'value)))
       #'(let (v expr) (* v v))))))
(square (+ 2 3))                     ; 25
```

### with-identifier and with-identifiers

`(with-identifier (out context part ...) body ...)` builds a name from
components in `context`. `with-identifiers` accepts a list of such
clauses and binds them sequentially. In transformer code, for example,
`(with-identifier (getter #'name #'name "-value") #'getter)` returns
a name derived from a pattern variable.

Special two-element clauses choose the source of a fresh name.
`(out 'local)` uses `syntax-local-temp`, a quasiquoted identifier uses
`genident` and an unquoted identifier uses `syntax-local-introduce`.
Choose context deliberately when generated names form part of a public API.

### with-id

`(with-id ((out context part ...) ...) body ...)` constructs substitutions
at expansion time and applies them to the body syntax. It accepts the
same fresh-name conventions. Use it to generate identifiers in the
expansion of ordinary source. `with-identifiers` instead binds pattern
variables inside the transformer.

### syntax-error

`(syntax-error "message" detail ...)` reports a syntax error when the
form is expanded. Return it in the template of an invalid clause of a
pattern macro. In procedural code call `raise-syntax-error` directly
with the offending syntax so the diagnostic identifies the input.

## Staging expressions

### @eval and eval-when-compile

`(@eval expr)` evaluates `expr` one phase up and quotes its result into
the program. The result must be representable as a literal in the target.
`(eval-when-compile expr)` runs the expression for effect only when the
expander is compiling. The expression left in the program returns void.
Avoid reading machine-specific state into portable output.

### compilation-target? and include-js

`(compilation-target? js)` tests the current compilation target. Use
it in an expansion-time feature expression to select target-specific
syntax before the rest of the form expands.

```scheme
(cond-expand
  (,(compilation-target? js) 'javascript)
  (,(compilation-target? C) 'native)
  (else (syntax-error "unknown compilation target")))
```

`(include-js "lib.js")` reads a JavaScript expression relative to the
source file at compilation time. On the JS target its value is a foreign
object. Expanding it on another target is a syntax error.

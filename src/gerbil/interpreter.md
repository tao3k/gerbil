# The Interpreter

`gxi` evaluates Gerbil one expanded form at a time. This matters when
developing at the REPL, loading a script and running transformers. Evaluating
a form can introduce bindings needed to expand the next one.

A macro defined in one interaction can affect how the next interaction
expands. A procedure defined at the prompt can likewise acquire a contract
that the interpreter checks when the procedure is called.

## From source to a value

1. The reader selected for the language produces syntax objects with source
   locations. The [expander](expander/README.md) resolves identifiers and
   applies transformers in the current context.
2. Gerbil's launcher installs `interpreter-compile` as the value of
   `current-expander-compile`. It checks the expanded form and lowers it to
   the representation accepted by Gambit's evaluator.
3. `current-expander-eval` evaluates that representation. A compiled module
   loaded by the script has already gone through the [compiler](compiler/README.md).
   Importing it does not interpret its original procedure bodies again.

The launcher starts with `gerbil/core`. Use `gxi -l gerbil/base` before
the first expression to select the same prelude that `gxc` uses by default.
An explicit language on a source module determines how the module itself
expands. See [gxi](../tools/gxi.md) for initialization files and options.

## Checks during interpretation

The prelude already generates checks for procedure arguments and explicit
contracts. A small additional pass inspects calls, immutable definitions and
return annotations in the current form. It can follow an immutable alias in
the same definition group even if its definition appears later. A mutable
name can denote a different procedure after assignment.

```scheme
(def (replace! (cell : (Box :string)) value)
  (set-box! cell value))
(def cell (box "old"))
(try (replace! cell 42)
     (catch (e) (unbox cell)))   ; => "old"
```

The declaration on `cell` introduces a component contract. The interpreter
consults the type's operation rules for the resolved setter, its arity and
the receiver's position. The write fails before changing the contents.
A plain `(box "old")` with no such declaration does not constrain future
writes to strings.

The pass uses the declarations available to the expander. It needs no
optimizer sidecars or iterative whole-module inference. A nested module
or transformer is checked in its own context when evaluated.

## Results and tail calls

```scheme
(def (label x) => :string x)
(label "ready")                         ; => "ready"
(try (label 42) (catch (e) 'rejected))   ; => rejected
```

`gxi` accepts the definition and checks the value at the normal exit.
Both `gxc -O0` and `gxc -O1` reject the definition. The body cannot
establish the declared result for every input. An argument declaration
`(x : :string)` would establish it. An explicit check `(: x :string)`
in the body also works if a failure at that point is intentional.

```scheme
(def (seek (xs : List)) => :string
  (if (pair? xs)
    (if (car xs) (car xs) (seek (cdr xs)))
    "missing"))
(seek [#f #f "found"])   ; => "found"
```

This is an interpreter example. The obligation to check a nominal result
follows the branches of `if` and the last expression of a sequence or a
binding form. A call whose declared result already supplies the required
guarantee can stay in tail position. The branch returning an arbitrary
list element still needs a check. Wrapping the entire body in a result
test would force even the recursive branch to return through that test.

A call through an unknown procedure may need a check **after** it
returns. An erased type parameter alone cannot establish that the callee
checked a concrete result. See [what a type promises](../guide/type-semantics.md)
for the scope of these guarantees.

## Interface template definitions

A compiled interface template can supply bindings to a script. Defining a
new interface template directly in `gxi` currently fails when the evaluator
encounters an uninterned binding for its method signatures. Compile the
[template definition](core/templates.md) with `gxc` and import the module
from the script. Ordinary structure templates work in `gxi`.

## interpreter-compile

```scheme
(import :gerbil/expander :gerbil/interpreter)
(def form (quote-syntax (let (x 20) (+ x 2))))
(def expanded (core-expand form))
(def lowered (interpreter-compile expanded))
(eval-syntax form)   ; => 22
```

`(interpreter-compile expanded)` accepts an expanded syntax object. It
creates a binding table for this invocation, inserts the required guards
and returns code for the host evaluator. It does not execute the form.
The result can contain generated identifiers and source records. Use
`eval-syntax` on the original syntax when the goal is to evaluate it.

# Unboxed flonum arithmetic

## Overview

Describe a small arithmetic kernel using flonum expressions. Compiling
for C emits operations on native doubles. The interpreter evaluates the
corresponding Gerbil expressions.

Use `fl!` for a group of updates such as a rotation of two coordinates. Use
`fl-loop` when each step depends on the preceding one and the result you need
is the number of steps completed.

```scheme
(import :std/number/flonum)
```

### Updating two locations together

Read both original values before writing their sum and difference.

```scheme
(def v (f64vector 3. 1.))
(fl! ((a (f64vector-ref v 0))
      (b (f64vector-ref v 1)))
  (f64vector-set! v 0 (+ a b))
  (f64vector-set! v 1 (- a b)))
(f64vector->list v)  ; => (4. 2.)
```

### Counting a bounded recurrence

Starting at 1, each step doubles `x`. The test precedes the update, so
reaching 8 takes three steps.

```scheme
(def steps
  (fl-loop 10 ((x 1.)) ()
    (until (>= x 8.))
    (values (* 2. x))))
steps   ; => 3
```

Expressions admit flonum literals and variables, `f64vector-ref`, binary
`+`, `-`, `*` and `/`, and unary negation. Bind a computed vector or index
outside the block. Each location requires a vector identifier and either
a fixnum literal or an external fixnum variable.

## Exports

| Binding | Purpose |
| --- | --- |
| [`fl!`](#fl) | Update one or more f64vector locations. |
| [`fl-loop`](#fl-loop) | Count completed updates. |

## Reference

### Macros

#### fl!

```scheme def
(fl! ((name expr) ...)
  (f64vector-set! vector index expr) ...)
```

Bind temporaries sequentially as in `let*`. The block checks bounds and output mutability before the first store, then performs stores in order and returns void. Read values into temporaries to preserve the original inputs when vectors alias.

#### fl-loop

```scheme def
(fl-loop limit ((state initial) ...)
  ((tmp expr) ...)
  (until test)
  (values next ...))
```

Supply a nonnegative fixnum bound. Initializers run in parallel binding
scope. Each iteration binds temporaries in sequence and tests `until` with
one of `<`, `<=`, `=`, `>=` or `>`. Supply one next expression per state
variable. All updates see the same old state. Return the number of completed
updates, stopping at the first successful test or the bound.

Keep the bound small enough for responsive scheduling. The native loop
contains no Scheme interrupt poll.

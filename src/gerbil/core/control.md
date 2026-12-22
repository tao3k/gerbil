# Control flow

Only `#f` is false. In particular, zero and the empty list are true.
Many idioms depend on a successful test contributing a useful value.

A lookup that returns a record or `#f` can serve as both the test and the
source of a value. A `cond` clause with `=>` passes the record to the selected
procedure without performing the lookup again.

## Selection

### Logical conjunction and disjunction {#logical}

`(and expr ...)` evaluates left to right until a false result, returning
that result or the last value. `(or expr ...)` stops at the first true
result. Their empty cases are `#t` and `#f` respectively. The final
operand is in tail position when the whole form is.

### when and unless

`(when test body ...)` evaluates the body when the test succeeds.
`unless` reverses the test. On the other branch the result is unspecified.
Use `if` with an alternative when both paths must yield a useful value.

### cond

`(cond clause ...)` tests clauses in order. A clause `(test body ...)`
selects a body, `(test)` returns the successful test value and
`(test => receiver)` passes it to a one-argument procedure. A final
`(else body ...)` provides the default. Write an explicit default when
the result matters.

```scheme
(def (lookup key entries)
  (cond
   ((assq key entries) => (lambda (entry) (cdr entry)))
   (else 'missing)))

(lookup 'rate '((rate . 12)))        ; 12
```

The lookup runs once. For a literal one-argument lambda, the expander
can bind its argument directly to the successful value. This lets dotted
access use type information from the test.

### case

`(case key ((datum ...) body ...) ... (else body ...))` evaluates `key`
once. Each clause contains literal alternatives. A receiver clause
`((datum ...) => proc)` passes the key itself. Use `cond` for computed
tests. The expander can select a more efficient dispatch strategy for
large sets of suitable constants. Hashing a key still requires distinguishing
different datums with the same hash.

```scheme def
(case 'put
  ((get head) 'read)
  ((put post) 'write)
  (else 'unknown))                   ; write
```

### alet, alet* and and-let*

`(alet ((x expr) (y expr)) body ...)` computes the initializers in
parallel scope. The body runs only if all succeed. The single binding
shorthand is `(alet (x expr) body ...)`. A clause `(test)` tests a value
without naming it.

`alet*` makes bindings successively and skips the remaining initializers
on failure. `and-let*` is an alias. A failed step returns `#f`.

```scheme def
(alet* ((pair (assq 'size '((size . 4))))
        (n (cdr pair))
        ((positive? n)))
  (* 2 n))                           ; 8
```

### begin0

`(begin0 first rest ...)` saves the value of `first`, evaluates the
remaining expressions for effect and returns the saved value. Use it to
return an old value after updating a variable. Use `unwind-protect` when
an action must also happen on exceptional exit.

## Iteration

### do and do-while

```scheme def
(do ((i 0 (+ i 1))
     (sum 0 (+ sum i)))
    ((= i 5) sum))                   ; 10
```

`do` tests before each iteration. On success it evaluates the result
expressions after the test. Otherwise it runs the body and computes the
next bindings from the old ones, so `sum` above sees the previous `i`.
Omitting a step keeps the variable's current value.

`do-while` uses the same syntax with a different test. It runs the body
at least once, then **continues** if the test is true and evaluates the
finish expressions if it is false. Steps run only on the continuing path.

### while and until

`(while test body ...)` repeats while `test` is true.
`(until test body ...)` repeats while it is false. Both test before
the body and are intended for side effects. Use a named `let` for loops
that pass state explicitly or return a computed result.

## Dynamic extent

### parameterize

`(parameterize ((parameter value) ...) body ...)` installs dynamic
bindings, nesting them from left to right. A later binding can observe
an earlier one. Procedures called from the body see the new bindings.
Leaving the dynamic extent restores the previous ones.

```scheme def
(def depth (make-parameter 0))
(parameterize ((depth 3)) (depth))   ; 3
(depth)                              ; 0
```

### let/cc

`(let/cc return body ...)` binds the current continuation by calling
`call/cc`. Invoking `return` transfers control to the continuation of
the entire form. A common use is an early exit from nested traversals.

```scheme def
(let/cc found
  (for-each (lambda (n) (when (odd? n) (found n))) [2 4 7 9])
  #f)                                ; 7
```

### try, catch and finally

```scheme
(def (attempt thunk cleanup)
  (try
    (thunk)
    (catch (string? message) (string-append "error: " message))
    (catch (other) (raise other))
    (finally (cleanup))))
```

Handlers consider the raised object in order. `(catch (pred e) body ...)`
binds the object to `e` when the predicate succeeds. `(catch pred => proc)`
passes the **successful predicate result** to `proc`. This distinction
matters for a predicate that returns `#t`. `(catch (e) body ...)` accepts
every object and `(catch _ body ...)` discards it. An unmatched object
is raised again. A handler can supply the result of the entire expression.

The optional `finally` clause must come last. It runs cleanup after the
protected computation, including its handlers. `catch` and `finally`
are clause markers and have no independent expression syntax.

### unwind-protect and unwind-protect!

`(unwind-protect expr cleanup ...)` runs the cleanup on exit, including
an escape via a continuation. The protected extent cannot be reentered.
The `!` variant handles ordinary return and exceptions with less machinery.
Use it only if control cannot escape via a continuation. See
[runtime control flow](../runtime/control-flow.md).

### spawn!

`(spawn! expr ...)` wraps the expressions in a zero-argument procedure,
passes it to `spawn` and returns the thread. Side effects in the body
occur in the new thread. Use `spawn` directly to pass an existing
procedure and arguments.

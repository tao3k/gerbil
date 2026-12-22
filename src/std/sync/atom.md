# Clojure-style Atoms

Atoms provide a way to manage shared, synchronous, independent state,
closely following the API defined by [Clojure](https://clojure.org/reference/atoms).

```scheme
(import :std/sync/atom)
```

Compared to the Clojure atom API, we:
  - prefix all function names with `atom-`;
  - do not support the meta field and the functions `alter-meta!` or `reset-meta!`;
  - replace Clojure `swap-vals!` and `reset-vals!` by our `atom-swap-values!` and `atom-reset-values!`
    that return values rather than vectors;
  - rename `add-watch` and `remove-watch` to `atom-add-watch!` and `atom-remove-watch!`
    with the `atom-` prefix and the `!` suffix;
  - do not have generic functions that work on multiple kinds of "references"
    but only one set of functions for atoms;
  - also export `atom-increment!` for the common case.

The module also provides `AtomicCounter`, a lock-free fixnum counter.
You create an atom with `atom`, and can access its state with `atom-deref`.
Just like Clojure atoms and other references, our atoms support validators:
functions that validate new values.
To change the value of an atom, you can use `atom-swap!` or its variants
`atom-swap-values!`, `atom-reset!`, `atom-reset-values!`,
and for number-valued atoms, `atom-increment!`,
that will atomically change the value to which the atom is set,
by applying a transformation function to the old value
and checking that the atom’s validator accepts the new value.
A lower-level `atom-compare-and-set!` is also provided.
Changes to atoms are always applied in a sequence of disjoint computations,
free of race conditions.

::: warning
Unlike the Clojure implementation, our current implementation does not retry,
though we do not guarantee not to change in the future to match Clojure.
Unlike in Clojure, it is thus acceptable for the change function to have side-effects,
though it is not recommended, in case this behavior changes.
:::

## Migration notes

In v0.19 this module moved from `:std/misc/atom`, and `atomic-counter` was replaced by
`AtomicCounter` and `increment-atomic-counter!`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`AtomicCounter`](#atomiccounter) | Construct an atomic counter. |
| [`atom`](#atom) | Create a synchronized cell. |
| [`atom-add-watch!`](#atom-add-watch) | Register a watch. |
| [`atom-compare-and-set!`](#atom-compare-and-set) | Update only on a match. |
| [`atom-deref`](#atom-deref) | Read the value. |
| [`atom-increment!`](#atom-increment) | Increment an atom. |
| [`atom-remove-watch!`](#atom-remove-watch) | Remove a watch. |
| [`atom-reset!`](#atom-reset) | Replace the value. |
| [`atom-reset-values!`](#atom-reset-values) | Replace and retrieve both values. |
| [`atom-swap!`](#atom-swap) | Apply an update. |
| [`atom-swap-values!`](#atom-swap-values) | Update and retrieve both values. |
| [`atom-validator`](#atom-validator) | Read the validator. |
| [`atom-validator-set!`](#atom-validator-set) | Replace the validator. |
| [`atom?`](#atom-1) | Recognize an atom. |
| [`increment-atomic-counter!`](#increment-atomic-counter) | Increment the counter. |
| [`increment-atomic-counter-by-1!`](#increment-atomic-counter-by-1) | Increment by one. |

## Reference

### Types and templates

#### AtomicCounter

```scheme def
(defstruct AtomicCounter (v) final: #t constructor: :init!)
```

```scheme def
(AtomicCounter (initial-value : :fixnum := 0))
(AtomicCounter? obj)
```

A fixnum counter that is incremented with a lock-free compare-and-swap,
cheaper than an atom when all you need is a shared count.
`AtomicCounter` is a struct; its constructor takes an optional fixnum
`initial-value`, which defaults to `0`.

### Procedures

#### atom

```scheme def
(def (atom (initial-value (void)) validator: (validator #f)))
```

Creates a new atom, a box that atomically changes value.
If no `initial-value` is provided, `(void)` is used (Clojure has no default initial-value).

A `validator:` keyword argument can specify a validator
(defaults to `#f` which designates a validator that always says "yes").
The validator takes a new value and returns true if it is accepted.
If the validator returns `#f` or throws, the value is rejected and the atom is left unmodified;
furthermore, after releasing the lock and allowing other threads to modify the atom,
an exception is raised for the caller of the modifying function:
either the exception thrown by the validator, if any,
or a `ContractViolation` error raised if the validator returned `#f`.

Similar to Clojure’s `atom`.

::: tip Examples:
```scheme
> (import :std/iter :std/sync/atom)
> (def a (atom 0))
> (def workers (for/collect (i (in-range 100)) (spawn atom-swap! a 1+)))
> (begin (for-each thread-join! workers) (atom-deref a))
100
```
:::

#### atom-add-watch!

```scheme def
(def (atom-add-watch! a key fn))
```

Adds a `watch-function` to an `atom`, identified by given `key`.
The `watch-function` must be a function of 4 args:
the `key`, the `atom`, its `old-state`, its `new-state`.
Whenever the `atom`’s state is changed,
after the new value has been validated,
each of the registered watches will have their functions called,
in an unspecified order, while the `atom` lock is still held
(so no changes to the `atom` are allowed in the watches themselves,
though they may send asynchronous messages or spawn threads that
will cause a cascade of further changes).
Keys must be unique per atom, and can be used to remove the watch with
`atom-remove-watch!`, but are otherwise considered opaque
by the watch mechanism.
Similar to Clojure’s `add-watch` function.

::: warning
It is unspecified whether the state has been modified yet,
so use `old-state` and `new-state` rather than `atom-deref`.
Note also that watch functions may be called from multiple threads
simultaneously.
In the current implementation, the state will already have been modified
and no threads will be spawned, but there is no guarantee we won’t change that.
:::

::: tip Examples:
```scheme
> (import :std/sync/atom :std/list/list)
> (def transitions [])
> (def a (atom 1))
> (void (atom-add-watch! a 'record-transitions
          (lambda (_k _a old new) (push! [old new] transitions))))
> (atom-swap! a (cut * 2 <>))
2
> (atom-swap! a (cut * 2 <>))
4
> transitions
((2 4) (1 2))
> (void (atom-remove-watch! a 'record-transitions))
> (atom-swap! a (cut * 2 <>))
8
> transitions
((2 4) (1 2))
```
:::

#### atom-compare-and-set!

```scheme def
(def (atom-compare-and-set! a old-val new-val))
```

Atomically sets the value of `atom` to `newval` if and only if the
current value of the atom is identical to `oldval`,
and the new value passes the `atom`’s validator (see the `atom` function above).
Returns `#t` if set happened, else `#f`
(but still throws an exception in case of validation error).
Similar to Clojure `compare-and-set!`.

::: tip Examples:
```scheme
> (import :std/sync/atom)
> (def a (atom 42))
> (atom-compare-and-set! a 42 23)
#t
> (atom-deref a)
23
> (atom-compare-and-set! a 42 24)
#f
> (atom-deref a)
23
```
:::

#### atom-deref

```scheme def
(atom-deref atom)
```

Returns the current value of `atom`. Similar to Clojure’s `deref`.

::: tip Examples:
```scheme
> (atom-deref (atom 42))
42
```
:::

#### atom-increment!

```scheme def
(def (atom-increment! atom (increment 1)))
```

Increments the `atom` value by the specified `increment`, or by `1` if left unspecified.
Return the new value. Common special case for a numeric (often integer) atom.

::: tip Examples:
```scheme
> (import :std/sync/atom)
> (def a (atom -1))
> (atom-increment! a)
0
> (atom-increment! a)
1
> (atom-increment! a 10)
11
```
:::

#### atom-remove-watch!

```scheme def
(def (atom-remove-watch! a key))
```

Removes a watch function to an `atom`, the one associated to the given `key` if any.
Similar to Clojure’s `remove-watch` function.
See example for `atom-add-watch!` above.

#### atom-reset!

```scheme def
(def (atom-reset! a new-val))
```

Sets the atom to the provided new value,
if it passes the `atom`’s validator (see the `atom` function above),
Ensures that no other access is made to the atom in the middle of a reset.
Returns the new value.

::: tip Examples:
```scheme
> (import :std/sync/atom)
> (def a (atom 42))
> (atom-reset! a 23)
23
> (atom-deref a)
23
```
:::

#### atom-reset-values!

```scheme def
(def (atom-reset-values! a new-val))
```

Similar to `atom-reset!` but returns two values, the old and the new.
Similar to Clojure `reset-vals!` but returns values instead of a vector.

::: tip Examples:
```scheme
> (import :std/sync/atom)
> (def a (atom 42))
> (atom-reset-values! a 23)
42
23
> (atom-deref a)
23
```
:::

#### atom-swap!

```scheme def
(def* atom-swap!
  ((a f))
  ((a f val))
  ((a f val . rest)))
```

Applies the `function` to the value currently in the `atom` (and any extra `arg`s), and,
if it passes the `atom`’s validator (see the `atom` function above),
sets the `atom` to the new value.
Ensures that no other access is made to the `atom` in the middle of a swap.
Returns the new value.

::: tip Examples:
```scheme
> (def a (atom 3))
> (atom-swap! a (cut * 2 <>))
6
```
:::

#### atom-swap-values!

```scheme def
(def* atom-swap-values!
  ((a f))
  ((a f val))
  ((a f val . rest)))
```

Similar to `atom-swap!` but returns two values, the old and the new values.
Similar to Clojure’s `swap-vals!` but returns two values rather than a vector of size 2.

::: tip Examples:
```scheme
> (import :std/sync/atom)
> (def a (atom 6))
> (atom-swap-values! a (cut * 2 <>))
6
12
```
:::

#### atom-validator

```scheme def
(atom-validator atom)
```

Access the current atom’s validator, a function that takes a new value as argument
and returns a true value iff the atom will accept that value.
The value `#f` is a stand-in for not doing any validation,
which is equivalent to the function `true` that accepts every value.
Similar to Clojure `get-validator`.

::: tip Examples:
```scheme
> (import :std/sync/atom)
> (def a (atom 42 validator: number?))
> (atom-reset! a 1)
1
> (atom-validator a)
#<procedure #6 number?>
> (atom-reset! a "foo")
*** ERROR IN __with-lock --
*** ERROR IN "sync/atom.ss"@49.29-49.41 [ContractViolation]: contract violation
--- irritants: update-atom! expectation: "valid atom value" "foo"
```
:::

#### atom-validator-set!

```scheme def
(atom-validator-set! atom validator)
```

Modify the current `atom`’s `validator`, a function that takes a new value as argument
and returns a true value iff the `atom` will accept that value.
The value `#f` is a stand-in for not doing any validation,
which is behaviorally equivalent to the function `true` that accepts every value.
The current value is grandfathered and not validated;
the `validator` is not validated for whether it accepts the current value.
The function is not guaranteed to return any specific value.
Similar to Clojure `set-validator!`.

::: tip Examples:
```scheme
> (import :std/sync/atom)
> (def a (atom 42 validator: number?))
> (atom-reset! a 1)
1
> (void (atom-validator-set! a string?))
> (atom-reset! a "foo")
"foo"
> (atom-reset! a 2)
*** ERROR IN __with-lock --
*** ERROR IN "sync/atom.ss"@49.29-49.41 [ContractViolation]: contract violation
--- irritants: update-atom! expectation: "valid atom value" 2
```
:::

#### atom?

```scheme def
(atom? a)
```

Returns `#t` if `a` is an atom, `#f` otherwise.

::: tip Examples:
```scheme
> (import :std/sync/atom)
> (atom? (atom))
#t
> (atom? 42)
#f
```
:::

#### increment-atomic-counter!

```scheme def
(def (increment-atomic-counter! (counter : AtomicCounter) (increment : :fixnum := 1))
  => :fixnum)
(def (increment-atomic-counter-by-1! (counter : AtomicCounter))
  => :fixnum)
```

Atomically adds the fixnum `increment` to `counter`
and returns the value it had *before* the increment.
`increment-atomic-counter-by-1!` is the same with an increment of `1`.

::: tip Examples:
```scheme
> (import :std/sync/atom)
> (def c (AtomicCounter))
> (increment-atomic-counter! c)
0
> (increment-atomic-counter! c)
1
> (increment-atomic-counter! c 10)
2
> (increment-atomic-counter-by-1! c)
12
> (increment-atomic-counter! (AtomicCounter 42))
42
```
:::

#### increment-atomic-counter-by-1!

```scheme def
(def (increment-atomic-counter-by-1! (counter : AtomicCounter))
  => :fixnum)
```

Increment the supplied atomic counter by one.

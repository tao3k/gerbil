# Special Objects

Gerbil distinguishes a missing argument from an explicit `#f`, the end of
input and an unspecified result. Use [absent-value](#absent-value) when
your procedure must tell omission from a value supplied by its caller.

A lookup illustrates the difference. A caller may explicitly choose `#f` as
the value to return for a missing key. The procedure still needs to recognize
the call that supplied no default at all.

## absent-obj

Gambit primitives use `#!absent` to signal an omitted optional argument.
Take care when using it as a parameter default in Gerbil. Consider a procedure that forwards its default.

```scheme
(def (received x) (eq? x absent-obj))
(def (forward (x absent-obj)) (received x))
```

When loaded from source, `(forward)` raises a wrong-arity error because the
interpreter treats the forwarded argument as missing. Compiling the same
module with `gxc` gives `#t`. Even a procedure that only compares its
optional parameter with `eq?` can encounter this problem. Use
`absent-value` for an omission marker in Gerbil code.

## absent-value

Gerbil uses this sentinel for missing hash entries and omitted keyword
arguments. It is an ordinary value that can be passed between procedures
in both interpreted and compiled code. Use it when `#f` is a valid
argument and omission has a different meaning. Passing `absent-value`
explicitly to a keyword parameter selects its default.

See [`value->option`](../../std/struct/option.md)
for an example that distinguishes omission from an explicit `#f`.

## Constant procedures and identity

```text
(def (true . args) => :true)
(def (false . args) => :false)
(def (void . args) => :void)
(def (true? obj) => :boolean)
(def (void? obj) => :boolean)
(def {T} (identity (x : T)) => T)
```

`true`, `false` and `void` ignore their arguments and return `#t`,
`#f` and `#!void` respectively. The arguments are still evaluated.
`true?` recognizes exactly `#t`. `void?` recognizes `#!void`.
`identity` returns its one argument unchanged.

A declaration of `=> :void` on an arbitrary procedure gives the caller
no information about the value returned. Use `(void)` to produce the
specific value `#!void`. A reader signals end of input with `#!eof`,
which `eof-object?` recognizes.

## Parameter markers

`dssl-object?` recognizes the three argument markers. Each individual
predicate takes one object and returns a `:boolean`.

| Test | Marker |
| --- | --- |
| `dssl-key-object?` | `#!key` |
| `dssl-optional-object?` | `#!optional` |
| `dssl-rest-object?` | `#!rest` |

## Immediate values

`(immediate? obj)` reports whether a value has an immediate representation.
This depends on the target. For instance, a fixnum is immediate on the
native backend.

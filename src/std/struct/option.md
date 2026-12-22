# Optional values

## Overview

An absent option is `#f`. A present option wraps its payload in an
instance of `SomeOf`, so even `(Some #f)` represents a present value.

Consider a configuration file with a boolean switch. An omitted setting can
inherit a default, while an explicit false must override it. Use `option-map`
to transform a supplied value without having to handle the missing case at
every step.

```scheme
(import :std/struct/option)
```

### Transforming a present value

Use `option-map` when the result fits the same concrete type. Use
`option-bind` when the procedure can change the payload type or fail.

```scheme
(def n (:> Count (value->option 4)))
(Count? (option-map 1+ n))                 ; => #t
(option-ref n)                             ; => 4
(option->list (Some #f))                   ; => (#f)
(option->list #f)                          ; => ()
(option-ref (option-bind n (lambda (x) (Some (number->string x))))) ; => "4"
```

A match can unpack a concrete option directly.

```scheme
(match (Some #f) ((Some x) (list x)))      ; => (#f)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`SomeOf`](#someof) | Choose the type of the payload. |
| [`Some`](#some), [`Some::t`](#some), [`make-Some`](#some), [`Some?`](#some), [`Some-value`](#some) | Wrap and extract any value, including `#f`. |
| [`option->list`](#option-list) | Produce zero or one element. |
| [`option-bind`](#option-bind) | Chain optional operations. |
| [`option-for-each`](#option-for-each) | Act on a present value. |
| [`option-get`](#option-get) | Use a false default. |
| [`option-map`](#option-map) | Preserve the wrapper type. |
| [`option-map/list`](#option-maplist) | Collect optional results. |
| [`option-ref`](#option-ref) | Extract the payload. |
| [`option-ref/else`](#option-refelse) | Compute a default on demand. |
| [`option?`](#option) | Recognize an option. |
| [`value->option`](#value-option) | Translate a sentinel. |

## Reference

### Types and templates

#### SomeOf

```scheme def
(deftemplate {T} SomeOf
  (struct ()
    ((value : T))
    transparent: #t final: #t))
```

In `(SomeOf T)`, `T` is the type of a present value. For example,
`(Count 4)` holds a fixnum. Absence is still represented by `#f`.

```scheme
(definstance Count (SomeOf :fixnum))
(Count-value (Count 4))   ; => 4
```

#### Some

```scheme def
(definstance Some (SomeOf :t))
```

`(Some value)` builds a transparent, final struct. Pass `make-Some` as a procedure. `Some::t` is the concrete descriptor, `Some?` its predicate and `Some-value` its accessor. Named instances such as `Count` have their own predicates and accessors.

### Procedures

#### option->list

```scheme def
(def {T} (option->list (opt :? (SomeOf T)))
  => (:- (List T)))
```

Return an empty list for absence or a singleton containing the payload.

#### option-bind

```scheme def
(def {T S} (option-bind (opt :? (SomeOf T))
                        (f   : (Fn (T) S)))
  => (:- (Maybe S)))
```

Return `#f` on absence. Otherwise return `(f value)`, which must itself be an option. The option argument comes first.

#### option-for-each

```scheme def
(def {T} (option-for-each (f   : (Fn (T) :t))
                          (opt :? (SomeOf T)))
  => :void)
```

Call `f` once with the payload if present. Ignore its result.

#### option-get

```scheme def
(def {T} (option-get (opt :? (SomeOf T)))
  => (:- (Maybe T)))
```

Return the payload or `#f`. This loses the distinction between absence and a present `#f`.

#### option-map

```scheme def
(def {S} (option-map (f   : :procedure)
                     (opt : S))
  => (:- S))
```

For a present option, allocate a fresh instance of the same type with `f` applied to the payload. The result must satisfy that type’s payload contract. Return `#f` for absence.

#### option-map/list

```scheme def
(def {T R} (option-map/list (f     : (Fn (T) (Maybe (SomeOf R))))
                            (items :^ (List T)))
  => (Maybe Some))
```

Apply `f` from left to right until the first absent result, then return `#f`. On success return a plain `Some` holding the list of payloads in order. An empty input succeeds.

#### option-ref

```scheme def
(def* {T D} option-ref
  (((opt :? (SomeOf T)))
   => (:- T))
  (((opt :? (SomeOf T)) (default : D))
   => (:- (U T D))))
```

On absence, return `default` if supplied or raise a `ContextError`. The default expression is evaluated before the call.

#### option-ref/else

```scheme def
(def {T D} (option-ref/else (opt      :? (SomeOf T))
                            (fallback : (Fn () D)))
  => (:- (U T D)))
```

Invoke `fallback` with no arguments only if the option is absent. Otherwise return the payload.

#### option?

```scheme def
(def (option? obj)
  => :boolean)
```

Accept `#f` and all instances of `SomeOf`.

#### value->option

```scheme def
(definline {T :> Result : (SomeOf T) := Some}
  (value->option value (absent #f))
  => (Maybe Result))
```

Return `#f` if `value` is `eqv?` to `absent`. Otherwise wrap it in `Some` or the instance selected by `:>`. Supply a different sentinel to admit a present `#f`.

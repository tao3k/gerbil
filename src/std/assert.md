# Assertions

## Overview

The `:std/assert` module provides the `assert!` macro which can be used to certify certain
conditions in a program and fail with a useful error message if the condition is not satisfied.

Place an assertion where an assumption first becomes important. For example, a
merge step that expects two sorted runs can check that invariant before
combining them, while the inputs are still available for inspection.

```scheme
(import :std/assert)
```

### Example

```scheme
> (assert! #f)
*** ERROR -- Assertion failed (console)@9.10: #f

> (assert! (< 42 0) "that's an impossibility")
*** ERROR -- Assertion failed that's an impossibility: (< 42 0)
  42 => 42
  0 => 0

```

## Exports

| Binding | Purpose |
| --- | --- |
| [`assert!`](#assert) | Check an invariant. |
| [`assertion-failed?`](#assertion-failed) | Recognize a failed assertion. |

## Reference

### Macros

#### assert!
```scheme def
(assert! condition-expr [message-expr extra-expr ...])
```

Raises an error when the `condition-expr` evaluates to false.
If the `message-expr` and `extra-expr`s are provided, their
values will be included in the error message.

### Procedures

#### assertion-failed?

```scheme def
(def assertion-failed? AssertionFailed?)
```

`(assertion-failed? obj)` recognizes the exception raised by a failed `assert!`.

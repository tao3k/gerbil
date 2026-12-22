# The Standard Testing Library

Group related checks into test cases and suites. A check can compare a
result, apply a predicate, inspect printed output or expect an exception.
The [test runner](../tools/gxtest.md) discovers exported suites in test modules.

Start by checking a single call and its expected result. If several cases
exercise the same behavior, give them a suite name so a failure identifies the
operation as well as the expression that failed.

```scheme
(import :std/test)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`check`](#check) | Check an expression. |
| [`check-eq?`](#check-eq) | Test identity. |
| [`check-equal?`](#check-equal) | Test structural equality. |
| [`check-eqv?`](#check-eqv) | Test equivalence. |
| [`check-exception`](#check-exception) | Check a raised exception. |
| [`check-not-eq?`](#check-not-eq) | Test distinct identity. |
| [`check-not-equal?`](#check-not-equal) | Test structural inequality. |
| [`check-not-eqv?`](#check-not-eqv) | Test inequivalence. |
| [`check-output`](#check-output) | Check printed output. |
| [`check-predicate`](#check-predicate) | Check a predicate. |
| [`checkf`](#checkf) | Check with a supplied comparison. |
| [`test-case`](#test-case) | Define a test case. |
| [`test-suite`](#test-suite) | Group related tests. |

## Reference

### Macros

#### check
```scheme def
(check expr => value)
(check expr => value :: equality-function)
(check expr ? predicate)
(check equality-function expr value)
```

Evaluates an `expr` and asserts that its value is the expected one:
- the first form uses `equal?` to compare the result of `expr` with the expected value.
- the second form uses a custom equality predicate to compare the result of `expr` with `value`.
- the third form applies the predicate `predicate`.
- the fourth form compares the result with `value` using the equality function `equality-function`.

#### check-eq?
```scheme def
(check-eq? expr value)
```

Equivalent to `(checkf eq? expr value)`.

#### check-equal?
```scheme def
(check-equal? expr value)
```

Equivalent to `(checkf equal? expr value)`.

#### check-eqv?
```scheme def
(check-eqv? expr value)
```

Equivalent to `(checkf eqv? expr value)`.

#### check-exception
```scheme def
(check-exception expr exn-pred)
```

Evaluates `expr` and asserts that it raises an exception that satisfies the predicate `exn-pred`.

#### check-not-eq?
```scheme def
(check-not-eq? expr value)
```

Equivalent to `(checkf (? not eq?) expr value)`.

#### check-not-equal?
```scheme def
(check-not-equal? expr value)
```

Equivalent to `(checkf (? not equal?) expr value)`.

#### check-not-eqv?
```scheme def
(check-not-eqv? expr value)
```

Equivalent to `(checkf (? not eqv?) expr value)`.

#### check-output
```scheme def
(check-output expr output)
```

Evaluates `expr` capturing its output and asserts it is equal to the expected `output`.

#### check-predicate
```scheme def
(check-predicate expr pred)
```

Evaluates `expr` and asserts that its value satisfies the predicate `pred`.

#### checkf
```scheme def
(checkf equality-predicate expr value)
```

Evaluates expr and asserts that the the value is as expected, using the equality-predicate.

#### test-case

```scheme def
(test-case description body ...)
```

Creates a new test case, with the body executed in a thunk.

#### test-suite

```scheme def
(test-suite description case ...)
```

Creates a test suite with one ore more test cases.

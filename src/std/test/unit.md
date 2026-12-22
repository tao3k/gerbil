# Unit test checks

Checks evaluate an expression and report a failure to the active test case.
Choose the comparison appropriate to the expected value or check for a
particular exception.

Choose a check that describes the expected behavior precisely. A comparison
can report the actual and expected values, while a predicate check leaves room
for several valid results.

```scheme
(import :std/test/unit)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`binary-not`](#binary-not) | Construct a two-argument predicate that negates the given comparison. |
| [`check`](#check) | Check an expression. |
| [`check-codec`](#check-codec) | Check encoding, decoding or both for a series of examples. |
| [`check-eq?`](#check-eq) | Test identity. |
| [`check-equal?`](#check-equal) | Test structural equality. |
| [`check-eqv?`](#check-eqv) | Test equivalence. |
| [`check-exception`](#check-exception) | Check a raised exception. |
| [`check-function`](#check-function) | Check successive calls to one function against expected results or expected exception predicates. |
| [`check-not-eq?`](#check-not-eq) | Test distinct identity. |
| [`check-not-equal?`](#check-not-equal) | Test structural inequality. |
| [`check-not-eqv?`](#check-not-eqv) | Test inequivalence. |
| [`check-output`](#check-output) | Check printed output. |
| [`check-predicate`](#check-predicate) | Check a predicate. |
| [`checkf`](#checkf) | Check with a supplied comparison. |
| [`deftest-suite`](#deftest-suite) | Define a named test suite with the given description and body. |
| [`do-check!`](#do-check) | Generate a check that retains its source context for reporting failures. |
| [`do-check-exception`](#do-check-exception) | Require the expression to raise an exception accepted by the predicate. |
| [`do-check-output`](#do-check-output) | Capture the expression's text output and compare it with the expectation. |
| [`do-check-output-u8vector`](#do-check-output-u8vector) | Capture the expression's byte output and compare it with the expected byte vector. |
| [`do-check-predicate`](#do-check-predicate) | Evaluate the expression and apply the predicate to its result. |
| [`do-check-value`](#do-check-value) | Compare the result and expected value with the supplied equality predicate. |
| [`multicheck`](#multicheck) | Expand a sequence of argument and expectation groups using the supplied check patterns. |
| [`test-case`](#test-case) | Define a test case. |
| [`test-suite`](#test-suite) | Group related tests. |
| [`equal-values?`](#equal-values) | Compare multiple values element by element in order, using `equal?` for ordinary results. |
| [`verbose`](#verbose) | Print a diagnostic line and flush the output when the verbosity test succeeds. |

See also [The Standard Testing Library](../test.md).

## Reference

### Macros

#### binary-not

```scheme def
(binary-not =?)
```

Construct a two-argument predicate that negates the given comparison.

#### check

```scheme def
(check expr => value)
(check expr => value :: eqf)
(check  expr ? pred)
(check expr =>! exn-pred)
(check eqf expr value)
```

See [`check`](../test.md#check) in the The Standard Testing Library reference.

#### check-codec

```scheme def
(check-codec encoder decoder x ...)
```

Check encoding, decoding or both for a series of examples. Use `<=>` to check both
directions of a pair.

#### check-eq?

```scheme def
(check-eq? expr value)
```

See [`check-eq?`](../test.md#check-eq) in the The Standard Testing Library reference.

#### check-equal?

```scheme def
(check-equal? expr value)
```

See [`check-equal?`](../test.md#check-equal) in the The Standard Testing Library reference.

#### check-eqv?

```scheme def
(check-eqv? expr value)
```

See [`check-eqv?`](../test.md#check-eqv) in the The Standard Testing Library reference.

#### check-exception

```scheme def
(check-exception expr exn-pred)
```

See [`check-exception`](../test.md#check-exception) in the The Standard Testing Library reference.

#### check-function

```scheme def
(check-function fun x ...)
```

Check successive calls to one function against expected results or expected
exception predicates.

#### check-not-eq?

```scheme def
(check-not-eq? expr value)
```

See [`check-not-eq?`](../test.md#check-not-eq) in the The Standard Testing Library reference.

#### check-not-equal?

```scheme def
(check-not-equal? expr value)
```

See [`check-not-equal?`](../test.md#check-not-equal) in the The Standard Testing Library reference.

#### check-not-eqv?

```scheme def
(check-not-eqv? expr value)
```

See [`check-not-eqv?`](../test.md#check-not-eqv) in the The Standard Testing Library reference.

#### check-output

```scheme def
(check-output expr output)
```

See [`check-output`](../test.md#check-output) in the The Standard Testing Library reference.

#### check-predicate

```scheme def
(check-predicate expr pred)
```

See [`check-predicate`](../test.md#check-predicate) in the The Standard Testing Library reference.

#### checkf

```scheme def
(checkf eqf expr value)
```

See [`checkf`](../test.md#checkf) in the The Standard Testing Library reference.

#### deftest-suite

```scheme def
(deftest-suite name desc body rest ...)
```

Define a named test suite with the given description and body.

#### do-check!

```scheme def
(do-check! ctx expr body rest ...)
```

Generate a check that retains its source context for reporting failures.

#### do-check-exception

```scheme def
(do-check-exception ctx expr exn-pred)
```

Require the expression to raise an exception accepted by the predicate.

#### do-check-output

```scheme def
(do-check-output ctx expr output)
```

Capture the expression's text output and compare it with the expectation.

#### do-check-output-u8vector

```scheme def
(do-check-output-u8vector ctx expr output)
```

Capture the expression's byte output and compare it with the expected byte vector.

#### do-check-predicate

```scheme def
(do-check-predicate ctx expr pred)
```

Evaluate the expression and apply the predicate to its result.

#### do-check-value

```scheme def
(do-check-value ctx expr value =?)
```

Compare the result and expected value with the supplied equality predicate.

#### multicheck

```scheme def
(multicheck (((argpat ... kw respat) template) ...) x ...)
```

Expand a sequence of argument and expectation groups using the supplied check
patterns. A dangling group is a syntax error.

#### test-case

```scheme def
(test-case desc body rest ...)
```

See [`test-case`](../test.md#test-case) in the The Standard Testing Library reference.

#### test-suite

```scheme def
(test-suite desc body rest ...)
```

See [`test-suite`](../test.md#test-suite) in the The Standard Testing Library reference.

### Procedures

#### equal-values?

```scheme def
(def (equal-values? a b))
```

Compare multiple values element by element in order, using `equal?` for ordinary
results.

#### verbose

```scheme def
(def (verbose . args))
```

Print a diagnostic line and flush the output when the verbosity test succeeds.

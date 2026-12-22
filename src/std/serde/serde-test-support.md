# Serialization test types

## Overview

These records and table instances exercise reconstruction of typed objects
in the serialization tests.

A useful round-trip test checks more than field equality. For example, after
decoding a `Counts` table, verify that it still satisfies `Counts?` and
accepts the same kinds of entries.

```scheme
(import :std/serde/serde-test-support)
```

### Fixtures

`A` is transparent and implements `C`. `B` is opaque. `Counts` is a
named instance of `(Table :string :fixnum)`, so tests can check the
concrete table type as well as the entries after a round trip.

## Exports

| Binding | Purpose |
| --- | --- |
| [`A`](#a) | Transparent test object whose `b` slot supplies the result of the interface method. |
| [`B`](#b) | Test object that requires an empty `x` slot on input and initializes it during validation. |
| [`C`](#c) | Test interface for checking that an interface wrapper still dispatches after reconstruction. |
| [`Counts`](#counts) | Named string-to-fixnum table used to check preservation of a concrete table type. |

See also [Serialization](../serde.md).

## Reference

### Types and templates

#### A

```scheme def
(defclass A (b)
  transparent: #t)
```

Transparent test object whose `b` slot supplies the result of the interface
method.

#### B

```scheme def
(defclass B (x)
  transparent: #f)
```

Test object that requires an empty `x` slot on input and initializes it during
validation.

#### C

```scheme def
(interface C
  (foo!))
```

Test interface for checking that an interface wrapper still dispatches after
reconstruction.

#### Counts

```scheme def
(definstance Counts (Table :string :fixnum))
```

Named string-to-fixnum table used to check preservation of a concrete table type.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| [`A`](#a) | [`C`](#c), [`ObjectDeserializer`](interface.md#objectdeserializer) |
| [`B`](#b) | [`ObjectDeserializer`](interface.md#objectdeserializer) |

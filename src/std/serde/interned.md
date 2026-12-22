# Interned names

## Overview

Symbols and keywords can occur repeatedly in a serialized graph. The
representation cache lets the writer reuse their encoded names.

A table with thousands of records may repeat the same handful of field names.
Caching their encoded forms saves the writer from converting each name to
bytes for every record.

```scheme
(import :std/serde/interned)
```

### Cached representations

The same name may require different output when written as a token,
a quoted symbol or a string. Each entry keeps those byte sequences
separate. `do-write-interned-symbolic` selects a representation by slot,
fills the slot on the first write and reuses the bytes on later writes.
The cache is registered with the [cache manager](../cache.md).

## Exports

| Binding | Purpose |
| --- | --- |
| [`interned-symbolic-repr`](#interned-symbolic-repr) | Holds the encoded spellings of an interned symbol or keyword for reuse across writes. |
| [`InternedReprCache`](#internedreprcache) | Associates interned names with their cached representations. |
| [`do-write-interned-symbolic`](#do-write-interned-symbolic) | Write a cached spelling when available, computing it with the supplied writer on a cache miss. |

See also [Serialization](../serde.md).

## Reference

### Types and templates

#### interned-symbolic-repr

```scheme def
(defclass interned-symbolic-repr
  ((format        :- :u8vector)
   (format/quote  :- :u8vector)
   (format/string :- :u8vector))
  final: #t)
```

Holds the encoded spellings of an interned symbol or keyword for reuse across
writes.

#### InternedReprCache

```scheme def
(defstruct (InternedReprCache Cache)
  (table)
  final: #t)
```

Associates interned names with their cached representations.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| [`InternedReprCache`](#internedreprcache) | `CacheOps` |

### Macros

#### do-write-interned-symbolic

```scheme def
(do-write-interned-symbolic writer obj write-method slot)
```

Write a cached spelling when available, computing it with the supplied writer on a
cache miss.

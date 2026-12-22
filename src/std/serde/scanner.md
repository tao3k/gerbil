# Object scanners

## Overview

A scanner exposes a value's children to the traversal. The traversal owns
identity tracking, allowing the same scanner to participate in different
write contexts.

When writing a scanner for a tree, expose the child nodes even if you expect
the tree to be acyclic. Two branches can share a subtree, and the scan needs
to see both edges to preserve that sharing.

```scheme
(import :std/serde/scanner)
```

### Adding a scanner

```scheme
(import :std/serde/scan)
(defstruct parcel (payload))
(defscanner parcel (self ctx path)
  (scan-object! self.payload ctx path)
  (void))
```

A scanner visits its children by calling `scan-object!` with the supplied
context and path. The traversal has already added the current object to
the path. Calling the child’s scanner directly would skip identity tracking.

The standard slot scanner visits printable slots unless the context
requests all slots. With compression enabled it also scans slot names,
which may appear elsewhere as ordinary symbols.

## Exports

| Binding | Description |
| --- | --- |
| [`defscanner`](#defscanner) | Define the traversal for a class. |
| [`do-scan-vector`](#do-scan-vector) | Visit the elements of a vector. |
| [`scan-object-slots`](#scan-object-slots) | Traverse the selected fields of an object. |

See also [Serialization](../serde.md).

## Reference

### Macros

#### defscanner

```scheme def
(defscanner klass (self ctx path) body ...)
```

Define a graph scanner for a type by specifying how to visit its children.

#### do-scan-vector

```scheme def
(do-scan-vector v ctx path len ref)
```

Visit the objects stored at successive vector indices.

### Procedures

#### scan-object-slots

```scheme def
(def (scan-object-slots klass obj
                        (ctx  :  ScanContext)
                        (path :^ List)))
```

Visit the values in the slots selected for serialization.

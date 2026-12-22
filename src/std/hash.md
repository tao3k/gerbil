# Hash tables

The prelude supplies hash tables, constructors and basic operations.
Import `:gerbil/runtime/hash` for the `Table` template in scripts.
Import `:std/hash/misc` for transformations and updates that combine
several of those operations. Use a [red-black tree](struct/rbtree.md)
if the ordering of keys is part of the interface.

## Modules

| Import | Use it to |
| --- | --- |
| [`:std/hash/misc`](hash/misc.md) | Compare tables, invert mappings, restrict keys and compute missing entries. |
| [`:std/hash/types`](hash/types.md) | Describe underlying storage classes for low-level uses such as serialization. |

## Typed tables

```scheme
(import :gerbil/runtime/hash)
(definstance Counts (Table :symbol :fixnum))
(def counts (:> Counts (make-hash-table)))
(hash-put! counts 'ready 3)
(hash-ref counts 'ready)           ; => 3
(hash-ref counts 'missing 'none)   ; => none
```

The value contract governs entries in the table. The default supplied to
`hash-ref` can have its own type. See the [type system](../guide/type-system.md)
for named instances and result selection with `:>`.

# Native table classes

These partial class descriptions let low-level code identify native hash
table storage, for example during serialization. Use a `Table` interface for
ordinary lookup and mutation.

A reader reconstructing a saved table needs to know which comparison the
original table used. These descriptions let it distinguish, for example, an
`eq?` table from an `eqv?` table even when both are empty.

```scheme
(import :std/hash/types)
```

## Exports

| Binding | Description |
| --- | --- |
| [`eq-hash-table`](#eq-hash-table) | Compile-time type information for the underlying `eq-hash-table` storage. |
| [`eqv-hash-table`](#eqv-hash-table) | Compile-time type information for the underlying `eqv-hash-table` storage. |
| [`gc-hash-table`](#gc-hash-table) | Compile-time type information for the underlying `gc-hash-table` storage. |
| [`hash-table`](#hash-table) | Compile-time type information for the underlying `hash-table` storage. |
| [`immediate-hash-table`](#immediate-hash-table) | Compile-time type information for the underlying `immediate-hash-table` storage. |
| [`string-hash-table`](#string-hash-table) | Compile-time type information for the underlying `string-hash-table` storage. |
| [`symbol-hash-table`](#symbol-hash-table) | Compile-time type information for the underlying `symbol-hash-table` storage. |

See also [Hash tables](../hash.md).

## Reference

### Types and templates

#### eq-hash-table

```scheme def
(defsyntax eq-hash-table
  (make-class-type-info
   id: 'eq-hash-table::t
   name: 'eq-hash-table
   struct?: #t
   super: [(quote-syntax hash-table)]
   type-descriptor: (quote-syntax eq-hash-table::t)
   precedence-list: [(quote-syntax hash-table::t)
                     (quote-syntax objectt::t)
                     (quote-syntax t::t)]))
```

Compile-time type information for the underlying `eq-hash-table` storage.

#### eqv-hash-table

```scheme def
(defsyntax eqv-hash-table
  (make-class-type-info
   id: 'eqv-hash-table::t
   name: 'eqv-hash-table
   struct?: #t
   super: [(quote-syntax hash-table)]
   type-descriptor: (quote-syntax eqv-hash-table::t)
   precedence-list: [(quote-syntax hash-table::t)
                     (quote-syntax objectt::t)
                     (quote-syntax t::t)]))
```

Compile-time type information for the underlying `eqv-hash-table` storage.

#### gc-hash-table

```scheme def
(defsyntax gc-hash-table
  (make-class-type-info
   id: 'gc-hash-table::t
   name: 'gc-hash-table
   struct?: #t
   super: [(quote-syntax hash-table)]
   type-descriptor: (quote-syntax gc-hash-table::t)
   precedence-list: [(quote-syntax hash-table::t)
                     (quote-syntax objectt::t)
                     (quote-syntax t::t)]))
```

Compile-time type information for the underlying `gc-hash-table` storage.

#### hash-table

```scheme def
(defsyntax hash-table
  (make-class-type-info
   id: 'hash-table::t
   name: 'hash-table
   struct?: #t
   super: [(quote-syntax :t)]
   type-descriptor: (quote-syntax hash-table::t)
   precedence-list: [(quote-syntax objectt::t)
                     (quote-syntax t::t)]))
```

Compile-time type information for the underlying `hash-table` storage.

#### immediate-hash-table

```scheme def
(defsyntax immediate-hash-table
  (make-class-type-info
   id: 'immediate-hash-table::t
   name: 'immediate-hash-table
   struct?: #t
   super: [(quote-syntax hash-table)]
   type-descriptor: (quote-syntax immediate-hash-table::t)
   precedence-list: [(quote-syntax hash-table::t)
                     (quote-syntax objectt::t)
                     (quote-syntax t::t)]))
```

Compile-time type information for the underlying `immediate-hash-table`
storage.

#### string-hash-table

```scheme def
(defsyntax string-hash-table
  (make-class-type-info
   id: 'string-hash-table::t
   name: 'string-hash-table
   struct?: #t
   super: [(quote-syntax hash-table)]
   type-descriptor: (quote-syntax string-hash-table::t)
   precedence-list: [(quote-syntax hash-table::t)
                     (quote-syntax objectt::t)
                     (quote-syntax t::t)]))
```

Compile-time type information for the underlying `string-hash-table`
storage.

#### symbol-hash-table

```scheme def
(defsyntax symbol-hash-table
  (make-class-type-info
   id: 'symbol-hash-table::t
   name: 'symbol-hash-table
   struct?: #t
   super: [(quote-syntax hash-table)]
   type-descriptor: (quote-syntax symbol-hash-table::t)
   precedence-list: [(quote-syntax hash-table::t)
                     (quote-syntax objectt::t)
                     (quote-syntax t::t)]))
```

Compile-time type information for the underlying `symbol-hash-table`
storage.

# Ordering symbolic values

The comparisons apply string ordering to symbol or keyword names. Case and
character order follow the underlying string comparison.

A command dispatcher can keep symbols as its lookup keys and still print a
help page in alphabetical order. Pass `symbol<?` to the sort and convert the
names to text only when writing them.

```scheme
(import :std/string/symbol)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`defsymbolic`](#defsymbolic) | Define a comparison on symbols or keywords using their names. |
| [`compare-symbolic`](#compare-symbolic) | Build a comparison on symbol and keyword names. |
| [`keyword<=?`](#keyword) | Test whether the first keyword name precedes or equals the second in lexicographic order. |
| [`keyword<?`](#keyword-p) | Test whether the first keyword name precedes the second in lexicographic order. |
| [`keyword>=?`](#keyword-p-1) | Test whether the first keyword name follows or equals the second in lexicographic order. |
| [`keyword>?`](#keyword-p-1-1) | Test whether the first keyword name follows the second in lexicographic order. |
| [`symbol<=?`](#symbol) | Test whether the first symbol name precedes or equals the second in lexicographic order. |
| [`symbol<?`](#symbol-p) | Test whether the first symbol name precedes the second in lexicographic order. |
| [`symbol>=?`](#symbol-p-1) | Test whether the first symbol name follows or equals the second in lexicographic order. |
| [`symbol>?`](#symbol-p-1-1) | Test whether the first symbol name follows the second in lexicographic order. |

See also [Strings, symbols and paths](../string.md).

## Reference

### Macros

#### defsymbolic

```scheme def
(defsymbolic name T string-e string-cmp)
```

Define a two-argument comparison for the given symbolic type by applying a string
comparison to the two names.

### Procedures

#### compare-symbolic

```scheme def
(def {T} (compare-symbolic (string-e : (Fn (T) :string))
                           (cmp-e    : (Fn (:string :string) :boolean)))
  => (Fn (T T) :boolean))
```

Build a comparison procedure that converts both operands to names and applies the
supplied string comparison.

#### keyword<=?

```scheme def
(def (keyword<=? (x : :keyword) (y : :keyword)) => :boolean)
```

Test whether the first keyword name precedes or equals the second in lexicographic
order.

#### keyword<? {#keyword-p}

```scheme def
(def (keyword<? (x : :keyword) (y : :keyword)) => :boolean)
```

Test whether the first keyword name precedes the second in lexicographic order.

#### keyword>=? {#keyword-p-1}

```scheme def
(def (keyword>=? (x : :keyword) (y : :keyword)) => :boolean)
```

Test whether the first keyword name follows or equals the second in lexicographic
order.

#### keyword>? {#keyword-p-1-1}

```scheme def
(def (keyword>? (x : :keyword) (y : :keyword)) => :boolean)
```

Test whether the first keyword name follows the second in lexicographic order.

#### symbol<=?

```scheme def
(def (symbol<=? (x : :symbol) (y : :symbol)) => :boolean)
```

Test whether the first symbol name precedes or equals the second in lexicographic
order.

#### symbol<? {#symbol-p}

```scheme def
(def (symbol<? (x : :symbol) (y : :symbol)) => :boolean)
```

Test whether the first symbol name precedes the second in lexicographic order.

#### symbol>=? {#symbol-p-1}

```scheme def
(def (symbol>=? (x : :symbol) (y : :symbol)) => :boolean)
```

Test whether the first symbol name follows or equals the second in lexicographic
order.

#### symbol>? {#symbol-p-1-1}

```scheme def
(def (symbol>? (x : :symbol) (y : :symbol)) => :boolean)
```

Test whether the first symbol name follows the second in lexicographic order.

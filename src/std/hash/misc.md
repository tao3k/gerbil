# Hash-table utilities

These utilities accept any instance of `Table`. Filtering, restricting keys,
and merging preserve the concrete type of the source or base table.
Operations that change key or value types use a general `equal?` table for
named inputs by default. For an ordinary `HashTable`, inversion and
`hash-key-value-map` keep its comparison function.

```scheme
(import :std/hash/misc)
```

Supply a destination to choose the result type. The operation inserts into
that table, checks its key and value contracts, and returns the same object.

```scheme
(definstance Counts (Table :string :fixnum))
(definstance Names (Table :fixnum :string))
(def counts (:> Counts (make-hash-table-string)))
(hash-put! counts "one" 1)
(def names (:> Names (make-hash-table)))
(invert-hash counts to: names)
(hash-ref names 1)  ;; => "one"
```

Iteration over a locked table holds its read lock. `hash-new` and `hash-copy`
reuse that locker. With a nonrecursive lock, supply an independently locked
destination to filters and other operations that write during traversal.
If the traversal itself must access the same table, take an explicit
snapshot with `hash->list` first.

## Migration notes

When porting from v0.18, replace the `:std/misc/hash` import with
`:std/hash/misc` and rename calls to `hash-ref/default` to `hash-ref/else`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`hash->list/sort`](#hash-listsort) | Collect sorted entries. |
| [`hash-empty?`](#hash-empty) | Test for no bindings. |
| [`hash-ensure-modify!`](#hash-ensure-modify) | Modify an entry in place. |
| [`hash-ensure-ref`](#hash-ensure-ref) | Ensure a binding exists. |
| [`hash-ensure-removed!`](#hash-ensure-removed) | Ensure a key is absent. |
| [`hash-filter`](#hash-filter) | Keep matching entries. |
| [`hash-get-set!`](#hash-get-set) | Exchange a binding with a false default. |
| [`hash-key-value-map`](#hash-key-value-map) | Transform keys and values. |
| [`hash-merge/override`](#hash-mergeoverride) | Merge with replacement. |
| [`hash-merge/override!`](#hash-mergeoverride-1) | Merge into an existing table. |
| [`hash-ref-set!`](#hash-ref-set) | Exchange a binding with an explicit default. |
| [`hash-ref/else`](#hash-refelse) | Compute a missing value lazily. |
| [`hash-remove`](#hash-remove) | Omit a key. |
| [`hash-remove-value`](#hash-remove-value) | Omit a value. |
| [`hash-restrict-keys`](#hash-restrict-keys) | Keep selected keys. |
| [`hash-value-map`](#hash-value-map) | Transform values. |
| [`hash=?`](#hash-and-equal-hash), [`equal-hash?`](#hash-and-equal-hash) | Compare mappings. |
| [`invert-hash`](#invert-hash) | Exchange keys and values. |
| [`invert-hash/fold`](#invert-hashfold) | Combine keys with a common value. |
| [`invert-hash<-vector`](#invert-hash-vector) | Invert vector-valued bindings. |
| [`invert-hash<-vector/fold`](#invert-hash-vectorfold) | Combine keys under vector elements. |

## Reference

### Procedures

#### hash->list/sort

```scheme def
(def {K V} (hash->list/sort (h    : (Table K V))
                            (pred : (Fn (K K) :t)))
  => (:- (AList K V)))
```

Similar to `hash->list` and `table->list`,
this function returns a list of the key-value pairs in the *hash* table,
but also sorts this list by keys according to the provided predicate *pred*.

::: tip Examples:
```scheme
> (hash->list/sort (hash (3 "c") (4 "d") (1 "a") (2 "b")) <)
((1 . "a") (2 . "b") (3 . "c") (4 . "d"))
```
:::

#### hash-empty?

```scheme def
(def {K V} (hash-empty? (h : (Table K V)))
  => :boolean)
```

Return true if *hash* is empty.

#### hash-ensure-modify!

```scheme def
(def {K V} (hash-ensure-modify! (table    : (Table K V))
                                (key      : K)
                                (default  : (Fn () V))
                                (function : (Fn (V) V)))
  => (:- V))
```

Modify entry for *key* in *hash*.
If no entry exists yet, call the provided thunk to compute a *default* value.
Return the new value, after modification.

#### hash-ensure-ref

```scheme def
(def {K V} (hash-ensure-ref (h       : (Table K V))
                            (key     : K)
                            (default : (Fn () V)))
  => (:- V))
```

Checks whether the given *key* is present in the *table*.
If it is, return the associated value.
If it is not, call the *default* thunk,
associate its return value to the key in the table,
and then return the value.

#### hash-ensure-removed!

```scheme def
(def {K V} (hash-ensure-removed! (table : (Table K V))
                                 (key   : K))
  => (:- (Values (Maybe V) :boolean)))
```

Remove from the *hash* any entry with the given *key*, and return two values:
(a) the value that was removed, if any, or `#f` if none was found, and
(b) a boolean that tells if there was a value.

#### hash-filter

```scheme def
(def {K V} (hash-filter (from : (Table K V))
                        (pred : (Fn (K V) :t))
                        (to   : (Table K V) := (hash-new from)))
  => (:- (Table K V)))
```

Return a new hash-table that has a subset of the key-value pairs in the original *hash*,
those for which the predicate *pred* returns true when called with the key and value as its two arguments.

If the *to* argument is provided, it is used instead of a new hash-table,
which allows to pre-populate it, use a different equality predicate than `equal?`,
or to specify weakness.

#### hash-get-set!

```scheme def
(def {K V} (hash-get-set! (h : (Table K V)) (key : K) (value : V)) => :void)
```

*hash-get-set!* is a synonym for *hash-put!* that makes it possible to
`(set! (hash-get h k) v)`.

::: tip Examples:
```scheme
> (def h (hash))
> (hash-get-set! h 2 "b")
> (hash-get h 2)
"b"
> (set! (hash-get h 2) "B")
> (hash-get h 2)
"B"
```
:::

#### hash-key-value-map

```scheme def
(def {K V L W} (hash-key-value-map (f    : (Fn (K V) (Maybe (Pair L W))))
                                   (from : (Table K V))
                                   (to   : (Table L W) := (new-result-table from)))
  => (:- (Table L W)))
```

Modifies the *to* hash-table
by calling a function *fun* on each key value pair of hash-table *from*
(passed as two arguments *key* and *value*), which must return either `#f` or a cons pair `(k1 . v1)`
that will be added to the destination hash-table *to*.
If a key *k1* appears multiple times, it is not guaranteed which will present in the end,
only that one of them will.

::: tip Examples:
```scheme
> (hash->list/sort
    (hash-key-value-map
     (lambda (k v) (and (even? v) (cons (/ v 2) (string-append k k))))
     (hash ("a" 1) ("b" 2) ("c" 3) ("d" 4) ("e" 5) ("f" 6))) <)
((1 . "bb") (2 . "dd") (3 . "ff"))
```
:::

#### hash-merge/override

```scheme def
(def {K V} (hash-merge/override (h : (Table K V)) . rest)
  => (:- (Table K V)))
```

Similar to `hash-merge`, creates a new hash-table with the contents of all the arguments provided,
but in case a same key is present in multiple arguments, choose the value in the rightmost argument
(instead of the leftmost as with `hash-merge`).

#### hash-merge/override!

```scheme def
(def {K V} (hash-merge/override! (h : (Table K V)) . rest)
  => (:- (Table K V)))
```

Similar to `hash-merge!`, modifies the first *hash* table by updating it with the contents
of all the other arguments provided; however, as with `hash-merge/override`,
in case a same key is present in multiple arguments, choose the value in the rightmost argument
(instead of the leftmost as with `hash-merge`).

#### hash-ref-set!

```scheme def
(def* hash-ref-set!
  ((h k v))
  ((h k _d v)))
```

*hash-ref-set!* is a variant of *hash-put!* that makes it possible to
`(set! (hash-ref h k) v)` or `(set! (hash-get h k default) v)`.

::: tip Examples:
```scheme
> (def h (hash))
> (hash-ref-set! h "a" 1)
> (hash-get h "a")
1
> (set! (hash-ref h "b") 2)
> (hash-get h "b")
2
> (defrules post-increment! () ((p x) (p x 1)) ((p x y ...) (begin0 x (set! x (+ x y ...)))))
> (post-increment! (hash-ref h "a") 10)
1
> (post-increment! (hash-ref h "a" 0))
11
> (post-increment! (hash-ref h "c" 0))
0
> (post-increment! (hash-ref h "c" 0))
1
```
:::

#### hash-ref/else

```scheme def
(def {K V D} (hash-ref/else (h        : (Table K V))
                            (key      : K)
                            (fallback : (Fn () D)))
  => (:- (U V D)))
```

Returns the value stored at `key`, including `#f`. If the key is missing
or its stored value is the runtime sentinel `absent-value`, calls
`(fallback)` and returns its result without inserting it into the table.

#### hash-remove

```scheme def
(def {K V} (hash-remove (from : (Table K V))
                        (pred : (Fn (K V) :t))
                        (to   : (Table K V) := (hash-new from)))
  => (:- (Table K V)))
```

Return a new hash-table that has a subset of the key-value pairs in the original *hash*,
those for which the predicate *pred* returns false when called with the key and value as its two arguments.

If the *to* argument is provided, it is used instead of a new hash-table,
which allows to pre-populate it, use a different equality predicate than `equal?`,
or to specify weakness.

#### hash-remove-value

```scheme def
(def {K V} (hash-remove-value (from  : (Table K V))
                              (value #f)
                              (to    : (Table K V) := (hash-new from)))
  => (:- (Table K V)))
```

Return a new hash-table that has a subset of the key-value pairs in the original *hash*,
those for which the value is different (not `equal?`) to the given argument *val*.

If the *to* argument is provided, it is used instead of a new hash-table,
which allows to pre-populate it, to specify weakness, or
to use a different equality predicate than `equal?`
(beware though that comparison is still with `equal?` ---
for a different one, use `hash-remove` instead with a suitable predicate).

#### hash-restrict-keys

```scheme def
(def {K V} (hash-restrict-keys (from : (Table K V))
                               (keys :^ (List K)))
  => (:- (Table K V)))
```

Returns a new hash-table *hash-1* that has a subset of the keys in *hash*,
associated to the same values as in *hash*.
The key restriction is specified as a list *key-list* of acceptable keys;
if the key in the list is present, the key-value pair is copied to the new table;
if it is not present, it is ignored.

#### hash-value-map

```scheme def
(def {K V L W} (hash-value-map (h      : (Table K V))
                               (f      : (Fn (V) W))
                               to: (to : (Table L W) := (make-hash-table)))
  => (:- (Table L W)))
```

For each binding in *hash*, store the original key and the result of applying
*fun* to its value in *to*. The default destination is a fresh `equal?` table.

#### hash=? and equal-hash?

```scheme def
(def {K V L W} (hash=? (a : (Table K V))
                       (b : (Table L W)))
  => (:- :boolean))
(def (equal-hash? a b)
  => :boolean)
```

`hash=?` compares tables of the same concrete class by their bindings.
Different classes compare unequal immediately, even when both tables are
empty or both declarations use the same key and value types. Nested tables
follow the same rule. `equal-hash?` also accepts arbitrary inputs and returns
`#f` if either argument is not a table.

#### invert-hash

```scheme def
(def {K V L W} (invert-hash (from   : (Table K V))
                            to: (to : (Table L W) := (new-result-table from)))
  => (:- (Table L W)))
```

Returns the inverse of a *hash* table:
a hash-table *hash-1* whose keys are the values of those of *hash*,
each mapped to one value that is a key that *hash* associates to the value.
If the key is unique, it will be used; if it isn't, any single of those keys may be used.

If an existing hash-table is passed as a *to* argument, it will be used as hash-table populated
with those inverse keys, instead of a new equal-hash-table.
This feature can notably be used to provide a hash-table with different equality predicate,
or a weak hash-table, or one that is already populated for other reasons.

#### invert-hash/fold

```scheme def
(def {K V L W} (invert-hash/fold (from       : (Table K V))
                                 to: (to     : (Table L W) := (new-result-table from))
                                 nil: (nil [])
                                 cons: (cons : (Fn (:t :t) :t) := cons))
  => (:- (Table L W)))
```

Returns the inverse of a *hash* table:
a hash-table *hash-1* whose keys are the values of those of *hash*,
each mapped to a value that is fold of all keys that *hash* associates to the value.
By default, the fold consists in consing those keys into a list, in an unspecified order.
It could instead create a hash-table of those keys, or a sorted list or tree of them, etc.

If an existing hash-table is passed as a *to* argument, it will be used as hash-table populated
with those inverse keys, instead of a new equal-hash-table.
This feature can notably be used to provide a hash-table with different equality predicate,
or a weak hash-table, or one that is already populated for other reasons.

#### invert-hash<-vector

```scheme def
(def {K W} (invert-hash<-vector (from         : :vector)
                                start: (start : :fixnum := 0)
                                end: (end     : :fixnum := (vector-length from))
                                to: (to       : (Table K W) := (make-hash-table size: (- end start)))
                                key: (key     : :procedure := identity))
  => (:- (Table K W)))
```

Returns the inverse of the section of a *vector* in the given range from *start* included to *end* excluded,
a hash-table *hash* whose keys are extracted from values of those of *vector* by the function *key*
(that defaults to *identity*, i.e. the value itself is the key),
each mapped to one value that is an index that *vector* associates to the value.
If several indices produce the same key, the last index wins.

If an existing hash-table is passed as a *to* argument, it will be used as hash-table populated
with those inverse keys, instead of a new equal-hash-table.
This feature can notably be used to provide a hash-table with different equality predicate,
or a weak hash-table, or one that is already populated for other reasons.

#### invert-hash<-vector/fold

```scheme def
(def {K W} (invert-hash<-vector/fold (from         : :vector)
                                     start: (start : :fixnum := 0)
                                     end: (end     : :fixnum := (vector-length from))
                                     to: (to       : (Table K W) := (make-hash-table size: (- end start)))
                                     key: (key     : :procedure := identity)
                                     nil: (nil [])
                                     cons: (cons   : (Fn (:fixnum :t) :t) := cons))
  => (:- (Table K W)))
```

Returns the inverse of the section of a *vector* in the given range from *start* included to *end* excluded,
a hash-table *hash* whose keys are extracted from values of those of *vector* by the function *key*
(that defaults to *identity*, i.e. the value itself is the key),
each mapped to one value that is an index that *vector* associates to the value.
Each time an index is found for a given key, it is combined together with previous indexes found
using the function *cons* (which defaults to actual `cons`),
with the value *nil* (which defaults to empty list `()`) being assumed as the initial value
before any index is found.
If an existing hash-table is passed as a *to* argument, it will be used as hash-table populated
with those inverse indexes, instead of a new equal-hash-table.
This feature can notably be used to provide a hash-table with different equality predicate,
or a weak hash-table, or one that is already populated for other reasons.

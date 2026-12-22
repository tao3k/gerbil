# Least recently used caches

Keep a bounded set of key-value pairs. A lookup or update promotes an
entry to the front. Inserting a new key at capacity evicts the entry at
the back. The cache uses a hash table for lookup and a doubly linked list
for recency, so both operations take constant time on average.

Inspecting a cache can itself change what will be evicted next. Take a
snapshot with `lru-cache->list` when reporting its contents so that
observation leaves the recency order intact.

```scheme
(import :std/struct/lru)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`LRUCacheOf`](#lrucacheof) | Choose the key and value types. |
| [`LRUCache`](#lrucache), [`LRUCache?`](#lrucache), [`make-LRUCache`](#lrucache), [`LRUCache-size`](#lrucache), [`LRUCache-cap`](#lrucache) | Create a cache for arbitrary keys and values. |
| [`in-lru-cache-keys`](#in-lru-cache-keys) | Iterate over keys. |
| [`in-lru-cache-values`](#in-lru-cache-values) | Iterate over values. |
| [`lru-cache->list`](#lru-cache-list) | Snapshot entries in recency order. |
| [`lru-cache-flush!`](#lru-cache-flush) | Discard all bindings. |
| [`lru-cache-fold`](#lru-cache-fold) | Accumulate most recent first. |
| [`lru-cache-foldr`](#lru-cache-foldr) | Accumulate least recent first. |
| [`lru-cache-for-each`](#lru-cache-for-each) | Visit most recent first. |
| [`lru-cache-get`](#lru-cache-get) | Look up with a false default. |
| [`lru-cache-put!`](#lru-cache-put) | Insert or replace a binding. |
| [`lru-cache-ref`](#lru-cache-ref) | Look up a key and promote it. |
| [`lru-cache-remove!`](#lru-cache-remove) | Forget a binding. |
| [`lru-cache-walk`](#lru-cache-walk) | Walk the cache for effect. |

## Reference

### Types and templates

#### LRUCacheOf

```scheme def
(deftemplate {K V} LRUCacheOf
  (struct ()
    ((ht   :- NodeTable)
     (hd   :- (Maybe Node))
     (tl   :- (Maybe Node))
     (size : :fixnum)
     (cap  : :fixnum))
    constructor: :init!
    final: #t))
```

`Node` and `NodeTable` are private to the cache. Use the cache operations to
maintain both the key index and the recency order.

In `(LRUCacheOf K V)`, `K` is the key type and `V` the value type.
Here `Sizes` maps symbols to fixnums. Its constructor takes the capacity.

```scheme
(definstance Sizes (LRUCacheOf :symbol :fixnum))
(def sizes (Sizes 2))
```

#### LRUCache

```scheme def
(definstance LRUCache (LRUCacheOf :t :t))
```

`(LRUCache cap)` and `(make-LRUCache cap)` take a fixnum greater than one.
Keys compare by `equal?`. `LRUCache?` recognizes this concrete instance.
`LRUCache-size` and `LRUCache-cap` return its current count and capacity.
For a typed cache such as `Sizes`, the corresponding accessors are
`Sizes-size` and `Sizes-cap`.

### Implemented interfaces

Every instance of [`LRUCacheOf`](#lrucacheof) implements [`Iterable`](../iter.md#iterable).
Its [`Iterator`](../iter.md#iterator) yields `(key . value)` pairs, most
recently used first. Traversal leaves recency unchanged.

#### Which entry gets evicted?

```scheme
(lru-cache-put! sizes 'a 10)
(lru-cache-put! sizes 'b 20)
(lru-cache-ref sizes 'a)         ; => 10
(lru-cache-put! sizes 'c 30)
(lru-cache-get sizes 'b)         ; => #f
(lru-cache->list sizes)          ; => ((c . 30) (a . 10))
```

Reading `a` protects it from the next eviction. Avoid a lookup on the same cache
during traversal because a successful lookup rearranges the links. Use `lru-cache->list` to
take a snapshot before changing the cache.

### Procedures

#### in-lru-cache-keys

```scheme def
(def {K V} (in-lru-cache-keys (lru : (LRUCacheOf K V)))
  => Iterator)
```

Start at the most recently used key. Each step follows a live link without promoting the entry.

#### in-lru-cache-values

```scheme def
(def {K V} (in-lru-cache-values (lru : (LRUCacheOf K V)))
  => Iterator)
```

Visit values in the same order as `in-lru-cache-keys`, including repeats.

#### lru-cache->list

```scheme def
(def {K V} (lru-cache->list (lru : (LRUCacheOf K V)))
  => (:- (AList K V)))
```

Return a fresh association list with the most recently used entry first. Keys and values are shared.

#### lru-cache-flush!

```scheme def
(def {K V} (lru-cache-flush! (lru : (LRUCacheOf K V)))
  => :void)
```

Reset the count to zero and keep the capacity.

#### lru-cache-fold

```scheme def
(def {K V I R} (lru-cache-fold (proc : (Fn (K V (U I R)) R))
                               (iv   : I)
                               (lru  : (LRUCacheOf K V)))
  => (:- (U I R)))
```

Starting with `iv`, replace the accumulator with `(proc key value acc)` for each entry. Return the final accumulator.

#### lru-cache-foldr

```scheme def
(def {K V I R} (lru-cache-foldr (proc : (Fn (K V (U I R)) R))
                                (iv   : I)
                                (lru  : (LRUCacheOf K V)))
  => (:- (U I R)))
```

Like `lru-cache-fold` starting at the eviction candidate. An empty cache yields `iv`.

#### lru-cache-for-each

```scheme def
(def {K V} (lru-cache-for-each (proc : (Fn (K V) :t))
                               (lru  : (LRUCacheOf K V)))
  => :void)
```

Call `(proc key value)` for each entry, ignoring the results.

#### lru-cache-get

```scheme def
(def {K V} (lru-cache-get (lru : (LRUCacheOf K V))
                          (key : K))
  => (Maybe V))
```

Like `lru-cache-ref` with `#f` as default. A stored `#f` still counts as a hit.

#### lru-cache-put!

```scheme def
(def {K V} (lru-cache-put! (lru : (LRUCacheOf K V))
                           (key : K)
                           (val : V))
  => :void)
```

Make `key` the most recently used entry. Replacing an existing value never evicts another key.

#### lru-cache-ref

```scheme def
(def* {K V D} lru-cache-ref
  (((lru : (LRUCacheOf K V)) (key : K))
   => (:- V))
  (((lru : (LRUCacheOf K V)) (key : K) (default : D))
   => (:- (U V D))))
```

On a hit return the value. On a miss return `default`, or raise an `UnboundKeyError` when no default was supplied.

#### lru-cache-remove!

```scheme def
(def {K V} (lru-cache-remove! (lru : (LRUCacheOf K V))
                              (key : K))
  => :void)
```

Remove the entry for `key` if present. A missing key has no effect.

#### lru-cache-walk

```scheme def
(def {K V} (lru-cache-walk (proc : (Fn (K V) :t))
                           (lru  : (LRUCacheOf K V)))
  => :void)
```

Equivalent to `lru-cache-for-each` with the same argument order.

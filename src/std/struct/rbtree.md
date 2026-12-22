# Red-black trees

An ordered map with logarithmic lookup, insertion and deletion. Nodes
are persistent. Updating a tree replaces its root, sharing unaffected
branches with earlier versions.

A tree is useful when you need both individual lookups and a sorted listing.
Insert names as they arrive, then traverse the keys with `in-rbtree-keys`. The
tree maintains their order between updates.

```scheme
(import :std/struct/rbtree)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`RBTreeOf`](#rbtreeof) | Choose the key and value types. |
| [`RBTree`](#rbtree), [`RBTree?`](#rbtree), [`make-RBTree`](#rbtree), [`RBTree-cmp`](#rbtree) | Create a tree with a supplied key ordering. |
| [`in-rbtree-keys`](#in-rbtree-keys) | Iterate over keys. |
| [`in-rbtree-values`](#in-rbtree-values) | Iterate over values. |
| [`list->rbtree`](#list-rbtree) | Build from an association list. |
| [`rbtree->list`](#rbtree-list) | List entries in ascending order. |
| [`rbtree->listr`](#rbtree-listr) | List entries in descending order. |
| [`rbtree-clear!`](#rbtree-clear) | Discard all bindings. |
| [`rbtree-copy`](#rbtree-copy) | Create an independent tree. |
| [`rbtree-empty?`](#rbtree-empty) | Test the root. |
| [`rbtree-fold`](#rbtree-fold) | Accumulate in ascending order. |
| [`rbtree-foldr`](#rbtree-foldr) | Accumulate in descending order. |
| [`rbtree-for-each`](#rbtree-for-each) | Visit in ascending key order. |
| [`rbtree-for-eachr`](#rbtree-for-eachr) | Visit in descending key order. |
| [`rbtree-get`](#rbtree-get) | Look up with a false default. |
| [`rbtree-put`](#rbtree-put) | Build a tree with a binding. |
| [`rbtree-put!`](#rbtree-put-destructive) | Set a binding in place. |
| [`rbtree-ref`](#rbtree-ref) | Look up a key. |
| [`rbtree-remove`](#rbtree-remove) | Return a tree without a key. |
| [`rbtree-remove!`](#rbtree-remove-destructive) | Remove a key in place. |
| [`rbtree-size`](#rbtree-size) | Count entries. |
| [`rbtree-update`](#rbtree-update) | Compute a replacement. |
| [`rbtree-update!`](#rbtree-update-destructive) | Compute and install a replacement. |
| [`string-cmp`](#string-cmp) | Order strings lexicographically. |
| [`symbol-cmp`](#symbol-cmp) | Order symbols by name. |
| [`symbol-hash-cmp`](#symbol-hash-cmp) | Order symbols by hash. |

## Reference

### Types and templates

#### RBTreeOf

```scheme def
(deftemplate {K V} RBTreeOf
  (struct ()
    (root
     (cmp : (Fn (K K) :t)))
    final: #t constructor: :init!))
```

In `(RBTreeOf K V)`, `K` is the key type and `V` the value type.
Here `Counts` maps symbols to fixnums. Pass a comparator for symbols to
`(Counts symbol-cmp)` or select `Counts` with `:>` when building a tree from a list.

```scheme
(definstance Counts (RBTreeOf :symbol :fixnum))
(rbtree-empty? (Counts symbol-cmp))   ; => #t
```

#### RBTree

```scheme def
(definstance RBTree (RBTreeOf :t :t))
```

`(RBTree cmp)` and `(make-RBTree cmp)` create an empty tree.
`(cmp a b)` must return a negative, zero or positive fixnum according as
`a` precedes, equals or follows `b`. A zero result identifies the same key.
A boolean ordering such as `<` does not meet this contract.
`RBTree?` recognizes the default instance and `RBTree-cmp` returns its comparator.

### Implemented interfaces

Every instance of [`RBTreeOf`](#rbtreeof) implements two interfaces.

| Interface | Behavior |
| --- | --- |
| [`Iterable`](../iter.md#iterable) | Yields `(key . value)` pairs in ascending key order through an [`Iterator`](../iter.md#iterator). |
| [`Table`](../hash.md#typed-tables) | Supports lookup, mutation, traversal, copying and construction through a table view. Changes through that view affect the tree. |

#### Keeping an earlier version

```scheme
(import :std/iter)

(def initial (:> Counts (list->rbtree symbol-cmp '((b . 2) (a . 1)))))
(def current (rbtree-update initial 'b 1+))
(rbtree-put! current 'c 4)
(rbtree->list initial)                       ; => ((a . 1) (b . 2))
(rbtree->list current)                       ; => ((a . 1) (b . 3) (c . 4))
(for/collect (k (in-rbtree-keys current)) k) ; => (a b c)
```

Use operations ending in `!` when all aliases of the tree should observe
the update. Their functional counterparts leave the input unchanged.
Shared keys and values are still the same objects in both versions.
Modifying a key in a way that changes its ordering invalidates the tree.

A full traversal takes linear time. For an empty test use `rbtree-empty?`, as `rbtree-size` counts
entries by traversal.

### Procedures

#### in-rbtree-keys

```scheme def
(def {K V} (in-rbtree-keys (t : (RBTreeOf K V)))
  => Iterator)
```

Yield keys in ascending order using a stack of pending branches.

#### in-rbtree-values

```scheme def
(def {K V} (in-rbtree-values (t : (RBTreeOf K V)))
  => Iterator)
```

Yield values in ascending order of their corresponding keys. Equal values can occur repeatedly.

#### list->rbtree

```scheme def
(def {K V :> Result : (RBTreeOf K V) := RBTree}
  (list->rbtree (cmp : :procedure)
                (lst :^ (AList K V)))
  => Result)
```

Insert `(key . value)` pairs in list order, so the last value for each key wins. Select a concrete result with `:>` as above.

#### rbtree->list

```scheme def
(def {K V} (rbtree->list (t : (RBTreeOf K V)))
  => (:- (AList K V)))
```

Return a fresh association list, smallest key first.

#### rbtree->listr

```scheme def
(def {K V} (rbtree->listr (t : (RBTreeOf K V)))
  => (:- (AList K V)))
```

Return a fresh association list, largest key first.

#### rbtree-clear!

```scheme def
(def {K V} (rbtree-clear! (t : (RBTreeOf K V)))
  => :void)
```

Reset the root to the empty tree without changing the comparator.

#### rbtree-copy

```scheme def
(def {Q} (rbtree-copy (t :~ RBTreeOf::instance? : Q))
  => (:- Q))
```

Copy the wrapper in constant time, retaining the concrete type, comparator and current root.

#### rbtree-empty?

```scheme def
(def {K V} (rbtree-empty? (t : (RBTreeOf K V)))
  => :boolean)
```

Return `#t` for an empty tree in constant time.

#### rbtree-fold

```scheme def
(def {K V I R} (rbtree-fold (proc : (Fn (K V (U I R)) R))
                            (iv   : I)
                            (t    : (RBTreeOf K V)))
  => (:- (U I R)))
```

Return the final accumulator after calling `(proc key value acc)` on each entry, starting at `iv`.

#### rbtree-foldr

```scheme def
(def {K V I R} (rbtree-foldr (proc : (Fn (K V (U I R)) R))
                             (iv   : I)
                             (t    : (RBTreeOf K V)))
  => (:- (U I R)))
```

Start with `iv` and process keys largest first. Prepending with `cons` at each step produces an ascending list.

#### rbtree-for-each

```scheme def
(def {K V} (rbtree-for-each (proc : (Fn (K V) :t))
                            (t    : (RBTreeOf K V)))
  => :void)
```

Invoke `(proc key value)` for each entry and discard its result.

#### rbtree-for-eachr

```scheme def
(def {K V} (rbtree-for-eachr (proc : (Fn (K V) :t))
                             (t    : (RBTreeOf K V)))
  => :void)
```

Visit the largest key first, passing its key and value to `proc`, and continue to the smallest.

#### rbtree-get

```scheme def
(def {K V} (rbtree-get (t   : (RBTreeOf K V))
                       (key : K))
  => (Maybe V))
```

Return `#f` for an absent key or a stored false value.

#### rbtree-put

```scheme def
(def {K V} (rbtree-put (t     : (RBTreeOf K V))
                       (key   : K)
                       (value : V))
  => (:- (RBTreeOf K V)))
```

Return a new tree with the given mapping, replacing the value of an equal key.

#### rbtree-put! (destructive)

```scheme def
(def {K V} (rbtree-put! (t     : (RBTreeOf K V))
                        (key   : K)
                        (value : V))
  => :void)
```

Install the updated root in `t`. The size grows only for a new key.

#### rbtree-ref

```scheme def
(def* {K V D} rbtree-ref
  (((t : (RBTreeOf K V)) (key : K))
   => (:- V))
  (((t : (RBTreeOf K V)) (key : K) (default : D))
   => (:- (U V D))))
```

Return its value, or `default` on a miss. Without a default, a miss raises an `UnboundKeyError`.

#### rbtree-remove

```scheme def
(def {K V} (rbtree-remove (t   : (RBTreeOf K V))
                          (key : K))
  => (:- (RBTreeOf K V)))
```

If the key is absent this returns `t` itself. Use `rbtree-copy` if later destructive operations must be independent even in that case.

#### rbtree-remove! (destructive)

```scheme def
(def {K V} (rbtree-remove! (t   : (RBTreeOf K V))
                           (key : K))
  => :void)
```

Delete the mapping from `t` if present. A miss leaves the tree unchanged.

#### rbtree-size

```scheme def
(def {K V} (rbtree-size (t : (RBTreeOf K V)))
  => (:- :fixnum))
```

Visit every node and return the number of bindings.

#### rbtree-update

```scheme def
(def* {K V D} rbtree-update
  (((t : (RBTreeOf K V)) (key : K) (update : (Fn ((U V :void)) V)))
   => (:- (RBTreeOf K V)))
  (((t : (RBTreeOf K V)) (key : K) (update : (Fn ((U V D)) V)) (default : D))
   => (:- (RBTreeOf K V))))
```

Return a tree binding `key` to `update` applied to the previous value. For a new key `update` receives `default`, which defaults to `#!void`.

#### rbtree-update! (destructive)

```scheme def
(def* {K V D} rbtree-update!
  (((t : (RBTreeOf K V)) (key : K) (update : (Fn ((U V :void)) V)))
   => :void)
  (((t : (RBTreeOf K V)) (key : K) (update : (Fn ((U V D)) V)) (default : D))
   => :void))
```

Apply `update` to the current value or `default` (`#!void` if omitted), then store the result in `t`.

#### string-cmp

```scheme def
(def (string-cmp (a : :string) (b : :string))
  => :fixnum)
```

Compare character codes at the first difference. When one string is a prefix of the other, the shorter one comes first.

#### symbol-cmp

```scheme def
(def (symbol-cmp (a : :symbol) (b : :symbol))
  => :fixnum)
```

Compare the names using `string-cmp`. Names that compare equal designate the same key.

#### symbol-hash-cmp

```scheme def
(def (symbol-hash-cmp (a : :symbol) (b : :symbol))
  => :fixnum)
```

Order by `symbol-hash`, breaking ties by name. Choose `symbol-cmp` when alphabetical traversal matters.

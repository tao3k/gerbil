# A-List utilities

An association list stores each binding as a pair such as `(name . "Ada")`.
Choose the operations ending in `!` when the caller can share changes with
other users of the list. Use [property lists](plist.md) for alternating
keys and values.

An association list is convenient for a short chain of overrides. Prepend a
binding with `acons` and the first match wins. Retain the old list to recover
the previous bindings when you leave the scope.

```scheme
(import :std/list/alist)
```

## Migration notes

Replace the old `:std/misc/alist` import with `:std/list/alist`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`acons`](#acons) | Prepend a binding. |
| [`alist?`](#alist) | Recognize an association list. |
| [`aremq`](#aremq-aremv-arem), [`aremv`](#aremq-aremv-arem), [`arem`](#aremq-aremv-arem) | Omit a binding. |
| [`aremq!`](#aremq-aremv-arem-1), [`aremv!`](#aremq-aremv-arem-1), [`arem!`](#aremq-aremv-arem-1) | Remove a binding in place. |
| [`asetq`](#asetq-asetv-aset), [`asetv`](#asetq-asetv-aset), [`aset`](#asetq-asetv-aset) | Replace a binding. |
| [`asetq!`](#asetq-asetv-aset-assq-set-assv-set-assoc-set), [`asetv!`](#asetq-asetv-aset-assq-set-assv-set-assoc-set), [`aset!`](#asetq-asetv-aset-assq-set-assv-set-assoc-set), [`assq-set!`](#asetq-asetv-aset-assq-set-assv-set-assoc-set), [`assv-set!`](#asetq-asetv-aset-assq-set-assv-set-assoc-set), [`assoc-set!`](#asetq-asetv-aset-assq-set-assv-set-assoc-set) | Update a binding in place. |
| [`plist->alist`](#plist-alist) | Convert a property list. |

## Reference

### Procedures

#### acons

```scheme def
(def (acons k v acc))
```

- `k` — key
- `acc` — association list

Adds a new key-value pair to an existing alist in a pure way, a bit like `aset`.
Unlike `aset` and its friends, however, `acons` does *not* try to replace older bindings
for the same key, and will instead shadow them.
This can cause performance issues if a same key is used a lot of times with `acons`,
with the list growing ever longer; this can cause even more interesting correctness issues
if `arem` is used subsequently used, which will remove only the most recent binding,
revealing the previous one again, which may or may not be the desired behavior.
Thus, we recommend only using `acons` when you otherwise know `k` is not yet bound in the alist.

`acons` is analogous to the same-named function from Common Lisp, and
`(acons k v l)` is synonymous with `(cons (cons k v) l)`.

::: tip Examples:
```scheme
> (acons 1 "a" '((2 . "b") (3 . "c")))
((1 . "a") (2 . "b") (3 . "c"))

> (acons 1 "a" '((1 . "b")))
((1 . "a") (1 . "b"))
```
:::

#### alist?

```scheme def
(def (alist? obj)
  => :boolean)
```

- `obj` — association list to check

Checks whether *alist* is a proper association list and returns a truth value
(`#t` or `#f`). *alist* needs to be finite, circular lists are not supported.

A proper association list is a list of pairs and may be of the following forms:
- `((key1 . value1) ...)`
- `((key1 value1) ...)`

::: tip Examples:
```scheme
> (alist? '((a . 1) (b . 2) (c . 3)))
#t

> (alist? [["one" #\1] ["two" #\2] ["three" #\3]])
#t

> (alist? '((a . 1) ("two" #\2) (1 2 3 4)))
#t    ; (1 2 3 4) is equivalent to (1 . (2 3 4))

> (alist? '(a 1 b 2 c 3))
#f    ; input is a plist, see plist? function

> (alist? '())
#t    ; edge-case, just like (list? '()) => #t
```
:::

#### aremq, aremv, arem

```scheme def
(def (aremq key lst))
(def (aremv key lst))
(def (arem key lst))
```

Pure removal: returns a new alist without the first entry for *key*,
or *alist* itself if *key* is not bound.
Keys are compared with `eq?`, `eqv?` or `equal?` respectively.

::: tip Examples:
```scheme
> (aremq 'a '((a . 1) (b . 2)))
((b . 2))
```
:::

#### aremq!, aremv!, arem!

```scheme def
(def (aremq! key lst))
(def (aremv! key lst))
(def (arem! key lst))
```

These functions destructively modify an alist (association-list) to remove the entry for a given key.
Just like the alist getter and setter functions, these functions are distinguished by which
equality predicate is used to compare keywords: `eq?`, `eqv?` or `equal?` respectively.
See `aset!` above about alists. The functions all return `#!void`.

It is not allowed to destructively remove the last entry in an alist.
If you use `arem!` or its friends, you have to ensure your alists are never empty.
For instance you may keep a dummy key at the end of your alist that never gets removed.
If this constraint is not acceptable, you may instead storing your alist
in a variable (or struct field), use the pure `arem` operation, and update
the variable (or struct field) with the result of it.

::: tip Examples:
```scheme
> (let (p [(cons 'a 1) (cons 'b 2)]) (aremq! 'a p) p)
((b . 2))

> (let (p [(cons 'a 1) (cons 'b 2)]) (arem! 'c p) p)
((a . 1) (b . 2))

> (let (p [(cons 'a 1)]) (aremq! 'a p) p)
error    ; cannot remove the last key from an alist
```
:::

#### asetq, asetv, aset

```scheme def
(def (asetq lst key val))
(def (asetv lst key val))
(def (aset lst key val))
```

Pure update: returns a new alist where *key* is bound to *value*, replacing the
first existing entry for *key* in place, or adding a new entry at the front.
The original *alist* is not modified.
Keys are compared with `eq?`, `eqv?` or `equal?` respectively.

::: tip Examples:
```scheme
> (asetq '((a . 1) (b . 2)) 'b 3)
((a . 1) (b . 3))

> (aset '(("a" . 1)) "b" 2)
(("b" . 2) ("a" . 1))
```
:::

#### asetq!, asetv!, aset!, assq-set!, assv-set!, assoc-set!

```scheme def
(def (asetq! lst key val))
(def (assq-set! k l v))
(def (asetv! lst key val))
(def (assv-set! k l v))
(def (aset! lst key val))
(def (assoc-set! k l v))
```

These functions kind-of complement the `assq`, `assv`, `assoc` functions from the prelude,
and enable the destructive update of an alist (association list), i.e. a association list
that follows the `[[key1 . value1] [key2 . value2] ... [keyN . valueN]]`,
by either modifying in-place an entry with the given key, or adding a new entry.
The functions all return `#!void`.

Just like the alist getter functions, these functions are distinguished by which
equality predicate is used to compare keywords: `eq?`, `eqv?` or `equal?` respectively.
`eq?` is best for keys being symbols and keywords, `eqv?` for numbers, and `equal?` for strings
or lists, etc.

Each function comes in two variant:
the first one accepts `(asetq! alist key value)` as the order of arguments,
whereas the second one follows the convention so that you can use `(set! (assq key alist) value)`
or `(set! (assv key alist) value)`.
Note that in the last case, `assq`, `assv` and `assoc` return a pair,
whereas the setter functions take just the value as argument.
That's why we say these setter functions only "kind-of" complement the respective getter functions.

Last but not least, destructive operations are not allowed on an empty alist.
If you use `aset!` or its friends, you have to ensure your alists are never empty.
For instance you may keep a dummy key at the end of your alist that never gets removed.
If this constraint is not acceptable, you may instead storing your alist
in a variable (or struct field), use the pure `aset` operation, and update
the variable (or struct field) with the result of it.

::: tip Examples:
```scheme
> (let (p [(cons 'a 1) (cons 'b 2)]) (asetq! p 'a 3) p)
((a . 3) (b . 2))

> (let (p [(cons 'a 1) (cons 'b 2)]) (asetq! p 'c 3) p)
((c . 3) (a . 1) (b . 2))

> (let (p [(cons 'a 1)]) (set! (assq 'a p) 2) p)
((a . 2))

> (asetq! [] 'a 1)
error    ; cannot destructively update an empty alist
```
:::

#### plist->alist

```scheme def
(def (plist->alist plist))
```

- `plist` — property list to transform

Transforms a property list `(k1 v1 k2 v2 ...)` into an association list `((k1 . v1)
(k2 . v2)...)`. *plist* needs to be finite, circular lists are not supported.
Furthermore, an error is signaled when *plist* is a improper property list.

::: tip Examples:
```scheme
> (plist->alist [10 "cat" 11 "dog" 12 "bird"])
((10 . "cat") (11 . "dog") (12 . "bird"))

> (plist->alist ["semicolon" #\; "comma" #\, "dot"])
error    ; key "dot" has no associated property value

> (plist->alist [])
()
```
:::

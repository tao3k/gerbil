# Wrapped Association Lists

A *walist* is an object that wraps an [alist](alist.md) (association list)
and remembers which equality predicate distinguishes its keys.
It gives alists an API like that of hash tables, and, unlike a bare alist,
a mutable walist can be empty and still be updated in place.
`:std/encoding/json` reads JSON objects as walists by default.

Alists are efficient for small tables, or ones used sequentially;
lookups take time linear in the size of the table.

In v0.19 this moved from `:std/misc/walist`, and the API is new:
`make-walist`, `walist-get`, `walist-put` and friends are gone.

::: tip To use the bindings from this module:
``` scheme
(import :std/list/walist)
```
:::

## Variants

There are six concrete classes, one for each combination of key equality and
mutability:

| equality | pure      | mutable      |
|:---------|:----------|:-------------|
| `equal?` | `WAList`  | `MutWAList`  |
| `eq?`    | `WAListq` | `MutWAListq` |
| `eqv?`   | `WAListv` | `MutWAListv` |

Each function follows the same naming: no suffix for `equal?`, `q` for `eq?`,
`v` for `eqv?`, and a trailing `!` for the mutable variant.
Pure walists are never modified: `wacons`, `waput` and `waremove` return a new walist.
Mutable walists are updated in place by `wacons!`, `waput!` and `waremove!`.
The lookups (`waget`, `waref`, `wakey?`, `wassoc`, `wagetf`) work on both.

The classes are transparent structs, so two walists of the same class holding
`equal?` alists are `equal?`.

## WrappedAList, PureAList, MutAList
``` scheme
(WrappedAList? obj) -> boolean
(PureAList? obj)    -> boolean
(MutAList? obj)     -> boolean
(WAList? obj) (WAListq? obj) (WAListv? obj)          -> boolean
(MutWAList? obj) (MutWAListq? obj) (MutWAListv? obj) -> boolean
```

The class hierarchy: `WrappedAList` is the root; `PureAList` is the parent of
`WAList`, `WAListq` and `WAListv`; `MutAList` is the parent of `MutWAList`,
`MutWAListq` and `MutWAListv`. Each class has its `?` predicate.

::: tip Examples:
``` scheme
> (def w (walistq '((a . 1))))
> (list (WrappedAList? w) (PureAList? w) (MutAList? w) (WAListq? w) (WAList? w))
(#t #t #f #t #f)
> (WrappedAList? '((a . 1)))
#f
```
:::

## walist, walistq, walistv, walist!, walistq!, walistv!
``` scheme
(walist alist)   -> WAList
(walistq alist)  -> WAListq
(walistv alist)  -> WAListv
(walist! alist)  -> MutWAList
(walistq! alist) -> MutWAListq
(walistv! alist) -> MutWAListv

  alist := proper association list
```

Wraps *alist*, which is checked to be a proper list of pairs
(no dotted tail, no cycle); otherwise a contract violation is raised.
The list is not copied.

::: tip Examples:
``` scheme
> (walist '(("a" . 1) ("b" . 2)))
#<WAList #6 alist: (("a" . 1) ("b" . 2))>
> (walistq! '((a . 1)))
#<MutWAListq #7 alist: ((a . 1))>
> (walist '((a . 1) b))
error    ; contract violation: b is not a pair
```
:::

## wanull, wanullq, wanullv, wanull!, wanullq!, wanullv!
``` scheme
(wanull)   -> WAList
(wanullq)  -> WAListq
(wanullv)  -> WAListv
(wanull!)  -> MutWAList
(wanullq!) -> MutWAListq
(wanullv!) -> MutWAListv
```

An empty walist. The pure ones return a shared constant; the mutable ones
return a fresh walist on each call.

::: tip Examples:
``` scheme
> (wanull)
#<WAList #8 alist: ()>
> (eq? (wanull) (wanull))
#t
> (eq? (wanull!) (wanull!))
#f
```
:::

## wanull?
``` scheme
(wanull? obj) -> boolean
```

True if *obj* is a walist with no entries.

::: tip Examples:
``` scheme
> (wanull? (wanullq))
#t
> (wanull? (walist '(("a" . 1))))
#f
> (wanull? '())
#f
```
:::

## wacollect, wacollectq, wacollectv, wacollect!, wacollectq!, wacollectv!
``` scheme
(wacollect key value ...)   -> WAList
(wacollectq key value ...)  -> WAListq
(wacollectv key value ...)  -> WAListv
(wacollect! key value ...)  -> MutWAList
(wacollectq! key value ...) -> MutWAListq
(wacollectv! key value ...) -> MutWAListv
```

Macros that build a walist from alternating keys and values, in order.
An odd number of arguments is a syntax error.

::: tip Examples:
``` scheme
> (wacollect "x" 1 "y" 2)
#<WAList #9 alist: (("x" . 1) ("y" . 2))>
> (wacollectq! 'a 1 'b 2)
#<MutWAListq #10 alist: ((a . 1) (b . 2))>
```
:::

## walist->list
``` scheme
(walist->list wa) -> alist
```

The alist wrapped by *wa*. For a mutable walist, it is shared with the walist
and changes when the walist is updated.

::: tip Examples:
``` scheme
> (walist->list (wacollectq 'a 1 'b 2))
((a . 1) (b . 2))
```
:::

## waget, waref
``` scheme
(waget wa key)         -> any | #f
(waref wa key default) -> any
```

The value for *key* in *wa*, compared with the walist's equality predicate.
If *key* is absent, `waget` returns `#f` and `waref` returns *default*.

::: tip Examples:
``` scheme
> (def w (walistq '((a . 1) (b . 2))))
> (waget w 'a)
1
> (waget w 'z)
#f
> (waref w 'z 'none)
none
> (waget (walistq '(("a" . 1))) (string #\a))
#f    ; eq? keys: a fresh string is not the same key
> (waget (walist '(("a" . 1))) (string #\a))
1
```
:::

## wakey?
``` scheme
(wakey? wa key) -> boolean
```

True if *key* has an entry in *wa*; unlike `waget`, this tells a missing key
from a key bound to `#f`.

::: tip Examples:
``` scheme
> (wakey? (walistq '((a . #f))) 'a)
#t
```
:::

## wassoc
``` scheme
(wassoc wa key) -> pair | #f
```

The first `(key . value)` pair for *key* in *wa*, as `assoc`, `assq` or `assv`
would find it, or `#f`.

::: tip Examples:
``` scheme
> (wassoc (walistq '((a . 1) (b . 2))) 'b)
(b . 2)
```
:::

## wagetf
``` scheme
(wagetf wa pred [default = #f]) -> any
```

The value of the first entry whose key satisfies the unary *pred*,
or *default*.

::: tip Examples:
``` scheme
> (wagetf (walist '((1 . one) ("b" . two))) string?)
two
> (wagetf (walist '((1 . one))) string? 'none)
none
```
:::

## wacons, wacons!
``` scheme
(wacons wa key value)  -> PureAList
(wacons! wa key value) -> MutAList

  wa := pure walist for wacons, mutable walist for wacons!
```

Adds the entry *key*, *value* at the front without looking for an existing
entry for *key*: an older one is shadowed, as with `acons`.
`wacons` returns a new walist of the same class; `wacons!` updates *wa* and
returns it. Passing the wrong kind of walist is a contract violation.

::: tip Examples:
``` scheme
> (def w (walistq '((a . 1))))
> (wacons w 'a 0)
#<WAListq #11 alist: ((a . 0) (a . 1))>
> (def m (wanullq!))
> (wacons! m 'a 1)
#<MutWAListq #12 alist: ((a . 1))>
> (wacons (wanull!) 'a 1)
error    ; contract violation: not a PureAList
```
:::

## waput, waput!
``` scheme
(waput wa key value)  -> PureAList
(waput! wa key value) -> MutAList
```

Binds *key* to *value*: the value of the first entry for *key* is replaced,
or else a new entry is added at the front.
`waput` returns a new walist and leaves *wa* alone; `waput!` updates *wa*
in place (an existing entry's pair is mutated) and returns it.

::: tip Examples:
``` scheme
> (def w (walistq '((a . 1) (b . 2))))
> (waput w 'a 10)
#<WAListq #13 alist: ((a . 10) (b . 2))>
> (waput w 'c 3)
#<WAListq #14 alist: ((c . 3) (a . 1) (b . 2))>
> w
#<WAListq #15 alist: ((a . 1) (b . 2))>

> (def m (wanullq!))
> (waput! m 'a 1)
#<MutWAListq #16 alist: ((a . 1))>
> (waput! m 'b 2)
#<MutWAListq #16 alist: ((b . 2) (a . 1))>
> (waput! m 'a 3)
#<MutWAListq #16 alist: ((b . 2) (a . 3))>
```
:::

## waremove, waremove!
``` scheme
(waremove wa key)  -> PureAList
(waremove! wa key) -> MutAList
```

Removes the first entry for *key*. `waremove` returns a new walist, or *wa*
itself if *key* is absent; `waremove!` updates *wa* in place and returns it.
A mutable walist may become empty.

::: tip Examples:
``` scheme
> (waremove (walistq '((a . 1) (b . 2))) 'a)
#<WAListq #17 alist: ((b . 2))>
> (def m (walistq! '((a . 1))))
> (waremove! m 'a)
#<MutWAListq #18 alist: ()>
```
:::

## JSON objects

`:std/encoding/json` reads a JSON object as a `WAList` with string keys
(or a `WAListq` with symbol keys, when keys are read as symbols),
and writes any walist as a JSON object.

::: tip Examples:
``` scheme
> (import :std/encoding/json)
> (def obj (string->json "{\"a\":1,\"b\":[true,null]}"))
> obj
#<WAList #19 alist: (("a" . 1) ("b" #t #!void))>
> (waget obj "a")
1
> (json->string (wacollect "x" 1 "y" [1 2]))
"{\"x\":1,\"y\":[1,2]}"
```
:::

## Low-level constructors

`__walist`, `__walistq`, `__walistv`, `__walist!`, `__walistq!` and `__walistv!`
are also exported: they wrap a list without checking it, and are meant for
macros such as `wacollect` and for code that has already validated the list.

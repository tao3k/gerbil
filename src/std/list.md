# List processing

Use the [prelude list operations](../gerbil/runtime/lists.md) for ordinary
traversal. The modules below add builders, searches and several ways to
represent small maps. An association list contains pairs such as
`'((color . blue) (size . large))`. A property list alternates keys with
values, as in `'(color blue size large)`.

## Modules

| Import | Use it to |
| --- | --- |
| [`:std/list/list`](list/list.md) | Flatten a mapping, remove duplicates or manipulate list ends. |
| [`:std/list/list-builder`](list/list-builder.md) | Accumulate elements in traversal order without repeatedly appending. |
| [`:std/list/alist`](list/alist.md) | Look up and transform key-value pairs. |
| [`:std/list/plist`](list/plist.md) | Work with alternating keys and values. |
| [`:std/list/walist`](list/walist.md) | Give an association list an explicit wrapper, as used for JSON objects. |
| [`:std/list/random`](list/random.md) | Select a random element from a nonempty list. |

## Building a list

```scheme
(import :std/list/list-builder)
(def squares (with-list-builder (emit)
  (for-each (lambda (n) (when (odd? n) (emit (* n n)))) [1 2 3 4 5])))
squares  ; => (1 9 25)
```

The builder keeps a tail pointer. Appending a single element takes
constant time. For a collection you also need to drain from the front,
use a [queue](struct/queue.md).

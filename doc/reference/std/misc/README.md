# Miscellaneous Libraries

In v0.19 most of `:std/misc` moved to modules named for what they do.
Only two modules are left here:
- [:std/misc/ports](ports.md)
- [:std/misc/process](process.md)

Where the others went:

| v0.18                  | v0.19                                       |
|------------------------|---------------------------------------------|
| `:std/misc/alist`      | [:std/list/alist](../list/alist.md)         |
| `:std/misc/list`       | [:std/list/list](../list/list.md)           |
| `:std/misc/list-builder` | [:std/list/list-builder](../list/list-builder.md) |
| `:std/misc/plist`      | [:std/list/plist](../list/plist.md)         |
| `:std/misc/walist`     | [:std/list/walist](../list/walist.md)       |
| `:std/misc/atom`       | [:std/sync/atom](../sync/atom.md)           |
| `:std/misc/barrier`    | [:std/sync/barrier](../sync/barrier.md)     |
| `:std/misc/channel`    | [:std/sync/channel](../sync/channel.md)     |
| `:std/misc/completion` | [:std/sync/completion](../sync/completion.md) |
| `:std/misc/rwlock`     | [:std/sync/rwlock](../sync/rwlock.md)       |
| `:std/misc/threads`    | [:std/sync/threads](../sync/threads.md)     |
| `:std/misc/dag`        | [:std/struct/dag](../struct/dag.md)         |
| `:std/misc/deque`      | [:std/struct/deque](../struct/deque.md)     |
| `:std/misc/lru`        | [:std/struct/lru](../struct/lru.md)         |
| `:std/misc/pqueue`     | [:std/struct/pqueue](../struct/pqueue.md)   |
| `:std/misc/queue`      | [:std/struct/queue](../struct/queue.md)     |
| `:std/misc/rbtree`     | [:std/struct/rbtree](../struct/rbtree.md)   |
| `:std/misc/path`       | [:std/string/path](../string/path.md)       |
| `:std/misc/string`     | [:std/string/misc](../string/misc.md)       |
| `:std/misc/uuid`       | [:std/string/uuid](../string/uuid.md)       |
| `:std/misc/vector`     | [:std/vector/vector](../vector/vector.md)   |
| `:std/misc/bytes`      | [:std/vector/u8vector](../vector/u8vector.md) |
| `:std/misc/evector`    | [:std/vector/extensible](../vector/extensible.md) |
| `:std/misc/decimal`    | [:std/number/decimal](../number/decimal.md) |
| `:std/misc/func`       | [:std/func](../func.md)                     |
| `:std/misc/shuffle`    | [:std/shuffle](../shuffle.md)               |
| `:std/misc/timeout`    | [:std/time/timeout](../time/timeout.md)     |
| `:std/misc/text`       | [:std/text/include](../text/include.md)     |
| `:std/misc/template`   | [:std/text/template](../text/template.md)   |
| `:std/misc/hash`       | [:std/hash/misc](https://git.cons.io/mighty-gerbils/gerbil/src/branch/v0.19-staging/src/std/hash/misc.md) |
| `:std/misc/number`     | [:std/number/misc](../number/misc.md)       |

Removed, with no replacement module: `:std/misc/repr` (`pr`, `prn`, `repr`),
`:std/misc/shared` (`equal-shared?`) and `:std/misc/sync` (`make-sync-hash`).

# Host Worker Marker

`:std/ensemble/host/thread` provides the shared worker marker used by Host and its
resolver/publisher components. It is private to lifecycle integration.

During shutdown, a component may be called from one of its own workers. The
marker lets lifecycle code recognize that case before waiting for workers to
finish.

```scheme
(import :std/ensemble/host/thread)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`host-thread-key`](#host-thread-key) | Non-inherited thread-local key identifying a Host worker's role. |

## Reference

### Constants

#### host-thread-key

```scheme def
(def host-thread-key (gensym 'host-thread))
```

Worker entry sets this key to `reader`, `sender`, `scheduler`, `lifecycle`, `handler`,
`resolver` or `publisher`. Host.close rejects any marked worker before changing state
or joining threads; resolver quiescence specifically rejects the `resolver` role.
The separate Network worker marker still protects against Network self-join.

Thread locals are not inherited by application children. Keeping the key in this
small shared module also preserves its identity across source-instrumented test Hosts
and separately compiled resolver/publisher workers.

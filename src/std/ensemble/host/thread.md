# Host Worker Marker

`:std/ensemble/host/thread` provides the shared worker marker used by Host and its
resolver/publisher components. It is private to lifecycle integration.

## Exports

| Export | Description |
| --- | --- |
| [host-thread-key](#host-thread-key) | Non-inherited thread-local key identifying a Host worker's role. |

## Reference

### host-thread-key

Worker entry sets this key to `reader`, `sender`, `scheduler`, `lifecycle`, `handler`,
`resolver` or `publisher`. Host.close rejects any marked worker before changing state
or joining threads; resolver quiescence specifically rejects the `resolver` role.
The separate Network worker marker still protects against Network self-join.

Thread locals are not inherited by application children. Keeping the key in this
small shared module also preserves its identity across source-instrumented test Hosts
and separately compiled resolver/publisher workers.

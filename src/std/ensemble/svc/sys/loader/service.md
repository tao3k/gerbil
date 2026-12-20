# Loader actor

`:std/ensemble/svc/sys/loader/service` owns persisted uploads and temporary data
handlers. It serializes administrative loading and deletion in its actor loop.

## Exports

| Export | Reference |
| --- | --- |
| `new-loader-params` | [Constructor](#new-loader-params) |

## Reference

### new-loader-params

Returns ActorParams for `/sys/loader/v0`, accepting optional LoaderConfig and
`directory:`. The service enters that directory, opens its upload inventory, then
posts the supervisor's readiness completion. It supports the shared actor-control
status, ping, and shutdown operations.

Upload requests reserve names and capacity before publishing a one-shot stream.
The shared service-transfer wrapper elects cleanup ownership, reports completion,
and supports cancellation/join at shutdown. Completed uploads remain on disk.
An admitted native load runs to completion before the actor accepts shutdown or a
delete request. Server/Supervisor own dependency restart and shutdown ordering.

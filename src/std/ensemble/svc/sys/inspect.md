# Inspect service

`:std/ensemble/svc/sys/inspect` provides read-only Server inspection through
`/sys/inspect/v0`. Queries use the owning Server, Host, and supervisor interfaces;
the service keeps no duplicate resource registry.

## Exports

| Export | Reference |
| --- | --- |
| `Inspect`, snapshot and configuration classes, protocol constants | [Interface](inspect/interface.md) |
| `ActorInfo` | [Host actor snapshot](../../host/interface.md#actorinfo) |
| `StreamInfo` | [Network stream snapshot](../../network/snapshot.md#streaminfo) |
| `new-inspect-client` | [Client](inspect/client.md#new-inspect-client) |
| `new-inspect-params` | [Service](inspect/service.md#new-inspect-params) |

## Use

Install the service in the Server's `system:` associations:

```scheme
(cons actor:/sys/inspect (lambda (config) (new-inspect-params config)))
```

It borrows `current-server`, runs in its service directory, and becomes ready
without waiting for application construction. The Server owns service order and
shutdown. Clients need the usual actor transport and Inspect protocol authority;
a Handle alone conveys no permission.

```scheme
(using (inspect (new-inspect-client (Handle server-did actor:/sys/inspect)) : Inspect)
  (inspect.info)
  (inspect.actors)
  (inspect.services)
  (inspect.supervision)
  (inspect.streams))
```

## Observation and lifetime

`actors()` lists all live registered actors as canonical Handles and aliases,
including actors outside the service tree. It returns one `ActorInfo` per actor,
not one per alias. Exited actors and unpublished reservations are excluded. The
actor count in `info()` remains a summary.

`services()` returns every configured root, including services not yet constructed,
stopped services, and failures. Each entry contains its observed supervision state,
its service-specific status reply, and a separate status-query error string. A
successful false status is distinct from a failed query. Inspect supplies its own
status locally so collecting inventory cannot recursively consume its worker pool.

`supervision(path)` returns immediate children. The path is a list of exact
supervisor names, each of which may contain slashes. Missing or unavailable
subtrees raise; they do not masquerade as empty trees. Returned child records omit
live actors and arbitrary supervisor results; failures become strings.

`streams()` includes admitted application and actor-transport streams. Pending
opens and closed, retired, or expired streams are excluded. A half-close can leave
the reverse direction active. Snapshots contain no Reader, Writer, Connection, or
other live resource handle. IDs are scoped to their connection endpoints.

Snapshots across owners are observations, not a globally atomic Server snapshot.
Treat returned records, lists, strings, and addresses as immutable. Resources may
close immediately after observation. Service-specific status payloads must be
serializable when queried remotely, just like ordinary actor replies.

## Concurrency and logging

The controller owns at most `max-requests` query subactors. Excess requests receive
an actor error; ping and standard `!Status` remain responsive. Each inventory uses
up to `status-workers` workgroup actors and a `status-timeout` per status RPC.
A timeout records an error for that service and preserves the other entries.

The client defaults to a 30-second reply timeout. Set a larger client timeout for
large inventories: worst-case status waits scale with the number of services in
batches of `status-workers`. Caller timeout does not cancel server work. Shutdown
stops admission and joins query workers and their workgroups before releasing the
borrowed Server. It does not close the Server or Host.

The logger name is `/ensemble/svc/sys/inspect`: lifecycle at INFO, capacity/query
failures at DEBUG, and individual request operations at VERBOSE.

## Reference

The facade only re-exports the definitions linked in the exports table.

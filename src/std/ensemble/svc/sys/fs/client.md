# FS client

Use an [FS](interface.md#fs) client to access the named roots of a
[filesystem service](../fs.md) through a local actor or a remote handle.
The client borrows the peer and leaves the service running when the
caller finishes.

A command can list entries through the client, select a file and request its
contents. The client handles the transition from an actor request to a stream
for the transfer.

```scheme
(import :std/ensemble/svc/sys/fs/client)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`new-fs-client`](#new-fs-client) | Create a client for the file service. |

## Reference

### Procedures

#### new-fs-client

```scheme def
(def (new-fs-client (peer : Peer)
                    timeout: (timeout : :real := default-reply-timeout))
  => FS)
```

Peer is a LocalActor
or Handle. Calls use `defcall-actor` and individual typed requests, translating
actor error replies to exceptions. Handle calls use the current ActorHost. Status
uses `/actor/control/v0`; other operations use `/sys/fs/v0`. The facade owns no
resources and does not stop the service. See [FS](interface.md#fs) for methods.

# Host Network Facades

`:std/ensemble/host/network` implements borrowed network/connection metadata and
application-owned stream access. These constructors are internal to Host.

An application can finish using a stream while the underlying connection
continues serving other streams. Keep cleanup scoped to the resource the
application actually opened.

```scheme
(import :std/ensemble/host/network)
```

The wrappers implement only the corresponding public interfaces and declared bases.
Stream registers Closer and NetworkTimeout before its own methods in one grouped
`implement` form. Each inherited method is implemented once on its defining interface,
so casting a Stream to NetworkTimeout or Closer preserves the same underlying object. Network and
Connection cannot be cast to their owning backend interfaces or Closer. A
connection's Network cannot be cast to NetworkControl either: it is a distinct
read-only object. This is an API boundary, not a barrier against reflection.

Metadata and collection elements are immutable by convention. Connection snapshots
may allocate fresh wrappers and do not promise wrapper identity or continued liveness.
Host caches its read-only Network facade. Stream caches its Connection facade;
reader/writer calls return the existing backend I/O handles.

Forwarders preserve backend exceptions and lifetime semantics. Metadata survives
close; registry queries and active operations follow the underlying closed-state
contracts. Stream/reader close aborts only that stream; writer close drains and sends
FIN. The backend's monitor notifications, rather than wrapper retention or finalizers,
release Host's live-stream interest. See [NetworkControl](interface.md#networkcontrol).

## Exports

| Binding | Purpose |
| --- | --- |
| [`new-connection-facade`](#new-connection-facade) | Borrowed connection metadata with a narrow Network return path. |
| [`new-network-facade`](#new-network-facade) | Read-only Network facade over the owning backend. |
| [`new-stream-facade`](#new-stream-facade) | Application-owned Stream I/O and stream-local cleanup. |

## Reference

### Procedures

#### new-connection-facade

```scheme def
(def (new-connection-facade (backend : Connection)
                            (network : public/Network))
  => public/Connection)
```

Wrap an owning Connection with its supplied read-only Network facade. Exposes local
and peer endpoints, peer DID, direction and last installed expiration. No connection
close, timeout mutation or direct stream opening is exposed.

#### new-network-facade

```scheme def
(def (new-network-facade (backend : Network))
  => public/Network)
```

Wrap an owning backend Network with host, peers, connections, streams and listening queries. Stream snapshots are
plain readable metadata and retain no IO or control authority.
Returned connections carry this same read-only facade, never the backend Network or
the Host's control object. There is no listener mutation or global close method.

#### new-stream-facade

```scheme def
(def (new-stream-facade (backend : Stream)
                        (network : public/Network))
  => public/Stream)
```

Wrap an application-owned backend Stream, constructing its Connection facade with
`network`. Exposes stream metadata, Reader/Writer, input/output timeout setters and
stream-local close. The caller must close its stream when finished; Host shutdown
also closes the underlying Network and invalidates outstanding stream I/O. This
constructor adds no workers, locks, cleanup callbacks or independent resource charges.

# Resolver administration service

`:std/ensemble/svc/sys/resolver` administers the Host resolver at `/sys/resolver/v0`.
Its client implements the same public Resolver interface as `Host.resolver`.

## Exports

| Export and generated bindings | Reference |
| --- | --- |
| `Resolver` | [Operations](#resolver) |
| `ResolverConfig` | [Admission limit](#resolverconfig) |
| `ResolverStatus` | [Control status](#resolverstatus) |
| `actor:/sys/resolver`, `proto:/sys/resolver` | [Identity](#identity) |
| `resolver-capacity?` | [Capacity contract](#resolver-capacity) |
| `new-resolver-client` | [Client constructor](#new-resolver-client) |
| `new-resolver-params` | [Service constructor](#new-resolver-params) |

## Ownership and lifetime

The service borrows the existing Host Resolver facade. The Host continues to own
the address book, discovery actor, caches, and policy. Returned values are ordinary
addresses, DIDs, and Handles; internal registration records do not cross this API.
The existing Host capability boundary authorizes requests to the service protocol.

The controller serializes administrative mutations and starts one subactor per
admitted lookup. Capacity includes workers until they exit, including reply sending.
Completed workers are joined when admitting a lookup or taking status; the retained
list is bounded. Excess requests receive an actor error immediately. There is no
additional work queue or separate cache. Lookup/reply failures do not stop the
controller; join errors are logged.

Shutdown stops admission, then joins all admitted lookups. It does not interrupt
them or close the borrowed resolver. Discovery uses the Host resolver's existing
deadlines; local storage retains its ordinary synchronization. Configure the
supervisor shutdown deadline to allow admitted operations to finish. Supervisor
restart replaces the service actor and handles dependent services as usual.

Static updates use the configured address book and survive Host restart when it
is persistent. Upstream membership is runtime state: service restart retains it,
but Server restart reconstructs it from Server configuration. These RPCs do not
rewrite configuration files. Removing an upstream retains its static route.

Discovery may be disabled while this service remains available for local lookups
and static updates. In that mode, upstream listing is empty, removal returns false,
and adding an upstream raises an actor error.

## Reference

### Resolver

This is the existing [Host Resolver](../../host/interface.md) interface, re-exported
without introducing another interface type:

- `lookup-addresses(host)` returns distinct addresses, consulting local storage
  before discovery on a miss.
- `lookup-hosts(alias, limit: #f)` returns distinct host DIDs with the existing
  resolver's alias and limit semantics.
- `add-host!(host, addresses, aliases: [])` replaces the complete static entry.
  Empty addresses clear it; dynamic discovery records remain independently owned.
- `add-upstream!(handle)` requires a nonempty static bootstrap route, including
  on duplicate add. Returns whether membership changed. Install the route first
  with `add-host!`.
- `remove-upstream!(handle)` returns whether membership changed.
- `upstreams()` returns the current upstream Handles.

Operation failures reach the caller through `defcall-actor` as ActorError.

### ResolverConfig

The service's readable configuration contains `max-lookups`, a positive fixnum
defaulting to 32. Zero is invalid; admission is always bounded. This is distinct
from the Host discovery configuration of the same name, which can be imported
with a prefix when both are needed. Discovery limits remain in Host configuration.

### ResolverStatus

The standard actor-control `!Status` request returns a readable object with
`active`, `max-lookups`, and `upstreams`. Finished workers are reaped before counting.
The upstream snapshot alone does not distinguish disabled discovery from an empty
upstream set. Status remains available while discovery lookups are pending.

### Identity

The actor and protocol constants are both `/sys/resolver/v0`. The logger is
`/ensemble/svc/sys/resolver`: lifecycle and successful administrative changes at
INFO, request details and failures at DEBUG/VERBOSE. Ping and shutdown use the
standard actor control protocol; there is no service-specific restart message.

### resolver-capacity?

Macro accepting positive fixnums, used by the configuration slot contract.

### new-resolver-client

`new-resolver-client(peer, timeout: 10)` returns a borrowed Resolver facade.
The default timeout allows room beyond the Host resolver's default five-second RPC
deadline. Select a longer client timeout when configuring longer discovery calls.
A client timeout does not cancel an already admitted lookup or mutation.

### new-resolver-params

`new-resolver-params(config = #f, directory: service-directory(actor:/sys/resolver))`
returns ActorParams for the Host supervisor or a Server service factory. Startup
creates and enters the service directory, obtains the Host facade, then posts its
readiness completion. Supervisor registration follows readiness. It creates no
additional address book and never closes the Host's resolver.

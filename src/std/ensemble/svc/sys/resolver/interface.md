# Resolver administration interface

`:std/ensemble/svc/sys/resolver/interface` re-exports the Host Resolver interface
and defines readable service configuration and status objects.

Code that performs a lookup can depend on the Host interface alone. A
management tool also needs the service records to report how the remote
controller is configured and running.

```scheme
(import :std/ensemble/svc/sys/resolver/interface)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`Resolver`](../resolver.md#resolver) | Look up hosts and administer static registrations and upstreams. |
| [`ResolverConfig`](../resolver.md#resolverconfig) | Configure resolver service admission. |
| [`ResolverStatus`](../resolver.md#resolverstatus) | Report the resolver service's current state. |
| [`actor:/sys/resolver`](../resolver.md#identity), [`proto:/sys/resolver`](../resolver.md#identity) | Identify the resolver actor and its request protocol. |
| [`resolver-capacity?`](../resolver.md#resolver-capacity) | Check a resolver service capacity limit. |

Definitions are documented in the linked public contract. Both object classes
register `defobject-untaint`. Configuration contains no live resources or procedures.

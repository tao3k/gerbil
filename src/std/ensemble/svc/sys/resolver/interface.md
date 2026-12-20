# Resolver administration interface

`:std/ensemble/svc/sys/resolver/interface` re-exports the Host Resolver interface
and defines readable service configuration and status objects.

## Exports

| Export and generated bindings | Reference |
| --- | --- |
| `Resolver` | [Operations](../resolver.md#resolver) |
| `ResolverConfig` | [Configuration](../resolver.md#resolverconfig) |
| `ResolverStatus` | [Status](../resolver.md#resolverstatus) |
| `actor:/sys/resolver`, `proto:/sys/resolver` | [Identity](../resolver.md#identity) |
| `resolver-capacity?` | [Capacity contract](../resolver.md#resolver-capacity) |

## Reference

Definitions are documented in the linked public contract. Both object classes
register `defobject-untaint`. Configuration contains no live resources or procedures.

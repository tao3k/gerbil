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
| [`ResolverConfig`](../resolver.md#resolverconfig), [`make-ResolverConfig`](#make-resolverconfig) | Configure resolver service admission. |
| [`ResolverStatus`](../resolver.md#resolverstatus), [`make-ResolverStatus`](#make-resolverstatus) | Report the resolver service's current state. |
| [`actor:/sys/resolver`](../resolver.md#identity), [`proto:/sys/resolver`](../resolver.md#identity) | Identify the resolver actor and its request protocol. |
| [`resolver-capacity?`](../resolver.md#resolver-capacity) | Check a resolver service capacity limit. |

Definitions are documented in the linked public contract. Both object classes
register `defobject-untaint`. Configuration contains no live resources or procedures.

## Reference

The class definitions and field meanings are in the
[public service contract](../resolver.md#types-and-templates). The constructors
take keyword arguments only. A required keyword that is missing from a direct
call is a syntax error at expansion. A value that fails a slot contract raises
a contract violation.

### Procedures

#### make-ResolverConfig

```scheme def
(def (make-ResolverConfig max-lookups: (max-lookups :~ resolver-capacity? :- :fixnum := 32))
  => ResolverConfig)
```

Creates a [`ResolverConfig`](../resolver.md#resolverconfig). `max-lookups`
must be a positive fixnum.

```scheme
> (ResolverConfig-max-lookups (make-ResolverConfig))
32
```

#### make-ResolverStatus

```scheme def
(def (make-ResolverStatus active: (active : :fixnum)
                          max-lookups: (max-lookups : :fixnum)
                          upstreams: (upstreams : (List Handle)))
  => ResolverStatus)
```

Creates a [`ResolverStatus`](../resolver.md#resolverstatus). All arguments are
required. `upstreams` is a list of Host `Handle` objects.

# Resolver control actor

## Overview

`:std/ensemble/svc/sys/resolver/service` owns a controller and a bounded set of
one-request lookup subactors. The existing Host owns their borrowed Resolver.

A lookup can wait for an upstream reply without occupying the controller for
the entire exchange. The bound on lookup actors limits how many such requests
can be active together.

```scheme
(import :std/ensemble/svc/sys/resolver/service)
```

### Lifetime

Only the controller mutates the worker list. It stores each spawned thread before
accepting another message, even if the worker finishes first. Admission and status
join dead workers; shutdown joins all retained workers. Join errors are logged and
do not crash the controller. No worker mutates service ownership state.

Lookup workers reply using the original Envelope and existing actor reply routing.
The request helper converts operation failures before sending, so a failed reply
does not cause a second reply attempt. Mutation calls run in the controller and
preserve request order. Discovery timeouts belong to the Host resolver.

## Exports

| Binding | Purpose |
| --- | --- |
| [`new-resolver-params`](#new-resolver-params) | Build the supervised actor parameters for the resolver service. |

## Reference

### Procedures

#### new-resolver-params

```scheme def
(def (new-resolver-params (config :? ResolverConfig := #f)
                          directory: (directory : :string := (service-directory actor:/sys/resolver)))
  => ActorParams)
```

Constructs ActorParams using the supplied ResolverConfig or its default. The
directory defaults to `service-directory(actor:/sys/resolver)` and is expanded at
construction. The supervised thread enters that directory, borrows Host.resolver,
and posts readiness immediately before its receive loop. Shutdown drains admitted
lookups without closing the borrowed facade. See the [public lifecycle contract](../resolver.md).

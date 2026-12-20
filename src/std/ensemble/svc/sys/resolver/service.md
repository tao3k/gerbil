# Resolver control actor

`:std/ensemble/svc/sys/resolver/service` owns a controller and a bounded set of
one-request lookup subactors. The existing Host owns their borrowed Resolver.

## Exports

| Export | Reference |
| --- | --- |
| `new-resolver-params` | [Constructor](#new-resolver-params) |

## Lifetime

Only the controller mutates the worker list. It stores each spawned thread before
accepting another message, even if the worker finishes first. Admission and status
join dead workers; shutdown joins all retained workers. Join errors are logged and
do not crash the controller. No worker mutates service ownership state.

Lookup workers reply using the original Envelope and existing actor reply routing.
The request helper converts operation failures before sending, so a failed reply
does not cause a second reply attempt. Mutation calls run in the controller and
preserve request order. Discovery timeouts belong to the Host resolver.

## Reference

### new-resolver-params

Constructs ActorParams using the supplied ResolverConfig or its default. The
directory defaults to `service-directory(actor:/sys/resolver)` and is expanded at
construction. The supervised thread enters that directory, borrows Host.resolver,
and posts readiness immediately before its receive loop. Shutdown drains admitted
lookups without closing the borrowed facade. See the [public lifecycle contract](../resolver.md).

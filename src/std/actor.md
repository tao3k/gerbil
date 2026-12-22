# Actors

## Overview

An actor receives messages at an address. The same interaction forms
work with a local thread or, through an [Ensemble](ensemble.md), a
service on another host. Each request names a protocol so that a
receiver can serve several protocols in a single mailbox.

For example, a worker can handle jobs from a queue and answer status requests
from a supervisor. Each interaction has its own message pattern. The worker
decides when to receive it and what to send back.

```scheme
(import :std/actor)
```

### A local request

The worker handles one request and exits. The caller waits for the reply
and then joins the thread. No service registry or network listener is
involved.

```scheme
(def protocol-id "/example/count/v1")
(def worker
  (spawn
   (lambda ()
     (<- protocol: protocol-id
         (['count . items] (--> (length items)))))))
(def answer
  (->> (LocalActor worker) ['count 'one 'two] protocol-id timeout: 2))
(thread-join! worker)
answer   ; => 2
```

A timeout ends the caller's wait. The actor can still complete the
request. Consider whether a retry can repeat an effect, especially
when the request changes state.

### From a thread to a service

The [key-value store tutorial](../tutorial/kvstore/README.md) starts
with a local receive loop and a client, then deploys the actor as a
service. See [actor serialization](actor/serde.md) for transporting
messages and the [Ensemble tutorial](../tutorial/ensemble/README.md)
for creating and operating an ensemble.

### Local and hosted actors

Use `LocalActor` to address a thread directly. For a registered actor,
`ActorHost-lookup` returns a handle or `#f` if the name is absent.
`actor-local-host?` returns an `ActorHost` or `#f` without caching the
result. `actor-local-host` caches the host and raises an error when
none is configured. See [Local state](actor/state.md) for the scope of
the host binding.

## Exports

`:std/actor` re-exports [`:std/actor/api`](actor/api.md). The individual modules document
the bindings in each group.

| Module | Bindings |
| --- | --- |
| [Host](actor/host.md) | `ActorHost` and routing operations. |
| [Interactions](actor/interaction.md) | Send with `->`, request with `->>`, receive with `<-` and reply with `-->`. |
| [Local state](actor/state.md) | The current host, actor and message context. |
| [Messages](actor/message.md) | Addresses, `LocalActor`, envelopes and reply descriptors. |
| [Standard protocols](actor/proto.md) | Results, actor errors, ping, status and shutdown. |

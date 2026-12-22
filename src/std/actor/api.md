# Actor API

This module assembles the operations re-exported by
[`:std/actor`](../actor.md). Most programs use that shorter import.
Import [serialization](serde.md) separately when the messages must
cross a serialization boundary.

A local service can define a message type, send an instance to a thread and
match it in the receiving mailbox using just this API. A host enters the
picture when clients need to find the service by name.

```scheme
(import :std/actor/api)
```

## Exports

| Module | Public operations |
| --- | --- |
| [`:std/actor/host`](host.md#exports) | Register, look up and route actors through an `ActorHost`. |
| [`:std/actor/interaction`](interaction.md#exports) | Send, receive, reply and continue an interaction. |
| [`:std/actor/message`](message.md#exports) | Identify peers, envelopes and reply addresses. |
| [`:std/actor/proto`](proto.md#exports) | Use standard result records and control messages. |
| [`:std/actor/state`](state.md#exports) | Access actor-local state. |

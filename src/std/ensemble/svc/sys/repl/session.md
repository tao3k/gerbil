# REPL session lifetime

A session thread coordinates the console, evaluation and inspection requests
for one client. Each expression has its own evaluation, while the console
stays open across successive prompts.

When investigating a disconnection, follow the notification from the console
back to the session thread. The session owns cleanup for that interaction.

```scheme
(import :std/ensemble/svc/sys/repl/session)
```

## Exports

| Binding | Description |
| --- | --- |
| [`repl-session-thread`](#repl-session-thread) | Handle the initial request and subsequent messages for one REPL session until it closes. |

See also [REPL service](../repl.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `session-handler` | `StreamHandler` |

### Procedures

#### repl-session-thread

```scheme def
(def (repl-session-thread (config : ReplConfig)
                          (initial : Envelope))
  => :void)
```

Handle the initial request and subsequent messages for one REPL session until it
closes.

# Inspect messages

`:std/ensemble/svc/sys/inspect/proto` defines readable request objects for
`proto:/sys/inspect`. Every request expects an ordinary `!OK` or `!Error` reply.

## Exports

| Export | Reference |
| --- | --- |
| `!Query` | [!Query](#query) |
| `!Info` | [!Info](#info) |
| `!Platform` | [!Platform](#platform) |
| `!System` | [!System](#system) |
| `!ConfigureCommand` | [!ConfigureCommand](#configurecommand) |
| `!Actors` | [!Actors](#actors) |
| `!Services` | [!Services](#services) |
| `!ServiceStatus` | [!ServiceStatus](#servicestatus) |
| `!Supervision` | [!Supervision](#supervision) |
| `!Connections` | [!Connections](#connections) |
| `!Streams` | [!Streams](#streams) |

## Reference

### !Query

Fieldless base struct shared by Inspect query classes. The controller admits
queries with one `!Query?` predicate; workers dispatch the concrete request types.
Only concrete queries are registered for deserialization. Standard actor control
messages remain separate.

### !Info

No fields. Reply contains `ServerInfo`.

### !Platform

No fields. Returns the target triple as a string.

### !System

No fields. Returns the Gerbil and Gambit system version string.

### !ConfigureCommand

No fields. Returns Gambit's complete embedded configure command as a string.

### !Actors

No fields. Reply contains a list of `ActorInfo`, one per live registered actor.

### !Services

No fields. Reply contains a list of `ServiceInfo`.

### !ServiceStatus

`name` is a service-name string. Reply contains the service's own status payload.
The controller's own status uses standard actor-control `!Status`.

### !Supervision

`path` is a list of exact supervisor-name strings. Empty selects the Host root.
Reply contains immediate `ChildInfo` children; an unavailable path raises.

### !Connections

No fields. Reply contains a list of `ConnectionInfo`.

### !Streams

No fields. Reply contains active `StreamInfo` values.

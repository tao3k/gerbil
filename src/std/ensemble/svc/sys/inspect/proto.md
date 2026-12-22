# Inspect messages

`:std/ensemble/svc/sys/inspect/proto` defines readable request objects for
`proto:/sys/inspect`. Every request expects an ordinary `!OK` or `!Error` reply.

Look here when following a query from the client method to the service actor.
The request names the information to collect, and the reply carries a snapshot
the client can examine locally.

```scheme
(import :std/ensemble/svc/sys/inspect/proto)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`!Actors`](#actors) | Request the registered actors and their aliases. |
| [`!ConfigureCommand`](#configurecommand) | Request the configure command embedded in Gambit. |
| [`!Connections`](#connections) | Request a snapshot of the Host's connections. |
| [`!Info`](#info) | Request Server identity and resource counts. |
| [`!Platform`](#platform) | Request the target platform triple. |
| [`!Query`](#query) | Identify the common base of inspection requests. |
| [`!Services`](#services) | Request the configured service inventory. |
| [`!ServiceStatus`](#servicestatus) | Request a named service's status. |
| [`!Streams`](#streams) | Request a snapshot of active streams. |
| [`!Supervision`](#supervision) | Request the children of a supervisor by path. |
| [`!System`](#system) | Request the Gerbil and Gambit version string. |

## Reference

### Types and templates

#### !Actors

```scheme def
(defclass (!Actors !Query) () final: #t)
```

No fields. Reply contains a list of `ActorInfo`, one per live registered actor.

#### !ConfigureCommand

```scheme def
(defclass (!ConfigureCommand !Query) () final: #t)
```

No fields. Returns Gambit's complete embedded configure command as a string.

#### !Connections

```scheme def
(defclass (!Connections !Query) () final: #t)
```

No fields. Reply contains a list of `ConnectionInfo`.

#### !Info

```scheme def
(defclass (!Info !Query) () final: #t)
```

No fields. Reply contains `ServerInfo`.

#### !Platform

```scheme def
(defclass (!Platform !Query) () final: #t)
```

No fields. Returns the target triple as a string.

#### !Query

```scheme def
(defstruct !Query ())
```

Fieldless base struct shared by Inspect query classes. The controller admits
queries with one `!Query?` predicate; workers dispatch the concrete request types.
Only concrete queries are registered for deserialization. Standard actor control
messages remain separate.

#### !Services

```scheme def
(defclass (!Services !Query) () final: #t)
```

No fields. Reply contains a list of `ServiceInfo`.

#### !ServiceStatus

```scheme def
(defclass (!ServiceStatus !Query)
  ((name : :string))
  final: #t)
```

`name` is a service-name string. Reply contains the service's own status payload.
The controller's own status uses standard actor-control `!Status`.

#### !Streams

```scheme def
(defclass (!Streams !Query) () final: #t)
```

No fields. Reply contains active `StreamInfo` values.

#### !Supervision

```scheme def
(defclass (!Supervision !Query)
  ((path : (List :string)))
  final: #t)
```

`path` is a list of exact supervisor-name strings. Empty selects the Host root.
Reply contains immediate `ChildInfo` children; an unavailable path raises.

#### !System

```scheme def
(defclass (!System !Query) () final: #t)
```

No fields. Returns the Gerbil and Gambit system version string.

# Control requests

`:std/ensemble/svc/sys/control/proto` contains the internal, serde-readable
process messages. The public facade exposes `Control` methods instead.

A shutdown request and a restart request follow the same route to the owner.
The restart carries the additional information the runner needs to start the
next invocation.

```scheme
(import :std/ensemble/svc/sys/control/proto)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`!RestartProcess`](#restartprocess) | Request a Server process restart. |
| [`!ShutdownProcess`](#shutdownprocess) | Request a Server shutdown. |
| [`!StartService`](#startservice) | Request startup of a named service. |
| [`!StopService`](#stopservice) | Request shutdown of a named service. |

## Reference

### Types and templates

#### !RestartProcess

```scheme def
(defclass !RestartProcess
  ((params :? RestartParams := #f))
  final: #t)
```

Carries nullable `params` (`RestartParams`), defaulting to `#f` for the saved
launch. Uses `/sys/control/v0`. There is no private status request: status uses
`!Status` on the actor control protocol.

#### !ShutdownProcess

```scheme def
(defclass !ShutdownProcess () final: #t)
```

Requests process shutdown on `/sys/control/v0`. This differs from `!Shutdown`
on the actor control protocol, which stops only the service actor.

#### !StartService

```scheme def
(defclass !StartService
  ((name    :  :string)
   (module  :? ServiceModule := #f)
   (persist :  :boolean := #f))
  final: #t)
```

Request that the server start the named application service. Supply a
module specification and set `persist:` to save it for subsequent launches.

#### !StopService

```scheme def
(defclass !StopService ((name : :string)) final: #t)
```

Stop the named application service. The name must begin with `/app/`.

# Control requests

`:std/ensemble/svc/sys/control/proto` contains the internal, serde-readable
process messages. The public facade exposes `Control` methods instead.

## Exports

| Export | Reference |
| --- | --- |
| `!ShutdownProcess` | [Shutdown](#shutdownprocess) |
| `!RestartProcess` | [Restart](#restartprocess) |

## Reference

### !ShutdownProcess

Requests process shutdown on `/sys/control/v0`. This differs from `!Shutdown`
on the actor control protocol, which stops only the service actor.

### !RestartProcess

Carries nullable `params` (`RestartParams`), defaulting to `#f` for the saved
launch. Uses `/sys/control/v0`. There is no private status request: status uses
`!Status` on the actor control protocol.

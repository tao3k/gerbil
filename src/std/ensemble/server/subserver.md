# Native subserver entry point

`:std/ensemble/server/subserver` runs the Server process supervised by Exec.

## Exports

| Export | Purpose |
| --- | --- |
| [main](#main) | Start or reopen a managed Server. |

## Reference

### main

`(main socket-path)` connects to the parent's private Unix socket, unlocks
the selected Server home, starts the configured services and reports the DID
and bound addresses. Process replacement reconnects to the parent and repeats
the handshake. The runner owns the Server until shutdown.

# Native subserver entry point

A subserver runs in its own process under the supervision of
[Exec](../svc/sys/exec.md). It starts the services configured in its
Server home and reports its identity and listening addresses to the parent.

Use a subserver when a set of services needs a separate process lifetime. The
parent supervises the process and the child Server manages the services inside
it.

```scheme
(import :std/ensemble/server/subserver)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`main`](#main) | Start or reopen a managed Server. |

## Reference

### Procedures

#### main

```scheme def
(def (main (path : :string))
  => :void)
```

`(main socket-path)` connects to the parent's private Unix socket, unlocks
the selected Server home, starts the configured services and reports the DID
and bound addresses. Process replacement reconnects to the parent and repeats
the handshake. The runner owns the Server until shutdown.

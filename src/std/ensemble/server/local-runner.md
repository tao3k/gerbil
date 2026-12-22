# Local Server runner

The local runner starts a deployed Server in its own process. It is the
executable entry point for the runner, while lifecycle operations live in
the Server API.

Start here to follow the path from an executable invocation to an open Server
home. The [runner](runner.md) takes over when the live process receives a
shutdown or restart request.

```scheme
(import :std/ensemble/server/local-runner)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`main`](#main) | Run a local deployment under the launcher, reporting startup through the control channel. |

See also [Server runtime](../server.md).

## Reference

### Procedures

#### main

```scheme def
(def (main home (mode #f) (credential #f)))
```

Run a local deployment under the launcher, reporting startup through the control
channel.

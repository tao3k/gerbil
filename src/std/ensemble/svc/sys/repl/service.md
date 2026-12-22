# REPL service startup

The Server uses the service parameters to start the REPL actor. Each
interactive session then has its own execution state.

The service actor is the entry point shared by clients. Follow an individual
interaction into the [session thread](session.md) to see how its console and
evaluations are coordinated.

```scheme
(import :std/ensemble/svc/sys/repl/service)
```

## Exports

| Binding | Description |
| --- | --- |
| [`new-repl-params`](#new-repl-params) | Build the parameters used to start the remote evaluation service. |

See also [REPL service](../repl.md).

## Reference

### Procedures

#### new-repl-params

```scheme def
(def (new-repl-params (config :? ReplConfig := #f)
                      directory: (directory : :string := (service-directory actor:/sys/repl)))
  => ActorParams)
```

Build the parameters used to start the remote evaluation service.

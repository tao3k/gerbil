# Execution service startup

The parameter constructor connects the execution service to Server
supervision. It supplies the service entry point and the configuration for
managing child processes.

Use this entry point when assembling the Server's service tree. Once the
service is running, a program submits jobs through the [Exec
client](client.md).

```scheme
(import :std/ensemble/svc/sys/exec/service)
```

## Exports

| Binding | Description |
| --- | --- |
| [`new-exec-params`](#new-exec-params) | Prepare the parameters used to start the execution service. |

See also [Exec service](../exec.md).

## Reference

### Procedures

#### new-exec-params

```scheme def
(def (new-exec-params (config :? ExecConfig := #f)
                      directory: (directory : :string := (service-directory actor:/sys/exec)))
  => ActorParams)
```

Prepare the parameters used to start the execution service.

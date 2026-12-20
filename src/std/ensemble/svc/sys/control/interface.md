# Control interface

`:std/ensemble/svc/sys/control/interface` defines process-control calls and
format/serde-readable values. Requests do not directly close the Server.

## Exports

| Export | Reference |
| --- | --- |
| `Control` | [Methods](#control) |
| `RestartParams` | [Restart selection](#restartparams) |
| `ControlAction` | [Accepted action](#controlaction) |
| `ControlStatus` | [Pending action](#controlstatus) |
| `actor:/sys/control`, `proto:/sys/control` | [Names](#actor-and-protocol-names) |

## Reference

### Control

- `(status) => ControlStatus` queries the shared actor control protocol.
- `(start-service! name descriptor #t)` admits and persists an application
  service and returns its Handle once the supervisor publishes readiness.
  A `ServiceModule` names persistent Loader uploads in dependency order and a
  fully qualified factory symbol. The factory receives the service configuration
  in its own directory and returns ActorParams or SupervisorParams. Use
  `upload-service-module!` in `:std/ensemble/client/modules` to build the descriptor.
  Persistence defaults to false. Persistent admissions are recorded in the
  Server home's ordered `services` manifest and restored after configured services.
- `(stop-service! name)` stops an application service and its dependents.
  `(start-service! name)` starts its retained specification. Inspect continues
  to list the service while stopped. Module admission runs trusted native code
  in the Server process and requires administrative Control authority.
- `(shutdown!) => void` requests process shutdown.
- `(restart! (params #f)) => void` requests restart. `#f` selects the saved launch;
  otherwise pass `RestartParams` to select replacements.

Success means acceptance. Preparation failures and duplicate requests become
actor errors. See [handoff and delivery semantics](../control.md#ownership-and-acceptance).

### RestartParams

A readable object with nullable string fields `executable` and `gerbil-home`,
both defaulting to `#f`. Omitted fields retain the runner's saved configuration.
The client does not expand paths in its own filesystem; the runner validates
and normalizes them against its deployment. A Gerbil-home selection may require
selecting the matching launcher; the preparation policy owns that translation.
Arguments, environment and Server home retain the saved launch settings.

### ControlAction

A readable accepted request with `action` restricted to `shutdown` or `restart`
and nullable `restart` parameters. Shutdown actions have no restart parameters.
Restart parameters are the preparation policy's result, or `#f` for the saved
launch. Treat accepted actions and their parameters as immutable.

### ControlStatus

A readable snapshot with nullable `pending` (`ControlAction`), initially `#f`.
It records acceptance, not completion of process cleanup or replacement.

### Actor and protocol names

Both named constants identify `/sys/control/v0`. Generic status, ping and actor
shutdown use `proto:/actor/control`.

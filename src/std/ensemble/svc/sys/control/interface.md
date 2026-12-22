# Control interface

`:std/ensemble/svc/sys/control/interface` defines process-control calls and
format/serde-readable values. Requests do not directly close the Server.

Keep the requested action separate from its observed status. `RestartParams`
describes a proposed restart, while `ControlStatus` describes the state the
service reports to its caller.

```scheme
(import :std/ensemble/svc/sys/control/interface)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`Control`](#control) | Request Server and service lifecycle changes. |
| [`ControlAction`](#controlaction) | Describe an accepted restart or shutdown. |
| [`ControlStatus`](#controlstatus) | Inspect the pending control action. |
| [`RestartParams`](#restartparams) | Select the executable and Gerbil home for a restart. |
| [`actor:/sys/control`](#actor-and-protocol-names), [`proto:/sys/control`](#actor-and-protocol-names) | Identify the control actor and its request protocol. |

## Reference

### Types and templates

#### Control

```scheme def
(interface Control
  (status)
  => ControlStatus
  (start-service! (name : :string)
                  (spec :? ServiceModule := #f)
                  (persist? : :boolean := #f))
  => Handle
  (stop-service! (name : :string))
  => :boolean
  (shutdown!)
  => :void
  (restart! (params :? RestartParams := #f))
  => :void)
```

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

#### ControlAction

```scheme def
(defclass ControlAction
  ((action  :~ (one-of shutdown restart))
   (restart :? RestartParams := #f))
  final: #t)
```

A readable accepted request with `action` restricted to `shutdown` or `restart`
and nullable `restart` parameters. Shutdown actions have no restart parameters.
Restart parameters are the preparation policy's result, or `#f` for the saved
launch. Treat accepted actions and their parameters as immutable.

#### ControlStatus

```scheme def
(defclass ControlStatus
  ((pending :? ControlAction := #f))
  final: #t)
```

A readable snapshot with nullable `pending` (`ControlAction`), initially `#f`.
It records acceptance, not completion of process cleanup or replacement.

#### RestartParams

```scheme def
(defclass RestartParams
  ((executable  :? :string := #f)
   (gerbil-home :? :string := #f))
  final: #t)
```

A readable object with nullable string fields `executable` and `gerbil-home`,
both defaulting to `#f`. Omitted fields retain the runner's saved configuration.
The client does not expand paths in its own filesystem; the runner validates
and normalizes them against its deployment. A Gerbil-home selection may require
selecting the matching launcher; the preparation policy owns that translation.
Arguments, environment and Server home retain the saved launch settings.

### Constants

#### Actor and protocol names

```scheme def
(def actor:/sys/control "/sys/control/v0")
(def proto:/sys/control "/sys/control/v0")
```

Both named constants identify `/sys/control/v0`. Generic status, ping and actor
shutdown use `proto:/actor/control`.

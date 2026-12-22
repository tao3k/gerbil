# Server interface

## Overview

`:std/ensemble/server/interface` defines the live Server interface and its ambient
parameter. The [runtime](../server.md) owns provisioned storage, a Host, and
configured service roots.

Pass a `Server` explicitly to code that may work with several instances. Code
running within a single service can obtain the surrounding Server through
`current-server`.

```scheme
(import :std/ensemble/server/interface)
```

### Execution context

`current-server` holds the live interface. The separate
[`current-server-directory`](config.md#current-server-directory) parameter holds
the Server home path. Services must start with their own service directory as
`current-directory`, including their supervised actors and restarted incarnations.
Binding the caller's directory around a supervisor request alone does not establish
the execution context of an actor spawned by the supervisor.

The runtime establishes these bindings inside constructors and supervised entry
procedures, including service subtrees and restarted incarnations.

## Exports

| Binding | Purpose |
| --- | --- |
| [`Server`](#server) | Manage the Server's Host and its configured services. |
| [`current-server`](#current-server) | Get or bind the current Server. |

## Reference

### Types and templates

#### Server

```scheme def
(interface (Server Closer)
  (name)
  => :string
  (aliases)
  => List
  (announce)
  => (List Address)
  (state)
  => :symbol
  (services)
  => List
  (directory)
  => :string
  (host)
  => Host
  (capabilities)
  => Cap
  (subserver-passphrase (slot : :string) (create? : :boolean := #f))
  => (Maybe :u8vector)
  (register-subserver-peer! (did : :string))
  => :procedure
  (start! (service : :string))
  => :void
  (start-service! (service : :string)
                  (spec :? ServiceModule := #f)
                  (persist? : :boolean := #f))
  => Handle
  (stop! (service : :string))
  => :boolean
  (service (name : :string))
  => (Maybe Handle)
  (status (service : :string)
           timeout: (timeout : :real := 5))
  => :t
  (restart! (service : :string))
  => :void)
```

| Method | Result | Contract |
| --- | --- | --- |
| `name()` | string | Configured semantic Server name. |
| `aliases()` | list of strings | Primary Server name plus configured aliases, deduplicated. |
| `announce()` | `(List Address)` | Announcement addresses from the running Server's configuration. |
| `state()` | symbol | `opening`, `running`, `closing`, or `closed`. |
| `services()` | list of strings | All configured roots in declared order, including those not yet constructed or currently stopped/failed. |
| `directory()` | string | Absolute Server home. |
| `host()` | Host | Borrowed Host; ownership remains with Server. |
| `capabilities()` | [Cap](../svc/sys/cap.md#cap) | Borrowed live capability administration, available during service construction. No close operation or private-key access. |
| `service(name : :string)` | Handle or false | Ready configured service, addressed by its stable registered name. The Handle conveys no capability. |
| `start!(service : :string)` | void | No-op if already running; otherwise restart the retained specification and its dependent closure. Unknown names fail. |
| `start-service!(name [descriptor [persist?]])` | Handle | Admit an application factory or start its retained specification, then wait for readiness. Persistence defaults to false. |
| `subserver-passphrase(slot [create?])` | byte vector or false | Retrieve a slot's named passphrase from the owning keystore. Pass `#t` to create a random credential when absent. |
| `register-subserver-peer!(did)` | procedure | Allow the running child to authenticate its transport to this Server. Exec calls the returned procedure on exit to release the registration. |
| `stop!(service : :string)` | boolean | Stop the service and its dependents; retain specifications and data. False for an unknown name. |
| `status(service : :string timeout: 5)` | service-specific status object | Query `!Status` through `/actor/control/v0`. |
| `restart!(service : :string)` | void | Restart through the owning supervisor, stopping transitive dependents first and restoring them after prerequisite readiness. |
| `close()` | void | Close owned services and infrastructure. Also available by downcasting to Closer. |

Restart waits for the affected services to become ready or reports failure. Services
handle ordinary shutdown; there is no separate restart message or in-place recovery
mechanism. Start/restart do not start an unrelated stopped prerequisite implicitly;
the existing supervisor's dependency readiness and timeout rules apply. Service
operations address configured roots; internal actors remain managed by their owning
service subtree. Unavailable status requests fail. Stopping a system service also
stops application services that depend on the system readiness barrier.

### Procedures

#### current-server

```scheme def
(def current-server
  (make-parameter #f
    (lambda ((server :? Server))
      server)))
```

A parameter holding a `Server` interface or `#f` when no Server is installed.
Its value is scoped dynamically with `parameterize`; leaving that scope restores
the previous value. It is distinct from the directory used to resolve stored paths.

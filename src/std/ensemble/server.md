# Server runtime

## Overview

`new-server` opens a provisioned Server home and starts the configured service
roots under the Host Supervisor. The services share one Host and its keystore.

Use `call-with-server` to run a computation in that Server's environment.
Closing the Server is a separate operation that stops the services before
releasing the Host and keystore.

```scheme
(import :std/ensemble/server)
```

### Service roots and dependencies

System and application services are logical groups with names beneath `/sys/`
and `/app/`. Their roots share one supervisor so dependencies across those groups
use the existing supervisor graph. Each service may itself be an ActorParams leaf
or a SupervisorParams subtree. The Server adds Logger as a prerequisite of every
system service and every configured system service as a prerequisite of each
application service. Additional dependencies come from the returned parameters.

Supply factories in dependency order, as association lists mapping names to local
procedures. The supervisor validates that dependencies refer to already configured
roots. There is no separate Server recovery graph or automatic module loader.
Logger is implicit and cannot also appear in the supplied lists.

```scheme
(new-server home passphrase
  system: [(cons "/sys/example/v0" new-example-params)]
  application: [(cons "/app/example/v0" new-app-params)])
```

Each constructor receives its service's format-readable configuration, or `#f`
when no configuration file exists. Logger instead defaults to `LoggerConfig`.
The constructor returns ActorParams or SupervisorParams with the configured name.
The Server copies those parameters and wraps their entry procedures. Configuration
is read and constructors are called once during Server startup; supervisor restarts
reuse those parameter snapshots. Updating files does not silently change a running
service's dependencies or settings.

Application constructors are not called until all system services are ready.
Services start in their own directories beneath `svc/`. Actor entries and subtree
initializers bind `current-server`, `current-server-directory`, `current-host`,
and `current-actor-host`. A service subtree receives a Supervisor facade that
establishes the same context for its children, including children started later
and restarted incarnations. Internal children share their owning service's data
directory; separately configured service roots have separate directories.

### Ownership and shutdown

An exclusive `server.lock` is held for the running instance. A second opener of
the same home fails immediately with Timeout. This is separate from `config.lock`,
whose short-lived shared/exclusive locks protect configuration operations.

Opening validates the stored identity against the authenticated keystore and
requires the capability database to exist. Host construction takes ownership of
the capability context on success. The Server keeps the keystore open until its
Host has closed; it does not close the transferred context separately. Host owns
the address book, networking, resolver, publisher, and supervisor.

`Server.capabilities()` returns a cached [Cap facade](svc/sys/cap.md#cap) over that
live context. It supports trust administration and issuance without transferring
ownership or opening parallel storage. The facade is available before service
constructors run, and remains usable through service shutdown until Host close.

Close stops service roots in reverse construction order, with dependency closures
handled by the supervisor. Logger remains available through application and other
system-service cleanup. Host closes after service shutdown, followed by keystore
and the instance lock. Close is idempotent and serialized. A service cannot close
its owning Server from its supervised entry thread. If service or Host shutdown
fails, storage and the instance lock remain owned so close can be retried.

Constructor failure attempts the same reverse cleanup before rethrowing. Cleanup
errors are logged without replacing the startup error. As with Host, a service
that refuses cooperative shutdown can prevent full cleanup; no forceful thread
termination is added.

## Exports

| Binding | Purpose |
| --- | --- |
| [`Server`](server/interface.md#server) | Manage the Host and its configured services. |
| [`ServerLaunch`](server/runner.md#serverlaunch), [`ServerRunner`](server/runner.md#serverrunner), [`new-server-runner`](server/runner.md#new-server-runner) | Launch and supervise a Server process. |
| [`call-with-server`](#call-with-server) | Run a procedure with the Server context installed. |
| [`:std/ensemble/server/config`](server/config.md#exports) | Locate a Server's files and manage its configuration. |
| [`current-server`](server/interface.md#current-server) | Get or bind the current Server. |
| [`new-server`](#new-server) | Construct a Server and start its configured services. |

## Reference

### Procedures

#### call-with-server

```scheme def
(def (call-with-server (server : Server)
                      (thunk  : :procedure))
  => :t)
```

`call-with-server` binds the ambient Server, home, Host, actor
Host, and working directory while calling `thunk`, restoring the caller's parameters
afterward. It borrows the Server and does not close it. Service entry wrappers
additionally select the owning service's working directory.

#### new-server

```scheme def
(def (new-server (directory  : :string)
                 (passphrase : :u8vector)
                 configure: (configure : :procedure := void)
                 roots: (roots : List := [])
                 input-anchors: (anchors : List := [])
                 system: (system : List := [])
                 application: (application : List := [])
                 on-error: (on-error :? :procedure := #f)
                 logger-on-error: (logger-on-error : :procedure := logger-exit-on-error))
  => Server)
```

`directory` names an existing provisioned home; `passphrase` is borrowed byte-vector
input and is not retained in configuration. The constructor returns after all service
roots are ready. Provisioning is provided separately by
[`create-server!`](server/util.md#create-server).

`configure:` receives the freshly read `ServerConfig` under the instance lock,
before the Host or any service starts. A managed container uses this callback
to set its listener and announced addresses for the current process only.

Listener addresses, announced addresses, aliases, upstreams, and registries come
from ServerConfig. Host policy is normalized at startup. When publishing announced
addresses, the Server name is prepended to the configured aliases. Listener addresses
are not automatically announced. The supervisor uses dependency-ordered shutdown.

`logger-on-error` selects the Logger's existing failure policy. Its default reports
to the console and exits the process. A supplied policy has the existing Logger
semantics; the Server does not introduce another sink-recovery mechanism.

`on-error`, when supplied, receives `(service-name failure)` from the root
supervisor on exhausted child restart intensity, or `(#f failure)` on supervisor
failure. It is a notification callback: do not block, join services, or call back
into the supervisor. The process runner uses it to select terminal system failures.

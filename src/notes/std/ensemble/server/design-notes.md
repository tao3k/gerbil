# Server design notes

## First runtime increment (2026-11-06)

The concrete Server runtime now composes the provisioned home, Host, Logger, and
configured service roots. Small test services exercise lifecycle and context
propagation. Remaining production system services and a persisted service manifest
follow this foundation. See the [runtime API](../../../../std/ensemble/server.md).

Public entry points:

```scheme
(new-server directory passphrase ...) => Server
(call-with-server server thunk) => :t
```

`new-server` opens a provisioned home and returns only after its configured service
trees are ready. Provisioning remains `create-server!` in `server/util`; opening
must not silently create missing credentials or capability storage. The passphrase
is a runtime argument, never a configuration field. `call-with-server` binds the
live Server, its home, and its Host for a caller's dynamic extent; it does not take
ownership of the Server.

The Server surface is `name`, `directory`, `host`, service operations
`start!(service)`, `stop!(service)`, `service(name)`, `status(service)`, and `restart!(service)`,
and `Closer.close`. Service arguments identify configured services by name.
`start!` starts a configured service and waits for readiness. `stop!` stops it and
its dependents in dependency order, retaining configuration and service data so
it can be started again. These operations reuse the owning Supervisor; stopping
a service does not remove its configuration. `service(name)` returns a Handle for
a running, ready service, or `#f` if it is unknown or unavailable. The Handle uses
the Server's Host DID and the service's registered name, so it follows replacement
incarnations after restart. It identifies a destination; it does not grant authority
to call the service. The Host is borrowed.
Closer is implemented separately so that interface downcasting works.
Status uses actor-control `!Status`; restart delegates to the owning Supervisor.
There is no alternate service restart message or parallel recovery engine.

Lifecycle requirements for this increment:

1. Establish exclusive running-instance ownership of the provisioned home, separate
   from the short-lived configuration operation lock.
2. Read configuration, authenticate/open the keystore, open the capability context,
   normalize Host policy, and construct the Host. Successful Host construction owns
   the capability context; failed construction leaves it with the opener. The
   Server retains the keystore until Host cleanup finishes.
3. Start Logger before other configured services. Create the application tree only
   after every configured system service publishes readiness.
4. Bind `current-server`, `current-server-directory`, the Host context, and each
   service's directory inside its actual initializer/actor entry, including restart.
   Parameters around a supervisor RPC do not propagate into its newly launched actor.
5. Stop applications before system services and Logger last. Keep Host resources
   available while services stop; then close Host, keystore, and the instance lock.
   Partial startup must unwind only resources actually acquired, in reverse order.

The existing Supervisor handles sibling dependencies and subtree readiness. Its
dependency names are resolved within the owning scope. The sys/app tree layout
must therefore represent dependencies at the appropriate common scope; simply
placing a Logger leaf below sys does not make an app subtree depend on that leaf.
System and application service roots therefore share the Host root supervisor. The
Server adds Logger as a dependency of every system root and all system roots as
dependencies of every application root. Each root may itself be a supervised
subtree. This lets the existing dependency graph stop and restart across groups.

Service declarations are local constructor association lists, supplied in dependency
order through `system:` and `application:`. Constructors receive the per-service
`config` object and return ActorParams or SupervisorParams. They run once; restart
uses the resulting parameter snapshot. A contextual Supervisor facade wraps child
entry procedures inside subtrees, so services retain their Server, Host, and directory
bindings across supervisor RPCs and restarts. Persisted module loading is deferred.

ServerConfig also stores listener and announced addresses, aliases, upstreams, and
registries. The primary server name joins the published aliases when explicit
announced addresses are present. The instance holds `server.lock` separately from
the configuration lock. Failed cooperative shutdown retains storage and the instance
lock for a later close attempt; supervised service threads cannot close their owner.

### Runtime verification

Native follow-up (2026-11-08): the four-core stdlib rebuild and all ten selected
regression modules passed. Two network modules required an unsandboxed rerun
because the sandbox denied local sockets. No code fixes were needed. See
`build-native-final.log`, `native-regression.log`, and
`native-network-regression.log` in the artifact directory below. This supersedes
the pending-native status recorded at the initial checkpoint.

All 23 source-loaded Server cases pass: six runtime, eleven configuration, and six
offline utility cases. Runtime checks include dependent restart/start/stop, subtree
context, exclusive home ownership, startup rollback, and shutdown timeout followed
by successful retry. MCP balance, full module expansion, and whitespace checks pass.
Native verification is pending: the initial build found a nullable return-type
error, now fixed; the retry was stopped to avoid overlapping the other session's
core build. Logs are under
`/home/vyzo/tmp/ensemble-host/server-runtime-20261106/`. The user approved this runtime checkpoint for commit on 2026-11-07.
See the [implementation checkpoint](../host/implementation-notes.md)
for build recovery and the remaining native regressions.

## Configuration and provisioning checkpoint (2026-11-02)

This section records the earlier configuration increment; runtime status above
supersedes its references to future or unimplemented lifecycle work.

Agreed with vyzo:

- The [server data directory](../../../../std/ensemble/server/config.md#server-directory) supplies the default home.
- The semantic Server name is its primary Host alias; cryptographic identity is
  persisted separately in configuration. Private keys remain in the keystore.
- Server names use DNS-host syntax without label or total-name length limits,
  reusing the stdlib matcher. Service names allow slashes for UCAN actor groups;
  the name becomes a directory hierarchy under `svc/`, with `config` as a file
  inside each service directory. `/ensemble/resolver/v0` therefore owns
  `svc/ensemble/resolver/v0/`, which can also hold service data and is its intended
  working directory when started. Removing configuration preserves service data
  and child services. Listing returns canonical names with a leading slash.
- `service-directory` returns the service directory; `service-config-path` returns
  the `config` file inside it. Service helpers accept a plain optional base argument,
  defaulting to `current-server-directory`. The parameter holds an absolute home
  path; the future runtime supplies it when starting services.
- `create-service-directory!` creates the hierarchy without overwriting existing
  configuration or data. Service utilities are grouped after Server utilities.
- The layout uses `config`, `svc/`, `keys/`, `cap/`, and `addr/`.
- Configuration consists of plain objects with `defobject-untaint`, written with
  `write-object` and read with `read-object` from `:std/format`.
- `:std/ensemble/server/config` provides directory and persistence primitives.
- `:std/ensemble/server/util` provides programmatic provisioning and storage
  administration for tests and the future CLI.
- After Server implementation, revamp `gxensemble` so an administrator can provision
  a home, package it, and ship it to another machine for instantiation.

`ServerConfig` contains name, identity, and Host configuration. Supervisor,
Resolver, Publisher, Network configuration, and Network limits are nested in Host configuration;
AddressBook limits are nested in Resolver configuration. Each component configuration
class has `defobject-untaint` in its defining module. A separate `:std/time/serde`
module supplies the same support for nested timeout objects without introducing a
time/I/O/serde dependency cycle. Normalization remains a startup operation.

Stored address-book paths stay relative to the Server home. Reading expands them
against that home, without changing the working directory. Writing a loaded config
stores paths under its home relatively again without mutating the caller; external
absolute paths and `":memory:"` remain unchanged. Offline address administration
uses the resolved configured path and Host policy rather than the fixed layout path.

Service configuration classes belong to service modules. The Server/service runtime
interfaces remain to be settled. Provisioning does not start
a Host. The address-book utility reuses the public Resolver facade without an actor.
Key and capability utilities expose scoped access to the existing owning interfaces.

The next design step is concrete service trees before settling service lifecycle
methods. `:std/ensemble/server/interface` now defines an empty `Server` interface
and a separate `current-server` parameter for the live interface. Services must
start in their own service directory, including initialization, supervised actors,
and restarted incarnations. `current-server-directory` continues to identify the
Server home. Parameter propagation must be tested across supervisor actor requests;
the caller's dynamic environment alone does not establish the child's context.

The interface passed balance and module expansion checks. A source-loaded check
verified the unset value, binding a Server interface, and restoration after scope
exit. No service runtime or lifecycle API is implemented yet.

The broader Server, service and child-process lifetime decisions remain in the
[Host design notes](../host/design-notes.md#agreed-server-composition-and-scoped-child-lifetimes-2026-09-17).

## Service trees and startup ordering

The Server has system (`sys`) and application (`app`) service trees. The system
service inventory is logger, fs, exec, REPL, inspect,
cap, resolver administration, and loader. Application services and subtrees are
configured by the application.

Standard service modules use `:std/ensemble/svc/{sys,app}/<service>`; programmer
services can live in their own packages. Exec (`/sys/exec/v0`) owns execution of a
Gerbil module in a fresh subprocess, a native binary, or a Podman container.
Its service configuration includes the startup execution profile: named launch
specifications, process counts, dependencies and supervision policies. Provisioning
`svc/sys/exec/v0/config` must allow a Server to start all required executions under
supervision. Exec reports ready after the configured profile initializes; Server
shutdown disables recovery and stops all configured, dynamic and detached executions.
See the [service implementation drafts](../svc/design-notes.md) for the full
inventory, proposed actor trees, stdlib reuse, dependencies, and first test cases.

Logger starts first and stops last within the system tree. Unexpected Logger
failure is terminal for the running Server instance; it is not an independently
recoverable service failure. Failure cleanup must not depend on the failed Logger.
Normal Logger shutdown occurs only after application and other system services
have stopped. Logger owns the process-wide system logger, attaches a required
rotating sink, and manages additional sinks dynamically. Only one owning Logger
service may run in a process; a second ownership attempt is rejected. Optional
additional sink failures detach that sink; required sink failures are terminal.

Every configured system service must initialize and publish readiness before the
application service tree is created. A system startup failure prevents application
tree creation and unwinds the started system services and owned infrastructure.
The application tree stops before the system tree during normal Server shutdown.
Runtime failure policy for other system services remains to be settled separately.

The `data` upload/download protocol is reusable independently of the
FS service. FS owns its files and transfers; Logger owns logs and
can expose downloads using the shared protocol; Loader owns module installation
and loading while using the protocol to obtain code. A protocol dependency alone
does not imply a running-service dependency. Actual dependencies on a FS
instance must be represented in the service lifecycle configuration.

REPL depends on Loader so clients can upload and load modules dynamically during
sessions. Loader starts before REPL and stops after it. Expansion runs locally at
the client; the Server evaluates the expanded requests against its runtime modules.

The first runtime increment above implements the lifecycle foundation. Services
other than Logger remain planned.

## Verification checkpoint

All modified source files and the build-spec edit passed MCP balance checks and
checkout-local module expansion. MCP syntax checking cannot resolve the new module
before installation, so full expansion used an isolated source load path.

The initial 36 cases passed across the three reader suites and two Server suites, with
exit status 0 and no warnings. The focused suites cover DNS-name syntax without length limits, hierarchical
service names, component configuration round-trip,
slot-contract validation, failed-write preservation, exclusive creation, persistent
identity, key/capability mutation, plain-value address administration, callback cleanup,
home relocation, and refusal to recreate missing stores or accept mismatched identity.

The populated configuration exposed a format-reader bug: a leading-dot float such
as `.25` was treated as an improper-list marker. The reader now recognizes the dot
as a tail marker only when it is a complete token. Reader regression coverage includes
leading-dot numbers and symbols, vectors, and genuine improper tails.
For these source-only checks, the runner records the already evaluated config module
in the runtime loader table so format class loading does not demand unbuilt native
modules. No production loader changes or serialization substitutions are involved.
The source overlay also includes callers of changed configuration constructors:
mixing their old compiled callers with source-defined types produced missing-symbol
warnings and a provisioning crash. The consistent overlay passed all cases.

After replacing encoded filenames with service directories and adding ambient
helpers, all 14 Server cases passed with exit status 0 and no warnings. Coverage
includes recursive service discovery, preservation of parent data and child
configuration, invalid path components, ambient context, and explicit Server homes.
The follow-up log is `service-directory-tests.log` in the artifact directory below.

After moving component configuration into HostConfig and adding path expansion on
read, all 36 cases across Host configuration, Server configuration, and Server
utilities passed with exit status 0 and no warnings. These include normalization
preserving nested policy, read/write portability, reading from another working
directory, relocation, external paths, the memory sentinel, and administration of
a custom address-book path. The log is `aggregate-path-tests.log`. The Host
constructor also passed module expansion; native Host integration remains pending
a rebuild because HostConfig's layout changed.

Artifacts are under `/home/vyzo/tmp/ensemble-host/server-config-20261102/`.
No native rebuild or installed-module verification has run for this increment.
Changes are uncommitted for review.


## Server process control (2026-11-15)

The [Control service](../../../../std/ensemble/svc/sys/control.md), `/sys/control/v0`, requests shutdown
or restart of the Server process, either with its
saved launch configuration or a freshly installed replacement executable/Gerbil
system. Validate the replacement before shutdown. The service acknowledges and
hands the request to the top-level runner; that runner closes services in reverse
dependency order, then Host/databases, before replacing the process. The actor
itself does not perform process replacement.

The actor uses a runner-owned `Completion`, posted after successful reply
submission. The runner can complete it exceptionally on terminal failure; the
first outcome wins. The completion survives supervised actor restarts and is
never reset during that Server lifetime. The runner validates and normalizes
requested `RestartParams` before acceptance; the service never calls
`Server.close` from its own supervised thread.

[`ServerRunner`](../../../../std/ensemble/server/runner.md) now owns this handoff and the explicit `ServerLaunch`
settings. After successful Server cleanup it returns an exit status or performs
raw `execve` from `:std/os/exec`, retaining the process PID. Cleanup failure
prevents replacement and retains ownership. Exec failure restores the native
working directory and propagates. The launcher supplies credentials after
replacement; the runner does not persist them. Root system-service restart
exhaustion and Logger failure select terminal shutdown; application-root failures
stay under supervision.

A Server can be a naked standalone binary. Do not make a full Gerbil installation,
module launcher or Podman backend mandatory. Exec advertises optional module,
managed-subserver and managed-container capabilities; see its
[launch plan](../../../../std/ensemble/svc/sys/exec.md). Container images are uploaded/local by default;
pulling requires an explicit option and configured registry.

The outbound-only [client package](../client/design-notes.md) hosts the REPL
frontend and shell client. No separate Shell service is planned. These decisions
supersede the older independent-Shell draft.

Named executions also require packaged application configuration and supporting
files, separate from ExecConfig's launch/supervision settings. The Exec draft
proposes `exec/<name>/config` and sibling files under the Server home, with relative
paths and directory/config utilities analogous to services. Replicas can use private
directories, a shared directory, or both, with an explicit cwd choice. Web workers
can share site content while retaining private local state. The complete Server
home is the provisioning unit.

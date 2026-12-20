# Exec service

The native executable service lives in `:std/ensemble/svc/sys/exec` and registers as `/sys/exec/v0`.

## Exports

| Export | Reference |
| --- | --- |
| `actor:/sys/exec`, `proto:/sys/exec` | [Actor and protocol names](#actor-and-protocol-names) |
| `new-exec-params`, `ExecConfig` | [Service configuration](#service-configuration) |
| `new-exec-client`, `Exec` | [Service client](#service-client) |
| `ExecParams`, `ExecModule` | [Launch parameters](#launch-parameters) |
| `ExecContainer` | [Running a Podman container](#running-a-podman-container) |
| `ExecPort` | [Publishing container ports](#publishing-container-ports) |
| `Execution`, `ExecutionInfo`, `ExecutionExit`, `ExecStatus` | [Process control and status](#process-control-and-status) |
| `ExecutionIO`, `ExecutionPosition` | [IO attachment](#io-attachment) |
| `ExecutionSpec`, `ExecutionGroup`, `ExecutionGroupStatus`, `ExecutionMember` | [Supervised native groups](#supervised-native-groups) |

## Running a native executable

Include `(cons actor:/sys/exec new-exec-params)` in the Server's system service
factories. From a registered client actor, call `new-exec-client` with its remote
Handle. The service grants the requesting Host access to the new execution.

```scheme
(using ((exec (new-exec-client (Handle server-id actor:/sys/exec)) : Exec)
        (job (exec.execute (ExecParams program: "/bin/cat")) : Execution)
        (io (job.attach) : ExecutionIO)
        (input (io.stdin) : Writer))
  (unwind-protect!
    (begin
      (input.write (string->utf8 "hello\n"))
      (input.close)
      (display (utf8->string (read-all-from-reader (io.stdout))))
      (job.wait))
    (io.close)))
```

`ExecParams.arguments` contains the arguments after the executable name.
The service starts the program in its own directory under `jobs/` by default.
An explicit directory is resolved against the Exec service directory. An omitted
environment uses `ExecConfig.environment`, which defaults to an empty list.
The service requires `gxexec` for process group cleanup. Set `ExecConfig.helper`
to its deployed path when the tool lives outside the Gerbil bin directory.

`executions` lists execution status records. Use `execution(id)` to obtain a
fresh grant. An execution supports status, wait, signal, stop, attach and detach.
Closing the stdin writer delivers pipe EOF. Terminal attachments support resize
and deliver combined output on stdout. Explicit detach preserves the process.
Closing an attachment or losing its transport applies `on-disconnect`, which
defaults to `stop`. Select `detach` to keep running. Server shutdown also stops
detached executions.

The default replay history is 64 KiB independently for stdout and stderr. An
attachment with no resume position starts at the oldest retained byte.
`ExecutionIO.start()` reports the starting offsets. Add the bytes consumed on
each stream and supply that `ExecutionPosition` to resume. An expired position
fails the attach. Each Exec instance retains up to `capacity` jobs (default 32)
and evicts a finished, unattached job when a new execution needs its slot. Grants last one
hour by default. Later sections describe the additional planned launch modes.

Exec owns executions outside the Server process, their input/output streams, exit
observation, termination, and cleanup. Application services can request executions
through it. The [shell client](../../client/shell.md) also uses Exec. The native execution ID is
the registered owner actor's name and stays stable across IO attachments.

## Running a Podman container

On Linux, set `ExecConfig.podman` to the absolute path of the local Podman
executable. Exec checks the engine during service initialization.
`Exec.status().podman` reports whether the backend is enabled. Load an image
into the Server user's Podman store (for example with `podman load -i image.tar`).

```scheme
(def job
  (exec.execute
   (ExecParams program: (ExecContainer image: "localhost/site:release" entrypoint: "/bin/sh")
               arguments: ["-c" "echo ready; exec ./serve"])))
```

Omit `entrypoint:` to use the image entry point. Arguments retain their original
boundaries. Exec resolves a local image to its ID and creates the container with
`--pull=never`. For an explicit pull, set the Server's `ExecConfig.registry`
to a registry host (optionally including a port and repository prefix) and
request e.g. `(ExecContainer image: "site:release" pull: #t)`. Each such launch
pulls the named image before resolving its ID.

Pipe IO, PTY resize, detach/reattach, replay and replica supervision use the
ordinary Execution API. A one-off container uses the image working directory
unless `directory:` selects a path inside the container. Replica groups bind their
configured private and shared host directories at `/execution/private` and
`/execution/shared` and, when present, their application config read-only at
`/execution/config`. Explicit environment entries override the replica defaults.
Treat group mount configuration as administrative access to the selected host paths.
Provision directory and file permissions for the user selected by the image.
With rootless Podman, a non-root container user can map to a subordinate host UID.

`ExecutionInfo.container-id` is the full engine ID. Its `pid` identifies the
local attach client. Signals target the container's main process by ID.
`wait` reports the engine exit code after removal. On stop or Server death,
the independent monitor stops the container using the configured grace period
(rounded up to whole seconds), removes it and its anonymous volumes, and checks
that the ID is absent. See the [Podman backend](exec/podman.md).

### Publishing container ports

`ExecContainer.ports` accepts the same list in a one-off execution and in a
provisioned replica group. Each `ExecPort` requires a container port (1–65535).
The protocol defaults to TCP and the host binding defaults to
`(InetAddress localhost4 0)`. Port zero asks Podman to allocate an available port.

```scheme
(ExecContainer image: "localhost/site:release"
  ports: [(ExecPort container-port: 8080)
          (ExecPort container-port: 5353 protocol: 'udp
                    bind: (InetAddress localhost4 1053))])
```

`bind:` takes an `InetAddress` with the host IPv4 or IPv6 address and port. The application in the
container must listen on an interface reachable through the mapping.
`ExecutionInfo.ports` reports each resolved host endpoint in `ExecPort.bind`.
The same information is available from the execution list and from
each member in group status. Replicas can share a container port and receive
distinct host ports. A replacement execution resolves its own mappings. An
exited execution retains its snapshot for as long as Exec retains its status.

`ExecPort.announce` holds the endpoints clients can dial. Set it per mapping
when the external address or port differs from the host binding, for example
`(ExecPort container-port: 8080 bind: (InetAddress inaddr-any4 0)
announce: [(DNSAddress "web.example" 443)])`. An explicit nonzero port is
preserved. Port zero in an announcement uses the host port assigned by Podman.
An explicit empty list disables announcement for that mapping.

DNS and IP announcements can carry a routing scope. For example,
`scope:vyzo.internal!dns:web:0` becomes `scope:vyzo.internal!dns:web:41793`
when Podman assigns host port 41793. The same endpoint can appear under
several scopes. Execution inspection returns each of those routes.

By default, a loopback binding announces itself. If the Server advertises
that exact loopback IP under one or more scopes, the mapping inherits those
scopes. Other bindings inherit DNS names and concrete IP addresses from the
running Server's `announce()` configuration, using the mapped host port in
place of the Server's port. The announced IP can be IPv4 or IPv6 regardless
of the bind address. Exec omits wildcard addresses from the resolved list.
If there are no applicable addresses, a concrete binding announces itself
and a wildcard binding reports an empty list. The resolved list accompanies
`bind` in execution and replica status.

Sibling containers may have a different route to the published host port.
With rootless Podman's pasta network, a sibling can use
`host.containers.internal` when the external host address is unreachable from
its network namespace. An administrator can advertise
`scope:podman.oak.internal!dns:host.containers.internal:0` alongside the
external address and configure siblings to prefer `podman.oak.internal`.

## Running a pool

A native group reserves one execution slot per replica and starts each process
before returning its group handle. Here the web server configures its listening
socket for `SO_REUSEPORT` and gets its site directory from the environment.

```scheme
(using (pool (exec.execute-group
              (ExecutionSpec name: "web" replicas: 2 restart: 'permanent shared: "share"
                             params: (ExecParams program: "/opt/bin/web-server")))
             : ExecutionGroup)
  (pool.status))
```

The slot indices are zero-based and stable across restarts. Fetch the current
execution with `pool.execution(index)`. After a worker exits, its replacement
has a fresh execution ID and grant. Shell attachments and resume positions
belong to one incarnation. The previous owner's cleanup completes before the
next process starts in that slot.

## Launch forms and backends

| Launch form | Native process, across supported platforms | Podman, on Linux |
| --- | --- | --- |
| Executable | Executable and argument vector | Executable in the configured image |
| Gerbil module | Fresh Gerbil subprocess with module, entry point and arguments | Module runner in the configured image |
| Managed subserver module | Separate Server with its own configuration, identity and readiness | Managed Server composed with container isolation |
| Image entry point | Not applicable | Configured image entry point and arguments |

Use two backend implementations: native process and Podman. Native module launches
translate to an invocation of a module runner; binary launches execute the specified
program. Container launches use the selected image/runtime configuration.
Managed-subserver launch composes with Podman isolation: a Gerbil subserver can run
in a managed container while retaining the same configuration, identity, readiness
and supervision semantics. Keep payload kind and isolation independent. A module
request never evaluates the module in the Server process. Preserve argument vectors
instead of constructing shell command strings.

Module execution uses the runner at `~~bin/gxrun`. Upload the module once through the Server's
FS service, then use the returned descriptor as the program in an execution or
supervised group. For example, given FS and Exec clients for the same Server,

```scheme
(import :std/ensemble/client/modules :std/ensemble/svc/sys/exec)

(def release (upload-exec-module! fs ':site/web 'serve))
(exec.execute-group
 (ExecutionSpec name: "web" restart: 'permanent replicas: 2
   params: (ExecParams program: release arguments: ["--port" "8080"])))
```

Each replica gets its own `GERBIL_PATH` at `exec/web/replicas/<index>/.gerbil`,
including replicas configured with a shared working directory. A one-off
execution keeps its Gerbil path under its job directory. All replicas use the
same uploaded library on `GERBIL_LOADPATH`. A replacement opens that release
again. To launch it after a Server restart, save the group in
`ExecConfig.executions` and keep its release directory under `share/`.
See [module uploads](../../client/modules.md) and the
[Bach runner](../../../../../doc/reference/dev/bach.md#gxrun-and-gerbil-run).

Native execution is portable across Gerbil's supported platforms. On Linux,
running under a cgroup is an explicit optional execution setting, not a prerequisite
for Exec and not a third payload kind. Podman is a separate Linux backend. The
public launch model includes every form above from the outset, even when backends
are implemented in successive increments.

## Follow-up after this PR: relayed connections between Ensemble Hosts

Any authorized Host can register as a relay destination. The relay identifies
its registration by DID and lease on an authenticated connection. The parent
and child below are one deployment of the general protocol. Independent peers
use the same registration and delivery operations without an Exec owner.

Explore AutoNAT-style dial-back probes to measure whether a peer can receive
a direct connection at an announced endpoint. Record observations by endpoint
and network vantage point with an expiry. A CIDR classification or a successful
probe from one network cannot establish reachability from every other network.

Explore coordinated hole punching between consenting peers using the relay
connection to exchange scoped candidate endpoints and coordinate direct dialing.
An open question is how peers in different administrative scope roots select
candidates for a direct connection.
Authenticate the resulting direct connection against the expected peer DID.
Keep the relay usable if the direct attempt fails, and respect a caller's
relay-only policy. Test two independent peers behind NAT as well as a managed
child, including successful direct upgrade and fallback after a failed attempt.

A managed subserver could run with a private connection to its supervising
Server and accept Ensemble connections through that Server. For example, a
console already connected to the parent could reach a child with no public
listener. The proposal is one relay hop, with one full-duplex stream on each
outer connection for the lifetime of one virtual connection:

```text
console Host  ===== stream =====  parent Host  ===== stream =====  child Host
              <-------- one authenticated console ↔ child Connection -------->
```

**Ownership and discovery.** Exec knows the child DID and the current execution
incarnation. When a child registers over its authenticated parent connection,
the parent checks both against the expected launch before publishing a route.
The relay service owns the registration and the streams. The actor supervisor
continues to own process lifecycle. A resolver route identifies the destination
DID and the parent DID through which to reach it. For a first version, the
parent itself must be directly reachable. Selecting relay-only communication
must also constrain connection reuse and recovery, since Network normally
shares a live connection by peer DID.

**Opening a connection.** A proposed versioned protocol is
`/ensemble/relay/v0`. It needs two setup operations, one for requesting a route
and one for delivering an incoming connection:

1. The initiator opens a relay stream to the parent and sends a bounded
   `Connect(destination-DID)` request. The parent obtains the caller DID
   from the authenticated outer connection and checks permission for that
   destination. Possession of a route supplies addressing information only.
2. The parent reserves capacity and opens a fresh delivery stream on the
   destination's existing connection. It sends `Incoming(initiator-DID)`.
   The destination verifies the delivering parent and its admission policy,
   then sends `Ready` or a refusal. A child can initiate the same exchange in
   the other direction for a peer the parent is configured to serve.
3. The parent returns `Ready` to the initiator only after the destination
   accepts. A refusal, expired grant, lost registration, or setup timeout closes
   both provisional streams and releases the reservation. After `Ready`, both
   streams carry raw bytes. The parent copies in both directions with bounded
   buffers and stream backpressure.
4. The initiator and destination run end-to-end mutual TLS over those bytes,
   verify the peer DIDs from their certificate keys, and run the Ensemble
   connection handshake with their own `/network/connect/v0` authority.
   Only then do they publish the virtual Connection. Its normal multiplexing
   carries actor traffic and application streams, with their existing checks.
   The parent sees routing metadata and encrypted bytes. The DID carried in
   `Incoming` is an expected identity to verify during the handshake.

**Closure and restart.** EOF in one direction drains and closes the opposite
Writer, allowing a final reply in the reverse direction. Reset, outer connection
loss, lease expiry, or child removal aborts affected virtual connections and
wakes both copy workers. Unrelated streams on a healthy outer connection stay
usable. Cleanup is scoped to the registered incarnation, so a late disconnect
from an old child cannot remove its replacement's route. Reconnection opens
fresh streams and repeats endpoint authentication.

**Implementation boundary.** The current handshake consumes a `StreamSocket`.
The follow-up needs a Network transport adapter for TLS over a Stream's Reader
and Writer, a relay route representation for the resolver, and limits on pending
opens and active circuits per peer and child. Keep the existing connection
election, endpoint authorization, flow control, and actor envelope validation.
Acceptance tests should cover a child with no public listener, both initiation
directions, a wrong child DID, a denied destination, half-close with a final
reply, and child replacement while an unrelated circuit remains active.
See the [Network handshake](../../network/handshake.md) and
[stream close semantics](../../network/stream.md).

## Optional support and image policy

A Server may itself be a naked standalone binary with no full Gerbil installation.
Gerbil module launches, managed subservers and their Podman composition are optional
server capabilities. Advertise configured/available launch modes and reject
unsupported requests explicitly; never silently fall back to another mode or assume
a Gerbil executable/module runner exists. Podman likewise requires its configured
backend to be available.

Installing Exec for native binary execution must not require enabling module or
subserver launches. A standalone Server enables only the launch modes supported
by its deployment; container composition is optional as well. Building the Alpine
image does not make that image or a container runtime a Server dependency.

Containers use explicitly uploaded local images by default. Do not pull implicitly.
Pulling is an explicit option and uses a configurable registry. Validate/resolve the
selected executable or image before stopping an existing execution for replacement.

After a local Gerbil build, `make alpine-image` builds the matching Alpine
image with the musl toolchain and development dependencies. It doubles as a
sidecar for building static project binaries and a base for module execution
and managed subservers. See the [image build guide](../../../../../doc/guide/docker.md#alpine-build-image-from-a-local-checkout).

## Provisioning native executions at startup

Write the startup profile to the Exec service configuration in a provisioned
Server home. Each group can also have an application configuration and assets.
For example, a Server can start a cache and two web workers with this profile:

```scheme
(import :std/ensemble/server/util :std/ensemble/svc/sys/exec)

(write-execution-config! "site/web" '(port: 8080) home)
(write-service-config! actor:/sys/exec
  (ExecConfig capacity: 3
    executions:
    [(ExecutionSpec name: "site/web" replicas: 2 restart: 'permanent
       dependencies: ["cache"] shared: "share"
       params: (ExecParams program: "/opt/bin/web-server"))
     (ExecutionSpec name: "cache" restart: 'permanent
       params: (ExecParams program: "/opt/bin/cache"))])
  home)
```

Register `(cons actor:/sys/exec new-exec-params)` in the Server's system
services. The example starts `cache` before `site/web`. Both web workers receive
the absolute path to `exec/site/web/config` in `GERBIL_EXEC_CONFIG`; the
application chooses how to read it. Package supporting files beside that file.
Set `replicas: 'cpus` to use the target runtime's CPU count. The sum of the
resolved replica counts must fit `ExecConfig.capacity`.

Exec checks names, dependency references, cycles and capacity before launching.
It posts readiness after all native programs have reached exec. An application
that needs a listening socket or a completed warm-up must signal that separately.
On startup failure, Exec removes groups in reverse startup order and the Server
receives the failure. A subsequent Server open reads the profile again. Runtime
group operations update the current Exec instance; use `write-service-config!`
to change what the next Server open will start.

## Process counts and supervision

Exec must run multiple instances of an execution specification. The concrete use
case is one web-server process per CPU, with each process binding the same endpoint
using SO_REUSEPORT. The application configures its listener; Exec launches and
supervises the workers. This does not depend on SMP inside any worker or on Linux
cgroup support. It applies to executable and Gerbil-module launches, with the same
grouping model available for managed subservers and Podman executions.

The startup execution profile belongs in `ExecConfig`, persisted as the normal
service configuration at `svc/sys/exec/v0/config` in the Server home. Provisioning
that configuration must suffice to bring up a Server and its supervised executions.
The `executions` list contains named `ExecutionSpec` records. The broader design includes:

- launch parameters, including payload/backend, IO/disconnect options, and private/shared directories;
- process count (default one), with a server-side CPU-count option for worker pools;
- restart policy, using the existing `temporary`, `transient`, `permanent` choices;
- dependencies and startup/shutdown deadlines;
- the group's existing `SupervisorConfig`, including restart intensity/window.

These are ordinary readable configuration objects with `defobject-untaint`, not
persisted procedures or ActorParams run closures. Runtime construction translates
them into existing ActorParams/SupervisorParams. The configured list is the startup
profile; programmatic launches use the same admission and supervision path.

Each member has a stable slot within its logical group and a distinct execution
incarnation, status and IO attachment. A worker failure can restart that worker
without stopping independent healthy workers. Explicit dependencies still use the
Supervisor's existing stop/restart ordering. A logical execution group is distinct
from both a POSIX process group and a Linux cgroup. Directory configuration supports
private per-member storage, shared group storage, or both. Working-directory
selection is explicit; managed subservers must not concurrently reuse one identity
or Server home, even when they share application content.

Reuse the Supervisor's restart policy and budget rather than adding a process
restart loop to Exec. Proposed exit mapping: successful process exit completes the
owning actor normally; nonzero exit, unexpected signal termination or backend
failure reports actor failure. `temporary` never automatically restarts, `transient`
restarts on failure, and `permanent` maintains long-running workers after any exit.
One-shot commands and shells should default to `temporary`; the web-worker example
uses `permanent`. A new incarnation starts only after old-process/descendant cleanup
and worker joins finish. Exhausted recovery must be visible in group/member status;
the desired count must not be reported as the live count.

Exec initializes its configured groups in dependency order before reporting ready.
All required members must reach their declared startup condition; successful exec
and application/subserver readiness are distinct observations. Failed startup rolls
back launched members and fails service readiness, so application services cannot
start against a partially initialized execution profile.

Server shutdown stops **all** executions: configured groups, dynamic launches and
detached sessions. It first closes admission and disables recovery, then stops
members in dependency order, waits for exit and joins their IO workers before
releasing resources. Shutdown, an explicit stop, or cancellation during startup
must never create a replacement, even under `permanent` policy. Executions cannot
outlive the owning Server instance. A new Server reads ExecConfig and creates new
execution scopes; it does not adopt old processes.

## Agreed: packaged execution configuration (2026-11-17)

Executions also need their own application configuration and supporting files,
separate from the Exec service's launch and supervision configuration. The complete
Server home must be provisionable and transferable as one package.

The layout uses `exec/<execution-name>/` under the Server home, with slash-separated
names expanded into directories, as for services. `config` contains the application's
readable configuration object; other files may contain native application configs,
assets, or data. ExecConfig retains the ExecutionSpec and references this directory;
there is no second copy of launch/supervision settings in the application config.
Stored paths remain relative and are resolved against the Server home when used.

The [Server configuration utilities](../../server/config.md#execution-directory)
provide paths and atomic format-object reads and writes. The optional base
defaults to `current-server-directory`. Application files in other formats
remain ordinary files.

Directory configuration must support three arrangements:

- private only: each replica has its own directory;
- shared only: all replicas use a common directory, such as a web site's content;
- both: replicas share content/configuration while keeping separate local state.

Proposed packaged layout: `exec/<name>/share/` for shared content and
`exec/<name>/replicas/<slot>/` for private directories. A configured shared path can
also reference an existing Server directory, including the FS service's share.
Paths remain configurable; these are defaults, not mandatory locations.

A process has one working directory, selected independently from which directories
are available. With both enabled, default to its private directory and pass the
shared path through configured arguments/environment; selecting the shared directory
as cwd must also be supported. Shared-only mode defaults to the shared directory.
Keep private-only as the default when no directory options are supplied. Resolve
paths for each replica before launch so both locations can be supplied explicitly.
Podman launches need corresponding container paths/mounts for the selected directories.

Restarting or stopping one replica must not remove shared content used by the other
replicas. Directory sharing does not permit managed subservers to share an identity
or Server home. Dynamic launches without a semantic name use private service-owned
storage by default, with the same explicit sharing options.

## Common operations and terminal modes

Provide execution listing/status, IO attachment, signal delivery, and restart or
replacement. Use stable execution handles for control; PIDs are inspection data.
Programs accept an executable and argument vector, explicit working directory and
environment, and redirected IO. Support interactive stdin and a terminal mode with
PTY allocation and resize. Terminal sequences must survive the byte streams intact;
the shell client owns local terminal modes and window-change forwarding.

Exec's deliverable includes its programmatic client facade and the reusable
[Client shell frontend](../../client/design-notes.md#shell-client), exposed by
gxensemble. The concrete acceptance case is executing Bash on a remote Server
in a terminal, using gxensemble in place of SSH. It must negotiate terminal type
and initial size, support resize, provide a controlling PTY and job control,
preserve terminal bytes, return the process exit status, and restore the client's
terminal on every exit path. Keep terminal keystrokes on the PTY byte stream;
the explicit signal operation remains available for process control.

`restart` reuses the saved launch configuration. Replacement can select a new
executable, Gerbil installation/module or container image as appropriate. Preserve
configured persistent data and mounts. Where supervised dependents must restart,
stop them before the dependency and restore them after replacement readiness.

## Agreed: disconnect policy and reattachment (2026-11-17)

Disconnect behavior is an option, and retained executions must support authorized
reattachment. This is part of the initial native/terminal increment. A retained
execution still belongs to the current Server instance: detach does not exempt it
from Server shutdown or crash cleanup.

Normal stdin EOF, loss of the IO attachment, explicit detach, and explicit stop
are distinct operations. In particular, closing stdin lets a program finish while
the client continues reading stdout/stderr. An explicit detach preserves the
execution; stop terminates it. Reattachment must not launch another process.

## Proposed common API

Native execution groups and group restart are implemented. Individual execution
replacement and the additional backends described below are planned.

| Interface | Operations |
| --- | --- |
| `Exec` | `status()`, `execute(params)`, `execute-group(spec)`, `groups()`, `group(name)`, `executions()`, `execution(id)` |
| `ExecutionGroup` | `status()`, `members()`, `execution(index)`, `stop()`, `restart()`, `remove()` |
| `Execution` | `status()`, `wait(timeout:)`, `signal(signo, group:)`, `stop()`, `restart(params)`, `attach(resume:)`, `detach()` |
| `ExecutionIO` | `stdin()`, `stdout()`, `stderr()`, `resize(rows, columns)`, inherited `close()` |

`Exec.execute` returns an `Execution` client facade. The wire handoff uses a named
ticket carrying the owner peer and a scoped grant, following REPL/session and
Logger cursor conventions. `execution(id)` recovers access through an authorized
service request; knowing an ID is not authority to attach. Each execution has one
owner actor; control operations remain responsive while another worker observes
process exit or copies IO. Generic service and execution status use `!Status` and
`@status` on the actor control protocol.

`execute-group` accepts the same named specification used in ExecConfig and returns
an `ExecutionGroup`. The single-execution `execute` remains a convenience with an
`Execution` result. Group status includes desired/live counts and member status;
group controls cover all members, while an individual member remains inspectable,
signalable and attachable through its Execution facade. Group names and restart
budgets remain scoped to the owning Exec instance.

The launch description separates executable/module/subserver payload settings
from native/Podman backend settings. Podman also permits the configured image's
default entry point. Common `ExecParams` supplies environment, working directory,
pipe/terminal mode, terminal settings, and `on-disconnect` (`stop` or `detach`,
proposed default `stop`). Native module/subserver launch selects a configured
Gerbil runner; Podman launch supplies image/runtime settings and can carry the
same module/subserver payload. Linux cgroup settings are optional and separate.
Unsupported requested modes/options are rejected explicitly.

Absent directory configuration selects a private member directory beneath its named
execution home, or under the Exec service for unnamed dynamic launches. Explicit
configuration supports shared-only or combined private/shared directories and cwd
selection as described above.
Default environment comes from explicit service configuration.
Inspectable `ExecutionInfo` and `ExecutionExit` records
expose identity, lifecycle, PID, timestamps and exit reason, without exposing
environment values or credentials. Exit code and termination signal remain distinct.

Only one IO attachment is active at a time in the first implementation. A second
attach reports busy; explicit detach allows the next client to attach. Pipes expose
separate stdout/stderr; a terminal has their normal merged PTY output. The shell
client forwards raw terminal bytes and resize events and restores its own terminal
when the attachment closes.

Proposed disconnected-output policy: keep draining into a configurable bounded
replay buffer, dropping oldest bytes when full. Named resume-position records let
clients detect a gap when their requested position has expired. This bounds memory
and avoids blocking a detached process on an unread pipe. It does not imply a
terminal-screen emulator or durable output across Server restart. Completed
execution metadata/output also need explicit retention limits.

Restart first finishes old-process/descendant cleanup, then launches the saved or
replacement settings. Incarnations have separate grants and IO positions; an old
attachment or signal request must not affect the replacement. Restarting the Exec
service itself uses the existing Server/Supervisor lifecycle and discards its old
execution scope.

## Platform support and optional cgroups

The native backend must work without Linux-specific facilities. Optional cgroup
execution is available on Linux when configured and supported; requesting it on
an unsupported platform fails explicitly. Podman execution is also Linux-specific.
Gerbil module subprocesses and managed subservers are independent launch forms,
not features contingent on cgroup availability.

The administrator sets `ExecConfig.cgroup-root` to a writable, delegated
cgroup v2 directory. A client requests this scope with `ExecParams.cgroup`.
For example, with an open `Exec` client, this starts four supervised workers:

```scheme
(exec.execute-group
 (ExecutionSpec name: "web" replicas: 4 restart: 'permanent
                params: (ExecParams program: "/opt/bin/web-server" cgroup: #t)))
```

Each worker gets its own cgroup, and its helpers inherit membership even if
they start a new session. When one worker exits, its monitor kills the remaining
members of that leaf. A successful `Execution.wait()` means the monitor has
reaped the leader and removed the empty leaf. The supervisor can then replace
that worker in a fresh leaf while the other three continue serving.

An explicit stop or Server death starts graceful shutdown. Detaching a client
leaves the Server's owner pipe open, so the job can continue and accept a later
attachment. `ExecutionInfo.scope` reports `contained` for cgroup execution
and `group` for the default POSIX process group. The cgroup option controls
process lifetime. CPU, memory and PID limits follow the delegated hierarchy.
See [native process ownership](../../../os/process.md#shutdown-and-exit-observation)
and the [kernel cgroup v2 interfaces](https://docs.kernel.org/admin-guide/cgroup-v2.html#core-interface-files).

All new native process, namespace/cgroup, or PTY operations belong in reusable
`:std/os` modules. The service contains no FFI. Reuse Gambit's process/PTY support
where it meets the ownership and separate-stream requirements. Its SIGCHLD handler
reaps children globally, so a separate waitpid-based owner cannot be added without
accounting for that existing reaper.

## Agreed cleanup contract (2026-11-17)

The public operations are `Exec.execute` and `Exec.execute-group`. Cleanup needs an
explicit scope: ordinary portable execution cannot promise the earlier unconditional
termination of every descendant after Server death. The contract below supersedes
that earlier unconditional promise for ordinary native execution.

- `group`: portable native execution owns a process group. Stop sends TERM, allows
  the configured grace period, then sends KILL to the owned group as needed. PTY
  cleanup also handles terminal hangup. This does not contain descendants that
  change groups or sessions, including shell job-control groups; terminal hangup
  is not proof that all jobs terminated.
- `contained`: requires a supported backend that owns the full execution scope.
  Linux cgroup mode uses one subtree per replica; Podman uses an owned container
  with its own PID namespace and no independent runtime restart policy. Unsupported
  containment requests fail before execution; never fall back to group cleanup.

Default: `group` for ordinary native execution, with `contained` required
when descendants must not survive. Expose the actual scope in status. This is a
lifetime contract, not a claim of security isolation for same-privilege native code.
The payload must not be allowed to migrate outside its configured containment.

Exec can check for `gxexec` when selecting its launch policy. Request it for
managed process groups that need cleanup on leader exit or Server death.
An explicit request fails if the tool is missing. Exec may choose direct
launch for an ordinary child whose lifetime it can manage while running.
Such a child may survive a Server crash. Explicit `contained` requests still
require their configured backend. See [native process ownership](../../../os/process.md#ownership-and-native-boundary).

Monitored crash cleanup uses an independent native lifetime monitor. Start it with
`posix_spawn`, as a fresh single-threaded native executable; never fork a long-running
helper from the Scheme runtime, which may have multiple OS threads under SMP. Only
the fresh helper forks/reaps the payload. Arm it before releasing
any payload, give it only the owned process group/cgroup/container identity, and
keep it outside the scope it kills. An owner-only channel closes on Server death;
its owner endpoint must not be inherited by payloads or helpers. IO detach does not
close that channel. The monitor applies the same scope-specific stop policy when
ownership is lost; it never restarts executions. Keep native support under std/os.

For Podman, register the created container ID
with the monitor before starting it, stop/kill the container by that ID, and verify
termination. Killing the podman CLI is not container cleanup. Privileged/host-PID
options that defeat the containment contract cannot be accepted in contained mode.

For every scope, disable admission/recovery before shutdown, retain ownership until
cleanup is observed, and report cleanup failure without starting a replacement.
Private/shared application directories are preserved. Tests must distinguish
ordinary group members from descendants that escape that group, exercise terminal
jobs, kill the Server during startup and execution, and verify contained cleanup
before restart. A successful signal call or IO EOF alone is not termination evidence.

## Actor and resource ownership

```text
exec controller
  supervised execution group: web
    execution owner: member 0
      input/output workers
      exit observation
    execution owner: member 1
      input/output workers
      exit observation
  supervised execution group: shell
    execution owner: member 0
      input/output workers
      exit observation
```

For native execution, one `Process` represents one attempt to run one replica.
The execution owner retains that handle across client detach, observes exit and
joins its IO workers before releasing resources. The controller admits launches
and retains status. The existing Supervisor applies the replica's recovery policy.
For example, restarting a web worker in slot three creates a fresh `Process`
for that slot. The native monitor needs only the current attempt's OS resources.
See the [Process ownership and launch design](../../../os/process.md#ownership-and-native-boundary).

Reuse Gambit's process APIs and existing std/misc/process support where appropriate.
The latter is synchronous; it is not a replacement for a long-lived execution owner.
Use an internal backend interface for native/Podman specialization, not procedure
slots in a record. Backend-specific launch options remain explicit.

Each launch has an explicit directory and environment; the default directory is
owned by the requesting service or execution. Do not inherit an accidental Server
startup directory. Terminating one execution must not stop unrelated jobs.

## Readiness, exit, and lifetime

Exec service readiness means configured backends are usable and the configured
startup execution profile has reached readiness. Launch completion,
readiness of a launched child Server, and observed process/container exit are
separate events. Loss of a Host connection is not evidence of process exit.

On shutdown, stop admission, request graceful termination, escalate according to
the configured deadline, observe exit, and release resources. Each execution belongs
to the current Server instance; restarting that Server does not adopt old executions.

For monitored executions, the independent monitor reacts to parent death within the selected cleanup scope.
Only contained mode promises recursive ownership; group mode does not contain shell
job-control groups or descendants that create other groups/sessions. Native process
separation is not container isolation; a requested Podman launch must not silently
fall back to native execution.

## First verification cases

Provision ExecConfig, start a Server, and verify the configured names, process
counts, dependency ordering and supervision policies. Run multiple web workers
with SO_REUSEPORT and confirm they can share the listener. Kill one worker and
verify replacement without restarting independent workers. Exercise normal exit,
failure and budget exhaustion under each restart policy. Fail a member during
startup and verify rollback. Shut down with running, restarting, starting and
detached members; verify that every execution stops and no recovery starts again.
Repeat startup from the same configuration and verify fresh execution scopes.

For module and binary subprocesses: successful result, nonzero exit, launch failure,
streaming input/output, cancellation, stop during launch, and concurrent executions.
Repeat applicable cases for Podman, including unavailable backend and failed image
startup. Exercise nested children and abrupt parent death; contained mode must
leave no running descendant, while group-mode tests must distinguish owned group
members from escaped descendants. Verify executing an untrusted or crashing module cannot
be mistaken for an in-process Loader/REPL operation.

Exercise the gxensemble shell path with Bash: line editing, Ctrl-C, Ctrl-Z,
foreground/background jobs, a full-screen terminal program, window resizing,
normal exit and connection loss. Verify local terminal restoration and the
configured disconnect policy, explicit detach and authorized reattachment. Check
replay after disconnect, bounded-buffer overflow, rejection of a second active
attachment, stdin EOF without termination, and stale requests after restart.

Exercise ordinary native execution on supported platforms without cgroups, and
add Linux-specific cases for optional cgroups and Podman. Verify that selecting
an unavailable platform option fails without silently changing execution mode.
The native service and client use the reusable process and PTY interfaces under
std/os. Subsequent increments cover module/subserver runners and Podman.

## Reference

### Supervised native groups

`Exec.execute-group(spec)` returns an `ExecutionGroup`. `Exec.group(name)`
looks up a configured group, and `Exec.groups()` returns status snapshots.
All group operations use the Exec service protocol. Looking up a slot issues
the same DID-bound control grant as looking up an individual execution.

- `ExecutionSpec` takes a slash-separated group name with DNS-style components,
  native `ExecParams`, a positive replica count (default 1) or `'cpus`, and a
  Supervisor restart policy (default `temporary`).
  A `transient` worker restarts after a signal or nonzero exit. A `permanent`
  worker also restarts after a successful exit. Intentional execution stop and
  the stop-on-disconnect policy suppress replacement. The optional `supervisor`
  configuration controls the group's restart budget. `dependencies` names
  groups already configured on this Exec service for dynamic calls. A startup
  profile can list its groups in any dependency order.
- Each group's home is `exec/<name>/` in the Server home. By default each slot
  runs in `replicas/<index>/`. Use `shared: "share"` to create shared storage,
  and `private: #f` for shared-only workers. The process receives
  `GERBIL_EXEC_PRIVATE` and `GERBIL_EXEC_SHARED` for the directories enabled.
  An explicit `ExecParams.directory` selects the working directory, relative to
  the group home or absolute. Directory contents survive restart and removal.
- `status()` reports the group name, supervisor state, desired and running
  counts, and members in slot order. The group's supervisor stays available
  when a member exhausts its restart budget. Inspect the running count and
  member states to see which processes are serving. `members()` returns those records.
  Each gives its index, state, restart count, latest execution info when
  available, and the supervisor's failure diagnostic.
- `stop()` stops the group and its dependents. `restart()` restores them in
  dependency order. Stopped groups retain their capacity reservations.
  `remove()` releases a group's name and slots once its configured dependents
  have been removed. Handles issued before removal expire even if another
  group later takes the same name. Server shutdown releases all groups.

### Actor and protocol names

`actor:/sys/exec` and `proto:/sys/exec` both name `/sys/exec/v0`. Each execution
has its own registered actor and granted interaction protocol.

### Service configuration

`(new-exec-params [config] directory: directory)` returns supervised actor
parameters. The directory defaults to the configured Exec service directory.
`ExecConfig` accepts `capacity`, `replay-size` in bytes per output, `grant-ttl` in
seconds, `environment` as a list of `NAME=VALUE` strings, `helper`, `grace`
and an optional `cgroup-root` (default false). `executions` defaults to an empty
list. Older configurations without that field start with an empty profile.
The default grace period between TERM and KILL is five seconds.
Exec resolves `~~bin/gxrun` when launching a managed module. It supplies
defaults for the worker's `GERBIL_PATH` and the release's `GERBIL_LOADPATH`.

### Service client

`(new-exec-client peer host: host timeout: seconds)` returns an `Exec`. It
defaults to the current Host and the actor reply timeout. Call `execute(params)`
to launch, `executions()` to list status records, `execution(id)` to obtain a
fresh authorized handle, and `status()` for the running and retained counts.
After a launch timeout, use the inventory to check the outcome before retrying.

Both `execute(params)` and `execution(id)` return an `Execution` handle carrying
a control grant for that execution, issued to the requesting Host's DID. Any
Host authorized to call `execution(id)` can obtain its own grant for a retained
job, including one launched by another Host. The ID identifies the job. Lookup
authority lets the caller inspect, wait for, signal, stop, or attach to it.

### Launch parameters

`ExecParams.program` accepts an executable path or an `ExecModule`. The
descriptor contains the release directory name in the Server share, the
canonical module name, the resolved entry symbol as a string, the Gerbil version
and the native target system. Exec checks the target architecture before
starting the process. The runner requires an exact Gerbil version match by
default. An expert can opt out for a single execution or a supervised group
with `(ExecParams program: release allow-version-mismatch: #t)`. The recorded
release version stays intact, and the runner checks the architecture on every
launch. As with native executables, a
successful launch means the child was spawned. An initialization failure is
visible in its stderr and exit status.

Optional fields are `arguments`,
`environment`, `directory`, `terminal`, `term`, `rows`, `columns`, `on-disconnect`
and `cgroup` (default false).
Exec uses the request environment when supplied, otherwise the service environment.
Explicit entries, including empty values, take precedence over all launch defaults.
Those defaults include the replica paths, module paths, and `TERM` for a PTY with a supplied `term`.
The default uses pipes. Terminal mode starts with 24 rows and 80 columns.

### Process control and status

`Execution.status()` returns `ExecutionInfo` with the ID, PID, program, timestamps,
terminal and attachment flags, cleanup scope (`group` or `contained`), and exit
result when available. `wait(timeout: seconds)`
returns an `ExecutionExit` with an exit code or termination signal. Timing out
leaves the process running. The grant expiration bounds waits without a timeout.
`signal(number, group: boolean)` targets the managed group by default.
`stop()` requests termination. Use `wait` to observe completion.
`ExecStatus.running` counts live jobs and `retained` counts finished jobs.

### IO attachment

`Execution.attach(resume: position)` uses the handle's control grant and issues
a separate IO grant to the attaching Host's DID for fresh one-shot stream
handlers. While an attachment is active, a second attach fails.
`Execution.detach()` releases the streams and leaves the job running. The same
handle can reattach until its control grant expires. Another authorized Host
can look up the job and attach with its own handle.

`ExecutionIO` exposes a stdin Writer, stdout Reader and optional stderr Reader.
`start()` returns the absolute `ExecutionPosition` of those Readers. A slow reader
that falls behind retained history loses its stream. `resize(rows, columns)`
updates a live PTY and succeeds during replay of a finished terminal execution.
`ExecutionIO.close()` releases the attachment under the configured
disconnect policy.

### Native managed subservers

Pass `(ExecSubserver name: "web.example")` as the program of an execution
or replica group. Exec starts the installed `gxrun` with the standard subserver
entry point. A named child creates a Server home and an independent identity
on its first launch. Later launches reuse both. The parent owns a random unlock
passphrase under the relative slot name in its encrypted keystore. Each child
incarnation receives the credential over a Unix socket inside a private
directory. The child inherits the parent's full effective root set and its
input anchors at each startup. Effective roots include local identities,
explicitly configured roots and roots inherited from an earlier parent.
Each nested subserver therefore receives its ancestors' roots.

For a standalone execution, the relative slot is `subservers/<name>`. A group
member uses `exec/<group>/replicas/<index>/subservers/<name>`. In either case
the home is the `server` directory in that slot. To use a provisioned home,
install it there, set its passphrase with `put-passphrase!` under the slot name
in the parent's keystore, and select `provisioned: #t`. That home supplies its
own identity, listeners and trust configuration. The immediate parent DID
is an additional implicit root for that incarnation, so the parent can
administer the provisioned child. Bootstrap leaves its persistent trust
database intact.

While the child is running, its parent accepts direct signed invocations from
the child addressed to the parent for `/network/connect/v0` and
`/ensemble/actor/v0`. These authorize the return side of the mutual handshake
and the actor stream carrying replies. Service messages still require their
own capabilities. Exec removes the transport permission when the process exits.

Generated homes listen on loopback TCP port zero by default. `listen:` selects
the bind IP. Supply reachable endpoints when binding a wildcard, for example
`announce: [(InetAddress localhost4 0) (DNSAddress "web.example" 443)
(ScopedAddress "vpn.internal" (DNSAddress "web" 0))]`. Native subservers fill
port zero from the bound listener and preserve explicit ports. The list overrides
the home's announcements for this launch. An explicit empty list suppresses
announcements. Older launch descriptors with a single IP still inherit the
listener port when the home has no configured announcements.
`ExecutionInfo.subserver` contains the name, DID and addresses after startup,
including the port assigned by the kernel. The private socket remains
available across process replacement so Exec can refresh the reported address.
The standard child runs Control, Logger, FS, Loader, Inspect, Resolver, Cap and
Exec. Its Exec can launch ordinary processes and further subservers.

On Linux, `cgroup: #t` creates a cgroup v2 scope for each child incarnation.
Its `runtime/` contains the subserver process. Its `executions/` is the root
passed to that child's Exec for contained jobs and nested subservers. On exit
the outer monitor kills its scope, waits for `populated 0` and removes empty
descendant directories before reporting completion. Sibling executions have
separate scopes.

### Podman-managed subservers

Pass an `ExecContainer` in the subserver's `container:` field. The image
must provide `gxrun` on its PATH and the managed subserver module. The
container's `entrypoint:` can give an alternate path to that runner.

```scheme
(ExecParams
 program: (ExecSubserver name: "web.example" port: 9443
            container: (ExecContainer image: "localhost/site/gerbil"
                         ports: [(ExecPort container-port: 9443
                                   bind: (InetAddress inaddr-any4 0)
                                   announce: [(ScopedAddress "vyzo.internal" (DNSAddress "web" 0))])])))
```

The child listens on `0.0.0.0` inside the container by default. `listen:`
selects the internal IP and `port:` selects the internal TCP port (default
8443). If no TCP mapping for that port is supplied, Exec publishes it on
an ephemeral host loopback port. The subserver's `announce:` supplies default
endpoints for its TCP listener mappings. A mapping's own `announce:` takes
precedence, including an explicit empty list. Here port zero uses the mapped
host port. Other published ports appear in `ExecutionInfo.ports`.
Only the listener mappings contribute to the child's announcements.

Exec mounts the named child slot read-write and the private bootstrap socket
directory read-only. The parent sends the unlock credential and resolved
announcements over that socket. The listener and announcements take effect
for this incarnation, including registry publication. The on-disk Server
configuration stays portable across host port changes. Both named and
provisioned homes support container execution. Readiness returns the child's
DID and its mapped addresses after the child has started its services.

# Standard service implementation drafts

These drafts describe service ownership, actor trees, dependencies, and verification
scenarios. Logger, FS, Loader, Resolver administration, Inspect, Cap, REPL and the
reusable upload/download protocol are implemented. Control provides process-request
admission and handoff to the [process runner](../../../../std/ensemble/server/runner.md), which performs
ordered cleanup and raw exec replacement. The
[Server runtime](../../../../std/ensemble/server.md) now owns configured service roots and supplies
start, stop, status, restart, and service-handle lookup. Exec launches native
programs and supervises named replica groups. Startup profiles and the optional
module, subserver and Podman backends remain planned.

## Module layout and inventory

Standard service modules live at `:std/ensemble/svc/{sys,app}/<service>`.

| Tree | Service module | Default service name | Responsibility |
| --- | --- | --- | --- |
| sys | `:std/ensemble/svc/sys/logger` | `/sys/logger/v0` | System logger integration, levels, log storage and retrieval |
| sys | `:std/ensemble/svc/sys/fs` | `/sys/fs/v0` | Files and upload/download sessions |
| sys | `:std/ensemble/svc/sys/loader` | `/sys/loader/v0` | Obtain, install and load modules |
| sys | `:std/ensemble/svc/sys/exec` | `/sys/exec/v0` | Programs, optional module/subserver launches, Podman and terminal operations |
| sys | `:std/ensemble/svc/sys/control` | `/sys/control/v0` | Request process shutdown/restart through the owning runner |
| sys | `:std/ensemble/svc/sys/repl` | `/sys/repl/v0` | Scheme evaluation sessions |
| sys | `:std/ensemble/svc/sys/inspect` | `/sys/inspect/v0` | Runtime inventory and status |
| sys | `:std/ensemble/svc/sys/cap` | `/sys/cap/v0` | Capability, trust and credential administration |
| sys | `:std/ensemble/svc/sys/resolver` | `/sys/resolver/v0` | Host resolver and static address administration |

Applications can configure their own modules from any package; they need not live
under `std`. `:std/ensemble/svc/app/<service>` is reserved for standard application
services as those are identified. See [application service drafts](app/design-notes.md).

Implementation notes are beside each planned module: [logger](../../../../std/ensemble/svc/sys/logger.md),
[fs](../../../../std/ensemble/svc/sys/fs.md), [loader](../../../../std/ensemble/svc/sys/loader.md), [exec](../../../../std/ensemble/svc/sys/exec.md),
[shell](sys/shell.md), [repl](../../../../std/ensemble/svc/sys/repl.md), [inspect](../../../../std/ensemble/svc/sys/inspect.md),
[cap](../../../../std/ensemble/svc/sys/cap.md), [resolver](../../../../std/ensemble/svc/sys/resolver.md), and [control](../../../../std/ensemble/svc/sys/control.md).

## Shared execution and lifecycle requirements

- Use existing Host Supervisor subtrees, ActorParams readiness completions, name
  reservations, hard dependencies named by strings, and actor-control shutdown. A service
  initializer returning successfully must represent the readiness of its owned work.
- Every service starts in its own directory, for example
  `<server-home>/svc/sys/exec/v0/`. Its file is `config`; other entries may contain data.
  Set this context inside initialization and actor entry, including restart paths.
  Do not rely on parameters around the caller's supervisor RPC being inherited.
- `current-server` holds the live Server interface; `current-server-directory`
  holds the Server home; `current-directory` is the current service directory.
- Logger starts first and stops last within sys. Its default failure policy reports
  directly to the console and exits; a supplied on-error procedure can alert an
  administrator and leave the service available for recovery.
- Logger owns the process-wide system logger and a required rotating sink, with
  dynamic attachment of additional sinks. Reject a second owning Logger service
  in the same process. Optional sink failures detach the sink; required sink
  failures invoke on-error after detaching the failed sink. Recovery uses supervisor
  replacement and restores dependent services in order. std/log supplies the sink
  lifecycle operations.
- All configured sys services must publish readiness before the app tree is
  created. A sys startup failure rolls back startup without creating app.
- Stop app before sys, and stop service workers before the resources they borrow.
  Keep Host available until service shutdown completes.
- Other sys runtime failure policies remain open. Do not infer a blanket restart
  or terminal policy from their startup requirements.
- Configuration uses ordinary objects with defobject-untaint. Reuse component
  configuration where serializable; convert declarative settings to runtime
  objects when those objects contain procedures or live resources.

## Protocol reuse and actual service dependencies

The proposed shared data transfer protocol package is
`:std/ensemble/svc/proto/data`; see its [draft](../../../../std/ensemble/svc/proto/data.md).
FS owns its files, Logger owns its logs, and Loader owns installed code.
Sharing transfer records and stream helpers does not require a running FS
service. A Loader deployment that fetches staged artifacts from the local
FS service has a real dependency on that instance.

Shell is a client over Exec; it owns local terminal handling, while Exec owns the
remote processes, signals, redirected IO and PTYs. REPL depends on
Loader for dynamic module uploads and loading, starts after Loader is ready, and
stops before Loader. REPL expansion runs locally at the client; evaluation runs
remotely at the Server. REPL does not require Exec.

## Concrete trees to implement and exercise

The first tree exercises logging and reusable transfers:

```text
sys
  logger       control actor + rotating sink + download workers
  fs           control actor + upload/download workers
  loader       control actor + bounded artifact-fetch workers
app            created only after all three sys services are ready
```

Stage an artifact through FS, obtain it through the shared protocol in
Loader, load a small test module, and retrieve resulting logs directly from Logger
through the same download protocol. Stop each transfer independently. Verify
Logger can start before FS and remains available through other cleanup.

The second tree exercises execution ownership:

```text
sys
  logger
  exec
    execution A: Gerbil module subprocess
    execution B: native binary
    execution C: Podman container
    execution D: managed subserver, native or composed with Podman
    execution E: interactive shell + PTY, controlled by a shell client
    web group: N supervised module processes sharing a SO_REUSEPORT listener
app
  application-specific execution client
```

Exercise normal exit, nonzero exit, launch failure, interactive input, cancellation,
and service shutdown. Launch completion, child readiness, and process exit are
different observations. Abrupt parent-death and nested-descendant tests are required
before an execution backend satisfies the previously agreed lifetime contract.
Provision the startup execution profile in ExecConfig and verify that all configured
members reach readiness before Exec does. Restart a failed web worker independently,
exhaust its recovery budget, and shut down during recovery. Server shutdown must
stop every execution, including detached and dynamically launched ones, without
triggering another restart.

The third tree exercises custom services and context propagation:

```text
sys            all configured services ready
app
  store        resource-owner actor
  jobs         coordinator + worker subtree; depends on store
  frontend     public actor; depends on jobs
```

Use a programmer-defined configuration class and module. Verify each service sees
the same Server interface and Server home, but its own working directory. Each
writes a relative file with the same basename; the files must remain separate.
Repeat after actor restart. Exercise dependency startup, shutdown order, and a
worker exhausting its restart budget without assuming whole-service recovery.

## Drafting order

1. Agree the shared transfer operations and service context fixture.
2. Implement Logger with std/log integration and observable terminal failures.
3. FS, reusable uploads, and filterable live Logger streaming are implemented.
   Loader persists raw uploads; exact version checks default on, with an explicit expert override.
4. Resolver administration now delegates to the Host facade with bounded lookup
   subactors. Inspect and Cap are implemented; the REPL/debug-console increment is in progress.
   Put local expansion and the console in the client package, not a service.
5. Add the lightweight client Host/configuration foundation and Server process control.
   Run the custom app tree to derive remaining Server/service interfaces.
6. Leave Exec for last: portable native process/terminal lifecycle, optional
   Gerbil module/subserver launchers, then Linux Podman and managed-container
   composition. Linux cgroup execution is an option, not a requirement for Exec.
   Include all launch forms in the API from the outset. The shell client uses Exec.
   Add the Alpine general-build/static-project sidecar image.

The sys readiness barrier applies to each configured tree throughout this work;
an unimplemented service is not treated as ready.

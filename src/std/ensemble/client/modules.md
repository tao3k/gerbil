# Deploying compiled Gerbil modules

`:std/ensemble/client/modules` resolves runtime dependencies on the client and
uploads compiled modules for [managed execution](../svc/sys/exec.md#launch-forms-and-backends).
This optional client module reads import metadata through the local expander
and locates compiled files through the runtime loader. The first upload or
REPL frontend initializes the expander through `gerbil-load-expander!`.
Concurrent callers wait for the same initialization.

## Exports

| Export | Purpose |
| --- | --- |
| [upload-exec-module!](#upload-exec-module) | Deploy a compiled module and return an `ExecModule`. |
| [upload-service-module!](#upload-service-module) | Upload an application factory and return a `ServiceModule`. |
| `plan-service-module` | [Plan a service dependency closure for transfer or offline provisioning](#plan-service-module). |
| [runtime-artifacts](#runtime-artifacts) | Plan native files for a dependency graph. |
| [runtime-import-contexts, runtime-module-name](#import-planning) | Select runtime imports and name their artifacts. |

## Reference

### plan-service-module

`(plan-service-module module factory requires skip? visit) => ServiceModule`
visits native runtime dependencies in load order, including explicitly required
plugin modules. For each artifact, `visit` receives its Loader metadata and
source path. `skip?` identifies modules supplied by the target runtime.

### upload-service-module!

`(upload-service-module! loader ':pkg/service 'make-params host: (current-host))`
returns the qualified factory entry and its ordered Loader upload names.
The client compares the remote inventory with the local import graph and
names each uploaded artifact by its SHA-256 digest. Keep these uploads for
as long as a persistent service references them. The descriptor can be
passed directly to `control.start-service!`.

### upload-exec-module!

`(upload-exec-module! fs ':pkg/module [main] host: (current-host)) => ExecModule`
requires a writable FS root named `share` backed by the Server's share
directory. Call it from a registered client actor with FS access. The optional
entry-point symbol defaults to `'main`. A bare symbol such as `'serve` uses
the module's declared namespace. With `namespace: #f` it stays bare.
A symbol containing `#`, such as `'site/worker#serve`, selects that exact
runtime binding, including one defined in a dependency. The runner looks up
the procedure when the execution starts. The Server receives native files,
including dependency wrappers and runtime sections, using compressed data
transfers. For each artifact the client uploads only the generation selected by
the runtime loader. For example, if it selects `.o3`, the client first touches
empty `.o1` and `.o2` files so the remote loader can find `.o3` by probing
consecutive filenames. Leave the local build tree stable during upload.

Each call creates a fresh directory under `share/` and returns its descriptor
after the final transfer commits. Existing groups keep their own release.
Use the descriptor in `ExecParams.program`, including in a persisted
`ExecutionSpec`. An upload failure attempts to remove its partial directory.
After stopping all users of a release, an administrator can reclaim it with
`(fs.delete "share" release.library recursive: #t)`.

### runtime-artifacts

`(runtime-artifacts contexts skip?)` returns ordered pairs of canonical
runtime module names and local native paths. It follows the imported module
contexts and includes the native runtime section when present. The caller
supplies a predicate for modules already provided
by the destination. The interactive REPL uses the remote Loader's inventory,
while a fresh execution includes application dependencies from the client.

### Import planning

`runtime-import-contexts` selects module contexts needed at phase zero from
the expander's import records. `runtime-module-name` returns the artifact
name for a module context.

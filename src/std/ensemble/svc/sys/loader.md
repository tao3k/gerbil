# Loader service

`:std/ensemble/svc/sys/loader` provides persistent raw module uploads and explicit
in-process loading at `/sys/loader/v0`. It reuses the capability-scoped `data`
protocol; a running FS service is not required.

## Exports

| Export and generated bindings | Reference |
| --- | --- |
| `Loader` | [Client operations](#loader) |
| `LoaderConfig` | [Configuration](#loaderconfig) |
| `ModuleUpload` | [Upload metadata](#moduleupload) |
| `LoadedModule` | [Runtime inventory](#loadedmodule) |
| `LoaderStatus` | [Actor status](#loaderstatus) |
| `actor:/sys/loader`, `proto:/sys/loader` | [Identity](#identity) |
| `new-loader-client` | [Client constructor](#new-loader-client) |
| `new-loader-params` | [Service constructor](#new-loader-params) |
| `loader-limit?`, `loader-ttl?` | [Configuration contracts](#configuration-contracts) |

## Persistence and loading

Each committed upload occupies `uploads/<name>/` inside the service directory,
normally `<server-home>/svc/sys/loader/v0/`. The directory contains `artifact.o1`
and a `metadata` file written with `write-object`; `ModuleUpload` registers
`defobject-untaint` for reading. An upload name is a nonempty single path component
without a leading dot. It is independent of the native loader name.

The data receiver checks the declared size and compression terminator before
committing. Artifact and metadata are staged together and published by one directory
rename. Failed or unclaimed transfers remove staging. Startup discards staging left
by a process crash. Complete uploads survive service and process restarts; startup
does not load them automatically. Publication is atomic but does not promise fsync
power-loss durability.

Names are immutable while present. Upload another name for a different artifact,
or explicitly delete an unused entry before reusing its name. The service rejects
concurrent upload reservations for the same name. Deleting an artifact does not
unload resident code or remove its runtime loader entry.

`load-module` requires exact equality with the running `gerbil-version-string`
before calling `##load`. The recorded loader name is passed explicitly, so the
native linker entry point is independent of `artifact.o1`. Version-mismatched
uploads may be stored, inspected, and deleted; loading requires an explicit
`check-version: #f` override. Both upload admission and every load/reload require
`arch` to equal the running `system-type-string` (for example
`x86_64-pc-linux-gnu`). This native target check has no override and runs before
changing the runtime registry. Persisted manifests are checked again on load,
including when a Server home has moved to another machine. The target is declared
by the uploader; this is not binary-header inspection. This is a raw
administrative loading API. The typed-gerbil safe-loading metadata format is future
work, not a guarantee of this format.

Core `load-module-from-file` registers the artifact under its canonical module
name, with its native entry point supplied through `linker:`. The service does not
generate shims or change the process load path. Dependencies must already be loaded
or resolve through the existing load path. Existing entries, including builtin,
loading, and failed entries, are rejected rather than implicitly replaced. Core
owns synchronization, failure retention, and load order. A failed initializer leaves
an error entry because arbitrary initialization effects cannot be rolled back. A
fresh process can explicitly load a retained compatible upload.

The actor serializes load and delete requests. An admitted load owns its artifact
until initialization returns; shutdown does not interrupt arbitrary module code.
Shutdown cancels pending/active data transfers and joins their handlers. Server and
Supervisor remain responsible for service dependencies and shutdown order.

## Reference

### Loader

- `upload(name, module, loader, version, arch, size, encoding: 'none)` returns a `DataTransfer`.
  `encoding:` accepts `none` or `zlib`. Send bytes using `send-data!`; successful
  completion means publication finished. Issuing the ticket alone does not persist
  a completed upload.
- `list-uploads()` returns `ModuleUpload` objects sorted by upload name. Pending
  staging is excluded.
- `delete-upload(name)` returns whether an entry was deleted. Pending reservations
  cannot be deleted; service shutdown or transfer expiry releases them.
- `load-module(name)` loads a committed upload and returns void. It does not fetch
  missing dependencies or replace an already registered module.
- `list-loaded-modules()` returns sorted `LoadedModule` views from runtime
  `list-modules`, including modules loaded outside this service. Persisted inventory
  and process inventory are separate; the latter may include loading/error states.

### LoaderConfig

`ttl` defaults to 300 seconds and is a positive fixnum. `max-transfers` defaults to
16; zero disables the capacity limit. `max-upload` defaults to 1 GiB of uncompressed
bytes; zero disables the size limit. Configuration is format-readable.

### ModuleUpload

Fields: `name`, `module`, `loader`, `version`, `arch`, `size`. `module` is the canonical
relative Gerbil runtime name, such as `app/example~0`, without a leading colon.
`loader` is the exact native entry-point name expected by Gambit, commonly the
original object filename including `.o1`. The manifest retains the exact version
and native target supplied by the administrator, along with the module names.
`arch` is required; missing target metadata is never inferred from the Server.
The manifest does not persist runtime loaded state.

### LoadedModule

Fields: `name`, `state`, optional `path`, optional `error`. State is `builtin`,
`loaded`, `loading`, or `error`. Error details are strings, not serialized exception
objects. Paths describe runtime load provenance and can refer to a deleted upload.

### LoaderStatus

The standard actor-control `!Status` request returns the running `version` and
`arch`, number of committed `uploads`, and counts of `pending` and `active` transfers.

### Identity

Both constants are `/sys/loader/v0`. The actor uses ordinary control-protocol ping,
status, and shutdown operations. Its logger is `/ensemble/svc/sys/loader`; the shared
transfer wrapper logs under `/ensemble/svc/proto/data`.

### new-loader-client

`new-loader-client(peer, timeout: default-reply-timeout)` returns a borrowed Loader
facade. Requests use `defcall-actor`; actor errors reach the caller. A timeout does
not cancel a load already admitted by the server. Inspect runtime inventory before
retrying an operation whose response timed out.

### new-loader-params

`new-loader-params(config = #f, directory: service-directory(actor:/sys/loader))`
returns `ActorParams`. The actor runs in its own directory and posts readiness after
opening and validating its persisted inventory. A Server service factory can use
this constructor directly, with configuration supplied by the service config file.

### Configuration contracts

`loader-limit?` accepts nonnegative fixnums; `loader-ttl?` accepts positive fixnums.
Both are macros used by configuration slot contracts.


### Explicit reload and version override

`Loader.reload-module(upload, check-version: #t)` replaces the canonical runtime
cache entry when the selected persisted upload differs from the loaded artifact.
Selecting the same native artifact again retains the existing registration and
does not call Gambit's loader again. Dependencies must already be
available in the runtime; the REPL frontend performs recursive synchronization.
The core entry point is `reload-module-from-file` from `:gerbil/runtime/loader`.
It normalizes the selected path, waits for a pending load, rejects builtin
replacement, and preserves failure state. After waiting, it compares the selected
artifact with the completed load before deciding whether to replace it. Source
files remain reloadable at the same path, as with `reload-module!`. Initialization
has no rollback, and existing references are not rewritten.

Both `load-module` and `reload-module` accept `check-version: #f` for an explicit
expert override. Exact Gerbil version matching remains the default. This option
only bypasses the metadata version comparison; architecture matching remains
mandatory. The actual native loader and module initializer still determine whether
the artifact can execute.

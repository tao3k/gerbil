# Loader runtime integration

## Overview

`:std/ensemble/svc/sys/loader/runtime` loads raw artifacts using their declared
native loader names while preserving Gerbil runtime module reflection.

When tracing a load, distinguish the path where the upload landed from the
name the native loader expects. Gerbil's module inventory needs to describe
the module that the process actually loaded.

```scheme
(import :std/ensemble/svc/sys/loader/runtime)
```

### Logging

Logger `/ensemble/svc/sys/loader`. INFO records startup, shutdown, upload offers,
deletion, and native load completion. DEBUG/VERBOSE records request/transfer details;
ERROR records failed initialization with `exception:`. Payloads and grants are not
logged.

## Exports

| Binding | Purpose |
| --- | --- |
| [`loader-list-loaded-modules`](#loader-list-loaded-modules) | List modules known to the runtime. |
| [`loader-load-upload!`](#loader-load-upload) | Load a compiled artifact from a committed upload. |
| [`log`](#logging), [`log.error`](#logging), [`log.warn`](#logging), [`log.info`](#logging), [`log.debug`](#logging), [`log.verbose`](#logging) | Report module loading events and failures. |

## Reference

### Procedures

#### loader-list-loaded-modules

```scheme def
(def (loader-list-loaded-modules)
  => List)
```

Maps runtime `list-modules` snapshots into sorted LoadedModule objects. Runtime
exceptions are rendered as strings; builtins and modules loaded by unrelated code
are included. The upload manifest is not used as a substitute for reflection.

#### loader-load-upload!

```scheme def
(def (loader-load-upload! (directory : :string)
                          (name      : :string)
                          reload: (reload? : :boolean := #f)
                          reuse: (reuse? : :boolean := #f)
                          check-version: (check-version? : :boolean := #t))
  => :void)
```

Checks the manifest's native target (`arch`) against `system-type-string`, exact
Gerbil version, and artifact size, then calls core
`load-module-from-file` with the canonical module name, selected artifact path, and
recorded native linker name. The artifact filename may differ from that linker name.
No shim is generated and the process load path is not changed.
`check-version: #f` disables only the version check. Architecture matching is
mandatory for both load and reload, before either reaches the core loader.

The core loader owns registration, waiter synchronization, failure retention, and
load order. The service does not modify private runtime tables. Existing runtime
entries are rejected. The caller serializes deletion with loading; failed
initialization is not rolled back. Dependencies must already be loaded or resolve
through the process's existing load path.

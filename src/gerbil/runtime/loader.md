# Runtime module loading

The runtime loader caches modules under their canonical string names. It coordinates
concurrent loads, preserves initialization failures, and records successful load order.

## Exports

| Public operation | Reference |
| --- | --- |
| `load-module` | [Search-path loading](#load-module) |
| `load-module-from-file` | [Explicit-file loading](#load-module-from-file) |
| `reload-module!` | [Reloading](#reload-module) |
| `load-path`, `add-load-path!`, `set-load-path!` | [Search path](#search-path) |
| `list-modules`, `module-load-order` | [Reflection](#reflection) |

## Reference

### load-module

`(load-module canonical-name)` finds the module on the current load path and loads
it once. Builtins and successfully loaded modules return their cached state. A
concurrent caller waits for initialization; a failed initialization is rethrown.

### load-module-from-file

`(load-module-from-file canonical-name path linker: #f)` selects a particular file
without searching or modifying the load path. The path is expanded before use.
A supplied `linker:` string is passed to Gambit's native loader, allowing a binary
artifact's filename to differ from its embedded native entry-point name.

Canonical registration, waiting, failure retention, and load order are shared with
`load-module`. If that canonical name is already loaded, its cached state wins;
this operation does not replace it. Dependencies use ordinary runtime loading and
must already be registered or resolvable on the existing load path.

Returns the loaded path, or the cached state for a builtin. It does not validate
artifact compatibility; callers such as Ensemble Loader enforce their version
policy before invoking this operation. Failed initializers can have process-wide
effects and are not rolled back.

### reload-module!

`(reload-module! canonical-name)` retains existing search-path reload semantics.
It does not remember an alternate file or linker supplied to explicit-file loading.

### Search path

`load-path` returns the ordered roots. `add-load-path!` prepends roots, while
`set-load-path!` replaces them. Explicit-file loading leaves these roots unchanged.

### Reflection

`list-modules` snapshots canonical names and states (`builtin`, `loading`, loaded
path, or an error record). `module-load-order` reports the successful load order;
builtins have order zero. Explicit-file loads participate in both operations.

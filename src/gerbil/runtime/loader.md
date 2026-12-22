# Runtime module loading

The runtime loader caches modules under their canonical string names. It coordinates
concurrent loads, preserves initialization failures, and records successful load order.

Two plugins may depend on the same module. The loader coordinates their
requests so they see the outcome of the same initialization, including an
error raised while evaluating the module body.

## Exports

| Binding | Purpose |
| --- | --- |
| [`load-module`](#load-module) | Load a module by name from the current search path. |
| [`load-module-from-file`](#load-module-from-file) | Load a module from a specific file. |
| [`list-modules`](#reflection), [`module-load-order`](#reflection) | Inspect loaded modules and their load order. |
| [`reload-module!`](#reload-module) | Reload an existing module. |
| [`load-path`](#search-path), [`add-load-path!`](#search-path), [`set-load-path!`](#search-path) | Read, extend or replace the module search path. |

## Reference

### Procedures

#### load-module

```scheme def
(def (load-module (modpath : :string)))
```

`(load-module canonical-name)` finds the module on the current load path and loads
it once. Builtins and successfully loaded modules return their cached state. A
concurrent caller waits for initialization; a failed initialization is rethrown.

#### load-module-from-file

```scheme def
(def (load-module-from-file (modpath : :string)
                            (path    : :string)
                            linker: (linker :? :string := #f)))
```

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

#### Reflection

```scheme def
(def (list-modules)
  => (:- (AList :string :t)))
(def (module-load-order (modpath : :string))
  => :integer)
```

`list-modules` snapshots canonical names and states (`builtin`, `loading`, loaded
path, or an error record). `module-load-order` reports the successful load order;
builtins have order zero. Explicit-file loads participate in both operations.

#### reload-module!

```scheme def
(def (reload-module! (modpath : :string)))
```

`(reload-module! canonical-name)` retains existing search-path reload semantics.
It does not remember an alternate file or linker supplied to explicit-file loading.

#### Search path

```scheme def
(def (load-path)
  => (List :string))
(def (add-load-path! . paths))
(def (set-load-path! (paths : (List :string))))
```

`load-path` returns the ordered roots. `add-load-path!` prepends roots, while
`set-load-path!` replaces them. Explicit-file loading leaves these roots unchanged.

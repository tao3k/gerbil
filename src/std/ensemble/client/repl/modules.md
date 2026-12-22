# REPL module imports

The client expands expressions locally. Synchronizing imports makes the
modules needed by the expanded code available in the remote session.

If a form expands at the local prompt but fails on a remote binding, check the
session's imports. `repl-sync-imports!` connects those two stages of
evaluation.

```scheme
(import :std/ensemble/client/repl/modules)
```

## Exports

| Binding | Description |
| --- | --- |
| [`repl-sync-imports!`](#repl-sync-imports) | Synchronize local imports with the remote loader. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/ensemble/client/modules`](../modules.md) | `runtime-import-contexts`, `runtime-module-name` |

See also [Ensemble debug console frontend](../repl.md).

## Reference

### Procedures

#### repl-sync-imports!

```scheme def
(def (repl-sync-imports! (loader : Loader)
                         (host : Host)
                         (contexts : List)
                         reload: (reload? : :boolean := #f)
                         check-version: (check-version? : :boolean := #t))
  => :void)
```

Synchronize the modules imported by the supplied contexts with the remote loader,
optionally reloading them.

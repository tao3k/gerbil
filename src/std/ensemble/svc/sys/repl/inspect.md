# REPL inspection

Inspection operates on a selected thread or continuation frame. Keep the
corresponding session open while navigating the captured state.

A variable name may occur in several calls on the stack. Select the frame that
owns the binding before inspecting its value, especially when debugging a
recursive procedure.

```scheme
(import :std/ensemble/svc/sys/repl/inspect)
```

## Exports

| Binding | Description |
| --- | --- |
| [`inspect-repl-frame`](#inspect-repl-frame) | Inspect a selected continuation frame for a REPL inspection request. |
| [`inspect-repl-threads`](#inspect-repl-threads) | Collect information about threads and groups visible to the session. |
| [`repl-frame`](#repl-frame) | Select a continuation frame by its index. |

See also [REPL service](../repl.md).

## Reference

### Procedures

#### inspect-repl-frame

```scheme def
(def (inspect-repl-frame (continuation : :t)
                         (index : :fixnum)
                         (command : :symbol)
                         (exception : :t))
  => :string)
```

Inspect a selected continuation frame for a REPL inspection request.

#### inspect-repl-threads

```scheme def
(def (inspect-repl-threads (command : :symbol)
                           (target : :t))
  => :t)
```

Collect information about threads and groups visible to the session.

#### repl-frame

```scheme def
(def (repl-frame (continuation : :t)
                 (index : :fixnum))
  => :t)
```

Select a continuation frame by its index.

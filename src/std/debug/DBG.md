# Tracing expressions

Importing this module sets the runtime trace printer to `write`. This
preserves the distinction between strings and symbols in diagnostic output.

Use `DBG` around an expression whose value you want to follow. Seeing the
source expression beside its result is particularly helpful when two
successive transformations produce values that look almost identical.

```scheme
(import :std/debug/DBG)
```

## Exports

| Binding | Description |
| --- | --- |
| [`DBG`](#dbg) | Write the expressions and their results using the current trace printer. |
| [`DBG-helper`](#dbg-helper) | Run the tracing operation used by `DBG`. |
| [`DBG-printer`](#dbg-printer) | Select the procedure used to print traced values. |

See also [Debugging libraries](../debug.md).

## Reference

### Macros

#### DBG

```scheme def
(DBG tag expr ... last)
```

Write the expressions and their results using the current trace printer.

### Procedures

#### DBG-helper

```scheme def
(def (DBG-helper tag dbg-exprs dbg-thunks expr thunk))
```

Run the tracing operation used by `DBG`.

#### DBG-printer

```scheme def
(def DBG-printer (make-parameter write))
```

Select the procedure used to print traced values.

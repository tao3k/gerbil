# Dynamic module bindings

Import `:std/dynamic` to call a compiled module on demand. For example,
`(call-dynamic "std/list/list" 'flatten '((a) (b)))` loads the module and
passes the list as one argument to its `flatten` procedure.

A command dispatcher can keep a table of module and procedure names and load
only the selected command. Use `dynamic-ref` if you need to keep the resolved
binding for several calls.

```scheme
(import :std/dynamic)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`call-dynamic`](#call-dynamic) | Look up and call a procedure. |
| [`dynamic-ref`](#dynamic-ref) | Look up a runtime binding. |

## Reference

### Procedures

#### call-dynamic

```scheme def
(def (call-dynamic (modpath : :string)
                   (name    : :symbol) . args)
  => :t)
```

`(call-dynamic modpath name arg ...)` applies the procedure returned by
`dynamic-ref` to the supplied arguments and returns its values. Errors from
loading, lookup, and the procedure itself propagate to the caller.

#### dynamic-ref

```scheme def
(def (dynamic-ref (modpath : :string)
                  (name    : :symbol))
  => :t)
```

`dynamic-ref` takes the canonical module path as a string
and a binding name as a symbol. It calls `load-module`, which reuses an
already loaded module, then returns the value of the runtime binding
`modpath#name`. This convention applies to bindings defined in the module's
default namespace. A re-export can have its runtime binding in a different
module.

# Dynamic module bindings

Import `:std/dynamic` to call a compiled module on demand. For example,
`(call-dynamic "std/list/list" 'flatten '((a) (b)))` loads the module and
passes the list as one argument to its `flatten` procedure.

## Exports

| Binding | Purpose |
| --- | --- |
| [`dynamic-ref`](#dynamic-ref) | Look up a runtime binding. |
| [`call-dynamic`](#call-dynamic) | Look up and call a procedure. |

## Reference

### dynamic-ref

`(dynamic-ref modpath name)` takes the canonical module path as a string
and a binding name as a symbol. It calls `load-module`, which reuses an
already loaded module, then returns the value of the runtime binding
`modpath#name`. This convention applies to bindings defined in the module's
default namespace. A re-export can have its runtime binding in a different
module.

### call-dynamic

`(call-dynamic modpath name arg ...)` applies the procedure returned by
`dynamic-ref` to the supplied arguments and returns its values. Errors from
loading, lookup, and the procedure itself propagate to the caller.

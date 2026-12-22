# Imports, exports and features

The [module guide](../../guide/module-system.md) explains how a module
path, package and load path fit together. An import modifier transforms
the bindings that enter the surrounding scope. An export modifier
transforms the public view of bindings already available there. Compose
modifiers from the inside out.

A library can import a large implementation, rename a few bindings and expose
just those names through its public module. Its clients then depend on the
names the library chose for them.

```scheme
(import (prefix-in (only-in :std/struct/queue Queue queue-length) q.))
(q.queue-length (q.Queue))          ; 0
```

## Import modifiers

### only-in and except-in

`(only-in source name ...)` selects names from an import source.
`(except-in source name ...)` retains the rest. The names refer to the
result of the inner source. In the example above the filter sees
`Queue` before the prefix is added.

### rename-in and prefix-in

`(rename-in source (old new) ...)` changes selected local names and
keeps other imports. `(prefix-in source pre)` prepends an identifier
to every imported name. A trailing dot is conventional. A reference
such as `q.Queue` resolves as a complete binding.

### group-in

`(group-in :std format (struct queue pqueue))` denotes `:std/format`,
`:std/struct/queue` and `:std/struct/pqueue`. Each nested list appends
one path segment to its parent. Grouping changes how the paths are
written and leaves their exports intact.

## Export modifiers

### except-out and except-from-out

`(except-out source name ...)` drops individual identifiers.
`(except-from-out source other ...)` subtracts the exports of other
export specifications. The second form is useful when re-exporting
several overlapping interfaces. For example, an export source can be
`(import: "implementation")`.

### rename-out and prefix-out

`(rename-out source (local public) ...)` renames selected exports.
`(prefix-out source pre)` adds a prefix to the entire set. In both
cases references inside the defining module retain their original
names. Use `(rename: local public)` for a single renamed binding.

### struct-out and interface-out

`(export (struct-out Point))` collects the type binding, descriptor,
constructor if present, predicate, accessors and mutators.
`(export (interface-out Reader))` publishes the corresponding interface
operations. Both accept multiple names. `struct-out` omits unchecked
operations unless given `unchecked: #t`. [interface-out](interfaces.md#interface-out)
includes them unless given `unchecked: #f`. Export a type name alone
when clients need to describe values and should not receive every
operation on their representation.

## Phase and feature selection

### for-syntax and for-template

`(for-syntax spec ...)` shifts the specifications by `+1`, making
runtime helpers available to a transformer. `(for-template spec ...)`
shifts by `-1`, useful when a transformer refers to bindings in the code
it emits. Both operate in imports and exports. The primitive notation
is `(phi: shift spec ...)`.

### require

`(require feature ...)` expands a feature test for each requirement
and raises a syntax error on the first missing feature. Use `import`
to bring bindings into scope. A feature test alone introduces none.

### defsyntax-for-import, defsyntax-for-export and defsyntax-for-import-export

Each form binds a transformer recognized in the indicated context.
`(defsyntax-for-import (name stx) body ...)` and
`(defsyntax-for-import name transformer)` are equivalent ways of
supplying the transformer. It receives the modifier syntax and returns
a specification to expand. The combined variant can serve both roles,
as `for-syntax` does. Use `begin:` to return multiple specifications.

```scheme def
(defsyntax-for-import (queue-api stx)
  (syntax-case stx ()
    ((_) #'(begin: :std/struct/queue))))
(import (queue-api))
(queue-length (Queue))              ; 0
```

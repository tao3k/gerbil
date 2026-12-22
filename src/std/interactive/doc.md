# Documentation lookup

The lookup behind [`@doc`](../interactive.md#doc) and
[`gerbil doc`](../../tools/gxdoc.md), for a tool that shows the
documentation in another way.

```scheme
(import :std/interactive/doc)
```

It reads the index that `make doc-index` writes, the first `doc-index.scm`
in the load path or the file that `GERBIL_DOC_INDEX` names, on first use.
Module names are strings without a colon, such as `"std/format"`. An entry
is one section of the documentation.

## Exports

| Binding | Purpose |
| --- | --- |
| [`display-documentation`](#display-documentation) | Display the best match and list other matching modules. |
| [`documented-names`](#documented-names) | List the bindings documented by a module. |
| [`find-documentation`](#find-documentation) | Look up a binding by name and optional module. |
| [`show-documentation`](#show-documentation) | Look up and display a binding’s documentation. |

## Reference

### Procedures

#### display-documentation

```scheme def
(def (display-documentation entries))
```

Display the section of the first entry of a list that isn't empty, and the
modules of the others.

#### documented-names

```scheme def
(def (documented-names module))
```

The symbols that the page of `module` documents, in alphabetical order.

#### find-documentation

```scheme def
(def (find-documentation module name))
```

`module` is a string or `#f`. Supply the binding name as a symbol.

The entries for the symbol `name` as `module` exports it, the best first.
They come from the page of the module, the pages of the modules above it, or
else the pages of the modules below it. With `#f` they come from all the
pages. The list is empty if none documents the name.

#### show-documentation

```scheme def
(def (show-documentation id name))
```

`id` is a string or `#f`. Supply the binding name as a symbol.

Display the best section for a binding, from its full `id`, such as
`"std/format/api#format"`. With `#f`, look for `name` in all the modules.

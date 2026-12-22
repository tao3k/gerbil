# gxdoc — Documentation in the terminal

```text
gerbil doc topic
gxdoc topic
```

Show the section of the reference that documents a binding:

```sh
gerbil doc :std/format#format
```

```text
;; :std/format  (src/std/format.md:96)
### format

(format fmt arg ...) -> string

The arguments, formatted by `fmt`.
```

| Topic | What it shows |
| --- | --- |
| `:module#name` | The documentation of a name that the module exports. |
| `name` | The documentation of a name, such as `hash-ref`, from any module. A binding of the prelude goes first. |
| `:module` | The names that the page of the module documents. |

The colon is optional. Quote a name that has special characters for your
shell, such as `'hash-key?'` or `'list*'`.

The first line has the page of the documentation, so `gerbil doc read-json`
also tells you which module to import. If there is no documentation,
`gerbil doc` says so and its exit status is 1.

At the prompt of `gxi`, [`@doc`](../std/interactive.md#doc) does the same.
Both use the index of the documentation in `lib/doc-index.scm`.

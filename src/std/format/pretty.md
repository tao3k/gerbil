# Pretty object output

## Overview

`:std/format/pretty` lays out objects using the same serde traversal, escaping,
cycle detection, and printable slots as `write-object`. `:std/format` also exports
this procedure.

Use pretty output when inspecting a nested value at the REPL or writing a file
people will edit. Line breaks expose the structure of the object without
having to prepare a format string for each shape.

```scheme
(import :std/format/pretty)
```

### Writing configuration files

The default format options use type IDs and omit serial annotations so
that you can read the configuration back with `read-object`.

```scheme
(import :std/format :std/io/util)
(call-with-buffered-writer output-port
  (lambda ((writer : BufferedWriter))
    (pretty-object writer config (FormatOpt))))
```

When reading the file, load the corresponding classes first. They must
permit construction with `defobject-untaint`.
Cycles, shared tails, hash tables, quoted strings and symbols retain their reader
representation. Presentation with class names or serial annotations is intended
for inspection, not portable configuration storage.

### Reading object serial numbers

The `ReaderOpt`, `ReaderEnv`, and `reader-environment` bindings are available from
`:std/format`. `ReaderOpt` has a `serial-number:` option:

| Value | Reading bare decimal `#N` |
| --- | --- |
| `#f` (default) | Raise `ParseError`. |
| `#t` | Return the local object via `serial-number->object`. |
| A symbol | Return `(SYMBOL N)` without resolving the serial locally. |

```scheme
(read-object-from-string "#123"
  (reader-environment opt: (ReaderOpt serial-number: 'serial-number->object)))
;; => (serial-number->object 123)
```

A missing or reclaimed serial in local mode raises the runtime's serial lookup
exception. `#N=` and `#N#` are independent cycle labels and remain valid in all
three modes. A serial reference must end at a datum delimiter or end of input.
EOF is returned as the EOF object, including after whitespace and line comments.

Local serial lookup preserves the existing object's identity without applying
deserialization or construction checks to it. Newly read objects still undergo
the normal reader checks.

String and quoted-symbol output uses terminated hexadecimal escapes (`\xNN;`)
for control characters without a short escape. The reader also accepts fixed
four-digit Unicode string escapes (`\uNNNN`). Character literals accept the
writer's Scheme and ASCII names, as well as literal Unicode characters.

## Exports

| Binding | Purpose |
| --- | --- |
| [`pretty-object`](#pretty-object) | Write an object with width-sensitive layout. |

## Reference

### Procedures

#### pretty-object

```scheme def
(def (pretty-object (writer : BufferedWriter)
                    (value  : :t)
                    (opt    : FormatOpt := (format-options))
                    width: (width :~ pretty-width? :- :fixnum := 80))
  => :fixnum)
```

`writer` is a borrowed `BufferedWriter`. Returns the number of UTF-8 bytes written;
it neither flushes nor closes the writer and does not append a newline.

`width:` is a positive fixnum measured in characters. Fitting groups stay on one
line; longer groups fill lines densely and indent their contents. Indivisible
atoms can exceed the requested width. Display-cell widths of combining and wide
Unicode characters are not computed.

`opt` is a `FormatOpt`, defaulting to `current-format-opt` or the library defaults.
The format facade exports `FormatOpt`, `current-format-opt`, and `format-options`.
Its `class-names:` option selects short class names (`#t`) or full type IDs (`#f`).
Its `serials:` option adds `#N` after the class label of records, interface instances and
opaque objects. The serial belongs to the original object, not a printed copy.
Ordinary lists, vectors and strings retain their usual notation. Serial numbers
are process-local weak references; printing one does not keep the object alive.
Both options default to `#f` and control pretty output. For inspection:

```scheme
(parameterize ((current-format-opt (FormatOpt class-names: #t serials: #t)))
  (pretty-object writer value))
```

Set `vertical-slots: #t` to start each slot and its value on a fresh line,
even when the whole object would fit. Slots align two columns past their
object’s opening brace marker (`#{`). Nested objects use the same rule.
Lists and vectors still wrap according to `width:`. The default is `#f`.

With `(FormatOpt class-names: #t vertical-slots: #t)`, a service status
can print as follows.

```scheme
#{InspectStatus
  active: 1
  max-requests: 16}
```

The layout tree stores escaped leaves and cached flat widths. The normal serde
scanner establishes anchors before layout; the renderer does not walk the
original object graph again.

# Writing HTML

Choose a string or byte vector for an in-memory result. Use the writer when
the caller already owns an output destination.

When generating a response, choose a byte vector if the caller needs the
length before sending the headers. Write directly to the destination when it
can accept the output as it is produced.

```scheme
(import :std/text/markup/html/writer)
```

## Exports

| Binding | Description |
| --- | --- |
| [`html->string`](#html-string) | Serialize HTML to an in-memory string. |
| [`html->u8vector`](#html-u8vector) | Serialize HTML directly to a byte vector in UTF-8. |
| [`html-escape`](#html-escape) | Escape a string for use as literal text in HTML. |
| [`write-html`](#write-html) | Serialize HTML. |

See also [HTML](../html.md).

## Reference

### Procedures

#### html->string

```scheme def
(def (html->string (node                   : HTMLWritable)
                   scripting?: (scripting? : :boolean := #t))
  => :string)
```

Serialize HTML to an in-memory string.

#### html->u8vector

```scheme def
(def (html->u8vector (node                   : HTMLWritable)
                     scripting?: (scripting? : :boolean := #t))
  => :u8vector)
```

Serialize HTML directly to a byte vector in UTF-8.

#### html-escape

```scheme def
(def (html-escape (str : :string))
  => :string)
```

Escape a string for use as literal text in HTML.

#### write-html

```scheme def
(def (write-html (node                   : HTMLWritable)
                 (sink                   : :t := (current-output-port))
                 scripting?: (scripting? : :boolean := #t))
  => :void)
```

See [`write-html`](../html.md#write-html) in the HTML reference.

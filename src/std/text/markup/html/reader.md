# Reading HTML

Use the document reader for a complete HTML document and the fragment reader
for markup intended to occur inside another element.

A fragment of table markup needs the surrounding table context. Reading it as
an independent page can produce a different tree, even when the input bytes
are identical.

```scheme
(import :std/text/markup/html/reader)
```

## Exports

| Binding | Description |
| --- | --- |
| [`read-html`](#read-html) | Read a document. |
| [`read-html-fragment`](#read-html-fragment) | Parse a fragment as children of the selected context element. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/text/markup/html/scanner`](scanner.md) | [`html-parse-error?`](scanner.md#html-parse-error), [`HTMLParseError`](scanner.md#htmlparseerror) |

See also [HTML](../html.md).

## Reference

### Procedures

#### read-html

```scheme def
(def (read-html (source                 : :t)
                scripting?: (scripting? : :boolean := #t))
  => HTMLDocument)
```

See [`read-html`](../html.md#read-html) in the HTML reference.

#### read-html-fragment

```scheme def
(def (read-html-fragment (source                 :  :t)
                         context:    (context    :~ html-fragment-context? :- :t := "body")
                         scripting?: (scripting? :  :boolean := #t))
  => List)
```

Parse a fragment as children of the selected context element. For example, a table
context changes how row tags are handled.

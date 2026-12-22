# HTML nodes

HTML document, element and text nodes form the tree returned by the reader.
The node definitions preserve the distinction between document structure,
text and attributes.

A link is an element whose destination lives in an attribute and whose label
can span several children. Keep those parts separate when rewriting a
destination so the label retains its formatting.

```scheme
(import :std/text/markup/html/node)
```

## Exports

| Binding | Description |
| --- | --- |
| [`HTMLDoctype`](#htmldoctype) | Represent HTML nodes. |
| [`HTMLDocument`](#htmldocument) | Represent HTML nodes. |
| [`HTMLRaw`](#htmlraw) | Represent HTML nodes. |
| [`HTMLNode`](#htmlnode) | The type shared by the nodes of an HTML document. |
| [`html-document-doctype`](#html-document-doctype) | Return the document's doctype node or `#f` when none is present. |
| [`html-node?`](#html-node) | Recognize HTML content nodes, including elements, text, comments, processing instructions and raw HTML. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/text/markup/html/rules`](rules.md) | [`mathml-namespace-uri`](rules.md#mathml-namespace-uri), [`svg-namespace-uri`](rules.md#svg-namespace-uri), [`xlink-namespace-uri`](rules.md#xlink-namespace-uri) |

See also [HTML](../html.md).

## Reference

### Types and templates

#### HTMLDoctype

```scheme def
(defstruct (HTMLDoctype XML)
  ((name      :- :string)
   (public-id :? :string)
   (system-id :? :string))
  constructor: :init!
  final: #t)
```

See [`HTMLDoctype`](../html.md#nodes) in the HTML reference.

#### HTMLDocument

```scheme def
(defstruct (HTMLDocument XML)
  ((children :- (List HTMLDocumentChild)))
  constructor: :init!
  final: #t)
```

See [`HTMLDocument`](../html.md#htmldocument) in the HTML reference.

#### HTMLRaw

```scheme def
(defstruct (HTMLRaw XML)
  ((data :- :string))
  constructor: :init!
  final: #t)
```

See [`HTMLRaw`](../html.md#nodes) in the HTML reference.

#### HTMLNode

```scheme def
(deftype HTMLNode (U XMLElement XMLText XMLComment XMLPI HTMLRaw))
```

The type shared by the nodes of an HTML document.

### Procedures

#### html-document-doctype

```scheme def
(def (html-document-doctype (doc : HTMLDocument))
  => (Maybe HTMLDoctype))
```

Return the document's doctype node or `#f` when none is present.

#### html-node?

```scheme def
(def (html-node? (x : :t))
  => :boolean)
```

Recognize HTML content nodes, including elements, text, comments, processing
instructions and raw HTML.

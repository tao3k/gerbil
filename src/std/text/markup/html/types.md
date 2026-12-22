# Constructing HTML values

Use the constructors to assemble document trees for output or
transformation. The same node API also works on trees returned by the HTML
reader.

Build the children first when generating a small fragment, then place them in
the containing element. The [writer](writer.md) handles quoting when it
serializes the finished tree.

```scheme
(import :std/text/markup/html/types)
```

## Exports

| Binding | Description |
| --- | --- |
| [`make-html-attribute`](#make-html-attribute) | Construct a checked HTML attribute from its name and value. |
| [`make-html-doctype`](#make-html-doctype) | Alias for `make-HTMLDoctype` |
| [`make-html-document`](#make-html-document) | Alias for `make-HTMLDocument` |
| [`make-html-element`](#make-html-element) | Construct an HTML element from its name, attributes and children after checking the representation. |
| [`make-html-foreign-attribute`](#make-html-foreign-attribute) | Construct an attribute for foreign content with the appropriate namespace and local name. |
| [`make-html-raw`](#make-html-raw) | Alias for `make-HTMLRaw` |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/text/markup/html/node`](node.md) | [`html-document-doctype`](node.md#html-document-doctype), [`html-node?`](node.md#html-node), [`HTMLDoctype`](node.md#htmldoctype), [`HTMLDocument`](node.md#htmldocument), [`HTMLRaw`](node.md#htmlraw) |
| [`:std/text/markup/html/rules`](rules.md) | [`html-attribute-name?`](rules.md#html-attribute-name), [`html-tag-name?`](rules.md#html-tag-name), [`mathml-namespace-uri`](rules.md#mathml-namespace-uri), [`svg-namespace-uri`](rules.md#svg-namespace-uri), [`xlink-namespace-uri`](rules.md#xlink-namespace-uri) |

See also [HTML](../html.md).

## Reference

### Procedures

#### make-html-attribute

```scheme def
(def (make-html-attribute (name  : :string)
                          (value : :string))
  => XMLAttribute)
```

Construct a checked HTML attribute from its name and value.

#### make-html-doctype

```scheme def
(defalias make-html-doctype make-HTMLDoctype)
```

Construct a document type declaration.

#### make-html-document

```scheme def
(defalias make-html-document make-HTMLDocument)
```

Construct an HTML document containing the supplied nodes.

#### make-html-element

```scheme def
(def (make-html-element (name                 : :string)
                        (attributes           : (List XMLAttribute))
                        (children             : (List HTMLNode))
                        namespace: (namespace : :string := ""))
  => XMLElement)
```

Construct an HTML element from its name, attributes and children after checking
the representation.

#### make-html-foreign-attribute

```scheme def
(def (make-html-foreign-attribute (qname : :string)
                                  (value : :string))
  => XMLAttribute)
```

Construct an attribute for foreign content with the appropriate namespace and
local name.

#### make-html-raw

```scheme def
(defalias make-html-raw make-HTMLRaw)
```

Construct a node whose contents the emitter writes as raw HTML.

# Constructing XML values

These constructors create XML nodes for a new document or for a
transformation of an existing tree. The writer accepts the resulting node
types directly.

For a generated document, build the leaf elements and attributes first. Then
assemble the containing nodes in the order in which the [writer](writer.md)
should emit them.

```scheme
(import :std/text/markup/xml/types)
```

## Exports

| Binding | Description |
| --- | --- |
| [`make-xml-attribute`](#make-xml-attribute) | Alias for `make-XMLAttribute` |
| [`make-xml-cdata`](#make-xml-cdata) | Alias for `make-XMLCData` |
| [`make-xml-comment`](#make-xml-comment) | Alias for `make-XMLComment` |
| [`make-xml-doctype`](#make-xml-doctype) | Alias for `make-XMLDoctype` |
| [`make-xml-document`](#make-xml-document) | Alias for `make-XMLDocument` |
| [`make-xml-element`](#make-xml-element) | Alias for `make-XMLElement` |
| [`make-xml-name`](#make-xml-name) | Alias for `make-XMLName` |
| [`make-xml-pi`](#make-xml-pi) | Alias for `make-XMLPI` |
| [`make-xml-text`](#make-xml-text) | Alias for `make-XMLText` |
| [`xml-element-attribute-value`](#xml-element-attribute-value) | Return the attribute value matching the local name and namespace URI, or `#f` if absent. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/text/markup/xml/node`](node.md) | [`XML`](node.md#xml), [`xml-name=?`](node.md#xml-name-p), [`xml-namespace-uri`](node.md#xml-namespace-uri), [`xml-node?`](node.md#xml-node), [`XMLAttribute`](node.md#xmlattribute), [`XMLCData`](node.md#xmlcdata), [`XMLComment`](node.md#xmlcomment), [`XMLDoctype`](node.md#xmldoctype), [`XMLDocument`](node.md#xmldocument) |
| [`:std/text/markup/xml/node`](node.md) | [`XMLElement`](node.md#xmlelement), [`XMLName`](node.md#xmlname), [`xmlns-namespace-uri`](node.md#xmlns-namespace-uri), [`XMLPI`](node.md#xmlpi), [`XMLText`](node.md#xmltext) |

See also [XML](../xml.md).

## Reference

### Procedures

#### make-xml-attribute

```scheme def
(defalias make-xml-attribute make-XMLAttribute)
```

Pair an XML attribute name with its value.

#### make-xml-cdata

```scheme def
(defalias make-xml-cdata make-XMLCData)
```

Construct a CDATA section from character data.

#### make-xml-comment

```scheme def
(defalias make-xml-comment make-XMLComment)
```

Construct an XML comment.

#### make-xml-doctype

```scheme def
(defalias make-xml-doctype make-XMLDoctype)
```

Construct a document type declaration.

#### make-xml-document

```scheme def
(defalias make-xml-document make-XMLDocument)
```

Construct an XML document containing the supplied nodes.

#### make-xml-element

```scheme def
(defalias make-xml-element make-XMLElement)
```

Construct an element from its name, attributes and children.

#### make-xml-name

```scheme def
(defalias make-xml-name make-XMLName)
```

Construct an XML name with its namespace information.

#### make-xml-pi

```scheme def
(defalias make-xml-pi make-XMLPI)
```

Construct a processing instruction from its target and data.

#### make-xml-text

```scheme def
(defalias make-xml-text make-XMLText)
```

Construct a text node whose contents are escaped on output.

#### xml-element-attribute-value

```scheme def
(def (xml-element-attribute-value (el    : XMLElement)
                                  (local : :string)
                                  (uri   : :string := ""))
  => (Maybe :string))
```

Return the attribute value matching the local name and namespace URI, or `#f` if
absent. The default URI selects unqualified attributes.

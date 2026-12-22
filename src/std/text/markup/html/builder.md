# HTML tree construction

The builder applies HTML tree construction rules to tokens. Document and
fragment parsing start with different contexts and can produce different
trees for the same text.

A start tag can end an earlier element even when the source omits an end tag.
For instance, two successive paragraph starts produce sibling paragraphs. The
builder is where that relationship takes shape.

```scheme
(import :std/text/markup/html/builder)
```

## Exports

| Binding | Description |
| --- | --- |
| [`build-html-document`](#build-html-document) | Build an HTML document from tokenizer events. |
| [`build-html-fragment`](#build-html-fragment) | Build the children that parsing would produce inside the given context element. |

See also [HTML](../html.md).

## Reference

### Procedures

#### build-html-document

```scheme def
(def (build-html-document (tz         :- HTMLTokenizer)
                          (scripting? :- :boolean))
  => HTMLDocument)
```

Build a document from tokenizer events, applying HTML tree construction rules and
the selected scripting mode.

#### build-html-fragment

```scheme def
(def (build-html-fragment (tz         :- HTMLTokenizer)
                          (scripting? :- :boolean)
                          (ns         :- :fixnum)
                          (atom       :- :fixnum)
                          (name       :- XMLName)
                          (attributes :- List))
  => List)
```

Build the children that parsing would produce inside the given context element.
The context determines how the first tags and text are interpreted.

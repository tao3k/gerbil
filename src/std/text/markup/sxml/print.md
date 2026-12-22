# Printing SXML

These procedures emit HTML from legacy SXML lists. The treatment of raw text
depends on the surrounding tag.

This is the output step for a program that already constructs SXML. If the
input to the printer is a tree of typed HTML nodes, use the [HTML
writer](../html/writer.md).

```scheme
(import :std/text/markup/sxml/print)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`current-html-raw-tags`](#current-html-raw-tags) | Dynamic list of elements whose text is emitted without ordinary HTML escaping. |
| [`current-html-void-tags`](#current-html-void-tags) | Select the set of elements that do not take a closing tag. |
| [`current-indentation-width`](#current-indentation-width) | Dynamic number of spaces used for each level of indentation. |
| [`current-sxml-output-port`](#current-sxml-output-port) | Dynamic destination port used by the SXML writing procedures. |
| [`current-sxml-output-xml?`](#current-sxml-output-xml) | Select XML output conventions for the dynamic extent of a write. |
| [`html-raw-tag?`](#html-raw-tag) | Test whether the tag is among the configured raw text elements. |
| [`html-void-tag?`](#html-void-tag) | Recognize an HTML element that has no contents or closing tag. |
| [`sxml-element-attributes`](#sxml-element-attributes) | Extract the attribute list from the element's attribute node. |
| [`sxml-element?`](#sxml-element) | Test whether an SXML value represents an ordinary element. |
| [`sxml-special-tag?`](#sxml-special-tag) | Recognize a tag with a special SXML representation and output rule. |
| [`write-sxml`](#write-sxml) | Write SXML. |
| [`write-sxml-atom`](#write-sxml-atom) | Emit an atomic SXML value using the current output conventions. |
| [`write-sxml-attribute`](#write-sxml-attribute) | Write an attribute and its value to the current SXML output port. |
| [`write-sxml-element`](#write-sxml-element) | Write the opening tag, attributes, contents and any required closing tag. |
| [`write-sxml-special-tag`](#write-sxml-special-tag) | Dispatch a special SXML form to its corresponding output rule. |

See also [SXML: S-expression eXtensible Markup Language](../sxml.md).

## Reference

### Procedures

#### current-html-raw-tags

```scheme def
(current-html-raw-tags)
(current-html-raw-tags value)
```

Dynamic list of elements whose text is emitted without ordinary HTML escaping.

#### current-html-void-tags

```scheme def
(current-html-void-tags)
(current-html-void-tags tags)
```

Select the set of elements that do not take a closing tag.

#### current-indentation-width

```scheme def
(current-indentation-width)
(current-indentation-width value)
```

Dynamic number of spaces used for each level of indentation.

#### current-sxml-output-port

```scheme def
(current-sxml-output-port)
(current-sxml-output-port value)
```

Dynamic destination port used by the SXML writing procedures.

#### current-sxml-output-xml?

```scheme def
(current-sxml-output-xml?)
(current-sxml-output-xml? value)
```

Select XML output conventions for the dynamic extent of a write.

#### html-raw-tag?

```scheme def
(def (html-raw-tag? name))
```

Test whether the tag is among the configured raw text elements.

#### html-void-tag?

```scheme def
(def (html-void-tag? name))
```

Recognize an HTML element that has no contents or closing tag.

#### sxml-element-attributes

```scheme def
(def (sxml-element-attributes el))
```

Extract the attribute list from the element's attribute node.

#### sxml-element?

```scheme def
(def (sxml-element? t))
```

Test whether an SXML value represents an ordinary element.

#### sxml-special-tag?

```scheme def
(def (sxml-special-tag? t))
```

Recognize a tag with a special SXML representation and output rule.

#### write-sxml

```scheme def
(def (write-sxml
      sxml
      port: (port (current-sxml-output-port))
      indent: (indent #f)
      xml?: (xml? (current-sxml-output-xml?))
      quote-char: (quote-char #\")))
```

See [`write-sxml`](../sxml.md#write-sxml) in the SXML: S-expression eXtensible Markup Language reference.

#### write-sxml-atom

```scheme def
(def (write-sxml-atom
      thing
      port: (port (current-sxml-output-port))
      in-attribute?: (in-attribute? #f)
      quote-char: (quote-char #\")))
```

Emit an atomic SXML value using the current output conventions.

#### write-sxml-attribute

```scheme def
(def (write-sxml-attribute (attr : :t)
                           port: (port :~ output-port? := (current-sxml-output-port))
                           xml?: (xml? : :t := (current-sxml-output-xml?))
                           quote-char: (quote-char : :char := #\"))
  => :void)
```

Write an attribute and its value to the current SXML output port.

#### write-sxml-element

```scheme def
(def (write-sxml-element
      el
      port: (port (current-sxml-output-port))
      indent: (maybe-level #f)
      xml?: (xml? (current-sxml-output-xml?))
      quote-char: (quote-char #\")))
```

Write the opening tag, attributes, contents and any required closing tag.

#### write-sxml-special-tag

```scheme def
(def (write-sxml-special-tag sxml
      port: (port (current-sxml-output-port))
      xml?: (xml? (current-sxml-output-xml?))
      quote-char: (quote-char #\")
      indent: (indent #f)))
```

Dispatch a special SXML form to its corresponding output rule.

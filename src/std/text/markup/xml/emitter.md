# XML emission

The emitter serializes XML nodes to a sink, preserving the distinction
between markup, attributes and character data.

Let the emitter escape data when it writes a text or attribute node.
Pre-escaping an ampersand in the node can cause a second round of escaping on
output.

```scheme
(import :std/text/markup/xml/emitter)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`XMLEmitter`](#xmlemitter) | Maintains the output buffer and namespace state used while writing XML. |
| [`emit-xml!`](#emit-xml) | Traverse the supplied XML value and emit its serialized form into the current output buffer. |
| [`make-xml-emitter`](#make-xml-emitter) | Initialize an XML emitter for the supplied output. |

See also [XML](../xml.md).

## Reference

### Types and templates

#### XMLEmitter

```scheme def
(defstruct XMLEmitter
  ((out        :- basic-output-buffer)
   (prefixes   :- PrefixScopes) ; XMLPrefixScope by prefix
   (namespaces :- NamespaceScopes) ; XMLNamespaceScope by namespace
   (declared   :- List)    ; XMLPrefixScope values the current element bound
   (default-ns :- :string)
   (generated  :- :fixnum)) ; count of generated prefixes
  final: #t)
```

Maintains the output buffer and namespace state used while writing XML.

### Procedures

#### emit-xml!

```scheme def
(def (emit-xml! (em   :- XMLEmitter)
                (node :- XML))
  => :void)
```

Traverse the supplied XML value and emit its serialized form into the current
output buffer.

#### make-xml-emitter

```scheme def
(def (make-xml-emitter (out :- basic-output-buffer))
  => XMLEmitter)
```

Initialize an XML emitter for the supplied output.

# HTML emission

An emitter visits HTML nodes and writes their representation to a
destination. Text and attribute values use different escaping rules.

Text inside an element and a quoted attribute value have different escaping
rules. The emitter has the surrounding node available when it decides how to
write each character.

```scheme
(import :std/text/markup/html/emitter)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`HTMLEmitter`](#htmlemitter) | Track HTML output and the context needed to read it back. |
| [`ignored-none`](#ignored-none) | Constant `0` |
| [`ignored-frameset`](#ignored-frameset) | Constant `1` |
| [`ignored-column-group`](#ignored-column-group) | Constant `2` |
| [`attribute-escapes`](#attribute-escapes) | Escape table for the `attribute` output context. |
| [`html-escape-escapes`](#html-escape-escapes) | Escape table for the `html-escape` output context. |
| [`literal-escapes`](#literal-escapes) | Escape table for the `literal` output context. |
| [`verbatim-escapes`](#verbatim-escapes) | Escape table for the `verbatim` output context. |
| [`with-start-tag`](#with-start-tag) | Bind the information derived from the element's start tag for use while emitting the element. |
| [`column-element?`](#column-element) | Recognize an HTML `col` element when emitting table columns. |
| [`emit-attribute!`](#emit-attribute) | Write an attribute with the spelling appropriate to its namespace and an escaped value. |
| [`emit-element-children!`](#emit-element-children) | Emit child nodes in the context established by the enclosing element. |
| [`emit-element-end-tag!`](#emit-element-end-tag) | Write the closing tag when the element's serialization requires one. |
| [`emit-html!`](#emit-html) | Serialize a document, node or fragment into the emitter's output buffer. |
| [`emit-html-string!`](#emit-html-string) | Escape a string and reject characters that cannot round-trip. |
| [`emit-node!`](#emit-node) | Emit one node in its parent's parsing context. |
| [`emit-tag-name!`](#emit-tag-name) | Write the tag name with the requested case treatment. |
| [`html-escape-string`](#html-escape-string) | Return a string with HTML special characters escaped for output. |
| [`make-html-emitter`](#make-html-emitter) | Create an HTML emitter for an output buffer and scripting mode. |
| [`start-tag-info`](#start-tag-info) | Checks the start tag without writing it. |

See also [HTML](../html.md).

## Reference

### Types and templates

#### HTMLEmitter

```scheme def
(defstruct HTMLEmitter
  ((out        :- basic-output-buffer)
   (scripting? :- :boolean)  ; noscript content is raw text
   (noscript   :- :fixnum)   ; open noscript elements, when not scripting?
   (ended?     :- :boolean)  ; a plaintext element was written: nothing may follow
   (ignored    :- :fixnum)   ; ignored-*: where the tree builder ignores start tags
   (html-read? :- :boolean)  ; foreign elements here are read as HTML in an HTML context
   (attributes :- :vector))  ; the start tag's attributes (collect-attributes!)
  final: #t)
```

Keeps the output buffer and the parsing assumptions used to check that emitted
HTML reads back correctly.

### Constants

The emitter tracks when the HTML tree builder would ignore an opening tag.

#### ignored-none

```scheme def
(defconst ignored-none 0)
```

No special restriction on start tags applies at this position.

#### ignored-frameset

```scheme def
(defconst ignored-frameset 1)
```

Mark a position in or after a frameset, where most start tags are ignored.

#### ignored-column-group

```scheme def
(defconst ignored-column-group 2)
```

Mark a template in column group mode, where only `col` and `template` start tags are accepted.

#### attribute-escapes

```scheme def
attribute-escapes
```

Escape table for the `attribute` output context.

#### html-escape-escapes

```scheme def
html-escape-escapes
```

Escape table for the `html-escape` output context.

#### literal-escapes

```scheme def
(def literal-escapes (make-html-escape-table '() escape-invalid))
```

Escape table for the `literal` output context.

#### verbatim-escapes

```scheme def
(def verbatim-escapes (make-html-escape-table '() escape-none))
```

Escape table for the `verbatim` output context.

### Macros

#### with-start-tag

```scheme def
(with-start-tag (h el context) (out name local ns kids class inner) body ...)
```

Bind the information derived from the element's start tag for use while emitting
the element.

### Procedures

#### column-element?

```scheme def
(def (column-element? (node :- XML))
  => :boolean)
```

Recognize an HTML `col` element when emitting table columns.

#### emit-attribute!

```scheme def
(def (emit-attribute! (out   :- basic-output-buffer)
                      (ns    :- :fixnum)
                      (uri   :- :string)
                      (name  :- XMLName)
                      (value :? :string))
  => :void)
```

Write an attribute with the spelling appropriate to its namespace and an escaped
value.

#### emit-element-children!

```scheme def
(def (emit-element-children! (h               :- HTMLEmitter)
                             (out             :- basic-output-buffer)
                             (name            :- XMLName)
                             (local           :- :string)
                             (ns              :- :fixnum)
                             (kids            :- List)
                             (class           :- :fixnum)
                             (context         :- :fixnum)
                             (inner           :- :fixnum)
                             (count-noscript? :- :boolean))
  => :void)
```

Emit child nodes in the context established by the enclosing element.

#### emit-element-end-tag!

```scheme def
(def (emit-element-end-tag! (h     :- HTMLEmitter)
                            (out   :- basic-output-buffer)
                            (local :- :string)
                            (ns    :- :fixnum)
                            (class :- :fixnum))
  => :void)
```

Write the closing tag when the element's serialization requires one.

#### emit-html!

```scheme def
(def (emit-html! (h    :- HTMLEmitter)
                 (node :- :t))
  => :void)
```

Serialize a document, node or fragment into the emitter's output buffer.

#### emit-html-string!

```scheme def
(def (emit-html-string! (out   :- basic-output-buffer)
                        (str   :- :string)
                        (table :- :u8vector))
  => :void)
```

Encode a string into the buffer using the supplied escape table and reject
characters that cannot round-trip.

#### emit-node!

```scheme def
(def (emit-node! (h       :- HTMLEmitter)
                 (node    :- XML)
                 (context :- :fixnum))
  => :void)
```

Emit one node in its parent's parsing context.

#### emit-tag-name!

```scheme def
(def (emit-tag-name! (out    :- basic-output-buffer)
                     (str    :- :string)
                     (upper? :- :boolean))
  => :void)
```

Write the tag name with the requested case treatment.

#### html-escape-string

```scheme def
(def (html-escape-string (str :- :string))
  => :string)
```

Return a string with HTML special characters escaped for output.

#### make-html-emitter

```scheme def
(def (make-html-emitter (out        :- basic-output-buffer)
                        (scripting? :- :boolean))
  => HTMLEmitter)
```

Create an emitter for the supplied output buffer and scripting mode, which affects
how `noscript` content is read.

#### start-tag-info

```scheme def
(def (start-tag-info (h       :- HTMLEmitter)
                     (el      :- XMLElement)
                     (context :- :fixnum))
  => (Values :fixnum :fixnum))
```

Checks the start tag without writing it. Returns the element’s class code
and the context code to use when emitting its children.

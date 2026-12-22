# XML

Read an XML document into a tree of typed nodes, inspect element names
and attributes, and write the tree back as XML. An `XMLName` keeps the
local name, namespace URI and prefix separately.

A consumer can change a particular attribute while leaving the surrounding
elements and text intact. For documents containing both prose and elements,
preserve the order of the children during the walk.

```scheme
(import :std/text/markup/xml)
```

## Migration notes {#differences-from-the-sxml-api}

When moving from SXML to typed XML trees, account for the following changes.

- Trees are typed structs instead of lists, and names carry their namespace URI instead of being `uri:local` symbols; there is no `namespaces:` option.
- `read-xml` checks well-formedness (content after the root element, `--` in comments, names, character references, ...), decodes byte input as UTF-8 instead of ISO-8859-1, and does not return the XML declaration as a processing instruction.
- There is no indenting printer and no SXPath; walk trees with dotted access or the accessors.

The SXML implementation remains available, deprecated, as `:std/text/markup/sxml`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`XMLDocument`](#xmldocument), [`XMLName`](#nodes), [`XMLElement`](#nodes), [`XMLAttribute`](#nodes), [`XMLText`](#nodes), [`XMLComment`](#nodes), [`XMLPI`](#nodes), [`XMLCData`](#nodes), [`XMLDoctype`](#nodes), [`XMLParseError`](#nodes) | Represent XML nodes. |
| [`read-xml`](#read-xml) | Read a document. |
| [`write-xml`](#write-xml) | Serialize XML. |

## Reference

### Types and templates

#### XMLDocument

```scheme def
(defstruct (XMLDocument XML)
  ((prolog  :- (List XMLMisc))
   (root    :- XMLElement)
   (epilog  :- (List XMLMisc))
   (doctype :? XMLDoctype))
  constructor: :init!
  final: #t)
```

Represents a complete XML document with its document element and surrounding
markup.

##### Nodes

```scheme def
(defstruct (XMLAttribute XML)
  ((name  :- XMLName)
   (value :- :string))
  constructor: :init!
  final: #t)
(defstruct (XMLCData XML)
  ((data :- :string))
  constructor: :init!
  final: #t)
(defstruct (XMLComment XML)
  ((data :- :string))
  constructor: :init!
  final: #t)
(defstruct (XMLDoctype XML)
  ((name      :- :string)
   (public-id :? :string)
   (system-id :? :string))
  constructor: :init!
  final: #t)
(defstruct (XMLElement XML)
  ((name       :- XMLName)
   (attributes :- (List XMLAttribute))
   (children   :- (List XML)))
  constructor: :init!
  final: #t)
(defstruct (XMLName XML)
  ((local  :- :string)
   (uri    :- :string)
   (prefix :- :string))
  constructor: :init!
  final: #t)
(defstruct (XMLPI XML)
  ((target :- :string)
   (data   :- :string))
  constructor: :init!
  final: #t)
(defstruct (XMLText XML)
  ((data :- :string))
  constructor: :init!
  final: #t)
```

The node types are final structs derived from `XML`, an empty struct that only roots them: `XML?` is true of all of them and of the HTML node types ([HTML](html.md)), but what an element may hold is decided by `xml-node?`, not by `XML?`. Their slots are typed, so a binding of a known node type reads them with dotted access, nested ones included; the generated accessors (`XMLName-local` and the like) are procedures for the same slots.

```scheme
(import :std/text/markup/xml)

(using (doc (read-xml "<!DOCTYPE r SYSTEM 'r.dtd'><r xmlns='urn:x'/>") :- XMLDocument)
  (using (doctype doc.doctype :? XMLDoctype) ; #f without a DOCTYPE
    [doc.root.name.local doc.root.name.uri
     (and doctype doctype.system-id) (and doctype doctype.public-id)]))
;; => ("r" "urn:x" "r.dtd" #f)
```

Nodes are immutable values. After a node is constructed, neither its slots, nor the lists it holds (attributes, children, prolog, epilog, document children), nor the strings reachable from it may be modified, by any thread, including Writer sinks running during a write; nodes may be shared. Modifying a node, its lists or its strings is an error with undefined behaviour. Strings passed to TAL output follow the same rule for the duration of the call.

A node is constructed by applying its type, as in `(XMLName local uri prefix)`, which checks the conditions listed here and raises `ContractViolation` when they do not hold. Each `make-xml-` factory below is its type's constructor, the same procedure as applying the type: `(make-xml-text data)` is `(XMLText data)`, with the same checks and defaults. The HTML factories `make-html-element`, `make-html-attribute` and `make-html-foreign-attribute` are not constructors of the XML types: they check the HTML rules instead ([HTML](html.md#nodes)).

What every reader and writer relies on is that slots hold values of their declared types. The conditions below hold for the trees built by applying the XML types and by `read-xml`. Trees built under the HTML rules (`read-html`, the HTML factories, TAL, Djot) are made of the same structs without those conditions, so neither writer trusts them: `write-xml` checks names, comments and namespace declarations as it writes ([write-xml](#write-xml)), and `write-html` checks what HTML cannot represent ([HTML](html.md#write-html)).

```scheme
(make-xml-name local (uri "") (prefix "")) -> XMLName
(make-xml-attribute name value) -> XMLAttribute
(make-xml-element name attributes children) -> XMLElement
(make-xml-text data) -> XMLText
(make-xml-cdata data) -> XMLCData
(make-xml-comment data) -> XMLComment
(make-xml-pi target data) -> XMLPI
(make-xml-doctype name (public-id #f) (system-id #f)) -> XMLDoctype
(make-xml-document prolog root epilog (doctype #f)) -> XMLDocument
```

- `XMLName`: `local`, a namespace `uri` (`""` for none) and a `prefix` (`""` for none). A prefix needs a namespace; the XML namespace takes the prefix `xml`; names in `xmlns-namespace-uri` only name namespace declarations.
- `(xml-name=? a b)`: same local name and namespace, whatever the prefixes (`equal?` compares prefixes too).
- `XMLAttribute`: a `name` and a string `value`; namespace declarations are attributes named in `xmlns-namespace-uri`.
- `XMLElement`: a `name`, a list of `attributes` with distinct names in document order, and a list of `children` (`xml-node?` values).
- `(xml-element-attribute-value el local (uri ""))`: the value of the attribute named `local` in namespace `uri`, or `#f`.
- `XMLText`, `XMLCData`, `XMLComment`: string `data`. CDATA data cannot contain `]]>`; comment data cannot contain `--` or end with `-`.
- `XMLPI`: an NCName `target` other than `xml` in any ASCII case, and `data` without `?>` that does not start with whitespace.
- `XMLDoctype`: a QName `name` and the `public-id` and `system-id`, each `#f` when absent, without an internal subset. A public identifier requires a system identifier.
- `XMLDocument`: the comments and processing instructions before (`prolog`) and after (`epilog`) the `root` element, and the `doctype` or `#f`.
- `(xml-node? x)`: an element, text, CDATA section, comment or processing instruction: what an element may hold. Names, attributes, doctypes and documents are not.
- `xml-namespace-uri`, `xmlns-namespace-uri`: the reserved namespace URIs.

### Procedures

#### read-xml

```scheme def
(def (read-xml (source                         : :t)
               keep-space?:    (keep-space?    : :boolean := #f)
               keep-comments?: (keep-comments? : :boolean := #f))
  => XMLDocument)
```

Parses a document from a u8vector, a string, an input port or a Reader.

- A u8vector is UTF-8, or US-ASCII or ISO-8859-1 when its XML declaration says so. A UTF-8 byte order mark admits only a UTF-8 or US-ASCII declaration; UTF-16 raises "unsupported encoding (UTF-16)".
- Ports and Readers are read to end of input from their current position. Byte ports supply bytes directly unless a previous `peek-char` or `read-char` left decoded characters buffered. In that case the reader continues in text mode through EOF and encodes the characters as UTF-8.
- The XML declaration's version is 1.0 or another 1.x version, read as 1.0, and its encoding name must be well formed for string input too, where it is otherwise ignored.
- CDATA sections become text. Whitespace-only text is dropped unless `keep-space?`; comments are dropped, and the text around them merged, unless `keep-comments?`.
- The DOCTYPE is kept without its internal subset, whose declarations are not processed. Only the predefined entities and character references are expanded: a reference to any other entity raises "invalid reference", even when the internal subset declares it.

Raises `XMLParseError` (an IOError; `xml-parse-error?`) at the first well-formedness or namespace error; at end of input it is also a `PrematureEndOfInput`.
- `XMLParseError-offset` is the byte offset for byte input, even when ISO-8859-1 is decoded, and the character index for string input.
- A lone surrogate in a string (Gambit's port decoders return them for encoded surrogates) is a character XML does not allow.
- Two errors are found before the document is parsed, so they are reported ahead of any earlier error: a lone surrogate in a string, and a non-ASCII byte anywhere after the XML declaration of a document declared US-ASCII.

#### write-xml

```scheme def
(def (write-xml (node :~ xml-writable? :- XML)
                (sink :  :t := (current-output-port)))
  => :void)
(def (xml->string (node :~ xml-writable? :- XML))
  => :string)
(def (xml->u8vector (node :~ xml-writable? :- XML))
  => :u8vector)
```

Writes a document or any node as UTF-8 to a Writer or BufferedWriter, a byte port, or a character port.

- Text and attribute values are escaped so that `read-xml` returns them unchanged. CR in CDATA sections, comments, processing instruction data and DOCTYPE identifiers is written as is and reads back as LF.
- The `xmlns` declarations names need are added, and the XML namespace is written with the prefix `xml`; no XML declaration is written.

Raises ContractViolation for:
- a character XML cannot represent;
- a comment with `--` or a final `-`;
- a namespace declaration Namespaces in XML forbids, which trees read by `read-html` can hold, including an attribute named `xmlns` in no namespace (`read-html` makes one from `<html xmlns="…">`), which would read back as a declaration;
- an element whose own `xmlns` declaration contradicts its name's namespace (`read-html` keeps `<svg xmlns="urn:x">`);
- a name that is not an NCName.

It does not check the other conditions of [Nodes](#nodes), such as the data of CDATA sections and processing instructions or distinct attribute names, which a tree may break when built under the HTML rules. When the writer raises, a port sink receives nothing, but a Writer sink may already have received part of the output.

# XML nodes

The XML node hierarchy distinguishes documents, elements, attributes and the
different kinds of text in a document. Inspect the node type before
accessing fields specific to an element.

Mixed content is a sequence. In a paragraph containing an emphasized word, the
text before the word, the element and the text after it are three children in
document order.

```scheme
(import :std/text/markup/xml/node)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`XML`](#xml) | Common base for XML tree objects shared by the reader and writer. |
| [`XMLAttribute`](#xmlattribute) | Represent XML nodes. |
| [`XMLCData`](#xmlcdata) | Represent XML nodes. |
| [`XMLComment`](#xmlcomment) | Represent XML nodes. |
| [`XMLDoctype`](#xmldoctype) | Represent XML nodes. |
| [`XMLDocument`](#xmldocument) | Represent XML nodes. |
| [`XMLElement`](#xmlelement) | Represent XML nodes. |
| [`XMLName`](#xmlname) | Represent XML nodes. |
| [`XMLPI`](#xmlpi) | Represent XML nodes. |
| [`XMLText`](#xmltext) | Represent XML nodes. |
| [`name-char`](#name-char) | Constant `1` |
| [`name-high`](#name-high) | Constant `4` |
| [`name-other`](#name-other) | Constant `0` |
| [`name-start`](#name-start) | Constant `2` |
| [`pairwise-attribute-limit`](#pairwise-attribute-limit) | Constant `16` |
| [`xml-namespace-uri`](#xml-namespace-uri) | Constant `"http://www.w3.org/XML/1998/namespace"` |
| [`xmlns-namespace-uri`](#xmlns-namespace-uri) | Constant `"http://www.w3.org/2000/xmlns/"` |
| [`name-class`](#name-class) | Byte classification table for the start and continuation of XML names. |
| [`pairwise-duplicate`](#pairwise-duplicate) | Expand a nested scan for two items satisfying the supplied equality test. |
| [`string-same?`](#string-same) | Compare the contents of two strings for an exact match. |
| [`unchecked-node`](#unchecked-node) | Construct an XML node from fields that have already been checked. |
| [`find-duplicate`](#find-duplicate) | Find a repeated item using pairwise comparison for small lists and ordering for larger lists. |
| [`namespace-binding-error`](#namespace-binding-error) | Check whether a prefix is bound to an admissible namespace URI. |
| [`namespace-declaration-error`](#namespace-declaration-error) | Check a namespace declaration for conflicts with the namespace rules. |
| [`pubid-code?`](#pubid-code) | Recognize a code point permitted in an XML public identifier. |
| [`system-literal-string?`](#system-literal-string) | Check whether a system identifier can be enclosed in a valid XML literal. |
| [`xml-comment-data?`](#xml-comment-data) | Test whether text can appear inside an XML comment, excluding doubled hyphens and a trailing hyphen. |
| [`xml-name-code?`](#xml-name-code) | Recognize a code point permitted after the first character of an XML name. |
| [`xml-name-start-code?`](#xml-name-start-code) | Recognize a code point that may begin an XML name. |
| [`xml-name<?`](#xml-name) | Compare local names first and break ties with the namespace URI. |
| [`xml-name=?`](#xml-name-p) | Test whether two names denote the same expanded XML name. |
| [`xml-node?`](#xml-node) | Recognize element, text, processing instruction, comment and CDATA nodes. |
| [`xml-space?`](#xml-space) | Test for the XML whitespace codes for space, tab, carriage return and line feed. |

See also [XML](../xml.md).

## Reference

### Types and templates

#### XML

```scheme def
(defstruct XML ())
```

Common base for XML tree objects shared by the reader and writer.

#### XMLAttribute

```scheme def
(defstruct (XMLAttribute XML)
  ((name  :- XMLName)
   (value :- :string))
  constructor: :init!
  final: #t)
```

See [`XMLAttribute`](../xml.md#nodes) in the XML reference.

#### XMLCData

```scheme def
(defstruct (XMLCData XML)
  ((data :- :string))
  constructor: :init!
  final: #t)
```

See [`XMLCData`](../xml.md#nodes) in the XML reference.

#### XMLComment

```scheme def
(defstruct (XMLComment XML)
  ((data :- :string))
  constructor: :init!
  final: #t)
```

See [`XMLComment`](../xml.md#nodes) in the XML reference.

#### XMLDoctype

```scheme def
(defstruct (XMLDoctype XML)
  ((name      :- :string)
   (public-id :? :string)
   (system-id :? :string))
  constructor: :init!
  final: #t)
```

See [`XMLDoctype`](../xml.md#nodes) in the XML reference.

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

See [`XMLDocument`](../xml.md#xmldocument) in the XML reference.

#### XMLElement

```scheme def
(defstruct (XMLElement XML)
  ((name       :- XMLName)
   (attributes :- (List XMLAttribute))
   (children   :- (List XML)))
  constructor: :init!
  final: #t)
```

See [`XMLElement`](../xml.md#nodes) in the XML reference.

#### XMLName

```scheme def
(defstruct (XMLName XML)
  ((local  :- :string)
   (uri    :- :string)
   (prefix :- :string))
  constructor: :init!
  final: #t)
```

See [`XMLName`](../xml.md#nodes) in the XML reference.

#### XMLPI

```scheme def
(defstruct (XMLPI XML)
  ((target :- :string)
   (data   :- :string))
  constructor: :init!
  final: #t)
```

See [`XMLPI`](../xml.md#nodes) in the XML reference.

#### XMLText

```scheme def
(defstruct (XMLText XML)
  ((data :- :string))
  constructor: :init!
  final: #t)
```

See [`XMLText`](../xml.md#nodes) in the XML reference.

### Constants

#### name-char

```scheme def
(defconst name-char 1)
```

An ASCII digit, dot or hyphen can continue an XML name.

#### name-high

```scheme def
(defconst name-high 4)
```

Check a non-ASCII character against the XML name ranges.

#### name-other

```scheme def
(defconst name-other 0)
```

Reject this byte in an XML name.

#### name-start

```scheme def
(defconst name-start 2)
```

An ASCII letter or underscore can begin a name.

#### pairwise-attribute-limit

```scheme def
(defconst pairwise-attribute-limit 16)
```

Compare attribute names in pairs up to this count. Larger sets use sorting to find duplicates.

#### xml-namespace-uri

```scheme def
(def xml-namespace-uri "http://www.w3.org/XML/1998/namespace")
```

The namespace URI reserved for the `xml` prefix.

#### xmlns-namespace-uri

```scheme def
(def xmlns-namespace-uri "http://www.w3.org/2000/xmlns/")
```

The namespace URI for namespace declarations.

#### name-class

```scheme def
name-class
```

Byte classification table for the start and continuation of XML names.

### Macros

#### pairwise-duplicate

```scheme def
(pairwise-duplicate (p start more? next item) (earlier later same?))
```

Expand a nested scan for two items satisfying the supplied equality test.

#### string-same?

```scheme def
(string-same? a b)
```

Compare the contents of two strings for an exact match.

#### unchecked-node

```scheme def
(unchecked-node type field ...)
```

Construct an XML node from fields that have already been checked.

### Procedures

#### find-duplicate

```scheme def
(def (find-duplicate (items :- List)
                     (less? :- :procedure)
                     (same? :- :procedure))
  => :t)
```

Find a repeated item using pairwise comparison for small lists and ordering for
larger lists.

#### namespace-binding-error

```scheme def
(def (namespace-binding-error (prefix :? :string)
                              (uri    :- :string))
  => (Maybe :string))
```

Check whether a prefix is bound to an admissible namespace URI.

#### namespace-declaration-error

```scheme def
(def (namespace-declaration-error (uri    :- :string)
                                  (local  :- :string)
                                  (prefix :- :string)
                                  (value  :- :string))
  => (Maybe :string))
```

Check a namespace declaration for conflicts with the namespace rules.

#### pubid-code?

```scheme def
(def (pubid-code? (c :- :fixnum))
  => :boolean)
```

Recognize a code point permitted in an XML public identifier.

#### system-literal-string?

```scheme def
(def (system-literal-string? (str :- :string))
  => :boolean)
```

Check whether a system identifier can be enclosed in a valid XML literal.

#### xml-comment-data?

```scheme def
(def (xml-comment-data? (data :- :string))
  => :boolean)
```

Test whether text can appear inside an XML comment, excluding doubled hyphens and
a trailing hyphen.

#### xml-name-code?

```scheme def
(def (xml-name-code? (c :- :fixnum))
  => :boolean)
```

Recognize a code point permitted after the first character of an XML name.

#### xml-name-start-code?

```scheme def
(def (xml-name-start-code? (c :- :fixnum))
  => :boolean)
```

Recognize a code point that may begin an XML name.

#### xml-name<?

```scheme def
(def (xml-name<? (a :- XMLName)
                 (b :- XMLName))
  => :boolean)
```

Compare local names first and break ties with the namespace URI. Prefixes do not
participate in the ordering.

#### xml-name=? {#xml-name-p}

```scheme def
(def (xml-name=? (a : XMLName)
                 (b : XMLName))
  => :boolean)
```

Test whether two names denote the same expanded XML name.

#### xml-node?

```scheme def
(def (xml-node? (x : :t))
  => :boolean)
```

Recognize element, text, processing instruction, comment and CDATA nodes.

#### xml-space?

```scheme def
(definline (xml-space? (x :- :fixnum))
  => :boolean)
```

Test for the XML whitespace codes for space, tab, carriage return and line feed.

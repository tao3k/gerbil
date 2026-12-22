# Scanning XML

The scanner consumes prepared input and recognizes XML syntax. Malformed
input is reported as an XML parse error.

A scanner diagnostic refers to the source spelling. For example, a character
reference occupies several source bytes even if it becomes a single character
in the resulting text node.

```scheme
(import :std/text/markup/xml/scanner)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`XMLParseError`](#xmlparseerror) | Represent XML nodes. |
| [`scan-xml-document`](#scan-xml-document) | Scan a prepared input buffer into an XML document, reporting malformed input at its source position. |
| [`string->xml-scan-input`](#string-xml-scan-input) | Encode a string for the XML scanner, checking that the input can be represented as XML. |
| [`xml-parse-error?`](#xml-parse-error) | Test whether an exception reports malformed XML input. |

See also [XML](../xml.md).

## Reference

### Types and templates

#### XMLParseError

```scheme def
(deferror-class (XMLParseError IOError) (offset))
```

See [`XMLParseError`](../xml.md#nodes) in the XML reference.

### Procedures

#### scan-xml-document

```scheme def
(def (scan-xml-document (buf            :- :u8vector)
                        (end            :- :fixnum)
                        (decoded?       :- :boolean)
                        (keep-space?    :- :boolean)
                        (keep-comments? :- :boolean))
  => XMLDocument)
```

Scan a prepared input buffer into an XML document, reporting malformed input at
its source position.

#### string->xml-scan-input

```scheme def
(def (string->xml-scan-input (str :- :string))
  => :u8vector)
```

Encode a string for the XML scanner, checking that the input can be represented as
XML.

#### xml-parse-error?

```scheme def
(xml-parse-error? value)
```

Test whether an exception reports malformed XML input.

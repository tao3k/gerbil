# Scanning HTML input

The scanner turns the input buffer into tokens and reports lexical errors.
The tree builder supplies the context in which the next token will be
interpreted.

Inspect the scanner output when an attribute value or an entity looks wrong.
If the tokens are correct but a node has an unexpected parent, follow the
[tree builder](builder.md) instead.

```scheme
(import :std/text/markup/html/scanner)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`HTMLParseError`](#htmlparseerror) | Represent HTML nodes. |
| [`HTMLTokenizer`](#htmltokenizer) | Holds the scan buffer, tokenizer state, interned names and fields of the current token. |
| [`html-token-eof`](#html-token-eof) | Constant `0` |
| [`html-token-characters`](#html-token-characters) | Constant `1` |
| [`html-token-null-character`](#html-token-null-character) | Constant `2` |
| [`html-token-start-tag`](#html-token-start-tag) | Constant `3` |
| [`html-token-end-tag`](#html-token-end-tag) | Constant `4` |
| [`html-token-comment`](#html-token-comment) | Constant `5` |
| [`html-token-doctype`](#html-token-doctype) | Constant `6` |
| [`html-token-pi`](#html-token-pi) | Constant `7` |
| [`html-token-attribute-list`](#html-token-attribute-list) | Construct attributes from token names and values. |
| [`html-atom-name`](#html-atom-name) | Recover the name string associated with an atom in this tokenizer. |
| [`html-font-breakout-token?`](#html-font-breakout-token) | Check whether the current `font` token has attributes that force a return from foreign content to HTML. |
| [`html-input-offset`](#html-input-offset) | Map a byte position in the scan buffer back to an offset in the caller's input. |
| [`html-parse-error?`](#html-parse-error) | Test whether an exception reports a failure while parsing HTML. |
| [`html-token-text`](#html-token-text) | Decode the byte span of the current character token into a string. |
| [`html-tokenizer-intern`](#html-tokenizer-intern) | Return a numeric atom for a name, recording it in the tokenizer on first use. |
| [`html-tokenizer-next!`](#html-tokenizer-next) | Scan the next token, update the tokenizer fields and return the numeric token kind. |
| [`html-tokenizer-offset`](#html-tokenizer-offset) | Return the byte position in the scan buffer where scanning will resume. |
| [`scan-input->html-tokenizer`](#scan-input-html-tokenizer) | Initialize tokenizer state over the prepared byte range and retain its input offset mapping. |

See also [HTML](../html.md).

## Reference

### Types and templates

#### HTMLParseError

```scheme def
(deferror-class (HTMLParseError IOError) (offset))
```

See [`HTMLParseError`](../html.md#nodes) in the HTML reference.

#### HTMLTokenizer

```scheme def
(defstruct HTMLTokenizer
  ((buf             :- :u8vector)
   (end             :- :fixnum)
   (mapped?         :- :boolean)  ; buf was encoded from a string: offsets count characters
   (i               :- :fixnum)   ; next input index
   (start           :- :fixnum)   ; input index where the current token starts
   (state           :- :fixnum)   ; state the next token starts in
   (last-start-tag  :- :fixnum)   ; atom of the last start tag emitted, or 0
   (cdata?          :- :boolean)  ; <![CDATA[ opens a CDATA section (foreign content)
   (kind            :- :fixnum)   ; kind of the current token
   (scratch         :- memory-output-buffer) ; text rewritten for references, CR and NUL
   (text-bytes      :- :u8vector)
   (text-start      :- :fixnum)
   (text-end        :- :fixnum)
   (text-chars      :- :fixnum)
   (tag             :- :fixnum)
   (self-closing?   :- :boolean)
   (attributes      :- :vector)
   (attribute-count :- :fixnum)
   (data            :- :string)
   (target          :- :string)
   (doctype-name    :? :string)
   (public-id       :? :string)
   (system-id       :? :string)
   (force-quirks?   :- :boolean)
   (atom            :- :fixnum)   ; result register of name scans
   (value           :- :string)   ; result register of attribute value scans
   (reference       :- :fixnum)   ; result register of match-reference
   (names           :- :vector)   ; HTMLNameEntry table (open addressing)
   (name-count      :- :fixnum)   ; names interned in this tokenizer
   (atom-names      :- :vector)   ; name of atom known-atom-count + 1 + k at k
   (overflow        :? HTMLAtomTree)    ; names past max-probes, or #f
   (seen            :- :vector)   ; atom -> serial of the last tag with that attribute
   (serial          :- :fixnum))  ; serial of the current tag
  final: #t)
```

Holds the scan buffer, tokenizer state, interned names and fields of the current
token. Read those fields before advancing.

### Constants

The tokenizer reports one of these kinds for each token.

#### html-token-eof

```scheme def
(defconst html-token-eof 0)
```

The scanner has reached the end of the input.

#### html-token-characters

```scheme def
(defconst html-token-characters 1)
```

A run of character data, available through `html-token-text`.

#### html-token-null-character

```scheme def
(defconst html-token-null-character 2)
```

A single U+0000 character in data or CDATA.

#### html-token-start-tag

```scheme def
(defconst html-token-start-tag 3)
```

An opening tag and its attributes.

#### html-token-end-tag

```scheme def
(defconst html-token-end-tag 4)
```

A closing tag.

#### html-token-comment

```scheme def
(defconst html-token-comment 5)
```

A comment token.

#### html-token-doctype

```scheme def
(defconst html-token-doctype 6)
```

A document type declaration.

#### html-token-pi

```scheme def
(defconst html-token-pi 7)
```

A processing instruction.

### Macros

#### html-token-attribute-list

```scheme def
(html-token-attribute-list tz (atom value) make)
```

Collect the current attributes by applying the supplied construction expression to
each name atom and value.

### Procedures

#### html-atom-name

```scheme def
(def (html-atom-name (tz   :- HTMLTokenizer)
                     (atom :- :fixnum))
  => (:- :string))
```

Recover the name string associated with an atom in this tokenizer.

#### html-font-breakout-token?

```scheme def
(def (html-font-breakout-token? (tz :- HTMLTokenizer))
  => :boolean)
```

Check whether the current `font` token has attributes that force a return from
foreign content to HTML.

#### html-input-offset

```scheme def
(def (html-input-offset (tz :- HTMLTokenizer)
                        (i  :- :fixnum))
  => :fixnum)
```

Map a byte position in the scan buffer back to an offset in the caller's input.

#### html-parse-error?

```scheme def
(html-parse-error? value)
```

Test whether an exception reports a failure while parsing HTML.

#### html-token-text

```scheme def
(def (html-token-text (tz :- HTMLTokenizer))
  => :string)
```

Decode the byte span of the current character token into a string.

#### html-tokenizer-intern

```scheme def
(def (html-tokenizer-intern (tz   :- HTMLTokenizer)
                            (name :- :string))
  => :fixnum)
```

Return a numeric atom for a name, recording it in the tokenizer on first use.

#### html-tokenizer-next!

```scheme def
(def (html-tokenizer-next! (tz :- HTMLTokenizer))
  => :fixnum)
```

Scan the next token, update the tokenizer fields and return the numeric token
kind.

#### html-tokenizer-offset

```scheme def
(def (html-tokenizer-offset (tz :- HTMLTokenizer))
  => :fixnum)
```

Return the byte position in the scan buffer where scanning will resume.

#### scan-input->html-tokenizer

```scheme def
(def (scan-input->html-tokenizer (buf     :- :u8vector)
                                 (start   :- :fixnum)
                                 (end     :- :fixnum)
                                 (mapped? :- :boolean))
  => HTMLTokenizer)
```

Initialize tokenizer state over the prepared byte range and retain its input
offset mapping.

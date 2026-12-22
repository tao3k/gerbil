# HTML token representation

The tokenizer records a token's kind, name and attributes before the tree
builder consumes it. These values describe the source token, which can
differ from the final element.

A start tag with several attributes is one token. Keeping those fields
together lets the tree builder decide where the element belongs before
constructing its node.

```scheme
(import :std/text/markup/html/tokenizer)
```

## Exports

| Binding | Description |
| --- | --- |
| [`html-token-attributes`](#html-token-attributes) | Collect the attributes of the current tag token. |
| [`html-token-data`](#html-token-data) | Return the data of a comment or processing instruction. |
| [`html-token-doctype-name`](#html-token-doctype-name) | Return the current doctype's name when present. |
| [`html-token-doctype-public-id`](#html-token-doctype-public-id) | Return the public identifier from the doctype token or `#f` if omitted. |
| [`html-token-doctype-system-id`](#html-token-doctype-system-id) | Return the system identifier from the doctype token or `#f` if omitted. |
| [`html-token-force-quirks?`](#html-token-force-quirks) | Test whether the doctype token directs the tree builder to enter quirks mode. |
| [`html-token-self-closing?`](#html-token-self-closing) | Test for the self-closing marker on the current tag. |
| [`html-token-tag-name`](#html-token-tag-name) | Return the name of the current start or end tag. |
| [`html-token-target`](#html-token-target) | Return the target of the current processing instruction. |
| [`html-token-text`](#html-token-text) | Decode the current character token as a string. |
| [`html-tokenizer-cdata-set!`](#html-tokenizer-cdata-set) | Set whether the tokenizer should recognize CDATA sections in the current context. |
| [`html-tokenizer-last-start-tag-set!`](#html-tokenizer-last-start-tag-set) | Record the start tag against which a possible end tag will be matched. |
| [`html-tokenizer-next!`](#html-tokenizer-next) | Advance to the next token and return its kind. |
| [`html-tokenizer-state-set!`](#html-tokenizer-state-set) | Select the state in which the next token will be scanned. |
| [`make-html-tokenizer`](#make-html-tokenizer) | Create a tokenizer for a string, byte vector, input port or reader. |
| [`source->html-tokenizer`](#source-html-tokenizer) | Create a tokenizer when the source is supported, returning `#f` for an unsupported source. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/text/markup/html/rules`](rules.md) | [`html-state-cdata`](rules.md#html-state-cdata), [`html-state-data`](rules.md#html-state-data), [`html-state-plaintext`](rules.md#html-state-plaintext), [`html-state-rawtext`](rules.md#html-state-rawtext), [`html-state-rcdata`](rules.md#html-state-rcdata), [`html-state-script-data`](rules.md#html-state-script-data) |
| [`:std/text/markup/html/scanner`](scanner.md) | [`html-parse-error?`](scanner.md#html-parse-error), [`html-token-characters`](scanner.md#html-token-characters), [`html-token-comment`](scanner.md#html-token-comment), [`html-token-doctype`](scanner.md#html-token-doctype), [`html-token-end-tag`](scanner.md#html-token-end-tag), [`html-token-eof`](scanner.md#html-token-eof), [`html-token-null-character`](scanner.md#html-token-null-character), [`html-token-pi`](scanner.md#html-token-pi), [`html-token-start-tag`](scanner.md#html-token-start-tag) |
| [`:std/text/markup/html/scanner`](scanner.md) | [`HTMLParseError`](scanner.md#htmlparseerror), [`HTMLTokenizer`](scanner.md#htmltokenizer) |

See also [HTML](../html.md).

## Reference

### Procedures

#### html-token-attributes

```scheme def
(def (html-token-attributes (tz : HTMLTokenizer))
  => List)
```

Collect the attributes of the current tag token.

#### html-token-data

```scheme def
(def (html-token-data (tz : HTMLTokenizer))
  => :string)
```

Return the data of a comment or processing instruction.

#### html-token-doctype-name

```scheme def
(def (html-token-doctype-name (tz : HTMLTokenizer))
  => (Maybe :string))
```

Return the current doctype's name when present.

#### html-token-doctype-public-id

```scheme def
(def (html-token-doctype-public-id (tz : HTMLTokenizer))
  => (Maybe :string))
```

Return the public identifier from the doctype token or `#f` if omitted.

#### html-token-doctype-system-id

```scheme def
(def (html-token-doctype-system-id (tz : HTMLTokenizer))
  => (Maybe :string))
```

Return the system identifier from the doctype token or `#f` if omitted.

#### html-token-force-quirks?

```scheme def
(def (html-token-force-quirks? (tz : HTMLTokenizer))
  => :boolean)
```

Test whether the doctype token directs the tree builder to enter quirks mode.

#### html-token-self-closing?

```scheme def
(def (html-token-self-closing? (tz : HTMLTokenizer))
  => :boolean)
```

Test for the self-closing marker on the current tag.

#### html-token-tag-name

```scheme def
(def (html-token-tag-name (tz : HTMLTokenizer))
  => :string)
```

Return the name of the current start or end tag.

#### html-token-target

```scheme def
(def (html-token-target (tz : HTMLTokenizer))
  => :string)
```

Return the target of the current processing instruction.

#### html-token-text

```scheme def
(def (html-token-text (tz : HTMLTokenizer))
  => :string)
```

Decode the current character token as a string.

#### html-tokenizer-cdata-set!

```scheme def
(def (html-tokenizer-cdata-set! (tz     : HTMLTokenizer)
                                (cdata? : :boolean))
  => :void)
```

Set whether the tokenizer should recognize CDATA sections in the current context.

#### html-tokenizer-last-start-tag-set!

```scheme def
(def (html-tokenizer-last-start-tag-set! (tz   : HTMLTokenizer)
                                         (name :? :string))
  => :void)
```

Record the start tag against which a possible end tag will be matched.

#### html-tokenizer-next!

```scheme def
(def (html-tokenizer-next! (tz : HTMLTokenizer))
  => :fixnum)
```

Advance to the next token and return its kind. Inspect the associated fields
before calling again.

#### html-tokenizer-state-set!

```scheme def
(def (html-tokenizer-state-set! (tz    : HTMLTokenizer)
                                (state : :fixnum))
  => :void)
```

Select the state in which the next token will be scanned.

#### make-html-tokenizer

```scheme def
(def (make-html-tokenizer (source : :t))
  => HTMLTokenizer)
```

Create a tokenizer for a string, byte vector, input port or reader. Unsupported
sources raise an argument error.

#### source->html-tokenizer

```scheme def
(def (source->html-tokenizer (source : :t))
  => (Maybe HTMLTokenizer))
```

Create a tokenizer when the source is supported, returning `#f` for an unsupported
source.

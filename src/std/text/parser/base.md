# Tokens and source locations

A token carries a kind, a value and a source location. The wrapping
operations preserve the location when a parser turns a value into syntax.

Two occurrences of the same identifier can have identical values and different
locations. Keep the token until you know which occurrence a diagnostic should
point to.

```scheme
(import :std/text/parser/base)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`location`](#location) | Record a source span with its port, coordinates and offset. |
| [`ParseError`](#parseerror) | Report a failed parse and the offending token. |
| [`token`](#token) | Associates a token kind and its semantic value with a source location. |
| [`raise-parse-error`](#raise-parse-error) | Raise a parse error with the offending token so diagnostics can show its source position. |
| [`display-location`](#display-location) | Print a source position for a diagnostic on the given port. |
| [`location->source-location`](#location-source-location) | Convert a parser location into the source location representation used by the expander. |
| [`location-delta`](#location-delta) | Build a span that includes both endpoint tokens. |
| [`location-delta*`](#location-delta-binding) | Build a span up to, but excluding, the second token. |
| [`parse-error?`](#parse-error) | Recognize exceptions raised for invalid parser input. |
| [`token->syntax`](#token-syntax) | Wrap a token's kind and value in syntax at its source location. |
| [`unwrap-ast`](#unwrap-ast) | Extract the expression from an AST and return ordinary values unchanged. |
| [`wrap-ast`](#wrap-ast) | Attach a location to an expression that lacks an AST wrapper. |
| [`wrap-identity`](#wrap-identity) | Return the expression unchanged when the parser needs no source wrapper. |

See also [Language parsers](../parser.md).

## Reference

### Types and templates

#### location

```scheme def
(defstruct location (port line col off xoff) final: #t)
```

Records the source port, line, column, span length and absolute starting offset of
a token or expression.

#### ParseError

```scheme def
(deferror-class ParseError ())
```

Records a failed parse together with the offending token, whose location is used
when displaying the error.

#### token

```scheme def
(defstruct token (t e loc) final: #t)
```

Associates a token kind and its semantic value with a source location.

### Macros

#### raise-parse-error

```scheme def
(raise-parse-error where msg tok rest ...)
```

Raise a parse error with the offending token so diagnostics can show its source
position.

### Procedures

#### display-location

```scheme def
(def (display-location loc (port (current-output-port))))
```

Print a source position for a diagnostic on the given port.

#### location->source-location

```scheme def
(def (location->source-location loc))
```

Convert a parser location into the source location representation used by the
expander.

#### location-delta

```scheme def
(def (location-delta start end))
```

Build a span from the start of the first location through the end of the last,
including the last token.

#### location-delta* {#location-delta-binding}

```scheme def
(def (location-delta* start end))
```

Build a half-open span from the first location up to the start of the second,
excluding the last token.

#### parse-error?

```scheme def
(parse-error? value)
```

Recognize exceptions raised for invalid parser input.

#### token->syntax

```scheme def
(def (token->syntax tok))
```

Wrap the token kind and value as a two-element syntax form at the token's
location, passing other values through.

#### unwrap-ast

```scheme def
(def (unwrap-ast e))
```

Extract the expression from an AST and return ordinary values unchanged.

#### wrap-ast

```scheme def
(def (wrap-ast e loc))
```

Attach a source location to an expression unless it already has an AST wrapper or
the location is absent.

#### wrap-identity

```scheme def
(def (wrap-identity e loc))
```

Return the expression unchanged when the parser needs no source wrapper.

# Text processing

For structured documents, start with [markup languages](text/markup.md).
For a custom grammar, choose [parser combinators](text/parsec.md) or
the [parser generator](text/parser.md). The [encoding modules](encoding.md)
handle conversions between bytes and characters.

A filename filter may need only a [glob](text/glob.md). A log reader that
extracts fields can use [regular expression captures](text/pregexp.md). A
language with nested expressions deserves a grammar.

## Modules

| Import | Use it to |
| --- | --- |
| [`:std/text/glob`](text/glob.md) | Match names with glob patterns. |
| [`:std/text/pregexp`](text/pregexp.md) | Match and replace text with Perl-style regular expressions. |
| [`:std/text/include`](text/include.md) | Embed a text file in a module at expansion time. |
| [`:std/text/template`](text/template.md) | Interpolate values into string templates. |
| [`:std/text/parsec`](text/parsec.md) | Compose parsers from smaller parsers. |
| [`:std/text/parser/char-set`](text/parser/char-set.md) | Classify characters when writing a lexer. |
| [`:std/text/parser/ll1`](text/parser/ll1.md) | Build a predictive parser from a grammar. |

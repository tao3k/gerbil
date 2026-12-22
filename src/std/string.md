# Strings, symbols and paths

Gerbil string indices count characters. The size of an encoded buffer
is a separate quantity. Use `string-utf8-length` to compute it without
allocating the encoded bytes, and [`:std/encoding/utf8`](encoding/utf8.md)
to perform the conversion.

For names and labels, decide whether you need a value for comparison or text
for display. [Symbol comparisons](string/symbol.md) work on names directly.
[Stringer](string/stringer.md) gives application objects a printable form.

## Modules

| Import | Use it to |
| --- | --- |
| [`:std/string/misc`](string/misc.md) | Search, split and transform strings. |
| [`:std/string/utf8`](string/utf8.md) | Count the bytes needed for a character, string or substring. |
| [`:std/string/stringer`](string/stringer.md) | Give a type a textual representation with the Stringer interface. |
| [`:std/string/symbol`](string/symbol.md) | Compare symbols and keywords and define symbolic names. |
| [`:std/string/path`](string/path.md) | Construct and manipulate file paths. |
| [`:std/string/uuid`](string/uuid.md) | Construct and parse universally unique identifiers. |

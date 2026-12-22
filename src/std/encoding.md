# Data formats and encodings

Start with the format at the boundary of your program. JSON and CSV
read structured data. Character encodings translate between text and
bytes. Base encodings make binary data printable. See [text processing](text.md)
for pattern matching and parsers, and [serialization](serde.md) for
Gerbil object graphs.

## Modules

| Import | Use it to |
| --- | --- |
| [`:std/encoding/json`](encoding/json.md) | Read and write JSON values. Objects default to wrapped association lists. |
| [`:std/encoding/csv`](encoding/csv.md) | Read and write rows of delimited fields. |
| [`:std/encoding/utf8`](encoding/utf8.md) | Encode and decode UTF-8. |
| [`:std/encoding/utf16`](encoding/utf16.md) | Encode and decode UTF-16. |
| [`:std/encoding/utf32`](encoding/utf32.md) | Encode and decode UTF-32. |
| [`:std/encoding/hex`](encoding/hex.md) | Represent bytes as hexadecimal digits. |
| [`:std/encoding/base32`](encoding/base32.md) | Encode or decode Base32 text. |
| [`:std/encoding/base58`](encoding/base58.md) | Encode or decode Base58 text. |
| [`:std/encoding/base64`](encoding/base64.md) | Encode or decode Base64 text. |
| [`:std/encoding/multibase`](encoding/multibase.md) | Identify an encoding by its prefix. |
| [`:std/encoding/zlib`](encoding/zlib.md) | Compress or decompress byte sequences. |

## Schema-based formats

The [Protocol Buffers prelude](encoding/protobuf.md) generates bindings
from a schema. The [libyaml package](https://git.cons.io/mighty-gerbils/gerbil-libyaml)
provides YAML support separately.

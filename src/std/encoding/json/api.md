# JSON API

The JSON façade combines the reader, writer and conversion utilities. Use
`:std/encoding/json` for the same operations through the public import.

If a program already holds the whole document, start with `string->json` or
`u8vector->json`. The separate reader and writer modules are useful when
extending a buffered stream with JSON operations.

```scheme
(import :std/encoding/json/api)
```

## Exports

| Module | Re-exported bindings |
| --- | --- |
| [`:std/encoding/json/env`](env.md) | [`current-json-read-options`](env.md#current-json-read-options), [`current-json-write-options`](env.md#current-json-write-options), [`default-json-read-options`](env.md#default-json-read-options), [`default-json-write-options`](env.md#default-json-write-options), [`json-write-context`](env.md#json-write-context), [`JSONReadOptions`](env.md#jsonreadoptions), [`JSONWriteContext`](env.md#jsonwritecontext), [`JSONWriteOptions`](env.md#jsonwriteoptions) |
| [`:std/encoding/json/util`](util.md) | [`json->string`](util.md#json-string), [`json->u8vector`](util.md#json-u8vector), [`pretty-json`](util.md#pretty-json), [`read-json`](util.md#read-json), [`string->json`](util.md#string-json), [`u8vector->json`](util.md#u8vector-json), [`write-json`](util.md#write-json) |
| [`:std/encoding/json/writer`](writer.md) | [`json-key-string`](writer.md#json-key-string), [`json-sort-alist`](writer.md#json-sort-alist), [`write-json-object`](writer.md#write-json-object) |

See also [JSON](../json.md).

# Input for markup scanners

The input adapter accepts text, bytes, ports and readers. It prepares the
byte buffer and reports whether the original input was textual.

A parser can accept the same document from a test string, a file or a response
body. The adapter gives its scanner a common view of the bytes regardless of
where the input came from.

```scheme
(import :std/text/markup/input)
```

## Exports

| Binding | Description |
| --- | --- |
| [`source->scan-input`](#source-scan-input) | Prepare UTF-8 bytes and indicate whether byte offsets need conversion. |

See also [Markup languages](../markup.md).

## Reference

### Procedures

#### source->scan-input

```scheme def
(def (source->scan-input (source        :- :t)
                         (encode-string :- (Fn (:string) :u8vector)))
  => (Values (Maybe :u8vector) :boolean))
```

Returns the scanner’s UTF-8 byte buffer and a flag indicating whether to
map byte offsets back to character positions. An unsupported source returns
`(values #f #f)`.

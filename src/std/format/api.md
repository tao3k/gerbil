# Formatting API

Import `:std/format` for formatted output and the object reader and writer.
The destination distinguishes string construction, port output and output to
the current error port.

Choose `format` when the caller needs a string, `fprintf` when it already owns
a port, and `eprintf` for diagnostics. Keeping the destination explicit makes
it easier to reuse the same reporting code in a tool and its tests.

```scheme
(import :std/format/api)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`eprintf`](#eprintf) | Write formatted output to a port. |
| [`format`](#format) | Format a string. |
| [`fprintf`](#fprintf) | Write formatted output to a port. |
| [`printf`](#printf) | Write formatted output to a port. |
| [`read-object`](#read-object) | Read one external representation from the buffered input using the reader environment. |
| [`read-object-from-string`](#read-object-from-string) | Read one object from a string using the same options as `read-object`. |
| [`write-object`](#write-object) | Write the external representation of an object according to the supplied context. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/format/env`](env.md) | [`current-format-opt`](env.md#current-format-opt), [`format-options`](env.md#format-options), [`FormatOpt`](env.md#formatopt), [`ReaderEnv`](env.md#readerenv), [`ReaderOpt`](env.md#readeropt) |
| [`:std/format/ioutil`](ioutil.md) | [`@maybe-char->int`](ioutil.md#maybe-char-int), [`@maybe-symbol->string`](ioutil.md#maybe-symbol-string), [`BufferedWriter-write-ampersand`](ioutil.md#bufferedwriter-write-ampersand), [`BufferedWriter-write-backslash`](ioutil.md#bufferedwriter-write-backslash), [`BufferedWriter-write-bang`](ioutil.md#bufferedwriter-write-bang), [`BufferedWriter-write-colon`](ioutil.md#bufferedwriter-write-colon), [`BufferedWriter-write-coma`](ioutil.md#bufferedwriter-write-coma), [`BufferedWriter-write-dot`](ioutil.md#bufferedwriter-write-dot), [`BufferedWriter-write-equal`](ioutil.md#bufferedwriter-write-equal) |
| [`:std/format/ioutil`](ioutil.md) | [`BufferedWriter-write-fixnum-binary`](ioutil.md#bufferedwriter-write-fixnum-binary), [`BufferedWriter-write-fixnum-decimal`](ioutil.md#bufferedwriter-write-fixnum-decimal), [`BufferedWriter-write-fixnum-HEX`](ioutil.md#bufferedwriter-write-fixnum-hex), [`BufferedWriter-write-fixnum-hex`](ioutil.md#bufferedwriter-write-fixnum-hex-binding), [`BufferedWriter-write-fixnum-octal`](ioutil.md#bufferedwriter-write-fixnum-octal), [`BufferedWriter-write-interned-keyword`](ioutil.md#bufferedwriter-write-interned-keyword), [`BufferedWriter-write-interned-keyword/quote`](ioutil.md#bufferedwriter-write-interned-keywordquote), [`BufferedWriter-write-interned-symbol`](ioutil.md#bufferedwriter-write-interned-symbol), [`BufferedWriter-write-interned-symbol/quote`](ioutil.md#bufferedwriter-write-interned-symbolquote) |
| [`:std/format/ioutil`](ioutil.md) | [`BufferedWriter-write-interned-symbol/string`](ioutil.md#bufferedwriter-write-interned-symbolstring), [`BufferedWriter-write-keyword/quote`](ioutil.md#bufferedwriter-write-keywordquote), [`BufferedWriter-write-keyword/raw`](ioutil.md#bufferedwriter-write-keywordraw), [`BufferedWriter-write-lbrace`](ioutil.md#bufferedwriter-write-lbrace), [`BufferedWriter-write-lbracket`](ioutil.md#bufferedwriter-write-lbracket), [`BufferedWriter-write-lparen`](ioutil.md#bufferedwriter-write-lparen), [`BufferedWriter-write-minus`](ioutil.md#bufferedwriter-write-minus), [`BufferedWriter-write-newline`](ioutil.md#bufferedwriter-write-newline), [`BufferedWriter-write-pipe`](ioutil.md#bufferedwriter-write-pipe) |
| [`:std/format/ioutil`](ioutil.md) | [`BufferedWriter-write-plus`](ioutil.md#bufferedwriter-write-plus), [`BufferedWriter-write-quote`](ioutil.md#bufferedwriter-write-quote), [`BufferedWriter-write-raw-keyword`](ioutil.md#bufferedwriter-write-raw-keyword), [`BufferedWriter-write-raw-keyword/quote`](ioutil.md#bufferedwriter-write-raw-keywordquote), [`BufferedWriter-write-raw-symbol`](ioutil.md#bufferedwriter-write-raw-symbol), [`BufferedWriter-write-raw-symbol/quote`](ioutil.md#bufferedwriter-write-raw-symbolquote), [`BufferedWriter-write-raw-symbol/string`](ioutil.md#bufferedwriter-write-raw-symbolstring), [`BufferedWriter-write-rbrace`](ioutil.md#bufferedwriter-write-rbrace), [`BufferedWriter-write-rbracket`](ioutil.md#bufferedwriter-write-rbracket) |
| [`:std/format/ioutil`](ioutil.md) | [`BufferedWriter-write-rparen`](ioutil.md#bufferedwriter-write-rparen), [`BufferedWriter-write-sharp`](ioutil.md#bufferedwriter-write-sharp), [`BufferedWriter-write-slash`](ioutil.md#bufferedwriter-write-slash), [`BufferedWriter-write-space`](ioutil.md#bufferedwriter-write-space), [`BufferedWriter-write-spaces`](ioutil.md#bufferedwriter-write-spaces), [`BufferedWriter-write-squote`](ioutil.md#bufferedwriter-write-squote), [`BufferedWriter-write-string/escape`](ioutil.md#bufferedwriter-write-stringescape), [`BufferedWriter-write-string/quote`](ioutil.md#bufferedwriter-write-stringquote), [`BufferedWriter-write-symbol/quote`](ioutil.md#bufferedwriter-write-symbolquote) |
| [`:std/format/ioutil`](ioutil.md) | [`BufferedWriter-write-symbol/raw`](ioutil.md#bufferedwriter-write-symbolraw), [`BufferedWriter-write-symbol/string`](ioutil.md#bufferedwriter-write-symbolstring), [`BufferedWriter-write-zero`](ioutil.md#bufferedwriter-write-zero), [`BufferedWriter-write-zeros`](ioutil.md#bufferedwriter-write-zeros), [`contains-special-chars?`](ioutil.md#contains-special-chars), [`defascii-writer`](ioutil.md#defascii-writer), [`defascii-writers`](ioutil.md#defascii-writers), [`do-write-integer`](ioutil.md#do-write-integer), [`string-ends-with?`](ioutil.md#string-ends-with) |
| [`:std/format/pretty`](pretty.md) | [`pretty-object`](pretty.md#pretty-object) |
| [`:std/format/reader`](reader.md) | [`reader-environment`](reader.md#reader-environment) |
| [`:std/format/writer`](writer.md) | [`buffer-cache-get-float-format-buffer`](writer.md#buffer-cache-get-float-format-buffer), [`buffer-cache-get-float-output-buffer`](writer.md#buffer-cache-get-float-output-buffer), [`buffer-write-digits`](writer.md#buffer-write-digits), [`BufferedWriter-format-float`](writer.md#bufferedwriter-format-float), [`hvector-prefix`](writer.md#hvector-prefix) |
| [`:std/io/bio/api`](../io/bio/api.md) | [`get-memory-output-string-utf8`](../io/bio/api.md#get-memory-output-string-utf8), [`get-memory-output-u8vector`](../io/bio/api.md#get-memory-output-u8vector), [`open-buffered-reader`](../io/bio/api.md#open-buffered-reader), [`open-buffered-writer`](../io/bio/api.md#open-buffered-writer), [`open-input-port-buffered-reader`](../io/bio/api.md#open-input-port-buffered-reader), [`open-memory-buffered-reader`](../io/bio/api.md#open-memory-buffered-reader), [`open-memory-buffered-writer`](../io/bio/api.md#open-memory-buffered-writer), [`open-output-port-buffered-writer`](../io/bio/api.md#open-output-port-buffered-writer), [`open-sink-buffered-writer`](../io/bio/api.md#open-sink-buffered-writer) |
| [`:std/io/bio/api`](../io/bio/api.md) | [`open-source-buffered-reader`](../io/bio/api.md#open-source-buffered-reader), [`open-string-port-buffered-reader`](../io/bio/api.md#open-string-port-buffered-reader), [`open-string-port-buffered-writer`](../io/bio/api.md#open-string-port-buffered-writer) |
| [`:std/io/bio/cache`](../io/bio/cache.md) | [`default-buffer-size`](../io/bio/cache.md#default-buffer-size), [`small-buffer-size`](../io/bio/cache.md#small-buffer-size), [`very-small-buffer-size`](../io/bio/cache.md#very-small-buffer-size) |
| [`:std/io/bio/macros`](../io/bio/macros.md) | [`defreader-ext`](../io/bio/macros.md#defreader-ext), [`defreader-ext*`](../io/bio/macros.md#defreader-ext-binding), [`defwriter-ext`](../io/bio/macros.md#defwriter-ext), [`defwriter-ext*`](../io/bio/macros.md#defwriter-ext-binding) |
| [`:std/io/bio/port`](../io/bio/port.md) | [`port-available`](../io/bio/port.md#port-available), [`port-close-input`](../io/bio/port.md#port-close-input), [`port-close-output`](../io/bio/port.md#port-close-output), [`port-delimit`](../io/bio/port.md#port-delimit), [`port-detach!`](../io/bio/port.md#port-detach), [`port-flush`](../io/bio/port.md#port-flush), [`port-input-buffer-detach!`](../io/bio/port.md#port-input-buffer-detach), [`port-peek-u8`](../io/bio/port.md#port-peek-u8), [`port-put-back`](../io/bio/port.md#port-put-back) |
| [`:std/io/bio/port`](../io/bio/port.md) | [`port-put-back-many`](../io/bio/port.md#port-put-back-many), [`port-put-back-one`](../io/bio/port.md#port-put-back-one), [`port-read`](../io/bio/port.md#port-read), [`port-read-u8`](../io/bio/port.md#port-read-u8), [`port-skip`](../io/bio/port.md#port-skip), [`port-write`](../io/bio/port.md#port-write), [`port-write-u8`](../io/bio/port.md#port-write-u8), [`string-port-input-buffer-detach!`](../io/bio/port.md#string-port-input-buffer-detach), [`string-port-output-buffer-detach!`](../io/bio/port.md#string-port-output-buffer-detach) |
| [`:std/io/bio/port`](../io/bio/port.md) | [`utf8-complete-prefix-end`](../io/bio/port.md#utf8-complete-prefix-end) |
| [`:std/io/bio/reader`](../io/bio/reader.md) | [`bio-peek-char-utf8`](../io/bio/reader.md#bio-peek-char-utf8), [`bio-peek-char-utf8-generic`](../io/bio/reader.md#bio-peek-char-utf8-generic), [`bio-read-char-utf8`](../io/bio/reader.md#bio-read-char-utf8), [`bio-read-char-utf8-generic`](../io/bio/reader.md#bio-read-char-utf8-generic), [`bio-read-line-utf8`](../io/bio/reader.md#bio-read-line-utf8), [`bio-read-line-utf8-generic`](../io/bio/reader.md#bio-read-line-utf8-generic), [`bio-read-string-utf8`](../io/bio/reader.md#bio-read-string-utf8), [`bio-read-string-utf8-generic`](../io/bio/reader.md#bio-read-string-utf8-generic), [`bio-read-uint`](../io/bio/reader.md#bio-read-uint) |
| [`:std/io/bio/reader`](../io/bio/reader.md) | [`bio-read-uint-generic`](../io/bio/reader.md#bio-read-uint-generic), [`bio-read-varuint`](../io/bio/reader.md#bio-read-varuint), [`bio-read-varuint-generic`](../io/bio/reader.md#bio-read-varuint-generic), [`BufferedReader-peek-char-utf8`](../io/bio/reader.md#bufferedreader-peek-char-utf8), [`BufferedReader-read-char-utf8`](../io/bio/reader.md#bufferedreader-read-char-utf8), [`BufferedReader-read-char-utf8!`](../io/bio/reader.md#bufferedreader-read-char-utf8-mutator), [`BufferedReader-read-f32`](../io/bio/reader.md#bufferedreader-read-f32), [`BufferedReader-read-f64`](../io/bio/reader.md#bufferedreader-read-f64), [`BufferedReader-read-line-utf8`](../io/bio/reader.md#bufferedreader-read-line-utf8) |
| [`:std/io/bio/reader`](../io/bio/reader.md) | [`BufferedReader-read-s16`](../io/bio/reader.md#bufferedreader-read-s16), [`BufferedReader-read-s32`](../io/bio/reader.md#bufferedreader-read-s32), [`BufferedReader-read-s64`](../io/bio/reader.md#bufferedreader-read-s64), [`BufferedReader-read-s8`](../io/bio/reader.md#bufferedreader-read-s8), [`BufferedReader-read-sint`](../io/bio/reader.md#bufferedreader-read-sint), [`BufferedReader-read-string-utf8`](../io/bio/reader.md#bufferedreader-read-string-utf8), [`BufferedReader-read-string-utf8-bytes`](../io/bio/reader.md#bufferedreader-read-string-utf8-bytes), [`BufferedReader-read-u16`](../io/bio/reader.md#bufferedreader-read-u16), [`BufferedReader-read-u32`](../io/bio/reader.md#bufferedreader-read-u32) |
| [`:std/io/bio/reader`](../io/bio/reader.md) | [`BufferedReader-read-u64`](../io/bio/reader.md#bufferedreader-read-u64), [`BufferedReader-read-u8!`](../io/bio/reader.md#bufferedreader-read-u8), [`BufferedReader-read-uint`](../io/bio/reader.md#bufferedreader-read-uint), [`BufferedReader-read-varint`](../io/bio/reader.md#bufferedreader-read-varint), [`BufferedReader-read-varuint`](../io/bio/reader.md#bufferedreader-read-varuint), [`complement-input`](../io/bio/reader.md#complement-input) |
| [`:std/io/bio/writer`](../io/bio/writer.md) | [`bio-write-char-utf8`](../io/bio/writer.md#bio-write-char-utf8), [`bio-write-char-utf8-generic`](../io/bio/writer.md#bio-write-char-utf8-generic), [`bio-write-line-utf8`](../io/bio/writer.md#bio-write-line-utf8), [`bio-write-line-utf8-generic`](../io/bio/writer.md#bio-write-line-utf8-generic), [`bio-write-string-utf8`](../io/bio/writer.md#bio-write-string-utf8), [`bio-write-string-utf8-generic`](../io/bio/writer.md#bio-write-string-utf8-generic), [`bio-write-uint`](../io/bio/writer.md#bio-write-uint), [`bio-write-uint-generic`](../io/bio/writer.md#bio-write-uint-generic), [`bio-write-varuint`](../io/bio/writer.md#bio-write-varuint) |
| [`:std/io/bio/writer`](../io/bio/writer.md) | [`bio-write-varuint-generic`](../io/bio/writer.md#bio-write-varuint-generic), [`BufferedWriter-write-char-utf8`](../io/bio/writer.md#bufferedwriter-write-char-utf8), [`BufferedWriter-write-f32`](../io/bio/writer.md#bufferedwriter-write-f32), [`BufferedWriter-write-f64`](../io/bio/writer.md#bufferedwriter-write-f64), [`BufferedWriter-write-line-utf8`](../io/bio/writer.md#bufferedwriter-write-line-utf8), [`BufferedWriter-write-s16`](../io/bio/writer.md#bufferedwriter-write-s16), [`BufferedWriter-write-s32`](../io/bio/writer.md#bufferedwriter-write-s32), [`BufferedWriter-write-s64`](../io/bio/writer.md#bufferedwriter-write-s64), [`BufferedWriter-write-s8`](../io/bio/writer.md#bufferedwriter-write-s8) |
| [`:std/io/bio/writer`](../io/bio/writer.md) | [`BufferedWriter-write-sint`](../io/bio/writer.md#bufferedwriter-write-sint), [`BufferedWriter-write-string-utf8`](../io/bio/writer.md#bufferedwriter-write-string-utf8), [`BufferedWriter-write-u16`](../io/bio/writer.md#bufferedwriter-write-u16), [`BufferedWriter-write-u32`](../io/bio/writer.md#bufferedwriter-write-u32), [`BufferedWriter-write-u64`](../io/bio/writer.md#bufferedwriter-write-u64), [`BufferedWriter-write-uint`](../io/bio/writer.md#bufferedwriter-write-uint), [`BufferedWriter-write-varint`](../io/bio/writer.md#bufferedwriter-write-varint), [`BufferedWriter-write-varuint`](../io/bio/writer.md#bufferedwriter-write-varuint), [`complement-output`](../io/bio/writer.md#complement-output) |
| [`:std/io/interface/bio`](../io/interface/bio.md) | [`BufferedReader`](../io/interface/bio.md#bufferedreader), [`BufferedWriter`](../io/interface/bio.md#bufferedwriter), [`byte?`](../io/interface/bio.md#byte), [`nonnegative-integer?`](../io/interface/bio.md#nonnegative-integer), [`PeekableReader`](../io/interface/bio.md#peekablereader), [`previous-input?`](../io/interface/bio.md#previous-input) |

See also [Formatting](../format.md).

## Reference

### Macros

#### eprintf

```scheme def
(eprintf fmt-string arg ...)
```

See [`eprintf`](../format.md#printf-eprintf-fprintf) in the Formatting reference.

#### format

```scheme def
(format fmt-string arg ...)
```

See [`format`](../format.md#format) in the Formatting reference.

#### fprintf

```scheme def
(fprintf output-target fmt-string arg ...)
(fprintf output fmt-string arg ...)
```

See [`fprintf`](../format.md#printf-eprintf-fprintf) in the Formatting reference.

#### printf

```scheme def
(printf fmt-string arg ...)
```

See [`printf`](../format.md#printf-eprintf-fprintf) in the Formatting reference.

### Procedures

#### read-object

```scheme def
(def (read-object (reader : BufferedReader) (env (reader-environment) : ReaderEnv)))
```

Read one external representation from the buffered input using the reader
environment.

#### read-object-from-string

```scheme def
(def (read-object-from-string (str : :string) (env (reader-environment) : ReaderEnv)))
```

Read one object from a string using the same options as `read-object`.

#### write-object

```scheme def
(def (write-object (writer : BufferedWriter) obj (ctx (format-context) : WriteContext)))
```

Write the external representation of an object according to the supplied context.

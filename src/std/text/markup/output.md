# Markup output primitives

Emitters use these operations to append text and encoded bytes while
building output. They keep the destination state separate from the tree
traversal.

A renderer can emit a delimiter, an escaped attribute and a run of ordinary
text in sequence. The destination collects the pieces without requiring the
renderer to concatenate an intermediate string for each node.

```scheme
(import :std/text/markup/output)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`escape-none`](#escape-none) | Constant `0` |
| [`escape-amp`](#escape-amp) | Constant `1` |
| [`escape-lt`](#escape-lt) | Constant `2` |
| [`escape-gt`](#escape-gt) | Constant `3` |
| [`escape-cr`](#escape-cr) | Constant `4` |
| [`escape-quot`](#escape-quot) | Constant `5` |
| [`escape-tab`](#escape-tab) | Constant `6` |
| [`escape-lf`](#escape-lf) | Constant `7` |
| [`escape-apos`](#escape-apos) | Constant `8` |
| [`escape-invalid`](#escape-invalid) | Constant `255` |
| [`define-string-emitter`](#define-string-emitter) | Generate a UTF-8 emitter with validation and escaping rules. |
| [`emit-ascii!`](#emit-ascii) | Emit a literal ASCII sequence to the output buffer. |
| [`for-each-name-slice`](#for-each-name-slice) | Process a name in bounded slices, reserving room for each slice in the output buffer. |
| [`output-reserve!`](#output-reserve) | Reserve room for additional bytes, draining or growing the buffer when necessary. |
| [`make-memory-output`](#make-memory-output) | Create a growable in-memory output buffer of the requested initial capacity. |
| [`memory-output-string`](#memory-output-string) | Decode the written portion of the memory buffer as UTF-8. |
| [`output-append!`](#output-append) | Copy the supplied bytes into the output buffer at its current write position. |

See also [Markup languages](../markup.md).

## Reference

### Constants

Each byte in an escape table selects an output action.

#### escape-none

```scheme def
(defconst escape-none 0)
```

Copy the byte directly to the output.

#### escape-amp

```scheme def
(defconst escape-amp 1)
```

Write an ampersand as `&amp;`.

#### escape-lt

```scheme def
(defconst escape-lt 2)
```

Write a less-than sign as `&lt;`.

#### escape-gt

```scheme def
(defconst escape-gt 3)
```

Write a greater-than sign as `&gt;`.

#### escape-cr

```scheme def
(defconst escape-cr 4)
```

Write a carriage return as `&#13;`.

#### escape-quot

```scheme def
(defconst escape-quot 5)
```

Write a double quote as `&quot;`.

#### escape-tab

```scheme def
(defconst escape-tab 6)
```

Write a tab as `&#9;`.

#### escape-lf

```scheme def
(defconst escape-lf 7)
```

Write a line feed as `&#10;`.

#### escape-apos

```scheme def
(defconst escape-apos 8)
```

Write a single quote as `&#39;`.

#### escape-invalid

```scheme def
(defconst escape-invalid 255)
```

Reject a character that cannot be represented in the output.

### Macros

#### define-string-emitter

```scheme def
(define-string-emitter (name where expectation) invalid-code?)
```

Generate a UTF-8 string emitter with the supplied invalid-character test and a
table of escape sequences.

#### emit-ascii!

```scheme def
(emit-ascii! out str)
```

Emit a literal ASCII sequence to the output buffer.

#### for-each-name-slice

```scheme def
(for-each-name-slice (out str) (buf s e) body ...)
```

Process a name in bounded slices, reserving room for each slice in the output
buffer.

#### output-reserve!

```scheme def
(output-reserve! out-expr n-expr)
```

Reserve room for additional bytes, draining or growing the buffer when necessary.

### Procedures

#### make-memory-output

```scheme def
(def (make-memory-output (size :- :fixnum := 4096))
  => memory-output-buffer)
```

Create a growable in-memory output buffer of the requested initial capacity.

#### memory-output-string

```scheme def
(def (memory-output-string (out :- memory-output-buffer))
  => :string)
```

Decode the written portion of the memory buffer as UTF-8.

#### output-append!

```scheme def
(definline (output-append! (out   :- basic-output-buffer)
                           (bytes :- :u8vector)
                           (s     :- :fixnum)
                           (e     :- :fixnum))
  => :void)
```

Copy the supplied bytes into the output buffer at its current write position.

# Buffered I/O contracts

Buffered interfaces extend byte transfer with lookahead, put-back and bulk
operations. Choose the smallest interface that provides the operations an
algorithm needs.

A decoder can inspect a leading byte before choosing which operation should
consume the next field. Keep that lookahead and the subsequent read on the
same buffered view.

```scheme
(import :std/io/interface/bio)
```

## Exports

| Binding | Description |
| --- | --- |
| [`BufferedReader`](#bufferedreader) | Inspect, push back or bound input. |
| [`BufferedWriter`](#bufferedwriter) | Accumulate bytes and flush them. |
| [`PeekableReader`](#peekablereader) | Look ahead by one byte. |
| [`byte?`](#byte) | Check buffer arguments. |
| [`nonnegative-integer?`](#nonnegative-integer) | Check buffer arguments. |
| [`previous-input?`](#previous-input) | Check buffer arguments. |

See also [I/O interfaces](../interface.md).

## Reference

### Types and templates

#### BufferedReader

```scheme def
(interface (BufferedReader PeekableReader)
  (put-back (previous-input : (U :fixnum (List :fixnum))))
  => :void
  (skip (count :~ nonnegative-fixnum? :- :fixnum))
  => :void
  (delimit (limit :~ nonnegative-integer? :- :integer))
  => BufferedReader
  (available)
  => :fixnum)
```

See [`BufferedReader`](../../io.md#bufferedreader) in the I/O interfaces reference.

#### BufferedWriter

```scheme def
(interface (BufferedWriter Writer)
  (write-u8 (u8 :~ byte? :- :fixnum))
  => :fixnum
  (flush)
  => :void)
```

See [`BufferedWriter`](../../io.md#bufferedwriter) in the I/O interfaces reference.

#### PeekableReader

```scheme def
(interface (PeekableReader Reader)
  (read-u8) => (U :fixnum :eof)
  (peek-u8) => (U :fixnum :eof))
```

See [`PeekableReader`](../../io.md#peekablereader) in the I/O interfaces reference.

### Macros

#### byte?

```scheme def
(byte? o)
```

See [`byte?`](../../io.md#byte) in the I/O interfaces reference.

#### nonnegative-integer?

```scheme def
(nonnegative-integer? o)
```

See [`nonnegative-integer?`](../../io.md#byte) in the I/O interfaces reference.

#### previous-input?

```scheme def
(previous-input? type?)
```

See [`previous-input?`](../../io.md#byte) in the I/O interfaces reference.

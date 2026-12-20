# Message I/O

The `:std/io/msg/api` module provides constructors for reusable length-prefixed
message streams over Gerbil binary I/O, also re-exported by `:std/io`.
Each frame is a four-byte unsigned big-endian payload length followed by exactly
that many bytes.

The controller interfaces and `MessageSizeError` are defined by
`:std/io/interface/msg`, re-exported by `:std/io/interface`, and exposed with the
constructors through `:std/io`. There is no separate `:std/io/msg` facade, matching
the socket and buffered I/O package layout.

## Exports

| Export | Description |
| --- | --- |
| [`MessageWriter`](#messagewriter) | Controller for building and publishing framed messages. |
| [`MessageReader`](#messagereader) | Controller for advancing through framed messages. |
| [`MessageSizeError`](#messagesizeerror) | Error raised when a payload exceeds its configured limit or the hard ceiling. |
| [`raise-message-size-error`](#raise-message-size-error) | Raise a contextual `MessageSizeError`. |
| [`open-message-writer`](#open-message-writer) | Construct a message writer over a `Writer`. |
| [`open-message-reader`](#open-message-reader) | Construct a message reader over a `Reader`. |
| [`maximum-message-size-limit`](#maximum-message-size-limit) | Portable hard payload ceiling, 268435452 bytes. |

Delimited views returned by the borrowed reader implement the independent
[`Delimited`](delimited.md#delimited) mixin. `delimited-remaining` reports their
unread limit without I/O; consuming nested views updates their own and their
parent's counts. This does not widen their borrowed lifetime or make them owners.

## Framing

The configured limit is a fixnum, applies only to payload bytes, and is required
when opening a controller. Zero is accepted and permits only empty messages. The
largest accepted limit is `maximum-message-size-limit`, **268435452 bytes**
(`2^28 - 4`, or 256 MiB minus the prefix), on both 32-bit and 64-bit platforms.
The prefix remains u32, but larger payloads, including 1 GiB messages, are outside
the supported contract.

Gambit's bundled `src/gambit/include/gambit.h.in` selects two tag bits for 32-bit
objects (lines 2554-2567, 2640, 2710-2712). Its fixnum width and maximum definitions
(lines 3064-3073) give signed 30-bit fixnums, with maximum `2^29 - 1`.
The largest power-of-two capacity that fits is therefore `2^28`. Subtracting the
four-byte prefix gives the hard payload ceiling. One additional payload byte
would round capacity up to `2^29`, which does not fit.

For efficient cache use, choose a payload limit four bytes below a power of two,
for example `262140` (`256 KiB - 4`), the intended future Host default. Each
controller then owns a 262144-byte buffer; a reader/writer pair owns 512 KiB of
framing storage, excluding zlib and network buffering. The generic constructors
have no default. Both request the rounded power-of-two capacity explicitly.

The controllers implement `Closer`, but deliberately do not implement `Writer`
or `Reader`. Byte I/O uses the one cached borrowed view returned by `writer()` or
`reader()`. A controller owns that view, its cache-backed storage, and its
underlying I/O object after construction succeeds. Operations on one controller
must be serialized by the caller.

Only the controller owns close. Its close is idempotent: unpublished writer data
is discarded, and cached storage is returned before an underlying close error
propagates. Closing a borrowed reader or writer is a no-op, including repeated
closes and closes after controller failure or closure. It does not close the
controller or underlying I/O, flush, discard, skip, release storage, or invalidate
the view. Pending payload and read position remain unchanged. Retained views'
data operations raise `Closed` after controller close and never access returned storage. Construction errors
return already-acquired framing storage without closing the supplied I/O.

Views returned by `BufferedReader.delimit` share the message reader and its
storage. They are message-local: do not use them after `skip-message` or retain
them across `next-message`. Closing a delimiter, including a nested delimiter,
is also a no-op: it neither consumes input nor closes its parent or controller.
Nested delimiters are bounded by their parent's remaining count. Delimiter
creation explicitly allocates a view, not a payload buffer; ordinary advancement
and publication allocate neither a framing buffer nor a buffered view.

## Writing

The borrowed writer writes directly into frame storage after the prefix, so its
`flush` is a no-op. `MessageWriter.flush` writes the length prefix and publishes
one frame. Calling it without payload publishes an empty frame. `discard` resets
the unpublished payload.

A size error or serializer exception may leave unpublished data, so call
`discard` before reusing the controller. A downstream publication failure makes
the writer unusable because some bytes may have escaped; close remains valid.
Numeric, varint and string extensions use the generic buffered-interface path,
so every emitted byte passes limit and closed/failed-state checks. These views
are intentionally not native bio buffers; cache rounding is not write permission.
Multi-byte extension writes can leave a partial unpublished value on overflow.

## Reading

The reader preallocates one cache-backed buffer whose capacity is the configured
payload limit plus the four-byte header, rounded up to a power of two.

Call `next-message` before reading payload bytes. It returns the announced
payload length, or EOF only when no byte of a new prefix is available. EOF inside
a prefix or payload is truncated framing and raises an I/O error. Reads stop at
the current payload boundary and report message-local EOF.

Advancing while payload remains unread is a contract error. This includes bytes
already fetched by the buffered view and bytes restored with `put-back`.
Only bytes consumed from the current message can be put back; an empty put-back
list is a no-op. Generic extension reads participate in the same accounting.
Bulk reads with `need` larger than the unread payload raise an I/O error without
advancing. A zero count denotes message-local EOF, as in the `Reader` contract.

An announcement above the configured limit but at or below the hard ceiling is
not itself an error: `next-message` returns its length without allocating
proportional storage. Payload reads then raise
`MessageSizeError`; `skip-message` drains exactly that frame through reusable
bounded storage so a following frame can be read.
An announcement above the hard ceiling instead raises `MessageSizeError` from
`next-message`, with `limit` set to `maximum-message-size-limit`, and invalidates
the reader immediately. It cannot be skipped; subsequent data operations and
`skip-message` raise `Closed`. Explicit controller close still releases resources.
The u32 is decoded once as a generic integer and checked before narrowing to a
fixnum, so even u32 values represented as bignums on 32-bit Gambit are rejected
safely. Valid frame counts and controller accounting use fixnums. Delimiter limits
retain the generic nonnegative-integer `BufferedReader.delimit` contract.
At construction, limits are capped at the portable payload ceiling (or the parent
delimiter's remaining count), then narrowed to fixnums for delimiter accounting.
No borrowed delimiter can consume more than one message.
Truncation and underlying read failures invalidate the stream; subsequent data
operations raise `Closed`, while controller close still releases ownership. Underlying
exceptions, including a raised `#f`, propagate unchanged.

## Borrowed Payload Storage

`MessageWriter.payload-buffer` returns its existing storage and `payload-length`
returns the used payload length. The pending payload is the byte range
`[4, 4 + payload-length)`. This permits in-place finalization, such as filling a
signature slot previously reserved through the writer, without seeking or copying.
The prefix and unused capacity are not caller workspace. Do not resize the vector,
change the logical length, or use this access to bypass size admission. Writes
through the borrowed view remain the way to reserve/append bytes.

`MessageReader.payload-buffer` fills the complete current payload into its existing
storage without consuming bytes or allocating another buffer. Call after
`next-message`, with the cursor still at the payload start and no outstanding
consumption; peeking is allowed. The range is `[4, 4 + announced-length)`. Repeated
calls reuse storage and do not refetch already buffered bytes. Oversized payloads
raise `MessageSizeError` without proportional allocation and remain skippable.
Before advancement, after skip/EOF, or with an advanced cursor, this method raises
a contract violation. Truncation and input failures retain the normal reader-failure
semantics. It may block until the complete payload is available.

Borrowed payload vectors are valid only for the current message. Do not retain or
access them after writer flush/discard, reader skip/advancement, controller failure
or close; close returns storage to the cache. Unlike guarded IO views, raw vectors
cannot detect misuse after their borrowing lifetime. Reacquire them for each message.
A write or cursor-changing operation invalidates previously observed range state.
All controller and borrowed-buffer operations require exclusive caller ownership.

Reader payload bytes may be temporarily changed for verification scratch space
(for example, after saving a detached signature), but restore them before decoding,
other reads or callbacks that observe the frame. Never modify the prefix or unused
capacity. Reader/writer borrowed access does not flush, consume, resize or transfer
ownership. The accessors themselves reject failed/closed controllers.

## Compression

The generic controller neither resets nor flushes a compressor on publication.
For a persistent compressed stream, call `MessageWriter.flush` followed by
`DeflateWriter.flush`. Closing the controller closes the compressor, including
its own finishing semantics. Fragmented compressed input and sync-flush markers
are not message boundaries: the inflate reader continues until it can satisfy
the read or reaches actual input/stream EOF. See
[verification notes](msg-implementation-notes.md) for the regression coverage.

## Reference

### MessageWriter

```scheme
(interface (MessageWriter Closer)
  (writer) => BufferedWriter
  (payload-buffer) => :u8vector
  (payload-length) => :fixnum
  (flush) => :void
  (discard) => :void)
```

`writer` returns the controller's cached borrowed `BufferedWriter`. `flush`
publishes one frame and resets the message after success. `discard` removes all
unpublished bytes. `close` discards unpublished bytes and closes owned output.
The borrowed writer's `close` is a no-op; cleanup requires controller `close`.
`payload-buffer` and `payload-length` expose pending payload under the
[borrowed storage contract](#borrowed-payload-storage), without publication.

### MessageReader

```scheme
(interface (MessageReader Closer)
  (reader) => BufferedReader
  (payload-buffer) => :u8vector
  (next-message) => :t
  (skip-message) => :void)
```

`reader` returns the cached borrowed `BufferedReader`. `next-message` returns a
nonnegative payload length or EOF. `skip-message` discards buffered payload and
drains the rest of the current frame. `close` closes owned input.
The borrowed reader's `close` is a no-op, as is close on its derived delimiters;
cleanup requires controller `close`. `payload-buffer` fills and borrows the complete
unread frame under the [borrowed storage contract](#borrowed-payload-storage), without
advancing the cursor.

### MessageSizeError

```scheme
(deferror-class (MessageSizeError IOError)
  ((size : :integer)
   (limit : :integer)))
```

`size` is the attempted outbound size or announced inbound size and can be a
bignum. `limit` is the controller's configured payload limit for ordinary size
errors, or the hard ceiling for fatal over-ceiling headers. `message-size-error?`
recognizes this error class. An inbound `size > maximum-message-size-limit`
distinguishes an unsupported frame from skippable configured-limit oversize.

### raise-message-size-error

```scheme
(raise-message-size-error where size limit)
```

Raises a contextual `MessageSizeError` carrying `size` and `limit`.

### open-message-writer

```scheme
(open-message-writer writer limit) => MessageWriter
```

Accepts a value implementing `Writer`. Ownership transfers only after successful
construction.

### open-message-reader

```scheme
(open-message-reader reader limit) => MessageReader
```

Accepts a value implementing `Reader`. Ownership transfers only after successful
construction.

### maximum-message-size-limit

The exported hard payload ceiling, `268435452` (`#x0ffffffc`). Constructors accept
fixnum limits from zero through this value inclusively and reject invalid limits
before acquiring storage. The constant is exported by `:std/io/msg/api` and
re-exported by `:std/io`. It is not a default or a recommendation to allocate
maximum-sized buffers.

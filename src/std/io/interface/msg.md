# Message stream contracts

A message reader advances between frames. A message writer collects a
payload and publishes it as a unit. Both enforce a size limit before
committing resources to a frame.

A single message can take many reads to arrive, and several messages can
arrive in one read. Advance by frame when the unit of work is an application
message.

```scheme
(import :std/io/interface/msg)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`MessageReader`](#messagereader) | Read one framed message at a time. |
| [`MessageSizeError`](#messagesizeerror) | Reports both the incoming or outgoing payload size and the configured maximum that it exceeded. |
| [`MessageWriter`](#messagewriter) | Accumulate a message through `writer`. |
| [`raise-message-size-error`](#raise-message-size-error) | Raise a `MessageSizeError` carrying the offending size and the permitted limit. |
| [`message-size-error?`](#message-size-error) | Test whether the exception reports a message larger than the configured limit. |

See also [I/O interfaces](../interface.md).

## Reference

### Types and templates

#### MessageReader

```scheme def
(interface (MessageReader Closer)
  (reader) => BufferedReader
  (payload-buffer) => :u8vector
  (next-message) => :t
  (skip-message) => :void)
```

Read one framed message at a time. `payload-buffer` borrows the unread payload
without advancing the cursor. Finish reading or skip the current message before
moving on.

#### MessageSizeError

```scheme def
(deferror-class (MessageSizeError IOError)
  ((size  : :integer)
   (limit : :integer)))
```

Reports both the incoming or outgoing payload size and the configured maximum that
it exceeded.

#### MessageWriter

```scheme def
(interface (MessageWriter Closer)
  (writer) => BufferedWriter
  (payload-buffer) => :u8vector
  (payload-length) => :fixnum
  (flush) => :void
  (discard) => :void)
```

Accumulate a message through `writer`. The borrowed buffer holds the payload
starting at byte 4, after the frame header. Use `flush` to send the message or
`discard` to abandon it.

### Macros

#### raise-message-size-error

```scheme def
(raise-message-size-error where size limit)
```

Raise a `MessageSizeError` carrying the offending size and the permitted limit.

### Procedures

#### message-size-error?

```scheme def
(message-size-error? value)
```

Test whether the exception reports a message larger than the configured limit.

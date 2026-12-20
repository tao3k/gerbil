# Logger stream internals

`:std/ensemble/svc/sys/logger/stream` connects a bounded std/log sink to an owned
Host stream. Public options and filtering are documented in the
[Logger service](../logger.md#live-log-streaming).

## Exports

| Export | Reference |
| --- | --- |
| `logger-stream` and generated bindings | [Subscription state](#logger-stream) |
| `proto:logger/stream` | [Local protocol](#protologgerstream) |
| `!LoggerStreamStop`, `!LoggerStreamDone` | [Notifications](#notifications) |
| `logger-stream-source-level` | [Filtering](#logger-stream-source-level) |
| `logger-stream-update-level!` | [Default level update](#logger-stream-update-level) |
| `logger-stream-log` | [Dispatch](#logger-stream-log) |
| `logger-stream-request-stop!` | [Asynchronous cancellation](#logger-stream-request-stop) |
| `logger-stream-handle!` | [Stream handler](#logger-stream-handle) |
| `logger-stream-watch-thread` | [Disconnect watcher](#logger-stream-watch-thread) |
| `logger-stream-remove!` | [Unclaimed cleanup](#logger-stream-remove) |
| `logger-stream-stop!` | [Owned shutdown](#logger-stream-stop) |
| `logger-stream-finish!` | [Completion](#logger-stream-finish) |
| `log` and generated logging macros | [Logging](#logging) |

## Ownership and ordering

The Logger service owns pending and active subscriptions. Host's one-shot handler
removal arbitrates admission against expiry/removal. A mutex protects subscription
state, attachment ordering, and the transition that stops admission to the Channel.
Only filtering, queue operations, and control-message submission occur in system
log dispatch. Formatting, flushing, stream closure, and joining happen elsewhere.

The Host callback is the writer actor. It owns one additional actor blocked on the
unused input direction. That actor reports disconnect even when the queue is empty.
The client must use a live transfer so it does not immediately half-close this
direction. Cancellation closes the stream to wake both directions and closes the
queue to wake an idle writer. All callbacks retain named, joinable ownership.

The queue holds borrowed Record references. Log producers must treat submitted
records as immutable. Capacity counts queued records, not their bytes. A stream
failure never disables the process logger or the required rotating sink.

## Reference

### logger-stream

Internal class implementing Logger, LogSink, and StreamHandler independently so
interface downcasts work. Holds owner, caller-supplied sink name, dispatch level ceiling,
default/source filters, bounded Channel, lifecycle mutex/state, optional protocol,
accepted stream and handler thread, and completion. States are pending, active,
stopping, and done. The Logger service reserves the name until completion and join. Old stop
notifications are checked against the owned subscription identity before any
name-based sink removal, so they cannot affect a replacement stream.

### proto:logger/stream

Local notification protocol `/sys/logger/stream/local`. It is not remotely registered.

### Notifications

`!LoggerStreamStop` carries the subscription and a reason: overflow, disconnect,
or removed. `!LoggerStreamDone` carries the completed subscription. Neither has a
wire reader. A duplicate retirement notification is harmless; removal is by identity.

### logger-stream-source-level

Returns the exact-source override, otherwise the first matching `/*` rule, otherwise
the default. It does not change or override process/source admission levels.

### logger-stream-update-level!

Updates the default filter under the subscription mutex and recomputes the dispatch
ceiling from that default and the explicit source overrides. Used by LogSink's
`set-level!`; explicit overrides remain unchanged.

### logger-stream-log

The LogSink dispatch callback. Ignores inactive subscriptions and rejected records;
uses `channel-try-put` for matching records. Overflow requests cancellation once.
It neither formats data nor waits for network IO or queue space.

### logger-stream-request-stop!

Atomically changes active to stopping and notifies the owning actor. Further
records are ignored. Idempotent for pending, stopping, and completed subscriptions.

### logger-stream-handle!

Claims pending ownership, attaches the sink, then writes formatted records from
the Channel. Attachment and cancellation are serialized so sink removal follows
attachment. Each record flushes. Failure is debug-logged and contained locally.
Cleanup aborts the stream, reclaims the buffer, joins the watcher, queues sink
removal, and posts completion. A callback arriving after cancellation closes its
stream without attaching a sink.

### logger-stream-watch-thread

Waits for input, EOF, or error on the unused request direction, then requests
cancellation. Its reader cleanup closes the stream. It never consumes log records.

### logger-stream-remove!

Claims pending cleanup after expiry or removal, closes the queue and posts completion.
An admitted handler retains its own cleanup responsibility.

### logger-stream-stop!

Takes the subscription and NetworkControl. Removes its pending protocol, claims
pending cleanup when possible, removes the sink, closes queue/stream, waits for
completion, and joins the writer. Must run outside system log dispatch. Join failures
are contained and debug-logged.

### logger-stream-finish!

Marks the subscription done, posts its completion, then notifies the owner. Exactly
one owner calls it: unclaimed cleanup or the accepted handler's finalizer.

### Logging

Uses `/ensemble/svc/sys/logger`. Accepted stream start/stop is INFO. Publication,
stream IO failures, and contained join failures are DEBUG. The owning service logs
queue overflow at WARN. Records and credentials are not copied into diagnostics.

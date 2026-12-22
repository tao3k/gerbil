# Logger stream internals

## Overview

`:std/ensemble/svc/sys/logger/stream` connects a bounded std/log sink to an owned
Host stream. Public options and filtering are documented in the
[Logger service](../logger.md#live-log-streaming).

A live subscriber joins while the application is already producing messages.
Use [file search](search.md) to examine records from before the subscription
began.

```scheme
(import :std/ensemble/svc/sys/logger/stream)
```

### Ownership and ordering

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

### Logging

Uses `/ensemble/svc/sys/logger`. Accepted stream start/stop is INFO. Publication,
stream IO failures, and contained join failures are DEBUG. The owning service logs
queue overflow at WARN. Records and credentials are not copied into diagnostics.

## Exports

| Binding | Purpose |
| --- | --- |
| [`logger-stream`](#logger-stream) | Track a live log subscription. |
| [`!LoggerStreamStop`](#notifications), [`!LoggerStreamDone`](#notifications) | Request shutdown or report completion of a subscription. |
| [`proto:logger/stream`](#protologgerstream) | Identify local subscription messages. |
| [`logger-stream-finish!`](#logger-stream-finish) | Complete a subscription and notify its owner. |
| [`logger-stream-handle!`](#logger-stream-handle) | Accept the stream for a subscription. |
| [`logger-stream-log`](#logger-stream-log) | Dispatch a log record to a subscriber. |
| [`logger-stream-remove!`](#logger-stream-remove) | Retire a subscription before its stream is claimed. |
| [`logger-stream-request-stop!`](#logger-stream-request-stop) | Request cancellation without waiting. |
| [`logger-stream-source-level`](#logger-stream-source-level) | Look up the effective level for a log source. |
| [`logger-stream-stop!`](#logger-stream-stop) | Stop a subscription and wait for cleanup. |
| [`logger-stream-update-level!`](#logger-stream-update-level) | Change the default level for a subscription. |
| [`logger-stream-watch-thread`](#logger-stream-watch-thread) | Watch for a subscriber disconnect. |
| [`log`](#logging) | Report log streaming events and failures. |

## Reference

### Types and templates

#### logger-stream

```scheme def
(defclass logger-stream
  ((owner    :  LocalActor)
   (name     :  :string)
   (path     :? :string := #f)
   (lines    :  :fixnum := 0)
   (level    :  :fixnum)
   (default  :  :fixnum)
   (sources  :  (List (Pair :string :fixnum)))
   (records  :  Channel)
   (mutex    :  :mutex := (make-mutex 'logger-stream))
   (state    :~ (one-of pending active stopping done) := 'pending)
   (protocol :? :string := #f)
   (stream   :? Stream := #f)
   (thread   :? :thread := #f)
   (done     :  Completion := (make-completion 'logger-stream)))
  final: #t)
```

Internal class implementing Logger, LogSink, and StreamHandler independently so
interface downcasts work. Holds owner, caller-supplied sink name, dispatch level ceiling,
default/source filters, bounded Channel, lifecycle mutex/state, optional protocol,
accepted stream and handler thread, and completion. States are pending, active,
stopping, and done. The Logger service reserves the name until completion and join. Old stop
notifications are checked against the owned subscription identity before any
name-based sink removal, so they cannot affect a replacement stream.

#### Notifications

```scheme def
(defclass !LoggerStreamStop
  ((stream : logger-stream)
   (reason :~ (one-of overflow disconnect removed)))
  final: #t)
(defclass !LoggerStreamDone
  ((stream : logger-stream))
  final: #t)
```

`!LoggerStreamStop` carries the subscription and a reason: overflow, disconnect,
or removed. `!LoggerStreamDone` carries the completed subscription. Neither has a
wire reader. A duplicate retirement notification is harmless; removal is by identity.

### Constants

#### proto:logger/stream

```scheme def
(def proto:logger/stream "/sys/logger/stream/local")
```

Local notification protocol `/sys/logger/stream/local`. It is not remotely registered.

### Procedures

#### logger-stream-finish!

```scheme def
(def (logger-stream-finish! (self : logger-stream))
  => :void)
```

Marks the subscription done, posts its completion, then notifies the owner. Exactly
one owner calls it: unclaimed cleanup or the accepted handler's finalizer.

#### logger-stream-handle!

```scheme def
(def (logger-stream-handle! (self   : logger-stream)
                           (stream : Stream))
  => :void)
```

Claims pending ownership, attaches the sink, then writes formatted records from
the Channel. Attachment and cancellation are serialized so sink removal follows
attachment. Each record flushes. Failure is debug-logged and contained locally.
Cleanup aborts the stream, reclaims the buffer, joins the watcher, queues sink
removal, and posts completion. A callback arriving after cancellation closes its
stream without attaching a sink.

#### logger-stream-log

```scheme def
(def (logger-stream-log (self   : logger-stream)
                        (record : Record))
  => :void)
```

The LogSink dispatch callback. Ignores inactive subscriptions and rejected records;
uses `channel-try-put` for matching records. Overflow requests cancellation once.
It neither formats data nor waits for network IO or queue space.

#### logger-stream-remove!

```scheme def
(def (logger-stream-remove! (self : logger-stream))
  => :void)
```

Claims pending cleanup after expiry or removal, closes the queue and posts completion.
An admitted handler retains its own cleanup responsibility.

#### logger-stream-request-stop!

```scheme def
(def (logger-stream-request-stop! (self   : logger-stream)
                                  (reason : :symbol))
  => :void)
```

Atomically changes active to stopping and notifies the owning actor. Further
records are ignored. Idempotent for pending, stopping, and completed subscriptions.

#### logger-stream-source-level

```scheme def
(def (logger-stream-source-level (self   : logger-stream)
                                (source : :string))
  => (:- :fixnum))
```

Returns the exact-source override, otherwise the first matching `/*` rule, otherwise
the default. It does not change or override process/source admission levels.

#### logger-stream-stop!

```scheme def
(def (logger-stream-stop! (self    : logger-stream)
                         (control : NetworkControl))
  => :void)
```

Takes the subscription and NetworkControl. Removes its pending protocol, claims
pending cleanup when possible, removes the sink, closes queue/stream, waits for
completion, and joins the writer. Must run outside system log dispatch. Join failures
are contained and debug-logged.

#### logger-stream-update-level!

```scheme def
(def (logger-stream-update-level! (self  : logger-stream)
                                  (level : :fixnum))
  => :void)
```

Updates the default filter under the subscription mutex and recomputes the dispatch
ceiling from that default and the explicit source overrides. Used by LogSink's
`set-level!`; explicit overrides remain unchanged.

#### logger-stream-watch-thread

```scheme def
(def (logger-stream-watch-thread (self   : logger-stream)
                                 (stream : Stream))
  => :void)
```

Waits for input, EOF, or error on the unused request direction, then requests
cancellation. Its reader cleanup closes the stream. It never consumes log records.

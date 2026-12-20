# Logger service

`:std/ensemble/svc/sys/logger` owns the Server's rotating log sink and additional
configured sinks. Administration uses an actor; ordinary log records go directly
through `:std/log`. The Server determines service startup and shutdown order.

## Exports

| Export | Reference |
| --- | --- |
| `actor:/sys/logger`, `proto:/sys/logger` | [Actor and protocol](#actor-and-protocol) |
| `sink:/system/log/rotate` | [Primary sink](#primary-sink) |
| `LogFileConfig` | [File configuration](#logfileconfig) |
| `LogSearchConfig` | [Search limits](#logsearchconfig) |
| `LogStreamConfig` | [Live stream limits](#logstreamconfig) |
| `log-source-levels?` | [Stream filter contract](#log-source-levels) |
| `search-limit?` | [Search limit contract](#search-limit) |
| `positive-ttl?` | [TTL contract](#positive-ttl) |
| `LoggerSinkConfig` | [Additional sink configuration](#loggersinkconfig) |
| `LoggerConfig` | [Service configuration](#loggerconfig) |
| `LoggerSinkStatus`, `LoggerStatus` | [Status snapshots](#status-snapshots) |
| `LogFile` | [File inventory](#logfile) |
| `LogDownload` | [Download ticket](#logdownload) |
| `LogMatch`, `LogSearchCursor`, `LogSearchPage` | [Search results](#search-results) |
| `Logger` | [Client interface](#logger) |
| `new-logger` | [Client constructor](#new-logger) |
| `new-logger-params` | [Actor parameters](#new-logger-params) |
| `logger-exit-on-error` | [Default failure policy](#logger-exit-on-error) |
| `new-logger-file-sink` | [Rotating sink factory](#new-logger-file-sink) |

## Ownership and lifecycle

Only one owning Logger service may run in a process. It uses the existing system
logger so previously created source loggers keep working. Existing sinks are
preserved and are not adopted for cleanup. A configured name that is already in
use is an error.

The supervisor owns the service actor, reserves its name during initialization,
and registers it after readiness. The service runs in its own directory. It queues
sink attachment through `add-system-sink!`, which starts the sink on the system
logger thread before dispatching records to it. All initially configured sinks
must report startup before the readiness completion is posted. An initial startup
failure fails the service even if the custom error hook returns.

Each sink has an unbounded lifecycle channel and a small actor forwarding its
events into the service mailbox. The service owns and joins these actors. A terminal
event ends its forwarding actor; each restart gets a fresh sink and channel.

On sink failure, the service queues removal before invoking policy, retains an
exception string for inspection, and marks the sink failed. Removal makes the
system logger stop dispatching to that sink and call its `stop!`, releasing the
failed worker and queued records. Required-sink failure invokes `on-error` in an
owned actor so inspection and administration remain responsive. Optional-sink failure is
reported directly to the console. A failed optional sink does not degrade the
service's aggregate state.

The default policy reports a critical message directly to the console and exits
the process with status 1. A custom procedure can alert an administrator and return,
leaving the service available for repair. Hooks must eventually return: shutdown
joins them. An exception from a custom hook invokes the default fatal policy.

Recovery uses `Supervisor.restart!` (and the future Server implementation's
`restart!` method). It stops dependent services first, joins the Logger's cleanup,
creates a fresh service actor from its ActorParams, and restarts dependents after
readiness. There is no separate sink-restart RPC. Runtime level changes and dynamic
attachments are not persisted; a new incarnation starts from its supplied configuration.
A blocked error hook must return before replacement can complete.

Normal actor-control shutdown rejects pending attachment replies, queues
removal of owned sinks, and joins event-forwarding and policy actors. The system
logger owns sink shutdown and completes it in mailbox order; no removal
acknowledgement is added. The service releases process ownership and leaves the
existing process logger and pre-existing sinks intact. It does not coordinate other
services or implement a stop-last rule.

## Extending sink types

Supply `factories:` as an association list from kind symbols to procedures:

```scheme
(lambda (name options events) => LogSink)
```

The factory constructs an unstarted sink with the supplied name. It may validate
its own serializable options. `start!` and `stop!` must be idempotent. A successful
start emits `(startup name)`; a failed start emits `(startup-error name exception)`
and raises. After startup, failure emits `(error name exception)` and normal stop
emits `(shutdown name)`. There is exactly one terminal event. The sink must release
its worker/resources on stop and must not close the caller-owned channel.

The built-in `rotate` factory is always available. Extra factories are supplied
locally by the Server or application; actor requests cannot supply executable
procedures. This permits a future log-upload sink without changing the service
protocol. Attachments and level changes are runtime operations; persistence remains
explicit through the Server's configuration utilities.

## Log inventory and downloads

`list-logs` lists the selected owned file sink's active file and retained archives,
in filename order. Names are relative to that sink's log directory. Sizes and
modification times are observations: rotation and retention can change the inventory
before the next request. Unrelated files, directories, symlinks, and gzip output
still being compressed are excluded. A failed compression output remains excluded
for that sink's lifetime.

`get-log` selects one name and returns a `LogDownload`. It opens the file, captures
its length with the existing Seeker interface, and supplies a delimited Reader to
[`serve-data!`](../proto/data.md#serve-data). Holding the descriptor preserves the
selected inode across rotation and deletion. Later appends are excluded. The
snapshot contains bytes already written to the file; the request does not flush
buffered records or wait for a complete final log record. Files removed before open
produce an actor error; the client can refresh the inventory and select again.

The one-shot download grant is issued to the request's authenticated source Host.
Local callers use the owning Host's DID. The caller cannot request a grant for
another audience. `LoggerConfig.download-ttl` bounds unclaimed transfers, defaulting
to 300 seconds. The existing data handler owns the Reader after publication and
closes it after transfer, expiry, removal, or Host shutdown. An issued snapshot is
independent of later Logger service restarts.

Plain files, including the active log, use zlib for transfer. Existing gzip archives
use no additional transfer compression. `open-data-reader` removes wire compression;
it returns the original file bytes, so a gzip archive remains a gzip archive.

```scheme
(using ((download (logger.get-log "gerbil.log") : LogDownload)
        (reader (open-data-reader host server-did download.transfer) : Reader))
  (unwind-protect!
    (io-copy! reader destination)
    (reader.close)))
```

The standard rotating sink implements the internal
[LogFiles capability](logger/files.md). Other sink types can provide it as well;
operations against sinks without file access return an actor error.

## Paginated log searches

`search-logs` compiles a regular expression with `:std/text/pregexp` and searches
the selected sink's current inventory in filename order. It matches individual
UTF-8 lines without their newline separator. Each match includes the file basename,
one-based line number, and full line text. Gzip archives are decompressed as they
are scanned; plain files are read directly.

The initial request opens finite snapshots of all selected files. An owned search
actor retains those Readers and its scan position. The cursor contains that actor's
Handle and a delegation token for its unique interaction protocol.
The Logger joins retiring search actors without propagating their failures into
its own failure policy. Join errors are logged and tracking is always removed.
Service cleanup uses `shutdown-actor`, then the same contained join; a failed
search child cannot prevent other Logger resources from being cleaned up.
Rotation, retention deletion, and later appends do not change the opened input.
This is a sequence of per-file snapshots, not an atomic snapshot of the entire
directory. A file disappearing before open fails the request and closes snapshots
already acquired. As with downloads, buffered records are not flushed for a search.

`search-next` returns the next page. A false `cursor` means the search is finished;
an empty page with a cursor means the scan budget was reached without a match.
Reaching a page limit at EOF can require a final empty page to discover completion.
`close-search!` releases a cursor early. Completion, failure, expiry, and service
shutdown also close every retained Reader. Terminal replies release capacity before
reaching the caller. Retrying a page request advances the cursor again; pages are
not replayed after a client timeout.

The grant is issued to the authenticated requesting Host. Continuation and close
requests go directly to the search actor using the grant as their authorization
hint. Host authorization checks the capability before remote delivery; knowing
the protocol alone is insufficient. Another actor on the client Host can use the
cursor, and delegation follows ordinary UCAN rules. Direct in-process routing
follows the existing ActorHost trust model. Search requires an owning Host, as
downloads do.

The subactor's mailbox serializes concurrent requests. The token supplies both the
protocol and expiry; neither is duplicated in the cursor. Its expiry is fixed by
the service's TTL, independently of the initiating RPC timeout. The client bounds
each request by its ordinary timeout and the grant expiry. Expired or terminated
actors use normal actor error/timeout behavior. Configuration and returned objects
are immutable by convention, including when client and service share a process.

`LogSearchConfig` bounds open searches, files, page text, match count, and characters
scanned per page. Zero disables the corresponding limit. A line reaching a nonzero
`page-chars` is rejected instead of truncated; increase or disable that limit to
search longer records. Scan budgets and expiry are checked
between lines: they do not preempt a single expensive regexp match. Keep page limits
within the Host's message-size limit, allowing for UTF-8 encoding, names, and record
overhead. Searching runs in its own actor so file IO does not occupy the service's
administrative receive loop.

The service consumes sink lifecycle events; it does not monitor or restart the
process-wide dispatch thread.

## Live log streaming

`stream(name, level, sources = [])` returns a capability-scoped `DataTransfer` with
`live: #t` and `encoding: 'none`. Open it with `open-data-reader` and close the
returned Reader when finished. The server attaches a dynamic LogSink only after
successful one-shot admission. No records are retained for an unclaimed ticket.
The live transfer keeps the client's write direction open, allowing the server to
detect disconnects even when no records are being logged.

Records use the existing `format-log-line` UTF-8 text representation, flushed after
each record. This preserves ordinary log formatting, including embedded newlines;
it is not a structured record framing protocol. Wrap the reader with a
BufferedReader to use `read-line-utf8`.

The caller supplies the exact sink name. It is reserved by the service as soon as
the ticket is issued; collisions with another pending stream, an owned sink, or an
already attached process sink are rejected. `status` includes pending streams as
`starting` and active streams as `running`; `sinks` lists them once attached.
`set-sink-level!` updates the stream's default filter while preserving explicit
source overrides, both before connection and while running. Its status level is
the current default. `remove-sink!` cancels an unclaimed ticket or stops and joins
an active stream before replying, releasing the name for reuse.

```scheme
(def transfer (logger.stream "admin-tail" INFO))
;; Open transfer with open-data-reader, then adjust or stop it by name:
(logger.set-sink-level! "admin-tail" DEBUG)
(logger.remove-sink! "admin-tail")
```

`sources` is an association list of `(name . level)` pairs. An exact source name
wins over subsystem rules. Names ending in `/*` match descendants with the slash
boundary preserved. The first matching subsystem rule wins, as in std/log's
initialization options; unmatched names use the supplied default `level`. For
example, `ERROR` with `(("/app/*" . DEBUG) ("/app/db" . WARN))` includes debug
records below `/app/`, except `/app/db`, whose threshold is WARN. Source and
process-wide log levels still gate records before stream filtering. Subscriptions
do not change either global setting.

The sink filters and tries to enqueue records on a bounded Channel. The Host
handler formats and writes them outside the system logger thread. On overflow,
the sink stops admitting records and asks its owning service to abort the stream;
it never blocks system dispatch on queue space or network IO. This is a live,
lossy-on-disconnect view: queued records may be discarded on overflow or shutdown.
Use stored logs for durable retrieval. A stream failure does not invoke the
required rotating sink's failure policy.

The configured TTL bounds both ticket admission and active stream authority.
Expiry, client disconnect, and service shutdown release the sink, queue, stream,
and owned watcher. The service joins active handlers before it finishes shutdown.
Capacity includes both unclaimed tickets and active subscriptions. A stalled peer
cannot prevent service shutdown.

### Follow an application’s active log

`Logger.follow-log(name, lines = 20, sink = sink:/system/log/rotate)`
returns a one-shot live `DataTransfer` for the requesting client. Zero lines
starts at EOF. Closing the reader cancels the transfer, including while the
file is idle. The stream follows the configured active filename across
rotation. The same stream capacity and ticket lifetime apply as for
`Logger.stream`. [File access](logger/files.md)

## Reference

### Actor and protocol

`actor:/sys/logger` and `proto:/sys/logger` both contain `"/sys/logger/v0"`.
The ordinary `proto:/actor/control` protocol supplies `!Status`, ping, and shutdown. Host
capabilities govern remote calls; the service adds no alternate authentication path.

### Primary sink

`sink:/system/log/rotate` is `"/system/log/rotate"`. This required rotating sink is
created from `LoggerConfig.file` and cannot be removed through the client interface.
Recovery restarts its owning service through the supervisor.

### LogFileConfig

Plain format-readable configuration, with `defobject-untaint` support:

| Field | Default | Meaning |
| --- | --- | --- |
| `directory` | `"log"` | Directory, relative to the service directory unless absolute |
| `file` | `"gerbil.log"` | Active log filename |
| `level` | `INFO` | Sink threshold |
| `size` | 4 MiB | Rotation trigger in bytes |
| `backlog` | 16 MiB | Aggregate retained archive limit in bytes |
| `flush` | .1 | Idle flush interval in seconds |
| `compression` | `gzip` | `gzip` or `none` |

Class contracts require nonnegative integer sizes and a positive finite real flush interval.
The factory expands the
directory before handing the sink to the system logger. Configuration objects are
immutable by convention once supplied to the service.

### LoggerSinkConfig

Fields: `name` (string), `kind` (symbol, default `rotate`), `options` (a serializable
factory-specific object, default `LogFileConfig`), and `required` (boolean, default
false). Names are unique across the process logger. Initial configured sinks live
in `LoggerConfig.sinks`; the same object is used by `attach-sink!`.

### LoggerConfig

Fields: `level` (process threshold, default `INFO`), `file` (`LogFileConfig`),
`sinks` (list of additional `LoggerSinkConfig` objects, default empty), and
`download-ttl` (positive fixnum seconds, default 300), `stream`
(`LogStreamConfig`), and `search`
(`LogSearchConfig`, with its default limits).
The Server reads/passes this object; runtime factories and policies are separate.

### LogSearchConfig

Format-readable search limits shared by searches started by this service:

| Field | Default | Meaning |
| --- | --- | --- |
| `ttl` | 300 | Fixed lifetime in seconds from admission; positive fixnum |
| `page-matches` | 100 | Maximum matches returned in one page |
| `page-chars` | 16384 | Maximum returned text characters; individual lines must be shorter |
| `scan-chars` | 1048576 | Per-page scan budget, charged by line length plus one separator |
| `max-files` | 64 | Maximum selected files held by one search |
| `max-searches` | 8 | Maximum concurrent searches in the service |

All limits except `ttl` are nonnegative fixnums; zero means unlimited independently
for each field. TTL remains positive. A scan can exceed its character budget by one
line, whose length is bounded only when `page-chars` is nonzero. At most one matching
line is retained for the next page when
it does not fit the remaining page space. Inventory exceeding `max-files` is rejected;
it is not silently truncated. Expiry is not extended by continued use.

### LogStreamConfig

Format-readable limits for live log subscriptions. All fields are positive fixnums:

| Slot | Default | Meaning |
| --- | --- | --- |
| `ttl` | 300 | Grant and stream authority lifetime in seconds |
| `buffer` | 256 | Maximum queued records per stream, excluding the record being written |
| `max-streams` | 16 | Maximum pending plus active subscriptions |

The queue bounds record references, not serialized bytes. Records may have large
messages or data; they are borrowed from system dispatch and must not be mutated.

### log-source-levels?

Contract macro accepting a proper list of pairs with string keys and fixnum values.
Used by the public `stream` method and its wire-readable `!Stream` request.

### Status snapshots

`LoggerStatus` contains `state` (`starting`, `running`, or `failed`) and `sinks`, a
list of `LoggerSinkStatus` snapshots for owned sinks and pending/active streams. Each sink snapshot contains
`name`, `level`, `required`, `state`, and `exception` (string or false). No low-level
sink, thread, channel, or exception object is returned to the client.

### search-limit?

Contract macro accepting nonnegative fixnums, used by `LogSearchConfig` limits.

### positive-ttl?

Contract macro accepting positive fixnums, used by search and download TTLs.

### LogFile

A readable inventory record with `name` (basename), `size` (nonnegative bytes),
`modified` (Unix seconds), `active` (boolean), and `compression` (`none` or `gzip`).
It exposes no absolute server path. Inventory metadata is an observation, not a
reservation or immutable snapshot.

### LogDownload

A readable result containing `name`, captured `size`, file `compression`, and a
`DataTransfer` in `transfer`. `size` counts the original file bytes, before any
wire compression. `transfer.encoding` is `zlib` for plain files and `none` for gzip
archives. The ticket is single use and expires at `transfer.token.expire`.

### Logger

A borrowed client facade; it has no close method or ownership of the service.

| Method | Result/effect |
| --- | --- |
| `status` | `LoggerStatus` for owned sinks |
| `list-logs [sink]` | List of `LogFile` records; defaults to the primary sink |
| `get-log name [sink]` | One `LogDownload`; defaults to the primary sink |
| `stream name level [sources]` | Live `DataTransfer`; source overrides default to an empty list |
| `search-logs pattern [sink]` | First `LogSearchPage`; defaults to the primary sink |
| `search-next cursor` | Next page of the retained search |
| `close-search! cursor` | Close the retained search and release its snapshots |
| `level` / `set-level! level` | Read/change the process threshold |
| `sources` | Current process source names |
| `set-source-level! name level` | Change a named source threshold |
| `sinks` | Current process sink names, including pre-existing sinks |
| `set-sink-level! name level` | Change a named sink threshold |
| `attach-sink! config` | Start/attach a configured sink and wait for startup |
| `remove-sink! name` | Remove an owned additional sink or cancel a named stream |

Owned sink levels, failure details, and required flags are available through
`status`. Removal returns after it is queued. It does not wait for sink shutdown.

### Search results

All search result records support the format reader and wire serialization:

- `LogMatch`: `name` (basename), `line` (positive one-based integer), `text` (full
  matching line without its newline).
- `LogSearchCursor`: `peer` (the search actor's Handle) and `token` (the delegation
  grant, including protocol and expiry). Service restart terminates the actor.
- `LogSearchPage`: `matches` (list of `LogMatch`) and `cursor` (continuation or false).

Expired or closed cursors and unauthorized remote requests produce actor errors
or ordinary RPC timeouts if termination races delivery.
Invalid patterns and snapshot/read failures also produce actor errors without
failing the Logger service.

### new-logger

`(new-logger peer timeout: default-reply-timeout) => Logger` constructs the client
for a local actor or a remote Handle. Remote calls use the current ActorHost.

The interface methods use an internal `defcall-actor` procedure. They unwrap `!OK`
and raise `ActorError` for `!Error`; ordinary actor RPC timeout behavior is preserved.
Request expiration does not cancel an already admitted sink operation. The internal
protocol module defines one typed message per operation (`!Stream`, `!ListLogs`, `!GetLog`,
`!SearchLogs`, `!SearchNext`, `!SearchClose`, `!GetLevel`, `!SetLevel`,
`!GetSources`, `!SetSourceLevel`, `!GetSinks`, `!SetSinkLevel`, `!AttachSink`, and
`!RemoveSink`). They are format/wire readable. Status uses the shared actor-control
`!Status` request; the Logger facade does not export these internal request types.

### new-logger-params

`(new-logger-params [config] directory: ... factories: [] on-error: logger-exit-on-error)`
returns `ActorParams` named `actor:/sys/logger`, with temporary restart policy.
The default directory is `(service-directory actor:/sys/logger)`, resolved from
`current-server-directory`. The service creates it if necessary. Pass the result
to the Host supervisor; the run procedure accepts its readiness completion.

### logger-exit-on-error

`(logger-exit-on-error exception)` reports directly to the console and exits with
status 1. Pass an alternative procedure to `new-logger-params` to retain a degraded
service for administrative recovery.

### new-logger-file-sink

`(new-logger-file-sink name options events) => LogSink` is the built-in `rotate`
factory. It accepts `LogFileConfig` and delegates logging and lifecycle to
`new-log-rotate-sink`, adding the internal LogFiles interface for inventory and
snapshots. Its gzip callback marks unfinished output without changing rotation,
flushing, or lifecycle events. The service/system logger owns starting and stopping
its result.

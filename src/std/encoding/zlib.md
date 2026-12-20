# Zlib Encoding

`:std/encoding/zlib` provides zlib and gzip compression, decompression, and
persistent compressed I/O streams. It is available when Gerbil is built with zlib.

## Exports

| Export | Reference |
| --- | --- |
| `DeflateWriter` and generated interface bindings | [DeflateWriter](#deflatewriter) |
| `open-deflate-writer` | [open-deflate-writer](#open-deflate-writer) |
| `open-deflate-gz-writer` | [open-deflate-gz-writer](#open-deflate-gz-writer) |
| `open-inflate-reader` | [open-inflate-reader](#open-inflate-reader) |
| `compress` | [compress](#compress) |
| `compress-gz` | [compress-gz](#compress-gz) |
| `uncompress` | [uncompress](#uncompress) |

## Stream Boundaries And Ownership

The deflate constructors return actual `Writer` views, not `DeflateWriter` views.
Existing `:- Writer` bindings remain valid. A checked `: DeflateWriter` cast of
the returned view exposes `flush`; both views refer to the same compressor.

Explicit flushing completes `Z_SYNC_FLUSH`, making all preceding input decodable
without waiting for close. It preserves the dictionary and then flushes the
underlying writer if that writer implements `BufferedWriter`. It does not finish,
close, or reset the stream. Repeated flushes without new input succeed and do not
append further markers once the preceding flush has completed.

The existing `flush: #t` option sync-flushes each nonempty write. It does not
separately flush a downstream `BufferedWriter`; use explicit `flush` for that.
Empty writes remain no-ops. The default `flush: #f` allows callers to choose
message or batch boundaries explicitly. Sharing a dictionary across messages
also shares compression history; applications must consider compression side
channels before mixing secrets and attacker-controlled input.

Close retains `Z_FINISH`: it writes the final compressed bytes and checksum,
flushes a buffered sink, closes the underlying writer, ends the compressor, and
releases its foreign state and cached buffer. The wrapper becomes terminal before
finishing starts. Even if finishing output or the buffered sink's flush raises,
close attempts downstream close and releases the compressor's native state and
buffer. The original finishing exception propagates unchanged, including raised
`#f`; ordinary secondary cleanup exceptions do not replace it. Underlying close
errors remain suppressed.
The internal `DetachableBuffer` implementation instead finishes and releases the
compressor without closing the sink, as used by `compress`.

Both operations are idempotent after success or failure: repeated close/detach does
not retry finalization, downstream close, or storage release. Flush and write
(including empty writes) after close or detach raise `Closed`. Cleanup uses
`unwind-protect!`: supplied writer calls must not escape their continuation.
Continuation escape is outside this cleanup contract.

These streams are not internally synchronized; callers must serialize write,
flush, detach, and close. Write/flush compression and downstream I/O failures propagate.
Flushing is not transactional and offers no rollback or retry guarantee after
partially publishing output. Finalization failure is terminal, not an invitation
to retry publication.

## Implementation And Verification

Checkpoint 0 repaired writer close/detach retirement on finalization failure.
An eight-core incremental stdlib build passed, followed by all 13 cases in
`./build.sh test -v 5 std/encoding/zlib-test.ss` and both modules in
`./build.sh test std/io/msg/... std/ensemble/host/codec-test.ss`.
The new case exercises eight combinations of close/detach, direct/buffered finishing
failure, and symbol/false exceptions; it observes native release, cache return,
ownership, terminal state and repeated retirement. Native `deflateEnd` failure and
reporter failure are source-audited rather than fault-injected. IO methods now have
an explicit nonescaping control-flow contract in `io/interface/base.ss`.
The results below describe earlier compression/inflate increments, not additional
Checkpoint 0 execution.

The shared deflate loop continues with empty input when zlib fills the output
buffer. Consuming all input alone does not establish sync-flush completion.
Only `Z_BUF_ERROR` with no input remaining and no input/output progress is accepted
as normal completion; other errors still raise. Output buffers have a minimum
capacity of seven bytes, following zlib's requirement for more than six bytes of
space to avoid repeatedly emitting sync markers with tiny buffers. Requested
sizes are allocation hints, also subject to buffer-cache rounding.

Caller audit (2026-09-18): the live callers are `compress` and the HTTP response
writer in `net/http/server/request.ss`. Ordinary responses finish on close;
streaming responses retain `flush: #t`. Their chunked sink already flushes its
underlying buffered writer on each chunk. The historical ensemble caller under
`src/v0.19-WIP` is not a live build target. No callers were migrated, and no actor
remote routing was implemented.

Verification used passing MCP balance and actual-source import expansion checks
after each edit, followed by `GERBIL_BUILD_CORES=8 make stdlib`. The existing test
runner worked without a tools rebuild. No full build, clean, or shared-tree
`gxc -S` was used. Explicit interface exports avoid the checkout's known
`interface-out` illegal-export expansion bug.

This command passed all 13 cases:

```sh
./build.sh test -v 5 std/encoding/zlib-test.ss std/net/http/common/chunked-test.ss std/net/http/http-test.ss std/io/bio/writer-test.ss
```

The six zlib cases include the existing small/large zlib and gzip round trips,
4,800 deterministic write/flush boundaries across both formats and buffer-size
hints from zero to 32 KiB, constructor view/cast checks, decoding before close,
complete sync markers, repeated no-input flushes, dictionary retention, automatic
flush compatibility, downstream buffered publication, close, and detach ownership.
The zlib FFI security scan reported no findings.

The subsequent message-I/O integration repair corrected the inflate Reader loop:
it drains pending decoded output before fetching more compressed input, does not
confuse a consumed header/sync marker with EOF, and satisfies `need` or raises.
Each retry consumes input, produces output, or fetches another bounded input chunk;
no-progress with unconsumed input raises rather than spinning. No compressor or
resource-lifecycle behavior was refactored.

Four new zlib regression cases were run and failed before the repair; those plus
two additional EOF/corruption cases pass after the fix. They cover independently
fragmented transport and inflate buffers, zlib/gzip, positive minimum reads,
repeated sync flushes, one-byte output
reads, underlying errors, tolerant unfinished EOF and corrupt input. The message
integration sweeps 15 transport/buffer combinations, including one-byte fragments,
with an oversized skipped frame followed by two decoded serde messages.

After sequential 8-core `make stdlib` and `make tools`, the following command passed
**165 cases across 11 modules**, including 12 zlib and 21 message-I/O cases:

```sh
./build.sh test -v 5 std/io/msg/... std/io/bio/... std/encoding/zlib-test.ss std/serde/... std/actor/...
```

The final harness reported `OK`, and the security scans and whitespace checks
passed. The earlier 13-case result above records the original deflate work;
HTTP server compliance tests were not rerun for the inflate repair.

A broader run additionally including `std/net/http/server/server-test.ss` failed
on HTTP request validation and `100 Continue` tests (missing responses, unexpected
statuses, and timeouts). Those request paths do not use compression. They were
not repaired or baseline-rebuilt as part of this change, so the full HTTP wire
suite is not claimed as passing.

## Reference

### DeflateWriter

An interface inheriting `Writer`, adding `(flush) => :void`. Inherited `write`
and `close` retain the `Writer` contract. The public generated bindings include
the interface constructor, predicates, checked conversion helpers, type metadata,
and `DeflateWriter-write`, `DeflateWriter-close`, and `DeflateWriter-flush`.
Use a checked cast of a deflate constructor's returned `Writer` to access it.
Its flush, ownership, error, and synchronization semantics are described above.

### open-deflate-writer

`(open-deflate-writer writer [buffer-size] gzip: #f compression: -1 flush: #f) => Writer`

Accepts a `Writer`-compatible sink. `buffer-size` is a nonnegative fixnum,
defaulting to 32768. `gzip:` selects gzip instead of zlib framing. `compression:`
is a zlib compression level (default -1; levels 0 through 9 are also supported).
`flush:` selects automatic per-write sync flushing. Invalid native compression
parameters raise a zlib error. The returned `Writer` is castable to `DeflateWriter`.

### open-deflate-gz-writer

`(open-deflate-gz-writer writer [buffer-size] compression: -1 flush: #f) => Writer`

Equivalent to `open-deflate-writer` with `gzip: #t`, including ownership and the
checked `DeflateWriter` cast.

### open-inflate-reader

`(open-inflate-reader reader [buffer-size] strict: #f) => Reader`

Wraps a `Reader`-compatible source and automatically recognizes zlib or gzip
framing. The default buffer size is 32768. Closing the wrapper closes the source
and releases decompression state. Sync-flushed data can be read before the
compressed stream is finished; a flush boundary is not a message framing API.

For a nonempty output range, `read` returns nonzero decoded data satisfying `need`,
or zero at EOF when `need` is zero. Reaching compressed-source EOF or the native
stream end before satisfying `need` raises premature end of input. Fragmented
headers and flush markers do not cause false EOF, and pending decoded output is
drained before source EOF is reported. Native and underlying read errors propagate.

For compatibility, EOF is still tolerated without a complete trailer when the
minimum read has been satisfied. Empty and header-only unfinished sources can
therefore return zero with `need = 0`; this is not strict stream validation.
Set `strict: #t` to require a complete compressed stream, including its trailer.
Premature source EOF then raises even when `need` is zero. Upload receivers use
this mode before publishing received files. Existing callers retain tolerant EOF
behavior unless they opt in.

### compress

`(compress data gzip: #f compression: -1) => :u8vector`

Compresses a u8vector into a complete zlib stream, or gzip stream with `gzip: #t`.
It finishes the compressor and returns an independently owned output u8vector.

### compress-gz

`(compress-gz data compression: -1) => :u8vector`

Equivalent to `compress` with `gzip: #t`.

### uncompress

`(uncompress data) => :u8vector`

Decompresses zlib or gzip bytes into a u8vector. This reader-based convenience
operation can return the available data from a sync-flushed, unfinished stream;
it is not a strict end-of-stream/trailer validation API.

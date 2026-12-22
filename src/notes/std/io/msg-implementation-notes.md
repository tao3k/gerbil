# Message I/O Review Notes

## Borrowed Payload Access (2026-09-19)

Added MessageWriter.payload-buffer/payload-length for in-place finalization of
already admitted unpublished bytes, and MessageReader.payload-buffer for filling
the current unread frame in existing storage without consuming its cursor. Payload
starts at offset four; the prefix and spare capacity are not caller workspace.
Borrowing ends on message retirement/failure/close. Reader scratch mutations must
be restored before normal reads. See [API](../../../std/io/msg.md#borrowed-payload-storage).

Three additional cases cover writer patching without publication, reader fill and
reuse without consumption, and oversize/truncated input guards. All 27 message-IO
cases passed with the range-crypto/Host codec focused run, then all 40 modules in
the combined regression passed. See the [Host checkpoint](../ensemble/host/implementation-notes.md)
for commands and build-interruption recovery. Balance/source-expansion checks passed;
verification is Linux 64-bit, not new platform QA. Existing borrowed-view close and
controller ownership rules are unchanged.

## Fixnum Arithmetic Verification (2026-09-19)

Audited production `msg/*.ss` and `interface/msg.ss`. Delimiter remaining/limit
slots and all internal delimiter arithmetic now use fixnums. Arbitrary nonnegative
integer API limits remain accepted: construction caps them at the portable payload
ceiling, nested construction at the parent's remaining count, before narrowing.
Buffer-capacity rounding now uses `fxlength` rather than `integer-length`.

The only remaining generic arithmetic expressions in these production modules are
the two boundary `min` calls for potentially bignum delimiter arguments, the raw
decoded-u32 ceiling comparison before narrowing, and the attempted write-size sum
on the error path, which can overflow a fixnum. `MessageSizeError` retains integer
fields for those rejected sizes. No writer or interface source changes were needed.

Extended the existing large-limit delimiter regression with peek, available,
nested bignum limits, bulk read, put-back and skip. No test arithmetic cleanup was
performed. Fresh MCP processes supplied passing pre/post-edit balance checks;
utility syntax passed MCP. Reader/test MCP source expansion encountered incompatible
compiled dependencies, so full source-module expansion passed through `./run.sh gxi`
before building/testing. Security scans and the assertion audit found no issues.

After conflict checks, these commands completed successfully and sequentially:

```sh
GERBIL_BUILD_CORES=8 make stdlib
GERBIL_BUILD_CORES=8 make tools
./build.sh test -v 5 std/io/msg/... std/io/bio/... std/serde/... std/actor/...
```

The harness reported **156 passing cases across 10 modules**, including **24 message
cases** with persistent-zlib integration enabled, followed by `HARNESS-OK` and `OK`.
Only the existing `std/net/request` deprecation warning appeared in the builds.
No HTTP compliance tests, 32-bit runtime tests or maximum-sized allocations were
run. Zlib source and unrelated `.pi/` content were untouched; no commit or push.

## Current Build And Verification (2026-09-18)

Vyzo authorized the scoped indentation pass, builds and tests. This checkpoint
supersedes the paused/unexecuted status recorded in the historical reviews below.
The no-op borrowed-view ownership contract, portable hard ceiling 268435452,
required positional limits, full rounded buffers and removed facade are preserved.

Aligned reader `implement` method bindings, production argument/slot columns and
obvious one-space indentation slips in msg reader/writer/api/util and msg tests.
No wholesale formatter was used. The interface needed no indentation changes.
All Scheme edits had fresh MCP balance baselines and immediate post-edit balance
and full actual-source syntax expansion, using fresh MCP stdio processes because
the connected server was unresponsive.

The first stdlib build failed expanding the recent size-error macro:
`Bad syntax; invalid match target MessageSizeError`. `cut` with `<...>` expands
through `apply`, which requires a procedure rather than the class syntax binding.
The sole behavioral repair was changing that reference to the generated
`make-MessageSizeError` procedure. `defraise/context`, the message, size/limit
fields, context and irritants remain intact. No other production logic changed.
The earlier MCP source expansion had not caught this build-environment difference.

After confirming no builder remained, the retry and tools build ran sequentially:

```sh
GERBIL_BUILD_CORES=8 make stdlib
GERBIL_BUILD_CORES=8 make tools
./build.sh test -v 5 std/io/msg/... std/io/bio/... std/encoding/zlib-test.ss std/serde/... std/actor/...
./build.sh test -v 5 std/io/file-test.ss std/io/util-test.ss std/io/socket/...
```

Both final builds exited successfully with `[*] Done`. The tools build emitted
the existing `std/net/request` deprecation warning. Build-conflict checks passed
before each build; no concurrent builders, clean build or core rebuild was used.

- Requested harness: **168 CASE-OK, 11 MODULE-OK, HARNESS-OK and OK**, no failures.
- Message coverage: **24 cases**, comprising 23 generic cases and the enabled
  persistent-zlib case. This now executes the revised borrowed-close and hard-ceiling
  regressions, including finite oversize skipping and fatal over-ceiling headers.
- Additional I/O harness: **28 CASE-OK, 4 MODULE-OK, HARNESS-OK and OK**, no failures.
- Combined: **196 passing cases across 15 modules**. HTTP compliance tests were
  neither run nor modified.

Logs are `/tmp/opencode/msg-ceiling-stdlib.log` (initial failure),
`msg-ceiling-stdlib-fixed.log`, `msg-ceiling-tools.log`, `msg-ceiling-tests.log`
and `msg-ceiling-io-tests.log` in the same directory. A build-local inline probe
also verified the size-error message, fields, context and exact irritants. Its
initial string-only context expectation was corrected: locationless `-e` forms
properly use the symbol `top`, not a source-location string. No source change was
needed for that probe. A post-build MCP probe importing broad `:std/io` encountered
an environment binding failure (`@flock-direction`); importing the actual narrow
interface source expanded successfully, and runtime verification used `./run.sh gxi`.

MCP static security scans found no issues in all six msg Scheme files or the zlib
implementation/tests. The msg assertion audit passed. Whitespace checks cover
tracked changes and untracked msg sources/docs. Existing `.pi/` content and zlib
fixes were left untouched. No commit, push or Host/Network integration was done.

Verification ran on `(x86_64 pc linux-gnu)` with fixnum width 61. There is **no
32-bit runtime claim**, maximum-sized allocation test, allocation-exhaustion
injection, or long-running concurrency/performance stress result. Portable bounds
are justified from the bundled Gambit representation and finite boundary fixtures.

## Prior Hard Ceiling Review (2026-09-18)

The portable payload ceiling is now exported as `maximum-message-size-limit`,
268435452 (`2^28 - 4`). The bundled `gambit.h.in` establishes two tag bits for
32-bit objects and a signed 30-bit fixnum maximum of `2^29 - 1`; the largest
representable power-of-two frame capacity is `2^28`. See msg.md for source lines.
The old native-width-dependent maximum and unrestricted u32 skip policy are
superseded. Required positional limits, full rounded limit + 4 allocation, the
future Host default 262140, no-op borrowed closes and the removed facade are unchanged.

The reader decodes the u32 once as a generic integer, rejects above-ceiling
announcements with MessageSizeError carrying the hard ceiling, and marks itself
failed before raising. Such frames cannot be skipped. Within-ceiling oversize
remains announced/skippable. Controller remaining, announced and consumed state
and arithmetic are fixnum-only; delimiter limits remain generic nonnegative
integers. Bulk writes compare against remaining capacity before addition and
compute a potentially bignum attempted size only on the error path.

New regression sources cover exact ceiling validation/rounding without giant
allocation, exact ceiling announcement with tiny storage, ceiling + 1, 1 GiB and
u32-max fatal headers, closed-state and ownership after rejection, generic large
delimiter limits, and cumulative write-size error fields. Finite within-ceiling
oversize fixtures retain skip/resynchronization and failed-skip coverage.
At this review checkpoint these tests and the revised ownership tests were
unexecuted; no build, compilation or test execution had been performed for the
revision. The current verification section above supersedes that status.
No 32-bit runtime verification is claimed.

All six edited Scheme files had fresh passing MCP balance baselines and immediate
post-edit balance checks followed by full actual-source import syntax expansion.
The API's first expansion resolved a stale compiled utility dependency; explicitly
importing the edited source dependencies first succeeded. Later the connected MCP
server timed out during signature lookups and post-test-edit balance requests.
A fresh `gerbil-mcp` stdio process completed that balance check and expanded the
whole source dependency chain through `:std/io` and `msg/msg-test.ss` successfully.
No compile-check or test runner was used.

MCP static security scans found no issues in the six edited Scheme files. The
final assertion audit passed; its earlier multiline-check warning was a scanner
false positive (the assertion already had an equality operator). Whitespace checks
passed for tracked changes and the untracked msg sources/docs. These are static
gates only, not runtime or 32-bit execution evidence. Existing unrelated `.pi/`
content and zlib fixes were left untouched.

## Prior Ownership Review (2026-09-18)

Vyzo superseded the earlier borrowed-view close delegation: `reader.close`,
`writer.close`, and derived/nested delimiter close are unconditional no-ops.
They do not close the controller or underlying I/O, flush, discard, skip, consume
input, invalidate views, or release cache storage. Controllers retain sole close
ownership. Data operations on retained views still raise `Closed` after controller
close, including delimiters at local EOF. The unused delimiter-local closed state
was removed; delimiter guards continue to validate the owner.

Regression sources now check repeated no-op closes, continued view use, preserved
pending payload/read position and cache ownership, explicit controller cleanup,
underlying close failure, and stale operations. Existing cleanup calls that relied
on borrowed close now explicitly close the controller. Tests import `:std/io`, not
the removed `:std/io/msg` facade.

Fresh per-file MCP baseline balance checks, immediate post-edit balance checks and
full source-module MCP syntax expansion passed for `msg/reader.ss`, `msg/writer.ss`
and `msg/msg-test.ss`. Syntax checks imported the actual absolute source paths;
no checkout-local fallback was needed. The preliminary module-export lookup with
the entire source tree as loadpath failed with an unsupported compilation target;
the absolute source-module lookup succeeded.

No build, compilation or test execution was performed at this ownership review
checkpoint. Its pause was subsequently lifted for the current verification above.
The older runtime results below remain historical.

## Implementation And Ownership

- Import `:std/io` for the public API, or `:std/io/msg/api` for constructors and
  `:std/io/interface/msg` for interfaces and the size error. The separate `:std/io/msg`
  facade was removed at Vyzo's request to match socket and bio package layout.
  Implementation types are not public exports.
- Both constructors require a positional payload limit. They validate the portable
  hard ceiling before allocation. No generic default exists.
- Each controller acquires one complete, power-of-two-rounded `limit + 4` buffer
  at construction and one cached borrowed buffered view. At the intended future
  Host payload limit of 262140, storage is 262144 bytes per side, 512 KiB per pair,
  excluding zlib/network buffers and serde allocations. No Host integration was done.
- Views are standalone concrete implementations, not native `basic-input-buffer`
  or `basic-output-buffer` subclasses. Numeric, varint and UTF-8 extension methods
  therefore use generic interface dispatch and cannot bypass message guards or
  cursor/put-back accounting. This trades native numeric fast paths for correctness;
  no throughput benchmark or whole-program allocation-free claim is made.
- Input cursors retain their positions within the current frame. Peek fills at the
  actual cursor, not offset zero. Put-back is limited to consumed current-message
  bytes; it does not grow storage. Controller skip drains within-ceiling oversize input through
  the fixed buffer and leaves a readable local EOF before the next header.
- Standalone delimited views avoid the native bio delimiter's private `InputBuffer`
  close dispatch. They allocate only when explicitly requested, share input and
  accounting, support nested bounds, and have no-op close like the base borrowed view.
  They must not be used after controller skip or across advancement. Closed or
  failed ownership is checked even when the delimiter is at local EOF.
- `Closer` implementations are registered before derived interfaces. Registering
  inherited close only under a child interface does not make the object castable
  to `Closer`; attempting derived prototype construction before registering its
  inherited methods also fails at module initialization. Both were tested/fixed.
- Successful construction transfers underlying I/O ownership. A construction
  exception after acquiring storage returns that buffer and preserves the
  exception without closing caller-owned I/O. Invalid-argument rejection is tested;
  post-allocation construction failure is inspected, not fault-injected.
- Controller close invalidates borrowed storage before returning it, discards unpublished
  output, and returns buffers before calling underlying close. Repeated close does
  not replay a failing close. Tests preserve raised `#f`, force cache reuse, and
  verify stale views cannot access the reused allocation.
- Publication failure makes the writer unusable without replay. Source read or
  truncation failure makes the reader unusable without resynchronization. Size
  errors leave unpublished output available for explicit discard. Underlying
  Reader/Writer implementations are required to honor their minimum/full-count
  contracts; message I/O does not add retries for contract-breaking implementations.

## Prior Verification (Before Latest Ownership Change)

Every Scheme edit had a passing baseline, immediate MCP balance check and full
source-module-context MCP syntax expansion before subsequent work. The build spec
is an include, not a standalone module: it was checked through `build-std.ss` after
standalone import correctly reported the missing enclosing `include-gambit-sharp`
binding. Final reader/writer sources were also loaded through checkout-local
`gx#import-module` before the last build. No `gxc -S` checks or full clean were used.

Final successful commands, with build-conflict checks before each build:

```sh
GERBIL_BUILD_CORES=8 make stdlib
GERBIL_BUILD_CORES=8 make tools
./build.sh test -v 5 std/io/msg/... std/io/bio/... std/encoding/zlib-test.ss std/serde/... std/actor/...
git diff --check
```

The final harness after the inflate integration repair reports
**165 CASE-OK results in 11 modules**, including
**21 message cases** (20 generic and one conditional zlib case, enabled here),
followed by `HARNESS-OK` and `OK`, with no errors. The shell wrapper's exit status
alone is not sufficient: earlier failing runs still returned shell success.
Original message-review logs are in `/tmp/opencode/msg-reviewed-{stdlib,tools,tests}.log`.
The integration repair logs are in `/tmp/opencode/zlib-reader-{stdlib,tools,tests}.log`;
the pre-fix failing regressions are in `/tmp/opencode/zlib-reader-before.log`.

Coverage includes required constructor arity and ownership rejection; controller
and view interface casts; exact/empty framing; exact and over-limit typed numeric,
varint and string writes; peek-before-read on short/long repeated frames; fragmented
input; every truncation position of a four-byte header plus four-byte payload;
local EOF; put-back and unread accounting; bounded oversized skip and u32-max
announcement; failed reads/skips/publication; close via views; false exceptions;
cache identity, capacity and exactly-once return on failing close; discard after
serializer failure; real streaming serde; and two finite concurrent independent
controllers with deadline-bounded joins. Persistent zlib carries an oversized
skipped frame followed by two serde frames, explicitly flushed and decoded before
compressor close. That integration now sweeps compressed transport fragments of
1, 2, 3, 7 and 32768 bytes independently of inflate buffers of 1, 7 and 32768 bytes,
and checks repeated EOF after the final frame.

MCP security scans of reader, writer, constructors, zlib implementation and tests
found no issues.
The test assertion audit and whitespace check passed. HTTP compliance tests were
neither run nor changed. Unrelated worktree files, including `.pi/`, were untouched.
No commit was created.

## Failures Found During Verification

- The first incremental stdlib build exceeded its 200-second command timeout.
  No builder remained; subsequent builds completed with a larger command timeout.
- The first expanded tests exposed native delimiter close dispatch, now removed
  from message views. A later cast audit exposed inherited-interface registration
  and ordering, now covered by passing tests and module initialization.
- The first zlib integration attempt exposed false EOF and minimum-read violations
  when headers or sync markers consumed a compressed fragment without producing
  enough output. Follow-up regressions also exposed pending-output loss and a
  hidden underlying exception. These regressions were run and failed before the
  production repair, then passed after the `zlib-read` loop was corrected.

## Inflate Integration Repair

The zlib Reader contract bug is fixed in `src/std/encoding/zlib.ss`. Inflate is
called before requesting more compressed input, including with an empty input
range, so pending decoded output is not lost at source EOF. Exhausting a compressed
fragment is no longer EOF: a nonempty read must meet `need` before returning.
No-progress with empty input requests another bounded input chunk; no-progress
with unconsumed input raises instead of spinning. Native decompression errors and
underlying exceptions still propagate; no message-level EOF retries were added.
Storage, framing and compressor lifecycle are unchanged.

The six added zlib cases cover finished zlib/gzip streams with independently
fragmented transport and tiny inflate buffers; positive and zero minimum reads;
multiple sync flushes before compressor close; pending output with one-byte output
reads; propagation of raised `#f`; repeated EOF on empty, header-only, finished and
unfinished streams; and corrupt input. Deliberate tolerance for unfinished streams
is preserved: source EOF may return fewer than the requested capacity, but never
fewer than `need`. This remains a tolerant streaming decoder, not strict trailer
validation. The former fragmented-message integration caveat is resolved by the
passing regression matrix, not by increasing buffers or weakening framing checks.

Other limits of verification: no allocation-exhaustion injection after cache
acquisition, no 32-bit runtime validation, and no long-running concurrency or
performance stress test. Construction cleanup and smaller-fixnum bounds were
reviewed statically. No production fault hooks or resource-exhaustion recovery
framework were added.

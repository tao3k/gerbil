# Persistent Address Book And Resolver Implementation Plan

## Status And Authority

The resolver lookup phase is accepted and closed as of 2026-09-17, with independent
queries and structured production diagnostics. Verification passed: 42 isolated lookup
cases, 172 focused cases and four optimized compilation checks. Publication scheduling
and production Host integration remain later work; the assignment history below does
not authorize another coalescing implementation.

Current authority: [Coalesce Connections, Not Resolver Queries](../design-notes.md#agreed-coalesce-connections-not-resolver-queries-2026-09-17).
Resolver queries are independent again; coalescing belongs to Host connection establishment.
The unified-job handoff and job/subscriber requirements below are retired, not pending work.

Resolver topology persistence requirements below are also retired. The Host supplies the
complete upstream set on every `new-resolver` start; runtime add/remove operations are
process-local, and each upstream requires static, nonempty AddressBook bootstrap data.
AddressBook persistence remains unchanged. The Host also owns upstream-count policy;
the resolver does not expose or enforce a `maximum-upstreams` limit.

Latest review amendment: [Remove Discovery Admission Caps](../design-notes.md#agreed-remove-discovery-admission-caps-2026-09-17).
Earlier job/waiter cap and execution-accounting requirements below are superseded.

Historical Phase 5c sharing, key-only discovery and dedicated subscriber/job assignments
are retired and preserved in Git. They do not supersede the accepted independent-query
implementation described above. See the [concurrency reconciliation](concurrency-design.md)
for the design history, not an executable launch assignment.

Phase 5b was accepted at `dbc5fc4b`, with 37 lookup cases twice, 167 passing focused
cases and optimized compile checks. Later independent-query verification is recorded
above. Earlier implementation-model handoffs and superseded Phase 4 drafts are removed.
The body macro is now spawn! after the @spawn checked-procedure-name collision.
The macro-support increment is committed and the standard !OK/!Error RPC increment was
reviewed. The protocol-scoped loop, standard control/lifecycle and spinlock-protected
response-counter increment is implemented and accepted. The current refinement runs whole requests
inside bounded detached actors; a topology mutex serializes shared topology changes and
closure. There is no worker list, reaping or handler joining. Host.send! has a bounded nonblocking admission
contract, permitting synchronous busy replies at worker capacity. The 2026-09-16
decision moves encoded message-size enforcement to the Host: remove the resolver
payload cap and aggregate reply fitting, retaining domain and record-count limits.
Host message-size enforcement and authenticated inbound dispatch are now implemented;
see [Host implementation notes](../implementation-notes.md) for verified scope.
gxensemble and tutorial migration are outside this PR, as is adjacent core documentation.

Phase 3 and its follow-up are implemented, verified and accepted as of 2026-09-15.
Host ingress owns authentication/protocol authorization, the Host is implicit actor
context, registration has its own request protocol, and topology reads trust records
written by the validated API. The completed assignment/revision handoff documents
have been removed; their historical contents remain in Git.

The initial Phase 4 implementation was rejected and rewritten directly by main.
The reviewed replacement uses protocol-scoped <- reactions, standard @ping/@shutdown,
bounded detached whole-request actors, a spinlock counter and serialized topology
mutation/closure. The [running notes](../implementation-notes.md) and
[latest design decisions](../design-notes.md) are authoritative over the raw-loop,
private stop-marker, worker-joining and owner-only reply directions from historical
planning. The algorithm section now reflects the concurrency reconciliation. Results
use !OK/!Error and defcall-actor; the body macro is spawn!.
Open self-registration and dormant publication configuration remain agreed. No retired
handoff or launcher is an executable assignment.

This retained plan describes the address book and resolver architecture, completed
increments and future work. It does not authorize restarting completed phases or
executing the remaining phases. Actual implementation and verification status belongs
to the running notes, not prospective requirements below.

Original planning baseline: branch `v0.19-std-ensemble-host`, actor increment `17f26cd7`.
Read [design history](../design-notes.md), [running notes](../implementation-notes.md),
and [stdlib instructions](https://git.cons.io/mighty-gerbils/gerbil/src/branch/v0.19-staging/src/std/AGENTS.md). Later explicit user decisions override
this plan. Earlier tentative designs in the history do not override this consolidated
plan once it is approved for execution.

The later 2026-09-16 review decision permits finite answers from preconfigured static
entries, with live dynamic precedence only at read time. Stored static configuration
must remain intact for inspection and fallback. See the
[decision](../design-notes.md#agreed-finite-static-answers-and-dynamic-precedence-2026-09-16).
The source now implements this policy with an opt-in effective: name-hosts read mode and
resolver-side lease synthesis. The authorized incremental build and 155-case focused
suite passed; see the running notes for precise scope and verification repairs. Raw
storage inspection and schema are unchanged. This plan does not authorize further work.

Obtain approval for the next increment and its builds/tests before starting. Use one
builder, normally the previously used eight cores once authorized. Never do a
core/Gambit/full rebuild.

The agreed requirements below come from the discussion. Specific API names,
default limits, schema layout, and algorithms are concrete implementation choices
made here for plan review; they are not claims that those details were separately
approved earlier. An implementer must follow the approved plan rather than silently
substituting a different trust model, storage model, or recursion algorithm.

## Deliverables And Non-Goals

Deliver a SQLite-backed passive address book, a separate resolver/registry actor
package, durable upstream configuration, source-adjacent API documentation, and
deterministic tests. Implement in the phase order below, with review checkpoints.

Required behavior:

- A host DID is its unique canonical identity. Semantic aliases are nonunique and
  resolve to candidate hosts for anycast. A host can advertise multiple aliases.
- Whole registrations contain canonical DID, addresses, aliases, `issued-at`, and
  `expire`. Address and alias replacement is atomic for that host.
- Use Unix issuance timestamps, not persistent publication counters. Assume loosely
  NTP-synchronized clocks and reject excessive future issuance.
- Keep static configuration separate from finite dynamic registrations. Never
  serialize a static entry into a purported nonexpiring remote registration.
- Preserve issuance, expiration, and stale-update protection across registry restarts.
- Recursively query configured resolver Handles with bootstrap addresses already
  known locally. Bound work, deadlines, concurrency, results, and memory.
- Publish the local host's configured registration and refresh it periodically.
- Add/remove/list upstream resolvers through a separate authorized control protocol.
  The user explicitly selected persistence for these control-plane changes.

Out of scope:

- A DHT, consensus, global alias uniqueness, globally exhaustive name search, or
  claims of measured thousand-host capacity.
- Full ensemble Host implementation, discovery-driven network connection management,
  actor-envelope cryptographic binding, or new UCAN credential formats.
- End-to-end host-signed registration objects. Initial recursive results use an
  explicit trusted-registry model using Host-validated, interaction-scoped delegated
  reply authority and the resolver's configured upstream trust.
- Automatic replay/failover of a possibly delivered application message. Anycast
  candidate selection is separate from this resolver's lookup result.
- Multiple live processes sharing one registry database, live lifetime-policy
  migration, or a second dictionary backend.
- Persistent live connections, in-flight queries, timers, or local publication
  counters. Do not modify the retired `src/v0.19-WIP` resolver as a template.

## Source Map And File Ownership

The following existing sources are the implementation references, not examples
from older cookbook versions:

| Concern | Read first |
| --- | --- |
| Actor envelopes, continuation grants, thread-local identity | [message.ss](../../../../../std/actor/message.ss), [interaction.ss](../../../../../std/actor/interaction.ss), [state.ss](../../../../../std/actor/state.ss) |
| Actor control conventions | [proto.ss](../../../../../std/actor/proto.ss), [interaction tests](../../../../../std/actor/interaction-test.ss) |
| ActorHost boundary | [actor/host.ss](../../../../../std/actor/host.ss), [unimplemented Host draft](../../../../../std/ensemble/host/interface.ss) |
| SQLite lifecycle and prepared statements | [ucan/db.ss](../../../../../std/ensemble/ucan/db.ss), [db/cache.ss](../../../../../std/db/cache.ss), [db/db.ss](../../../../../std/db/db.ss) |
| SQL scripts, row shapes, binding limits | [db/schema.ss](../../../../../std/db/schema.ss), [db/sqlite.ss](../../../../../std/db/sqlite.ss), [db/sqlite-driver.ss](../../../../../std/db/sqlite-driver.ss) |
| SQLite tests and conditional imports | [ucan/db-test.ss](../../../../../std/ensemble/ucan/db-test.ss), [db/schema-test.ss](../../../../../std/db/schema-test.ss) |
| Canonical DID conversion | [ucan/did.ss](../../../../../std/ensemble/ucan/did.ss), [network/auth.ss](../../../../../std/ensemble/network/auth.ss), [did.md](../../../../../std/ensemble/ucan/did.md) |
| Address semantics and constructors | [address/types.ss](../../../../../std/net/address/types.ss), [address/resolver.ss](../../../../../std/net/address/resolver.ss), [address/serde.ss](../../../../../std/net/address/serde.ss) |
| Serialization extension points | [serde/interface.ss](../../../../../std/serde/interface.ss), [actor/serde.ss](../../../../../std/actor/serde.ss) |
| Build entries and SQLite condition | [build-spec.ss](../../../../../std/build-spec.ss) |

Expected file layout; keep implementation in these cohesive modules rather than
creating one module per helper:

| Files | Responsibility |
| --- | --- |
| `addrbook/interface.ss`, `interface.md` | HostRegistration, limits, AddressBook interface and contracts |
| `addrbook/codec.ss`, `codec.md` | Semantic endpoint encoding, decoding, registration normalization/equality |
| `addrbook/db.ss`, `db.sql`, `db.md` | SQLite implementation, lifecycle, queries, cleanup |
| `addrbook/api.ss`, `addrbook.ss`, adjacent `.md` | Explicit public exports and facade |
| `addrbook/codec-test.ss`, `db-test.ss` | Value, transaction, lifecycle, and persistence tests |
| `host/resolver/interface.ss`, `interface.md` | ResolverConfig, Resolver and local results/status values |
| `host/resolver/util.ss`, `util.md` | Status predicates, configuration/Handle normalization, bootstrap admission |
| `host/resolver/proto.ss`, `proto.md` | Query, registration and control protocols, wire values/untaint and validators |
| `host/resolver/state.ss`, `state.sql`, `state.md` | Private durable upstream-set store (retired) |
| `host/resolver/resolver.ss`, `resolver.md` | Mailbox owner, pending queries, publication, topology transitions |
| `host/resolver/api.ss`, `host/resolver.ss`, adjacent `.md` | Explicit public exports and facade |
| `host/resolver/proto-test.ss`, `state-test.ss`, `resolver-test.ss` | Wire, persistence, actor, recursion, control, and shutdown tests |
| `host/resolver/test-support.ss` | Test-only deterministic bounded relay, clock and fault fixtures if shared |

Paths in that table are relative to `src/std/ensemble`. The facade `host/resolver.ss`
is distinct from `host/resolver/resolver.ss`. Do not export backend structs, SQL strings,
clock/fault seams, private completion messages, or test fixtures through facades.

The existing `addrbook/interface.ss` is a user-authored draft. Execution approval
for this plan permits replacing its old address-only contract as specified here;
preserve its authorship. Leave `host/interface.ss`, its editor backups, all address-book
editor backups, and unrelated changes untouched. Do not commit them accidentally.

## Registration Model And Validation

Use a final keyword-constructed `HostRegistration` with these fields:

| Field | Contract |
| --- | --- |
| `host` | Canonical supported DID string |
| `addresses` | Ordered list of supported endpoint Address values |
| `aliases` | List of semantic-name strings, normalized to a sorted duplicate-free set |
| `issued-at` | Nullable exact integer Unix seconds |
| `expire` | Nullable exact integer Unix seconds |

Both timestamps absent means a static local registration/publication template.
Both present means dynamic. Reject a mixed pair. Static records do not masquerade
as dynamic records with issuance zero. The database also has an explicit category;
it must agree with the decoded record. Retention deadlines are private storage
metadata, not a new field in the advertised registration.

Normalize DID keys with `normalize-did` from `:std/ensemble/ucan/did`. Only the
currently supported Ed25519 DID representation is required. Its canonical fast path
avoids native key construction and re-encoding; other supported spellings retain the
existing decode/re-encode and native-key release discipline. Bound input size before
normalizing. Require canonical DIDs on the resolver wire; local book APIs may normalize
input. Never rewrite fields inside a signed token as part of normalization.

Aliases are nonempty UTF-8 strings, case-sensitive, with no implicit
trimming, lowercasing, DNS syntax, or uniqueness across hosts. DID queries and alias
queries are different operations, so an alias resembling a DID is not ambiguous.
Compare aliases as sets. Address order remains meaningful preference order.

Support Inet4, Inet6, DNS, and filesystem Unix endpoints in registrations. Require
Inet/DNS ports in 1..65535; listener port zero must be replaced by its actual bound
port before advertisement. Reject bare IPAddress, NullAddress, base Address and
unknown subclasses as dial candidates. DNS names and Unix paths must be nonempty
and bounded. Preserve DNS spelling; do not perform DNS resolution during validation,
storage, or equality. Unix paths are at most 107 UTF-8 bytes for this initial
filesystem-endpoint policy; do not claim abstract Unix sockets or IPv6 zone IDs.
Address reachability, wildcard/private-address admission and cross-machine Unix
applicability are separate domain/policy checks, not proof supplied by a valid codec.

Choose named configurable limits, with the following initial defaults. These are
operational limits, not new uniqueness constraints or a fixed semantic limit on
how many aliases a host may have across deployments:

| Limit | Initial default |
| --- | --- |
| Maximum dynamic lifetime L | 3600 seconds, fixed per address-book database |
| Allowed future issuance skew | 60 seconds |
| Publication lifetime | 300 seconds, positive and no greater than L |
| Default RPC timeout / maximum local query duration | 5 / 30 seconds |
| Addresses / aliases per registration | 16 / 64 |
| Alias / DNS-name UTF-8 bytes | 256 / 1024 |
| DID input bytes before parsing | 1024 |
| Encoded registration bytes (domain limit) | 32768 |
| Active upstreams | 32 |
| Forwarding hops / total downstream RPC budget | 4 / 16 |
| Name candidates returned | 64 default, 128 maximum |
| Active lookup jobs / waiters per job | 128 / 32 |
| Background database cleanup interval | 60 seconds |

Validate constructor relationships and reject requests exceeding domain limits rather
than silently raising configured limits. One record must fit the per-record byte limit
even when its individual counts fit. Apply domain limits to replies and local control
input as well as ordinary lookup requests. Never truncate a registration's address
or alias set; bound lookup subsets by record count. Aggregate encoded message size is
a Host-wide policy, not a resolver limit or a resolver-owned reply-fitting algorithm.

Use generic exact arithmetic before binding SQL integers. All stored timestamps,
counts and computed retention deadlines must fit nonnegative signed 64-bit integers.
SQLite INTEGER is not uint64. Host adds no NUL-specific checks for SQLite TEXT keys or database paths.

Dynamic admission, using one captured wall-clock time and the book's durable
reclamation floor described below, requires:

- `issued-at < expire <= issued-at + L`.
- `expire > effective-now`, where effective-now=max(wall-now, reclamation-floor).
- `issued-at <= wall-now + allowed-skew`; do not use the floor to excuse future issuance.
- Valid canonical values and size/count bounds.

The book enforces these invariants on every dynamic mutation, including learned
answers; registry policy additionally enforces authority and admission. Do not
reject an old but unexpired answer solely because issuance is outside a recent
clock window. A clock behind a predecessor may cause stale-registration rejection;
retry later, never manufacture a persistent counter or silently use arrival ordering.

## AddressBook API And Storage Semantics

Revise the draft to an `AddressBook` interface extending `Closer`. Proposed method
names below are part of this plan, not existing exports. Types and keyword syntax
must be checked against the actual Gerbil macros during implementation.

| API | Contract |
| --- | --- |
| `new-address-book(path, limits, cleanup-interval:)` | Construct the SQLite implementation and return AddressBook |
| `limits()` | Return immutable effective limits, including stored L |
| `host-addresses(host)` | Return zero, one, or two live registrations: dynamic first, static second |
| `name-hosts(alias, limit:, dynamic-only:, effective:)` | Return bounded matching live registrations; effective mode selects live dynamic before static for each DID before alias matching/LIMIT; raw defaults preserve both categories |
| `update-host-registration!(registration)` | Validate and atomically compare/replace dynamic state; return retained dynamic registration |
| `set-static-host-registration!(host, registration-or-#f)` | Replace only static state; #f or an empty static address set clears it |
| `close()` | Idempotent; join owned cleanup and release statements/connection |

Retain the raw AddressBook distinction between static and dynamic records; they are not
an artificially merged announcement. Its existing name-hosts API returns matches with
optional dynamic-only filtering, default false. The new resolver policy instead needs
effective-record selection: live dynamic wins for a DID, otherwise static is fallback.
Apply that precedence before alias matching and result limiting, with at most one
answer per DID. The opt-in effective: mode performs this in the bounded SQL query;
an already-limited mixed list cannot establish these semantics. Raw reads remain unchanged,
and shadowed static entries are not deleted. The book does not choose an anycast destination.

For a nonfalse static setter value, its host must equal the normalized key and
its timestamps must both be absent. Reject nonempty aliases combined with an empty
address set, rather than silently discarding requested aliases. Static configuration
has its own alias memberships and cannot be erased by dynamic registration.

Dynamic records must have at least one address. Explicit dynamic withdrawal is
not part of v1; stopping refresh lets the lease expire. Do not preserve the draft's
per-address removal API for dynamic records: it would mutate an issued whole snapshot.

Under one owner mutex and one transaction, read the retained dynamic registration
without filtering expiration. Then:

| Incoming issuance | Effect |
| --- | --- |
| Lower | No change; return retained record, even if its mapping is expired |
| Equal and semantically identical | No change, no lifetime extension; return retained record |
| Equal and different | Raise a specific registration-conflict error; no changes |
| Higher, or no retained state | Replace the complete dynamic record, addresses and aliases; commit before returning |

Semantic equality includes host, ordered address codec values, normalized aliases,
issuance, and expiration. Ignore DNS resolved-cache contents. Do not compare Address
object identity or a generic DNS object including its mutable cache.

A returned stale/expired record is ordering information, not a usable lookup answer.
Callers must not forward it as a live mapping. Define specific registration-conflict
and storage-compatibility errors; malformed arguments use contextual contract/bad-argument
errors. Persisted content is trusted after validated mutation; do not restore custom
corruption diagnostics or content rescanning. Preserve underlying database failures
and raised `#f`; do not turn failures into misses.

The mutation API deliberately does not distinguish a new acceptance from an identical
retry: both retain the submitted value. The wire acknowledgement uses accepted for
both cases, and stale when the retained issuance is higher. Do not add a racy pre-read
to manufacture an unchanged status.

No application-level registration mirror. Materialize database results while holding
the owner lock and return independent decoded snapshots, immutable by convention.
Input mutation after a completed write must not alter persisted data. DNS lookup may
populate the caller's decoded address cache without changing storage or equality.
Live operations after close raise `Closed` through `raise-io-closed`.

### Endpoint Persistence Codec

Use a small semantic value codec, shared by database address BLOBs and resolver
wire-registration conversion. Do not persist generic runtime object graphs or DNS
resolution caches, and do not assume `address->string`/`string->address` round-trip
every constructible DNSAddress.

Each address BLOB has format-version byte 1, one named kind byte, and payload:

| Kind | Payload |
| --- | --- |
| Inet4 | Big-endian unsigned 16-bit port, then exactly 4 IP bytes |
| Inet6 | Big-endian unsigned 16-bit port, then exactly 16 IP bytes |
| Unix | UTF-8 path consuming the remaining BLOB |
| DNS | Big-endian unsigned 16-bit port, then UTF-8 host consuming the remainder |

Use named tag constants and existing `:std/vector/u8vector` numeric accessors.
Validate version, tag, exact/minimum lengths, strict UTF-8 and bounds before
construction. A UTF-8 decode/re-encode equality check can reject replacement-decoded
input if the conversion primitive otherwise accepts it. Reconstruct with existing
Address constructors; DNS `resolved` starts empty. No new C/FFI implementation.

### Database Schema And Lifecycle

Schema version 1, with named category constants for static and dynamic:

| Table | Required columns / constraints |
| --- | --- |
| `book_policy` | Singleton stored maximum lifetime L and nonnegative reclamation-floor, initially zero |
| `registrations` | host, kind, issued_at, expire, retain_until; primary key (host, kind) |
| `registration_addresses` | host, kind, position, address BLOB; primary key (host, kind, position) |
| `registration_aliases` | host, kind, alias; primary key (host, kind, alias); nonunique index beginning with alias |

Composite foreign keys with deletion cascades bind child rows to registrations.
Static timestamp columns are all NULL; dynamic columns are integer and satisfy
`issued_at < expire <= retain_until`. Guard SQLite CHECK expressions against NULL
accidentally satisfying a dynamic constraint. Validate canonical content before writes
and write contiguous address positions. Reads reconstruct trusted stored values without
repeating content validation. Add indexes for retention cleanup and live alias queries.

Keep the entire expired dynamic registration until `retain_until`; no separate
tombstone table or content hash is needed initially. Live lookup predicates use
`expire > effective-now`, never the retention deadline. For accepted issuance T, retain at
least T + L; preserve any longer existing horizon. Cleanup removes only dynamic
rows whose retention deadline is at or before its captured cutoff. Static rows do
not expire. Opening must not copy the UCAN backend's delete-at-mapping-expiry rule.

Loose NTP synchronization does not imply a monotonic wall clock. Without another
guard, cleanup at time C followed by a rollback below C could make an older
registration valid again after its ordering state was erased. In the same transaction
as each reclamation, persist reclamation-floor=max(previous-floor, cutoff). Load
and validate this field on reopen. Every dynamic admission and live lookup uses
effective-now=max(wall-now, floor) for expiration. Future-skew validation still uses
wall-now, not effective-now. A backward correction cannot revive data expired at a
committed reclamation cutoff, including across restart. This is registry cleanup
metadata, not a publishing host's persistent registration counter.

Persist the floor before or together with deleting rows, never afterward. Failed
cleanup commits neither deletion nor floor advancement. A severely wrong forward
registry clock can advance the floor too far; do not automatically lower it after
clock correction, since that would reopen replay acceptance. Report the condition
and require clock catch-up or separately reviewed operator recovery. Time-safety
claims assume the persisted database itself is not rolled back to an older backup.

L is fixed in database metadata. A mismatched requested L on reopen is an error,
not an implicit policy migration. Otherwise a larger new lifetime allowance could
make previously rejected/reclaimed older announcements valid again. Policy changes
require a separately reviewed migration; do not merely update a default constant.

Use a dedicated database in a caller-controlled local directory. One live owner;
no supported concurrent first-creation or independent process sharing. Reject
invalid paths, existing non-database files and unsupported versions. Missing file
or explicit `:memory:` creates version 1 transactionally. An existing version-zero
file is not permission to initialize. Failed first creation may leave a version-zero
file; release resources and report it, never delete a preexisting file or silently
reset it. The caller supplies/protects the parent directory; do not chmod unrelated
directories or use SQLite URI filenames implicitly.

Set and read back `foreign_keys=ON`, `journal_mode=WAL`, and `synchronous=FULL` for
file-backed stores. Memory databases are a separate nondurable test mode. Use a
bounded busy timeout if supported by the existing SQL API; it does not turn
single-owner operation into a multi-process contract. SQLite pragmas are separate
statements and must be issued outside transactions where required.

Include simple DDL from `db.sql` using `include-text`; execute through `exec-schema!`
inside the initialization transaction. No triggers, embedded semicolons, or compound
SQL scripts through one `DB.exec!`. SQL statements are named constants using bound
positional arguments. Single-column query rows are scalars; multicolumn rows are
vectors in the current wrapper.

Own the connection, StatementCache, mutex and cleanup thread. Close borrowed
statements before their connection and always return cached statements after use.
Start plain cleanup work with `spawn-thread`, not actor `spawn/name`; the old UCAN
example is not authority to violate current thread conventions. Establish ownership
before starting it. Close marks closed, wakes cleanup, releases resources safely,
and joins outside the mutex. Do not poll by sleeping through shutdown or hold a
mutex while joining a thread that needs it.

For both databases, distinguish not-started, active and committed transaction phases.
After a statement/commit failure, attempt rollback once when transaction state may
still be active. Preserve the original failure, including raised #f. If rollback
itself fails or the transaction outcome cannot be established, retire/close that
database owner and reject subsequent operations; do not assume it was rolled back.
Report secondary cleanup failures without replacing the primary error. Never roll
back or replay a committed mutation merely because sending its reply later fails.

## Resolver Integration And Trust Boundary

This section is a required implementation/review gate, not optional hardening.

The current Host is a draft. Its future network ingress must authenticate the exact
envelope/source identity and authorize the actual protocol before actor delivery.
A claimed Handle, nonfalse Auth, successful untaint or an unrelated verified UCAN is
not sufficient. This is a Host invariant, not work repeated by each receiving actor.
Network Connection.peer supplies authenticated network identity; connecting that
identity to the actor message and its reply grants remains unimplemented Host work.

Do not define ResolverAuth, ResolverAdmission or another authorization adapter.
There are no resolver-side delivery-provenance tables or authorization-scope tokens.
The Host is implicit through current-actor-host and actor-local state; normal sending,
replies and registration use the actor utilities. Do not add a constructor Host
argument, resolver-owned host slot or replacement authorization callbacks. In-process
actors share the process trust boundary; remote Unix sockets do not share it.

Host authorization distinguishes three request protocols: query, registration and
control. Resolver dispatch still enforces the exact request-protocol/payload pairing.
Protocol permission does not establish validity of a registration's contents. The
resolver checks direct self-registration against the Host-authenticated source host
DID and validates addresses and lifetimes. Phase 4 uses the explicitly approved open
policy: all codec-valid addresses/aliases are allowed for that DID, with no protected
alias namespace or extra address restrictions. A future protected policy requires a
separate explicit decision, not a guessed callback or silent restrictive default.
Detailed deployment policy remains a domain concern, not a new generic auth layer.

Replies use advertised interaction protocols and grants. Resolver pending state must
correlate the exact continuation, original request and selected upstream membership/epoch
before accepting a result. A configured registry may attest other hosts without their
end-to-end signatures and delegate its reply authority to a subactor or another host.
Host ingress verifies the presenting principal and UCAN chain rooted in the authority
issued to that upstream for this exact continuation, with scope, attenuation and expiry.
Unrelated protocol permission or knowledge of the continuation does not suffice. Do not
require literal source actor-name or host-DID equality in the resolver. The selected
upstream's captured epoch remains the trust anchor even when a delegate answers; removal
invalidates that attempt, not just replies bearing the removed host's source identity.
This is the 2026-09-16 review decision, superseding the earlier same-host reply rule.
Production Host enforcement remains a prerequisite, not implemented resolver machinery.

V1 retains one shared discovery cache. Authorized queries can disclose matching live
dynamic records; configured registry trust permits book-wide reuse of admitted answers.
There are no per-caller visibility partitions. Coalescing uses equivalent bounded work,
not opaque authorization scopes. Any future protected-alias policy is a domain check.

The future Host must provide bounded nonblocking enqueue for resolver traffic. It
must not wait for network establishment/discovery in the mailbox owner or reenter the
resolver to discover its own upstreams. Queue-full/closed errors can be synchronous;
accepted sends may fail later. Name/registration operations must also avoid network
waits. These are integration requirements, not a new interface or explicit dependency.

Phase 3 uses deterministic test fixtures only. They are not production authentication
or evidence of a process sandbox. No full Host, credentials/signature scheme, or
permissive fallback is authorized. Production remote integration remains gated on the
Host guarantees above and the bounded-decoder prerequisite under Wire Values.

## Resolver API And Protocols

Define a `Resolver` interface extending `Closer`, implemented by one mailbox owner.
It borrows AddressBook and owns its topology database and actor. The surrounding Host
is ambient actor context, not a borrowed constructor argument or owned resource.
The caller closes the book only after resolver shutdown; the resolver never closes
the ambient Host.

| API | Contract |
| --- | --- |
| `new-resolver(book, state-path, config, upstreams:)` | Under the established actor Host context, open/create topology state, start actor, register its alias, return Resolver after startup handshake |
| `peer()` / `handle()` | Stable local actor endpoint / registered canonical Handle; metadata remains readable after close |
| `resolve-host(host, timeout:, expire:, refresh:)` | Local synchronous convenience request returning a typed resolution result |
| `resolve-name(alias, limit:, timeout:, expire:, refresh:)` | Local synchronous convenience name query returning the same typed resolution result |
| `add-upstream!(handle)` / `remove-upstream!(handle)` / `upstreams()` | Convenience requests using the authorized control protocol, with finite waits |
| `close()` | Stop admission, refresh and pending work, close owned state and join actor; idempotent |

Define the local `ResolutionResult` with status found/not-found/exhausted and decoded
HostRegistration values, used by both lookup methods. Found has a nonempty list;
the other statuses have an empty list. RPC successes use standard !OK; failures use
standard !Error string text and defcall-actor raises ActorError, not an empty list.
An expired caller wait raises std Timeout; use after close raises std Closed.
The synchronous convenience procedures run in callers, never in the mailbox owner.

Config includes an actor alias (default `actor:/ensemble/resolver`, whose value is
`/ensemble/resolver/v0`), effective limits, query defaults, publication lifetime and
jitter/backoff settings. Local host DID is the canonical name supplied by the ambient
actor Host. A publication template is a timestamp-free HostRegistration for that
same DID. It is supplied by Host configuration, not derived blindly from
Network.listening: bound wildcards, NAT and Unix paths require publication policy.

Constructor `upstreams:` seeds only a newly created state store. Reopen uses the
durable set, including a deliberately empty set; never union in removed startup
peers. The constructor is not permission to re-add peers behind the control protocol.
All fallible local validation/store opening precedes public actor registration where
possible. Register inside the actor's own thread; its spawn display name is not
an actor alias. Report startup success/failure through a tagged handshake, including
raised #f, and clean up/join failed startup. Do not assume ActorHost has unregister.

Use three explicit request protocol constants:

- `proto:/ensemble/resolver` = `/ensemble/resolver/v0`.
- `proto:/ensemble/resolver/register` = `/ensemble/resolver/register/v0`.
- `proto:/ensemble/resolver/control` = `/ensemble/resolver/control/v0`.

Check the envelope's actual protocol before request dispatch. Query, registration
and control payloads on another request protocol are rejected, never rerouted by
class. Host ingress authorizes the actual protocol; broad grants remain explicit
policy, not accidental authorization from inspecting the wrong protocol.

Results and errors are replies on Continue.protocol, not the three fixed request
protocols. The request gate rejects them. The requesting handler matches its live
attempt's exact reply protocol and validates the expected response for that operation;
its unrelated/retired interactions are dropped without replies. The main owner's
standard unexpected reaction is unchanged. Do not accept arbitrary /interaction/
prefixes or require reciprocal request permissions to send acknowledgements/errors.

Query and registration messages, with interaction results:

| Message | Fields / semantics |
| --- | --- |
| `!RegisterHost` | One dynamic wire registration; only on the registration request protocol |
| `!RegisterResult` | accepted/stale status and retained wire registration; accepted includes an identical retry; stale record may be expired ordering information |
| `!ResolveHost` | query-id, canonical host, trace, hops, budget, limit, refresh?; query protocol |
| `!ResolveName` | query-id, alias, trace, hops, budget, limit, refresh?; query protocol |
| `!ResolveResult` | query-id, found/not-found/exhausted status, list of live dynamic wire registrations |

Query IDs are fresh opaque strings, preserved through forwarding. Allocate them
from an existing UUID/interaction-ID facility, not a new random scheme. A trace is
a bounded list of canonical resolver Handles, not host aliases or application actor
names. Correlation also uses the envelope's fresh continuation protocol.

Use named resolution/registration status constants and standard !OK/!Error wrappers.
Per the Phase 5b review decision, standard !Error text receives no resolver-specific
length, nonempty or NUL validation. Host-wide message bounds handle oversized messages.
Exact correlation/authorization still apply, and remote text is neither parsed nor
reflected. A remote error permits bounded fallback; local acceptance errors terminate.
A transport timeout,
invalid answer, or exhausted search is not an authoritative not-found result.
All positive name answers are bounded candidate subsets, never a global membership
snapshot. There is no automatic anycast send/replay helper in this increment.

Remote answers remain finite dynamic wire registrations, but may now be issued from
this registry's static configuration for any known host. Prefer a live dynamic record
as a whole; otherwise synthesize a snapshot of the static record with issued-at=now and
expire=now+static-answer-lifetime. Do not persist the synthesized lease or mutate/remove
the static entry. Learned dynamic records preserve their original timestamps; forwarding
cannot renew them. Existing issuance/conflict rules apply, including possible same-second
configuration-edit conflicts. Previously issued leases survive edits/removal until expiry.

A `refresh?` query skips this node's local positive answer from either category;
forwarding resets that flag to false so it does not suppress every registry's knowledge.
Static fallback is for local resolution, not for rescuing an unusable learned answer
during acceptance. One failed-address refresh does not imply an unbounded connect/resolve
retry loop in a future Host.

Control messages:

| Message | Fields / semantics |
| --- | --- |
| `!AddUpstream` | Canonical Handle, adding one trusted upstream membership |
| `!RemoveUpstream` | Canonical Handle, removing that membership |
| `!ListUpstreams` | No mutation; topology disclosure still requires control authorization |
| `!UpstreamResult` | Changed boolean and sorted active Handle list |

Add/remove are idempotent set operations. Reject the resolver's own Handle, invalid
actor names, and additions exceeding the peer cap. Adding a new membership requires
usable addresses for its host already in the book; the operation does not recursively
discover or probe the peer. Seed initial peers under the same precondition. Existing
persisted peers may become temporarily unreachable/lose usable addresses; startup
still succeeds, but attempts fail boundedly without resolving their bootstrap via
themselves. Static address seeding is a separate trusted local book operation.

### Wire Values

Use generic actor-envelope serialization and registered message types, not a new
transport framing layer. Introduce one wire-registration value corresponding to
HostRegistration but with its addresses encoded using the bounded semantic BLOB
codec. This avoids serializing DNS caches and native/runtime implementation slots.
Conversion back to HostRegistration validates all fields and sizes. Register
appropriate untaint methods for protocol types; untaint is not authorization.

Validate complete reply shape and every record before any cache mutation. Found
requires nonempty records; other resolution statuses require none. Require query
ID match, exact DID match for host queries, alias membership for name queries,
unique canonical DIDs, and result limits. Test malformed classes, cycles/improper
lists, overlong blobs, and static/mixed-timestamp wire records.

The Host must bound encoded message size before decode and enforce aggregate decoded
allocation/element and nesting limits before allocating from untrusted lengths. The
current generic unmarshal environment has per-container limits, not aggregate/depth
budgets; an encoded-byte cap alone does not solve nested-vector allocation amplification.
This is a preexisting Host/serde prerequisite for production remote integration, not a
Phase 3 private-decoder assignment. Document and test the encoded-byte boundary without
claiming a safe aggregate decode bound or running large-allocation attack tests.

The Host applies its encoded message cap to remote outbound envelopes too, including
credentials and envelope overhead. Resolver answers retain complete registrations up
to the requested count, without a separate byte-fitting pass or automatic smaller-reply
retry. Host rejection must not roll back an already committed registry mutation.
The precise size-error contract is later Host work. The test relay independently caps
encoded packets in either direction, without taking that setting from ResolverConfig.

## Durable Upstream State And Control Transitions

Keep topology persistence in `resolver/state.ss` and a separate caller-supplied
SQLite file, not in the passive address-book schema. No cross-database transaction
is needed: control edits topology, while the book supplies only a bootstrap snapshot.
Neither snapshot nor stored membership guarantees future reachability.

Use version 1 and the same safe open/close, WAL/FULL, bound-parameter and initialization
rules as the book. Small schema:

| Table | Purpose |
| --- | --- |
| `resolver_identity` | Singleton local canonical DID and registered actor alias; reject reopening for a different identity |
| `resolver_upstreams` | peer DID and actor name, composite primary key |

On first creation, put schema creation, identity row, the entire validated initial
upstream set, and user_version publication in one initialization transaction. Do
not commit an apparently initialized store before seeding it. Reopen requires the
complete identity metadata even when the upstream table is intentionally empty.
Test failure between seed inserts and before commit; it must not publish a valid
partial seed set that future opens would mistake for deliberate configuration.

No addresses, credentials, pending queries or publication counters belong in this
store. Enforce the configured peer cap when reopening rather than silently dropping
rows if configuration was reduced. Initial empty membership is valid durable state.

### Trusted Topology Rows

The user explicitly excludes external/manual database tampering. Only our validated
code mutates topology. Reconstruct Handles from normal SQL TEXT; do not cast to BLOB,
strictly re-decode stored UTF-8, re-normalize DIDs or repeat NUL/type/self checks on
reads. Do not add integrity/checksum scans or exhaustive table/column/constraint audits.
Required queries and native SQLite errors suffice for expected schema usability.

Keep validation before writes, version/new-versus-existing and resolver identity
checks, SQLite settings, transactional initialization, ordinary failures and cleanup.
On open, require both persisted peer count and upstream actor UTF-8 byte lengths to
fit current configured limits. A smaller limit on a valid reopened store is not
corruption. These compatibility checks run once at open, not on every membership read.
The supplied local actor is already validated and must match persisted identity.

Remove arbitrary malformed-row and DROP/ALTER tampering tests. Retain unsupported
version/failed-init compatibility cases, external-input byte bounds,
genuine SQL failure and counted method-fault tests. No topology schema version bump
or change to begin/commit/rollback/retirement semantics is needed.

The actor owns an in-memory membership map loaded from this store, necessary for
pending-work decisions. This is not a second address-book cache. For each control
mutation: require Host-authorized protocol delivery, validate, commit the durable
set change, publish the runtime transition, then reply. An unexpected exception from
a topology mutation leaves the proposed transition unpublished and is fatal to the
resolver instance because the state API does not report commit certainty with an
exception. Stop and reconstruct from durable state on restart; do not infer rollback
or continue serving potentially divergent membership. An unexpected failure after
commit but before runtime publication is likewise fatal.

Each admission of a peer has a fresh process-local membership epoch. Re-adding the
same Handle after removal gets a new epoch; old pending work cannot inherit its trust.
Epochs need not persist because pending work does not survive restart.

Add behavior:

- A duplicate leaves membership/epoch unchanged and returns changed=false.
- A committed new peer becomes available to new jobs and publication scheduling.
- Existing lookup jobs keep their original candidate snapshots and budgets; do not
  expand them merely because a peer was added.
- Schedule the current valid local announcement for the new peer, or generate a
  fresh one through the normal publication scheduler when necessary.

Remove behavior:

- Missing membership is an idempotent changed=false result.
- After commit, stop new enqueue attempts and refreshes to that peer.
- Retire its pending lookup/publication correlations. Affected jobs may try remaining
  snapshot peers within their remaining budgets/deadlines; otherwise return exhausted.
- Late replies and stale completion events cannot update the book or satisfy a
  query, even if that same Handle is subsequently re-added.
- Already queued/transmitted requests cannot be recalled by this contract. The
  acknowledgement means membership is removed and the above fences are installed,
  not that no packet can arrive at the former peer afterward.

Removing an upstream does not delete its host's static addresses, third-party
registrations learned earlier, or other peers on the same host. Cached registrations
retain their original lifetimes. This is topology removal and prospective trust
removal, not retrospective revocation of every cached assertion. A separate purge/
revocation feature would require provenance and additional policy; do not invent it.

## Resolver Actor Algorithm

### Mailbox Ownership

The original raw owner-loop algorithm is superseded. See the
[concurrency reconciliation](concurrency-design.md) for the current execution and
locking contract. The owner keeps protocol-scoped reactions, standard actor controls
and bounded admission. Each admitted request actor performs local IO, downstream
sends/waits, answer validation/cache acceptance and its caller reply with fresh state.
The spinlock reservation covers its whole lifetime; no worker list or handler joins.

Never block for an upstream in the owner. Handler-local exact continuation protocols
replace the originally planned owner pending-reply dispatcher. The ambient Host remains
implicit. Host-validated interaction authority permits fresh response subactors and
cross-host UCAN delegates; do not pin replies to the upstream's source identity or copy
ActorState. Membership checks still use the selected upstream and its captured epoch.

Snapshot candidates/epochs under topology-mutex. Recheck epoch/closing/deadline and
enqueue under that mutex, relying on bounded nonblocking Host.send!, then unlock before
receiving. Whole-answer validation precedes a separately fenced acceptance section.
Vyzo approved holding topology-mutex through learned-record AddressBook writes/live
reconstruction so removal cannot race cache admission. Local lookups/self-registration
remain outside it. Removal and shutdown may wait for a learned acceptance already in
progress. A result accepted before removal can finish delivery later; removal is not
retroactive revocation. Send/cache failures are not fatal topology mutation failures.

The precise deadline is rechecked between book operations and before terminal found;
already committed records are not rolled back on timeout. No network wait or final
caller send occurs while topology is locked. Consume irrelevant envelopes in the
temporary request actor without replying; retain the owner's standard @unexpected.
The existing <- macro's internal expired-envelope drain is a documented starvation
limitation under unbounded expired ingress, not solved by handler deadline checks.
Host ingress/queue bounds and actor-layer follow-up remain separate work.

### Lookup And Recursive Work Budget

1. For Host-authorized delivery, validate request protocol/size/shape and finite
   expiration, and check the visited trace before consulting/joining pending work.
   A return to a visited resolver must never join the job that is waiting for it.
2. Capture a hard job deadline no later than the incoming envelope expiration and
   the configured maximum local duration, with membership/epochs before local IO.
   Phase 5c adds atomic job admission/sharing with that snapshot and topology revision.
   Never extend the deadline during forwarding or when a follower joins.
3. Unless refresh? bypasses this node, select effective local records: a live dynamic
   registration wins for its DID, otherwise use static fallback without mutating it.
   Issue a finite lease for selected static data. A valid local positive answer can
   finish the request without recursion.
4. Filter the captured upstream snapshot to exclude visited/self endpoints, retaining
   exclusions for negative-result scope. Order candidates deterministically; round-robin
   the starting peer only for actual forwarding searches, not followers or local hits.
5. Search sequentially within a job, while other jobs proceed concurrently. Stop
   on the first usable positive subset. A name query need not enumerate all peers.
6. Before each send, recheck peer epoch/membership, deadline and budget. Forward
   with this resolver appended to the trace, hops reduced by one, and a fresh
   envelope continuation. Preserve the root query ID; never exceed the ancestor's
   absolute expiration. The per-attempt bound below may shorten it.

For the concrete Phase 5b assignment, retain the initial snapshot before local IO and
reserve rotation only when beginning a permitted forwarding search. Local hits do not
consume rotation positions. The existing request actor visits each eligible snapshot
entry at most once; each visit spends its conservative share even when bootstrap or
send admission fails. Search completeness aggregates accepted, fenced per-peer outcomes;
all-negative completion is not-found only with no excluded, failed or unsearched peers.
See [resolver.md](../../../../../std/ensemble/host/resolver/resolver.md) for cursor, charging, stop/error and verification contracts.

The budget counts downstream RPC edges, not just depth. Use conservative splitting:
with B units remaining and k snapshot peers remaining, allocate share=max(1,floor(B/k))
when B>0. Charge the whole share immediately; this edge uses one unit and the child
receives share-1. Never refund unused child allocation on timeout/miss. Forwarding
children apply the same rule. Thus the sum of downstream work is bounded by the
original budget even when siblings recursively search. Hops independently bound
trace depth. A copied full budget per sibling is forbidden.

Separate the job deadline from each peer attempt. With precise current time n,
attempt-deadline=min(job-deadline, n+rpc-timeout). Its outgoing integer expiration
is the ceiling of that deadline, capped by the incoming/job wire expiration. Local
waiting uses the unrounded deadline. The child receives this possibly shorter
expiration and never extends it. Retire the attempt at its local deadline before
advancing to another peer. Wire rounding can leave less than one second of remote
work after local retirement, never beyond the ancestor's wire bound; budget is
still charged and late replies are ignored. A short default caller deadline may
allow only one stalled attempt; callers can request a longer bounded search.

Budget zero or hops zero still permits a local answer, but no forwarding. A leaf
with no knowledge/no configured candidates may return scoped not-found. Curtailed
search, cycles, unreachable peers, invalid answers or timeouts produce exhausted
if no valid answer is found; they are not a global negative. No negative cache in v1.

On a reply, require live pending correlation, matching query ID, current selected-peer
epoch, Host-validated delegated reply authority, semantic query match, domain limits,
and valid dynamic lifetimes. Discard invalid replies without satisfying the query or changing storage.
The attempt remains subject to its original timeout; do not reset it after junk.

Validate the entire answer before caching any record. Each record update is its
own atomic book transaction. If a later storage operation fails, previously committed
valid records may remain cached; report a storage failure, not a miss or a false
all-or-nothing batch guarantee. Do not introduce a distributed transaction here.
Distinguish storage failures from a record becoming expired/unusable at book
admission, including under the reclamation floor. The latter cannot become a live
answer; continue or exhaust the bounded search without rewriting its timestamps.

After caching, reconstruct results only for the canonical DIDs in the validated
upstream answer, using their retained current dynamic state rather than blindly
returning the received packet. Recheck liveness and query/alias membership. A newer
local record for the same DID may be used; an unrelated cached name candidate may
not be substituted, especially for refresh queries. Newer state may have removed
the alias, changed addresses, or expired with ordering state retained. An older
answer must not resurrect it. If no usable match remains, continue the bounded search.

### Coalescing And Waiters

Initially coalesce only root requests with empty traces. Forwarded requests get
independent jobs to avoid cross-branch visited-path/coalescing deadlocks. Check each
request's protocol and domain validity first. Coalescing requires identical query
kind/key, limit, refresh flag, hops/budget, captured absolute job deadline, and current
topology revision. Increment that process-local revision on actual membership changes
so newly arriving requests do
not join an old membership snapshot. No opaque authorization scope or per-caller
visibility partition is introduced. Host authorization precedes network delivery.

Retain each waiter's original envelope/query ID, reply grant and deadline. One
waiter's failed send or expiration cannot prevent replies to others. Do not build
one reply envelope and reuse it across waiters. Cap waiters/jobs and return busy
when capacity is exhausted. A new waiter cannot extend already transmitted work.
When no waiters remain, retire its pending protocols and stop issuing new work.

The retired Phase 5c assignment counted the executing leader as
a participant and maximum-waiters includes it. Maximum-jobs covers all active logical
lookups, including local and independently forwarded work, before book IO. A completed
job retires before per-caller replies and is not a second cache. Followers retain their
own response reservations and bounded completion waits. There is no remote cancellation
API; deadline/closing fences, normal failure publication and detached cleanup apply.
These staging choices do not authorize changing Host or actor contracts.

### Timers, Publication And Shutdown

Lookup attempt waits/deadlines belong to their request actors, not an owner timer heap.
For later publication, the owner may schedule bounded fresh actors after mailbox events
and receive timeouts; it must not do publication book IO or wait for receipts itself.
Detailed scheduling capacity/wakeup and template-generation fences require a Phase 6
handoff, not a dormant generic framework in Phase 5a. SQLite operations remain synchronous
local storage and are not claimed to have hard real-time latency under a stalled OS/disk.

For a configured local publication template:

- Build a finite registration from current integer Unix time and configured lifetime.
  Persist it locally through the normal dynamic update, then announce to active peers.
- Use one announcement snapshot for all peers in that cycle. A retry preserves its
  timestamps and payload; a new refresh creates a new issuance and expiration.
- Refresh at half the lifetime with bounded jitter, for example 0.4..0.6 of the
  lifetime after issuance. Use capped exponential retry with jitter, never a tight
  loop or one sleeping thread per peer. Never retry an expired announcement.
- At most one registration RPC per upstream membership is in flight. A template
  update supersedes queued old work, not a packet already sent. Newer issuance
  protects remote stores if an older RPC later arrives.
- Do not create conflicting records in the same second. If the local clock is not
  beyond retained issuance, defer a changed announcement until it is. A stale reply
  from a registry supplies an ordering hint, not permission to fabricate a future
  timestamp. All retry hints remain bounded by clock-skew/shape checks.
- Template removal stops future publication; previously accepted remote leases
  expire normally. Runtime templates come from Host configuration on restart; only
  upstream membership and the address book are persisted by these packages.

Handle publication acknowledgements separately from lookup answers:

- Require live publication correlation, expected authorized peer, current membership
  epoch, and matching subject DID. Accepted must echo the submitted semantic snapshot
  exactly; stale must have strictly greater issuance. There is no unchanged status.
- An expired stale record is permitted only as bounded ordering information. Validate
  its shape, lifetime interval, integer bounds and future skew, but do not require
  current liveness or write it to the local book. A receipt is never a resolution answer.
- Track desired-template generation as well as peer epoch and announcement identity.
  An acknowledgement for an obsolete template may retire its old attempt but cannot
  schedule refresh/retry for the new template or restore a removed one.
- Accepted retires the attempt and leaves the normal next refresh due. Stale delays
  a fresh announcement until the wall clock is beyond the admissible retained
  issuance; it does not mutate the sent snapshot or reset an old expiration.
- Retry policy must be reconciled in the Phase 6 handoff with standard string !Error
  results. The original numeric busy/storage/denied branches are superseded; do not
  infer stable machine codes by parsing arbitrary public text. Bounded backoff for
  transient failure and no tight retry loops remain required. Exact error classification
  is a future design gate, not a Phase 5a protocol change.
- Bound registration attempts with the same per-attempt deadline rule as lookups.
  A late/duplicate/invalid acknowledgement cannot extend a lease or mutate the book.

Closing stops admission/new scheduling and closes owned topology state under its mutex.
It can wait for active topology work or learned-answer acceptance, but does not join
detached request actors. Their finite waits and closing/epoch checks prevent new sends
and acceptance; they release their own reservations. Already accepted result delivery
may finish later. Standard @shutdown acknowledgement remains early, while local close
joins the owner for cleanup. No new shutdown message is introduced. Do not close the
borrowed book/Host or use forced termination/asynchronous exceptions. Actor alias
unregistration remains a Host responsibility, not an invented ActorHost method.

## Implementation Phases And Review Gates

### Phase 0: Execution Approval And Baseline

- Obtain approval to execute this plan and its focused build/test commands.
- Inspect status/diff, read the stdlib instructions and current draft before editing.
  Preserve unrelated files. Check for concurrent builders before every build.
- Verify APIs with source plus Gerbil MCP module-export/signature tools. Search the
  cookbook before Gerbil edits, but do not copy v0.18 DBI recipes over current DB APIs.
- Confirm the Host delivery boundary and single-owner SQLite assumptions with the main
  reviewer. No replacement auth adapter or full Host workarounds.
- Record progress in the handoff as phases complete; do not mark tests passed on intent.

### Phase 1: Values, Codec And AddressBook Contract

- Implement HostRegistration, limits, validation/normalization, semantic endpoint
  codec, and revised AddressBook interface. Explicitly export intended APIs.
- Add value tests and source-adjacent documentation. Cover static/dynamic distinction,
  alias normalization, DID normalization and address equality independent of DNS cache.
- Main review gate: data semantics, codec bounds, public exports, no hidden compatibility
  layer. Do not implement SQL or actor machinery until this shape is checked.

### Phase 2: Durable AddressBook

- Implement schema v1, safe opening, prepared statements, atomic replacement, static
  operations, DID/alias queries, retained issuance, cleanup and idempotent close.
- Test real-file reopen and failed multi-statement replacement before proceeding.
  Verify WAL/FULL/foreign-key settings on a file, not merely :memory:.
- Main review gate: no partial alias/address/HWM updates, no deletion at mapping expiry,
  no timestamp reset on reopen, fixed L policy, and normal resource failure cleanup.

### Phase 3: Protocols, Host Contract And Durable Topology

- Define query/registration/control request types, interaction reply values, wire
  conversion and Resolver interfaces/config. Implement versioned topology storage.
- Use bounded deterministic fixtures and implicit actor Host parameter tests, not a
  resolver authorization adapter. This phase and its review follow-up are complete;
  do not restart their retired assignments. No full Host or actor loop was added.
- Test request separation, actual continuation replies, malformed serialization,
  receipt correlation/skew, encoded bounds and persistent topology behavior.
- Main review gate: Host owns authentication/protocol authorization; domain validation
  remains; test results do not imply production Host or aggregate decoder safety.

### Phase 4: Actor Core And Dynamic Control

- Implement startup/registration handshake, protocol-scoped reactions, local book queries,
  authorized registration, durable add/remove/list and cooperative close.
- The reviewed actor increment is accepted; encoded message bounds belong to the Host,
  not this phase's resolver reply producer.
  Follow the current running notes and resolver.md for actual behavior.
- Add membership epochs and use the spliced unexpected-message reaction before
  forwarding exists. Do not add an unused generic pending engine; full in-flight
  correlation retirement accompanies the real Phase 5/6 producers.
- Accept and retain validated dormant publication templates as runtime configuration
  only. No local dynamic write, upstream announcement or refresh timer in this phase.
- Main review gate: commit-before-ack and publish-after-commit; unexpected topology
  mutation exceptions stop the actor without publishing the proposed transition;
  removed/re-added peers cannot revive old work.

### Phase 5: Recursive Resolution

- Phase 5a one attempt/caching and Phase 5b sequential fallback/rotation are accepted.
  Phase 5 is closed with independent queries and production diagnostics at `52aca5d9`.
  Resolver coalescing was withdrawn; publication remains a later phase.
- Retain bounded request handlers, finite deadlines, traces, conservative RPC-budget
  splitting, selected-peer epoch fencing, delegated
  reply-authority correlation and caching. Do not pin the reply's source identity.
- Keep the owner responsive to registrations and control while upstreams stall.
- Main review gate: cycle checked before lookup, no nested blocking RPC in owner,
  no reset deadline/budget, no false negative on transport failure, no stale-result
  resurrection after an ignored cache update.

### Phase 6: Publication And Integrated Lifecycle

- Add desired-template handling, initial publication, refresh jitter, per-peer retry
  state and membership-change interactions. Do not persist a publication counter.
- Test startup with unavailable registries, clock rollback, same-second template
  changes, continuous mailbox traffic, peer removal during refresh and shutdown.
- Main review gate: publication grants/identity remain Host-owned; no timer/thread
  leaks; constructor failures and reply failures preserve original exceptions.

### Phase 7: Documentation, Verification And Final Review

- Finish public exports/docs, build integration and the full regression command set.
- Run targeted static security, import/export, arity, and test-assertion audits; review
  findings rather than suppressing or trusting tool output mechanically.
- Hand the complete diff and evidence to the main reviewer. The implementer does not
  self-approve the security/recursion/persistence gates or declare remote Host integration
  complete. No commit/push without separate authorization.

## Required Test Matrix

Use deterministic cutoffs/ticks and fault injection through internal implementation
helpers. Public production methods use the actual clock; do not add a public ability
to bypass admission time. Do not use a mutable struct of callback procedures in place
of interfaces. Use temporary file databases for durability tests, bounded joins,
tagged worker results (including raised #f), and explicit cleanup.

| Area | Required cases |
| --- | --- |
| Values | Canonical-equivalent DID spellings; malformed DID; case-sensitive/shared aliases; duplicate alias normalization; mixed/null timestamps; static versus dynamic; mutation after write |
| Codec | Inet4/Inet6/DNS/Unix round trips; ordered addresses; Unicode; constructor-valid DNS spelling rejected by old text parser; populated DNS cache excluded; unknown version/tag; truncation/trailing bytes; invalid UTF-8; port/type limits |
| Admission | Expiration equality; skew boundary and far-future rejection; old but unexpired record; lifetime > L; signed-64-bit overflow; oversized values/replies; strict structural checks after untaint |
| Replacement | Newer whole set removes old addresses/aliases; shared alias survives for another host; stale ignored; identical duplicate does not extend; equal issuance conflict; static unaffected |
| Retention | Newer short lease expires before older longer lease; older update still rejected; reopen in that interval; expired entries hidden by both lookup paths; cleanup exactly at T+L; cleanup then wall-clock rollback/reopen cannot revive older data; floor and deletion commit atomically; mismatched L reopen rejected |
| SQL atomicity | Failure after parent update, address deletion and alias deletion separately; full rollback; commit and rollback failure; preserve primary error including #f; uncertain owner retired; statement reuse/reset; no false success ack; cleanup failure does not corrupt live state |
| Files/lifecycle | New versus existing/version-zero/wrong-version DB; identity and reduced-config compatibility; trusted persisted rows, no manual-corruption defense; open failure releases handles; WAL/FULL/FK readback; close twice; use after close; worker joined |
| Restart durability | Registration and alias lookup after close/reopen; unchanged original timestamps; ordering state preserved; optional isolated crash-after-commit subprocess test after review, never confuse reopen tests with power-loss proof |
| Wire | All messages round-trip; replies on exact Continue.protocol; timestamp-free static values rejected on the wire while finite static-derived snapshots are valid; Host rejects forged identity and unauthorized reply chains; authorized cross-host delegation accepted without source pinning; wrong request protocol class; mismatched query ID/key/alias; invalid whole answer causes no cache mutation |
| Protocol authorization | Query/register/control independently granted at Host ingress; every request crossover rejected by resolver dispatch; denial precedes mailbox enqueue; integration proof awaits production Host |
| Control persistence | Add, duplicate add, remove, absent remove, empty set; reopen ignores constructor seeds; identity/version mismatch; first-creation failure between seed inserts does not publish partial initialized topology; failed transaction preserves runtime set; ack lost then retry; static bootstrap unchanged |
| Control concurrency | Remove peer during lookup and publication; no new enqueue after acknowledged removal; late reply ignored; remove/re-add same Handle rejects old epoch; additions do not enlarge existing job budgets |
| Bootstrap | Unknown-address add rejected; known-address add does not require reachability; persisted peer with expired address does not prevent startup; no recursive upstream bootstrap |
| Lookup | Local dynamic hit; finite static-derived answers; dynamic precedence preserves static storage and shadows omitted aliases; expiry restores static fallback; effective-record selection before alias matching/LIMIT; learned leases never renewed by forwarding; A->B->C host and alias resolution; bounded shared-alias subset; missing leaf; exhausted budget/hops; local ResolutionResult preserves status; newer local state defeats stale peer alias result; refresh cannot substitute unrelated cached candidates |
| Work bounds | A->B->A cycle; diamond graph; trace check before coalescing; total observed downstream sends <= initial budget; capacity/size rejection; stalled peer does not block unrelated query/control |
| Waiters | Compatible roots coalesce; forwarded/incompatible query parameters/deadlines/topologies do not; no opaque authorization scopes; per-waiter IDs/grants/routes preserved; one failed/expired reply does not affect others; no waiter extends a sent deadline; stalled first attempt permits fallback when job time remains |
| Publication | Startup announcement; refresh before expiry; bounded jitter; identical retries; newer refresh; no same-second conflict; clock behind retained time defers; valid expired stale receipt is a hint only; wrong subject/status/old generation receipts ignored; add/remove peer changes targets; sustained traffic does not starve ticks |
| Shutdown | Close during pending lookup/refresh/control; no force termination; late events harmless; owned state closes; borrowed book/ambient Host remain usable; startup failure including raised #f |

For later actor tests, use a small deterministic multi-host fixture supplied through
current-actor-host, with actual alias-to-thread routing, bounded enqueue, drop/delay/
reorder hooks and bounded/drainable observations. A FIFO transport stub is not actor
delivery. Phase 3 need only prove the actor utility/parameter boundary and wire rules;
full routing and live pending-state tests belong with the actor implementation.
Use the later fixture to count recursion edges and fence late answers. Do not create
real network listeners or sleep for full lease lifetimes
just to exercise state transitions. An isolated temporary-database crash test is a
different scenario from interrupting a shared Gerbil thread; obtain review before
adding any process-kill harness.

## Build And Documentation Integration

Register value/interface/codec/protocol modules without unnecessary SQLite imports.
Put SQLite-backed constructors/state/actor implementation and facades importing them
inside `config-enable-sqlite`, following the existing UCAN conditional splice.
Track both SQL files as build extra inputs. Use `config-have-sqlite` guards in relevant
test modules, following existing DB tests. The resolver protocol/value modules should
remain importable without requiring a live database or Host implementation.

New facade exports must be explicit; no backend/test symbols leak through re-exports.
Generated interface/class constituents are grouped in documentation. Each API module
document begins its sections with an exports index and ends with references. Gambit
externs are excluded. Keep concepts/examples between them and verify all anchors.
Do not migrate or edit `doc/reference` in this increment.

After execution/build approval, use these repository-root commands, not `gerbil build`
against the whole repository and not manually configured GERBIL_HOME:

```bash
export GERBIL_BUILD_CORES=8 && make stdlib
./build.sh test -v 5 std/ensemble/addrbook/... std/ensemble/host/resolver/...
./build.sh test -v 5 std/actor/... std/serde/... std/ensemble/ucan/db-test.ss std/ensemble/ucan/did-test.ss std/db/sqlite-test.ss std/db/cache-test.ss std/db/schema-test.ss std/net/address/address-test.ss std/net/address/resolver-test.ss
```

Use `make tools` only if the test runner must be built. Use `./run.sh` for build-local
compiler/import inspection. Verify SQLite-disabled build registration statically;
do not reconfigure/rebuild core just to exercise that condition. Any environment
limitation must be reported, not hidden behind a broad test skip. New database tests
need to run with SQLite enabled before the backend can be accepted.

Run security scans on new persistence/codec files before final review, including
SQL parameterization, integer/byte bounds, native DID key release and resource
cleanup. Run import/export consistency checks and actual builds: source scans are
not substitutes for compilation. Existing MCP installed artifacts can be incompatible
with this checkout; use build-local inspection when needed and report that distinction.

## Future Completion Reports

Prepare a fresh, bounded assignment when the user approves the next increment. Do
not reuse the retired Phase 3 launchers. Each increment's report must distinguish:

- Implemented and executed tests versus static inspection or proposed tests.
- Durable address-book/topology behavior versus runtime-only pending/publication state.
- Trusted-local fixture tests versus real authenticated cross-host integration.
- Deliberate non-goals versus unresolved defects. Missing required control persistence,
  fail-closed authorization, bounded recursion or stale-update retention is a defect,
  not a non-goal.

Phase 3 acceptance and exact verification are recorded in the running notes.
For future whole-project completion, the later phases require their tests,
documentation and successful main review of recursion/coalescing, control epochs,
refresh and shutdown. Those are not this revision's implementation tasks. The future
Host implementation remains explicitly separate. Leave all changes uncommitted until
the user separately authorizes a commit.

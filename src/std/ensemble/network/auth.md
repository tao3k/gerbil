# Network Authentication Foundations

## Overview

`(import :std/ensemble/network/auth)` supplies internal authentication utilities
for handshake, stream-opening, and renewal owners. It does not
implement a transport, monitor admission, timers, credential-retry state, renewal,
or connection publication. It borrows its capability context and key wrappers.
It does not close contexts or release context-owned keys.

Each caller supplies the context of its own exchange. For example, a stream
opening can require a decision even though the underlying connection has
already completed its handshake.

### Identities And Bundles

`proto:/network/connect/v0` is `"/network/connect/v0"`.
`proto:/network/connect` refers to the current connection capability, presently v0.
Both are also exported by the public `:std/ensemble/network` facade for creating
UCAN credentials without embedding a protocol string. They replace the internal
`connection-auth-protocol` name; the protocol value and authentication behavior
are unchanged. Treat these strings as immutable.

[`normalize-did(did)`](../ucan/did.md#normalize-did), exported by
`:std/ensemble/ucan/did`, produces the canonical Base64url Ed25519 DID without
allocating a native public key. It is an unsigned external-input boundary utility,
not part of internal issuance, parent filtering or selection. Those helpers require
canonical endpoint DIDs and compare identity strings directly. Signed token issuer,
audience and ancestor fields must already be canonical; verification rejects alias
spellings and never rewrites signatures or token bytes. `grant!`, `delegate!` and
low-level `sign!` all require canonical signed identities. The handshake owner must
reject noncanonical HELLO identities, bind them to the authenticated key, and
reject self-connections before proceeding.

`make-auth-tokens(ctx, issuer, audience, protocol, expire, headroom, now, [parent, minimum])`
returns a fresh list of newly issued Token objects in stable descending expiration
order. The optional `minimum` defaults to `expire`. A shorter minimum
allows proof selection down to that time, subject to headroom and liveness.
With no parent, `provide-invoke!` supplies the candidates. With an explicit
parent, the result contains only its delegated INVOKE if it qualifies.
The direct proof expires at `expire` and anchored proofs are capped by their parents. The UCAN extension/signing
checks validate delegation authority; this module does not duplicate capability inclusion checks.
Issuance neither saves tokens nor implies recipient trust.

`make-auth-bundle(ctx, issuer, audience, protocol, expire, headroom, now, [parent])`
retains its existing signature and handshake behavior: it maps `marshal-token`
over `make-auth-tokens` and returns opaque blobs. This compatibility entry point
does not impose an encoding byte limit. Issuance/signing can still perform its own
serialization internally; `make-auth-tokens` only separates issuance from retained
outgoing blob construction.

`make-adaptive-auth-tokens(ctx, issuer, audience, protocol, required, headroom, now,
window, seed: #f, preferred: required) -> (List Token)` is a separate internal issuance path. Context and
identity/protocol types match the fixed helper; `required`, `headroom`, and `now`
are u64 integers, `window` is a positive exact integer number of seconds, and
`seed:` is a nullable Token. Zero `required` means no explicit lower bound, not
infinite authority. It does not change either fixed helper's behavior.

The direct INVOKE grant expires at `max(now + window, required, preferred)`.
Linked streams use the parent lease as their preference while allowing a
shorter delegated credential that covers the required minimum. The window sum
must fit u64 before issuance; overflow raises `IOError`. If that finite expiration
cannot cover headroom and current validity, the result is empty, without issuing
any tokens or silently extending the window to headroom. An explicit required
target may extend the window, but is never weakened. No maximum-u64 policy sentinel
is minted. Direct issuance does not require the issuer in local roots or input
anchors: the recipient alone decides whether to trust it.

After the direct grant, issuance considers the explicit seed and freshly queried
applicable output parents, in that order. Context applicability uses DELEGATE type,
an audience equal to the canonical issuer or the literal wildcard `"*"`, and
protocol/group inclusion, as `provide!` does. Stored anchors already have canonical
identities; applicability checks do not normalize or mutate signed fields.
Each delegated target is the minimum expiration over its **entire parent chain**,
not just the supplied leaf, and must be a live u64 covering required/headroom.
Exhausted parents, including an expired seed or one with an expired ancestor, are
ignored without preventing fresh context alternatives. A lifetime-eligible explicit
seed still passes through `delegate!`'s type/audience/protocol contracts and signing
validation. Computing a chain horizon does not repair an invalid chain or bypass
any signature or delegation constraint.

Structurally equal parents are deduplicated before issuing randomized children,
preserving first occurrence. The final stable descending-expiration sort retains
direct, seed, then context order on ties. Context, signing, and encoding exceptions
propagate, including a raised `#f`; they are not candidate refusals. Contexts,
parents, and seeds remain borrowed and immutable. Owners retain/replace their seed
under their own serialization and call this helper anew for each operation.

An empty result means the local choice cannot supply credentials. Owners try
eligible alternatives within their original operation budget before sending
`reason-no-credentials` (12). An empty result here means insufficient lifetime.
Delegation, identity, serialization, context, storage, and cryptographic exceptions
propagate to the owner for abort. In particular, a missing host principal key
is a broken local prerequisite, not a credential alternative to skip; the original
keystore error propagates in both construction paths.
`CapabilityContext` cryptographically validates input and output anchors at
insertion, checking signatures, delegation chains, and expiration before storage.
Invalid anchors are rejected without replacing existing valid alternatives.
Admission requires no existing recipient-side trust. Verification uses the
recipient context's implicit principal roots, explicit roots, and input anchors.
Output-anchor insertion does not confer recipient-side trust.
`provide!` returns the direct grant followed by all selected anchor delegations
in the context's listing order; it does not silently skip corrupt credentials.
Its signing/context exceptions propagate through network construction, as do all
exceptions from the supplied-parent path. No exception contents are inspected.

`encode-auth-bundle(tokens: (List Token), limit: :fixnum) -> (List :u8vector)` encodes already-issued
Tokens without reordering them. Its cumulative byte allowance includes the
four-byte bundle count and every four-byte blob-length prefix:
`4 + sum(4 + blob-length) <= limit`. The returned list contains only the opaque
token blobs, not those framing bytes. `[]` is valid with a limit of at least four;
any insufficient limit, including a negative one, raises `IOError`. Non-Token
elements fail the Token contract. Tokens and their parameters come from trusted
local sources and must remain immutable during encoding; encoding does not
authenticate them or establish recipient trust.

Encoding uses a fresh `marshal-context(dag: #t)` and `BufferedWriter.serialize`
for each token, preserving the existing binary representation byte for byte,
including shared acyclic data. A narrow bounded BufferedWriter checks both
single-byte and bulk writes before forwarding to a growable `:std/io` memory
writer. The delegate starts with a small buffer, not a preallocation of the full
allowance. Its logical output is bounded while serializing, not checked only
after an unbounded marshal. Each memory writer is closed on success and failure;
successful output transfers to the caller, and failed output returns its cached
buffer. DAG/cycle and other serialization errors propagate unchanged.

These helpers are explicitly exported only by the internal auth module, not the
public network facade. An outgoing OPEN owner can issue tokens first, but must
reserve connection control space **before** calling `encode-auth-bundle`, then
refund unused reservation once the actual encoded size is known. The owner must
allow separately for frame headers and other OPEN fields, and release its
reservation on failure. These helpers do not reserve, wait for, or refund control
space themselves. The byte allowance bounds logical serialized output, not token
construction, serde graph scanning/metadata, decoder resources, or exact heap
usage including memory-writer capacity rounding.

`order-auth-tokens(tokens)` returns a fresh, stably sorted list of Token objects,
longest expiration first. It can order supplied parents before an owner performs
failover; it does not deduplicate, authenticate, or mutate them.

`decode-auth-bundle(blobs)` accepts the ordered opaque byte-vector list from the
wire codec. It decodes with `unmarshal-token` and its existing DAG environment,
propagates any decoding failure, and sorts candidates stably by decreasing
expiration. A malformed blob aborts decoding of the bundle, even if other blobs
are valid. `AuthCandidate` contains:

| Field | Meaning |
| --- | --- |
| `index` | Original zero-based wire index, independent of sorting |
| `token` | Decoded Token; not yet authenticated |
| `bytes` | The original supplied byte vector, retained by identity |

Pass this sorted list unchanged to
`select-auth-candidate(ctx, candidates, issuer, audience, protocol, min-auth-expire, headroom, now)`.
The expected endpoint identities are canonical by contract. Selection compares
token issuer/audience directly; noncanonical signed references are rejected rather
than projected to aliases. It requires an INVOKE leaf, matching issuer/audience, exact
protocol, u64 expiration, current
validity, full requested lifetime, and the fixed headroom. It invokes
`CapabilityContext.verify`, which checks signatures, delegation, and implicit-root,
explicit-root, or input-anchor trust. Merely using `verify-token` would not
establish that trust.
Unlike delegation-parent applicability, leaf selection rejects wildcard audience
`"*"`; it does not normalize the wildcard or treat it as the expected endpoint.

`AuthSelection` contains `candidate` and `reason`. Success has the selected
AuthCandidate and `reason-ok` (0). Failure has no candidate and
`reason-auth-failed` (3), or `reason-lifetime` (4) if a matching, currently live,
context-verified candidate was found but could not cover the required expiration
or headroom. Invalid/untrusted long-lived candidates never mask a valid shorter
alternative. Expired tokens are invalid candidates, not evidence of sufficient
trust to report the more specific lifetime failure.

Classes use the ordinary generated constructors and checked accessors/setters.
They are internal module-transfer objects, not a public network facade. Treat
lists, candidates, tokens, and retained byte vectors as immutable while in use.
In particular, do not manufacture cyclic candidates or mutate a decoded candidate
before selection. Owners validate acknowledgment indices against the original
bundle, not the sorted candidate position, and recheck timing before publication.

### Failure Boundary

Encoding, decoding and context exceptions propagate unchanged. Noncanonical token
issuer/audience references yield a failed verification result, not a normalization
exception from key lookup. Canonicality is checked at every verified chain node.
Do not inspect exception messages or irritants to infer a recoverable cause, or
turn exceptions into rejected candidates. Data must be well formed; an exception
requires the owner to abort the operation. The existing token codec enforces DAG
structure at encoding/decoding boundaries. Adaptive horizon traversal also rejects
cyclic parent chains using identity tracking before structural deduplication or
delegation; this prevents malformed local seeds from looping before signing can
reach the codec. No new class-loading policy or decoder resource budget is introduced.

Ordinary verification result values remain distinct from exceptions: a well-formed
token with a bad signature, insufficient trust, or inadequate lifetime can be
rejected while considering other candidates. There is no catch-all logger here.
Owners must clean up and report unexpected errors using
the package logger without dumping token blobs, private keys, or secret-bearing
exception irritants. No exception object or diagnostic string is a wire result.

Reasons 3/4 reject the recipient's credentials; reason 12 describes the sender's
own inability. Reason 13 describes insufficient old-lease headroom, not a peer
credential failure. Only owners know whether an authenticated peer's reason and
the current protocol phase permit retry; these utilities do not initiate retries.

### Pure Timing

Timing functions read no clock and own no socket, timer, or renewal state.

| Procedure | Contract |
| --- | --- |
| `resolve-auth-expiration(start, default-ttl, ttl:, expire:)` | Integer u64 Unix-second start; positive exact TTLs. Explicit expire wins, otherwise start plus TTL/default. Both overrides are checked. Reject overflow and expiration at/before start. |
| `auth-headroom(start, timeout)` | U64 Unix-second start plus positive exact integer seconds. Reject thresholds above u64. Capture once per local attempt/round. |
| `auth-lifetime?(expire, min-auth-expire, headroom, now)` | `min-auth-expire`, headroom, and now are u64 Unix seconds. Expiration must be u64, cover `min-auth-expire` and headroom independently, and be strictly later than now. |
| `operation-deadline(start, timeout, deadline:)` | U64 Unix-second start plus positive exact integer seconds. Optional inherited u64 deadline can only shorten it. Overflow is rejected before applying the cap. |
| `operation-expired?(deadline, now)` | Macro expanding to `(>= now deadline)` without type contracts; equality is expired. |

Capture operation starts and current time using `current-time-seconds`. All
authentication timestamps and operation deadlines use exact integer Unix seconds,
locally and on the wire. Fractional and inexact timestamps/durations are rejected;
there is no scaling, real-number conversion, or quantization machinery. The
separate `IOTimeout` API is unchanged.

Initial OPEN passes zero extra headroom and requires coverage of the minimum
advertised in OPEN. Explicit stream lifetimes require full coverage. Renewal owners supply their
captured required expiration and operation headroom; adaptive initial connections
pass required zero with fixed handshake headroom.
Renewal owners check `auth-lifetime?` on the old lease before starting a round and
map insufficient headroom to reason 13 without changing that lease. A new retry
captures a new headroom threshold but retains the original operation deadline.
The owners keep no-override connection reuse separate from new-operation lifetime
resolution. These functions do not alter the `!NoTimeout` I/O defaults.

### Unix Identity Proof

`unix-auth-transcript(initiator-hello, responder-hello, role, bundle)` accepts raw
byte vectors and returns exactly:

```text
ASCII gerbil:ensemble:network:unix-auth:v0
u32be initiator-length | exact initiator HELLO payload
u32be responder-length | exact responder HELLO payload
u8 physical-sender-role (0 initiator, 1 responder)
u32be bundle-length | exact sender bundle encoding
```

No NUL terminator, frame headers, hash, or signature is included. Length arithmetic
is checked before allocation; validated lengths use the standard unchecked
big-endian u8vector writer. Physical direction is independent of DID election role.

`sign-unix-auth(key, initiator-hello, responder-hello, role, bundle)` uses the
existing `digest-sign!` API and an Ed25519 PrivKey, returning 64 signature bytes.
`verify-unix-auth(key, initiator-hello, responder-hello, role, bundle, signature)`
uses `digest-verify!` with the known DID's PubKey. It rejects non-64-byte signatures
and returns false on a signature mismatch; unsupported key types and unexpected
crypto failures raise.

The wire codec validates HELLO structure and the exact 32-byte challenge and Unix
64-byte AUTH suffix. The owner generates fresh random challenges, validates
version, physical roles, HELLO IDs/required-expiration semantics, and envelope
state. It must retain both raw HELLO payloads and the raw AUTH prefix excluding
its last 64 bytes. Do not reconstruct the bundle from decoded blobs or tokens for
proof verification, even if normal local encoding would produce equal bytes.
Only outgoing construction may use the wire AUTH codec without its Unix suffix
to obtain the bundle bytes before signing.

This is the agreed plaintext-Unix identity proof, not per-frame integrity or
protection against malicious local relays. TLS and renewal add no such proof.

## Exports

| Binding | Purpose |
| --- | --- |
| [`AuthCandidate`](#authcandidate) | Keep a candidate token and its encoded bytes. |
| [`AuthSelection`](#authselection) | Record the outcome of credential selection. |
| [`TokenSet`](#tokenset) | Describe the set of usable tokens. |
| [`proto:/network/connect`](#protonetworkconnect), [`proto:/network/connect/v0`](#protonetworkconnect) | Identify version zero of the connection capability. |
| [`operation-expired?`](#operation-expired) | Test the operation deadline. |
| [`auth-headroom`](#auth-headroom) | Measure time available before expiry. |
| [`auth-lifetime?`](#auth-lifetime) | Check the remaining authorization lifetime. |
| [`encode-auth-bundle`](#encode-auth-bundle), [`decode-auth-bundle`](#encode-auth-bundle) | Convert between a credential bundle and its wire form. |
| [`make-auth-bundle`](#make-auth-bundle) | Collect credentials for an exchange. |
| [`make-auth-tokens`](#make-auth-tokens), [`make-adaptive-auth-tokens`](#make-auth-tokens) | Prepare fixed or adaptive credentials. |
| [`operation-deadline`](#operation-deadline) | Calculate a setup deadline. |
| [`order-auth-tokens`](#order-auth-tokens) | Order the available credentials. |
| [`resolve-auth-expiration`](#resolve-auth-expiration) | Compute the effective authorization expiry. |
| [`select-auth-candidate`](#select-auth-candidate) | Select a credential for an operation. |
| [`sign-unix-auth`](#sign-unix-auth), [`verify-unix-auth`](#sign-unix-auth) | Sign or verify the Unix identity transcript. |
| [`unix-auth-transcript`](#unix-auth-transcript) | Construct the Unix identity transcript. |

## Reference

### Types and templates

#### AuthCandidate

```scheme def
(defclass AuthCandidate
  ((index : :fixnum)
   (token : Token)
   (bytes : :u8vector))
  final: #t)
```

Keep a candidate token and its encoded bytes.

#### AuthSelection

```scheme def
(defclass AuthSelection
  ((candidate :? AuthCandidate := #f)
   (reason    :  :fixnum       := reason-auth-failed))
  final: #t)
```

Record the outcome of credential selection.

#### TokenSet

```scheme def
(definstance TokenSet (Table Token :boolean))
```

Describe the set of usable tokens.

### Implemented interfaces

The token output adapter implements [`Writer`](../../io.md#writer) and
[`Closer`](../../io.md#closer). Closing it closes its output.

### Constants

#### proto:/network/connect

```scheme def
(def proto:/network/connect/v0 "/network/connect/v0")
(def proto:/network/connect proto:/network/connect/v0)
```

Identify version zero of the connection capability.

### Macros

#### operation-expired?

```scheme def
(operation-expired? deadline now)
```

Test the operation deadline.

### Procedures

#### auth-headroom

```scheme def
(def (auth-headroom (start   :~ uint64?           :- :integer)
                    (timeout :~ positive-integer? :- :integer))
  => :integer)
```

Measure time available before expiry.

#### auth-lifetime?

```scheme def
(def (auth-lifetime? (expire          : :integer)
                     (min-auth-expire :~ uint64? :- :integer)
                     (headroom        :~ uint64? :- :integer)
                     (now             :~ uint64? :- :integer))
  => :boolean)
```

Check the remaining authorization lifetime.

#### encode-auth-bundle

```scheme def
(def (encode-auth-bundle (tokens : (List Token))
                         (limit  : :fixnum))
  => (List :u8vector))
(def (decode-auth-bundle (blobs : (List :u8vector)))
  => (List AuthCandidate))
```

Convert between a credential bundle and its wire form.

#### make-auth-bundle

```scheme def
(def (make-auth-bundle (ctx      :  CapabilityContext)
                       (issuer   :  :string)
                       (audience :  :string)
                       (protocol :  :string)
                       (expire   :~ uint64? :- :integer)
                       (headroom :~ uint64? :- :integer)
                       (now      :~ uint64? :- :integer)
                       (parent   :? Token := #f))
  => (List :u8vector))
```

Collect credentials for an exchange.

#### make-auth-tokens

```scheme def
(def (make-auth-tokens (ctx      :  CapabilityContext)
                       (issuer   :  :string)
                       (audience :  :string)
                       (protocol :  :string)
                       (expire   :~ uint64? :- :integer)
                       (headroom :~ uint64? :- :integer)
                       (now      :~ uint64? :- :integer)
                       (parent   :? Token := #f)
                       (minimum  :~ uint64? :- :integer := expire))
  => (List Token))
(def (make-adaptive-auth-tokens (ctx        :  CapabilityContext)
                                (issuer     :  :string)
                                (audience   :  :string)
                                (protocol   :  :string)
                                (required   :~ uint64? :- :integer)
                                (headroom   :~ uint64? :- :integer)
                                (now        :~ uint64? :- :integer)
                                (window     :~ positive-integer? :- :integer)
                                seed: (seed :? Token := #f)
                                preferred: (preferred :~ uint64? :- :integer := required))
  => (List Token))
```

Prepare fixed or adaptive credentials.

#### operation-deadline

```scheme def
(def (operation-deadline (start              :~ uint64?           :- :integer)
                         (timeout            :~ positive-integer? :- :integer)
                         deadline: (deadline :~ (? (or not uint64?)) :- (Maybe :integer) := #f))
  => :integer)
```

Calculate a setup deadline.

#### order-auth-tokens

```scheme def
(def (order-auth-tokens (tokens : List))
  => List)
```

Order the available credentials.

#### resolve-auth-expiration

```scheme def
(def (resolve-auth-expiration (start          :~ uint64?          :- :integer)
                              (default-ttl    :~ positive-integer? :- :integer)
                              ttl:    (ttl    :~ (? (or not positive-integer?)) :- (Maybe :integer) := #f)
                              expire: (expire :~ (? (or not uint64?))           :- (Maybe :integer) := #f))
  => :integer)
```

Compute the effective authorization expiry.

#### select-auth-candidate

```scheme def
(def (select-auth-candidate (ctx             : CapabilityContext)
                            (candidates      : (List AuthCandidate))
                            (issuer          : :string)
                            (audience        : :string)
                            (protocol        : :string)
                            (min-auth-expire :~ uint64? :- :integer)
                            (headroom        :~ uint64? :- :integer)
                            (now             :~ uint64? :- :integer))
  => AuthSelection)
```

Select a credential for an operation.

#### sign-unix-auth

```scheme def
(def (sign-unix-auth (key        : PrivKey)
                     (initiator  : :u8vector)
                     (responder  : :u8vector)
                     (role       : :fixnum)
                     (bundle     : :u8vector))
  => :u8vector)
(def (verify-unix-auth (key        : PubKey)
                       (initiator  : :u8vector)
                       (responder  : :u8vector)
                       (role       : :fixnum)
                       (bundle     : :u8vector)
                       (signature  : :u8vector))
  => :boolean)
```

Sign or verify the Unix identity transcript.

#### unix-auth-transcript

```scheme def
(def (unix-auth-transcript (initiator : :u8vector)
                           (responder : :u8vector)
                           (role      : :fixnum)
                           (bundle    : :u8vector))
  => :u8vector)
```

Construct the Unix identity transcript.

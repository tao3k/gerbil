# UCAN Types And Context

For the meaning of a grant, trust anchors, and attenuation across Hosts, see
the [Ensemble UCAN model](../ucan.md).


Import `:std/ensemble/ucan/interface` for the token model, capability-context
interface, and verification results. This module defines contracts, not a
concrete context implementation. See [context](context.md) for the implementation
combining a keystore, SQLite persistence, and cached keys.

The model uses UCAN-style delegation chains. See the
[UCAN specifications](https://github.com/ucan-wg/spec) for background. The
transport serialization remains serde. Signatures use the independent
[versioned canonical binary input](signing.md), not serde, JWT, or DAG-CBOR bytes.

```scheme
(import :std/ensemble/ucan/interface)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`CapabilityContext`](#capabilitycontext) | Manage tokens, principals and trust. |
| [`Token`](#token) | Represent a signed capability. |
| [`VerificationResult`](#verification-results), [`VerificationError`](#verification-results), [`VerificationOK`](#verification-results), [`!VerificationOK`](#verification-results), [`!VerificationOK?`](#verification-results) | Inspect a verification outcome. |
| [`BROADCAST`](#broadcast), [`DELEGATE`](#broadcast), [`INVOKE`](#broadcast), [`REVOKE`](#broadcast) | Select a token kind. |
| [`token-group?`](#token-group) | Check the optional group field. |
| [`token-type?`](#token-type) | Check the token kind. |

## Reference

### Types and templates

#### CapabilityContext

```scheme def
(interface (CapabilityContext Closer)
  (normalize-did (did : :string))
  => :string

  (add-principal! (priv : PrivKey))
  => :string

  (get-principal (did : :string))
  => PrivKey

  (principals)
  => (List :string)

  (public-key (did : :string))
  => PubKey


  (sign! (token : Token))
  => :void

  (verify (token : Token))
  => VerificationResult

  (save-token! (token : Token))
  => :void

  (list-tokens (filter : (Fn (Token) :t)))
  => (List Token)


  (add-output-anchor! (token : Token))
  => :void

  (remove-output-anchor! (token : Token))
  => :void

  (output-anchors (filter : (Fn (Token) :t)))
  => (List Token)

  (add-input-anchor! (token : Token))
  => :void

  (remove-input-anchor! (token : Token))
  => :void

  (input-anchors (filter : (Fn (Token) :t)))
  => (List Token)

  (add-root! (did : :string))
  => :void

  (remove-root! (did : :string))
  => :void

  (roots (implicit? : :boolean := #t))
  => (List :string))
```

`CapabilityContext` extends `Closer`. Generated call procedures use the
interface name as a prefix, for example `CapabilityContext-get-principal`;
the context is their first argument. Typed interface values also support
method-call notation.

DID arguments are canonical preconditions throughout the interface, except for
the explicit `normalize-did` utility. Normalize unsigned external input once
before calling internal operations; key lookups and identity comparisons do not
implicitly normalize aliases. Token signing, verification and storage enforce
their own admission checks rather than trusting raw Token field types.

##### Principals And Keys

| Method | Arguments | Result |
| --- | --- | --- |
| `add-principal!` | `PrivKey` | Principal DID string |
| `normalize-did` | DID string | Canonical DID string |
| `get-principal` | DID string | `PrivKey` |
| `principals` | None | List of principal DIDs |
| `public-key` | DID string | `PubKey` |

Adding a principal makes its private key available for signing. Public keys
are encoded in their DIDs and may be cached to avoid repeated decoding.
The interface does not prescribe whether returned native key objects are
shared or freshly allocated; callers must follow the implementation's
ownership policy rather than release possibly cached keys themselves.

`normalize-did(did: string) -> string` is an explicit unsigned-boundary utility.
It strictly validates an Ed25519 `did:key` and returns its canonical unpadded
base64url (`u`) spelling. Valid base58btc
(`z`) aliases denote the same identity; malformed or unsupported DIDs raise a
contract violation. The result is borrowed and read-only, and may be the input
string or a shared cached string. Inputs retained by the context must also be
treated as immutable. Normalization never rewrites fields inside signed tokens.

##### Tokens

| Method | Arguments | Result |
| --- | --- | --- |
| `sign!` | `Token` | Void |
| `verify` | `Token` | `VerificationResult` |
| `save-token!` | `Token` | Void |
| `list-tokens` | Token predicate | List of saved, unexpired tokens |

Signing requires the issuer's private key to be available in the context.
The issuer and non-wildcard audience must be canonical, and any parent chain
must verify before signing. Noncanonical identities cause rejection, not rewriting.
Saving retains a token for future revocation support; it is distinct from signing
and does not revoke tokens. The database checks canonical identities throughout
the saved chain without verifying signatures or establishing trust.

A context's `verify` policy must establish canonical identities and valid
signatures at every node, unexpired tokens, delegation narrowing, and trust
through a root or input anchor.
The standalone [verify-token](cap.md) helper performs chain validation only;
its success is not sufficient to establish authorization.

The keystore-backed context also treats principal DIDs present at opening as
implicit roots. These are separate from explicit database roots; see
[Signing And Trust](context.md#signing-and-trust) for snapshot semantics.

##### Trust

| Method | Arguments | Result |
| --- | --- | --- |
| `add-output-anchor!` | `Token` | Void |
| `remove-output-anchor!` | `Token` | Void |
| `output-anchors` | Token predicate | List of unexpired output anchors |
| `add-input-anchor!` | `Token` | Void |
| `remove-input-anchor!` | `Token` | Void |
| `input-anchors` | Token predicate | List of unexpired input anchors |
| `add-root!` | DID string | Void |
| `remove-root!` | DID string | Void |
| `roots` | Optional `implicit?` boolean, default `#t` | All effective root DIDs. Pass `#f` for explicit roots only. |

Output anchors are parent tokens used to authorize outgoing operations, such
as sending a message or opening a stream. Input anchors confer partial trust
for particular audiences and capabilities. A root is fully trusted as an
issuer anywhere in a valid chain, so roots should be reserved for entities
such as the owner of the host or organization.

Context callers supply canonical explicit roots. The underlying database's
unsigned add/remove-root boundary retains normalization and alias deduplication;
that does not relax the interface precondition. Root listings return borrowed,
read-only canonical strings. Reopening rejects noncanonical stored roots and
token references rather than rewriting them; no schema migration is introduced.

Both anchor insertion methods require canonical chain identities, valid signatures,
unexpired tokens and valid delegation chains. Reject invalid anchors before
changing policy. This is credential verification, not a requirement for an already configured root/input
trust path: installing an anchor is an explicit application policy decision.

Inherited `close` releases implementation resources. Persistence, caching,
ordering, and duplicate-handling details are implementation-specific. The
internal [database backend](db.md) supplies storage, while the
[keystore](../keystore.md) supplies private-key storage; neither is itself a
complete `CapabilityContext`.

#### Token

```scheme def
(defclass Token
  (;; the type of the token
   (type       :~ token-type? :- :fixnum)
   (issuer     : :string)
   (audience   : :string)
   (subject    : :string := "*")
   (protocol   : :string)
   (group      :~ token-group? :? :string := #f)
   (args       : (List :string) := [])
   (expire     :~ uint64? :- :integer)
   (chain      :? Token := #f)
   (nonce      :? :u8vector := #f)
   (signature  :? :u8vector := #f))
  final: #t)
```

`Token` is a final class with the following slots:

| Slot | Type | Meaning/default |
| --- | --- | --- |
| `type` | Fixnum | Token kind; see constants below |
| `issuer` | String | Canonical issuing principal DID in admitted tokens |
| `audience` | String | Canonical recipient DID in admitted tokens, or `"*"` for any recipient |
| `subject` | String | Canonical terminal server DID or `"*"` for any server |
| `protocol` | String | Granted protocol capability |
| `group` | Nonempty string or `#f` | Broadcast group capability; defaults to `#f` |
| `args` | List of strings | Ordered protocol-specific capability arguments; defaults to `[]` |
| `expire` | Unsigned 64-bit integer | Expiration in Unix seconds |
| `chain` | `Token` or `#f` | Immediate parent delegation; defaults to `#f` |
| `nonce` | Bytevector or `#f` | Set when signing; defaults to `#f` |
| `signature` | Bytevector or `#f` | Issuer's signature; defaults to `#f` |

The kind constants are `DELEGATE = 0`, `INVOKE = 1`, `BROADCAST = 2`, and
`REVOKE = 3`. `REVOKE` is reserved; revocation is not implemented.
`token-type?` and `token-group?` are the type/group slot contract helpers.

A chain points from a child toward its parent, not toward descendants. The
parent's audience authorizes the child's issuer, and each child must stay
within its parent's capabilities and expiration. See [cap](cap.md) for the
exact validation rules.

Admitted tokens have a canonical Ed25519 issuer and canonical audience (or `"*"`)
at every chain node. Protocol and group strings are capabilities, not DIDs.
Token fields are mutable, but admitted graphs and identity strings must be treated
as immutable. Changing signed fields or ancestors invalidates signatures that
cover them; concurrent mutation during signing, verification or storage is forbidden.
Deserialize boundary data through [unmarshal-token](util.md), which checks the
token's field contracts and rejects cycles. Raw decoded or directly constructed
tokens remain unadmitted until checked by verification or storage. Storage
admission checks canonical identities but does not establish signature validity
or trust. Signed noncanonical identities are rejected, never rewritten; such
tokens must be reissued.

#### Verification Results

```scheme def
(defstruct VerificationResult ())
(defstruct (VerificationOK VerificationResult) ())
(defstruct (VerificationError VerificationResult)
  ((reason : :string)))
(def (!VerificationOK? result))
```

`VerificationResult` is the base struct. `VerificationOK` is the success subtype. `VerificationError` has
a string `reason` slot, accessible with `VerificationError-reason`.

The shared success value is `!VerificationOK`. `!VerificationOK?` uses object
identity with that singleton, not merely the `VerificationOK` type predicate.
Implementations using that helper should return the shared success value.

| Shared error value | Meaning |
| --- | --- |
| `!SignatureVerificationError` | Signature verification failed |
| `!DelegationVerificationError` | Delegation verification failed |
| `!ExpirationVerificationError` | Delegation extends its parent's expiration |
| `!IssuerVerificationError` | Issuer/delegation audience mismatch |
| `!CapabilityVerificationError` | Capability narrowing failed |
| `!AnchorVerificationError` | Anchor verification failed |
| `!TokenExpiredVerificationError` | Token expired |
| `!MalformedTokenVerificationError` | Missing nonce/signature or noncanonical issuer/non-wildcard audience |
| `!MessageExpiredVerificationError` | Message expired |
| `!MessageVerificationError` | Message verification failed |

These shared results describe policy failures. Underlying key lookup,
serialization, and cryptographic operations can also raise exceptions;
the presence of a result type does not make verification exception-free.
`verify-token-signature` checks canonical identities before that node's key lookup.
Full-chain verification retains expired-first ordering, so an expired node is
reported as expired before its identities or signature are checked.

### Constants

#### BROADCAST

```scheme def
(def DELEGATE  0)
(def INVOKE    1)
(def BROADCAST 2)
(def REVOKE    3)
```

These four fixnum constants identify the supported token kinds. Use these names when constructing or inspecting tokens.

### Macros

#### token-group?

```scheme def
(token-group? o)
```

`(token-group? value)` accepts `#f` or a nonempty string. It checks the
representation of the field. Group membership is a separate question.

#### token-type?

```scheme def
(token-type? o)
```

`(token-type? value)` recognizes the fixnum constants `BROADCAST`,
`DELEGATE`, `INVOKE` and `REVOKE`.

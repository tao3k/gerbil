# Capability Utilities

## Overview

Import `:std/ensemble/ucan/cap` for capability inclusion, token signing,
chain validation, and trust-matching predicates. Types and result constants
come from [interface](interface.md); canonical signature input comes from
[signing](signing.md), and serde transport encoding comes from [util](util.md).

Start with the capability values to compare the scope of two grants. A
decision about a presented token also involves its chain and the trust
configured by the recipient.

```scheme
(import :std/ensemble/ucan/cap)
```

### Capability Inclusion

`capability-includes?` takes two strings, the granted capability and the
requested capability, and returns a boolean. Matching is literal and
case-sensitive, with these rules:

- An empty grant includes only the empty string.
- `"/"` includes every capability string, including the empty string.
- Equal strings include one another.
- Otherwise, the grant must be a prefix of the request and the next character
  in the request must be `/`.

| Grant | Request | Included? |
| --- | --- | --- |
| `/svc` | `/svc` | Yes |
| `/svc` | `/svc/read` | Yes |
| `/svc` | `/svcx` | No |
| `/svc` | `/svc-read` | No |
| `/svc/read` | `/svc` | No |
| `/svc/` | `/svc/read` | No |

There is no path normalization, decoding, or interpretation of `.` and `..`.
Trailing slashes are significant, as shown above.

`group-capability-includes?` accepts strings or `#f`. Two absent groups match.
An absent group does not include a present group, and a present group does
not include an absent group, even if the grant is `"/"`. When both are
strings, the ordinary capability-inclusion rules apply.
Protocol and group capability strings are not DIDs and are not subject to DID
canonicalization.

### Server subjects

The signed `subject` is a canonical server DID or the literal `"*"`.
A child may narrow a wildcard subject to one server. A concrete subject
must match throughout the remaining chain. A delegation’s audience names
the next holder of the authority. An invocation’s audience names the
destination and must equal its subject when bound. The receiving Host
also checks its own DID against the invocation audience.
A broadcast requires a wildcard subject.

### Signing

`sign-token!` takes a `Token` and `CapabilityContext`, modifies the token's
nonce/signature, and returns void. It obtains the private key through the
context's `get-principal` method.

If a parent exists, signing checks that it is `DELEGATE`, that its audience
is the child's issuer or `"*"`, that its chain verifies, and that the child
does not extend its expiration, protocol capability, or group capability.
Equal expiration times are allowed. Invalid delegation raises a contract
violation rather than producing a verification-result value.

The token's own issuer and non-wildcard audience must pass
[`canonical-did?`](did.md#canonical-did) before key lookup or mutation;
noncanonical values raise a contract violation. Parent verification establishes
the same invariant throughout the parent chain. Identity comparisons use exact
canonical strings, without calling the context's `normalize-did` method. The
wildcard audience `"*"` remains valid and permits any canonical child issuer on
a delegation edge.

Signing uses a shallow unsigned copy, a fresh `nonce-length`-byte nonce
(`nonce-length` is 16), and `digest-sign!` over versioned `token-signing-bytes` output. The
original nonce and signature are updated only after signing succeeds.
The signature covers the nonce, other token fields, and the parent chain,
including ancestor signatures; only the token's own signature is omitted.
Signing never canonicalizes token fields or rewrites borrowed chains. Both
low-level signing and construction through [extensions](ext.md) require canonical
identities; normalize unsigned external inputs explicitly before construction.

Signing does not establish root/anchor trust and does not itself reject an
already-expired leaf. Treat admitted token graphs and their identity strings as
immutable, even though their runtime representations are mutable. Callers must not
mutate token contents or ancestors concurrently with signing. Changing an ancestor
after signing a descendant invalidates the descendant's signature too.

### Verification

`verify-token-signature` takes a token and context and returns a
`VerificationResult`. It first requires a canonical issuer, a canonical audience
or `"*"`, and non-`#f` nonce and signature fields. Noncanonical identities or
missing fields return `!MalformedTokenVerificationError` before public-key lookup.
It then resolves the issuer's public key through `public-key` and verifies the
same canonical binary representation used for signing. It does not modify the supplied
token, check expiration, establish trust, or independently verify its ancestors.
An invalid signature returns `!SignatureVerificationError`; success returns
`!VerificationOK`.

`verify-token` checks the entire delegation chain. It samples
`current-time-seconds` once and applies these checks:

1. Reject an expired leaf before public-key lookup or signature work.
2. Check the leaf's canonical identities and signature through
   `verify-token-signature`. Its canonical encoding also rejects chain cycles.
3. For each parent, reject expiration before verifying its signature.
4. Require the parent to be `DELEGATE` and its audience to match the child's
   issuer or be `"*"`.
5. Require the child to expire no later than the parent and to narrow both
   protocol and group capabilities.

An expiration at or before the sampled time is expired; zero has no special
"never expires" meaning. The first failed check determines the returned
result. Key lookup, canonical encoding, and native crypto errors can raise rather
than return a verification result.

Delegation edges compare canonical DID strings directly, without changing any
signed field. Each visited node passes through `verify-token-signature`, so a
noncanonical issuer or non-wildcard audience returns
`!MalformedTokenVerificationError` before that node's key lookup. Expired-first
ordering is unchanged, including for a node with malformed identities. Success
establishes canonical identities throughout the chain. Previously signed alias
tokens are rejected and must be reissued; verification and trust matching neither
rewrite signed bytes nor construct normalized identity projections.

**Successful chain validation is not authorization.** This helper does not
check a root/input anchor or an intended recipient supplied by the caller.
Those decisions belong to `CapabilityContext.verify` and the surrounding
operation's policy.

### Trust Predicates

`(token-rooted-at? token did ctx)` requires a `CapabilityContext` as its last
argument. It returns true if that DID is
the issuer of the token or any ancestor. Roots represent full trust in that
issuer, not merely trust in the final ancestor of a chain.

`(token-anchored-at? token anchor ctx)` also requires the context last. It requires the submitted
token's expiration to be no later than the anchor's. It then searches the
token and its ancestors for matching issuer and audience identities, with
protocol/group capabilities included by the anchor.

Both predicates retain the `ctx` argument in their signatures but do not use it
to normalize identities. They compare already-canonical strings directly.
For anchor matching, `"*"` matches only `"*"`, not an arbitrary DID audience.
Neither predicate mutates the submitted token, its ancestors, or the anchor.

Anchor matching is type-independent and bounds the submitted leaf's
expiration, not the expiration of the particular matching ancestor. It does
not compare nonces, signatures, or arguments, and it does not
validate the anchor's signature.

Both predicates require a previously verified, acyclic canonical chain. Root
matching requires a canonical root DID; anchor matching requires a previously
verified anchor with canonical identities (or wildcard audience). They neither verify signatures nor
perform their own canonicality, cycle or current-time checks. Use them as
components of context policy, not as standalone validators.

## Exports

| Binding | Purpose |
| --- | --- |
| [`nonce-length`](#nonce-length) | Size of the token nonce. |
| [`capability-includes?`](#capability-includes) | Check whether one capability covers another. |
| [`group-capability-includes?`](#group-capability-includes) | Check inclusion for a group capability. |
| [`sign-token!`](#sign-token) | Sign the canonical token representation. |
| [`subject-includes?`](#subject-includes) | Test whether a parent subject covers a child. |
| [`token-anchored-at?`](#token-anchored-at) | Test the chain against a trust anchor. |
| [`token-rooted-at?`](#token-rooted-at) | Test the root of a delegation chain. |
| [`valid-token-subject?`](#valid-token-subject) | Validate the subject for the token kind. |
| [`verify-token`](#verify-token) | Verify a token and its delegation chain. |
| [`verify-token-signature`](#verify-token-signature) | Check the signature of one token. |

## Reference

### Constants

#### nonce-length

```scheme def
(def nonce-length 16)
```

A token nonce occupies 16 bytes.

### Procedures

#### capability-includes?

```scheme def
(def (capability-includes? (cap   : :string)
                           (other : :string))
  => :boolean)
```

Check whether one capability covers another.

#### group-capability-includes?

```scheme def
(def (group-capability-includes? (group :? :string)
                                 (other :? :string))
  => :boolean)
```

Check inclusion for a group capability.

#### sign-token!

```scheme def
(def (sign-token! (token : Token)
                  (cap   : CapabilityContext))
  => :void)
```

Sign the canonical token representation.

#### subject-includes?

```scheme def
(def (subject-includes? (parent : :string) (child : :string))
  => :boolean)
```

Test whether a parent subject covers a child.

#### token-anchored-at?

```scheme def
(def (token-anchored-at? (token  : Token)
                         (anchor : Token)
                         (ctx    : CapabilityContext))
  => :boolean)
```

Test the chain against a trust anchor.

#### token-rooted-at?

```scheme def
(def (token-rooted-at? (token : Token)
                       (did   : :string)
                       (ctx   : CapabilityContext))
  => :boolean)
```

Test the root of a delegation chain.

#### valid-token-subject?

```scheme def
(def (valid-token-subject? (token : Token))
  => :boolean)
```

Validate the subject for the token kind.

#### verify-token

```scheme def
(def (verify-token (token : Token)
                   (ctx   : CapabilityContext))
  => VerificationResult)
```

Verify a token and its delegation chain.

#### verify-token-signature

```scheme def
(def (verify-token-signature (token : Token)
                             (cap   : CapabilityContext))
  => VerificationResult)
```

Check the signature of one token.

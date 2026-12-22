# Capability Context Extensions

## Overview

Import `:std/ensemble/ucan/ext` to use these extension methods on a typed
`CapabilityContext`. They construct and sign tokens through the context's
existing methods; they do not add required methods to the runtime interface.

The corresponding generated procedures use the `CapabilityContext-` prefix,
for example `CapabilityContext-grant!`, with the context as their first argument.
See [context](context.md) for the concrete implementation and [cap](cap.md)
for signing and verification semantics.

```scheme
(import :std/ensemble/ucan/ext)
```

### Construction Methods

| Method | Arguments after the context | Result |
| --- | --- | --- |
| `grant!` | type, issuer, audience, protocol, expiration, optional `subject:` and `group:` | Signed root `Token` |
| `delegate!` | parent, type, issuer, audience, protocol, optional `subject:`, `expire:` and `group:` | Signed chained `Token` |
| `invoke!` | parent, issuer, audience, protocol, optional `expire:` and `group:` | Signed `INVOKE` token |
| `broadcast!` | parent, issuer, audience, protocol, optional `expire:` and `group:` | Signed `BROADCAST` token |

The generic type arguments accept `DELEGATE`, `INVOKE`, or `BROADCAST`.
Issuer, audience, and protocol are strings; expiration is an integer Unix
timestamp. A root grant defaults to subject `"*"`. A delegation inherits its
parent’s subject and may narrow `"*"` to a canonical server DID. Every
subsequent link retains that DID. An invocation must name that server as
its audience. Broadcast requires a wildcard subject.

For example, the operator can grant Fare access to one site. Fare can delegate
to a laptop and inherit the same subject and expiration.

```scheme
(def grant (operator-ctx.grant! DELEGATE operator fare "/sys/inspect" expiry subject: site))
(fare-ctx.delegate! grant DELEGATE fare laptop "/sys/inspect")
```

`grant!` creates a token without a parent chain. Default token
arguments are empty, and the nonce and signature are populated by signing.

`grant!`, `delegate!`, and `provide!` require a canonical Ed25519 issuer and
canonical non-wildcard audience; audience `"*"` remains literal. They do not call
`ctx.normalize-did`. This precondition also applies to invocation, broadcast, and
provide wrappers. Normalize unsigned external inputs explicitly before calling
them. Low-level `sign-token!` and `ctx.sign!` reject noncanonical identities rather
than signing aliases or rewriting fields. Protocol and group strings are
capabilities, not DIDs.

`delegate!` requires a `DELEGATE` parent whose audience is the new issuer or
`"*"`, and whose protocol/group capabilities include the requested ones.
Expiration defaults to the parent's expiration and is clamped to its maximum
when explicitly supplied. Zero is an ordinary timestamp, not a "never expires"
sentinel. Signing an expired leaf can succeed, but verification rejects it.

Parent audience and child issuer are compared as exact canonical strings. The
parent's wildcard audience permits any canonical issuer. Signing verifies the
parent chain, including canonical identities at every node. The chain is borrowed
unchanged, not normalized or copied; its original fields, signatures, and
serialized bytes are preserved. Noncanonical signed parents must be reissued,
not normalized in place.

`invoke!` and `broadcast!` use the same delegation path rather than duplicating
validation. The optional group defaults to `#f` for grant, delegate, and invoke.
A present parent group does not include an absent child group under the current
capability rules; specify the desired group when required.

For `broadcast!`, the group defaults to the parent's group and must be a string.
The caller may supply a narrower group explicitly. A parent without group
capability cannot authorize a broadcast group.

The context's `sign!` method performs the actual signature operation. These
methods do not save tokens automatically or establish trust at a recipient.

### Providing Output Tokens

`provide!` takes type, issuer, audience, protocol, and expiration. Its optional
keywords are `group:` (default `#f`), `subject:`, and `min-expire:`. An invocation
selects output anchors that cover the destination. A delegation selects anchors covering the requested
subject. It returns a signed direct grant followed by signed
delegations through matching output anchors.

An output anchor must:

- Be an unexpired `DELEGATE` token, as selected through `output-anchors`.
- Address the requested issuer, or use the wildcard audience `"*"`.
- Expire at or after the minimum expiration, which defaults to the requested expiration.
- Include the requested protocol and group capabilities.

Output-anchor audience comparisons use exact canonical identity strings; neither
requested identities nor stored anchors are normalized during selection or
construction. Unlike delegation eligibility, input-anchor trust
matching treats `"*"` as matching only `"*"`; see [cap](cap.md).

To accept shorter proofs, pass an earlier absolute Unix time as the minimum,
or `0` to accept any live matching anchor. Each child expires at the earlier
of the requested expiry and its parent’s expiry. The direct grant retains
the requested expiry. A minimum above the requested expiry raises a
`ContractViolation` before anchor lookup or signing. `CapabilityContext` cryptographically validates
both input and output anchors at insertion, including canonical chain identities,
signatures, delegation chains, and expiration. Invalid anchors are rejected
rather than stored.
Admission requires no existing root or input-anchor trust: trust is explicitly
configured with `add-root!` or `add-input-anchor!`; adding an output anchor does
not establish recipient-side trust.

`provide!` orders proofs by decreasing signed expiry. The direct grant comes
first and equally long anchored proofs retain their `output-anchors` order.

Exceptions from anchor retrieval, public-key lookup, crypto, and signing propagate
unchanged, including `ContractViolation` from a custom context. In particular,
failure to sign the direct grant is never suppressed. Decoder/key lookup exceptions
are not reclassified as verification results. Treat admitted tokens, borrowed
chains and identity strings as immutable; do not mutate them concurrently with
construction. Signing still performs its normal validation.

Convenience methods select the token type:

| Method | Arguments after the context |
| --- | --- |
| `provide-delegate!` | issuer, audience, protocol, expiration, optional `subject:`, `group:` and `min-expire:` |
| `provide-invoke!` | issuer, audience, protocol, expiration, optional `group:` and `min-expire:` |
| `provide-broadcast!` | issuer, protocol, expiration, group, optional `min-expire:` |

`provide-broadcast!` uses audience `"*"` and requires a positional string group.

### Revocation

These extensions do not provide a revocation API or implement revocation token
construction or revocation policy.

## Exports

| Binding | Purpose |
| --- | --- |
| [`defcap-ext`](#defcap-ext) | Define a capability context extension. |
| [`CapabilityContext-broadcast!`](#capabilitycontext-broadcast) | Create a signed broadcast token. |
| [`CapabilityContext-delegate!`](#capabilitycontext-delegate) | Create a signed delegation. |
| [`CapabilityContext-grant!`](#capabilitycontext-grant) | Grant a capability. |
| [`CapabilityContext-invoke!`](#capabilitycontext-invoke) | Create a signed invocation. |
| [`CapabilityContext-provide!`](#capabilitycontext-provide) | Select output credentials for a request. |
| [`CapabilityContext-provide-broadcast!`](#capabilitycontext-provide-broadcast) | Provide a broadcast credential. |
| [`CapabilityContext-provide-delegate!`](#capabilitycontext-provide-delegate) | Provide a delegation. |
| [`CapabilityContext-provide-invoke!`](#capabilitycontext-provide-invoke) | Provide an invocation. |
| [`order-auth-tokens`](#order-auth-tokens) | Order candidate credentials. |

## Reference

### Macros

#### defcap-ext

```scheme def
(defcap-ext head body rest ...)
```

`(defcap-ext (name ctx arg ...) body ...)` defines a `CapabilityContext`
extension method. The context is its first argument.

### Procedures

For a `ctx` of type `CapabilityContext`, the dotted call `(ctx.grant! ...)`
expands to `(CapabilityContext-grant! ctx ...)`. The signatures below
show the context as the first argument.

#### CapabilityContext-broadcast!

```scheme def
(def (CapabilityContext-broadcast! (ctx : CapabilityContext)
                                   (t              :  Token)
                                   (issuer         :  :string)
                                   (audience       :  :string)
                                   (protocol       :  :string)
                                   expire: (expire :  :integer := (Token-expire t))
                                   group: (group   :  :string  := (Token-group t)))
  => Token)
```

Create a broadcast token. The defaults come from the parent token.

#### CapabilityContext-delegate!

```scheme def
(def (CapabilityContext-delegate! (ctx : CapabilityContext)
                                  (t                :  Token)
                                  (type             :~ (one-of ,DELEGATE ,INVOKE ,BROADCAST)
                                                    :- :fixnum)
                                  (issuer           :  :string)
                                  (audience         :  :string)
                                  (protocol         :  :string)
                                  expire: (expire   :  :integer := (Token-expire t))
                                  group: (group     :? :string := #f)
                                  subject: (subject :  :string := (Token-subject t)))
  => Token)
```

Delegate from a `DELEGATE` token. The child expires no later than its parent.

#### CapabilityContext-grant!

```scheme def
(def (CapabilityContext-grant! (ctx : CapabilityContext)
                               (type             :~ (one-of ,DELEGATE ,INVOKE ,BROADCAST)
                                                 :- :fixnum)
                               (issuer           :  :string)
                               (audience         :  :string)
                               (protocol         :  :string)
                               (expire           :  :integer)
                               group: (group     :? :string := #f)
                               subject: (subject :  :string := "*"))
  => Token)
```

Create a signed root token. The subject defaults to `"*"`.

#### CapabilityContext-invoke!

```scheme def
(def (CapabilityContext-invoke! (ctx : CapabilityContext)
                                (t              :  Token)
                                (issuer         :  :string)
                                (audience       :  :string)
                                (protocol       :  :string)
                                expire: (expire :  :integer := (Token-expire t))
                                group: (group   :? :string := #f))
  => Token)
```

Delegate an invocation. The expiry defaults to that of the parent.

#### CapabilityContext-provide!

```scheme def
(def (CapabilityContext-provide! (ctx : CapabilityContext)
                                 (type                   :~ (one-of ,DELEGATE ,INVOKE ,BROADCAST)
                                                         :- :fixnum)
                                 (issuer                 :  :string)
                                 (audience               :  :string)
                                 (protocol               :  :string)
                                 (expire                 :  :integer)
                                 group: (group           :? :string := #f)
                                 subject: (subject       :  :string := (if (fx= type INVOKE) audience "*"))
                                 min-expire: (min-expire :~ (? (and exact-integer? (cut <= <> expire)))
                                                         :- :integer := expire))
  => (List Token))
```

Choose signed credentials in order of decreasing expiry. The minimum defaults to `expire`.

#### CapabilityContext-provide-broadcast!

```scheme def
(def (CapabilityContext-provide-broadcast! (ctx : CapabilityContext)
                                           (issuer                 :  :string)
                                           (protocol               :  :string)
                                           (expire                 :  :integer)
                                           (group                  :  :string)
                                           min-expire: (min-expire :  :integer := expire))
  => (List Token))
```

Request broadcast credentials for `group` with wildcard audience and subject.

#### CapabilityContext-provide-delegate!

```scheme def
(def (CapabilityContext-provide-delegate! (ctx : CapabilityContext)
                                          (issuer                 :  :string)
                                          (audience               :  :string)
                                          (protocol               :  :string)
                                          (expire                 :  :integer)
                                          group: (group           :? :string := #f)
                                          subject: (subject       :  :string := "*")
                                          min-expire: (min-expire :  :integer := expire))
  => (List Token))
```

Request delegation credentials. The subject defaults to `"*"`.

#### CapabilityContext-provide-invoke!

```scheme def
(def (CapabilityContext-provide-invoke! (ctx : CapabilityContext)
                                        (issuer                 :  :string)
                                        (audience               :  :string)
                                        (protocol               :  :string)
                                        (expire                 :  :integer)
                                        group: (group           :? :string := #f)
                                        min-expire: (min-expire :  :integer := expire))
  => (List Token))
```

Request invocation credentials with the audience as the subject.

#### order-auth-tokens

```scheme def
(def (order-auth-tokens (tokens : List))
  => List)
```

Sort tokens by decreasing expiration time. Tokens with the same expiration
retain their relative order.

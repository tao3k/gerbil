# Host Envelope Authorization

## Overview

Import `:std/ensemble/host/auth` for internal outbound credential preparation and
inbound authorization. Host sender/input workers use it internally; it is not
re-exported by the Host facade. The [codec](codec.md) verifies detached signatures;
this module handles the separate identity and capability policy boundary.

A message can have a recognizable sender while requesting an operation that
sender may not perform. These are separate questions during delivery, and they
lead to different diagnostics.

```scheme
(import :std/ensemble/host/auth)
```

### Pipeline And Ownership

Before preparation, Host must select the remote envelope expiration once, resolve
its source and register any LocalActor source under its canonical UUID. Preparation
expects Handle endpoints with canonical Ed25519 `host` DIDs and a canonical sending
Host DID argument. Normalize unsigned external identities before this boundary.
It checks the source against the supplied sending Host DID,
but does not register actors, rewrite Handles, resolve aliases, change the payload,
or choose/refresh expiration. Actor names are not authorization scopes.

Preparation mutates the moved Auth/Continue wrappers only after credentials and
reply grants have been obtained. Signed tokens and parent chains are borrowed
without mutation or copying. Treat these graphs and their identity strings as
immutable, despite their mutable runtime representations. A missing Auth is created.
Nonce generation and detached signing remain the codec's responsibility.
Preparation does not mutate roots or
anchors, save tokens, dial, publish or enqueue. Success transfers no component or
key ownership; failure does not return envelope ownership to its original sender.

On input, first use the authenticated peer's public key with the codec, then call
`verify-envelope-auth!` with that same canonical peer DID and the receiving Host's
canonical DID. Do not substitute the decoded source DID as the authenticated peer.
The verifier relies on the codec-established canonical Handle endpoints and
Auth/nonce/nonempty Token-list structure rather than repeating those checks.
It is not a standalone validator for arbitrary in-process
Envelope objects and does not verify detached signatures itself.

Both entry points require an explicit expiration strictly in the future. Verification
rechecks it after codec work. Callers must still check time at publication/dispatch
boundaries; these functions do not establish an ongoing deadline.

### Outgoing Hints

`Envelope.auth.auth` accepts these caller-side forms:

| Hint | Preparation |
| --- | --- |
| `#f`, including absent Auth | Use `CapabilityContext.provide-invoke!`: direct INVOKE plus alternatives from eligible output anchors. |
| DELEGATE Token | Check full expiration coverage before `invoke!`, then derive one INVOKE using the existing chain/capability validation. |
| INVOKE Token | Validate matching operation and cryptographic chain; reuse that exact token as the sole candidate. |

Other token kinds are rejected. Other objects, including caller-supplied lists,
are contract violations. Explicit hints never fall back to unrelated context
credentials. Checking expiration before delegation is essential because the UCAN
helper otherwise clamps it to the parent's lifetime.

The completed wire form is a nonempty list of INVOKE tokens. Invocation leaves
must have the sending Host as issuer, a concrete receiving Host audience, the exact
envelope protocol, no group, and an expiration covering the envelope. Exact leaf
protocol matching follows Network invocation semantics; DELEGATE capabilities may
cover a broader protocol and narrow during issuance. Wildcard delegation parents
remain supported by the UCAN helper, but a wildcard INVOKE audience is not a direct
Host invocation.

DID comparisons use exact canonical identity strings, never `context.normalize-did`.
Aliases are not accepted as equivalent signed identities. Existing INVOKE hints use
`verify-token` for canonical chain identities, signatures, expiration and chain
validity, not this context's incoming trust policy.
The destination owns the eventual invocation trust decision. Context output anchors
are already verified when installed; normal issuance semantics remain unchanged.

### Continuations And Delegation

If a continuation has no auth, issue a direct DELEGATE from the sending Host to the
receiving Host for `Continue.protocol`, expiring at the envelope's selected expiry.
The subject is the sending Host’s DID, where the reply will be delivered.
No continuation means no grant.

An explicit continuation token must be a DELEGATE addressed to the receiving Host,
with the request sender’s DID as its exact subject. It must cover the continuation
protocol and expiration and carry no group. Its signatures
and chain must verify. It is preserved unchanged; invalid explicit grants are not
replaced. The same checks apply to an incoming continuation after invocation
authorization succeeds.

These checks do not require the request receiver to trust the reply grant's issuer
as an incoming root. It is outgoing reply authority there, and the eventual reply
receiver applies its own trust policy when the grant is exercised. Similarly,
explicit outgoing grants are not promises that a future receiver will accept them.

Reply authority is intentionally not tied to actor name, request protocol, one
interaction or one use. The recipient may further delegate it. For example, a grant
A → B may become A → B → C, followed by an INVOKE C → A for the reply protocol.
C sends under its own authenticated identity; unchanged third-party forwarding is
still rejected by the source/peer equality check.

### Receiving Policy And Failures

The source Host must match the authenticated peer and destination Host must match
the receiving Host. At least one candidate must match the invocation operation and
succeed under `CapabilityContext.verify`, including its root/input-anchor policy.
Ordinary nonmatching, expired, malformed-token, bad-signature or untrusted candidates
can be skipped in favor of a later valid alternative. Noncanonical signed references
either fail exact operation matching or yield `!MalformedTokenVerificationError`
during chain verification. Context exceptions propagate rather than being silently
treated as another untrusted candidate.

Under the canonical endpoint contract, a malformed or noncanonical incoming
`Handle.host` is rejected by the codec before authorization, not by context
normalization or key lookup. See the [codec verification boundary](codec.md#verification-boundary)
for the endpoint checks. Protocol and continuation-protocol strings
are not DIDs; wildcard delegation audiences remain supported, but endpoints and
Host INVOKE audiences must be concrete canonical DIDs.

Identity mismatches, missing/expired envelope lifetime, invalid explicit INVOKE or
continuation grants, unsupported token kinds and no usable trusted candidate raise
Network's `AuthorizationFailure` with no wire reason. Invalid hint representation
raises `ContractViolation`. Underlying delegation, key lookup, signing, storage and
custom-context exceptions propagate unchanged, including raised `#f`. In particular,
invalid explicit DELEGATE edges retain the UCAN helper's contract errors. This module
does not relabel arbitrary exceptions or log token contents.

A matching, correctly signed invocation rejected only for lack of a trusted anchor raises `AuthorizationRequired` when its return grant verifies. The reader can use that grant for a pre-dispatch refusal. Bad credentials and one-way messages remain ordinary rejection outcomes.

The receiving worker owns rejection logging, skipping and activity accounting.
Neither authorization failure nor success here closes a stream, sends an error
reply, refreshes an idle timer, or implements replay deduplication.

## Exports

| Export | Description |
| --- | --- |
| [`check-envelope-auth`](#check-envelope-auth) | Check the same credentials and return a verified request's need for additional authority to the reader. |
| [`prepare-envelope-auth!`](#prepare-envelope-auth) | Complete invocation credentials and continuation grants in a moved outgoing envelope. |
| [`verify-envelope-auth!`](#verify-envelope-auth) | Enforce receiving Host/peer identity and trusted invocation authority after codec verification. |

## Reference

### Procedures

#### check-envelope-auth

```scheme def
(def (check-envelope-auth (ctx      : CapabilityContext)
                          (host     : :string)
                          (peer     : :string)
                          (envelope : Envelope))
  => :t)
```

`check-envelope-auth` returns `#f` on acceptance.
It returns an `AuthorizationRequired` value when the invocation and return grant
verify and the receiver lacks a trusted anchor. Other verification failures
raise. The reader sends an authorization reply only for the returned value and
checks expiry again before acting on it.

#### prepare-envelope-auth!

```scheme def
(def (prepare-envelope-auth! (ctx      : CapabilityContext)
                            (host     : :string)
                            (envelope : Envelope))
  => :void)
```

`context` is a CapabilityContext, `host-did` the sending Host's canonical DID string,
and `envelope` an owned outgoing Envelope with canonical Handle host identities and
selected expiration.
On success, Auth.auth contains completed INVOKE alternatives and any continuation
contains its DELEGATE grant. Existing explicit signed tokens are borrowed unchanged.

#### verify-envelope-auth!

```scheme def
(def (verify-envelope-auth! (ctx      : CapabilityContext)
                           (host     : :string)
                           (peer     : :string)
                           (envelope : Envelope))
  => :void)
```

`context` is the receiving Host's CapabilityContext, `host-did` its canonical DID,
`peer-did` the authenticated connection peer's canonical DID, and `envelope` the
successfully codec-verified Envelope. Returns void on successful identity,
invocation and continuation checks;
otherwise raises as described above. It does not dispatch or mutate the envelope.

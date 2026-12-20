# Capabilities in Gerbil Ensembles

Ensemble uses signed delegations to authorize operations between actors and
Hosts. Suppose two Servers, `site` and `dev`, trust our operator key. We
can give Fare four hours of inspection access on `site`. Fare can delegate
one hour to his laptop. The laptop proves its authority to `site` by
presenting the chain and signing an invocation with its own key. Neither
Server needs Fare’s key in its configuration. The same chain fails on
`dev`, even though both Servers trust us.

The design draws on UCAN, the User Controlled Authorization Network.
Ensemble defines its own token semantics and signature format. A
[comparison with UCAN-WG](#relationship-to-the-ucan-wg-specifications)
below identifies the differences that matter when implementing or integrating
another system. For the surrounding runtime, see [Gerbil Ensembles](../ensemble.md).

## Reading a token

Three identities answer three different questions.

| Field | Question | Example delegation |
| --- | --- | --- |
| Issuer | Who signed this statement? | Our operator DID |
| Audience | Who receives it? | Fare’s profile DID |
| Subject | On which Server can the authority ultimately be exercised? | The DID of `site` |

A delegation authorizes the audience to issue a narrower token. An
invocation exercises authority. Its audience is the destination. Its
subject must equal its audience or be the literal `"*"`. For a network
or actor request, the receiver also checks that the invocation audience
is its own DID and that the invocation issuer is the authenticated sender.

A wildcard **subject** permits use at any Server whose policy trusts the
proof. A wildcard **audience** on a delegation lets any holder sign a child
using their own DID. These wildcards are independent. To give Fare authority
on every trusting Server while keeping control of who initially receives it,
choose Fare’s DID as audience and `"*"` as subject. For a grant intended
only for `site`, choose its DID as subject. An address change leaves the
grant valid. Reassigning the alias `site` to a new DID does not transfer it.
[Token fields](ucan/interface.md) · [DID encoding](ucan/did.md)

### Protocol, lifetime, group and arguments

- **Protocol** is a hierarchical path. `/sys` includes `/sys/inspect/v0`
  and `/sys/exec/v0`. `/sys/inspect` excludes `/sys/inspection` because the
  prefix must end at a segment boundary. `/` grants every protocol path.
  Network and Host invocation leaves must name the exact operation protocol.
- **Expiration** is an absolute unsigned Unix timestamp in seconds. Every
  link must still be live. A child can keep or shorten its parent’s expiry.
  A token expiring at the current second has expired.
- **Group** is a separate optional capability for broadcast. A group path
  may narrow to a descendant. An absent group covers only an absent group.
  Broadcast requires a wildcard subject. A Server-specific grant cannot
  be converted into authority to broadcast across Servers.
- **Arguments** are an ordered list of signed strings. Their meaning belongs
  to the protocol. The generic verifier does not interpret policies over
  arguments or enforce a parent’s arguments on a child. A token carrying
  strings alone does not restrict which shell commands or files can be used.

Each token also includes a nonce and signature and may include its parent
delegation. Signing generates a fresh 16-byte nonce. A nonce distinguishes
issuances. Single-use and replay behavior belong to the operation. For
example, the data protocol atomically consumes a one-shot stream handler
on the first accepted open. [Capability inclusion](ucan/cap.md) ·
[One-shot transfers](svc/proto/data.md)

## Following a delegation to its invocation

The following table shows one Inspect grant. Names stand for distinct
canonical DIDs. All three links carry the subject `site`.

| Kind | Issuer → audience | Protocol | Expires |
| --- | --- | --- | --- |
| `DELEGATE` | Operator → Fare | `/sys/inspect/v0` | 16:00 |
| `DELEGATE` | Fare → laptop | `/sys/inspect/v0` | 13:00 |
| `INVOKE` | Laptop → site | `/sys/inspect/v0` | 12:05 |

Fare can issue separate children to his phone and laptop. Each device signs
with its own key. A copied delegation addressed to the laptop still requires
the laptop’s signing key to exercise. To delegate from a parent, its type must
be `DELEGATE` and its audience must match the new issuer or be `"*"`.
No child may extend the parent’s lifetime, protocol, group, or subject.
A wildcard subject may narrow to a DID once. After that every remaining
link must carry that exact DID, including intermediate delegations.

Changing the leaf audience to `dev` fails the subject check. Changing the
leaf subject too fails the parent check. Changing the first delegation’s
subject invalidates the operator’s signature. Merely forwarding an
invocation made by the laptop also fails when the authenticated sender is
another Host. A separate grant received through another chain is a separate
source of authority.

## What the receiver trusts

A valid signature proves who made a statement. The receiver’s capability
context determines whether that signer can confer the requested authority.

| Context entry | Use |
| --- | --- |
| Root DID | The receiver accepts authority from that issuer wherever it appears in an otherwise valid chain. Local principals present when the context opens are implicit roots. |
| Input anchor | An explicit local trust decision for a particular issuer, audience and scope. It can establish partial trust without trusting that issuer for every operation. |
| Output anchor | A stored delegation the local principal can use as a parent when issuing a proof. Installing one supplies outgoing authority and leaves incoming trust alone. |
| Saved token | A record of an issuance. Saving a token does not install an anchor. The agent and Server Cap facade save the delegations they issue for administration. |

Verification first checks signatures, canonical identities, expiry and
attenuation throughout the chain. Only then does the context check trust.
For an input anchor the submitted leaf must fit its expiry. A link in
the submitted chain must match the anchor’s issuer and audience exactly
and fit its subject, protocol, and group. A wildcard audience on an input
anchor matches a wildcard audience at that link. An embedder can also
supply a direct-invocation trust policy for unchained invocations. The
receiving operation still checks the expected peer, destination and protocol.
[Verification rules](ucan/cap.md) · [Capability context](ucan/context.md)

When sending, the context can produce a directly signed proof and additional
proofs through suitable output anchors. A direct proof works when the
remote policy already trusts the sender. Otherwise, a chain can lead back
to an operator the receiver trusts. Cached anchors must cover the destination, protocol, and minimum lifetime
required by the operation. The profile agent treats the approved duration as
an upper bound and returns the longest-lived proofs first. Connection and stream admission also
account for the remaining lifetime needed to finish setup.
[Issuance and proof selection](ucan/ext.md) · [Network authentication](network/auth.md)

## An operator exchange

With an agent running for each operator, we give Fare connection, actor
transport, and Inspect authority on the same Server. The name `site` must
resolve uniquely in our address book. Fare supplies the DID of his profile.

```sh
gerbil ensemble -p work alias set fare "$FARE_DID"
gerbil ensemble -p work cap grant --for site --duration 4h fare \
  /network/connect/v0 /ensemble/actor/v0 /sys/inspect/v0 > site.tokens
```

We give Fare the resulting file. He imports it into his profile and uses
a local contact for the same Server DID.

```sh
gerbil ensemble -p fare cap provide site.tokens
gerbil ensemble -p fare client inspect site services
```

Fare’s agent can issue narrower delegations to his ephemeral console when
the console needs them. The profile stores the received grants as output
anchors. There is no need to run `cap require` at `site`. Use `cap require`
when the intention is to change the selected profile’s *incoming trust*.
A profile operator who explicitly wants the multi-Server form can pass
`--for '*'`. Quote the asterisk to prevent shell filename expansion.
[Command reference](../../tools/gxensemble.md) · [Agent](agent.md)

### On-demand requests and reply authority

A Client first tries the proofs it already has. A definite authorization
refusal identifies the target DID, protocol and required expiry. Within
an agent-enabled operation, the Client asks its agent for a delegation,
stores the returned output anchors, and retries. Establishing a connection
and calling a service may require different grants in the same operation.
Repeated refusal for the same target and protocol terminates the attempt.
An outer operation can supply a human-readable description for the prompt.
The signed subject binds the resulting grant to the target.
[On-demand authorization](auth.md)

When the console sends an actor request expecting a reply, it grants the
receiving Server a continuation protocol. **The Server is the audience
of that delegation. The console is its subject.** The Server may delegate
the work to another Host. That Host must issue its reply invocation to the
original console. The lifetime and protocol remain bounded by the return
grant. An explicit caller-supplied return grant undergoes the same checks.
[Envelope and continuation verification](host/auth.md)

## Signing, persistence and revocation

The signing profile uses Ed25519 over a canonical, length-delimited binary
record beginning with `ucan/v2`. It includes the subject and recursively
binds the chain, including ancestor signatures. The leaf signature slot is
empty during signing. Strings use UTF-8 and lengths count bytes. Transport
and signing are independent. Ensemble transports tokens with serde, and
the CLI exchanges one base64-encoded serde token per line. Changing the
presentation can preserve the signature if decoding yields the same signed
fields. For another implementation, start with the byte layout and the
cross-language test vectors. [Signing format and vectors](ucan/signing.md)

Version 1 did not sign a subject. Its tokens must be reissued. Opening an
older profile preserves its root DIDs and excludes its v1 token rows from
active trust and proof selection. The profile keeps saved, unexpired v2
issuances, including each chained grant returned in a batch. `REVOKE` is
reserved. Distributed revocation is unimplemented. Removing a local output
anchor prevents future selection there. A previously issued copy can still
be exercised elsewhere until expiry under the receiver’s policy.
[Capability storage](ucan/db.md)

## Relationship to the UCAN-WG specifications

Both designs let a principal delegate authority that another principal can
exercise or attenuate without sharing a private key. The comparison below
uses the working group’s **1.0 Delegation and Invocation** specifications
and its common encoding specification. The `v2` in Ensemble’s signing
domain is an Ensemble format version. [UCAN-WG specification]

| Aspect | UCAN-WG | Ensemble |
| --- | --- | --- |
| Subject and executor | A concrete delegation subject identifies the principal originating the chain. An invocation may specify a different executor in `aud`. [Delegation subject] · [Invocation agents] | The subject binds the terminal Server. A trusted operator may originate a chain for a different DID. Direct actor and stream invocations address the authenticated receiver explicitly. |
| Broad delegation | A null delegation subject has the working group’s powerline semantics. [Powerlines] | Literal `"*"` grants the ability on any trusting Server. A concrete child subject permanently narrows that chain. A wildcard audience is a different field. |
| Capability and arguments | Delegations use commands and policy predicates. Invocations carry structured arguments checked against those policies. [Delegation specification] · [Invocation arguments] | Authority is a protocol path, optional group, subject and expiry. Tokens sign ordered string arguments. The core verifier has no policy-expression evaluator. |
| Time bounds | A delegation may set a not-before time and can specify a null expiry. All proof validity intervals must overlap at execution. [WG time bounds] | Every token has a uint64 expiry in Unix seconds. Every child expires no later than its parent. There is no not-before field. |
| Proof representation | Invocation proofs identify the ordered delegations by CID. [Invocation proofs] | Each token embeds one parent. A sender may offer several complete candidate chains. The receiver can verify them from the request. |
| Encoding and keys | The common specification defines canonical DAG-CBOR signing, an envelope and a cryptosuite. [UCAN-WG canonicalization] | Ensemble uses Ed25519, canonical Ed25519 `did:key` strings, and the `ucan/v2` binary signing domain. Wire transport currently uses serde. |
| Trust and execution | The invocation specification defines tasks and identifies their authority through the subject’s delegation chain. [Invocation specification] | The receiving Host applies its root and input-anchor policy, authenticates the peer and dispatches an actor message or opens a stream. |

An independent client can implement the Ensemble encoding and verifier using
the published vectors. Interoperation with a UCAN-WG implementation needs
an explicit authority mapping and fresh signatures in the destination
format. Renaming `subject` to `sub` or re-encoding an existing signature
cannot preserve the two models’ different authorization decisions.

[UCAN-WG specification]: https://github.com/ucan-wg/spec
[UCAN-WG canonicalization]: https://github.com/ucan-wg/spec#canonicalization
[Delegation specification]: https://github.com/ucan-wg/delegation
[Delegation subject]: https://github.com/ucan-wg/delegation#subject
[Powerlines]: https://github.com/ucan-wg/delegation#powerline
[Invocation specification]: https://github.com/ucan-wg/invocation
[Invocation agents]: https://github.com/ucan-wg/invocation#agents
[Invocation arguments]: https://github.com/ucan-wg/invocation#arguments
[Invocation proofs]: https://github.com/ucan-wg/invocation#proofs
[WG time bounds]: https://github.com/ucan-wg/delegation#time-bounds

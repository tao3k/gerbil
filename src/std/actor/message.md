# Actor Messages

## Overview

An `Envelope` carries a payload together with its source, destination and
protocol. The optional fields describe how to reply, when delivery expires
and which authorization accompanies the message.

The [actor API](api.md) exports these types. See [interactions](interaction.md)
for sending and receiving messages and [serialization](serde.md) for their
wire representation.

```scheme
(import :std/actor/message)
```

### Peers

Destinations are `Peer` values: local thread wrappers, ensemble actor handles, or
named broadcast groups. Sources must also satisfy `Source?`: `LocalActor` and
`Handle` mix in `Source`, while `ActorGroup` does not. The mixin alone does not imply
`Peer`; both contracts are enforced on envelope construction and decoding. Direct
sends use `LocalActor`, not a bare Scheme thread; routing handles and groups is a
[Host](host.md) responsibility.

### Flat Envelope

Continuation, expiration, and authorization are fields of [Envelope](#envelope),
not an options container. There is no `Options`, `ReplyOption`, or `AuthOption`
shim. In a reaction, `@continue` is a [Continue](#continue) descriptor or `#f`,
not a sequence number. The sequence counter only helps generate fresh protocol
names.

Constructing these records does not authenticate a message. Actor helpers carry
opaque auth hints; the [Host](host.md#authorization-boundary) must supply and
verify credentials at cross-host boundaries.

Sending [moves the envelope](host.md#send-ownership), including its mutable `Auth`
and `Continue` descriptors. The sender must not mutate or resend those objects
afterward. Host may normalize source and credentials in place; direct local
delivery likewise transfers the actual object rather than a copy. Shared immutable
payloads and grants are permitted, but mutable aliases must not race delivery or
serialization. Send failure does not restore ownership.

### Expiration

[Send and receive helpers](interaction.md) discard envelopes identified as expired
by [envelope-expired?](#envelope-expired-p). This is neither authorization checking
nor a guarantee of delivery. The integer wire expiration is distinct from a
precise fractional local waiting deadline.

## Exports

| Binding | Purpose |
| --- | --- |
| [`ActorGroup`](#actorgroup) | Peer naming an ensemble broadcast group. |
| [`Auth`](#auth) | Authorization hint or credentials and nonce. |
| [`Continue`](#continue) | Reply protocol and opaque authorization hint. |
| [`Envelope`](#envelope) | Payload, routing, protocol, and interaction metadata. |
| [`Handle`](#handle) | Peer addressing an actor by host and actor name. |
| [`LocalActor`](#localactor) | Peer wrapping a local Scheme thread. |
| [`Peer`](#peer) | Base struct for actor sources and destinations. |
| [`Source`](#source) | Independent mixin marking peers that can originate messages. |
| [`envelope-expired?`](#envelope-expired-p) | Tests an envelope's absolute expiration. |

Generated struct and class bindings are grouped with their whole entity;
compiler-generated procedure wrappers belong to their source procedure.

## Reference

### Types and templates

#### ActorGroup

```scheme def
(defstruct (ActorGroup Peer)
  ((name : :string))                 ; the name of the broadcast group
  final: #t)
```

Final `Peer` subtype, constructed with `(ActorGroup name)`. The `name` field is
the string name of an ensemble broadcast group. This is an address value, not a
group membership or reply-collection implementation. Generated bindings for the
type and field belong to this entry.

#### Auth

```scheme def
(defclass Auth
  ((auth      :  :t            := #f)   ; hint or completed authorization token(s)
   (nonce     :? :u8vector    := #f))  ; authorization nonce; signature is transport-detached
  final: #t)
```

Final, keyword-constructed class. Both fields default to `#f`:

| Field | Type | Meaning |
| --- | --- | --- |
| `auth` | Any value | Caller-side hint or completed authorization token(s). |
| `nonce` | Nullable byte vector | Authorization nonce. |

Generated constructor, predicate, and field bindings belong to this entry.
The record carries data, not verification behavior. Direct in-process delivery
does not require `Auth`; the Host fills and verifies credentials across hosts.
Envelope signatures are detached transport data, not an Auth field. UCAN tokens
retain their own signatures.

#### Continue

```scheme def
(defclass Continue
  ((protocol : :string)
   (auth     : :t := #f))
  final: #t)
```

Final, keyword-constructed class with a required string `protocol:` field and
an optional `auth:` field accepting any value, defaulting to `#f`. Generated
constructor, predicate, and field bindings belong to this entry.

Advertises a reply protocol, not authority to invoke the request's protocol.
The Host supplies reply grants; actor helpers carry them as opaque auth hints.
See [reply construction](interaction.md#reply-construction) for their use.

#### Envelope

```scheme def
(defclass Envelope
  ((source   :~ (? (and Source? Peer?)) :- Peer) ; a peer that can originate messages
   (dest     :  Peer)              ; the destination of the message
   (message  :  :t)                ; the message
   (protocol :  :string)           ; dispatch and authorization protocol
   (continue :? Continue := #f)     ; optional reply protocol and grant
   (expire   :? :integer := #f)     ; interaction expiration (unix seconds)
   (auth     :? Auth := #f))        ; optional locally, required across hosts
  final: #t)
```

Final, keyword-constructed class with the following fields. Generated
constructor, predicate, and field bindings are documented as part of this entity.

| Field | Type | Default / meaning |
| --- | --- | --- |
| `source` | `Peer` satisfying `Source?` | Required sender; groups are excluded. |
| `dest` | `Peer` | Required destination. |
| `message` | Any value | Required payload. |
| `protocol` | String | Required dispatch and authorization protocol. |
| `continue` | Nullable `Continue` | `#f`; optional reply protocol and grant. |
| `expire` | Nullable integer | `#f`; otherwise absolute Unix seconds. |
| `auth` | Nullable `Auth` | `#f`; optional locally, required across hosts. |

The class permits an absent `auth`; enforcing cross-host credentials is the
Host's responsibility. Constructing an envelope neither sends it nor checks
whether its expiration has passed.

#### Handle

```scheme def
(defstruct (Handle Source Peer)
  ((host  : :string)                 ; the actor host; if empty, implies the local actor host
   (actor : :string))                ; the actor name
  final: #t)
```

Final `Peer` subtype with the `Source` mixin, constructed with `(Handle host actor)`. Both `host` and
`actor` are strings: the actor host and actor name respectively. An empty host
string denotes the local actor host. Construction records the address; it does
not perform lookup or registration. Generated bindings for the type and its
fields belong to this entry.

#### LocalActor

```scheme def
(defstruct (LocalActor Source Peer)
  ((thread : :thread))               ; the peer actor thread
  final: #t)
```

Final `Peer` subtype with the `Source` mixin, constructed with `(LocalActor thread)`. Its sole field,
`thread`, has the `:thread` contract and identifies the local actor thread.

Text formatting treats ordinary and actor threads as opaque named objects, for
example `#{thread::t name: resolver-response}` with `%s`. The serde scanner visits
the name, including shared or cyclic names, but not actor state, locals, mailbox
or scheduler internals. This supports structured LocalActor logging, not transport
serialization or reconstruction of a running thread.
Generated constructor, predicate, and field accessors are part of this entity.

#### Peer

```scheme def
(defstruct Peer ())
```

Fieldless base struct for actor peers, constructed with `(Peer)`. `LocalActor`,
`Handle`, and `ActorGroup` extend it. Its generated predicate and type bindings
belong to this entry; the base struct itself supplies no routing behavior.

#### Source

```scheme def
(defclass Source ())
```

Fieldless mixin class for message origins. It is independent of `Peer` and supplies
no routing behavior. `LocalActor` and `Handle` inherit both `Peer` and `Source`, so
they can be sources or destinations. An `ActorGroup` can only be a destination.
Generated class bindings belong to this entry.

### Procedures

#### envelope-expired? {#envelope-expired-p}

```scheme def
(def (envelope-expired? (e : Envelope)
                        (now #f :? :integer))
  => :boolean)
```

`(envelope-expired? e [now]) => :boolean`, with an `Envelope` argument `e` and an
optional nullable integer `now`, defaulting to `#f`. Returns true exactly when
`e.expire` is present and less than or equal to `now`. If `now` is omitted or
`#f`, uses current Unix seconds instead. Without an expiration it returns `#f`,
even if a continuation is present; it does not read the clock in that case.
The predicate does not mutate or deliver the envelope.

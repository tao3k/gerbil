# Address Book Codec

## Overview

`:std/ensemble/host/addrbook/codec` provides the bounded semantic endpoint encoding and
registration normalization used by the address book, publisher, and resolver. It
does not serialize runtime object graphs, DNS resolution caches, or native keys.

A registration can arrive over the network or be read back from disk. Applying
the same normalization to both paths lets the resolver compare endpoint values
independently of their original spelling.

```scheme
(import :std/ensemble/host/addrbook/codec)
```

### Endpoint Format

Every blob starts with version byte `1` and one kind byte. Inet4 stores a big-endian
16-bit port followed by exactly four IP bytes; Inet6 uses exactly sixteen IP bytes.
DNS stores the port followed by the remaining strict UTF-8 host bytes. Unix stores
the remaining strict UTF-8 filesystem path bytes.

A scoped route stores a four-byte big-endian scope length, the lowercase scope
name in UTF-8, and one complete Inet4, Inet6, DNS or Unix endpoint blob. The
decoder checks the name against `maximum-dns-name-bytes` and the complete
blob against `maximum-registration-bytes`. Nested scopes are rejected.
Registration equality includes the scope. The publisher and address book
preserve the announced order so each dialer can apply its own scope preference.
Upgrade registry and resolver readers before publishing scoped routes. Older
readers reject the new kind even if the registration also has a bare endpoint.

Ports are in
`1..65535`. Unix paths are nonempty, and at most 107 UTF-8 bytes. DNS
names are nonempty, spelling-preserving, and bounded by policy. Bare IP,
null, base, and unknown address values are rejected. Decoding checks version, tag,
exact or minimum lengths, strict UTF-8 decoding with re-encoding equality, and all bounds before object
construction. DNS `resolved` begins empty.

The re-encoding check guards a confirmed defect in the bundled Gambit decoder's
three- and four-byte continuation validation. It is necessary until that decoder
is fixed; malformed bytes must not silently normalize into a different encoding.

### Registration Validation

Structural normalization canonicalizes the DID through strict `normalize-did`
validation; already canonical Base64url input avoids native key construction and
re-encoding. Valid Base58btc (`z`) aliases remain accepted. Malformed encodings,
including padding, trailing junk, and nonzero Base64url pad bits, are rejected with
`ContractViolation`, not normalized by a permissive decoder. It sorts
and deduplicates aliases case-sensitively and normalizes every address through the
semantic codec. Dynamic records require at least one address and a bounded interval
`issued-at < expire <= issued-at + maximum-lifetime`. Static records may have no
addresses only when they also have no aliases.

Dynamic admission additionally requires `expire > effective-now` and
`issued-at <= wall-now + allowed-future-skew`. Storage supplies one captured wall
time and `effective-now = max(wall-now, durable-reclamation-floor)`; there is no
public clock callback or mutable clock override.

Record-size accounting includes four-byte lengths/counts for host, each address,
and each alias, one timestamp-presence byte, and two signed-64 timestamps for a
dynamic record. It is deterministic admission accounting for this value model, not
a generic runtime serialization format.

## Exports

| Export | Description |
| --- | --- |
| [`address-codec-version`](#address-codec-version) | Current endpoint format version, `1`. |
| [`address-kind-inet4`](#address-kind-inet4) | Inet4 kind byte. |
| [`address-kind-inet6`](#address-kind-inet6) | Inet6 kind byte. |
| [`address-kind-unix`](#address-kind-unix) | Filesystem Unix kind byte. |
| [`address-kind-dns`](#address-kind-dns) | DNS kind byte. |
| [`address-kind-scope`](#address-kind-scope) | Scoped endpoint kind byte. |
| [`admit-dynamic-host-registration`](#admit-dynamic-host-registration) | Apply captured-time dynamic admission. |
| [`admit-normalized-dynamic-host-registration`](#admit-normalized-dynamic-host-registration) | Apply admission to an already normalized registration. |
| [`decode-host-address`](#decode-host-address) | Decode one exact bounded endpoint blob. |
| [`encode-host-address`](#encode-host-address) | Encode one supported endpoint. |
| [`host-registration-encoded-size`](#host-registration-encoded-size) | Compute deterministic bounded-record accounting. |
| [`host-registration-semantic=?`](#host-registration-semantic) | Compare normalized semantic snapshots. |
| [`normalize-address-book-limits`](#normalize-address-book-limits) | Validate and snapshot limits. |
| [`normalize-host-did`](#normalize-host-did) | Bound and canonically normalize a DID. |
| [`normalize-host-registration`](#normalize-host-registration) | Structurally validate and copy a registration. |
| [`normalize-host-registration/normalized-limits`](#normalize-host-registrationnormalized-limits) | Normalize under an existing policy snapshot. |
| [`normalized-host-registration-semantic=?`](#normalized-host-registration-semantic) | Compare already normalized semantic snapshots. |

## Reference

### Constants

The first byte identifies the codec version and the second identifies the address kind.

#### address-codec-version

```scheme def
(def address-codec-version 1)
```

The current endpoint format version, `1`. Unknown versions are rejected.

#### address-kind-inet4

```scheme def
(def address-kind-inet4 1)
```

The stable Inet4 endpoint discriminator, `1`.

#### address-kind-inet6

```scheme def
(def address-kind-inet6 2)
```

The stable Inet6 endpoint discriminator, `2`.

#### address-kind-unix

```scheme def
(def address-kind-unix 3)
```

The stable filesystem Unix endpoint discriminator, `3`.

#### address-kind-dns

```scheme def
(def address-kind-dns 4)
```

The stable DNS endpoint discriminator, `4`. Unknown kinds are rejected.

#### address-kind-scope

```scheme def
(def address-kind-scope 5)
```

The scoped endpoint discriminator, `5`.

### Procedures

#### admit-dynamic-host-registration

```scheme def
(def (admit-dynamic-host-registration (registration  : HostRegistration)
                                       (limits        : AddressBookLimits)
                                       (wall-now      : :integer)
                                       (effective-now : :integer))
  => HostRegistration)
```

Implementation-level seam for deterministic database admission. It normalizes the
record, rejects static records, expired records, excessive future issuance, invalid
signed-64 times, and an effective time earlier than wall time. A future public facade
must not re-export this supplied-time seam.

#### admit-normalized-dynamic-host-registration

```scheme def
(def (admit-normalized-dynamic-host-registration
      (registration  : HostRegistration)
      (limits        : AddressBookLimits)
      (wall-now      : :integer)
      (effective-now : :integer))
  => HostRegistration)
```

Applies captured-time admission to a registration and limits snapshot already
normalized at a trust boundary. It returns the same registration object and performs
no DID decoding or structural normalization. This implementation-level seam is not
re-exported by the public address-book facade.

#### decode-host-address

```scheme def
(def (decode-host-address (bytes  : :u8vector)
                          (limits : AddressBookLimits := (AddressBookLimits)))
  => Address)
```

Validates the complete blob before constructing a fresh endpoint value.

#### encode-host-address

```scheme def
(def (encode-host-address (address : Address)
                           (limits  : AddressBookLimits := (AddressBookLimits)))
  => :u8vector)
```

Validates and encodes a supported semantic endpoint. The returned byte vector is
fresh and contains no DNS cache state. The registration-byte limit also bounds the
standalone endpoint blob, so successful encoding is decodable under the same limits.

#### host-registration-encoded-size

```scheme def
(def (host-registration-encoded-size (registration : HostRegistration)
                                     (limits       : AddressBookLimits := (AddressBookLimits)))
  => :fixnum)
```

Returns the deterministic record-accounting size. Element types are established by
the registration slot contracts; endpoint encoding still validates endpoint policy.

#### host-registration-semantic=?

```scheme def
(def (host-registration-semantic=? (left   : HostRegistration)
                                    (right  : HostRegistration)
                                    (limits : AddressBookLimits := (AddressBookLimits)))
  => :boolean)
```

Compares canonical host, normalized alias set, timestamps, and ordered endpoint
encodings. DNS resolved-cache contents and object identity are ignored.

#### normalize-address-book-limits

```scheme def
(def (normalize-address-book-limits (limits : AddressBookLimits))
  => AddressBookLimits)
```

Checks cross-field relationships and returns a fresh effective policy snapshot.

#### normalize-host-did

```scheme def
(def (normalize-host-did (did    : :string)
                         (limits : AddressBookLimits := (AddressBookLimits)))
  => :string)
```

Rejects overlong input, accepts supported Ed25519 `did:key`
encodings, and returns the canonical Base64url DID representation. Canonical input
uses the `normalize-did` fast path without native key construction or re-encoding.
Only canonical unpadded Base64url (`u`) and valid Base58btc (`z`) encodings of the
Ed25519 payload are accepted. Malformed encodings raise `ContractViolation`,
including invalid alphabet characters, lengths, padding, trailing junk, and
nonzero Base64url pad bits. Resource errors propagate unchanged.

#### normalize-host-registration

```scheme def
(def (normalize-host-registration (registration : HostRegistration)
                                   (limits       : AddressBookLimits := (AddressBookLimits)))
  => HostRegistration)
```

Validates and snapshots the supplied limits, then validates static/dynamic shape,
interval, counts, text, endpoints, and total record size. Returns a canonical record
owning fresh lists and endpoint payload snapshots. Alias strings are shared with the
input and must be treated as immutable by callers. It intentionally does not assert
current liveness, allowing static values and validated stale ordering receipts to use
the same structural path.

#### normalize-host-registration/normalized-limits

```scheme def
(def (normalize-host-registration/normalized-limits
      (registration : HostRegistration)
      (limits       : AddressBookLimits))
  => HostRegistration)
```

Normalizes an external registration under an `AddressBookLimits` snapshot already
validated by its owner. It canonicalizes the host DID exactly once. This
implementation-level seam is not re-exported by the public address-book facade.

#### normalized-host-registration-semantic=?

```scheme def
(def (normalized-host-registration-semantic=?
      (left   : HostRegistration)
      (right  : HostRegistration)
      (limits : AddressBookLimits))
  => :boolean)
```

Compares two registrations already normalized under the supplied limits without DID
decoding or structural normalization. This implementation-level seam is not
re-exported by the public address-book facade.

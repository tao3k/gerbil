# Address Book Interface

## Overview

`:std/ensemble/host/addrbook/interface` defines registration values, address-book
resource limits, and the passive storage contract. Constructed registrations are
typed containers; callers validate and normalize them through the codec module
before treating them as storage or wire values.

A registration describes one Host's advertised endpoints. An
`AddressBookLimits` value describes how much the store can accept. Keeping
these separate allows the same registration to be considered by stores with
different limits.

```scheme
(import :std/ensemble/host/addrbook/interface)
```

### Registration Categories

A registration is static exactly when both `issued-at` and `expire` are `#f`, and
dynamic exactly when both are exact integer Unix timestamps. Mixed timestamps are
invalid. Static and dynamic registrations remain separate records, including when
they share a host or alias.

Aliases are case-sensitive semantic names. Normalization sorts and deduplicates
them, but does not trim, lowercase, or impose DNS syntax. Address order is retained
as preference order.

### Ownership

The codec returns normalized records with fresh address payloads and list snapshots.
Alias strings are shared with the input and must be treated as immutable by callers.
Callers treat normalized registrations and effective limits as immutable. An
`AddressBook` owns its storage and cleanup work; `close` is idempotent and live
operations after close raise `Closed`.

## Exports

`AddressBookLimits` has a `defobject-untaint` method, so configuration readers
validate its slot contracts before storage policy is used.

| Export | Description |
| --- | --- |
| [`AddressBook`](#addressbook) | Passive registration storage interface extending `Closer`. |
| [`AddressBookLimits`](#addressbooklimits) | Address-book validation and resource policy. |
| [`HostRegistration`](#hostregistration) | A complete host address and alias snapshot. |

## Reference

### Types and templates

#### AddressBook

```scheme def
(interface (AddressBook Closer)
  (host-addresses (host : :string))
  => List

  (name-hosts (alias         :  :string)
              limit:        (limit         :? :fixnum                         := #f)
              dynamic-only: (dynamic-only? :  :boolean                      := #f)
              effective:    (effective?    :  :boolean                      := #f))
  => List

  (update-host-registration! (registration : HostRegistration))
  => HostRegistration

  (set-static-host-registration! (host         :  :string)
                                 (registration :? HostRegistration))
  => :void

  (limits)
  => AddressBookLimits)
```

An interface extending `Closer` with these methods:

Generated method bindings, including `&AddressBook-*` used by typed dotted calls,
are exported explicitly. Construct the SQLite implementation with
[`new-address-book`](db.md#new-address-book).

| Method | Result and contract |
| --- | --- |
| `host-addresses(host)` | Zero, one, or two live records, dynamic before static. |
| `name-hosts(alias, limit:, dynamic-only:, effective:)` | Bounded canonical-DID order; category filtering and effective-record selection precede the limit. An omitted limit uses `default-name-limit`; explicit limits must be within `1..maximum-name-limit`. |
| `update-host-registration!(registration)` | Atomically validate and retain a complete dynamic snapshot, returning retained state. |
| `set-static-host-registration!(host, registration)` | Replace static state; `#f` or an empty static address set clears it. |
| `limits()` | Return the immutable-by-convention effective policy snapshot. |
| `close()` | Idempotently stop cleanup and release owned resources. |

Both boolean options default to `#f`, preserving the raw view of independently stored
categories. With `effective: #t`, a live dynamic registration shadows the entire static
record for that DID, even when the dynamic record omits the requested alias. Only when
no live dynamic registration exists may the static record contribute. Selection uses
the book's effective time, including its reclamation floor, and happens before alias
matching and LIMIT. This mode returns at most one record per DID. Combining it with
`dynamic-only: #t` returns only dynamic matches.

Neither mode mutates records or issues leases. Static entries remain independently
inspectable through raw reads and become effective fallback when dynamic data expires.
The resolver is responsible for constructing finite wire snapshots of selected static
entries without writing them back to the book.

The interface does not provide per-address dynamic mutation because a dynamic
registration is one issued whole snapshot.

#### AddressBookLimits

```scheme def
(defclass AddressBookLimits
  ((maximum-lifetime           :~ positive-sint64?     :- :integer := 3600)
   (allowed-future-skew        :~ nonnegative-sint64?  :- :integer := 60)
   (maximum-addresses          :~ positive-capacity?   :- :fixnum  := 16)
   (maximum-aliases            :~ positive-capacity?   :- :fixnum  := 64)
   (maximum-alias-bytes        :~ positive-capacity?   :- :fixnum  := 256)
   (maximum-dns-name-bytes     :~ positive-capacity?   :- :fixnum  := 1024)
   (maximum-did-bytes          :~ positive-capacity?   :- :fixnum  := 1024)
   (maximum-registration-bytes :~ positive-capacity?   :- :fixnum  := 32768)
   (default-name-limit         :~ positive-capacity?   :- :fixnum  := 64)
   (maximum-name-limit         :~ positive-capacity?   :- :fixnum  := 128))
  final: #t)
```

```scheme def
(AddressBookLimits maximum-lifetime: 3600
                   allowed-future-skew: 60
                   maximum-addresses: 16
                   maximum-aliases: 64
                   maximum-alias-bytes: 256
                   maximum-dns-name-bytes: 1024
                   maximum-did-bytes: 1024
                   maximum-registration-bytes: 32768
                   default-name-limit: 64
                   maximum-name-limit: 128)
```

A final keyword-constructed policy value. Durations and timestamps use exact
arithmetic; timestamp-bearing values must fit nonnegative signed 64-bit storage.
The maximum dynamic lifetime is fixed by each database instance. The default
name limit must not exceed the maximum name limit; codec normalization checks this
cross-field relationship and returns an independent snapshot.

#### HostRegistration

```scheme def
(defclass HostRegistration
  ((host      :  :string)
   (addresses :  (List Address))
   (aliases   :  (List :string) := [])
   (issued-at :? :integer    := #f)
   (expire    :? :integer    := #f))
  final: #t)
```

```scheme def
(HostRegistration host: host addresses: addresses aliases: aliases
                  issued-at: issued-at expire: expire)
```

A final keyword-constructed class containing canonical host DID, ordered endpoint
addresses, normalized aliases, and nullable issuance/expiration timestamps. Its raw
constructor enforces field types, including Address elements in `addresses` and
string elements in `aliases`, but not timestamp relationships, endpoint policy, or
size bounds. Use `normalize-host-registration` or
`admit-dynamic-host-registration` from [the codec](codec.md).

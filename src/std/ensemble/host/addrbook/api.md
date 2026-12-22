# Address Book API

## Overview

`:std/ensemble/host/addrbook/api` explicitly selects the internal address-book
surface. It requires SQLite support; value and codec modules remain independent.

A tool that only needs to read a registration from the wire can import the
[codec](codec.md) directly. Code opening the durable address book needs the
storage operations assembled here.

```scheme
(import :std/ensemble/host/addrbook/api)
```

### Use And Boundaries

Construct a book with a caller-controlled file path and optional effective limits.
Use `AddressBook` methods for whole dynamic snapshots, static local configuration,
DID lookups and nonunique semantic alias lookup. Close the book after all borrowers
have stopped. Inputs and returned snapshots are immutable by convention.

The book is passive storage, not an authorization boundary or resolver actor.
Static entries never become nonexpiring remote announcements. Returned stale mutation
state can be expired ordering information, unlike live lookup results. Anycast
selection and application message replay are not provided.

Backend types, SQL constants, captured-time admission, test clocks and fault hooks
are deliberately excluded. See [SQLite ownership and failures](db.md#persistence-and-ownership).

## Exports

| Binding | Purpose |
| --- | --- |
| [`AddressBook`](interface.md#addressbook) | Store and query host registrations by DID or alias. |
| [`AddressBookLimits`](interface.md#addressbooklimits) | Set registration, lookup and retention limits. |
| [`CorruptAddressBook`](db.md#corruptaddressbook), [`CorruptAddressBook?`](db.md#corruptaddressbook) | Report or recognize a schema or storage policy mismatch. |
| [`HostRegistration`](interface.md#hostregistration) | Represent a host's addresses, aliases and registration lifetime. |
| [`RegistrationConflict`](db.md#registrationconflict), [`RegistrationConflict?`](db.md#registrationconflict) | Report or recognize conflicting registrations with the same issue time. |
| [`decode-host-address`](codec.md#decode-host-address) | Decode a stored host address. |
| [`encode-host-address`](codec.md#encode-host-address) | Encode a host address for storage. |
| [`host-registration-encoded-size`](codec.md#host-registration-encoded-size) | Compute the encoded size of a registration. |
| [`host-registration-semantic=?`](codec.md#host-registration-semantic) | Compare registrations by their contents. |
| [`new-address-book`](db.md#new-address-book) | Open or create a SQLite address book. |
| [`normalize-address-book-limits`](codec.md#normalize-address-book-limits) | Validate and resolve the address book limits. |
| [`normalize-host-did`](codec.md#normalize-host-did) | Validate and normalize a host DID. |
| [`normalize-host-registration`](codec.md#normalize-host-registration) | Validate and normalize a host registration. |

This module defines no new procedures or types. All public definitions are linked
in the exports index; generated typed interface dispatch bindings are grouped with
`AddressBook` rather than a separate API.

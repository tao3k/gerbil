# Address Book API

`:std/ensemble/host/addrbook/api` explicitly selects the internal address-book
surface. It requires SQLite support; value and codec modules remain independent.

## Exports

| Export | Owning reference |
| --- | --- |
| `HostRegistration` and generated bindings | [Registration](interface.md#hostregistration) |
| `AddressBookLimits` and generated bindings | [Limits](interface.md#addressbooklimits) |
| `AddressBook` and generated bindings/methods | [Interface](interface.md#addressbook) |
| `new-address-book` | [Constructor](db.md#new-address-book) |
| `RegistrationConflict`, `RegistrationConflict?` | [Conflict](db.md#registrationconflict) |
| `CorruptAddressBook`, `CorruptAddressBook?` | [Corruption](db.md#corruptaddressbook) |
| `normalize-address-book-limits` | [Policy](codec.md#normalize-address-book-limits) |
| `normalize-host-did` | [DID](codec.md#normalize-host-did) |
| `normalize-host-registration` | [Normalization](codec.md#normalize-host-registration) |
| `encode-host-address` | [Encoding](codec.md#encode-host-address) |
| `decode-host-address` | [Decoding](codec.md#decode-host-address) |
| `host-registration-encoded-size` | [Size](codec.md#host-registration-encoded-size) |
| `host-registration-semantic=?` | [Equality](codec.md#host-registration-semantic) |

## Use And Boundaries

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

## Reference

This module defines no new procedures or types. All public definitions are linked
in the exports index; generated typed interface dispatch bindings are grouped with
`AddressBook` rather than a separate API.

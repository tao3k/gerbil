# Ensemble Address Book

`:std/ensemble/host/addrbook` is the internal storage facade for the durable passive SQLite address
book. Host opens and owns it; applications use the [Resolver facade](interface.md#resolver).
It re-exports only the selected [storage API](addrbook/api.md).

## Exports

| Export | Owning reference |
| --- | --- |
| `HostRegistration` and generated bindings | [Registration](addrbook/interface.md#hostregistration) |
| `AddressBookLimits` and generated bindings | [Limits](addrbook/interface.md#addressbooklimits) |
| `AddressBook` and generated bindings/methods | [Interface](addrbook/interface.md#addressbook) |
| `new-address-book` | [Constructor](addrbook/db.md#new-address-book) |
| `RegistrationConflict`, `RegistrationConflict?` | [Conflict](addrbook/db.md#registrationconflict) |
| `CorruptAddressBook`, `CorruptAddressBook?` | [Corruption](addrbook/db.md#corruptaddressbook) |
| `normalize-address-book-limits` | [Policy](addrbook/codec.md#normalize-address-book-limits) |
| `normalize-host-did` | [DID](addrbook/codec.md#normalize-host-did) |
| `normalize-host-registration` | [Normalization](addrbook/codec.md#normalize-host-registration) |
| `encode-host-address` | [Encoding](addrbook/codec.md#encode-host-address) |
| `decode-host-address` | [Decoding](addrbook/codec.md#decode-host-address) |
| `host-registration-encoded-size` | [Size](addrbook/codec.md#host-registration-encoded-size) |
| `host-registration-semantic=?` | [Equality](addrbook/codec.md#host-registration-semantic) |

## Scope

Requires a SQLite-enabled stdlib. Registrations are complete address/alias snapshots
keyed by canonical DID, with finite dynamic leases and separate static local state.
Aliases are nonunique and case-sensitive. The database preserves issuance ordering
through bounded retention and a durable reclamation floor across restart.

One owner controls each database; callers must stop borrowers before closing it.
This module does not implement a resolver, Host, remote authentication, automatic
connection selection, or application-message replay. See the [API boundaries](addrbook/api.md#use-and-boundaries)
and [persistence contract](addrbook/db.md#persistence-and-ownership).

## Reference

This facade defines no new procedures or types. The exports index links the owning
references. No backend, SQL, admission-clock or fault-injection helpers are exposed.

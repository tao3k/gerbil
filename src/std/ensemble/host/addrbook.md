# Ensemble Address Book

## Overview

`:std/ensemble/host/addrbook` is the internal storage facade for the durable passive SQLite address
book. Host opens and owns it; applications use the [Resolver facade](interface.md#resolver).
It re-exports only the selected [storage API](addrbook/api.md).

When following a lookup, distinguish the registrations already available
locally from the work of querying another resolver. This module covers the
local records that survive a Host restart.

```scheme
(import :std/ensemble/host/addrbook)
```

### Scope

Requires a SQLite-enabled stdlib. Registrations are complete address/alias snapshots
keyed by canonical DID, with finite dynamic leases and separate static local state.
Aliases are nonunique and case-sensitive. The database preserves issuance ordering
through bounded retention and a durable reclamation floor across restart.

One owner controls each database; callers must stop borrowers before closing it.
This module does not implement a resolver, Host, remote authentication, automatic
connection selection, or application-message replay. See the [API boundaries](addrbook/api.md#use-and-boundaries)
and [persistence contract](addrbook/db.md#persistence-and-ownership).

## Exports

| Binding | Purpose |
| --- | --- |
| [`AddressBook`](addrbook/interface.md#addressbook) | Store and query host registrations by DID or alias. |
| [`AddressBookLimits`](addrbook/interface.md#addressbooklimits) | Set registration, lookup and retention limits. |
| [`CorruptAddressBook`](addrbook/db.md#corruptaddressbook), [`CorruptAddressBook?`](addrbook/db.md#corruptaddressbook) | Report or recognize a schema or storage policy mismatch. |
| [`HostRegistration`](addrbook/interface.md#hostregistration) | Represent a host's addresses, aliases and registration lifetime. |
| [`RegistrationConflict`](addrbook/db.md#registrationconflict), [`RegistrationConflict?`](addrbook/db.md#registrationconflict) | Report or recognize conflicting registrations with the same issue time. |
| [`decode-host-address`](addrbook/codec.md#decode-host-address) | Decode a stored host address. |
| [`encode-host-address`](addrbook/codec.md#encode-host-address) | Encode a host address for storage. |
| [`host-registration-encoded-size`](addrbook/codec.md#host-registration-encoded-size) | Compute the encoded size of a registration. |
| [`host-registration-semantic=?`](addrbook/codec.md#host-registration-semantic) | Compare registrations by their contents. |
| [`new-address-book`](addrbook/db.md#new-address-book) | Open or create a SQLite address book. |
| [`normalize-address-book-limits`](addrbook/codec.md#normalize-address-book-limits) | Validate and resolve the address book limits. |
| [`normalize-host-did`](addrbook/codec.md#normalize-host-did) | Validate and normalize a host DID. |
| [`normalize-host-registration`](addrbook/codec.md#normalize-host-registration) | Validate and normalize a host registration. |

This facade defines no new procedures or types. The exports index links the owning
references. No backend, SQL, admission-clock or fault-injection helpers are exposed.

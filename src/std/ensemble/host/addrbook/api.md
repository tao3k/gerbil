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
| [`new-client-address-book`](#new-client-address-book) | Open a personal book that falls back to a profile book. |
| [`normalize-address-book-limits`](codec.md#normalize-address-book-limits) | Validate and resolve the address book limits. |
| [`normalize-host-did`](codec.md#normalize-host-did) | Validate and normalize a host DID. |
| [`normalize-host-registration`](codec.md#normalize-host-registration) | Validate and normalize a host registration. |

This module defines only [`new-client-address-book`](#new-client-address-book).
The other public definitions are linked in the exports index; generated typed
interface dispatch bindings are grouped with `AddressBook` rather than a
separate API.

## Reference

### Procedures

#### new-client-address-book

```scheme def
(def (new-client-address-book (path     : :string)
                              (profile  :? :string)
                              (limits   : AddressBookLimits)
                              (interval : :real))
  => AddressBook)
```

Opens or creates the personal book at `path` with
[`new-address-book`](db.md#new-address-book), passing `limits` and `interval`
as the cleanup interval. When `profile` is `#f`, it returns that book.

When `profile` names a file, it also opens that file as a second book with the
same limits and `read-only: #t`, and returns an `AddressBook` that combines the
two. The profile book belongs to the operator's own Host, which maintains it,
so the client neither changes its journal mode nor runs a cleanup worker on it.
The profile file must already exist; otherwise the procedure closes the
personal book and raises a bad-argument error. Any failure while opening the
profile book also closes the personal book before the exception propagates.
The Host uses this so a named console can consult its operator's contacts.

The combined book behaves as follows:

- `host-addresses` returns the personal records for the DID. It consults the
  profile book only when the personal book has none.
- `name-hosts` does the same, except that with `dynamic-only: #t` it never
  consults the profile book.
- `update-host-registration!` and `set-static-host-registration!` write only
  to the personal book.
- `limits` returns the personal book's limits.
- `close` closes the personal book, then the profile book, even if the first
  close raises.

Both books are opened read-write and each runs its own cleanup worker, so
expired dynamic records can be deleted from the profile file as well. Opening
fails as `new-address-book` does, for example with
[`CorruptAddressBook`](db.md#corruptaddressbook) when a file's schema is
incomplete or its stored maximum lifetime differs from `limits`.

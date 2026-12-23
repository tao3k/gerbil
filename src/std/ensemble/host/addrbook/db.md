# SQLite Address Book

## Overview

`:std/ensemble/host/addrbook/db` implements the passive AddressBook with one SQLite
connection. Host internals use [the storage API](api.md); applications use the
[public Resolver facade](../interface.md#resolver).

Start here to follow a registration from a Host update to a durable row and
back. The resolver decides when to seek new information from peers.

```scheme
(import :std/ensemble/host/addrbook/db)
```

### Persistence And Ownership

Schema version 1 stores a fixed maximum lifetime L, a durable reclamation floor,
whole registrations keyed by canonical DID/category, ordered endpoint BLOBs, and
nonunique aliases. Dynamic category 0 sorts before static category 1. Foreign keys
cascade child deletion. Dynamic timestamps are explicitly non-NULL integers;
static timestamps and retention metadata are NULL.

A dynamic update validates against one captured wall time and effective time
`max(wall, floor)`, then compares against retained state within a transaction.
Lower issuance returns the retained snapshot, even if expired. Equal issuance
must have identical semantic content, otherwise it raises `RegistrationConflict`.
Newer issuance replaces the entire parent and children, retaining at least T+L
and preserving any longer existing horizon. An identical retry never extends a lease.
Static records are separate and cannot be erased by a dynamic update.

Name lookup's optional `effective: #t` mode selects live dynamic state before static
fallback. A correlated existence check suppresses a static row whenever its DID has a
live dynamic registration, regardless of that dynamic record's aliases. Suppression and
alias matching happen in the same bounded SQL query before LIMIT, using one effective
time. Raw lookup defaults are unchanged. No schema change, write, merge or deletion is
involved; shadowed static configuration remains available for inspection and fallback.

Lookups hide dynamic records at `expire`, not `retain_until`. Cleanup advances
the floor and deletes eligible dynamic records in one transaction. Failed cleanup
commits neither change. The floor never decreases, including after reopen or a
backward clock correction. Future-skew validation still uses wall time, not the
floor. A badly forward-set clock can block admissions until clock catch-up; lowering
the floor requires separately reviewed operator recovery. Restoring an older backup
is outside these replay-protection guarantees.

Missing files and explicit `:memory:` initialize transactionally. Existing files
must already have version 1 and matching L. Empty/version-zero, unsupported-version,
and non-database files are not reset. Failed creation may leave a version-zero file;
the implementation does not delete it. Parent directories belong to the caller.
Empty paths and `file:` URI filenames are rejected. Except for literal `:memory:`,
paths are expanded once against Gerbil's `current-directory` before both existence
checking and native SQLite opening; a different process working directory cannot
redirect creation to an unrelated file. Unicode filenames use the shared SQLite
driver's UTF-8 filename binding. File stores require readback
of foreign keys ON, WAL, and synchronous FULL; memory mode is not durable. Busy
timeout is 5000 ms. Only one live owner is supported, with no independent process
sharing or concurrent first creation.

The owner mutex covers the connection, statement cache, mutations and materialized
queries. There is no registration mirror. Decoded snapshots are independently owned
and immutable by convention; a caller's DNS cache or later input mutation cannot
change stored content. Effective limits are an immutable-by-convention snapshot.

Statements are returned on success and failure, reset and unbound by StatementCache.
Transaction phases distinguish not-started, active, uncertain commit, and committed.
An active failure attempts rollback once; rollback failure or an uncertain outcome
retires the owner. Secondary failures are logged best effort at ERROR through the
`/ensemble/addrbook` source, with message `"unhandled exception"` and an `exception:`
field. Applications configure sinks and routing through `:std/log`; there is no
direct console reporting here. Logging or formatting failures cannot replace the
original error (including raised `#f`) or prevent retirement. Failures after a known
commit do not replay or roll back.
Cleanup uses a joinable `spawn-thread` with a wakeable mailbox wait. Close wakes it,
closes statements before the connection, and joins outside the mutex. Resource
cleanup is protected before notification, so notification failure cannot skip it;
if notification fails, cleanup observes closure at its next scheduled wake.

Required tables, columns, and named indexes are checked independently of registration
rows before publication, so even an empty version-1 store must have a complete schema.
These checks inspect schema metadata, not exact DDL text or a schema fingerprint.

SQLite and OS failures retain their original exception types. Missing
schema objects or columns, version mismatches and policy errors raise
`CorruptAddressBook`. They never produce an empty lookup result.

## Exports

| Binding | Purpose |
| --- | --- |
| [`CorruptAddressBook`](#corruptaddressbook), [`CorruptAddressBook?`](#corruptaddressbook) | Report or recognize a schema or storage policy mismatch. |
| [`RegistrationConflict`](#registrationconflict), [`RegistrationConflict?`](#registrationconflict) | Report or recognize conflicting registrations with the same issue time. |
| [`address-book-db`](#address-book-db) | Own the SQLite connection, statement cache and cleanup worker. |
| [`address-book-db-cleanup-at!`](#address-book-db-cleanup-at) | Advance the reclamation floor and delete eligible registrations. |
| [`address-book-db-close`](#address-book-db-close) | Stop cleanup and release the database resources. |
| [`address-book-db-host-at`](#address-book-db-host-at) | Look up registrations for a DID at a given time. |
| [`address-book-db-name-at`](#address-book-db-name-at) | Look up registrations by alias at a given time. |
| [`address-book-db-static!`](#address-book-db-static) | Replace or clear a host's static registration. |
| [`address-book-db-update-at!`](#address-book-db-update-at) | Apply a dynamic registration at a given time. |
| [`current-address-book-fault`](#current-address-book-fault) | Install a hook at transaction and replacement boundaries. |
| [`new-address-book`](#new-address-book) | Open or create a SQLite address book. |
| [`open-address-book-db`](#open-address-book-db) | Open the underlying database and return its owner. |

## Reference

### Types and templates

#### CorruptAddressBook

```scheme def
(deferror-class CorruptAddressBook () corrupt-address-book?)
```

Error class and predicate for unsupported schema, mismatched lifetime policy,
or unavailable required SQLite modes. Underlying SQL/native failures propagate instead
of being relabeled. Registration content is validated before insertion and the database
is assumed to be manipulated exclusively through the address-book interface. Reads
therefore reconstruct stored registrations without repeating DID, text, timestamp,
ordering, or whole-registration validation. Endpoint blobs still pass through their
decoder because decoding is required to reconstruct Address values.

#### RegistrationConflict

```scheme def
(deferror-class RegistrationConflict () registration-conflict?)
```

Error class and predicate for a different dynamic snapshot at an already retained
issuance. The contextual raiser records the source location and operation;
irritants also identify the canonical DID and issuance. The transaction leaves
all existing registration data unchanged.

#### address-book-db

```scheme def
(defstruct address-book-db
  ((connection :- DB)
   (statements :- StatementCache)
   (policy :- AddressBookLimits)
   (mutex :- :mutex)
   (closed? :- :boolean)
   (cleanup :? :thread)
   (this :- AddressBook))
  final: #t transparent: #f)
```

Internal final owner struct, exported for implementation tests only. Owns connection,
StatementCache, effective policy, mutex, closed flag, cleanup worker, and cached
AddressBook interface. Access to connection/cache requires its mutex. Applications
must not modify slots or access its raw database.

### Procedures

#### address-book-db-cleanup-at!

```scheme def
(def (address-book-db-cleanup-at! (self   : address-book-db)
                                  (cutoff : :integer))
  => :void)
```

Internal deterministic cleanup operation. Requires a nonnegative signed-64 cutoff;
atomically advances the floor and deletes dynamic rows with retention <= cutoff.

#### address-book-db-close

```scheme def
(def (address-book-db-close (self : address-book-db))
  => :void)
```

Idempotently releases resources and joins
cleanup outside the mutex. May be called after transaction-driven retirement.

#### address-book-db-host-at

```scheme def
(def (address-book-db-host-at (self     : address-book-db)
                              (host     : :string)
                              (wall-now : :integer))
  => List)
```

Internal supplied-time lookup. Returns live dynamic then static snapshots.

#### address-book-db-name-at

```scheme def
(def (address-book-db-name-at (self          :  address-book-db)
                              (alias         :  :string)
                              (limit         :? :fixnum)
                              (dynamic-only? :  :boolean)
                              (wall-now      :  :integer)
                              effective: (effective? : :boolean := #f))
  => List)
```

Validates alias and limit. False limit selects the effective default. Sorts by DID
then category, applying dynamic-only filtering before LIMIT. Effective mode additionally
suppresses static records shadowed by a dynamic registration live at max(wall-now, floor),
even if that dynamic registration omits the queried alias. Effective results contain at
most one record per DID. Records remain complete and static snapshots stay timestamp-free.

#### address-book-db-static!

```scheme def
(def (address-book-db-static! (self         :  address-book-db)
                              (host         :  :string)
                              (registration :? HostRegistration))
  => :void)
```

Normalizes the key and requires a matching static snapshot. False or an empty
address set clears only static state. Empty addresses with aliases are invalid.

#### address-book-db-update-at!

```scheme def
(def (address-book-db-update-at! (self         : address-book-db)
                                 (registration : HostRegistration)
                                 (wall-now     : :integer))
  => HostRegistration)
```

Internal supplied-time form of the dynamic mutation, using the persisted floor.
Returns retained state, which may be expired and is not necessarily a usable answer.

#### current-address-book-fault

```scheme def
(def current-address-book-fault (make-parameter #f))
```

Internal parameter, normally false. Tests may install a synchronous one-argument
hook receiving transaction/replacement stage symbols. Hooks must not reenter the
owner or escape continuations. Stages include `before-begin`, `parent`,
`address-delete`, `alias-delete`, `address-insert`, `alias-insert`, `floor`,
`reclaim`, `before-commit`, `commit`, `commit-done`, `after-commit`, `rollback`,
and `close-notify`.
`commit-done` simulates uncertainty after SQL commit but before the owner marks
success; `after-commit` simulates a response failure after known success.
`close-notify` simulates a notification failure after closure is marked and resource
cleanup is protected, including cleanup during failed opening. The parameter
and all supplied-time helpers are absent from the public API and facade.

#### new-address-book

```scheme def
(def (new-address-book (path   : :string)
                       (limits : AddressBookLimits := (AddressBookLimits))
                       cleanup-interval: (interval : :real := 60)
                       read-only: (read-only? : :boolean := #f))
  => AddressBook)
```

Opens or creates a book. With `read-only: #t` it opens an existing file with
`SQLITE_OPEN_READONLY`, checks its schema version and required objects, and
changes nothing: no initialization, no journal or synchronous pragmas, and no
cleanup worker, so `interval` is unused. Lookups already skip expired
registrations; writes fail. A missing file raises a bad-argument error and is
not created. Limits default to `AddressBookLimits`; cleanup interval is
a finite positive real number of seconds. Public methods use the actual clock.
See [AddressBook](interface.md#addressbook) for method contracts. Closure is
idempotent; all subsequent live operations, including `limits`, raise `Closed`.

#### open-address-book-db

```scheme def
(def (open-address-book-db (path   : :string)
                           (limits : AddressBookLimits := (AddressBookLimits))
                           cleanup-interval: (interval : :real := 60)
                           read-only: (read-only? : :boolean := #f))
  => address-book-db)
```

Same arguments as `new-address-book`, returning the internal owner. Checks required
schema objects/columns regardless of row counts and verifies the configured lifetime
against the persisted policy before starting cleanup. It does not rescan registration
content, reset times, or reclaim data as a side effect of opening.

# Server provisioning and administration

## Overview

Provision a Server home with `create-server!` before launching the Server. For
a maintenance operation on an existing home, the scoped helpers open just its
keystore, address book or capability store. These offline operations require
SQLite.

The module also re-exports configuration and path helpers, including
`current-server-directory` for services running inside a Server.

```scheme
(import :std/ensemble/server/util)
```

### Provisioning workflow

```scheme
(import :std/ensemble/server/util
        :std/ensemble/host/interface
        :std/net/address)

;; passphrase is supplied separately; it is never written to config.
(def home "/tmp/package/edge.example")
(def config
  (create-server! "edge.example" passphrase directory: home))

(call-with-server-address-book home
  (lambda ((resolver : Resolver))
    (resolver.add-host! registry-did
                        [(DNSAddress "registry.example" 443)]
                        aliases: '("registry.example"))))
```

Provisioning creates the encrypted keystore and an identity, initializes the
capability and address-book databases through their existing constructors, and
writes `config` last. All stores are closed on return. No Host, service actor or
network listener is started. A caller can then package the closed home and move it
to another machine with the necessary Gerbil and service modules. Packaging and
deployment commands belong to the later `gxensemble` work.

Creation never overwrites an existing home. Failure may leave a partial home for
explicit inspection and cleanup. Opening an existing home never generates a new
identity or silently recreates missing storage.

The administration callbacks borrow their components until they return or raise.
Cleanup also runs when a callback escapes its continuation. Callers must not retain
the component for later use or close it themselves. Component-owned maintenance
workers are joined by the existing close operations. These utilities are for closed
Servers; they do not coordinate live configuration reload or replace running
components' caches. Callback errors do not roll back already committed mutations.

## Exports

| Binding | Purpose |
| --- | --- |
| [`:std/ensemble/server/config`](config.md#exports) | Locate a Server's files and manage its configuration. |
| [`call-with-server-address-book`](#call-with-server-address-book) | Run a procedure with the configured address book. |
| [`call-with-server-capabilities`](#call-with-server-capabilities) | Open the Server's capability context for a procedure. |
| [`call-with-server-keystore`](#call-with-server-keystore) | Run a procedure with the authenticated keystore. |
| [`create-server!`](#create-server) | Create a Server home, identity and configuration. |

## Reference

### Procedures

#### call-with-server-address-book

```scheme def
(def (call-with-server-address-book (directory : :string)
                                    (proc      : :procedure))
  => :t)
```

Reads the main configuration and opens the address book at the resolved
`host-config.address-book-path`, using the configured resolver limits and cleanup
interval. Persistent paths must already exist or `ContractViolation` is raised; an explicit `":memory:"` setting
creates a temporary book for the callback. Calls `proc`
with the existing public [`Resolver`](../host/interface.md) facade, with discovery
disabled. `lookup-addresses` returns addresses, `lookup-hosts` returns DIDs, and
`add-host!` replaces static addresses and aliases. An empty address list clears the
static entry. No internal registration structs are exposed. The owned book closes
after the callback, and the borrowed facade then rejects operations.

#### call-with-server-capabilities

```scheme def
(def (call-with-server-capabilities (directory  : :string)
                                    (passphrase : :u8vector)
                                    (proc       : :procedure))
  => :t)
```

Authenticates the keystore and opens the existing capability database. Calls `proc`
with a borrowed full [`CapabilityContext`](../ucan/context.md), permitting the
existing root, token and anchor operations. Closes the context before its borrowed
keystore. It does not create a missing database.
An explicit `file-exists?` check raises `ContractViolation` if the database is missing.

#### call-with-server-keystore

```scheme def
(def (call-with-server-keystore (directory  : :string)
                                (passphrase : :u8vector)
                                (proc       : :procedure))
  => :t)
```

Reads the main configuration, opens and authenticates the existing keystore, and
checks that its keys include the configured identity. Calls `proc` with a borrowed
[`Keystore`](../keystore.md#keystore-interface), then closes it. Use its existing
methods for listing, retrieving, inserting or generating keys. Retrieved private
keys have independent ownership under the keystore contract.

#### create-server!

```scheme def
(def (create-server! (name       :~ server-name? :- :string)
                     (passphrase : :u8vector)
                     directory: (directory : :string := (server-directory name))
                     key:       (key :? PrivKey := #f))
  => ServerConfig)
```

Creates a fresh Server home. Passphrase bytes are borrowed and never persisted in
configuration. Generates an Ed25519 identity unless the caller supplies a `PrivKey`;
insertion copies a supplied key without taking ownership. The returned configuration
contains the semantic name and canonical DID. The same object is persisted in the
main configuration file. Default component storage uses `keys/`, `cap/db`, and
`addr/db` relative to the home, so relocation preserves identity and data.

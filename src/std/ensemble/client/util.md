# Client provisioning utilities

Provision an identity with `create-client!` before opening a Client. These
operations work offline, so an administrator can prepare a profile without
starting a Host.

For an existing profile, the scoped helpers open just the store needed for an
operation, such as inspecting the client's contact aliases.

```scheme
(import :std/ensemble/client/util)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`call-with-client-address-book`](#call-with-client-address-book) | Run a procedure with the client's saved address book. |
| [`call-with-client-capabilities`](#call-with-client-capabilities) | Open the profile's capability context for a procedure. |
| [`call-with-client-keystore`](#call-with-client-keystore) | Run a procedure with the authenticated keystore. |
| [`client-contact-aliases`](#client-contact-aliases) | List the saved aliases for a host DID. |
| [`:std/ensemble/client/config`](config.md#exports) | Read, write and locate client configuration. |
| [`create-client!`](#create-client) | Create a profile and initialize its identity and storage. |

## Reference

### Procedures

#### call-with-client-address-book

```scheme def
(def (call-with-client-address-book (directory : :string)
                                    (proc      : :procedure))
  => :t)
```

`(call-with-client-address-book directory proc)` passes the existing Resolver
facade to `proc`, without a resolver actor or discovery. Use `add-host!` with DID,
address list and optional aliases; no registration records are needed. It honors
the configured address-book path and limits, rejects missing persistent storage,
and closes the backing book on normal or exceptional return. Store upstream
Handles in `ClientConfig.upstreams` after adding their static bootstrap routes.

#### call-with-client-capabilities

```scheme def
(def (call-with-client-capabilities (directory  : :string)
                                    (passphrase : :u8vector)
                                    (proc       : :procedure))
  => :t)
```

`(call-with-client-capabilities directory passphrase proc)` passes the existing
UCAN `CapabilityContext` to `proc` and closes it on return. Use its root, input
anchor and output anchor operations to provision credentials for the Client DID.
The helper never creates a missing capability database. The interface is borrowed
only for the callback; signed token objects may outlive it.

#### call-with-client-keystore

```scheme def
(def (call-with-client-keystore (directory  : :string)
                                (passphrase : :u8vector)
                                (proc       : :procedure))
  => :t)
```

`call-with-client-keystore` opens an existing
authenticated `Keystore`, verifies the configured identity is present, calls
`proc` with the borrowed interface, and closes it even on failure. Its returned
private keys have independent ownership as documented by Keystore.

#### client-contact-aliases

```scheme def
(def (client-contact-aliases (directory : :string)
                             (did       : :string))
  => List)
```

`client-contact-aliases` returns the aliases that the operator
saved for that DID in the profile's static address book entry. A missing entry
returns an empty list. Dynamic registrations and remote discovery cannot
supply the contact label on a local approval prompt.

#### create-client!

```scheme def
(def (create-client! (name       :~ client-name? :- :string)
                     (passphrase : :u8vector)
                     directory: (directory : :string := (client-directory name))
                     key: (key :? PrivKey := #f))
  => ClientConfig)
```

`(create-client! name passphrase directory: (client-directory name) key: #f)`
returns `ClientConfig`. Creates a new profile, an encrypted keystore, a stable
identity, the capability and address databases, and configuration. An optional
`PrivKey` imports an existing identity; otherwise it generates one once. The
passphrase and supplied key remain caller-owned. Creation never overwrites a
profile. On failure, partial storage remains for explicit cleanup.

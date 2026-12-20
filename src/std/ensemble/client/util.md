# Client provisioning utilities

`(import :std/ensemble/client/util)` provisions a persistent identity without
starting a Host. These offline helpers support administration, tests and future
`gxensemble` commands. Finish provisioning before opening the Client.

## Exports

| Export | Reference |
| --- | --- |
| `create-client!` | [Create](#create-client) |
| `call-with-client-keystore` | [Keys](#call-with-client-keystore) |
| `call-with-client-capabilities` | [Credentials](#call-with-client-capabilities) |
| `call-with-client-address-book` | [Routes](#call-with-client-address-book) |
| `client-contact-aliases` | [Saved contact aliases](#client-contact-aliases) |
| Configuration exports | [Configuration](config.md) |

## Reference

### create-client!

`(create-client! name passphrase directory: (client-directory name) key: #f)`
returns `ClientConfig`. Creates a new profile, an encrypted keystore, a stable
identity, the capability and address databases, and configuration. An optional
`PrivKey` imports an existing identity; otherwise it generates one once. The
passphrase and supplied key remain caller-owned. Creation never overwrites a
profile. On failure, partial storage remains for explicit cleanup.

### call-with-client-keystore

`(call-with-client-keystore directory passphrase proc)` opens an existing
authenticated `Keystore`, verifies the configured identity is present, calls
`proc` with the borrowed interface, and closes it even on failure. Its returned
private keys have independent ownership as documented by Keystore.

### call-with-client-capabilities

`(call-with-client-capabilities directory passphrase proc)` passes the existing
UCAN `CapabilityContext` to `proc` and closes it on return. Use its root, input
anchor and output anchor operations to provision credentials for the Client DID.
The helper never creates a missing capability database. The interface is borrowed
only for the callback; signed token objects may outlive it.

### call-with-client-address-book

`(call-with-client-address-book directory proc)` passes the existing Resolver
facade to `proc`, without a resolver actor or discovery. Use `add-host!` with DID,
address list and optional aliases; no registration records are needed. It honors
the configured address-book path and limits, rejects missing persistent storage,
and closes the backing book on normal or exceptional return. Store upstream
Handles in `ClientConfig.upstreams` after adding their static bootstrap routes.

### client-contact-aliases

`(client-contact-aliases directory did)` returns the aliases that the operator
saved for that DID in the profile's static address book entry. A missing entry
returns an empty list. Dynamic registrations and remote discovery cannot
supply the contact label on a local approval prompt.

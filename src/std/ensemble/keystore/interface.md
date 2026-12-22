# Keystore interface

The interface defines the operations shared by memory and persistent stores.
Callers can work through the same contract regardless of how the store was
created.

A service supplied with a `Keystore` can use the same operations in a local
test and in a deployed Server. Its caller chooses how long the stored
identities should live.

```scheme
(import :std/ensemble/keystore/interface)
```

## Exports

| Binding | Description |
| --- | --- |
| [`Keystore`](#keystore) | Manage identities and named passphrases. |

See also [Encrypted Keystores](../keystore.md).

## Reference

### Types and templates

#### Keystore

```scheme def
(interface (Keystore Closer)
  (get-private-key (did : :string)) => PrivKey
  (put-private-key! (priv : PrivKey)) => :string
  (generate-key!) => :string
  (list-keys) => (List :string)
  (get-passphrase (name : :string) (create? : :boolean := #f))
  => (Maybe :u8vector)
  (create-passphrase! (name : :string)) => (Maybe :u8vector)
  (list-passphrases) => List
  (put-passphrase! (name : :string) (passphrase : :u8vector))
  => :void)
```

Encrypted Ed25519 key storage indexed by canonical public-key DIDs.
Inherited close is idempotent, clears retained secrets on a best-effort
basis, and releases backend resources. Other operations reject closed
stores.

See [`Keystore`](../keystore.md#keystore-interface) in the Encrypted Keystores reference.

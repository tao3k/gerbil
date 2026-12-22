# Persistent keystores

Creation initializes a store. Opening a store restores existing state.
Choose the operation explicitly so that an absent store and an existing
identity remain distinct.

Provision a profile once and reopen its store on subsequent starts. The
distinction matters when other peers already know the identity associated with
that profile.

```scheme
(import :std/ensemble/keystore/persistent)
```

## Exports

| Binding | Description |
| --- | --- |
| [`create-persistent-keystore`](#create-persistent-keystore) | Create a new on-disk store. |
| [`open-persistent-keystore`](#open-persistent-keystore) | Open an existing store. |

See also [Encrypted Keystores](../keystore.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `persistent-keystore-impl` | [`KeystoreBackend`](store.md#keystorebackend) |

### Procedures

#### create-persistent-keystore

```scheme def
(def (create-persistent-keystore (path : :string)
                                 (passphrase : :u8vector))
  => Keystore)
```

See [`create-persistent-keystore`](../keystore.md#create-persistent-keystore) in the Encrypted Keystores reference.

#### open-persistent-keystore

```scheme def
(def (open-persistent-keystore (path : :string)
                               (passphrase : :u8vector))
  => Keystore)
```

Open and authenticate an existing store using borrowed passphrase bytes.
Never create missing storage or repair unsafe paths, ownership, or
permissions.

See [`open-persistent-keystore`](../keystore.md#open-persistent-keystore) in the Encrypted Keystores reference.

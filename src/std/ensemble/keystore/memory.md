# Memory keystores

Use a memory store when the keys belong to a single run. Recreating the
store starts a new lifetime with no persistent state.

Separate stores are a convenient way to model several participants in one
test. Each participant can keep its own identity without creating a directory
or reopening a profile.

```scheme
(import :std/ensemble/keystore/memory)
```

## Exports

| Binding | Description |
| --- | --- |
| [`make-memory-keystore`](#make-memory-keystore) | Create an empty in-memory store. |

See also [Encrypted Keystores](../keystore.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `memory-keystore-impl` | [`KeystoreBackend`](store.md#keystorebackend) |

### Procedures

#### make-memory-keystore

```scheme def
(def (make-memory-keystore (passphrase : :u8vector))
  => Keystore)
```

See [`make-memory-keystore`](../keystore.md#make-memory-keystore) in the Encrypted Keystores reference.

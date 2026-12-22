# Keystore implementation

The common implementation delegates persistence to a backend. The backend
boundary allows the same store operations to work with memory and disk.

Follow a change through this module to see where the in-memory operations end
and the backend takes responsibility for retaining the result.

```scheme
(import :std/ensemble/keystore/store)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`keystore`](#keystore) | Holds the open store's key material and entries behind the `Keystore` interface. |
| [`KeystoreBackend`](#keystorebackend) | Internal storage specialization used by the shared Keystore implementation. |
| [`keystore-init!`](#keystore-init) | Check the salt and key lengths, initialize the backend and return its `Keystore` view. |

See also [Encrypted Keystores](../keystore.md).

## Reference

### Types and templates

#### keystore

```scheme def
(defstruct keystore
  ((salt :- :u8vector)
   (key :- :u8vector)
   (mutex :- :mutex)
   (closed? :- :boolean)
   (this :- KeystoreBackend))
  transparent: #f)
```

Holds the open store's key material and entries behind the `Keystore` interface.

#### KeystoreBackend

```scheme def
(interface KeystoreBackend
  (load-snapshot) => :u8vector
  (save-snapshot! (snapshot : :u8vector)) => :void
  (record-ids) => (List :string)
  (load-record (id : :string)) => (Maybe :u8vector)
  (save-record! (id : :string) (record : :u8vector)) => :void
  (lock! (write? : :boolean)) => :void
  (unlock!) => :void
  (close-storage!) => :void)
```

Internal storage specialization used by the shared Keystore implementation.
Backend methods run under the base mutex, except during private construction
and failure cleanup. No method may retain decrypted seed buffers.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| [`keystore`](#keystore) | [`Closer`](../../io/interface/base.md#closer), [`Keystore`](interface.md#keystore) |

### Procedures

#### keystore-init!

```scheme def
(def (keystore-init! (self : keystore))
  => Keystore)
```

Check the salt and key lengths, initialize the backend and return its `Keystore`
view.

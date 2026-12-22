# Keystore API

This façade exposes the keystore interface and constructors for temporary
and persistent storage.

For a short-lived participant in a test ensemble, start with a memory store.
When the same identity must survive a restart, choose a persistent store and
keep its location with the profile.

```scheme
(import :std/ensemble/keystore/api)
```

## Exports

| Module | Re-exported bindings |
| --- | --- |
| [`:std/ensemble/keystore/interface`](interface.md) | [`Keystore`](interface.md#keystore) |
| [`:std/ensemble/keystore/memory`](memory.md) | [`make-memory-keystore`](memory.md#make-memory-keystore) |
| [`:std/ensemble/keystore/persistent`](persistent.md) | [`create-persistent-keystore`](persistent.md#create-persistent-keystore), [`open-persistent-keystore`](persistent.md#open-persistent-keystore) |

See also [Encrypted Keystores](../keystore.md).

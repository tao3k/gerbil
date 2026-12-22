# Agent profile stores

A profile can be attached to a running agent for repeated use. The scoped
operations keep a store available while a request is using it.

Think of a profile's attachment and an individual request as two lifetimes.
One attachment can serve many requests, and a request that is still using a
store needs it to stay open until the operation finishes.

```scheme
(import :std/ensemble/agent/stores)
```

## Exports

| Binding | Description |
| --- | --- |
| [`attach-profile-store!`](#attach-profile-store) | Verify the supplied keystore before saving its unlock credential. |
| [`call-with-profile-stores`](#call-with-profile-stores) | A single foreground agent owns these handles and serializes mount changes. |
| [`credential-prefix?`](#credential-prefix) | Test that a credential path is a valid name rooted under `console` or `server`. |
| [`export-profile-passphrases!`](#export-profile-passphrases) | Publish a standalone encrypted keystore only after every selected credential has been copied. |
| [`list-profile-stores`](#list-profile-stores) | Enumerate the keystore mounts configured for a profile. |
| [`new-profile-store!`](#new-profile-store) | Generate each store's independent unlock credential before creating it. |
| [`profile-passphrase-store`](#profile-passphrase-store) | Look up the store that owns the credential, trying the longest matching path prefix first. |

See also [Operator profiles and the local agent](../agent.md).

## Reference

### Procedures

#### attach-profile-store!

```scheme def
(def (attach-profile-store! (stores : profile-stores)
                            (prefix :~ credential-prefix? :- :string)
                            (path   : :string)
                            (secret : :u8vector))
  => :void)
```

Verify the supplied keystore before saving its unlock credential. Publish
the mapping last so an interrupted attachment can be retried.

#### call-with-profile-stores

```scheme def
(def (call-with-profile-stores (home   : :string)
                               (master : Keystore)
                               (proc   : :procedure)))
```

Open the stores for a profile for the duration of a procedure call and release
them on exit.

#### credential-prefix?

```scheme def
(def (credential-prefix? (prefix : :string))
  => :boolean)
```

Test that a credential path is a valid name rooted under `console` or `server`.

#### export-profile-passphrases!

```scheme def
(def (export-profile-passphrases! (stores : profile-stores)
                                  (prefix :~ credential-prefix? :- :string)
                                  (path   : :string)
                                  (secret : :u8vector))
  => :string)
```

Publish a standalone encrypted keystore only after every selected credential
has been copied. Local attachments can override a parent at a narrower
prefix.

#### list-profile-stores

```scheme def
(def (list-profile-stores (stores : profile-stores))
  => List)
```

Enumerate the keystore mounts configured for a profile.

#### new-profile-store!

```scheme def
(def (new-profile-store! (stores : profile-stores)
                         (prefix :~ credential-prefix? :- :string))
  => :void)
```

Generate each store's independent unlock credential before creating it. A
crash after directory publication can resume with the same encrypted secret.

#### profile-passphrase-store

```scheme def
(def (profile-passphrase-store (stores : profile-stores)
                               (name   : :string)
                               (create? : :boolean := #f))
  => Keystore)
```

Look up the store that owns the credential, trying the longest matching path
prefix first.

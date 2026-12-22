# Client configuration

A Client profile has a name and a directory. Use the path procedures here to
find its configuration, address book and keystore together, even before the
Client connects to a Server.

The configuration uses the same object format and atomic file replacement as a
Server profile.

```scheme
(import :std/ensemble/client/config)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`ClientConfig`](#clientconfig) | Describe a client's identity, Host settings and upstream resolvers. |
| [`client-address-book-path`](#client-address-book-path) | Locate the default address book. |
| [`client-capability-db-path`](#client-capability-db-path) | Locate the capability database. |
| [`client-config-path`](#client-config-path) | Locate the profile configuration file. |
| [`client-directory`](#client-directory) | Resolve the default home directory for a named client. |
| [`client-keystore-path`](#client-keystore-path) | Locate the profile keystore. |
| [`client-name?`](#client-name) | Check the syntax of a client name. |
| [`create-client-directory!`](#create-client-directory) | Reserve a new client home and create its storage directories. |
| [`read-client-config`](#read-client-config) | Read a profile under a shared lock and resolve its paths. |
| [`write-client-config!`](#write-client-config) | Save a profile under an exclusive lock using portable paths. |

## Reference

### Types and templates

#### ClientConfig

```scheme def
(defclass ClientConfig
  ((name        :~ client-name? :- :string)
   (identity    :~ canonical-did? :- :string)
   (host-config : HostConfig := (HostConfig address-book-path: "addr/db"))
   (upstreams   : (List Handle) := []))
  final: #t)
```

Format-readable object with `name`, canonical DID `identity`, `host-config`, and
`upstreams` (resolver actor Handles). The HostConfig includes resolver, network
and storage policy; its default address-book path is `addr/db`. Client does not
expose listener or announcement settings. Treat configuration as immutable
while a Client uses it; changes apply on the next open.

### Procedures

#### client-address-book-path

```scheme def
(def (client-address-book-path (base : :string))
  => :string)
```

`(client-address-book-path base) => string`: the default `base/addr/db`.
The configured HostConfig may select another path.

#### client-capability-db-path

```scheme def
(def (client-capability-db-path (base : :string))
  => :string)
```

`(client-capability-db-path base) => string`: `base/cap/db`.

#### client-config-path

```scheme def
(def (client-config-path (base : :string))
  => :string)
```

`(client-config-path base) => string`: `base/config`.

#### client-directory

```scheme def
(def (client-directory (name :~ client-name? :- :string)
                       root: (root :? :string := #f))
  => :string)
```

An explicitly set, absolute
`XDG_DATA_HOME` selects `$XDG_DATA_HOME/gerbil/ensemble/clients/NAME`.
Without an absolute setting, Linux uses `~/.local/share/gerbil/ensemble/clients/NAME`
and other platforms use `(gerbil-path)/ensemble/NAME`. An explicit root
selects `DIR/ensemble/NAME`.
The root is a Gerbil-path base, not the `ensemble` directory itself. The utility
is also exported by `:std/ensemble/client`; `open-client` uses the same convention.

#### client-keystore-path

```scheme def
(def (client-keystore-path (base : :string))
  => :string)
```

`(client-keystore-path base) => string`: `base/keys`.

#### client-name?

```scheme def
(def (client-name? (name : :string))
  => :boolean)
```

`(client-name? string) => boolean`: DNS name syntax, without DNS length limits.

#### create-client-directory!

```scheme def
(def (create-client-directory! (directory : :string))
  => :void)
```

`(create-client-directory! directory)`: reserves a new home and its `cap` and
`addr` directories with mode 0700. The keystore creates `keys` during provisioning.
Existing homes are rejected; failure may leave a partial directory for explicit
cleanup. It creates neither services nor shared data directories.

#### read-client-config

```scheme def
(def (read-client-config (directory : :string))
  => ClientConfig)
```

`(read-client-config directory) => ClientConfig`: reads under the shared profile
lock and expands the address-book path against that directory. `:memory:` remains
unchanged. Moving a profile therefore preserves its relative storage layout.

#### write-client-config!

```scheme def
(def (write-client-config! (directory : :string)
                           (config    : ClientConfig))
  => :void)
```

`(write-client-config! directory config)`: writes a copied configuration, storing
paths beneath the home relatively, under the exclusive profile lock. Serialization
and flush precede atomic rename; failure preserves the previous file. The stable
`config.lock` is separate from the running Client's lifetime lock.

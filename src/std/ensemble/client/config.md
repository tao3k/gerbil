# Client configuration

`(import :std/ensemble/client/config)` manages named, portable profiles with the
same format-object reader/writer and atomic replacement as Server configuration.

## Exports

| Export | Reference |
| --- | --- |
| `ClientConfig` | [Configuration](#clientconfig) |
| `client-name?` | [Name validation](#client-name) |
| `client-directory` | [Default home](#client-directory) |
| `client-config-path` | [Config path](#client-config-path) |
| `client-keystore-path` | [Keystore path](#client-keystore-path) |
| `client-capability-db-path` | [Capability path](#client-capability-db-path) |
| `client-address-book-path` | [Default address path](#client-address-book-path) |
| `create-client-directory!` | [Reserve a home](#create-client-directory) |
| `read-client-config` | [Read](#read-client-config) |
| `write-client-config!` | [Write](#write-client-config) |

## Reference

### ClientConfig

Format-readable object with `name`, canonical DID `identity`, `host-config`, and
`upstreams` (resolver actor Handles). The HostConfig includes resolver, network
and storage policy; its default address-book path is `addr/db`. Client does not
expose listener or announcement settings. Treat configuration as immutable
while a Client uses it; changes apply on the next open.

### client-name?

`(client-name? string) => boolean`: DNS name syntax, without DNS length limits.

### client-directory

`(client-directory name [root: DIR]) => string`. An explicitly set, absolute
`XDG_DATA_HOME` selects `$XDG_DATA_HOME/gerbil/ensemble/clients/NAME`.
Without an absolute setting, Linux uses `~/.local/share/gerbil/ensemble/clients/NAME`
and other platforms use `(gerbil-path)/ensemble/NAME`. An explicit root
selects `DIR/ensemble/NAME`.
The root is a Gerbil-path base, not the `ensemble` directory itself. The utility
is also exported by `:std/ensemble/client`; `open-client` uses the same convention.

### client-config-path

`(client-config-path base) => string`: `base/config`.

### client-keystore-path

`(client-keystore-path base) => string`: `base/keys`.

### client-capability-db-path

`(client-capability-db-path base) => string`: `base/cap/db`.

### client-address-book-path

`(client-address-book-path base) => string`: the default `base/addr/db`.
The configured HostConfig may select another path.

### create-client-directory!

`(create-client-directory! directory)`: reserves a new home and its `cap` and
`addr` directories with mode 0700. The keystore creates `keys` during provisioning.
Existing homes are rejected; failure may leave a partial directory for explicit
cleanup. It creates neither services nor shared data directories.

### read-client-config

`(read-client-config directory) => ClientConfig`: reads under the shared profile
lock and expands the address-book path against that directory. `:memory:` remains
unchanged. Moving a profile therefore preserves its relative storage layout.

### write-client-config!

`(write-client-config! directory config)`: writes a copied configuration, storing
paths beneath the home relatively, under the exclusive profile lock. Serialization
and flush precede atomic rename; failure preserves the previous file. The stable
`config.lock` is separate from the running Client's lifetime lock.

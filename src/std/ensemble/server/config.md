# Server configuration

## Overview

`:std/ensemble/server/config` provides Server home paths and persistence through
`:std/format`. It does not start a Host or apply configuration to a running Server.

The Server home ties a running installation to its configuration. Use the path
helpers when inspecting a deployment from another working directory or when
managing several homes on one machine.

```scheme
(import :std/ensemble/server/config)
```

### Layout and ownership

With an explicitly set, absolute `XDG_DATA_HOME`, the default home is
`$XDG_DATA_HOME/gerbil/ensemble/servers/<semantic-name>`. Without an absolute
setting, Linux uses `~/.local/share/gerbil/ensemble/servers/<semantic-name>`
and other platforms use `(gerbil-path)/ensemble/<semantic-name>`. A server
home contains the following files and directories.

```text
<semantic-name>/
  config
  config.lock
  services
  svc/sys/exec/v0/config
  exec/site/web/config
  svc/ensemble/resolver/v0/
    config
    <service data>
  keys/
  cap/db
  addr/db
  share/
```

`ServerConfig.name` is the semantic Server name and its intended primary Host
alias. `identity` is the canonical Host DID; private keys remain in `keys/`.
The directory's physical basename need not match the semantic name after relocation.
The Server aggregate holds a Host configuration object, which contains Supervisor,
Resolver, Publisher, and Network configuration and limits. Resolver
configuration holds AddressBook limits. Service lifecycle settings remain separate.

Configuration contains plain objects. `ServerConfig` uses `defobject-untaint`;
service configuration classes should do the same. Their modules must be available
to the format reader's class loader. The utilities use `write-object` and
`read-object` directly, with no additional schema language or evaluator.

Files are whole-object snapshots. A stable `config.lock` coordinates readers,
writers and service-file removal. Writes serialize to an exclusively created
owner-only temporary in the Server home, flush and close the writer, then atomically
rename it over the destination. Serialization failure preserves the previous file.
Writes do not perform filesystem syncs or promise durability across power loss.
Separate read/modify/write calls are not one transaction; the last writer wins.
Locking the configuration file itself would not protect replacement: a held lock
would stay attached to the old inode after rename. The separate lock file remains
the same across replacements.

The lock is per operation, not a running Server's lifetime lock. These helpers
assume trusted local directories. Moving or packaging a home requires its users
and databases to be closed. Reading configuration does not authenticate the
keystore; [the utility module](util.md) performs that check when opening keys.

## Exports

| Binding | Purpose |
| --- | --- |
| [`ServerConfig`](#serverconfig) | Describe the Server identity, Host settings and configured services. |
| [`ServiceModule`](#application-service-manifest), [`list-service-modules`](#application-service-manifest), [`write-service-module!`](#application-service-manifest) | Describe, list and save application service module manifests. |
| [`create-execution-directory!`](#create-execution-directory) | Create a named execution's home directory. |
| [`create-server-directory!`](#create-server-directory) | Create a Server home and its storage directories. |
| [`create-service-directory!`](#create-service-directory) | Create a service directory and any missing parents. |
| [`current-server-directory`](#current-server-directory) | Get or bind the current Server home. |
| [`execution-config-path`](#execution-config-path) | Locate an execution's application configuration. |
| [`execution-directory`](#execution-directory) | Locate the home of a named execution group. |
| [`execution-name?`](#execution-name) | Validate a slash-separated execution name. |
| [`list-service-configs`](#list-service-configs) | List stored service configurations. |
| [`read-execution-config`](#read-execution-config) | Read an execution's application configuration. |
| [`read-server-config`](#read-server-config) | Read the main Server configuration. |
| [`read-service-config`](#read-service-config) | Read a named service's configuration. |
| [`remove-service-config!`](#remove-service-config) | Delete a service's configuration while preserving its directory. |
| [`server-address-book-path`](#server-address-book-path) | Locate the default address book. |
| [`server-capability-db-path`](#server-capability-db-path) | Locate the capability database. |
| [`server-config-path`](#server-config-path) | Locate the main configuration file. |
| [`server-directory`](#server-directory) | Resolve the home directory of a named Server. |
| [`server-keystore-path`](#server-keystore-path) | Locate the Server keystore. |
| [`server-name?`](#server-name) | Check the syntax of a Server name. |
| [`server-share-path`](#server-share-path) | Locate the directory for shared service data. |
| [`service-config-path`](#service-config-path) | Locate a service's configuration file. |
| [`service-directory`](#service-directory) | Resolve a service directory relative to the Server home. |
| [`write-execution-config!`](#write-execution-config) | Atomically replace an execution's application configuration. |
| [`write-server-config!`](#write-server-config) | Save the main configuration under an exclusive lock. |
| [`write-service-config!`](#write-service-config) | Create or replace a named service's configuration. |

## Reference

### Types and templates

#### ServerConfig

```scheme def
(defclass ServerConfig
  ((name        :~ server-name?   :- :string)
   (identity    :~ canonical-did? :- :string)
   (host-config :  HostConfig := (HostConfig address-book-path: "addr/db"))
   (listen      :  (List Address) := [])
   (announce    :  (List Address) := [])
   (aliases     :  (List :string) := [])
   (upstreams   :  (List Handle) := [])
   (registries  :  (List Handle) := []))
  final: #t)
```

Plain object with `name` satisfying `server-name?` and `identity` satisfying
`canonical-did?`. Deserialization validates slot contracts recursively through
`defobject-untaint`. Additional keystore keys are permitted; the configured identity
must be among them when the store is opened for administration.

| Slot | Default |
| --- | --- |
| `host-config` | `HostConfig` with home-relative `address-book-path: "addr/db"` |
| `listen` | Empty list of listener Addresses |
| `announce` | Empty list of explicitly published Addresses |
| `aliases` | Empty list of additional semantic names |
| `upstreams` | Empty list of resolver actor Handles |
| `registries` | Empty list of publication registry Handles |

Address and Handle records have their reader support loaded by this module.
For example, a server can announce `[(InetAddress localhost4 0)
(DNSAddress "web.example" 443) (ScopedAddress "vpn.internal" (DNSAddress "web" 0))]`.
Zero uses the bound TCP port when all TCP listeners share one port. An explicit
port such as 443 can describe a forwarding endpoint. Resolution happens before
publication and `Server.announce()` returns the resulting endpoints.

The runtime prepends `name` to aliases when publishing announced addresses;
listener addresses are not implicitly published. Empty network lists allow a
Server to run local services without listening or announcing itself.

Supervisor, Resolver, and Publisher settings are slots of `host-config`, alongside
Network configuration and limits; they are not separate Server settings.

The component modules own their configuration classes and deserialization methods.
Reading checks their slot contracts; component normalization still checks semantic
and cross-field constraints at startup. Host capacity remains unnormalized until
startup, so provisioning does not size a deployed Server for the provisioning machine.
`read-server-config` expands the address-book path against the Server home. The
returned Host configuration can therefore be used without changing the working
directory. `":memory:"` remains unchanged, as do absolute paths outside the home.

#### Application service manifest

```scheme def
(defclass ServiceModule
  ((uploads :  (List :string))
   (entry   :  :symbol))
  final: #t)
(def (list-service-modules (base : :string := (current-server-directory)))
  => List)
(def (write-service-module! (name  :~ service-name? :- :string)
                            (spec  :  ServiceModule)
                            (base  :  :string := (current-server-directory)))
  => :void)
```

`ServiceModule` contains ordered Loader upload names and the fully qualified
factory symbol. `(write-service-module! name descriptor [base])` adds one
application to the ordered `services` file under the home configuration lock.
Rewriting an identical entry is idempotent. `(list-service-modules [base])`
returns the stored name/descriptor pairs in startup order. The separate
`svc/<name>/config` file holds the configuration passed to that factory.

### Procedures

#### create-execution-directory!

```scheme def
(def (create-execution-directory! (name :~ execution-name? :- :string)
                                  (base : :string := (current-server-directory)))
  => :void)
```

`(create-execution-directory! name [base])` creates missing directories with
owner-only permissions. Existing application files survive repeated calls.

#### create-server-directory!

```scheme def
(def (create-server-directory! (directory : :string))
  => :void)
```

`create-server-directory!` creates the home and `svc/`, `cap/`,
`addr/`, and `share/`, with owner-only permissions. Creates missing parent directories but
refuses an existing home. The keystore backend creates `keys/`; this primitive does
not initialize stores or write a main configuration. Failure may leave a partial
directory. Use [`create-server!`](util.md#create-server) for complete provisioning.

#### create-service-directory!

```scheme def
(def (create-service-directory! (name :~ service-name? :- :string)
                                (base : :string := (current-server-directory)))
  => :void)
```

`(create-service-directory! name [base]) => void` creates the service directory and
missing parent directories with owner-only permissions. `base` defaults to
`current-server-directory`. Repeated calls preserve existing configuration and data;
creation alone does not write a `config` file or start a service.

#### current-server-directory

```scheme def
(def current-server-directory
  (make-parameter #f
    (lambda ((directory :? :string))
      (and directory (path-expand directory)))))
```

A parameter containing the current Server home path, or `#f` when unset. Binding a
path expands it to an absolute path, so later changes to the working directory do
not change the service configuration location. This parameter holds a directory,
not a live Server object.

The service helpers default to this parameter and accept a plain optional `base`
argument for offline tools. Without either a binding or an explicit path, their directory
contract raises. The helpers are also re-exported by `:std/ensemble/server/util`.

```scheme
(parameterize ((current-server-directory server-home))
  (service-directory "/ensemble/resolver/v0") ; directory, ending in /v0
  (service-config-path "/ensemble/resolver/v0") ; file, ending in /v0/config
  (write-service-config! "/ensemble/resolver/v0" config)
  (read-service-config "/ensemble/resolver/v0"))
```

#### execution-config-path

```scheme def
(def (execution-config-path (name :~ execution-name? :- :string)
                            (base : :string := (current-server-directory)))
  => :string)
```

`(execution-config-path name [base])` returns the `config` file in the group's
directory. Exec supplies this path to workers as `GERBIL_EXEC_CONFIG`.

#### execution-directory

```scheme def
(def (execution-directory (name :~ execution-name? :- :string)
                          (base : :string := (current-server-directory)))
  => :string)
```

`execution-directory` returns `exec/<name>` under the Server
home. All execution helpers default `base` to `current-server-directory`.

#### execution-name?

```scheme def
(def (execution-name? (name : :string))
  => :boolean)
```

Accepts a relative name made of slash-separated DNS-style components such as
`web` or `site/web`. Below the first component, `config`, `replicas`, and
`share` are reserved for the parent group's files and directories.

#### list-service-configs

```scheme def
(def (list-service-configs (base : :string := (current-server-directory)))
  => List)
```

`(list-service-configs [base]) => list` recursively finds service directories
containing a regular `config` file and returns sorted canonical names with a leading
slash. Empty directories and other files are ignored, and symbolic links are not
followed. Temporary configuration files live outside the service tree.

#### read-execution-config

```scheme def
(def (read-execution-config (name :~ execution-name? :- :string)
                            (base : :string := (current-server-directory)))
  => :t)
```

`(read-execution-config name [base])` reads the application object under the
Server's shared configuration lock.

#### read-server-config

```scheme def
(def (read-server-config (directory : :string))
  => ServerConfig)
```

`read-server-config` reads the main object under a
shared configuration lock. Missing files, malformed objects and wrong types raise.
The address-book path is expanded against `directory`; no working-directory change
is needed. Other component settings are left unnormalized for Host startup.

#### read-service-config

```scheme def
(def (read-service-config (name :~ service-name? :- :string)
                          (base : :string := (current-server-directory)))
  => :t)
```

`(read-service-config name [base]) => object` reads the `config`
file inside the service directory under the shared lock, using the object's class
deserialization contracts.

#### remove-service-config!

```scheme def
(def (remove-service-config! (name :~ service-name? :- :string)
                             (base : :string := (current-server-directory)))
  => :void)
```

`remove-service-config!` removes only the service's `config`
file under the exclusive lock. It preserves the directory, service data, and child
services. Missing files raise; no service is stopped implicitly.

#### server-address-book-path

```scheme def
(def (server-address-book-path (base : :string := (current-server-directory)))
  => :string)
```

`server-address-book-path` returns `base/addr/db`.
`base` defaults to `current-server-directory`.

#### server-capability-db-path

```scheme def
(def (server-capability-db-path (base : :string := (current-server-directory)))
  => :string)
```

`server-capability-db-path` returns `base/cap/db`.
`base` defaults to `current-server-directory`.

#### server-config-path

```scheme def
(def (server-config-path (base : :string := (current-server-directory)))
  => :string)
```

`server-config-path` returns `base/config`, defaulting to
`current-server-directory` when `base` is omitted.

#### server-directory

```scheme def
(def (server-directory (name :~ server-name? :- :string)
                        root: (root :? :string := #f))
  => :string)
```

`(server-directory name [root: DIR]) => string` selects the default home above.
An explicit root returns `DIR/ensemble/name`. It performs no filesystem operations.

#### server-keystore-path

```scheme def
(def (server-keystore-path (base : :string := (current-server-directory)))
  => :string)
```

`server-keystore-path` returns `base/keys`.
`base` defaults to `current-server-directory`.

#### server-name?

```scheme def
(def (server-name? (name : :string))
  => :boolean)
```

`(server-name? name) => boolean` requires a string and uses the existing stdlib
DNS-host matcher. Non-string arguments raise a contract violation.
Names contain nonempty dot-separated ASCII alphanumeric labels, with hyphens
allowed inside labels. Single-label names are accepted; empty labels and a trailing
dot are rejected. Case is preserved. No label-length or total-name length limit is
imposed. Filesystem limits still apply when creating the Server directory.

#### server-share-path

```scheme def
(def (server-share-path (base : :string := (current-server-directory)))
  => :string)
```

`server-share-path` returns `base/share`.
`base` defaults to `current-server-directory`. Services can use this shared
directory, or a subdirectory of it, without configuring an absolute path. The FS
service's default root `share` will expose this location. The helper only computes
the path; provisioning creates the directory. Service working directories remain
separate under `svc/`.

#### service-config-path

```scheme def
(def (service-config-path (name :~ service-name? :- :string)
                          (base : :string := (current-server-directory)))
  => :string)
```

`(service-config-path name [base]) => string` returns the path to the `config` file
inside `(service-directory name base)`. `base` defaults to `current-server-directory`.

#### service-directory

```scheme def
(def (service-directory (name :~ service-name? :- :string)
                         (base : :string := (current-server-directory)))
  => :string)
```

`service-directory` returns the directory under
`base/svc/` formed by the slash-separated service name. `base` defaults to
`current-server-directory`. For example, `/ensemble/resolver/v0` maps to
`base/svc/ensemble/resolver/v0`.
The leading slash denotes the actor namespace; it is optional on input and never
selects a filesystem root. No URI encoding is used. This procedure computes the
path without creating it.

This is the service's own directory and its intended working directory when the
Server starts it. It contains the `config` file and may hold service-owned data.
The Server runtime has not yet been implemented; these utilities do not change
the caller's working directory.

Names have nonempty slash-separated components. Empty names, trailing or repeated
slashes, and `.` or `..` components are rejected. The component `config` is reserved
for configuration files. Names are not restricted to DNS syntax. A parent service
and its child can each have configuration: `/ensemble` uses `svc/ensemble/config`,
while `/ensemble/resolver/v0` uses `svc/ensemble/resolver/v0/config`.

#### write-execution-config!

```scheme def
(def (write-execution-config! (name :~ execution-name? :- :string)
                              (config : :t)
                              (base : :string := (current-server-directory)))
  => :void)
```

`(write-execution-config! name object [base])` creates the directory and
atomically replaces its application configuration under the exclusive lock.
The group's launch and supervision settings live in the Exec service profile.

#### write-server-config!

```scheme def
(def (write-server-config! (directory : :string)
                           (config    : ServerConfig))
  => :void)
```

`(write-server-config! directory config) => void` replaces the main configuration
under an exclusive lock. The home must already exist. It does not change keys or
apply settings to running components.
Paths under the Server home are stored relatively, using `:std/string/path`'s
`path-enough`. External absolute paths and `":memory:"` are preserved. The writer
copies the Server and Host containers before adjusting the path, leaving the
caller’s configuration unchanged. A read/modify/write cycle therefore preserves
portability when the home is moved.

#### write-service-config!

```scheme def
(def (write-service-config! (name :~ service-name? :- :string)
                            (config : :t)
                            (base : :string := (current-server-directory)))
  => :void)
```

`(write-service-config! name object [base]) => void` creates or replaces the
service's `config` file under the exclusive lock. It creates missing service
directories with owner-only permissions. Service schemas belong to their service
modules. A failed serialization can leave newly created directories, but preserves
any previous configuration file.

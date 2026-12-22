# Shared profile configuration

Client and Server profiles share a file format and a locking convention. Use
the profile-specific modules to interpret the contents of a file and the
operations here to coordinate access to it.

For a read followed by an update, hold the exclusive configuration lock across
both steps. `write-config-object!` writes a temporary file before replacing
the old one.

```scheme
(import :std/ensemble/config)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`portable-profile-config`](#portable-profile-config) | Prepare a profile for storage with home-relative paths. |
| [`call-with-config-lock`](#call-with-config-lock) | Run a procedure under a shared or exclusive configuration lock. |
| [`ensemble-directory`](#ensemble-directory) | Locate an ensemble data directory by kind and name. |
| [`ensemble-name?`](#ensemble-name) | Check the syntax of a profile name. |
| [`profile-console-directory`](#profile-console-directory) | Locate a named console in an operator profile. |
| [`profile-directory`](#profile-directory) | Resolve the configuration directory for an operator profile. |
| [`read-config-object`](#read-config-object) | Read one serialized configuration object. |
| [`write-config-object!`](#write-config-object) | Write a configuration object and atomically replace its file. |

## Reference

### Macros

#### portable-profile-config

```scheme def
(portable-profile-config type profile directory)
```

`(portable-profile-config type profile directory)` prepares a ClientConfig or
ServerConfig for storage. If the address-book path needs rewriting relative
to the profile directory, it copies the profile and its nested HostConfig.
Otherwise it returns the original profile.

### Procedures

#### call-with-config-lock

```scheme def
(def {R} (call-with-config-lock (directory : :string)
                                (operation : :fixnum)
                                (proc      : (Fn () R)))
  => R)
```

`call-with-config-lock` holds `config.lock` using the
supplied flock operation (`LOCK_SH` or `LOCK_EX`) while calling the zero-argument
procedure. It releases the lock on every exit. This is an operation lock, separate
from runtime lifetime ownership, and survives replacement of the config file.

#### ensemble-directory

```scheme def
(def (ensemble-directory (name :~ ensemble-name? :- :string)
                         (kind :~ (one-of servers clients) := 'servers)
                         root: (root :? :string := #f))
  => :string)
```

With an absolute
`XDG_DATA_HOME`, the default is `$XDG_DATA_HOME/gerbil/ensemble/KIND/NAME`
where `kind` is `servers` (default) or `clients`. Without an absolute
setting, Linux uses `~/.local/share/gerbil/ensemble/KIND/NAME` and other
platforms use `(gerbil-path)/ensemble/NAME`. An explicit root returns
`DIR/ensemble/NAME`.

#### ensemble-name?

```scheme def
(def (ensemble-name? (name : :string))
  => :boolean)
```

`(ensemble-name? string) => boolean`: DNS name syntax without size restrictions.

#### profile-console-directory

```scheme def
(def (profile-console-directory (profile : :string)
                                (name    :~ ensemble-name? :- :string))
  => :string)
```

`profile-console-directory` returns `profile/console/name` for
a named console in the given profile directory.

#### profile-directory

```scheme def
(def (profile-directory (name :~ ensemble-name? :- :string)
                        (base : :string := (path-expand "gerbil/ensemble"
                                            (getenv "XDG_CONFIG_HOME" (path-expand "~/.config")))))
  => :string)
```

`(profile-directory name [base])` resolves an operator profile under
`$XDG_CONFIG_HOME/gerbil/ensemble`, defaulting to `~/.config/gerbil/ensemble`.
An explicit base replaces the profiles directory.

#### read-config-object

```scheme def
(def (read-config-object (path : :string))
  => :t)
```

`read-config-object` reads one object with `std/format` and closes its
reader. The caller supplies locking and the expected object type.

#### write-config-object!

```scheme def
(def (write-config-object! (directory : :string)
                           (path      : :string)
                           (object    : :t))
  => :void)
```

`(write-config-object! directory path object)` serializes and flushes to a temporary
file in the profile directory, then atomically replaces `path`. The caller holds
the exclusive configuration lock. Serialization failures leave the old file intact.

# Shared profile configuration

`(import :std/ensemble/config)` provides the common file operations used by Client
and Server profile configuration. Profile-specific modules provide typed APIs.

## Exports

| Export | Reference |
| --- | --- |
| `ensemble-name?` | [Names](#ensemble-name) |
| `profile-directory` | [Operator profile directory](#profile-directory) |
| `profile-console-directory` | [Named console directory](#profile-console-directory) |
| `ensemble-directory` | [Directory](#ensemble-directory) |
| `call-with-config-lock` | [Lock](#call-with-config-lock) |
| `read-config-object` | [Read](#read-config-object) |
| `portable-profile-config` | [Portable paths](#portable-profile-config) |
| `write-config-object!` | [Write](#write-config-object) |

## Reference

### ensemble-name?

`(ensemble-name? string) => boolean`: DNS name syntax without size restrictions.

### profile-directory

`(profile-directory name [base])` resolves an operator profile under
`$XDG_CONFIG_HOME/gerbil/ensemble`, defaulting to `~/.config/gerbil/ensemble`.
An explicit base replaces the profiles directory.

### profile-console-directory

`(profile-console-directory profile name)` returns `profile/console/name` for
a named console in the given profile directory.

### ensemble-directory

`(ensemble-directory name [kind] [root: DIR]) => string`. With an absolute
`XDG_DATA_HOME`, the default is `$XDG_DATA_HOME/gerbil/ensemble/KIND/NAME`
where `kind` is `servers` (default) or `clients`. Without an absolute
setting, Linux uses `~/.local/share/gerbil/ensemble/KIND/NAME` and other
platforms use `(gerbil-path)/ensemble/NAME`. An explicit root returns
`DIR/ensemble/NAME`.

### call-with-config-lock

`(call-with-config-lock directory operation proc)` holds `config.lock` using the
supplied flock operation (`LOCK_SH` or `LOCK_EX`) while calling the zero-argument
procedure. It releases the lock on every exit. This is an operation lock, separate
from runtime lifetime ownership, and survives replacement of the config file.

### read-config-object

`(read-config-object path)` reads one object with `std/format` and closes its
reader. The caller supplies locking and the expected object type.

### portable-profile-config

`(portable-profile-config type profile directory)` prepares a ClientConfig or
ServerConfig for storage. If the address-book path needs rewriting relative
to the profile directory, it copies the profile and its nested HostConfig.
Otherwise it returns the original profile.

### write-config-object!

`(write-config-object! directory path object)` serializes and flushes to a temporary
file in the profile directory, then atomically replaces `path`. The caller holds
the exclusive configuration lock. Serialization failures leave the old file intact.

# Loader artifact storage

`:std/ensemble/svc/sys/loader/files` implements immutable upload directories and the
shared `DataReceiver` interface. It is internal to the service.

The upload directory keeps the files of one transfer together. The
[runtime](runtime.md) handles the later step of making an uploaded artifact
available inside the process.

```scheme
(import :std/ensemble/svc/sys/loader/files)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`loader-upload`](#receiver), [`new-loader-upload`](#receiver) | Create a receiver for a staged module upload. |
| [`loader-staging-prefix`](#loader-staging-prefix) | Identify private staging directories. |
| [`loader-read-upload`](#inventory), [`loader-list-uploads`](#inventory) | Read one upload manifest or list committed uploads. |
| [`loader-artifact-path`](#loader-artifact-path), [`loader-artifact-filename`](#loader-artifact-path) | Locate the native artifact within an upload. |
| [`loader-check-arch!`](#loader-check-arch) | Check that the artifact matches the runtime platform. |
| [`loader-delete-upload`](#loader-delete-upload) | Remove a committed upload. |
| [`loader-open-directory`](#loader-open-directory) | Prepare the upload directory and remove abandoned staging files. |
| [`loader-upload-close`](#loader-upload-close) | Close the artifact writer and discard unpublished data. |
| [`loader-upload-commit!`](#loader-upload-commit) | Publish the completed upload and its manifest. |
| [`loader-upload-directory`](#loader-upload-directory) | Locate the directory for a named upload. |

## Reference

### Types and templates

#### Receiver

```scheme def
(defclass loader-upload
  ((metadata    : ModuleUpload)
   (destination : :string)
   (temporary   : :string)
   (output      : Writer)
   (closed      : :boolean := #f))
  final: #t)
(def (new-loader-upload (directory : :string)
                        (metadata  : ModuleUpload))
  => DataReceiver)
```

`new-loader-upload` rejects an existing destination, creates private staging, and
returns a DataReceiver. Its `loader-upload` instance owns metadata, paths, Writer,
and idempotent close state. It implements Closer separately for downcasts.

### Constants

#### loader-staging-prefix

```scheme def
(def loader-staging-prefix ".upload-")
```

`.upload-` identifies private staging directories. Upload names cannot start with a
dot, so restart cleanup cannot confuse a committed upload with staging.

### Procedures

#### Inventory

```scheme def
(def (loader-list-uploads (directory : :string))
  => List)
(def (loader-read-upload (directory : :string)
                         (name      : :string))
  => ModuleUpload)
```

`loader-read-upload` reads a manifest with `read-object` and checks its name against
the directory entry. `loader-list-uploads` returns sorted complete manifests and
excludes hidden staging. Missing or corrupt manifests raise rather than disappear
from the inventory.

#### loader-artifact-path

```scheme def
(def (loader-artifact-path (entry : :string))
  => :string)
```

`loader-artifact-path` returns the path of the native payload in a
staged or committed upload directory. Its basename is `loader-artifact-filename`.
The manifest supplies the original linker name when loading the payload.

#### loader-check-arch!

```scheme def
(def (loader-check-arch! (metadata : ModuleUpload))
  => :void)
```

Requires manifest `arch` to match `system-type-string`, raising a contract violation
on mismatch. Called before allocating an upload receiver and before load/reload
reaches the core loader. There is no override.

#### loader-delete-upload

```scheme def
(def (loader-delete-upload (directory : :string)
                           (name      : :string))
  => :boolean)
```

Deletes one committed directory recursively and returns whether it existed. The
actor enforces transfer reservations and serializes deletion with native loading.

#### loader-open-directory

```scheme def
(def (loader-open-directory (directory : :string))
  => :string)
```

Creates the service's `uploads` directory and removes abandoned staging. The owning
service must have exclusive ownership of this directory and join its old transfer
handlers before restarting it.

#### loader-upload-close

```scheme def
(def (loader-upload-close (self : loader-upload))
  => :void)
```

Closes the artifact Writer and removes unpublished staging. Committed directories
are retained. Generic transfer ownership elects a single cleanup caller.

#### loader-upload-commit!

```scheme def
(def (loader-upload-commit! (self : loader-upload))
  => :void)
```

After the generic upload handler closes the artifact Writer, writes its manifest
with `write-object`, then atomically renames the whole directory into place.

#### loader-upload-directory

```scheme def
(def (loader-upload-directory (directory : :string)
                              (name      : :string))
  => :string)
```

Validates a single-component upload name and expands it against the upload root.
Loader names are independent metadata and are not used to construct file paths.

# Loader artifact storage

`:std/ensemble/svc/sys/loader/files` implements immutable upload directories and the
shared `DataReceiver` interface. It is internal to the service.

## Exports

| Export and generated bindings | Reference |
| --- | --- |
| `loader-check-arch!` | [Native target](#loader-check-arch) |
| `loader-staging-prefix` | [Staging](#loader-staging-prefix) |
| `loader-upload-directory` | [Names](#loader-upload-directory) |
| `loader-artifact-path`, `loader-artifact-filename` | [Artifact path](#loader-artifact-path) |
| `loader-open-directory` | [Startup](#loader-open-directory) |
| `loader-read-upload`, `loader-list-uploads` | [Inventory](#inventory) |
| `loader-delete-upload` | [Deletion](#loader-delete-upload) |
| `loader-upload`, `new-loader-upload` | [Receiver](#receiver) |
| `loader-upload-commit!` | [Commit](#loader-upload-commit) |
| `loader-upload-close` | [Cleanup](#loader-upload-close) |

## Reference

### loader-check-arch!

Requires manifest `arch` to match `system-type-string`, raising a contract violation
on mismatch. Called before allocating an upload receiver and before load/reload
reaches the core loader. There is no override.

### loader-staging-prefix

`.upload-` identifies private staging directories. Upload names cannot start with a
dot, so restart cleanup cannot confuse a committed upload with staging.

### loader-upload-directory

Validates a single-component upload name and expands it against the upload root.
Loader names are independent metadata and are not used to construct file paths.

### loader-artifact-path

`(loader-artifact-path entry)` returns the path of the native payload in a
staged or committed upload directory. Its basename is `loader-artifact-filename`.
The manifest supplies the original linker name when loading the payload.

### loader-open-directory

Creates the service's `uploads` directory and removes abandoned staging. The owning
service must have exclusive ownership of this directory and join its old transfer
handlers before restarting it.

### Inventory

`loader-read-upload` reads a manifest with `read-object` and checks its name against
the directory entry. `loader-list-uploads` returns sorted complete manifests and
excludes hidden staging. Missing or corrupt manifests raise rather than disappear
from the inventory.

### loader-delete-upload

Deletes one committed directory recursively and returns whether it existed. The
actor enforces transfer reservations and serializes deletion with native loading.

### Receiver

`new-loader-upload` rejects an existing destination, creates private staging, and
returns a DataReceiver. Its `loader-upload` instance owns metadata, paths, Writer,
and idempotent close state. It implements Closer separately for downcasts.

### loader-upload-commit!

After the generic upload handler closes the artifact Writer, writes its manifest
with `write-object`, then atomically renames the whole directory into place.

### loader-upload-close

Closes the artifact Writer and removes unpublished staging. Committed directories
are retained. Generic transfer ownership elects a single cleanup caller.

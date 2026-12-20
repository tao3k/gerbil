# FS storage helpers

`:std/ensemble/svc/sys/fs/files` is internal to FS. It uses stdlib filesystem and
IO operations; it does not implement an independent filesystem backend.

## Exports

| Export and generated bindings | Reference |
| --- | --- |
| `fs-staging-prefix` | [Staging prefix](#fs-staging-prefix) |
| `fs-root` | [Root](#fs-root) |
| `fs-open-roots` | [Open roots](#fs-open-roots) |
| `fs-find-root` | [Lookup](#fs-find-root) |
| `fs-path` | [Resolution](#fs-path) |
| `fs-entry` | [Metadata](#fs-entry) |
| `fs-regular!` | [File validation](#fs-regular) |
| `fs-list-files` | [Enumeration](#fs-list-files) |
| `fs-upload` | [Receiver](#fs-upload) |
| `new-fs-upload` | [Receiver construction](#new-fs-upload) |
| `fs-upload-commit!` | [Publication](#fs-upload-commit) |
| `fs-upload-close` | [Cleanup](#fs-upload-close) |

## Reference

### fs-staging-prefix

`.fs-upload-`, reserved in remote path components and hidden from listings.

### fs-root

Resolved root name, absolute directory, and read-only mode. Local backing paths
remain internal. Services sharing these paths must coordinate directory mutation.

### fs-open-roots

Resolves FSConfig roots in service context. Rejects duplicate/empty names and
nondirectories; creates writable roots and requires existing read-only roots.
A false directory resolves through `server-share-path`.

### fs-find-root

Returns the configured root for a name or raises a contract error.

### fs-path

Resolves a relative path under a root. Rejects absolute paths, traversal, empty
components, reserved staging names, and existing parents that are not directories.
The `write:` flag rejects read-only roots and mutation of the root itself.
Absent parents leave a computed path, so stat/delete can report absence while
creation/open operations raise their normal missing-parent errors. These checks
are not a race-proof sandbox against concurrent local namespace changes.

### fs-entry

Reads non-following metadata and returns FSEntry for a regular file, directory,
or symlink. Other file kinds raise an error. Name is supplied by the caller.

### fs-regular!

Requires a regular file without following a final symlink.

### fs-list-files

Enumerates an immediate directory with a directory port, bounding allocation by
the entry limit. Zero is unlimited. Hides staging entries, preserves dotfiles,
and closes the port on normal return or error. Exceeding the limit raises.

### fs-upload

DataReceiver implementation owning a staging Writer and its destination. Closer
is implemented separately for downcasting. The receiver is not shared concurrently;
the transfer wrapper establishes a single cleanup owner.

### new-fs-upload

Validates the destination and creates an exclusive, owner-only staging file on the
same filesystem. Returns DataReceiver. Its Writer is borrowed by the transfer.

### fs-upload-commit!

Rechecks parent/destination type, then atomically replaces or creates the target
with `rename-file`. Called only after successful reception and Writer close.
No explicit fsync or crash-durability promise is added.

### fs-upload-close

Idempotently closes the Writer and removes any remaining staging file. A committed
file has already moved to its destination and is preserved.

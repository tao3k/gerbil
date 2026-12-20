# Filesystem interface

`:std/ensemble/svc/sys/fs/interface` defines format-readable configuration and result
records plus the borrowed client interface. Filesystem behavior is described in the
[service documentation](../fs.md).

## Exports

| Export | Reference |
| --- | --- |
| `FS` and generated bindings | [FS](#fs) |
| `FSConfig`, `FSRootConfig` and generated bindings | [Configuration](#fsconfig) |
| `FSRoot` and generated bindings | [Root](#fsroot) |
| `FSEntry` and generated bindings | [Entry](#fsentry) |
| `FSDownload` and generated bindings | [Download](#fsdownload) |
| `FSStatus` and generated bindings | [Status](#fsstatus) |
| `actor:/sys/fs`, `proto:/sys/fs` | [Names](#names) |
| `fs-limit?`, `fs-ttl?` | [Contracts](#configuration-contracts) |

## Reference

### Names

`actor:/sys/fs` and `proto:/sys/fs` are both `/sys/fs/v0`. Bulk data uses independently
granted one-shot protocols under `/tmp/data/`.

### Configuration contracts

`fs-limit?` accepts nonnegative fixnums. `fs-ttl?` accepts positive fixnums.
These macros are used in slot contracts. Zero count limits mean unlimited.

### FSRootConfig

Slots: `name` (string, `"share"`), `directory` (nullable string, false), and
`read-only` (boolean, false). False directory selects the Server share path at
initialization. Explicit relative directories resolve from the service directory.

### FSConfig

Slots: `roots` (list of FSRootConfig, one default root), `ttl` (positive fixnum,
300 seconds), `max-transfers` (nonnegative fixnum, 16), `max-upload` (nonnegative
integer, 1 GiB decoded), and `max-entries` (nonnegative fixnum, 10,000). Zero count
or size limits are unlimited. All configuration and result classes have
`defobject-untaint`; loading validates their contracts.

### FSRoot

Public `name` string and `read-only` boolean. No local backing path is exposed.

### FSEntry

`name` is the requested root-relative path for stat/download, or an immediate
entry name for list. `kind` is `file`, `directory`, or `symlink`; `size` is a
nonnegative integer; `modified` is a real Unix timestamp in seconds.

### FSDownload

Contains `entry` (FSEntry) and `transfer` (DataTransfer). The latter describes wire
encoding; metadata describes the original file. Call `open-data-reader` to download.

### FSStatus

Contains the public `roots` list and `pending`/`active` transfer counts. Active
includes cleanup already claimed by a callback. Status is an observation, not a
reservation or promise that a transfer will remain available.

### FS

| Method | Result | Behavior |
| --- | --- | --- |
| `status()` | FSStatus | Shared actor-control `!Status`. |
| `roots()` | list of FSRoot | Configured root names and access modes. |
| `stat(root, path)` | FSEntry or false | Observe an entry without following its final symlink; false if absent. |
| `list(root, path = "")` | list of FSEntry | Immediate entries, excluding staging; bounded with explicit limit error. |
| `get-file(root, path, encoding: 'none)` | FSDownload | One-shot download of a regular file, optionally `zlib`. |
| `put-file(root, path, size, encoding: 'none)` | DataTransfer | One-shot upload of exactly `size` decoded bytes; use `send-data!`. |
| `touch(root, path)` | void | Create an empty file if absent. An existing regular file keeps its contents and timestamps. Parents must exist. |
| `mkdir(root, path)` | void | Create one directory; parents must exist. |
| `delete(root, path, recursive: #f)` | boolean | Delete a file/link or empty directory; true on removal, false if absent. |

Root and path arguments are strings. `size` is a nonnegative integer, `encoding`
is `none` or `zlib`, and `recursive` is boolean. With `recursive: #t`, delete removes
nonempty directories without following links. It never removes a configured root.
Recursive deletion is not atomic: an error can leave a partially deleted tree.
Read-only roots reject mutation. Start/stop/restart belong to Server/Supervisor.

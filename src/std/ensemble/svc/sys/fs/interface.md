# Filesystem interface

`:std/ensemble/svc/sys/fs/interface` defines format-readable configuration and result
records plus the borrowed client interface. Filesystem behavior is described in the
[service documentation](../fs.md).

A listing returns `FSEntry` values for inspection. A download has a separate
representation because it also needs to describe how to obtain the file
contents.

```scheme
(import :std/ensemble/svc/sys/fs/interface)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`FS`](#fs) | Manage files under named Server roots. |
| [`FSConfig`](#fsconfig), [`FSRootConfig`](#fsrootconfig) | Configure shared roots and transfer limits. |
| [`FSDownload`](#fsdownload) | Describe an authorized download. |
| [`FSEntry`](#fsentry) | Report metadata for a directory entry. |
| [`FSRoot`](#fsroot) | Expose a root's name and read-only flag. |
| [`FSStatus`](#fsstatus) | Inspect the state of the file service. |
| [`actor:/sys/fs`](#names), [`proto:/sys/fs`](#names) | Identify the file service actor and its request protocol. |
| [`fs-limit?`](#configuration-contracts), [`fs-ttl?`](#configuration-contracts) | Check transfer limits and ticket lifetimes. |

## Reference

### Types and templates

#### FS

```scheme def
(interface FS
  (status)
  => FSStatus
  (roots)
  => List
  (stat (root : :string) (path : :string))
  => (Maybe FSEntry)
  (list (root : :string) (path : :string := ""))
  => List
  (get-file (root : :string) (path : :string)
            encoding: (encoding :~ (one-of none zlib) := 'none))
  => FSDownload
  (put-file (root : :string) (path : :string)
            (size :~ uint? :- :integer)
            encoding: (encoding :~ (one-of none zlib) := 'none))
  => DataTransfer
  (touch (root : :string) (path : :string))
  => :void
  (mkdir (root : :string) (path : :string))
  => :void
  (delete (root : :string) (path : :string)
          recursive: (recursive : :boolean := #f))
  => :boolean)
```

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

#### FSConfig

```scheme def
(defclass FSConfig
  ((roots         :  (List FSRootConfig) := [(FSRootConfig)])
   (ttl           :~ fs-ttl? :- :fixnum := 300)
   (max-transfers :~ fs-limit? :- :fixnum := 16)
   (max-upload    :~ uint? :- :integer := (expt 2 30))
   (max-entries   :~ fs-limit? :- :fixnum := 10000))
  final: #t)
```

Slots: `roots` (list of FSRootConfig, one default root), `ttl` (positive fixnum,
300 seconds), `max-transfers` (nonnegative fixnum, 16), `max-upload` (nonnegative
integer, 1 GiB decoded), and `max-entries` (nonnegative fixnum, 10,000). Zero count
or size limits are unlimited. All configuration and result classes have
`defobject-untaint`; loading validates their contracts.

#### FSDownload

```scheme def
(defclass FSDownload
  ((entry    : FSEntry)
   (transfer : DataTransfer))
  final: #t)
```

Contains `entry` (FSEntry) and `transfer` (DataTransfer). The latter describes wire
encoding; metadata describes the original file. Call `open-data-reader` to download.

#### FSEntry

```scheme def
(defclass FSEntry
  ((name     :  :string)
   (kind     :~ (one-of file directory symlink))
   (size     :~ uint? :- :integer)
   (modified :  :real))
  final: #t)
```

`name` is the requested root-relative path for stat/download, or an immediate
entry name for list. `kind` is `file`, `directory`, or `symlink`; `size` is a
nonnegative integer; `modified` is a real Unix timestamp in seconds.

#### FSRoot

```scheme def
(defclass FSRoot
  ((name      : :string)
   (read-only : :boolean))
  final: #t)
```

Public `name` string and `read-only` boolean. No local backing path is exposed.

#### FSRootConfig

```scheme def
(defclass FSRootConfig
  ((name      :  :string := "share")
   (directory :? :string := #f)
   (read-only :  :boolean := #f))
  final: #t)
```

Slots: `name` (string, `"share"`), `directory` (nullable string, false), and
`read-only` (boolean, false). False directory selects the Server share path at
initialization. Explicit relative directories resolve from the service directory.

#### FSStatus

```scheme def
(defclass FSStatus
  ((roots   :  (List FSRoot))
   (pending :  :fixnum)
   (active  :  :fixnum))
  final: #t)
```

Contains the public `roots` list and `pending`/`active` transfer counts. Active
includes cleanup already claimed by a callback. Status is an observation, not a
reservation or promise that a transfer will remain available.

### Constants

#### Names

```scheme def
(def actor:/sys/fs "/sys/fs/v0")
(def proto:/sys/fs "/sys/fs/v0")
```

`actor:/sys/fs` and `proto:/sys/fs` are both `/sys/fs/v0`. Bulk data uses independently
granted one-shot protocols under `/tmp/data/`.

### Macros

#### Configuration contracts

```scheme def
(fs-limit? x)
(fs-ttl? x)
```

`fs-limit?` accepts nonnegative fixnums. `fs-ttl?` accepts positive fixnums.
These macros are used in slot contracts. Zero count limits mean unlimited.

# FS actor messages

`:std/ensemble/svc/sys/fs/proto` defines independent typed requests. All have
`defobject-untaint`; responses use actor `!OK`/`!Error` envelopes. There is no
operation discriminant or generic variadic request.

A listing can return metadata in its reply. A request for file contents also
needs to arrange the stream on which the bytes will arrive.

```scheme
(import :std/ensemble/svc/sys/fs/proto)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`!Delete`](#delete) | Request deletion of an entry. |
| [`!GetFile`](#getfile) | Request a download ticket. |
| [`!List`](#list) | Request a directory listing. |
| [`!Mkdir`](#mkdir) | Request creation of a directory. |
| [`!PutFile`](#putfile) | Request an upload ticket. |
| [`!Roots`](#roots) | Request the list of accessible roots. |
| [`!Stat`](#stat) | Request metadata for a path. |
| [`!Touch`](#touch) | Ensure a regular file exists at the requested path. |

## Reference

### Types and templates

#### !Delete

```scheme def
(defclass !Delete
  ((root      : :string)
   (path      : :string)
   (recursive : :boolean))
  final: #t)
```

String `root` and `path`, boolean `recursive`; returns true on deletion, false if
absent. It never deletes the configured root. Recursion does not follow symlinks.

#### !GetFile

```scheme def
(defclass !GetFile
  ((root     :  :string)
   (path     :  :string)
   (encoding :~ (one-of none zlib)))
  final: #t)
```

String `root` and `path`, and `encoding` (`none` or `zlib`); returns FSDownload.

#### !List

```scheme def
(defclass !List
  ((root : :string)
   (path : :string))
  final: #t)
```

String `root` and `path`; returns immediate FSEntry values within the configured limit.

#### !Mkdir

```scheme def
(defclass !Mkdir
  ((root : :string)
   (path : :string))
  final: #t)
```

String `root` and `path`; returns void after creating one directory.

#### !PutFile

```scheme def
(defclass !PutFile
  ((root     :  :string)
   (path     :  :string)
   (size     :~ uint? :- :integer)
   (encoding :~ (one-of none zlib)))
  final: #t)
```

String `root` and `path`, nonnegative integer `size`, and `encoding` (`none` or
`zlib`); returns DataTransfer. Size is measured after decoding.

#### !Roots

```scheme def
(defclass !Roots () final: #t)
```

No fields; returns the public root list.

#### !Stat

```scheme def
(defclass !Stat
  ((root : :string)
   (path : :string))
  final: #t)
```

String `root` and `path`; returns FSEntry or false.

#### !Touch

```scheme def
(defclass !Touch
  ((root : :string)
   (path : :string))
  final: #t)
```

String `root` and `path`. Returns void once a regular file exists at that path.
Fails for a read-only root, a reserved upload path, a symlink, or a directory.

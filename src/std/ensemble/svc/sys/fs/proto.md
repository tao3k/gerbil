# FS actor messages

`:std/ensemble/svc/sys/fs/proto` defines independent typed requests. All have
`defobject-untaint`; responses use actor `!OK`/`!Error` envelopes. There is no
operation discriminant or generic variadic request.

## Exports

| Export and generated bindings | Reference |
| --- | --- |
| `!Roots` | [Roots](#roots) |
| `!Stat` | [Stat](#stat) |
| `!List` | [List](#list) |
| `!GetFile` | [GetFile](#getfile) |
| `!PutFile` | [PutFile](#putfile) |
| `!Touch` | [Touch](#touch) |
| `!Mkdir` | [Mkdir](#mkdir) |
| `!Delete` | [Delete](#delete) |

## Reference

### !Roots

No fields; returns the public root list.

### !Stat

String `root` and `path`; returns FSEntry or false.

### !List

String `root` and `path`; returns immediate FSEntry values within the configured limit.

### !GetFile

String `root` and `path`, and `encoding` (`none` or `zlib`); returns FSDownload.

### !PutFile

String `root` and `path`, nonnegative integer `size`, and `encoding` (`none` or
`zlib`); returns DataTransfer. Size is measured after decoding.

### !Touch

String `root` and `path`. Returns void once a regular file exists at that path.
Fails for a read-only root, a reserved upload path, a symlink, or a directory.

### !Mkdir

String `root` and `path`; returns void after creating one directory.

### !Delete

String `root` and `path`, boolean `recursive`; returns true on deletion, false if
absent. It never deletes the configured root. Recursion does not follow symlinks.

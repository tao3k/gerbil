# Native files

File operations work with descriptors and offsets. For scoped reads and
writes through the standard stream interfaces, use `:std/io`.

Use this layer when a file has to participate in an operation on native
descriptors, such as a file lock or a child process redirection. Decide which
component will close the descriptor.

```scheme
(import :std/os/file)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`FileDevice`](#filedevice) | Represents an open file descriptor as a device with access modes derived from the open flags. |
| [`F_OK`](#f_ok) | Constant `0` |
| [`R_OK`](#r_ok) | Constant `4` |
| [`W_OK`](#w_ok) | Constant `2` |
| [`X_OK`](#x_ok) | Constant `1` |
| [`O_RDONLY`](#o_rdonly) | Native file access mode on platforms providing `O_RDONLY`. |
| [`O_WRONLY`](#o_wronly) | Native file access mode on platforms providing `O_WRONLY`. |
| [`O_RDWR`](#o_rdwr) | Native file access mode on platforms providing `O_RDWR`. |
| [`SEEK_SET`](#seek_set) | Constant `0` |
| [`SEEK_CUR`](#seek_cur) | Constant `1` |
| [`SEEK_END`](#seek_end) | Constant `2` |
| [`SEEK_DATA`](#seek_data) | Native file seek origin on platforms providing `SEEK_DATA`. |
| [`SEEK_HOLE`](#seek_hole) | Native file seek origin on platforms providing `SEEK_HOLE`. |
| [`chdir`](#chdir) | Process-wide directory changes, unlike Gambit's thread-local current-directory. |
| [`fchdir`](#fchdir) | Change the process's working directory using an open directory descriptor. |
| [`file-accessible?`](#file-accessible) | Check whether the path passes the requested operating system access test. |
| [`file-device-seek`](#file-device-seek) | Reposition the file offset relative to the selected origin. |
| [`file-device-sync`](#file-device-sync) | Request that the operating system synchronize the file's changes to storage. |
| [`file-raw-device-direction`](#file-raw-device-direction) | Translate the access mode bits of the open flags into the device's input and output directions. |
| [`open-file-device`](#open-file-device) | Open the path with the supplied flags and mode and wrap its descriptor as a file device. |
| [`same-file-mount?`](#same-file-mount) | Compare mount instances, including bind mounts on the same device. |
| [`same-mount-syscall`](#same-mount-syscall) | Compare the mount instances of two paths, distinguishing separate bind mounts on the same device. |

See also [Operating system interfaces](../os.md).

## Reference

### Types and templates

#### FileDevice

```scheme def
(defstruct (FileDevice OSDevice)
  ((path :- :string))
  print: (path))
```

Represents an open file descriptor as a device with access modes derived from the
open flags.

### Constants

Use the `*_OK` modes with `file-accessible?`, the `O_*` modes when opening
a file and the `SEEK_*` origins when changing its offset.

#### F_OK

```scheme def
F_OK
```

Test for existence without requesting any particular access mode.

#### R_OK

```scheme def
R_OK
```

Test for read access.

#### W_OK

```scheme def
W_OK
```

Test for write access.

#### X_OK

```scheme def
X_OK
```

Test for execute access on a file or search permission on a directory.

#### O_RDONLY

```scheme def
O_RDONLY
```

Native file access mode on platforms providing `O_RDONLY`.

#### O_WRONLY

```scheme def
O_WRONLY
```

Native file access mode on platforms providing `O_WRONLY`.

#### O_RDWR

```scheme def
O_RDWR
```

Native file access mode on platforms providing `O_RDWR`.

#### SEEK_SET

```scheme def
SEEK_SET
```

Native file seek origin on platforms providing `SEEK_SET`.

#### SEEK_CUR

```scheme def
SEEK_CUR
```

Native file seek origin on platforms providing `SEEK_CUR`.

#### SEEK_END

```scheme def
SEEK_END
```

Native file seek origin on platforms providing `SEEK_END`.

#### SEEK_DATA

```scheme def
SEEK_DATA
```

Native file seek origin on platforms providing `SEEK_DATA`.

#### SEEK_HOLE

```scheme def
SEEK_HOLE
```

Native file seek origin on platforms providing `SEEK_HOLE`.

### Procedures

#### chdir

```scheme def
(def (chdir (path : :string))
  => :fixnum)
```

Change the process's working directory to the given path.

#### fchdir

```scheme def
(def (fchdir (fd : :fixnum))
  => :fixnum)
```

Change the process's working directory using an open directory descriptor.

#### file-accessible?

```scheme def
(def (file-accessible? (path : :string)
                       (mode : :fixnum))
  => :boolean)
```

Check whether the path passes the requested operating system access test.

#### file-device-seek

```scheme def
(def (file-device-seek (dev : FileDevice) (pos : :integer) (whence : :fixnum))
  => :integer)
```

Reposition the file offset relative to the selected origin.

#### file-device-sync

```scheme def
(def (file-device-sync (dev : FileDevice))
  => :fixnum)
```

Request that the operating system synchronize the file's changes to storage.

#### file-raw-device-direction

```scheme def
(def (file-raw-device-direction (flags : :fixnum))
  => :fixnum)
```

Translate the access mode bits of the open flags into the device's input and
output directions.

#### open-file-device

```scheme def
(def (open-file-device (path  : :string)
                       (flags : :fixnum)
                       (mode  : :fixnum)
                       noatime: (noatime? : :boolean := #t))
  => FileDevice)
```

Open the path with the supplied flags and mode and wrap its descriptor as a file
device.

#### same-file-mount?

```scheme def
(def (same-file-mount? (first : :string) (second : :string))
  => :boolean)
```

Compare mount instances, including bind mounts on the same device. Callers
traversing physical directories should skip symbolic links.

#### same-mount-syscall

```scheme def
(def-C-lambda same-mount-syscall (nonnull-UTF-8-string nonnull-UTF-8-string) int)
(def (same-mount-syscall %nonnull-UTF-8-string %nonnull-UTF-8-string) => :integer)
```

Compare the mount instances of two paths, distinguishing separate bind mounts on
the same device. This is the low-level binding behind `same-file-mount?`, which
raises an OS error instead of returning a negative code. It returns 1 when
both paths are on the same mount, 0 when they are not, and a negative errno on
failure.

On Linux it calls `statx` with `STATX_MNT_ID` on each path, without following
a final symbolic link, and compares the mount IDs. It returns `-ENOTSUP` when
the system headers or the kernel do not provide the mount ID. On macOS and the
BSDs it calls `statfs` (`statvfs` on NetBSD) and compares the mount point
names; there a final symbolic link is followed. Other platforms always return
`-ENOTSUP`.

```scheme
(same-mount-syscall "/" "/")              ; => 1
(same-mount-syscall "/" "/proc")          ; => 0, on Linux
(same-mount-syscall "/nonexistent" "/")   ; => -2, ENOENT
```

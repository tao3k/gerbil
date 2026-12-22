# File endpoints

File readers, writers and bidirectional endpoints expose the same byte
operations as other streams. Select the access and creation flags before
opening a file and close the endpoint when finished.

Decide whether the caller needs random access or a sequential stream. A
routine that copies data can accept a plain reader, while one that revisits a
header also needs to seek.

```scheme
(import :std/io/file)
```

## Exports

| Binding | Description |
| --- | --- |
| [`FileIO`](#fileio) | Access seekable file devices. |
| [`InputFileIO`](#inputfileio) | Access seekable file devices. |
| [`InputOutputFileIO`](#inputoutputfileio) | Access seekable file devices. |
| [`OutputFileIO`](#outputfileio) | Access seekable file devices. |
| [`default-file-reader-flags`](#default-file-reader-flags) | Inspect file flags. |
| [`default-file-writer-flags`](#default-file-writer-flags) | Inspect file flags. |
| [`call-with-file-reader`](#call-with-file-reader) | Read within a file's lifetime. |
| [`call-with-file-reader/lock`](#call-with-file-readerlock) | Read within a file's lifetime. |
| [`call-with-file-writer`](#call-with-file-writer) | Write within a file's lifetime. |
| [`call-with-file-writer/lock`](#call-with-file-writerlock) | Write within a file's lifetime. |
| [`open-file-reader`](#open-file-reader) | Open a file for reading. |
| [`open-file-reader/lock`](#open-file-readerlock) | Open a file for reading. |
| [`open-file-writer`](#open-file-writer) | Open a file for writing. |
| [`open-file-writer/lock`](#open-file-writerlock) | Open a file for writing. |
| [`open-input-file-io`](#open-input-file-io) | Open a seekable file. |
| [`open-input-file-io/lock`](#open-input-file-iolock) | Open a seekable file. |
| [`open-input-output-file-io`](#open-input-output-file-io) | Open a seekable file. |
| [`open-input-output-file-io/lock`](#open-input-output-file-iolock) | Open a seekable file. |
| [`open-output-file-io`](#open-output-file-io) | Open a seekable file. |
| [`open-output-file-io/lock`](#open-output-file-iolock) | Open a seekable file. |

See also [Standard I/O](../io.md).

## Reference

### Types and templates

#### FileIO

```scheme def
(defstruct FileIO
  ((dev :- FileDevice))
  transparent:  #f)
```

See [`FileIO`](../io.md#fileio) in the Standard I/O reference.

#### InputFileIO

```scheme def
(defclass (InputFileIO FileIO) ())
```

See [`InputFileIO`](../io.md#fileio) in the Standard I/O reference.

#### InputOutputFileIO

```scheme def
(defclass (InputOutputFileIO InputFileIO OutputFileIO) ())
```

See [`InputOutputFileIO`](../io.md#fileio) in the Standard I/O reference.

#### OutputFileIO

```scheme def
(defclass (OutputFileIO FileIO) ())
```

See [`OutputFileIO`](../io.md#fileio) in the Standard I/O reference.

### Constants

#### default-file-reader-flags

See [`default-file-reader-flags`](../io.md#default-file-reader-flags) in the Standard I/O reference.

#### default-file-writer-flags

See [`default-file-writer-flags`](../io.md#default-file-reader-flags) in the Standard I/O reference.

### Procedures

#### call-with-file-reader

```scheme def
(def {R} (call-with-file-reader (path : :string)
                                (proc : (Fn (Reader) R))
                                flags: (flags : :fixnum := default-file-reader-flags))
  => R)
```

See [`call-with-file-reader`](../io.md#call-with-file-reader) in the Standard I/O reference.

#### call-with-file-reader/lock

```scheme def
(def {R} (call-with-file-reader/lock (path  : :string)
                                     (proc  : (Fn (Reader) R))
                                     (timeo : :t := !NoTimeout)
                                     op:    (op    : :fixnum := LOCK_SH)
                                     flags: (flags : :fixnum := default-file-reader-flags))
  => R)
```

See [`call-with-file-reader/lock`](../io.md#call-with-file-reader) in the Standard I/O reference.

#### call-with-file-writer

```scheme def
(def {R} (call-with-file-writer (path : :string)
                                (proc : (Fn (Writer) R))
                                flags: (flags : :fixnum := default-file-writer-flags)
                                mode:  (mode  : :fixnum := #o644))
  => R)
```

See [`call-with-file-writer`](../io.md#call-with-file-writer) in the Standard I/O reference.

#### call-with-file-writer/lock

```scheme def
(def {R} (call-with-file-writer/lock (path  : :string)
                                     (proc  : (Fn (Writer) R))
                                     (timeo : :t := !NoTimeout)
                                     op:    (op    : :fixnum := LOCK_EX)
                                     flags: (flags : :fixnum := default-file-writer-flags)
                                     mode:  (mode  : :fixnum := #o644))
  => R)
```

See [`call-with-file-writer/lock`](../io.md#call-with-file-writer) in the Standard I/O reference.

#### open-file-reader

```scheme def
(def (open-file-reader (path : :string)
                       flags: (flags : :fixnum := default-file-reader-flags))
  => Reader)
```

See [`open-file-reader`](../io.md#open-file-reader) in the Standard I/O reference.

#### open-file-reader/lock

```scheme def
(def (open-file-reader/lock (path  : :string)
                            (timeo : :t := !NoTimeout)
                            op:    (op    : :fixnum := LOCK_SH)
                            flags: (flags : :fixnum := default-file-reader-flags))
  => Reader)
```

See [`open-file-reader/lock`](../io.md#open-file-reader) in the Standard I/O reference.

#### open-file-writer

```scheme def
(def (open-file-writer (path : :string)
                       flags: (flags : :fixnum := default-file-writer-flags)
                       mode:  (mode  : :fixnum := #o644))
  => Writer)
```

See [`open-file-writer`](../io.md#open-file-writer) in the Standard I/O reference.

#### open-file-writer/lock

```scheme def
(def (open-file-writer/lock (path  : :string)
                            (timeo : :t := !NoTimeout)
                            op:    (op    : :fixnum := LOCK_EX)
                            flags: (flags : :fixnum := default-file-writer-flags)
                            mode:  (mode  : :fixnum := #o644))
  => Writer)
```

See [`open-file-writer/lock`](../io.md#open-file-writer) in the Standard I/O reference.

#### open-input-file-io

```scheme def
(def (open-input-file-io (path  : :string)
                         (flags : :fixnum)
                         (mode  : :fixnum))
  => InputFileIO)
```

See [`open-input-file-io`](../io.md#open-input-file-io) in the Standard I/O reference.

#### open-input-file-io/lock

```scheme def
(def (open-input-file-io/lock (path  : :string)
                              (flags : :fixnum)
                              (mode  : :fixnum)
                              (timeo : :t := !NoTimeout)
                              op: (op : :fixnum := LOCK_SH))
  => InputFileIO)
```

See [`open-input-file-io/lock`](../io.md#open-input-file-io) in the Standard I/O reference.

#### open-input-output-file-io

```scheme def
(def (open-input-output-file-io (path  : :string)
                                (flags : :fixnum)
                                (mode  : :fixnum))
  => InputOutputFileIO)
```

See [`open-input-output-file-io`](../io.md#open-input-file-io) in the Standard I/O reference.

#### open-input-output-file-io/lock

```scheme def
(def (open-input-output-file-io/lock (path  : :string)
                                     (flags : :fixnum)
                                     (mode  : :fixnum)
                                     (timeo : :t := !NoTimeout)
                                     op: (op : :fixnum := LOCK_EX))
  => InputOutputFileIO)
```

See [`open-input-output-file-io/lock`](../io.md#open-input-file-io) in the Standard I/O reference.

#### open-output-file-io

```scheme def
(def (open-output-file-io (path  : :string)
                          (flags : :fixnum)
                          (mode  : :fixnum))
  => OutputFileIO)
```

See [`open-output-file-io`](../io.md#open-input-file-io) in the Standard I/O reference.

#### open-output-file-io/lock

```scheme def
(def (open-output-file-io/lock (path  : :string)
                               (flags : :fixnum)
                               (mode  : :fixnum)
                               (timeo : :t := !NoTimeout)
                               op: (op : :fixnum := LOCK_EX))
  => OutputFileIO)
```

See [`open-output-file-io/lock`](../io.md#open-input-file-io) in the Standard I/O reference.

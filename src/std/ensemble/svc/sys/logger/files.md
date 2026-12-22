# Logger file access

## Overview

`:std/ensemble/svc/sys/logger/files` is the Logger service's internal file capability.
The standard file sink delegates logging and lifecycle to `:std/log/rotate` and
adds inventory and finite file snapshots. It does not add a logging worker.

A snapshot gives a download a definite end even when the application keeps
writing. For an ongoing feed of new records, use the [streaming
service](stream.md).

```scheme
(import :std/ensemble/svc/sys/logger/files)
```

### Snapshot and compression ordering

Inventory includes the configured basename and archive names with its `~` prefix.
Only regular files are listed. Opens reject paths outside that name family and
symlinks. Files disappearing during enumeration are skipped; other IO errors
propagate. A name disappearing before open is a normal stale-inventory failure.

The gzip callback marks its output path before invoking gzip and clears the marker
only after successful completion. Inventory omits the pending output. Opening checks
the marker after opening the descriptor and before capturing its length. Rotation
uses unique archive names, so an opened gzip output is either still marked pending
or already complete. No sink lock or wait for compression is needed. Failed gzip
output remains excluded for this sink's lifetime; files inherited at startup are
ordinary on-disk archives, without a claim that a previous process completed them.

The Reader is pinned to the opened inode and delimited to its captured size. Rename,
unlink, and later active-file appends cannot change that byte range under the rotating
sink's append-and-rename behavior. External truncation or rewriting of managed files
is outside that guarantee. Bytes still buffered by the writer are not included.

## Exports

| Binding | Purpose |
| --- | --- |
| [`LogFiles`](#logfiles) | List and open log files. |
| [`LogSource`](#logsource) | Describe a source of log data. |
| [`ActiveLogFile`](#following-a-file), [`new-application-log-files`](#following-a-file), [`follow-log-file!`](#following-a-file) | Track a live file and follow newly written records. |
| [`new-logger-file-sink`](#new-logger-file-sink) | Create a rotating file sink. |

## Reference

### Types and templates

#### LogFiles

```scheme def
(interface LogFiles
  (list-logs) => List
  (open-log (name : :string)) => LogSource)
```

| Method | Result | Ownership |
| --- | --- | --- |
| `list-logs()` | list of public `LogFile` records | Metadata observation in filename order. |
| `open-log(name : :string)` | `ActiveLogFile`, `new-application-log-files`, `follow-log-file!` | [Following a file](#following-a-file) |
| `LogSource` | Caller owns and must close the returned Reader or transfer it to `serve-data!`. |

`LogFiles` is independent of LogSink. Casting a non-file sink to it fails normally;
the service converts request errors to actor replies. The standard file sink also
implements Logger and LogSink separately so all three views are available.

#### LogSource

```scheme def
(defclass LogSource
  ((reader      :  Reader)
   (size        :  :integer)
   (compression :~ (one-of none gzip)))
  final: #t)
```

Internal record containing `reader : Reader`, captured `size : :integer`, and
`compression` (`none` or `gzip`). The Reader exposes original file bytes. This live
resource is not serializable and never appears in an actor reply.

#### Following a file

```scheme def
(interface ActiveLogFile
  (active-path (name : :string)) => :string)
(def (follow-log-file! (path   : :string)
                       (lines  : :fixnum)
                       (writer : BufferedWriter)
                       (cancel : Channel))
  => :void)
(def (new-application-log-files (directory : :string)
                                (file      : :string))
  => LogFiles)
```

`new-application-log-files(directory, basename)` exposes files written by a
separate worker. Register the view with `call-with-application-log-files`.
The worker owns writing, rotation and retention. Use completed archives or
plain rotated files when the compressor runs in another process.

`ActiveLogFile.active-path(name)` accepts the configured active filename.
`follow-log-file!(path, lines, writer, cancel)` seeks backward from EOF
to the requested starting line. A zero count waits for new bytes. While
idle it checks the directory entry every quarter second, drains the old file
through rotation and resumes at the beginning of the replacement. Closing
the cancellation channel wakes an idle follower. The caller owns the writer.

### Procedures

#### new-logger-file-sink

```scheme def
(def (new-logger-file-sink (name    : :string)
                           (options : LogFileConfig)
                           (events  : Channel))
  => LogSink)
```

`new-logger-file-sink` takes a string sink name,
`LogFileConfig`, and its caller-owned lifecycle Channel. Paths are expanded during
construction, which the service performs in its own working directory. The returned
sink is unstarted. The system logger starts/stops it through normal ordered dispatch;
file access remains available after the sink has stopped.

# Rotating log files

## Overview

A rotating sink writes to a file and manages a backlog of earlier
files. Create the sink and [register it](system.md#add-system-sink)
to start delivery.

Size limits determine when to start a new file. The backlog determines how
much history remains after several rotations. Consider both when estimating
how long diagnostics from a busy service will remain available.

```scheme
(import :std/log/rotate)
```

### Choosing file limits

```scheme
(def options
  (LogRotateOpt name: "/service/files" file: "service.log"
                size: 1048576 backlog: 8388608))
(def files (new-log-rotate-sink options))
(LogRotateOpt-size options)   ; => 1048576
```

This constructs a sink without registering it. Configure the output
directory before constructing the options.

## Exports

| Binding | Purpose |
| --- | --- |
| [`LogRotateOpt`](#logrotateopt) | Configure a rotating destination. |
| [`new-log-rotate-sink`](#new-log-rotate-sink) | Build a sink. |

## Reference

### Types and templates

#### LogRotateOpt

```scheme def
(defclass LogRotateOpt
  ((name            : :string    := "/system/log/rotate")
   (level           : :fixnum    := INFO)
   (dir             : :string    := (log-directory)) ; log directory
   (file            : :string    := "gerbil.log")    ; log base file name
   (size            : :integer   := (expt 2 22))     ; log file size rotation trigger
   (backlog         : :integer   := (expt 2 24))     ; aggregate backlog size
   (flush           : :flonum    := 0.1)             ; log flush interval, seconds
   (compress        : (Fn (:string) :string) := compress-gzip)   ; file compressor procedure lambda (path) => path
   (compress-suffix : :string    := ".gz")           ; compressor output suffix; empty for identity
   (write           : :procedure := format-log-line) ; record write procedure: lambda (BufferedWriter Record) => :fixnum
   (accept          : :procedure := accept-all)      ; record filter procedure: lambda (Record) => :boolean
   )
  final: #t)
```

The default name is `/system/log/rotate` and the default level is
`INFO`. Set `dir:` and `file:` for the destination, initially the
[log directory](interface.md#log-directory) and `gerbil.log`.

`size:` sets the rotation threshold (4 MiB), `backlog:` the aggregate
backlog budget (16 MiB), and `flush:` the flush interval (0.1 seconds).
`compress:` maps a path to the resulting path and `compress-suffix:`
defaults to `".gz"`. Use `identity` with an empty suffix to leave files
uncompressed. `accept:` filters records. `write:` receives a buffered
writer and record and must return the number of bytes written.

### Implemented interfaces

The rotating sink implements [`LogSink`](interface.md#logsink),
which extends [`Logger`](interface.md#logger) with `start!` and `stop!`
for managing the destination.

### Procedures

#### new-log-rotate-sink

```scheme def
(def (new-log-rotate-sink (opt : LogRotateOpt := (LogRotateOpt))
                         events: (events :? Channel := #f))
  => LogSink)
```

The optional channel receives rotation notifications. The sink starts when the logging system processes its registration.

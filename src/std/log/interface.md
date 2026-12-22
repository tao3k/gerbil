# Logging interfaces

## Overview

A `Logger` accepts structured records. A `LogSink` adds lifecycle
methods so that the system logger can manage destinations.

A source can send the same record to several destinations. A console sink
might render it as a line of text, while a test sink can keep the fields
intact for assertions.

```scheme
(import :std/log/interface)
```

### Selecting the output directory

```scheme
(def here (parameterize ((current-log-directory "/tmp/example"))
            (log-directory)))
here   ; => "/tmp/example"
```

Construct the [rotation options](rotate.md) inside the dynamic extent
to capture the selected directory.

## Exports

| Binding | Purpose |
| --- | --- |
| [`BasicLogger`](#basiclogger) | Reuse name and threshold handling. |
| [`Logger`](#logger) | Accept a record. |
| [`LogSink`](#logsink) | Start and stop a destination. |
| [`Record`](#record) | Carry an event. |
| [`current-log-directory`](#current-log-directory) | Override the directory. |
| [`log-directory`](#log-directory) | Resolve the directory. |

## Reference

### Types and templates

#### BasicLogger

```scheme def
(defstruct BasicLogger
  ((name  :- :string)
   (level :- :fixnum)))
```

```scheme def
(BasicLogger name level)
```

Base structure implementing the three name and level methods. Supply the record handler in a derived type.

#### Logger

```scheme def
(interface Logger
  (name) => :string
  (level) => :fixnum
  (set-level! (level : :fixnum)) => :void
  (log (obj : Record)) => :void)
```

Use `name` for registration and `level` for filtering. `set-level!` updates the threshold. `log` accepts one record.

#### LogSink

```scheme def
(interface (LogSink Logger)
  (start!)
  (stop!))
```

The dispatch thread calls `start!` before sending records and `stop!` after removing the sink. Implement `log` to deliver each record.

#### Record

```scheme def
(defstruct Record
  ((ts     : CoarseTime)
   (level  : :fixnum)
   (source : :string)
   (msg    : :string)
   (data   : PureAList))
  final: #t)
```

```scheme def
(Record ts level source msg data)
```

The timestamp is a `CoarseTime`, the level a fixnum, the source and message strings and the structured fields a `PureAList`. Treat the record as shared once submitted.

### Procedures

#### current-log-directory

```scheme def
(def current-log-directory (make-parameter #f))
```

Parameter initially `#f`. Use `parameterize` with a string to override the directory in the dynamic extent.

#### log-directory

```scheme def
(def (log-directory)
  => :string)
```

Return the parameter when set. Otherwise expand `"log"` relative to `(gerbil-path)`.

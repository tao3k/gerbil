# Logger service interface

These contracts describe log files, matches, searches and downloads. A
search cursor lets a caller retrieve results in batches.

Choose a file snapshot for a finite download, a search cursor for a sequence
of matching records, or a live stream for events that have yet to occur.

```scheme
(import :std/ensemble/svc/sys/logger/interface)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`LogDownload`](#logdownload) | Describe a ticket for downloading a log file. |
| [`LogFile`](#logfile) | Report metadata for a log file. |
| [`LogFileConfig`](#logfileconfig) | Paths are relative to the service's working directory. |
| [`Logger`](#logger) | Browse, download, search and follow Server logs. |
| [`LoggerConfig`](#loggerconfig) | Configure the logging service and its sinks. |
| [`LoggerSinkConfig`](#loggersinkconfig) | Kind selects a factory supplied locally by the Server, not remotely loaded code. |
| [`LoggerSinkStatus`](#loggersinkstatus) | Reports a sink's level, whether it is required and its current operational state. |
| [`LoggerStatus`](#loggerstatus) | Combines the service state with the status of each configured sink. |
| [`LogMatch`](#logmatch) | Identifies a matching log line by file name and one-based line number, together with its text. |
| [`LogSearchConfig`](#logsearchconfig) | Bound log searches and their lifetimes. |
| [`LogSearchCursor`](#logsearchcursor) | Holds the remote handle and token needed to continue or close a search. |
| [`LogSearchPage`](#logsearchpage) | Pairs a batch of matches with an optional cursor for subsequent pages. |
| [`LogStreamConfig`](#logstreamconfig) | Limit live subscriptions and their buffers. |
| [`actor:/sys/logger`](#actorsyslogger) | Constant `"/sys/logger/v0"` |
| [`proto:/sys/logger`](#protosyslogger) | Constant `"/sys/logger/v0"` |
| [`sink:/system/log/rotate`](#sinksystemlogrotate) | Constant `"/system/log/rotate"` |
| [`log-source-levels?`](#log-source-levels) | Validate per-source log levels. |
| [`positive-ttl?`](#positive-ttl) | Check for a positive lifetime in seconds. |
| [`search-limit?`](#search-limit) | Check for a nonnegative search limit. |

See also [Logger service](../logger.md).

## Reference

### Types and templates

#### LogDownload

```scheme def
(defclass LogDownload
  ((name        :  :string)
   (size        :~ uint? :- :integer)
   (compression :~ (one-of none gzip))
   (transfer    :  DataTransfer))
  final: #t)
```

See [`LogDownload`](../logger.md#logdownload) in the Logger service reference.

#### LogFile

```scheme def
(defclass LogFile
  ((name        :  :string)
   (size        :~ uint? :- :integer)
   (modified    :  :real)
   (active      :  :boolean)
   (compression :~ (one-of none gzip)))
  final: #t)
```

See [`LogFile`](../logger.md#logfile) in the Logger service reference.

#### LogFileConfig

```scheme def
(defclass LogFileConfig
  ((directory   :  :string := "log")
   (file        :  :string := "gerbil.log")
   (level       :  :fixnum := INFO)
   (size        :~ uint?                 :- :integer := (expt 2 22))
   (backlog     :~ uint?                 :- :integer := (expt 2 24))
   (flush       :~ positive-finite-real? :- :real := .1)
   (compression :~ (one-of gzip none) := 'gzip))
  final: #t)
```

Paths are relative to the service's working directory. Runtime compressor
and writer procedures belong to the sink factory, never to persisted
configuration.

See [`LogFileConfig`](../logger.md#logfileconfig) in the Logger service reference.

#### Logger

```scheme def
(interface Logger
  (stream (name : :string)
          (level : :fixnum)
          (sources : (AList :string :fixnum) := []))
  => DataTransfer
  (status)
  => LoggerStatus
  (list-logs (sink : :string := sink:/system/log/rotate))
  => List
  (get-log (name : :string)
           (sink : :string := sink:/system/log/rotate))
  => LogDownload
  (follow-log (name : :string)
              (lines :~ search-limit? :- :fixnum := 20)
              (sink : :string := sink:/system/log/rotate))
  => DataTransfer
  (search-logs (pattern : :string)
               (sink : :string := sink:/system/log/rotate))
  => LogSearchPage
  (search-next (cursor : LogSearchCursor))
  => LogSearchPage
  (close-search! (cursor : LogSearchCursor))
  => :void
  (level)
  => :fixnum
  (set-level! (level : :fixnum))
  => :void
  (sources)
  => List
  (set-source-level! (name : :string) (level : :fixnum))
  => :void
  (sinks)
  => List
  (set-sink-level! (name : :string) (level : :fixnum))
  => :void
  (attach-sink! (config : LoggerSinkConfig))
  => :void
  (remove-sink! (name : :string))
  => :void)
```

See [`Logger`](../logger.md#logger) in the Logger service reference.

#### LoggerConfig

```scheme def
(defclass LoggerConfig
  ((level        :  :fixnum := INFO)
   (file         :  LogFileConfig := (LogFileConfig))
   (sinks        :  (List LoggerSinkConfig) := [])
   (download-ttl :~ positive-ttl? :- :fixnum := 300)
   (search       :  LogSearchConfig := (LogSearchConfig))
   (stream       :  LogStreamConfig := (LogStreamConfig)))
  final: #t)
```

See [`LoggerConfig`](../logger.md#loggerconfig) in the Logger service reference.

#### LoggerSinkConfig

```scheme def
(defclass LoggerSinkConfig
  ((name     : :string)
   (kind     : :symbol := 'rotate)
   (options  : :t := (LogFileConfig))
   (required : :boolean := #f))
  final: #t)
```

See [`LoggerSinkConfig`](../logger.md#loggersinkconfig) in the Logger service reference.

#### LoggerSinkStatus

```scheme def
(defclass LoggerSinkStatus
  ((name      :  :string)
   (level     :  :fixnum)
   (required  :  :boolean)
   (state     :~ (one-of starting running failed))
   (exception :? :string := #f))
  final: #t)
```

Reports a sink's level, whether it is required and its current operational state.

#### LoggerStatus

```scheme def
(defclass LoggerStatus
  ((state :~ (one-of starting running failed))
   (sinks :  (List LoggerSinkStatus)))
  final: #t)
```

Combines the service state with the status of each configured sink.

#### LogMatch

```scheme def
(defclass LogMatch
  ((name :  :string)
   (line :~ positive-integer? :- :integer)
   (text :  :string))
  final: #t)
```

Identifies a matching log line by file name and one-based line number, together
with its text.

#### LogSearchConfig

```scheme def
(defclass LogSearchConfig
  ((ttl           :~ positive-ttl? :- :fixnum := 300)
   (page-matches  :~ search-limit? :- :fixnum := 100)
   (page-chars    :~ search-limit? :- :fixnum := 16384)
   (scan-chars    :~ search-limit? :- :fixnum := 1048576)
   (max-files     :~ search-limit? :- :fixnum := 64)
   (max-searches  :~ search-limit? :- :fixnum := 8))
  final: #t)
```

See [`LogSearchConfig`](../logger.md#logsearchconfig) in the Logger service reference.

#### LogSearchCursor

```scheme def
(defclass LogSearchCursor
  ((peer  : Handle)
   (token : Token))
  final: #t)
```

Holds the remote handle and token needed to continue or close a search.

#### LogSearchPage

```scheme def
(defclass LogSearchPage
  ((matches :  (List LogMatch))
   (cursor  :? LogSearchCursor := #f))
  final: #t)
```

Pairs a batch of matches with an optional cursor for subsequent pages.

#### LogStreamConfig

```scheme def
(defclass LogStreamConfig
  ((ttl         :~ positive-ttl? :- :fixnum := 300)
   (buffer      :~ positive-ttl? :- :fixnum := 256)
   (max-streams :~ positive-ttl? :- :fixnum := 16))
  final: #t)
```

See [`LogStreamConfig`](../logger.md#logstreamconfig) in the Logger service reference.

### Constants

#### actor:/sys/logger

```scheme def
(def actor:/sys/logger "/sys/logger/v0")
```

Registered actor name for the `logger` service.

#### proto:/sys/logger

```scheme def
(def proto:/sys/logger "/sys/logger/v0")
```

Protocol identifier used for requests to the `logger` service.

#### sink:/system/log/rotate

```scheme def
(def sink:/system/log/rotate "/system/log/rotate")
```

Name of the primary rotating log sink.

### Macros

#### log-source-levels?

```scheme def
(log-source-levels? value)
```

See [`log-source-levels?`](../logger.md#log-source-levels) in the Logger service reference.

#### positive-ttl?

```scheme def
(positive-ttl? value)
```

See [`positive-ttl?`](../logger.md#positive-ttl) in the Logger service reference.

#### search-limit?

```scheme def
(search-limit? value)
```

See [`search-limit?`](../logger.md#search-limit) in the Logger service reference.

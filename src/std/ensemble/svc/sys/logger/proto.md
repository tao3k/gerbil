# Logger service messages

The Logger actor receives these messages for configuration and file
operations. A stream of log records travels separately from the control
requests.

A configuration change can complete in one request. A search needs a way to
ask for the next page, and a live feed needs a stream. The protocol reflects
those different lifetimes.

```scheme
(import :std/ensemble/svc/sys/logger/proto)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`!AttachSink`](#attachsink) | Ask the service to attach the logging destination. |
| [`!FollowLog`](#followlog) | Ask the service to send recent lines and then follow new output for the named log. |
| [`!GetLevel`](#getlevel) | Request the current logging threshold. |
| [`!GetLog`](#getlog) | Ask the service to provide access to the named log from the selected sink. |
| [`!GetSinks`](#getsinks) | Request a list of its configured sinks. |
| [`!GetSources`](#getsources) | Request a list of its known log sources. |
| [`!ListLogs`](#listlogs) | Request a list of available log files. |
| [`!RemoveSink`](#removesink) | Ask the service to detach the named sink. |
| [`!SearchClose`](#searchclose) | Ask the service to release the remote search cursor. |
| [`!SearchLogs`](#searchlogs) | Ask the service to start a search for the pattern in the selected sink. |
| [`!SearchNext`](#searchnext) | Request the next page for the current search. |
| [`!SetLevel`](#setlevel) | Ask the service to change the overall logging threshold. |
| [`!SetSinkLevel`](#setsinklevel) | Ask the service to change the threshold for one sink. |
| [`!SetSourceLevel`](#setsourcelevel) | Ask the service to change the threshold for one source. |
| [`!Stream`](#stream) | Ask the service to stream live records matching the requested level and source settings. |

See also [Logger service](../logger.md).

## Reference

### Types and templates

#### !AttachSink

```scheme def
(defclass !AttachSink
  ((config : LoggerSinkConfig))
  final: #t)
```

Requests that the service attach the specified logging destination.

#### !FollowLog

```scheme def
(defclass !FollowLog
  ((name  :  :string)
   (lines :~ search-limit? :- :fixnum)
   (sink  :  :string))
  final: #t)
```

Requests that the service send recent lines and then follow new output for the
named log.

#### !GetLevel

```scheme def
(defclass !GetLevel () final: #t)
```

Requests that the service return the current logging threshold.

#### !GetLog

```scheme def
(defclass !GetLog
  ((name : :string)
   (sink : :string))
  final: #t)
```

Requests that the service provide access to the named log from the selected sink.

#### !GetSinks

```scheme def
(defclass !GetSinks () final: #t)
```

Requests that the service list its configured sinks.

#### !GetSources

```scheme def
(defclass !GetSources () final: #t)
```

Requests that the service list its known log sources.

#### !ListLogs

```scheme def
(defclass !ListLogs
  ((sink : :string))
  final: #t)
```

Requests that the service list available log files.

#### !RemoveSink

```scheme def
(defclass !RemoveSink
  ((name : :string))
  final: #t)
```

Requests that the service detach the named sink.

#### !SearchClose

```scheme def
(defclass !SearchClose () final: #t)
```

Requests that the service release the remote search cursor.

#### !SearchLogs

```scheme def
(defclass !SearchLogs
  ((pattern : :string)
   (sink    : :string))
  final: #t)
```

Requests that the service start a search for the pattern in the selected sink.

#### !SearchNext

```scheme def
(defclass !SearchNext () final: #t)
```

Requests that the service return the next page for the current search.

#### !SetLevel

```scheme def
(defclass !SetLevel
  ((level : :fixnum))
  final: #t)
```

Requests that the service change the overall logging threshold.

#### !SetSinkLevel

```scheme def
(defclass !SetSinkLevel
  ((name  : :string)
   (level : :fixnum))
  final: #t)
```

Requests that the service change the threshold for one sink.

#### !SetSourceLevel

```scheme def
(defclass !SetSourceLevel
  ((name  : :string)
   (level : :fixnum))
  final: #t)
```

Requests that the service change the threshold for one source.

#### !Stream

```scheme def
(defclass !Stream
  ((name    :  :string)
   (level   :  :fixnum)
   (sources :  (AList :string :fixnum)))
  final: #t)
```

Requests that the service stream live records matching the requested level and
source settings.

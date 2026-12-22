# Console logging

## Overview

These constructors return shared [log sinks](interface.md#logsink).
A sink writes each formatted record and flushes its writer.

For a command that writes JSON or tabular data to standard output, send
diagnostics to `stderr-log-sink`. A user can then pipe the result into another
command while still seeing the diagnostics.

```scheme
(import :std/log/console)
```

### Selecting a destination

```scheme
(import :std/log/interface)
(LogSink-name (stderr-log-sink))     ; => "/system/stderr"
```

[Register](system.md#add-system-sink) the sink once during application
setup. Standard error keeps log text separate from ordinary output.

## Exports

| Binding | Purpose |
| --- | --- |
| [`console-log-sink`](#console-log-sink) | Write to the console. |
| [`stderr-log-sink`](#stderr-log-sink) | Write to standard error. |

## Reference

### Implemented interfaces

Both console sinks implement [`LogSink`](interface.md#logsink),
which extends [`Logger`](interface.md#logger) with `start!` and `stop!`
for managing the destination.

### Procedures

#### console-log-sink

```scheme def
(def (console-log-sink) => LogSink)
```

Return the sink named `/system/console` for the console port. Its initial threshold is the configured default.

#### stderr-log-sink

```scheme def
(def (stderr-log-sink) => LogSink)
```

Return the sink named `/system/stderr`. It captures the default threshold on first construction.

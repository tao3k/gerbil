# System logging

## Overview

One thread dispatches records to registered sinks. Applications normally
import the controls through [`:std/log`](../log.md).

Register the destinations during startup, then let individual components log
through their own sources. This keeps file ownership and shutdown in one place
even when many threads produce records.

```scheme
(import :std/log/system)
```

### Observing registrations

```scheme
(import :std/log/console)
(add-system-sink! (stderr-log-sink))
(member "/system/stderr" (current-log-sinks))
(remove-system-sink! "/system/stderr")
```

Registration updates the name registry and queues work for the dispatch
thread. Seeing a name in the registry does not establish that the sink
has finished starting. Removal is also queued. Earlier records can still
be in flight when the call returns.

## Exports

| Binding | Purpose |
| --- | --- |
| [`SystemLogger`](#systemlogger) | Identify the process registry. |
| [`add-system-sink!`](#add-system-sink) | Register a destination. |
| [`current-log-sinks`](#current-log-sinks) | List destinations. |
| [`current-log-sources`](#current-log-sources) | List sources. |
| [`get-user-logger`](#get-user-logger) | Find or register a source. |
| [`remove-system-sink!`](#remove-system-sink) | Unregister by name. |
| [`set-sink-log-level!`](#set-sink-log-level) | Change a destination. |
| [`set-source-log-level!`](#set-source-log-level) | Change a named source. |
| [`set-system-log-level!`](#set-system-log-level) | Change the global threshold. |
| [`system-log-lovel`](#system-log-lovel) | Read the system threshold. |
| [`system-logger`](#system-logger) | Access the shared registry. |
| [`system-logger-thread`](#system-logger-thread) | Run the dispatch loop. |

## Reference

### Types and templates

#### SystemLogger

```scheme def
(defclass SystemLogger
  ((mx      :- :mutex)
   (thread  :- :thread)
   (level   :- :fixnum)
   (sources :- LoggerTable)
   (sinks   :- LogSinkTable))
  final: #t)
```

The system holds the dispatch thread, its level, the source and sink tables and their lock.

### Procedures

#### add-system-sink!

```scheme def
(def (add-system-sink! (sink : LogSink)))
```

Reserve the name and queue startup. A second registration under the same name is ignored. Dispatch begins after a successful start.

#### current-log-sinks

```scheme def
(def (current-log-sinks)
  => (List :string))
```

Return the currently registered sink names in unspecified order.

#### current-log-sources

```scheme def
(def (current-log-sources)
  => (List :string))
```

Return the registered source names in unspecified order.

#### get-user-logger

```scheme def
(def (get-user-logger (name : :string)
                      (new  : :procedure))
  => Logger)
```

Invoke `new` with the system thread only on a miss. Applications normally use [`get-logger`](user.md#get-logger).

#### remove-system-sink!

```scheme def
(def (remove-system-sink! (name : :string))
  => :void)
```

Queue removal and shutdown in order with the records. An unknown name has no effect.

#### set-sink-log-level!

```scheme def
(def (set-sink-log-level! (sink  : :string)
                          (level : :fixnum)))
```

Change the named sink’s threshold. An unknown name raises a `ContextError`.

#### set-source-log-level!

```scheme def
(def (set-source-log-level! (source : :string)
                            (level  : :fixnum)))
```

Change the registered logger’s threshold. An unknown name raises a `ContextError`.

#### set-system-log-level!

```scheme def
(def (set-system-log-level! (level : :fixnum)))
```

Queue the new system threshold. Source and sink thresholds still apply.

#### system-log-lovel

```scheme def
(def (system-log-lovel)
  => :fixnum)
```

Return the registered system level. The spelling `lovel` is part of the current binding.

#### system-logger

```scheme def
(def (system-logger) => SystemLogger)
```

Initialize the registry and its thread on first use.

#### system-logger-thread

```scheme def
(def (system-logger-thread (sys :- SystemLogger)))
```

Internal entry point for the system-owned thread. Applications should use the registry controls.

# Logging

## Overview

A source produces records, the system logger dispatches them, and each
sink decides which records to write. Applications configure destinations
once. Libraries can define their own sources without choosing where the
records go.

Give libraries stable source names and leave the choice of sinks to the
application. This lets a service turn on diagnostics for one component without
changing how the rest of the process logs.

```scheme
(import :std/log)
```

### A named source and a destination

Run these forms in a fresh session. The source name lets an operator
enable detailed logging for one component. Import `:std/format` alongside
`:std/log` when using formatted calls in the interpreter.

```scheme
(import :std/format)

(set-default-log-levels! "info,/service/jobs:debug")
(add-system-sink! (stderr-log-sink))
(deflogger jobs name: "/service/jobs")

(jobs.info "job accepted" id: 17 queue: "ready")
(jobs.infof "accepted job %d" 17)
(jobs.level)     ; => 3
```

The first message carries structured fields. The second uses a
[format string](format.md). Source filtering happens before the logging
macro evaluates the message and fields. Keep work that must always run
outside the logging form.

### Why a message can be missing

In the example, the source admits `DEBUG` while the system and sink
admit only `INFO` and more severe records. All three thresholds must
admit a record. To see the debug records from this source, raise both
remaining thresholds.

```scheme
(set-system-log-level! DEBUG)
(set-sink-log-level! "/system/stderr" DEBUG)
(jobs.debug "inspecting queue" depth: 4)
```

Dispatch is asynchronous. A logging call can return while its record is
still queued. See [system logging](log/system.md) for the ordering of
registration, delivery and removal.

## Exports

| Binding | Use |
| --- | --- |
| [`deflogger`](log/user.md#deflogger), [`get-logger`](log/user.md#get-logger), [`decorate-logger`](log/user.md#decorate-logger) | Create or decorate a named source. |
| [`UserLogger`](log/user.md#userlogger), [`UserLoggerDecorator`](log/user.md#userloggerdecorator) | Source implementations. |
| [`default-logger` and the `log.` macros](log/default.md) | Log to the shared source named `user`. |
| [`CRITICAL`, `ERROR`, `WARN`, `INFO`, `DEBUG`, `VERBOSE`](log/level.md) | Choose a threshold. |
| [`string->log-level`](log/level.md#string-log-level), [`log-level->string`](log/level.md#log-level-string) | Convert between names and numbers. |
| [`parse-log-level-string`](log/level.md#parse-log-level-string), [`set-default-log-levels!`](log/level.md#set-default-log-levels), [`default-log-level`](log/level.md#default-log-level), [`user-log-level`](log/level.md#user-log-level) | Configure levels at startup. |
| [`console-log-sink`](log/console.md#console-log-sink), [`stderr-log-sink`](log/console.md#stderr-log-sink) | Write to a port. |
| [`LogRotateOpt`](log/rotate.md#logrotateopt), [`new-log-rotate-sink`](log/rotate.md#new-log-rotate-sink) | Write to rotating files. |
| [`current-log-directory`](log/interface.md#current-log-directory), [`log-directory`](log/interface.md#log-directory) | Choose the log directory. |
| [`add-system-sink!`](log/system.md#add-system-sink), [`remove-system-sink!`](log/system.md#remove-system-sink) | Register and unregister a sink. |
| [`set-system-log-level!`](log/system.md#set-system-log-level), [`set-source-log-level!`](log/system.md#set-source-log-level), [`set-sink-log-level!`](log/system.md#set-sink-log-level) | Adjust live thresholds. |
| [`current-log-sources`](log/system.md#current-log-sources), [`current-log-sinks`](log/system.md#current-log-sinks) | List registered names. |
| [`Record`](log/interface.md#record), [`Logger`](log/interface.md#logger), [`LogSink`](log/interface.md#logsink), [`BasicLogger`](log/interface.md#basiclogger) | Implement a new destination. |
| [`log-errors`](log/macros.md#log-errors), [`deflogger-macros`](log/macros.md#deflogger-macros), [`deflogr`](log/macros.md#deflogr), [`deflogf`](log/macros.md#deflogf) | Handle exceptions and define logging forms. |

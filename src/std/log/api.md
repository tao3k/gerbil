# Logging API

This façade groups log levels, named loggers, configuration and sinks. Use
`:std/log` for the application-facing import.

A library can define a named source without choosing where its output goes.
The program that loads it can route records to the console during development
and to rotating files in a service.

```scheme
(import :std/log/api)
```

## Exports

| Module | Re-exported bindings |
| --- | --- |
| [`:std/log/console`](console.md) | [`console-log-sink`](console.md#console-log-sink), [`stderr-log-sink`](console.md#stderr-log-sink) |
| [`:std/log/default`](default.md) | [`default-logger`](default.md#default-logger), `log.critical`, `log.criticalf`, `log.debug`, `log.debugf`, `log.error`, `log.errorf`, `log.info`, `log.infof` |
| [`:std/log/default`](default.md) | `log.verbose`, `log.verbosef`, `log.warn`, `log.warnf` |
| [`:std/log/interface`](interface.md) | [`BasicLogger`](interface.md#basiclogger), [`current-log-directory`](interface.md#current-log-directory), [`log-directory`](interface.md#log-directory), [`Logger`](interface.md#logger), [`LogSink`](interface.md#logsink), [`Record`](interface.md#record) |
| [`:std/log/level`](level.md) | [`CRITICAL`](level.md#critical), [`DEBUG`](level.md#debug), [`default-log-level`](level.md#default-log-level), [`ERROR`](level.md#error), [`INFO`](level.md#info), [`log-level->string`](level.md#log-level-string), [`parse-log-level-string`](level.md#parse-log-level-string), [`set-default-log-levels!`](level.md#set-default-log-levels), [`string->log-level`](level.md#string-log-level) |
| [`:std/log/level`](level.md) | [`user-log-level`](level.md#user-log-level), [`VERBOSE`](level.md#verbose), [`WARN`](level.md#warn) |
| [`:std/log/macros`](macros.md) | [`deflogf`](macros.md#deflogf), [`deflogger-macros`](macros.md#deflogger-macros), [`deflogr`](macros.md#deflogr), [`log-errors`](macros.md#log-errors) |
| [`:std/log/rotate`](rotate.md) | [`LogRotateOpt`](rotate.md#logrotateopt), [`new-log-rotate-sink`](rotate.md#new-log-rotate-sink) |
| [`:std/log/system`](system.md) | [`add-system-sink!`](system.md#add-system-sink), [`current-log-sinks`](system.md#current-log-sinks), [`current-log-sources`](system.md#current-log-sources), [`remove-system-sink!`](system.md#remove-system-sink), [`set-sink-log-level!`](system.md#set-sink-log-level), [`set-source-log-level!`](system.md#set-source-log-level), [`set-system-log-level!`](system.md#set-system-log-level) |
| [`:std/log/user`](user.md) | [`decorate-logger`](user.md#decorate-logger), [`deflogger`](user.md#deflogger), [`get-logger`](user.md#get-logger), [`UserLogger`](user.md#userlogger), [`UserLoggerDecorator`](user.md#userloggerdecorator) |

See also [Logging](../log.md).

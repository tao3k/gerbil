# Logger control messages

These internal messages carry log records and configuration changes to the
logging service. Application code writes through a logger.

A configuration update and an ordinary record both travel to the thread that
owns the sinks. This is the place to follow an update from the public logging
controls to the service that applies it.

```scheme
(import :std/log/proto)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`!STOP`](#stop) | Requests shutdown of the system logger using the supplied stop mode. |
| [`!SysLogMsg`](#syslogmsg) | Common message type for control operations sent to the system logger. |
| [`!UPDATE`](#update) | Groups changes to logger configuration that the logging thread applies. |
| [`!UPDATE:add-sink`](#updateadd-sink) | Requests registration of a destination for log records. |
| [`!UPDATE:add-source`](#updateadd-source) | Registers a logger as a source of records. |
| [`!UPDATE:remove-sink`](#updateremove-sink) | Identifies the sink to remove by name. |
| [`!UPDATE:set-system-level`](#updateset-system-level) | Requests a new system-wide logging threshold. |
| [`!STOP!`](#stop-mutator) | Message used to stop the logging service. |

See also [Logging](../log.md).

## Reference

### Types and templates

#### !STOP

```scheme def
(defstruct (!STOP !SysLogMsg) (how) final: #t)
```

Requests shutdown of the system logger using the supplied stop mode.

#### !SysLogMsg

```scheme def
(defstruct !SysLogMsg ())
```

Common message type for control operations sent to the system logger.

#### !UPDATE

```scheme def
(defstruct (!UPDATE !SysLogMsg) ())
```

Groups changes to logger configuration that the logging thread applies.

#### !UPDATE:add-sink

```scheme def
(defstruct (!UPDATE:add-sink !UPDATE)
  ((sink :- LogSink))
  final: #t)
```

Requests registration of a destination for log records.

#### !UPDATE:add-source

```scheme def
(defstruct (!UPDATE:add-source !UPDATE)
  ((source :- Logger))
  final: #t)
```

Registers a logger as a source of records.

#### !UPDATE:remove-sink

```scheme def
(defstruct (!UPDATE:remove-sink !UPDATE)
  ((name :- :string))
  final: #t)
```

Identifies the sink to remove by name.

#### !UPDATE:set-system-level

```scheme def
(defstruct (!UPDATE:set-system-level !UPDATE)
  ((level :- :fixnum))
  final: #t)
```

Requests a new system-wide logging threshold.

### Constants

#### !STOP! {#stop-mutator}

```scheme def
(def !STOP! (!STOP 'shutdown))
```

Message used to stop the logging service.

# Log levels

## Overview

Log levels are ordered by increasing verbosity. A threshold admits a
record when its numeric level is less than or equal to that threshold.

Pick a threshold for the information you need during normal operation. When
diagnosing a noisy subsystem, increase verbosity for that source alone so its
trace remains easy to follow.

```scheme
(import :std/log/level)
```

### Selecting sources at startup

```scheme
(set-default-log-levels! "warn,/app/*:info,/app/sql:debug")
(log-level->string (user-log-level "/app/sql"))    ; => "DEBUG"
(log-level->string (user-log-level "/app/http"))   ; => "INFO"
(log-level->string (user-log-level "/other"))      ; => "WARN"
```

An exact name takes precedence over a subsystem prefix. Prefixes end
in `/*`. The process reads `GERBIL_LOG_LEVEL` lazily on first use.
Set defaults before creating loggers. Once a logger exists, use the
[system controls](system.md) to adjust its level.

## Exports

| Binding | Purpose |
| --- | --- |
| [`CRITICAL`](#critical) | Level -1. |
| [`ERROR`](#error) | Level 0. |
| [`WARN`](#warn) | Level 1. |
| [`INFO`](#info) | Level 2. |
| [`DEBUG`](#debug) | Level 3. |
| [`VERBOSE`](#verbose) | Level 4. |
| [`default-log-level`](#default-log-level) | Read the configured default. |
| [`log-level->string`](#log-level-string) | Display a threshold. |
| [`parse-log-level-string`](#parse-log-level-string) | Read a configuration string. |
| [`set-default-log-levels!`](#set-default-log-levels) | Apply initial settings. |
| [`string->log-level`](#string-log-level) | Decode a name. |
| [`user-log-level`](#user-log-level) | Choose a source threshold. |

## Reference

### Constants

The initial threshold is `ERROR`. Raising it to `WARN` admits warnings
alongside `CRITICAL` and `ERROR` records.

#### CRITICAL

```scheme def
(def CRITICAL -1)
```

The least verbose threshold. It admits critical records only.

#### ERROR

```scheme def
(def ERROR 0)
```

Include errors and critical failures.

#### WARN

```scheme def
(def WARN 1)
```

Include warnings as well as errors and critical records.

#### INFO

```scheme def
(def INFO 2)
```

Include informational events.

#### DEBUG

```scheme def
(def DEBUG 3)
```

Include diagnostic records.

#### VERBOSE

```scheme def
(def VERBOSE 4)
```

Admit all six standard levels.

### Procedures

#### default-log-level

```scheme def
(def (default-log-level) => :fixnum)
```

Return the default threshold used when creating loggers.

#### log-level->string

```scheme def
(def (log-level->string (level : :fixnum)) => :string)
```

Return an uppercase name. Numbers outside the standard range use the nearest endpoint.

#### parse-log-level-string

```scheme def
(def (parse-log-level-string (str : :string))
  => (Values :fixnum List))
```

Return two values, the default threshold and an association list of source names and levels. The first field is the default. Each following comma-separated field has the form `source:level`.

#### set-default-log-levels!

```scheme def
(def (set-default-log-levels! (levels : :string))
  => :void)
```

Load environment settings first, then apply the given string. Existing source overrides persist unless replaced.

#### string->log-level

```scheme def
(def (string->log-level (str : :string)
                        (default VERBOSE : :fixnum))
  => :fixnum)
```

Accept a lowercase or uppercase level name. Return `default` for other strings, including mixed case.

#### user-log-level

```scheme def
(def (user-log-level (source : :string)) => :fixnum)
```

Look for an exact name, then a matching subsystem prefix, then use the default.

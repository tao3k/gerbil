# Optional library features

## Overview

Test the features of the installed standard library. Select optional
imports at expansion time with `cond-expand`. Use the boolean bindings
when deciding what to report at run time.

A binary built without SQLite can still offer other storage drivers. Put the
optional driver's import and the definitions that use it under the same
feature test so expansion never needs an unavailable module.

```scheme
(import :std/build-config)
```

### Selecting an optional driver

```scheme
(cond-expand
  (config-have-sqlite
   (import :std/db/sqlite)
   (def sqlite-available? #t))
  (else (def sqlite-available? #f)))
(eq? sqlite-available? config-enable-sqlite)   ; => #t
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`config-have-sqlite`](#config-have-sqlite), [`config-enable-sqlite`](#config-have-sqlite) | Detect the SQLite driver. |
| [`config-have-zlib`](#config-have-zlib), [`config-enable-zlib`](#config-have-zlib) | Detect compression support. |

## Reference

### Constants

#### config-have-sqlite

```scheme def
config-have-sqlite
config-enable-sqlite
```

The feature is present when the driver was enabled. The boolean is always defined. The JavaScript target also needs its SQLite implementation at run time.

#### config-have-zlib

```scheme def
config-have-zlib
config-enable-zlib
```

Guard imports of `:std/encoding/zlib` with `config-have-zlib`. The value of `config-enable-zlib` reports the same build choice.

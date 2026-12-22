# Deprecation notices

## Overview

Emit a warning on the current error port during expansion. Each form
obtains the name from the current expander context.

When a module moves, the old import can continue to serve existing clients
while pointing them to the new location. The warning appears when the client
expands, even if it never runs the affected code.

```scheme
(import :std/deprecation)
```

### Retiring an old module

Place `(module-deprecation-warning!)` at the top level of the old
module. Keep its forwarding imports and exports in place for as long
as the compatibility path is supported. A caller can then move to the
replacement independently.

## Exports

| Binding | Purpose |
| --- | --- |
| [`module-deprecation-warning!`](#module-deprecation-warning) | Announce a module retirement. |
| [`package-deprecation-warning!`](#package-deprecation-warning) | Announce a package retirement. |

## Reference

### Macros

#### module-deprecation-warning!

```scheme def
(module-deprecation-warning!)
```

Identify the current module as deprecated. Expansion continues after the warning.

#### package-deprecation-warning!

```scheme def
(package-deprecation-warning!)
```

Use the package wording for a package entry point. The message names the current context.

# Walking a format string

A `FormatFolder` processes literal segments and directives. Supplying a
different folder lets the same format string traversal serve validation and
output.

For example, a checker can visit the directives to find out which arguments a
format expects before any values are available. A writer can walk the same
string and emit literal text between substitutions.

```scheme
(import :std/format/format-string)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`FormatFolder`](#formatfolder) | Supply operations to fold literals and directives into an accumulator. |
| [`fold-format-string`](#fold-format-string) | Process format directives and return the accumulated result. |

See also [Formatting](../format.md).

## Reference

### Types and templates

#### FormatFolder

```scheme def
(defstruct FormatFolder
  ((fold-char   : :procedure)
   (fold-int    : :procedure)
   (fold-float  : :procedure)
   (fold-object : :procedure)
   (error!      : :procedure))
  final: #t)
```

Provides the actions that consume literal characters and directives while
threading an accumulator through the format string.

### Procedures

#### fold-format-string

```scheme def
(def (fold-format-string (folder : FormatFolder)
                         (fmt    : :string)
                         (iv     : :t)
                         (args   : List)))
```

Walk a format string in order, consuming arguments for directives and returning
the accumulated result.

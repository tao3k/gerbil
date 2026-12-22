# Formatting floating-point values

The numeric formatter selects the digits and layout for a floating-point
directive. Use `format` for a complete format string with literal text and
other arguments.

A column of measurements usually needs a consistent number of decimal places.
Scientific notation is useful when the same column spans several orders of
magnitude. Make that choice when rendering the values.

```scheme
(import :std/format/float)
```

## Exports

| Binding | Description |
| --- | --- |
| [`format-flonum`](#format-flonum) | Format a flonum according to a conversion directive. |

See also [Formatting](../format.md).

## Reference

### Procedures

#### format-flonum

```scheme def
(def (format-flonum (num : :flonum) flags width precision (conversion : :char))
  => :string)
```

Format a flonum as a string using the conversion character, field width, flags and
precision of a format directive.

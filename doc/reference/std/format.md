# Formatting

`:std/format` formats values to strings and ports, with directives that start with `%`, as in C's
`printf`. They are not the `~` of SRFI 48 any more: `(format "%a" 1)` is `"1"`, and `(format "~a" 1)`
is an error.

The reference is [src/std/format.md](https://git.cons.io/mighty-gerbils/gerbil/src/branch/master/src/std/format.md),
beside the source.

::: tip To use bindings from this module
(import :std/format)
:::

## format printf eprintf fprintf

```scheme
(format fmt arg ...)        -> string
(printf fmt arg ...)        ; to (current-output-port)
(eprintf fmt arg ...)       ; to (current-error-port)
(fprintf port fmt arg ...)
```

| | Writes |
|---|---|
| `%a` | as `display` does |
| `%s` | as `write` does |
| `%q` | the debug form |
| `%d` `%x` `%X` `%o` `%b` | an integer, in decimal, hexadecimal, octal or binary |
| `%f` `%e` `%g` | a real, in fixed point, with an exponent, or the shorter |
| `%%` | `%` |

Flags `- 0 + #` and space, a width and a `.precision` go between the `%` and the letter:
`(format "%05.1f" 3.14159)` is `"003.1"`. For a new line, write `\n` in the string.

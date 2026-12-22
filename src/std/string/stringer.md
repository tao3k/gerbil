# String representations

## Overview

Implement `Stringer` to provide a textual representation for a type.
Use `to-string` on arbitrary values when constructing text for display.

For example, a source location might display as `main.ss:42` in a diagnostic.
Defining that convention once on the location type lets loggers and
command-line tools use the same spelling.

```scheme
(import :std/string/stringer)
```

### A custom representation

```scheme
(import :std/interface :std/format)
(defstruct Point (x y))
(implement Stringer Point
  (to-string (lambda (p) (format "(%a,%a)" p.x p.y))))
(to-string (Point 3 4))   ; => "(3,4)"
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`Stringer`](#stringer) | Define the representation of a type. |
| [`to-string`](#to-string) | Convert an object to text. |

## Reference

### Types and templates

#### Stringer

```scheme def
(interface Stringer
  (to-string) => :string)
```

The implementation receives the object and must return a string. Strings, symbols, keywords and numbers have built-in implementations.

### Implemented interfaces

The module implements `Stringer` for strings, symbols, keywords and numbers.
A string is returned unchanged. Symbols and keywords use their names, and
numbers use `number->string`. The implementation on `:t` uses
`(format "%a" obj)` as a fallback. Define a method on a more specific
type to control its representation.

### Procedures

#### to-string

```scheme def
(def (to-string obj)
  => :string)
```

Dispatch through `Stringer`. Strings pass through unchanged. The fallback implementation formats an object with `%a`.

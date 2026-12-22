# Formatting environments

A formatting operation carries options and state through recursive calls.
Derived environments let a nested operation change individual options within
its own scope.

A nested printer may change how one field appears while still participating in
the traversal of the enclosing object. Derive its environment from the current
one so the surrounding printer can resume with its own settings.

```scheme
(import :std/format/env)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`FormatEnv`](#formatenv) | Pairs the current output options with the state needed while traversing an object graph. |
| [`FormatOpt`](#formatopt) | Selects how values, character names, cycles and repeated objects appear in the output. |
| [`ReaderEnv`](#readerenv) | Combines reader options and object reconstruction state for one read. |
| [`ReaderOpt`](#readeropt) | Controls which external representations the reader accepts and how it interprets them. |
| [`FORMAT-WRITE`](#format-write) | Constant `0` |
| [`FORMAT-DISPLAY`](#format-display) | Constant `1` |
| [`FORMAT-DEBUG`](#format-debug) | Constant `2` |
| [`FORMAT-NO-CYCLES`](#format-no-cycles) | Constant `0` |
| [`FORMAT-CHECK-CYCLES`](#format-check-cycles) | Constant `1` |
| [`FORMAT-ALLOW-CYCLES`](#format-allow-cycles) | Constant `2` |
| [`FORMAT-NO-COMPRESSION`](#format-no-compression) | Constant `0` |
| [`FORMAT-STD-COMPRESSION`](#format-std-compression) | Constant `1` |
| [`FORMAT-CHAR-SCHEME-NAMES`](#format-char-scheme-names) | Constant `0` |
| [`FORMAT-CHAR-STD-NAMES`](#format-char-std-names) | Constant `1` |
| [`integer-conversions`](#integer-conversions) | Look up prefixes, bases and letter case for integer directives. |
| [`@derive-format-env`](#derive-format-env) | Derive an output environment with the specified option changes for a nested write. |
| [`@derive-reader-env`](#derive-reader-env) | Derive a reader environment with local option overrides while retaining the read context. |
| [`@format-env`](#format-env) | Build a formatting environment for a write context with the specified overrides. |
| [`do-format-char-ascii-names`](#do-format-char-ascii-names) | Select the branch for the configured ASCII character naming convention. |
| [`do-format-compress`](#do-format-compress) | Select the branch for the configured sharing and compression policy. |
| [`do-format-cycles`](#do-format-cycles) | Dispatch on whether cycles are unchecked, detected or represented explicitly. |
| [`do-format-option`](#do-format-option) | Dispatch on a named option slot and report unsupported values at the supplied operation. |
| [`do-format-style`](#do-format-style) | Choose the write, display or debug branch according to the output style. |
| [`format-char-ascii-names?`](#format-char-ascii-names) | Produce a predicate for the supported ASCII character naming conventions. |
| [`format-compression?`](#format-compression) | Produce a predicate for the supported compression modes. |
| [`format-cycles?`](#format-cycles) | Produce a predicate for the supported policies on cyclic data. |
| [`format-style?`](#format-style) | Produce a predicate accepting the write, display and debug styles. |
| [`reader-serial-number?`](#reader-serial-number) | Produce a predicate for the reader's serial number policies. |
| [`current-format-opt`](#current-format-opt) | Dynamic override for output options. |
| [`format-context`](#format-context) | Create the write context, selecting object scanning and sharing behavior from the options. |
| [`format-options`](#format-options) | Return the supplied options, falling back to the dynamic setting and then the default options. |

See also [Formatting](../format.md).

## Reference

### Types and templates

#### FormatEnv

```scheme def
(defstruct FormatEnv
  ((opt  :- FormatOpt))
  final: #t)
```

Pairs the current output options with the state needed while traversing an object
graph.

#### FormatOpt

```scheme def
(defclass FormatOpt
  (
   (style            :- :fixnum)
   (cycles           :- :fixnum)
   (compress         :- :fixnum)
   (max-elements     :- :fixnum)
   (char-ascii-names :- :fixnum)
   (class-names      :- :boolean)
   (serials          :- :boolean)
   (allow-class?     :- :procedure)
   (vertical-slots   :- :boolean))
  constructor: :init!
  transparent: #t
  final: #t)
```

Selects how values, character names, cycles and repeated objects appear in the
output.

#### ReaderEnv

```scheme def
(defclass ReaderEnv
  ((ctx       :- ReadContext)
   (opt       :- ReaderOpt)
   (sharp     :- :vector))
  transparent: #f
  final: #t)
```

Combines reader options and object reconstruction state for one read.

#### ReaderOpt

```scheme def
(defclass ReaderOpt
  ((bracket    :- :symbol)              ; macro symbol for [] or #f
   (brace      :- :symbol)              ; macro symbol for {} or #f
   (quote      :- :symbol)              ; macro symbol for ' or #f
   (quasiquote :- :symbol)              ; macro symbol for ` or #f
   (unquote    :- :symbol)              ; macro symbol for , or #f
   (unquote-splicing :- :symbol)                ; macro symbol for ,@ or #f
   (syntax      :- :symbol)             ; macro symbol for #' or #f
   (quasisyntax :- :symbol)             ; macro symbol for #` or #f
   (unsyntax    :- :symbol)             ; macro symbol for #, or #f
   (unsyntax-splicing :- :symbol)               ; macro symbol for #,@ or #f
   (serial-number :~ reader-serial-number? := #f) ; reject, resolve locally, or wrap
   )
  final: #t)
```

Controls which external representations the reader accepts and how it interprets
them.

### Constants

Choose a style, a cycle policy, a compression setting and a convention
for character names independently. Some options share a numeric value
because they control different fields.

#### FORMAT-WRITE

```scheme def
(def FORMAT-WRITE 0)
```

Select write-style output, which quotes strings.

#### FORMAT-DISPLAY

```scheme def
(def FORMAT-DISPLAY 1)
```

Select display-style output, which writes strings without quotes.

#### FORMAT-DEBUG

```scheme def
(def FORMAT-DEBUG 2)
```

Select diagnostic output for inspecting values.

#### FORMAT-NO-CYCLES

```scheme def
(def FORMAT-NO-CYCLES 0)
```

Skip cycle detection when the caller knows the data is acyclic.

#### FORMAT-CHECK-CYCLES

```scheme def
(def FORMAT-CHECK-CYCLES 1)
```

Check for cycles while traversing the object graph.

#### FORMAT-ALLOW-CYCLES

```scheme def
(def FORMAT-ALLOW-CYCLES 2)
```

Allow repeated references when formatting cyclic data.

#### FORMAT-NO-COMPRESSION

```scheme def
(def FORMAT-NO-COMPRESSION 0)
```

Disable compression of the printed representation.

#### FORMAT-STD-COMPRESSION

```scheme def
(def FORMAT-STD-COMPRESSION 1)
```

Use the standard compression rules for printed values.

#### FORMAT-CHAR-SCHEME-NAMES

```scheme def
(def FORMAT-CHAR-SCHEME-NAMES 0)
```

Use Scheme names for characters that have a named representation.

#### FORMAT-CHAR-STD-NAMES

```scheme def
(def FORMAT-CHAR-STD-NAMES 1)
```

Use the formatter’s standard character names.

#### integer-conversions

```scheme def
integer-conversions
__integer-conversions
```

The `integer-conversions` submodule exports `__integer-conversions`, a table of conversion characters, prefixes, bases and letter case.

### Macros

#### @derive-format-env

```scheme def
(@derive-format-env ctx (slot value setf!) ...)
```

Derive an output environment with the specified option changes for a nested write.

#### @derive-reader-env

```scheme def
(@derive-reader-env env (slot val) ...)
```

Derive a reader environment with local option overrides while retaining the read
context.

#### @format-env

```scheme def
(@format-env ctx (slot value) ...)
```

Build a formatting environment for a write context with the specified overrides.

#### do-format-char-ascii-names

```scheme def
(do-format-char-ascii-names where opt do-scheme-names do-std-names)
```

Select the branch for the configured ASCII character naming convention.

#### do-format-compress

```scheme def
(do-format-compress where opt do-no-compress do-compress)
```

Select the branch for the configured sharing and compression policy.

#### do-format-cycles

```scheme def
(do-format-cycles where opt do-no-cycles do-check-cycles do-allow-cycles)
```

Dispatch on whether cycles are unchecked, detected or represented explicitly.

#### do-format-option

```scheme def
(do-format-option where opt slot option ...)
```

Dispatch on a named option slot and report unsupported values at the supplied
operation.

#### do-format-style

```scheme def
(do-format-style where opt do-format-write do-format-display do-format-debug)
(do-format-style where opt do-format-write do-format-display)
```

Choose the write, display or debug branch according to the output style.

#### format-char-ascii-names?

```scheme def
(format-char-ascii-names?)
```

Produce a predicate for the supported ASCII character naming conventions.

#### format-compression?

```scheme def
(format-compression?)
```

Produce a predicate for the supported compression modes.

#### format-cycles?

```scheme def
(format-cycles?)
```

Produce a predicate for the supported policies on cyclic data.

#### format-style?

```scheme def
(format-style?)
```

Produce a predicate accepting the write, display and debug styles.

#### reader-serial-number?

```scheme def
(reader-serial-number? value)
```

Produce a predicate for the reader's serial number policies.

### Procedures

#### current-format-opt

```scheme def
(current-format-opt)
(current-format-opt value)
```

Dynamic override for output options. When unset, `format-options` supplies the
defaults.

#### format-context

```scheme def
(def (format-context (opt : FormatOpt := (format-options)))
  => WriteContext)
```

Create the write context, selecting object scanning and sharing behavior from the
options.

#### format-options

```scheme def
(def (format-options (opt (current-format-opt)))
  => FormatOpt)
```

Return the supplied options, falling back to the dynamic setting and then the
default options.

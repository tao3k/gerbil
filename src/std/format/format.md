# Applying format directives

A formatter consumes arguments as it processes each directive. This module
connects the parsed format to the output operations for the destination.

For a report with repeated rows, the format string describes the columns and
each row supplies a fresh set of arguments. This layer is where the directive
and its argument meet.

```scheme
(import :std/format/format)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`Formatter`](#formatter) | Pairs a reusable format string with the write context for its arguments. |
| [`apply-formatter`](#apply-formatter) | Substitute the arguments into the formatter and return the accumulated output as a string. |
| [`apply-formatter-to-output`](#apply-formatter-to-output) | Send the formatted arguments to the destination and return the number of bytes written. |
| [`formatter-fold`](#formatter-fold) | Run the folder over a format string and its arguments with an initial byte count of zero. |
| [`make-folder-for-writer`](#make-folder-for-writer) | Build a folder whose actions emit literal text and formatted values to the given writer. |
| [`make-formatter`](#make-formatter) | Capture the format string and write context for use with either formatter application procedure. |

See also [Formatting](../format.md).

## Reference

### Types and templates

#### Formatter

```scheme def
(defstruct Formatter
  ((fmt   :- :string)
   (env   :- WriteContext))
  final: #t)
```

Pairs a reusable format string with the write context for its arguments.

### Procedures

#### apply-formatter

```scheme def
(def (apply-formatter (fmt : Formatter) . args)
  => :string)
```

Substitute the arguments into the formatter and return the accumulated output as a
string.

#### apply-formatter-to-output

```scheme def
(def (apply-formatter-to-output (fmt : Formatter) output . args)
  => :fixnum)
```

Send the formatted arguments to the destination and return the number of bytes
written.

#### formatter-fold

```scheme def
(def (formatter-fold (folder : FormatFolder)
                    (fmt    : :string)
                    (args   : List))
  => :fixnum)
```

Run the folder over a format string and its arguments with an initial byte count
of zero.

#### make-folder-for-writer

```scheme def
(def (make-folder-for-writer (fmt : Formatter) (writer : BufferedWriter))
  => FormatFolder)
```

Build a folder whose actions emit literal text and formatted values to the given
writer.

#### make-formatter

```scheme def
(def (make-formatter (fmt                   :  :string)
                     (ctx  (format-context) :  WriteContext))
  => Formatter)
```

Capture the format string and write context for use with either formatter
application procedure.

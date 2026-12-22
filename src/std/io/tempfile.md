# Temporary files and directories

Use a scoped operation when temporary storage belongs to a single
computation. The cleanup runs when control leaves the body. A name alone
does not reserve a file.

A temporary directory is convenient for a tool that produces several related
files. Read or move the outputs you want to keep before the scoped procedure
returns.

```scheme
(import :std/io/tempfile)
```

## Exports

| Binding | Description |
| --- | --- |
| [`call-with-temporary-directory`](#call-with-temporary-directory) | Work in a temporary directory. |
| [`call-with-temporary-file`](#call-with-temporary-file) | Work with a temporary file. |
| [`call-with-temporary-file-name`](#call-with-temporary-file-name) | Scope a temporary pathname. |
| [`clear-temporary-file!`](#clear-temporary-file) | Clean up a temporary pathname. |
| [`current-temporary-directory`](#current-temporary-directory) | Select the temporary directory. |
| [`make-temporary-file-name`](#make-temporary-file-name) | Generate a temporary pathname. |

See also [Standard I/O](../io.md).

## Reference

### Procedures

#### call-with-temporary-directory

```scheme def
(def {R} (call-with-temporary-directory (prefix : :string)
                                        (proc   : (Fn (:string) R))
                                        suffix: (suffix : :string := ""))
  => (:- R))
```

See [`call-with-temporary-directory`](../io.md#call-with-temporary-directory) in the Standard I/O reference.

#### call-with-temporary-file

```scheme def
(def {R} (call-with-temporary-file (prefix : :string)
                                   (proc   : (Fn (InputOutputFileIO) R))
                                   suffix: (suffix : :string := "")
                                   flags:  (flags  : :fixnum := default-temporary-file-flags))
  => (:- R))
```

See [`call-with-temporary-file`](../io.md#call-with-temporary-file) in the Standard I/O reference.

#### call-with-temporary-file-name

```scheme def
(def {R} (call-with-temporary-file-name (prefix : :string)
                                        (proc   : (Fn (:string) R))
                                        suffix: (suffix : :string := ""))
  => (:- R))
```

See [`call-with-temporary-file-name`](../io.md#call-with-temporary-file-name) in the Standard I/O reference.

#### clear-temporary-file!

```scheme def
(def (clear-temporary-file! (name : :string))
  => :void)
```

See [`clear-temporary-file!`](../io.md#clear-temporary-file) in the Standard I/O reference.

#### current-temporary-directory

```scheme def
(current-temporary-directory)
(current-temporary-directory value)
```

See [`current-temporary-directory`](../io.md#current-temporary-directory) in the Standard I/O reference.

#### make-temporary-file-name

```scheme def
(def (make-temporary-file-name (prefix : :string)
                               suffix: (suffix : :string := ""))
  => :string)
```

See [`make-temporary-file-name`](../io.md#make-temporary-file-name) in the Standard I/O reference.

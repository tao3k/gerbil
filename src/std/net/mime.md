# Media types

Choose a media type for an HTTP response or an email attachment from
the file extension. The lookup uses the name alone. It never opens the
file or examines its contents.

| Module | Use it to |
| --- | --- |
| [`:std/net/mime/file`](mime/file.md) | Choose a content type with a fallback for unknown files. |
| [`:std/net/mime/types`](mime/types.md) | Look up a registered name or extension and detect a missing entry. |
| [`:std/net/mime/struct`](mime/struct.md) | Inspect records and register additional mappings. |

```scheme
(import :std/net/mime/file :std/net/mime/types :std/net/mime/struct)
(path-extension->mime-type-name "server.ss")   ; => "text/x-scheme.gerbil"
(path-extension->mime-type-name "README")      ; => #f
(mime-file-type "README")                      ; => "application/octet-stream"
```

## path-extension->mime-type-name

Use [`path-extension->mime-type-name`](mime/types.md#path-extension-mime-type-name)
when the application has its own policy for unknown files. The result is a
string or `#f`.

## extension->mime-type

Supply the extension without its leading dot. A successful lookup gives
you the whole record, including the other extensions for the same type.

```scheme
(mime-type-name (extension->mime-type "ss"))                 ; => "text/x-scheme.gerbil"
(mime-type-extensions (get-mime-type "text/x-scheme.gerbil")) ; => ("ss")
```

## mime-extensions

The extension index maps each extension to a [media type record](mime/struct.md#mime-type).
Use `list-mime-exensions` to obtain the entries as an association list.

## mime-types

The name index maps a media type such as `"text/html"` to its record.
Use `list-mime-types` to enumerate it.

## add-mime-type

```scheme def
(add-mime-type "application/x-event-log" "evlog" "eventlog")
(path-extension->mime-type-name "run.evlog")  ; => "application/x-event-log"
```

Registration updates both indexes. Changes are visible to other users
of these tables in the same process.

## make-mime-type

`(make-mime-type name ext ...)` constructs a record without registering
it. Pass each extension as a separate argument.

## mime-type

Each record has a string `name` and a list of strings `extensions`.
See [Media type records](mime/struct.md) for the field declarations.

## define-mime-types

The macro accepts literal declarations and paths to files in the
`mime.types` format. It reads a file during expansion, resolving a
relative path against the source file. The expanded code registers
the entries when the module loads.

```scheme def
(define-mime-types
  ("application/x-telemetry" "telemetry" "tlm")
  ("application/x-observations" "obs"))
```

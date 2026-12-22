# Loader requests

These messages describe uploads, deletions, module loads and inventory
queries for the [Loader service](../loader.md). The [client](client.md)
constructs the requests and checks the replies.

The request for an upload and the request to load it can occur in different
sessions. The service uses the persisted upload to connect the two operations.

```scheme
(import :std/ensemble/svc/sys/loader/proto)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`!DeleteUpload`](#deleteupload) | Request deletion of a committed upload. |
| [`!EnsureUploads`](#ensureuploads) | Ensure that the requested uploads are loaded. |
| [`!ListLoadedModules`](#listloadedmodules) | Request the runtime module inventory. |
| [`!ListUploads`](#listuploads) | Request the list of committed uploads. |
| [`!LoadModule`](#loadmodule) | Request loading of a module. |
| [`!ReloadModule`](#reloadmodule) | Request reloading of a module. |
| [`!Upload`](#upload) | Request a transfer for a compiled module. |

## Reference

### Types and templates

#### !DeleteUpload

```scheme def
(defclass !DeleteUpload
  ((name : :string))
  final: #t)
```

Carries upload `name`. Returns whether the stored entry existed and was removed.

#### !EnsureUploads

```scheme def
(defclass !EnsureUploads
  ((names : (List :string)))
  final: #t)
```

Load the named uploads in order, reusing modules already loaded.

#### !ListLoadedModules

```scheme def
(defclass !ListLoadedModules () final: #t)
```

No fields. Returns readable views of Gerbil's runtime module table.

#### !ListUploads

```scheme def
(defclass !ListUploads () final: #t)
```

No fields. Returns committed upload metadata sorted by name.

#### !LoadModule

```scheme def
(defclass !LoadModule
  ((name           : :string)
   (check-version? : :boolean := #t))
  final: #t)
```

Carries upload `name`. Returns void after successful native initialization.

#### !ReloadModule

```scheme def
(defclass !ReloadModule
  ((name           : :string)
   (check-version? : :boolean := #t))
  final: #t)
```

Reload the named upload even if the module is already loaded. Version
checking is enabled by default.

#### !Upload

```scheme def
(defclass !Upload
  ((name     :  :string)
   (module   :  :string)
   (loader   :  :string)
   (version  :  :string)
   (arch     :  :string)
   (size     :~ uint? :- :integer)
   (encoding :~ (one-of none zlib)))
  final: #t)
```

Carries `name`, canonical `module`, native `loader`, `version`, required `arch` (`system-type-string`),
uncompressed `size`, and `encoding` (`none` or `zlib`). Success returns a data ticket. The data stream commits before acknowledging.

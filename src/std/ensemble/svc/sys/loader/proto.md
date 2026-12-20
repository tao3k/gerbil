# Loader requests

`:std/ensemble/svc/sys/loader/proto` defines format/serde-readable actor requests.

## Exports

| Export and generated bindings | Reference |
| --- | --- |
| `!Upload` | [Upload](#upload) |
| `!ListUploads` | [Inventory](#listuploads) |
| `!DeleteUpload` | [Delete](#deleteupload) |
| `!LoadModule` | [Load](#loadmodule) |
| `!ListLoadedModules` | [Runtime inventory](#listloadedmodules) |

## Reference

### !Upload

Carries `name`, canonical `module`, native `loader`, `version`, required `arch` (`system-type-string`),
uncompressed `size`, and `encoding` (`none` or `zlib`). Success returns a data ticket. The data stream commits before acknowledging.

### !ListUploads

No fields. Returns committed upload metadata sorted by name.

### !DeleteUpload

Carries upload `name`. Returns whether the stored entry existed and was removed.

### !LoadModule

Carries upload `name`. Returns void after successful native initialization.

### !ListLoadedModules

No fields. Returns readable views of Gerbil's runtime module table.

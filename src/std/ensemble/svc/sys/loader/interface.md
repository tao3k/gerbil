# Loader interface

`:std/ensemble/svc/sys/loader/interface` defines the readable Loader API objects.
See the [public service contract](../loader.md) for persistence and lifecycle details.

## Exports

| Export and generated bindings | Reference |
| --- | --- |
| `Loader` | [Operations](../loader.md#loader) |
| `LoaderConfig` | [Configuration](../loader.md#loaderconfig) |
| `ModuleUpload` | [Manifest](../loader.md#moduleupload) |
| `LoadedModule` | [Reflection](../loader.md#loadedmodule) |
| `LoaderStatus` | [Control status](../loader.md#loaderstatus) |
| `actor:/sys/loader`, `proto:/sys/loader` | [Identity](../loader.md#identity) |
| `loader-limit?`, `loader-ttl?` | [Contracts](../loader.md#configuration-contracts) |

## Reference

Definitions are documented in the linked public contract. All object classes have
format-reader untaint registrations; live resources and executable procedures are
not included in request or response objects.

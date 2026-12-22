# Loader interface

`:std/ensemble/svc/sys/loader/interface` defines the readable Loader API objects.
See the [public service contract](../loader.md) for persistence and lifecycle details.

An uploaded file has a storage identity, while `LoadedModule` describes a
module in the running process. Use the record that answers the question your
inventory tool is asking.

```scheme
(import :std/ensemble/svc/sys/loader/interface)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`LoadedModule`](../loader.md#loadedmodule) | Describe a module known to the runtime. |
| [`Loader`](../loader.md#loader) | Upload, load and reload compiled modules. |
| [`LoaderConfig`](../loader.md#loaderconfig) | Configure upload storage and transfer limits. |
| [`LoaderStatus`](../loader.md#loaderstatus) | Inspect the loader service's state. |
| [`ModuleUpload`](../loader.md#moduleupload) | Describe a compiled artifact and its target platform. |
| [`actor:/sys/loader`](../loader.md#identity), [`proto:/sys/loader`](../loader.md#identity) | Identify the loader actor and its request protocol. |
| [`loader-limit?`](../loader.md#configuration-contracts), [`loader-ttl?`](../loader.md#configuration-contracts) | Check loader limits and ticket lifetimes. |

Definitions are documented in the linked public contract. All object classes have
format-reader untaint registrations; live resources and executable procedures are
not included in request or response objects.

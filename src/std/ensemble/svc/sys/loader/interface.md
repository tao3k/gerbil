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
| [`LoadedModule`](../loader.md#loadedmodule), [`make-LoadedModule`](#make-loadedmodule) | Describe a module known to the runtime. |
| [`Loader`](../loader.md#loader) | Upload, load and reload compiled modules. |
| [`LoaderConfig`](../loader.md#loaderconfig), [`make-LoaderConfig`](#make-loaderconfig) | Configure upload storage and transfer limits. |
| [`LoaderStatus`](../loader.md#loaderstatus), [`make-LoaderStatus`](#make-loaderstatus) | Inspect the loader service's state. |
| [`ModuleUpload`](../loader.md#moduleupload), [`make-ModuleUpload`](#make-moduleupload) | Describe a compiled artifact and its target platform. |
| [`actor:/sys/loader`](../loader.md#identity), [`proto:/sys/loader`](../loader.md#identity) | Identify the loader actor and its request protocol. |
| [`loader-limit?`](../loader.md#configuration-contracts), [`loader-ttl?`](../loader.md#configuration-contracts) | Check loader limits and ticket lifetimes. |

Definitions are documented in the linked public contract. All object classes have
format-reader untaint registrations; live resources and executable procedures are
not included in request or response objects.

## Reference

The class definitions and field meanings are in the
[public service contract](../loader.md#types-and-templates). The constructors
take keyword arguments only. A required keyword that is missing from a direct
call is a syntax error at expansion. A value that fails a slot contract raises
a contract violation. Each constructor can also be called by its class name,
as in `(LoaderConfig ttl: 60)`.

### Procedures

#### make-LoadedModule

```scheme def
(defclass LoadedModule
  ((name   :  :string)
   (state  :~ (one-of builtin loaded loading error))
   (path   :? :string := #f)
   (error  :? :string := #f))
  final: #t)
```

`(make-LoadedModule name: name state: state path: path error: error)` creates
a [`LoadedModule`](../loader.md#loadedmodule). `name` and `state` are
required; `path` and `error` default to `#f`. `state` must be one of the
symbols `builtin`, `loaded`, `loading` or `error`.

```scheme
> (let (m (make-LoadedModule name: "a" state: 'loaded)) [m.state m.path])
(loaded #f)
```

#### make-LoaderConfig

```scheme def
(def (make-LoaderConfig ttl: (ttl :~ loader-ttl? :- :fixnum := 300)
                        max-transfers: (max-transfers :~ loader-limit? :- :fixnum := 16)
                        max-upload: (max-upload :~ uint? :- :integer := (expt 2 30)))
  => LoaderConfig)
```

Creates a [`LoaderConfig`](../loader.md#loaderconfig). `ttl` must be a positive
fixnum, `max-transfers` a nonnegative fixnum and `max-upload` a nonnegative
integer.

```scheme
> (let (c (make-LoaderConfig)) [c.ttl c.max-transfers c.max-upload])
(300 16 1073741824)
```

#### make-LoaderStatus

```scheme def
(def (make-LoaderStatus version: (version : :string)
                        arch: (arch : :string)
                        uploads: (uploads : :fixnum)
                        pending: (pending : :fixnum)
                        active: (active : :fixnum))
  => LoaderStatus)
```

Creates a [`LoaderStatus`](../loader.md#loaderstatus). All arguments are
required.

#### make-ModuleUpload

```scheme def
(def (make-ModuleUpload name: (name : :string)
                        module: (module : :string)
                        loader: (loader : :string)
                        version: (version : :string)
                        arch: (arch : :string)
                        size: (size :~ uint? :- :integer))
  => ModuleUpload)
```

Creates a [`ModuleUpload`](../loader.md#moduleupload). All arguments are
required, and `size` must be a nonnegative integer.

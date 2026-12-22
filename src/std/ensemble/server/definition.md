# Server definitions

A Server definition describes the settings and services for a deployment. It
can be inspected before any service is running.

A build tool can read the definition to find the required services before a
Server home exists. After deployment, the running services use the
configuration installed in that home.

```scheme
(import :std/ensemble/server/definition)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`ServerDefinition`](#serverdefinition) | Combines server settings, system service configuration and the application services to start. |
| [`ServerSettings`](#serversettings) | Specifies the server's identity, listening addresses and runtime settings. |
| [`ServiceDefinition`](#servicedefinition) | Describe a service, its factory and its startup dependencies. |

See also [Server runtime](../server.md).

## Reference

### Types and templates

#### ServerDefinition

```scheme def
(defclass ServerDefinition
  ((settings    :  ServerSettings)
   (system      :  List := [])
   (services    :  (List ServiceDefinition) := []))
  final: #t)
```

Combines server settings, system service configuration and the application
services to start.

#### ServerSettings

```scheme def
(defclass ServerSettings
  ((name        :~ server-name? :- :string)
   (listen      :  (List Address) := [])
   (announce    :  (List Address) := [])
   (aliases     :  (List :string) := [])
   (host-config :  HostConfig := (HostConfig address-book-path: "addr/db"))
   (upstreams   :  (List Handle) := [])
   (registries  :  (List Handle) := [])
   (registry?   :  :boolean := #f))
  final: #t)
```

Specifies the server's identity, listening addresses and runtime settings.

#### ServiceDefinition

```scheme def
(defclass ServiceDefinition
  ((name     :  :string)
   (module   :  :symbol)
   (factory  :  :symbol)
   (requires :  (List :symbol) := [])
   (config   :  :t := #f)
   (content  :  List := [])
   (external-content : List := []))
  final: #t)
```

Names a service, its module and factory, and the dependencies that must be
available when it starts.

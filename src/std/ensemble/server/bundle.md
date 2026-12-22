# Server bundles

Resolve a Server definition into the files and release artifacts that a
deployment needs. Use `server-content-mappings` to inspect where service
content will land before writing a bundle.

Two services can name the same source and destination. Overlapping
destinations for different mappings are an error, since unpacking one could
change the contents of the other.

```scheme
(import :std/ensemble/server/bundle)
```

## Exports

| Binding | Description |
| --- | --- |
| [`read-server-definition`](#read-server-definition) | Read the server configuration into a server definition. |
| [`resolve-server-release`](#resolve-server-release) | Resolve the modules and content required to turn a definition into a release. |
| [`server-content-mappings`](#server-content-mappings) | External content is resolved on the workstation, independently of target-native artifacts. |
| [`write-server-bundle!`](#write-server-bundle) | Write a deployable bundle containing the release description and its files. |

See also [Server runtime](../server.md).

## Reference

### Procedures

#### read-server-definition

```scheme def
(def (read-server-definition (file : :string))
  => ServerDefinition)
```

Read the server configuration into a server definition.

#### resolve-server-release

```scheme def
(def (resolve-server-release (file : :string))
  => :t)
```

Resolve the modules and content required to turn a definition into a release.

#### server-content-mappings

```scheme def
(def (server-content-mappings (file : :string)
                              (decl : ServerDefinition := (read-server-definition file)))
  => List)
```

Collect the mappings from service content to paths in the release.

#### write-server-bundle!

```scheme def
(def (write-server-bundle! (file : :string) (destination : :string))
  => :string)
```

Write a deployable bundle containing the release description and its files.

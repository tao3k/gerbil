# Server releases

A release groups the files and artifacts that travel together. The release
description lets deployment resolve content independently of the machine
that prepared it.

An application may need configuration, loadable modules and supporting files
from the same build. Describing them together gives the deployment tool one
inventory to resolve and install.

```scheme
(import :std/ensemble/server/release)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`ReleaseArtifact`](#releaseartifact) | Identifies a compiled module by its relative path, linker name and content digest. |
| [`ReleaseFile`](#releasefile) | Describes a service's content file and the digest expected at its release path. |
| [`ServerRelease`](#serverrelease) | Records the server settings, build identity and content needed to reproduce a deployment. |
| [`config-bytes`](#config-bytes) | Render a configuration value as bytes in external representation with a trailing newline. |
| [`content-relative?`](#content-relative) | Check for a nonempty relative path with no empty, current-directory or parent-directory components. |
| [`copy-release-file!`](#copy-release-file) | Publish a verified copy atomically, including when restoring an older blob. |
| [`load-active-release!`](#load-active-release) | Load the active release's modules in dependency order. |
| [`publish-server-release!`](#publish-server-release) | Install the prepared release under its content identifier. |
| [`read-server-bundle`](#read-server-bundle) | Convert a previously published per-upload bundle when deploying it. |
| [`release-content-targets`](#release-content-targets) | Reserve managed filenames and their parents. |
| [`release-directory`](#release-directory) | Compute the path under `deploy/releases` for a release identifier. |
| [`release-file-digest`](#release-file-digest) | Return the content digest used to identify a release file. |
| [`release-id`](#release-id) | Compute the hexadecimal SHA-256 digest of the serialized release description. |
| [`release-relative-path`](#release-relative-path) | Check each existing parent without following links. |
| [`verify-server-release!`](#verify-server-release) | Check the installed release contents against their recorded digests. |

See also [Server runtime](../server.md).

## Reference

### Types and templates

#### ReleaseArtifact

```scheme def
(defclass ReleaseArtifact
  ((module :~ content-relative? :- :string)
   (linker : :string)
   (digest :~ content-digest? :- :string))
  final: #t)
```

Identifies a compiled module by its relative path, linker name and content digest.

#### ReleaseFile

```scheme def
(defclass ReleaseFile
  ((service : :string)
   (path    :~ content-relative? :- :string)
   (digest  :~ content-digest? :- :string))
  final: #t)
```

Describes a service's content file and the digest expected at its release path.

#### ServerRelease

```scheme def
(defclass ServerRelease
  ((settings : ServerSettings)
   (version  : :string)
   (arch     : :string)
   (modules  : List)
   (configs  : List)
   (artifacts :? (List ReleaseArtifact) := #f)
   (uploads  :? (List ModuleUpload) := #f)
   (content  :? (List ReleaseFile) := []))
  final: #t)
```

Records the server settings, build identity and content needed to reproduce a
deployment.

### Procedures

#### config-bytes

```scheme def
(def (config-bytes (value : :t))
  => (:- :u8vector))
```

Render a configuration value as bytes in external representation with a trailing
newline.

#### content-relative?

```scheme def
(def (content-relative? (name : :string))
  => :boolean)
```

Check for a nonempty relative path with no empty, current-directory or
parent-directory components.

#### copy-release-file!

```scheme def
(def (copy-release-file! (source : :string) (destination : :string) (digest : :string))
  => :void)
```

Copy a file into its destination in the release tree.

#### load-active-release!

```scheme def
(def (load-active-release! (home : :string))
  => :void)
```

The runner is a fresh process. Load dependencies before their importers,
using the original linker even when the bundle's filename ends in .o1.

#### publish-server-release!

```scheme def
(def (publish-server-release! (release : ServerRelease) (sources : HashTable) (destination : :string))
  => :string)
```

Install the prepared release under its content identifier.

#### read-server-bundle

```scheme def
(def (read-server-bundle (root : :string)))
```

Convert a previously published per-upload bundle when deploying it. The
ordered upload inventory already records each original native linker name.

#### release-content-targets

```scheme def
(def (release-content-targets (release : ServerRelease))
  => List)
```

Reserve managed filenames and their parents. This also catches collisions
between trees and with a nested service's configuration before publication.

#### release-directory

```scheme def
(def (release-directory (home : :string) (id :~ content-digest? :- :string))
  => :string)
```

Compute the path under `deploy/releases` for a release identifier.

#### release-file-digest

```scheme def
(def (release-file-digest (path : :string))
  => :string)
```

Return the content digest used to identify a release file.

#### release-id

```scheme def
(def (release-id (release : ServerRelease))
  => :string)
```

Compute the hexadecimal SHA-256 digest of the serialized release description.

#### release-relative-path

```scheme def
(def (release-relative-path (base : :string)
                            (name :~ content-relative? :- :string))
  => :string)
```

Check each existing parent without following links. Prefixing the component
with ./ also treats a leading tilde as a literal filename.

#### verify-server-release!

```scheme def
(def (verify-server-release! (root : :string) (release : ServerRelease))
  => :void)
```

Check the installed release contents against their recorded digests.

# Server deployment

Deployment turns a Server definition and its release content into a runnable
installation. The deployment procedures also locate the content of an
existing installation.

For a first installation, start with the definition and the release files.
When inspecting a Server that is already installed, start at its home and
follow the recorded deployment paths.

```scheme
(import :std/ensemble/server/deploy)
```

## Exports

| Binding | Description |
| --- | --- |
| [`deploy-server!`](#deploy-server) | Install a server release in the target home according to the deployment settings. |
| [`deployed-server-contact`](#deployed-server-contact) | Query the deployed server through its local control socket for contact information. |
| [`deployed-server-credential?`](#deployed-server-credential) | Check whether the deployment has the specified credential. |
| [`deployed-server-status`](#deployed-server-status) | Inspect the current state of the server installed in the target home. |
| [`enroll-deployed-server!`](#enroll-deployed-server) | Perform enrollment for the installed server using the supplied credentials. |
| [`prepare-deployed-boot!`](#prepare-deployed-boot) | A service manager owns the foreground process. |
| [`purge-deployed-server!`](#purge-deployed-server) | Remove the deployment from the specified home. |
| [`restart-deployed-server!`](#restart-deployed-server) | Restart the installed server with its current deployment settings. |
| [`revert-server!`](#revert-server) | Switch the deployment back to an earlier release. |
| [`server-deployment-plan`](#server-deployment-plan) | Compute the actions needed to deploy a release before applying them. |
| [`start-deployed-server!`](#start-deployed-server) | Launch the installed server in its deployment environment. |
| [`stop-deployed-server!`](#stop-deployed-server) | Request that the running deployment stop. |

See also [Server runtime](../server.md).

## Reference

### Procedures

#### deploy-server!

```scheme def
(def (deploy-server! (directory : :string) (release : ServerRelease) (sources : HashTable)
                     (operator : :string) (passphrase : :u8vector)
                     registry: (registry :? List := #f)
                     registries: (routes : List := [])
                     aliases: (aliases : (List :string) := [])
                     started: (started : :procedure := close-port))
  => :string)
```

Install a server release in the target home according to the deployment settings.

#### deployed-server-contact

```scheme def
(def (deployed-server-contact (home : :string))
  => List)
```

Query the deployed server through its local control socket for contact
information.

#### deployed-server-credential?

```scheme def
(def (deployed-server-credential? (home : :string))
  => :boolean)
```

Check whether the deployment has the specified credential.

#### deployed-server-status

```scheme def
(def (deployed-server-status (directory : :string))
  => List)
```

Inspect the current state of the server installed in the target home.

#### enroll-deployed-server!

```scheme def
(def (enroll-deployed-server! (home : :string) (did : :string) (grants : List))
  => :void)
```

Perform enrollment for the installed server using the supplied credentials.

#### prepare-deployed-boot!

```scheme def
(def (prepare-deployed-boot! (home : :string) (secret : :u8vector))
  => :void)
```

A service manager owns the foreground process. Recover a pending activation
before cold boot without spawning a detached copy of the old server.

#### purge-deployed-server!

```scheme def
(def (purge-deployed-server! (directory : :string) (operator : :string) (did : :string)
                             (force? : :boolean) (report : :procedure))
  => :void)
```

Remove the deployment from the specified home.

#### restart-deployed-server!

```scheme def
(def (restart-deployed-server! (directory : :string) (operator : :string) (secret :? :u8vector := #f))
  => :string)
```

Restart the installed server with its current deployment settings.

#### revert-server!

```scheme def
(def (revert-server! (directory : :string) (operator : :string) (secret : :u8vector))
  => :string)
```

Switch the deployment back to an earlier release.

#### server-deployment-plan

```scheme def
(def (server-deployment-plan (directory : :string) (release : ServerRelease) (operator : :string))
  => List)
```

Compute the actions needed to deploy a release before applying them.

#### start-deployed-server!

```scheme def
(def (start-deployed-server! (directory : :string) (operator : :string) (secret : :u8vector))
  => :string)
```

Launch the installed server in its deployment environment.

#### stop-deployed-server!

```scheme def
(def (stop-deployed-server! (home : :string))
  => :void)
```

Request that the running deployment stop.

# Declarative Server deployment

A declaration runs on the build machine. It exports a zero-argument
`server-definition` procedure. Application code and configuration are deployed
to the Server as an ordered release manifest and ordinary service config files.

Keep build-time choices in the declaration and service settings in the
resulting configuration. A deployed Server can start from the installed files
without evaluating the original build program.

## Exports

The [server language](lang.md) also exports Gerbil base and address bindings.

| Binding | Purpose |
| --- | --- |
| [`defserver`](lang.md#defserver) | Expand a server declaration in an Ensemble service module. |
| [`ServerDefinition`](definition.md#serverdefinition) | Combines server settings, system service configuration and the application services to start. |
| [`ServerSettings`](definition.md#serversettings) | Specifies the server's identity, listening addresses and runtime settings. |
| [`ServiceDefinition`](definition.md#servicedefinition) | Describe a service, its factory and its startup dependencies. |
| [`resolve-server-release`](bundle.md#resolve-server-release) | Resolve the modules and content required to turn a definition into a release. |
| [`write-server-bundle!`](bundle.md#write-server-bundle) | Write a deployable bundle containing the release description and its files. |
| [`ServerRelease`](release.md#serverrelease) | Records the server settings, build identity and content needed to reproduce a deployment. |
| [`read-server-bundle`](release.md#read-server-bundle) | Convert a previously published per-upload bundle when deploying it. |
| [`load-active-release!`](release.md#load-active-release) | Load the active release's modules in dependency order. |
| [`server-deployment-plan`](deploy.md#server-deployment-plan) | Compute the actions needed to deploy a release before applying them. |
| [`deploy-server!`](deploy.md#deploy-server) | Install a server release in the target home according to the deployment settings. |
| [`deployed-server-status`](deploy.md#deployed-server-status) | Inspect the current state of the server installed in the target home. |
| [`start-deployed-server!`](deploy.md#start-deployed-server) | Launch the installed server in its deployment environment. |
| [`stop-deployed-server!`](deploy.md#stop-deployed-server) | Request that the running deployment stop. |

### Declaration

`(defserver site ...)` binds and exports `site` as a `ServerDefinition`.
The declaration’s configuration expressions run when the module loads.
The exported procedure `(server-definition)` returns that same object.
Its `settings.name` is the primary alias, `"site"`. A script can read the
declared configuration offline and use `(inspect site 'services)` to query
the running Server. The string form `(defserver "site" ...)` continues to
export the provider procedure.

```scheme
prelude: :std/ensemble/server/lang
(import :garden/site/config)

(defserver site
  (listen (InetAddress inaddr-any4 8443))
  (announce (DNSAddress "site.home.internal" 8443))
  (registry)
  (service "/app/site/v0"
    (factory :garden/site/server 'new-site-params)
    (config (SiteConfig root: "www"))
    (content "public/" "www/")
    (requires :garden/plugins/markdown)))
```

`ServerDefinition` contains server settings, system configurations, and ordered
application declarations. Expressions in clauses use ordinary Gerbil imports and
bindings. For a LAN Server, `(hostname "spark.lan")` binds the IPv4
wildcard on port 8443 and announces the DNS endpoint `spark.lan:8443`.
Use explicit `listen` and `announce` clauses for other ports, address
families, or multiple endpoints. `listen`, `announce`, `aliases`, `upstreams`, and `registries`
take zero or more values. `host-config` accepts a HostConfig and `registry`
enables the Host resolver actor. Use `(system "/sys/logger/v0" config)` to
supply options for a built-in service. Each `service` names a distinct
`/app/` actor, its factory module and its entry procedure. `config` and
`requires` are optional. Configuration classes need `defobject-untaint` in
a module available through the factory or its declared dependencies.

Each `(content source destination)` clause copies the files from one directory
tree. The source is relative to the declaration file and the destination is
relative to the service's working directory. In the example, `public/index.html`
becomes `svc/app/site/v0/www/index.html` in the Server home. We can repeat the
clause for additional trees. Hidden files and binary assets are included.
Empty directories carry no release data. Symlinks, special files, overlapping
file destinations and paths containing `..` are rejected.

### Synchronize a live document root

For a frequently edited site we can keep its pages outside the release. In
the service declaration, we give the application an absolute document root
and declare which workstation directory supplies it.

```scheme
(service "/app/site/v0"
  (factory :garden/site/server 'new-site-params)
  (config (SiteConfig root: "/srv/garden/www"))
  (external-content "public/" "/srv/garden/www"))
```

```sh
gerbil ensemble -p work server sync --dry-run site.ss
gerbil ensemble -p work server sync site.ss
```

`sync` evaluates the declaration on the workstation and transfers the current
files, including uncommitted edits. Sources are relative to the declaration.
Destinations are absolute directories on the target. `server create` and
`server contact --save` remember the deployment target in the operator
profile under the Server’s primary name. Sync uses that target by default.
A local deployment or a name without a saved target uses the workstation
filesystem. An explicit `--ssh` overrides the destination for one sync.
To record the target of an existing remote deployment, run
`gerbil ensemble -p work server contact --save --ssh site-host ensemble/site`.

All Server commands that take `--ssh` accept an SSH alias, a hostname,
or a destination with a login and port, such as `build@site:2222`. For an
IPv6 address with a port, use `--ssh 'build@[2001:db8::1]:2222'`. Omitting
the port uses the SSH configuration. The command uses rsync on both ends, with checksums and per-file
replacement. Destination-only files survive by default. Use `--dry-run --delete`
to preview mirroring a dedicated tree, then `--delete` to apply it. Sync touches
neither the Server process nor its release history.

A native service reads `/srv/garden/www` directly. For Podman, sync to the
container host first, then bind that directory into the container read-only:

```sh
gerbil ensemble server run-image --operator "$OPERATOR_DID" -- \
  site localhost/garden/site:v1 --volume /srv/garden/www:/srv/garden/www:ro
```

Subsequent syncs are visible through the existing mount. We can add `public/`
to `.containerignore` to keep external content out of the image build context.
The workstation must have the modules imported by the declaration available.

### Release

`(resolve-server-release file)` returns two values, a `ServerRelease` and a
table mapping content digests to source files. The release contains
target architecture, Gerbil version, settings, service descriptors, serialized
configuration bytes, and a dependency-ordered manifest of canonical module names, linker names and digests. `(write-server-bundle! file dir)`
publishes these as a new directory. A failed transfer leaves no partial bundle
at its destination. Each distinct module has one file at `modules/<package>/<module>.o1`. The runner loads those files explicitly using the original linker names. Only the release selected by `deploy/active` is loaded.
The release records each content file's service, relative path and SHA-256
digest. The bundle stores one copy of identical bytes under `content/<digest>`.
Native deployments and composed images consume the same bundle.

### How applications start

Suppose `garden/site` imports `garden/pages`, and two services use
`garden/pages`. Bundling walks the declared service modules and their
dependencies. It records the shared module once and places it before its
importers. Gerbil and stdlib modules supplied by the matching installation
are omitted. A release on disk looks like this (IDs abbreviated).

```text
server-home/
  config                            server configuration and public DID
  keys/                             encrypted server identity
  services                          configured service names and factory symbols
  svc/app/site/v0/config            configuration read by the factory
  deploy/
    active                          ID of the selected release
    state                           deployed revision and managed file digests
    previous                        previous successful revision
    releases/
      a13…/
        release                     ordered manifest, configs and content inventory
        modules/garden/pages.o1
        modules/garden/site.o1
        content/<digest>
      8bf…/                         another retained complete release
```

Each module keeps its canonical package path. A module compiled locally as
`pages.o3` can be packaged as `modules/garden/pages.o1`. Its manifest still
records the original linker name, which the core loader passes to Gambit.
Runtime sections such as `garden/pages~0` have their own entries when present.
The runner can therefore open an exact file directly without searching a
sequence of numbered filenames.

1. The runner unlocks the server keystore, starts Logger and starts the
   configured system services.
2. It reads `deploy/active` and the manifest in that release directory. It
   checks the Gerbil version and platform, then loads the manifest in order
   with `load-module-from-file`. If a canonical module is already loaded,
   its file digest must match. A conflicting module fails startup.
3. Once the application code is available, the server can read service
   configuration objects of application-defined types, resolve each factory
   symbol and start the supervised services. Readiness reaches the deployer
   only after application startup succeeds.

The interactive Loader service also supports uploads for development and
services installed through Control. Such a service can explicitly name
uploads to ensure they are loaded. A bundled service descriptor carries its
factory symbol and an empty upload list. The release manifest supplies its
code. Adding a directory to the Gerbil load path or leaving an old release
on disk never selects an application version.

### When modules are loaded again

| Operation | Effect on a running server |
| --- | --- |
| Deploy the same revision | The process and its loaded modules continue. |
| Change only bundled static content | The deployer replaces managed files in place and records the release. The process continues serving. |
| Synchronize external content | The external directory changes independently of release selection. |
| Change an application binary, one of its dependencies, or service configuration | Control shuts down services and execs a fresh runtime. It loads **all application artifacts in the newly selected manifest**. |
| Restart the current deployment | The fresh runtime loads the current manifest again. |
| Revert | The deployer selects the previous successful revision. Code or configuration changes require a restart. Content-only changes are applied in place. A stopped server stays stopped. |

A deployment stages a complete release before switching. While a running
server execs, a private socket coordinates switching the files and reporting
readiness. A failed replacement restores the previous files and launches a
fresh runtime for the previous revision. A pending journal supports recovery
after an interrupted operation. Reverting swaps current and previous, so a
second revert can restore the revision we just left. Archived revisions do
not load or execute merely because they remain in `deploy/releases/`.

### Deployment

To publish a revision, give `server publish` the declaration. The command
bundles it once, prints the plan for that bundle, and immediately applies it.
An SSH publish builds Git `HEAD` on the target. A local publish packages the
locally built modules and the declaration’s content.

```sh
gerbil ensemble -p work server publish --ssh site-host --credential site \
  --home ensemble/site site.ss
```

The temporary bundle is cleaned up when the command finishes. The deployed
release stays in the Server home. Planning compares artifact digests. A
fresh SSH build of the same commit can produce different native artifacts
and trigger a restart. To reuse the exact bytes or pause for review, keep a
named bundle and use the individual `bundle`, `plan`, and `deploy` commands.

Use `server create` to provision a Server and register its contact in the
selected profile. With the profile agent running, we can create the registry
over SSH and then publish a local Server to it by name.

```sh
gerbil ensemble -p work server create --ssh site-host \
  --home ensemble/site site.ss
gerbil ensemble -p work server create --publish-to site dev.ss
```

Over SSH, creation builds the committed project on the target. After the
Server signals readiness, the agent grants transport authority to its DID.
A publishing Server also needs approval for the registry protocol. Creation
saves the aliases and actual announced addresses in the workstation profile.
Both `create` and `deploy` accept repeated `-a NAME` or `--alias NAME`.
These aliases augment the declaration and persist across later deployments.
Assign the same name to several servers to look them up as a group.

Each `--publish-to NAME` selects every registry with that profile alias.
An explicit selection replaces the provisioned target set. Omit the option
to retain that set. Registries configured in the declaration are also included.
The publisher sends concurrently to distinct registry DIDs and retries each
independently. Use `server contact --save` to refresh
a contact after an address change, or `server enroll` to renew its grants.
The [tutorial](../../../tutorial/ensemble/README.md#under-the-hood) shows
the equivalent individual commands.

```sh
gerbil ensemble -p work server plan site.ss
gerbil ensemble -p work server deploy site.ss
gerbil ensemble -p work server plan site.ss
```

Use `--home DIR` to select a different target. A successful no-op plan prints
nothing. A directory containing a built release can replace the declaration in
either command. Provisioning generates the Server identity and registers the
operator DID as a trust root. Use `--operator DID` to provision without a local
operator profile. Provision outgoing transport delegations separately when peers
require them. The CLI obtains a fresh passphrase from the profile agent, or accepts exact bytes with `--passphrase-stdin` or `--secret-file PATH`.

`(server-deployment-plan home release operator)` returns operations.
`(deploy-server! home release sources operator passphrase)` returns the Server
DID after readiness. The native runner starts Logger, Control, FS, Loader,
Inspect, Resolver administration, REPL, and Exec. REPL and Exec are available
for live debugging in production. Callers need the respective service
capabilities. Use a `system` clause to override a service’s configuration.
A module or configuration change uses Control to exec a fresh runtime in the
same process.
The optional `started:` procedure takes ownership of the ready child's process
port and runs under the deployment lock. The foreground launcher retains that
port to wait for exit. The default closes it. A no-op deploy skips the callback.
The journal and content snapshots in `deploy/` allow restoration of the last
configuration if a new application fails to start. An interrupted activation
is recovered on the next deploy. Edits to managed files are reported as drift.
Deploying a change confined to bundled static files updates the running site
in place. Files become visible one at a time as they are replaced. Removing a file
from its declared source tree removes that managed file on deployment. Files
created by the application alongside it survive. A failed startup restores the
previous revision's content before restarting the old services.
Revision snapshots and complete releases are retained. Run `server revert DIR` to restore the previous successful revision. A stopped server stays stopped. A running server reports readiness after restoration. Run `server restart DIR` to restart the current revision. The encrypted key,
address book, capability DB and application data remain in the Server home.
`(deployed-server-status home)` reads the configured name, DID, absolute
home, process state, active release and pending-journal flag. It also works
when the process is stopped. `(start-deployed-server! home operator secret)`
checks the deployment owner, recovers an interrupted activation and starts
the selected release. It returns the DID once the runner signals readiness.

`(stop-deployed-server! home)` and `gerbil ensemble server stop DIR` request
orderly shutdown through a socket inside that home's private deployment directory.

To supervise a native bundle in the foreground, use `server serve`. For an
interactive user scope on a systemd host, run the same command under
`systemd-run` and stop it with `gerbil ensemble server stop /srv/ensemble/site`
from another terminal:

```sh
systemd-run --user --scope --unit=ensemble-site -- \
  gerbil ensemble -p work server serve --home /srv/ensemble/site /srv/releases/site
```

### Deploy a native process over SSH

On a target with a native Gerbil installation, we can build and run the Server
with the target’s OS and CPU toolchain. This path uses Git on the workstation
and a POSIX shell, tar, Gerbil and its build tools on the target. It works
independently of Podman and systemd.

```sh
gerbil ensemble server bundle --ssh site-host site.ss site-v1
gerbil ensemble -p work server plan --ssh site-host --home ensemble/site site-v1
gerbil ensemble -p work server deploy --credential site --ssh site-host --home ensemble/site site-v1
gerbil ensemble server stop --ssh site-host ensemble/site
```

`bundle` sends the committed project at HEAD. We can select the package root
with `--project DIR`. On the target, `gxpkg deps install` and `gxpkg build`
run in a private temporary build directory. The command writes the completed
release to a new directory, here `site-v1`, relative to the SSH login directory.
An absolute destination is also accepted. The destination’s parent must exist.

`deploy` reads the operator DID and keystore passphrase on the workstation
and sends the passphrase bytes through SSH stdin. With `--secret-file`, the
file is also on the workstation. The target unlocks or provisions the home,
starts a native `gxrun` process, and returns its DID when ready. The process
continues after SSH disconnects. Its diagnostics are in `deploy/runner.log`
under the Server home. To apply an update, bundle to a new release directory
and deploy to the same home. For startup on boot, the target’s service manager
can run `gerbil ensemble server serve` with the bundle.

For the steps to restart a release or upgrade a native installation while
preserving the Server home, see the [Ensemble Cookbook](../cookbook.md).

### Proposed persistent volumes

A declaration should be able to assign a stable volume name to application
state. For example, a native application could open SQLite in volume `db`,
or Exec could bind the same kind of volume into a single PostgreSQL container.
Keep the volume inventory with the Server identity across releases. Each
entry should identify its backing directory and whether the Server owns the
storage. Provisioning and adoption are explicit operations. Normal startup
should refuse a missing or substituted production volume before launching a
service that could initialize a replacement.

Deployment, rollback and content synchronization should reject managed
content paths that overlap a volume in either direction, on the target
filesystem. Removing a service or omitting a volume from the next release
should retain the data. A shared storage mount should remain independently
owned so removing one Server cannot destroy another Server's data.

### Permanently decommission a native Server

`gerbil ensemble server purge --server site` prints a preview on stderr.
It identifies the machine, absolute home, Server DID, running state and any
mounts that must be detached first. The target checks the deployment operator
and compares the expected DID to both the deployment record and configuration.
With a saved name the DID comes from the operator's address book. For an
explicit home, supply the independently known DID with `--did`.

Stop the Server and disable any external service manager that restarts it.
Review the preview, then repeat with `--force` to delete the entire home,
including keys, releases and databases stored there. Treat ordinary
directories inside the home as exclusively owned. Keep shared data outside
the home and mount or link it where the application expects it. Unmount it
before purging. Purge refuses mount points, including Linux bind mounts on
the same device, and unlinks symbolic links without following them.

The target takes deployment and startup locks, rechecks the identity and
renames the home before removing it. If removal is interrupted after the
rename, the reported sibling directory contains the remaining files. A new
deployment at the original path is independent. The operator's profile,
external systemd units and Podman volumes have separate lifetimes.
For an upgrade or repair, reuse the existing home. [Recovery recipe](../cookbook.md#recover-after-a-new-runtime-rejects-the-active-release)

### Proposed group deployment

A shared server alias can identify a deployment group. The proposed content
sync and release operations would resolve that alias once, display the selected
DIDs, and use that snapshot throughout the operation. Each target needs an SSH
destination and a server home. The default would use an advertised hostname
with the operator's SSH configuration and agent. A server configuration could
specify a management destination such as `deploy@web-a-admin:2222`. A target
with several plausible endpoints would need an explicit choice. Before writing,
the deployment tool would verify the DID in the remote home.

Content sync could run against the selected targets concurrently with a worker
limit, report the outcome per DID, and retry failed transfers. Release publishing
also changes executing code. It could start with one target, wait for readiness,
and proceed in batches. On failure it would stop scheduling new batches and
report the active revision on each target so the operator could resume or revert.
These are design proposals for group operations.

### Compose a target-native image

From a project with `gerbil.pkg` and its `build.ss`, run

```sh
gerbil ensemble server image site.ss localhost/garden/site:v1
gerbil ensemble server image --ssh builder@armhost site.ss localhost/garden/site:v1
```

Locally the build uses the project working tree and its container ignore rules.
Choose `--ssh` whenever you want the build and its resulting tag on another
machine, including one with the same CPU architecture. The SSH form streams a Git
archive of the committed project at HEAD. The target
needs Gerbil, Podman, SSH access, and the appropriate Gerbil installation image.
It runs the same composition command on that machine. `--base IMAGE` selects a
local base on the builder. By default the builder uses its installation's
`share/images/alpine/gerbil.id` and loads the adjacent archive when necessary.
Podman uses `--pull=never`. Package dependencies follow the project's
`gxpkg deps install` policy.

Inside the build stage, `gxpkg deps install` and `gxpkg build` produce modules
for that image's native toolchain. The final stage adds the release under
`/opt/ensemble/release` to the same base. Each builder keeps its resulting
tag locally. The SSH command builds the image; starting it on the target is a
separate operation.

### Run a composed Server

On the target, create a Podman secret named `ensemble-site-key` from the
Server's passphrase file. The file contents, including any trailing newline,
are the exact keystore passphrase. Keep this secret for subsequent launches.

```sh
podman secret create ensemble-site-key ./site.passphrase
gerbil ensemble server run-image --operator "$OPERATOR_DID" -- \
  site localhost/garden/site:v1 -p 8443:8443
```

The instance name selects the container (`ensemble-site`), its persistent
volume (`ensemble-site-home`) and its secret. The Server home is created
at `/data/server` inside that volume. The arguments after the tag are Podman
run options. Stop the instance with `podman stop --time 60 ensemble-site`.
Start the next image with the same instance name to reuse its identity,
configuration history and service data.

For a foreground run in a transient scope, add `--systemd-scope` on the target:

```sh
gerbil ensemble server run-image --systemd-scope --operator "$OPERATOR_DID" -- \
  site localhost/garden/site:v1 -p 8443:8443
systemctl --user status ensemble-site.scope
```

This requires a running user systemd manager (254 or later) and delegated
cgroups. Podman places its monitor and payload under the scope. Scope creation
errors are returned to the caller. [systemd-run](https://www.freedesktop.org/software/systemd/man/latest/systemd-run.html)
and [podman run](https://docs.podman.io/en/stable/markdown/podman-run.1.html)
describe the underlying options.

### Run under a persistent user service

Gerbil ships `share/ensemble/systemd/gerbil-ensemble@.service`. Each instance
reads its own environment file. For a Server called `site`, put the following
in `~/.config/gerbil/ensemble/systemd/site.env`, substituting the real operator
DID and the installation's bin directory:

```ini
IMAGE=localhost/garden/site:v1
OPERATOR_DID=did:key:...
PATH=/usr/local/gerbil/bin:/usr/local/bin:/usr/bin:/bin
PODMAN_OPTIONS="-p 8443:8443"
```

Create the secret as above. Then install the template for the deployment user
and enable the instance:

```sh
mkdir -p ~/.config/systemd/user
cp /usr/local/gerbil/share/ensemble/systemd/gerbil-ensemble@.service ~/.config/systemd/user/
systemctl --user daemon-reload
systemctl --user enable --now gerbil-ensemble@site.service
journalctl --user -u gerbil-ensemble@site.service
```

The unit uses `Type=exec`, so `systemctl start` returns when the launcher starts.
The deployment records its revision after the application services report ready.
The unit restarts after failure. A stop gives the Server 60 seconds for orderly
shutdown. Change `IMAGE` and restart the unit to deploy another locally composed
tag. For unattended startup at boot, the deployment account needs a user manager
that runs before login, for example via `loginctl enable-linger`.

### Unattended native boot and restart with systemd

A deployment host needs the credential for its own server. The operator profile
and its secondary keystores stay on the workstation. After provisioning
`site`, seal its binary passphrase on the target with the agent and
`systemd-creds`. Use an SSH login with access to the target credential store.
The encryption key is selected on the **target host**. The default systemd
policy can use its TPM2, its local host key, or both.
[systemd-creds](https://www.freedesktop.org/software/systemd/man/latest/systemd-creds.html)

```sh
gerbil ensemble -p work server seal --ssh site-host --credential prod/site \
  site /etc/credstore.encrypted/ensemble-site.key
```

The native system unit runs as `ensemble`. Provision the server home at
`/var/lib/gerbil-ensemble/site` under that account, stop the initial deployment
process, and install the supplied template on the target.

```sh
install -m 644 /usr/local/gerbil/share/ensemble/systemd/gerbil-ensemble-native@.service /etc/systemd/system/
systemctl daemon-reload
systemctl enable --now gerbil-ensemble-native@site.service
systemctl restart gerbil-ensemble-native@site.service
```

The unit uses `LoadCredentialEncrypted=` and passes the credential path to
`server boot --secret-file`. Boot starts the release already selected in the
persistent home. At each service start systemd authenticates and decrypts the
host-bound blob into its service credential directory. Within the running unit
a Control restart reopens the mounted credential and the replacement retains
the PID. Plaintext bytes are wiped after unlocking the keystore. Re-enroll the
credential when moving to another machine or rotating the server passphrase.
[systemd.exec](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec)

### External deployment tools

An Ansible playbook or a Terraform/OpenTofu configuration can identify a
deployment by target and server home. The DID identifies the server across
upgrades. The release digest identifies the desired code and configuration.
Keeping these values separate lets an administrator adopt an existing server
and deploy a new revision while preserving its identity and service data.

The current CLI prints a plan for a human reader and returns the DID on a
successful deploy. An adapter needs a stable way to read the active revision
and readiness from a target, preview changes against an immutable release,
and find out what an apply actually changed. For example, after a failed
upgrade it matters whether the previous release is serving again. An apply
from a saved plan also needs to check that the observed revision still matches
under the deployment lock.

An Ansible collection could use the inventory connection and privilege
escalation on the target, report predicted changes in check mode, and leave
profile-agent interactions on the controller. A Terraform/OpenTofu provider
also needs import, refresh, and a removal policy that preserves the keystore
and application data. Both adapters should pass credential references and
keep passphrase bytes out of diffs, logs, and state. The proposed external
packages and their acceptance tests are tracked in
[Gerbil issue #1524](https://git.cons.io/mighty-gerbils/gerbil/issues/1524),
including the [proposed JSON output contract](https://git.cons.io/mighty-gerbils/gerbil/issues/1524#issuecomment-3190).

### Enroll a running server

A deployed Server trusts its operator DID for incoming delegations. It also needs credentials to authenticate as the Server to other Hosts. Request transport authority for its DID. Include the publication protocol for a Server that publishes to a registry.

```sh
gerbil ensemble -p work server enroll --duration 8h --ssh site-host ensemble/site "$SITE_DID"
gerbil ensemble -p work server enroll --duration 8h "$DEV_HOME" "$DEV_DID" /ensemble/resolver/register/v0
```

The agent prompts for each protocol and expiry. The CLI forwards the signed delegations over SSH or the local deployment control socket. The runner checks the recipient, signature chain, and delegation type before saving them as output anchors. Those grants survive restart until expiry. Repeat enrollment to renew them.

# Ensemble Cookbook

These recipes use the garden site from the Ensemble Tutorial. We run the
shell commands on the workstation, from the Git checkout that contains
`site.ss`. The examples use the operator profile `work`, its running agent,
and a native server at `spark.lan` with home `ensemble/site`. The collaboration
examples also use Fare's profile. For the default profile, omit `-p work`.
[Ensemble Tutorial](../../../doc/tutorials/ensemble.md) ·
[gxensemble command reference](../../tools/gxensemble.md)

## Move to a new workstation

We can move our operator profile and named consoles to a new workstation
while the site keeps serving on Spark. We copy the workstation inventory
and credentials, leaving the release history and application data on Spark.

| What to keep | Where to find it |
| --- | --- |
| Operator inventory and identity | The whole profile directory, normally `~/.config/gerbil/ensemble/work/`. It contains `deployments/` (SSH destination and home by server name), `deployment-credentials/` (which credential name to use), `aliases`, the address book in `addr/db`, the capability database in `cap/db`, and named consoles under `console/`. |
| Credential stores | The profile includes its master `keys/`, the `keystores` attachment list and any stores created under `stores/`. Run `gerbil ensemble -p work keystore list` with the agent running. Include any attached directory outside the profile in the backup and restore it at the path the attachment resolves to. |
| Desired deployment | The project checkout with the server declarations, source and content. Keep it in version control and save any unpublished changes separately. |
| Actual deployment | Each target machine's server home. For example, `ensemble/site` on Spark contains `config`, `services`, service directories, and `deploy/` with the current revision, active release, previous revision when available, and staged releases. Back up the whole home. Include external content, bind mounts and database volumes separately. |

Before moving, run the following on the old workstation. Keep this inventory
with the backup. A relative SSH home is relative to the remote login
directory. A target marked `local` lives on the old workstation itself.
For a shared inventory, keep the server name, expected DID, SSH destination,
server home and credential *name* alongside the declaration in the team's
operations repository. The [Git inventory recipe](#collaborate-on-a-deployment-with-git)
shows how a colleague uses those details from their own profile.

```sh
gerbil ensemble -p work identity show
gerbil ensemble -p work server list
gerbil ensemble -p work keystore list
```

For a file-level copy, close the profile's consoles and agent first so that
the databases and keystores are consistent. Restore into a fresh directory
with the original permissions. For example, on the new workstation, with
the old profile in its default location:

```sh
base="${XDG_CONFIG_HOME:-$HOME/.config}/gerbil/ensemble"
install -d -m 700 "$base/work"
rsync -a --exclude='/agent.sock' thinker0.lan:.config/gerbil/ensemble/work/ "$base/work/"
gerbil ensemble -p work identity show
gerbil ensemble -p work server list
gerbil ensemble -p work server status --server site
```

Compare the operator DID and inventory with the saved values. Restore any
SSH aliases and access needed by the saved destinations, then start the
agent on the new workstation. Session approvals and sockets are recreated.
For a local development server, copy its home consistently as a separate
step if we also intend to move the server. A `local` inventory entry on the
new workstation addresses its own filesystem. The directory overrides and
XDG defaults are in [Where state lives](../../tools/gxensemble.md#where-state-lives).

Moving a server itself also requires a consistent copy of its application
data and a way to unlock the restored home. On a systemd host, record the
unit and its credential configuration separately. A credential sealed to
the old host may need to be sealed again on the new one.
[Native systemd credentials](server/deployment.md#unattended-native-boot-and-restart-with-systemd)

### Rebuild a missing deployment inventory

If our profile has lost its list of deployments, we can ask each running
native server for its contact information and save it again. We need its
SSH destination and home from our notes, provisioning configuration or a
fellow administrator.
Read the status first and check the DID against a trusted record, then save
the live contact:

```sh
gerbil ensemble -p work server status --ssh spark.lan ensemble/site
gerbil ensemble -p work server contact --save --ssh spark.lan ensemble/site
gerbil ensemble -p work server list
gerbil ensemble -p work addr lookup site
```

`contact --save` records the destination and home in the profile and adds
the server's DID, announced addresses and aliases to its address book.
For a stopped native server, `status` can read the home on disk. Saving
its contact requires the runner to be up. On the next operation that
requires an unlock, supply the original credential name once, for example
`--credential site`.

There is no ensemble-wide inventory to download. A registry can resolve
published names and addresses, but has no record of our SSH logins, home
paths, private aliases, console state or credential selections. Those
workstation details come from the profile backup or must be entered again.
Rebuilding an inventory leaves the releases and application data on the
server in place.

## Share server unlocks with a fellow administrator

We can give Fare the credential he needs to unlock `site` on Spark while
each of us keeps our own operator identity. We export the single
`server/site` credential and Fare attaches it to his profile.

Fare has his own agent and SSH access as the account that owns the server
home. Along with the encrypted export, we give him the SSH destination,
home, expected server DID and public deployment operator DID.

1. With our agent running, export just the site's credential to a new
   directory. Choose a fresh export passphrase at the agent prompt.

   ```sh
   gerbil ensemble -p work identity show
   gerbil ensemble -p work keystore export server/site ./site-unlock
   ```

   In this example `work` provisioned the site, so `identity show` prints
   the public DID Fare should use as `DEPLOYMENT_OPERATOR_DID`. The server
   also records this DID in `deploy/state`.

2. Transfer the encrypted directory to Fare and deliver its passphrase
   through a separate channel. Fare puts the directory in a permanent,
   private location and attaches it with his own agent running:

   ```sh
   gerbil ensemble -p fare keystore attach server/site "$HOME/ensemble-stores/site-unlock"
   gerbil ensemble -p fare keystore list
   gerbil ensemble -p fare server status --ssh spark.lan ensemble/site
   ```

   Fare checks the reported DID against the one we gave him. With the site
   running, he saves its contact in his own inventory:

   ```sh
   gerbil ensemble -p fare server contact --save --ssh spark.lan ensemble/site
   ```

   His master keystore remembers the export's unlock passphrase. The
   attached directory stays at that path and belongs in his backups.

3. When the site next needs starting, Fare can use the saved location,
   the existing deployment's public operator DID, and his copy of the
   site's credential:

   ```sh
   gerbil ensemble -p fare server start --server site \
     --operator "$DEPLOYMENT_OPERATOR_DID" --credential site
   ```

The deployment checks the recorded operator DID. Access to the host and
the ability to unlock its keystore are what let Fare start it. A person
with both can use the server's private key, so share the unlock only with
administrators who need that access. For a colleague who just needs to
inspect or use the running server, issue a server-scoped grant to their
own DID. [Granting capabilities](../../tools/gxensemble.md#granting-providing-and-requiring-capabilities)

For a team managing several credentials already filed under
`server/prod/`, export and attach `server/prod` on both sides instead.
For a credential named `server/prod/site`, the CLI selection is
`--credential prod/site`. Each export is a snapshot. Newly created or
rotated credentials require a new handoff.
[Profile keystores](agent.md#profile-keystores)

## Collaborate on a deployment with Git

Two operators can use Git to agree on what to publish and see which
revision the other deployed. Here we share the garden repository with
Fare and update `site` from separate workstations using our own profiles.

The same layout works for a team. Each operator uses their own profile
and receives access to the servers they manage. Give each server a named
section in `ops/targets` and its own release record, for example
`ops/site.deployed` and `ops/staging.deployed`. Operators can publish to
different servers independently. For the same server, agree who will
publish and record the result before the next operator takes over. Two Git
pushes can be ordered differently from the deployments they describe.

### Record the target once

From the garden checkout, set `SITE_DID` to the server DID verified at
provisioning. Here `work` is the profile that provisioned it. Use the
SSH account that owns the home on Spark (`garden` in this example).
Git's config-file syntax lets both administrators read the inventory from
shell scripts. The credential entry is the name used by the agent.

```sh
mkdir -p ops
git config -f ops/targets site.ssh garden@spark.lan
git config -f ops/targets site.home ensemble/site
git config -f ops/targets site.did "${SITE_DID:?Set SITE_DID to the verified server DID}"
git config -f ops/targets site.operator "$(gerbil ensemble -p work identity show)"
git config -f ops/targets site.credential site
git add -- ops/targets
git diff --cached
git commit -m 'Record the garden site deployment target'
git push
```

Each administrator can use their own SSH key to reach the deployment
account. A relative home resolves under that account, and the native
control socket checks its directory owner.
Use a private repository if hostnames and topology are internal. Keep
profile directories, keystores and exports, passphrases, grant files and
live server homes outside the tracked files. Back up application databases
and volumes on the deployment host separately.

### Connect a second workstation

Fare clones the repository, or runs `git pull --ff-only` in his existing
checkout. With access to the remote home, he can check the deployment
before requesting any unlock. Compare the DID printed by the two commands:

```sh
target=$(git config -f ops/targets site.ssh)
home_dir=$(git config -f ops/targets site.home)
git config -f ops/targets site.did
gerbil ensemble -p fare server status --ssh "$target" "$home_dir"
```

Once they match and the server is running, Fare saves the target in his
own profile. This step also imports the site's announced addresses and
aliases. It works on a fresh workstation without the first administrator's
deployment records.

```sh
gerbil ensemble -p fare server contact --save --ssh "$target" "$home_dir"
gerbil ensemble -p fare server status --server site
```

### Publish and record the running release

Review and commit the application changes as usual. From the agreed
branch, the publishing administrator
runs the following with their own profile and the
[shared unlock](#share-server-unlocks-with-a-fellow-administrator).
An SSH publish builds the committed Git `HEAD` on the target.

```sh
git pull --ff-only
revision=$(git rev-parse HEAD)
owner=$(git config -f ops/targets site.operator)
credential=$(git config -f ops/targets site.credential)
gerbil ensemble -p fare server publish --server site \
  --operator "$owner" --credential "$credential" site.ss
curl --fail http://spark.lan:8080/greeting
```

After a successful publish and application check, record both identifiers.
The commit identifies the source checkout. The release ID in the status
identifies the built artifacts and configuration selected on Spark.

```sh
status=$(gerbil ensemble -p fare server status --server site) &&
  printf 'Git commit %s\n%s\n' "$revision" "$status" > ops/site.deployed
git add -- ops/site.deployed
git diff --cached
git commit -m 'Record the release serving the garden site'
git push
```

On the other workstation, pull the record and compare it with
`server status --server site` before the next change. A manual revert or
another deployment can make the Git record stale. If the release IDs differ,
check what happened on the host before publishing, then update the record.

## Restart the running release

When we need to restart `site` on its current release, we can do it from
the workstation and verify that the application serves requests again.

```sh
gerbil ensemble -p work server restart --ssh spark.lan --credential site ensemble/site
gerbil ensemble -p work client inspect site info
curl --fail http://spark.lan:8080/greeting
```

The CLI arranges the unlock credential, requests a restart through Control
and waits for the services to be ready. Inspect reports the Server DID and
version. The HTTP request exercises the application itself.

The profile remembers the credential name after a successful agent-backed
operation for this Server, SSH destination and absolute home. On subsequent
runs we can omit `--credential site`. The passphrase stays in the keystore.
An explicit `--credential prod/site` selects a different entry and becomes
the default for this destination once the operation succeeds.

## Upgrade a native Server to a new Gerbil runtime

To upgrade Gerbil on Spark, we build a matching application release while
the old site serves traffic, then switch the existing server home to the
new runtime and release.

The loader checks the Gerbil version and architecture of native modules.
A Control restart reuses the running server's saved executable and active
release. Keep the old installation and its matching release available
until the new one is serving.

1. **Build on the target while the old site is live.** After installing the
   new runtime, check what a noninteractive SSH command will use. Commit the
   application changes we want to ship. `bundle` sends Git `HEAD` and builds
   the dependencies and application modules on Spark, even when the
   workstation and Spark have different architectures.

   ```sh
   ssh spark.lan 'command -v gerbil && gerbil version'
   gerbil ensemble -p work client inspect site info
   bundle="garden-upgrade-$(date +%Y%m%d-%H%M%S)"
   gerbil ensemble -p work server bundle --ssh spark.lan site.ss "$bundle"
   gerbil ensemble -p work server plan --ssh spark.lan --home ensemble/site "$bundle"
   ```

   Record the running DID and version from Inspect. The bundle directory is
   on Spark. If the build or plan fails, we can correct it while the old
   Server continues to handle requests.

2. **Switch to the staged bundle.** Once the plan looks right, stop the old
   process and deploy the exact bundle we reviewed. These two commands are
   the downtime window. Deploying into the same home preserves the identity,
   keystore and service data.

   ```sh
   gerbil ensemble -p work server stop --ssh spark.lan ensemble/site
   gerbil ensemble -p work server deploy --ssh spark.lan --credential site \
     --home ensemble/site "$bundle"
   ```

3. **Verify the replacement.** Inspect should report the original DID and
   the newly installed version. Verify that the application serves a request.

   ```sh
   gerbil ensemble -p work client inspect site info
   curl --fail http://spark.lan:8080/greeting
   ```

## Recover after a new runtime rejects the active release

If a server reports `release and runtime differ` after an upgrade or
reboot, we can recover by publishing a compatible release into its
existing home. This preserves its identity, deployment history and
service data.

For the tutorial's native process, check out the application revision we
want to run. From that checkout on the workstation, publish to the existing
home and verify both the DID and an application request:

```sh
gerbil ensemble -p work server publish --ssh spark.lan --credential site \
  --home ensemble/site site.ss
gerbil ensemble -p work client inspect site info
curl --fail http://spark.lan:8080/greeting
```

A stopped deployment should show `(start)` in its plan. If we see
`(create "site")`, the command selected a new home. Use `server bundle` and
`server plan` separately as in the upgrade recipe to inspect the destination
before applying it.

With the workstation CLI's saved deployment support we can record the home
once, while the Server is reachable. The profile then supplies the home and
SSH destination during recovery, even when the Server is offline:

```sh
gerbil ensemble -p work server contact --save --ssh spark.lan ensemble/site
# Later, from the application checkout
gerbil ensemble -p work server publish --server site site.ss
```

Keep a writable database in the service data directory, for example
`svc/app/httpd/v0/state.sqlite`. Deployment reconciles the configuration
and content paths recorded in the release. It leaves application-owned
files outside those paths alone. A running application can still migrate a
database when its new code starts; rolling back the release does not undo
those migrations.

If an existing application writes SQLite files in a content directory, check
how that directory is updated. A bundled deploy touches paths listed in
the old or new manifest. An external-content sync with `--delete` can remove
any target-only file in its destination tree. Before using that sync, stop
writers, take a SQLite backup, restore it outside both the web root and
the sync tree, and verify the application against the restored database.
A WAL can contain committed transactions. Copying only the main database
file can lose those writes. [SQLite backups](https://sqlite.org/backup.html) ·
[SQLite WAL files](https://sqlite.org/wal.html#the_wal_file)

If systemd owns the process and the previous Gerbil installation is
available, we can bring the old release back up under its matching runtime.
For the supplied native unit, use a service override to put that version's
`bin` first in the unit's `PATH`, then restart the unit. This keeps systemd
in charge of the process, the same state directory and its mounted unlock
credential. [Native systemd service](server/deployment.md#unattended-native-boot-and-restart-with-systemd)

## Diagnose a REPL version mismatch

When the remote REPL refuses a session after an upgrade, we can compare
the Gerbil version that expands our input locally with the version that
evaluates it on the server. Run both forms at the local `ensemble>` prompt.

```scheme
(gerbil-version-string)
(inspect "site" 'info)
```

The REPL compares the full version strings. Align the two installations and
reopen the console after upgrading the workstation. For builds we know are
compatible, we can bypass the version check for one session with
`(repl "site" check-version: #f)`. The architecture check on native module
uploads still applies. [REPL frontend](client/repl.md)

## Diagnose a publish that unexpectedly tries to create the site

If the plan prints `(create "site")` for a site already serving traffic,
check the SSH destination and server home before retrying the publish.
An explicit `--home ensemble/site` without `--ssh` selects a directory
on the workstation, where a second server can collide with `dev` on port 8443.

```sh
gerbil ensemble -p work server contact --ssh spark.lan ensemble/site
gerbil ensemble -p work server publish --ssh spark.lan --home ensemble/site site.ss
```

Check the contact's DID and announced addresses before publishing. If startup
fails, look in `deploy/runner.log` under the home on the machine where the
command tried to start the Server. For example, `Address already in use`
means a local socket bind failed.

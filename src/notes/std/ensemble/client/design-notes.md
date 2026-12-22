# Ensemble client decisions — 2026-11-15

`:std/ensemble/client` is the adjunct to `:std/ensemble/server`. It provides easy
configuration and construction of lightweight outbound-only Hosts for both
programmatic use and gxensemble. A client brings no service tree and opens no
network listener. Its primary interaction uses a persistent profile with a
user-chosen semantic name: the [client data directory](../../../../std/ensemble/client/config.md#client-directory), containing `config`,
`keys/`, `cap/db` and `addr/db`. XDG places standalone clients and servers
in separate directories. Creation requires a fresh home. Ephemeral identities are not the default:
capabilities need a stable identity to remain useful between sessions.

`create-client!` provisions identity and storage once. Offline scoped utilities
expose the existing keystore, UCAN context and simplified Resolver facade for
credential and route administration. `ClientConfig` persists name, identity,
HostConfig and resolver upstreams. Relative database paths expand from the home
on read. `new-client directory passphrase` opens existing storage and takes an
exclusive lifetime lock; `Client.close` releases Host, keys and ownership.
`open-client name passphrase root: #f` resolves the profile through
`client-directory` and opens it by semantic name.
`call-with-client` opens the named profile, passes it to the callback, and
closes it on return or error. `with-client` establishes the service-facade
context for an already-open client in a fresh joined actor so a caller's
cached ActorHost cannot leak into the client interaction.

## Operator identity and agent

The CLI starts with `identity new <profile>` and
`--profile <profile> identity show`. A profile is a named operator identity. The CLI selects it by name with
`-p NAME` or `--profile NAME`, defaulting to `default`. The agent,
console, and client commands share this selection. Each agent listens on
the socket for its own profile. `--profile-dir DIR` relocates the selected
profile, retaining its name.
Its default home is `$XDG_CONFIG_HOME/gerbil/ensemble/<profile>`,
with `~/.config` as the default config root. Each profile contains:

- `config` for the operator DID and profile settings, including upstream registries.
- `keys/` and `cap/db` for the operator's keystore and capability context.
- `addr/db` for the user's saved contacts, aliases, and bootstrap addresses.
- `console/<name>/` for each provisioned console's Client configuration,
  keystore, capability database, and local resolver state.

An ephemeral Client opens the selected profile's `addr/db` directly. Saving
a contact from an ephemeral console makes it available in the next session.
The session key and its delegated capabilities live in memory.

For a named console, the planned Client option is to inherit the current
profile's address book. At creation,
store the preference in the named console's configuration. At open, allow a
per-session override. Enable it by default for consoles created under a profile.
A standalone Client can still use its own book independently.

At open, take a snapshot of the profile's static contacts and make them available
alongside the console's own contacts before the resolver admits upstreams.
For the same DID, combine saved aliases and deduplicate addresses, preserving
console address preference ahead of inherited addresses. For a saved alias,
collect the distinct DIDs from both books; a single-target command reports
ambiguous matches. Resolve other names through the usual discovery path.
The snapshot lasts for the session. Reopening picks up profile edits and
deletions. Console edits go to its own book, and discovered routes keep their
normal lifetime. The inherited snapshot can be discarded without editing
either database.

### Local store commands

Use the same `addr` and `cap` command groups for either persistent home.
`--profile work` selects the operator's stores. Adding `--console inventory`
selects the stores in `work/console/inventory/`. Direct administration acts on
the selected store, even if the running console also sees inherited contacts.
These commands work locally with Servers stopped. Address-book operations
can open the selected database directly. Operations that require an unlocked
keystore use the agent.

- `addr list` lists saved contacts; `addr show DID` returns addresses and
  aliases; `addr lookup ALIAS` prints each matching DID with its addresses. `addr set` replaces a
  DID's saved addresses and aliases, and `addr remove DID` clears that
  static contact. Reuse address-book operations and add static enumeration
  there for listing.
- `cap root list|add|remove` manages trust roots. Listing includes implicit
  roots by default; additions and removals apply to explicit roots.
  `cap input list|add|remove` manages input trust anchors;
  `cap output list|add|remove` manages delegations used for outgoing calls.
  Anchor additions take a signed token and use the existing context validation.
  Removing an anchor changes local policy; already-issued tokens keep their
  original expiry.

Server provisioning uses the [server data directory](../../../../std/ensemble/server/config.md#server-directory).
Resolve the profile, console, and Server homes independently and support
explicit directory overrides. The Client library's existing explicit-directory
constructor can open a console at the computed location.

The first agent runs in the foreground. A Client submits its DID, requested capabilities,
and expiry over a local socket and waits for a decision. The agent serializes
terminal prompts, lets the operator approve a subset, and signs the resulting
delegations. Use a per-profile socket under the user runtime directory with an
explicit socket path override.

### Initiating a grant request

The Client requests one hour by default. `with-grant-duration` scopes an override
to an operation or script. Each request computes its absolute deadline at the
time of issue. The operator sees the recipient DID, locally saved contact names,
protocols and requested expiry, and may shorten or deny the request.

For the metashell we want the operation that needs authority to trigger grant
acquisition. Opening a shell may need a connection grant, an actor-stream grant
and an Exec grant. Existing suitable credentials and execution-specific tickets
suffice without prompting. Try the current credentials first. A verified
pre-dispatch refusal lets the calling actor ask its dynamically bound
`current-ensemble-auth-agent` and retry with the grant cached as an output
anchor in the active UCAN context. The same call can discover further
requirements. A repeated refusal for the same peer and protocol propagates.
Timeouts and uncertain publication cannot establish whether Exec already
started a process. Bind `current-ensemble-auth-context` around the outer
metashell command so approval prompts can explain the operation in the user's
terms. See [Ensemble authorization](../../../../std/ensemble/auth.md).

### Keystore unlocks

The agent also handles unlock prompts on its own terminal. At startup the
operator unlocks the profile keystore. Keep that handle in the agent and use
it for signing. A console asking for a grant receives the signed delegation.
An ephemeral Client generates its session key in memory.

For a named console, the Client owns its keystore handle. The foreground agent lets an operator authorize the local opener to receive that
console's passphrase over the private agent socket. Offer to remember a
successfully verified passphrase for this agent session. Key the cache by
profile, console identity, and resolved keystore directory. A failed unlock
evicts a stale entry and allows a fresh prompt. An explicit forget operation
or agent exit clears cached passphrases; an already-open Client retains its
handle until it closes. Reusing an unlock leaves each UCAN grant decision and
expiry intact. The operator can also save a verified console passphrase in the encrypted profile
keystore. Agent-created consoles use a random 32-byte passphrase saved there
during creation. Index saved credentials by console DID so that a profile
and its consoles can move together. After a restart, entering the profile
passphrase suffices. The agent still asks for consent to release a saved
credential. Forget clears session approval and leaves the durable entry available.

**Follow-up: detached approval.** Keep the same Client request and response
when the agent runs detached. A configurable external helper presents the
request and returns the operator's decision. A graphical helper integrated
with the XDG desktop is one option. Signing stays in the agent. A cancelled
prompt or a failed helper yields no grant.

### Agent protocol and library

Put the public client API in `:std/ensemble/agent`, the versioned request and
reply types and socket codec in `:std/ensemble/agent/proto`, and the listener,
serialized approval, signing, and unlock cache in `:std/ensemble/agent/server`.
See the [agent API and wire protocol](../../../../std/ensemble/agent.md). The foreground tool supplies the terminal prompt procedure. An application
can request a delegation before it starts its Host.

Use one request and one reply per connection to the profile's private Unix
socket. The request carries a protocol version and a typed operation. Bound
the frame before decoding and reject unsupported versions before prompting.
The operations are:

- `identity`: return the profile name and operator DID.
- `authorize`: accept a target Client DID, requested capabilities, and expiry.
  Return signed UCAN delegations for the approved subset or an explicit denial.
- `create-console`: upon operator approval, provision a named console with a generated passphrase and return its public DID.
- `unlock`: resolve a named console in this profile and, on approval, return
  its passphrase to the local opener. Carry secret bytes in a bounded binary
  payload that the opener clears after use.
- `forget`: evict the cached unlock for the named console.

The socket identifies the operator profile. The agent resolves console homes
using its own configuration, including explicit relocations. Only the named
console unlock operation returns a credential; the operator keystore stays
open in the agent. Serialize interactive decisions so simultaneous clients
each get the answer to their own prompt. The helper for detached approval
belongs on the agent side of this boundary.

## REPL and debug console

The REPL frontend belongs in this package, at `:std/ensemble/client/repl`.
Local expansion, import/upload/reload synchronization, scripts and comma commands
are client responsibilities. No service depends on the expander runtime: the REPL
service performs raw evaluation and runtime inspection only.

The console also offers Logger file reads/tail snapshots, paginated regex search
and stoppable live records; heap summaries and stoppable aggregate-delta watching;
and thread/mutex ownership diagnostics. Runtime version checks default to enabled.
REPL and Loader operations offer an explicit expert override.

## Shell client

There is no separate Shell service. A shell client invokes Exec, which owns the
process, IO redirection, signal delivery and terminal/PTY backend. The client
forwards terminal sequences intact, manages its local terminal mode, and forwards
window-size changes. Exec must expose PTY allocation and resize for terminal mode.
Normal redirected processes and interactive stdin need not allocate a terminal.

The explicit use case is launching remote Bash in a terminal through `gxensemble`
in place of SSH. Exec includes a programmatic client facade, and the reusable
shell frontend belongs in the Client package so gxensemble can use it. This
frontend is part of the Exec deliverable, not a separate later service.

Terminal sessions pass the terminal type and initial dimensions, forward resize
events and raw terminal bytes, and restore the local terminal on exit, failure,
or disconnect. The remote process needs a controlling PTY with working job
control: Ctrl-C, Ctrl-Z, foreground/background jobs, readline and full-screen
programs must work. The client reports the remote exit status. Disconnect cleanup
is configurable, and retained executions support authorized reattachment. Explicit
detach preserves the execution; stdin EOF leaves output available; stop terminates
the execution. Retention remains bounded and cannot outlive the owning Server.
Authentication and authorization use the persistent Client identity and Exec
capabilities through the Ensemble connection.

The reusable frontend is available in [the shell client](../../../../std/ensemble/client/shell.md). The planned
`gxensemble` command will call it through a persistent Client Host.

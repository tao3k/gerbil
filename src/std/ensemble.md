# Gerbil Ensembles

A Gerbil Ensemble is an actor space that spans processes and machines. A
program can address an actor on another Host, ask it a question, and receive
the reply as an actor message. A workstation console and a production Server
can participate in the same space while running different code, listening on
different networks, and trusting different principals. Each receiving Host
decides which requests to admit.

For a practical introduction, deploy a development site and a registry, open
a remote REPL and shell, and publish a release in the [Ensemble Tutorial].
For operating an existing ensemble, see the [Ensemble Cookbook](ensemble/cookbook.md)
and the [gxensemble command reference].
The [Ensemble UCAN model] explains what a grant authorizes and how to share
access to a single Server.

## Hosts, Servers and Clients

| Term | Role |
| --- | --- |
| Host | Owns a cryptographic identity, actor registration and routing, networking, resolution, and supervision. |
| Server | Runs a Host with a persistent home and supervised services. Its DID survives process restarts. |
| Service | A named actor or supervised subtree with a configuration, working directory, and lifecycle. A versioned protocol defines the requests it accepts. |
| Client | Runs a lightweight Host with an identity and capability context. It opens outgoing connections and receives replies without a listening service tree. |
| Profile | An operator’s persistent identity, encrypted keystores, capability database, and address book on the workstation. |
| Agent | A local process that unlocks one profile and can authorize a Client without giving it the operator’s private key. |

An actor handle pairs a Host DID with an actor name, for example the DID of
`site` and `/sys/inspect/v0`. The first chooses the Host, the second chooses
a registered actor there. The envelope also specifies the protocol. Services
often use the same string for their actor name and request protocol. An actor
can also speak another protocol, such as actor control. Authority follows the
protocol used for the operation. [Host API](ensemble/host.md) ·
[Client API](ensemble/client.md)

## From an alias to a running actor

Consider `(inspect "site" 'services)` in a workstation console.

1. The Client resolves the alias to one DID. A DID identifies a public key.
   The contact can have several addresses, and an address can change while the
   DID stays the same. An ambiguous alias cannot select the target for Inspect.
2. The Host reuses a connection when it can. Otherwise its resolver supplies
   addresses and the Network dials an eligible endpoint. The peers authenticate
   their identities and establish connection authority. The Host opens an actor
   transport stream over the connection.
3. The Client sends an Inspect request with signed invocation proofs. A
   qualifying refusal can trigger an agent prompt. The Client caches newly
   approved delegations in its capability context and retries. A separate
   authority may be needed for connection, actor transport, and Inspect.
4. The receiving Host checks the peer, destination, protocol, lifetime, and
   trust chain, then delivers the envelope. Inspect obtains the service
   snapshot from its Server. The reply grant lets the service return a message
   to this Client, even when the Client is using a fresh session key.

Actor exchanges suit requests and small replies. When the payload is a file
or a log, a service can return a temporary stream protocol and a delegation
for it. In the data protocol the first accepted open consumes the one-shot
handler. A second open needs a new transfer. A connection can carry several
independently authorized streams. [Network](ensemble/network.md) ·
[Envelope authority](ensemble/host/auth.md) · [Data transfers](ensemble/svc/proto/data.md)

## Names, discovery and reachability

A Host can keep static contacts and use upstream resolvers. A Server acting
as a registry accepts registrations for discovery. A publisher periodically
refreshes the Server’s announced addresses and aliases at its configured
registries. The default refresh is ten minutes with jitter, and the default
registration lifetime is one hour. Static contacts supply bootstrap routes
when the Client must find its first registry. Permission to publish and
permission to administer a resolver are distinct operations.
[Resolver](ensemble/svc/sys/resolver.md) ·
[Publication](ensemble/host/publisher.md)

A listener describes where the process binds. An announcement describes
what a peer can dial. For example, a Server may listen on all local
interfaces and advertise a DNS name. A scoped address adds a routing
condition, as in `scope:home.example.internal!dns:site:8443`. Peers try it
only when their configured scopes include that name. A more deeply nested
network can include its parent scopes in dial order. Scope names need no DNS
registration. The DID check still applies after dialing.
[Scoped addresses and precedence](ensemble/address.md)

## Who owns authority?

A Server can trust an operator DID as a root. The operator can delegate one
protocol on one Server to another person, who can narrow it again for a
laptop. For example, a grant for Inspect on `site` stops at `site` even
when `dev` trusts the same operator. The laptop signs its own invocation
and carries the chain. The Server can verify it without contacting the
operator or adding the laptop to its configuration. A grant for connection
alone cannot start a shell. [Ensemble UCAN model] · [On-demand authorization](ensemble/auth.md)

An ephemeral console generates a fresh key and keeps its grants in memory.
A named console retains its key and grants between sessions and can use
`--cached-only` for repeatable operations. Both can use contacts from the
profile. A named console’s own contacts take precedence. The agent can
produce and unlock persistent-console and Server credentials from encrypted
profile stores. [Profiles and agent](ensemble/agent.md) ·
[Console operations](ensemble/client/console.md)

## Services and their lifetimes

See [Ensemble services](ensemble/svc.md) for the application, system and protocol modules.

The Server starts Logger first. Its supervisor starts dependencies before
dependents and waits for readiness before publishing an actor name. System
services must be ready before application services start. Restarting a
dependency stops the affected dependents in reverse order and brings them
back in dependency order. Shutdown stops application services before system
services and keeps Logger available through cleanup. The runner treats
exhausted system-service recovery as terminal. [Server lifecycle](ensemble/server.md) ·
[Supervision](ensemble/host/supervisor.md)

| Service | What we use it for |
| --- | --- |
| [Logger](ensemble/svc/sys/logger.md) | Set levels, manage sinks, stream filtered records, retrieve a log file, and search snapshots through an expiring cursor. |
| [Control](ensemble/svc/sys/control.md) | Request orderly shutdown or process replacement and start or stop services. A restart acknowledgement means the runner accepted the request. |
| [Inspect](ensemble/svc/sys/inspect.md) | Inspect aliases, service status, registered actors, connections, active streams, platform and build information. |
| [Resolver](ensemble/svc/sys/resolver.md) | Look up addresses and aliases, maintain static contacts, and configure upstreams. Registry participation is configured separately. |
| [FS](ensemble/svc/sys/fs.md) | Work with files beneath named roots and issue upload/download transfers. The default shared root is available to other services. |
| [Loader](ensemble/svc/sys/loader.md) | Upload native modules, list and delete uploads, load them, and inspect loaded modules. Uploads persist across restart. |
| [REPL](ensemble/svc/sys/repl.md) | Evaluate locally expanded code remotely and inspect the running process. The debugging frontend runs on the Client. |
| [Exec](ensemble/svc/sys/exec.md) | Run and supervise processes, attach terminals, inspect executions, deliver signals, and manage supported module, subserver or container launches. |
| [Cap](ensemble/svc/sys/cap.md) | Administer the Server’s live roots and anchors and issue grants under the Server identity. A Server can explicitly expose this administrative facade as a service. |

The native deployment runner starts Logger, Control, FS, Loader, Inspect,
Resolver administration, Cap, Exec, and REPL by default. Production Servers
therefore support live debugging when the caller has the corresponding
authority. Embedders can choose their own system and application factories.
The actor name `/app/httpd/v0`, for example, can designate a configured
application service. A client shell uses Exec’s terminal mode.
[Shell frontend](ensemble/client/shell.md) · [REPL frontend](ensemble/client/repl.md)

## Provisioning, deployment and state

On Linux a new server lives in `~/.local/share/gerbil/ensemble/servers/<name>`
by default. An absolute `XDG_DATA_HOME` selects the data directory on any
platform. Outside Linux, the fallback is `(gerbil-path)/ensemble/<name>`.
The CLI records the home in the operator profile.
[Where state lives](../tools/gxensemble.md#where-state-lives)

The server's `config`
records its semantic name, identity and Host settings. The private key lives
in `keys/`, trust and saved tokens in `cap/db`, and contacts in `addr/db`.
Each service runs in its own directory under `svc/`. Slashes in its name
become directory components. The service can read its `config` and keep
application data alongside it. [Server layout and configuration](ensemble/server/config.md)

A declaration describes service factories, settings, dependencies, and
content. It can use ordinary Gerbil to compute these values. Bundling
records the native artifacts in dependency order. On startup the runner
loads the **active release**, then constructs the declared services. Older
releases remain on disk for revert. Identity, trust, and service data
belong to the Server home and survive selecting a new release. Revert
restores managed code, configuration, and bundled content. Application
database migrations and independently synchronized directories require
their own recovery procedure. [Release and deployment semantics](ensemble/server/deployment.md)

Native deployment can build over SSH on a machine with a different
architecture. Podman composition can build a target-native image with the
application dependencies. Exec also supports managed subservers and, when
enabled, containers and containerized subservers. These are different
ownership arrangements. A deployed Server is operated through its runner or
service manager. An execution belongs to its parent Server and stops with it.
[Deployment options](ensemble/server/deployment.md) · [Execution lifetimes](ensemble/svc/sys/exec.md)

[Ensemble Tutorial]: ../tutorial/ensemble/README.md
[gxensemble command reference]: ../tools/gxensemble.md
[Ensemble UCAN model]: ensemble/ucan.md

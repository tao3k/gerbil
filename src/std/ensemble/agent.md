# Operator profiles and the local agent

## Overview

An operator uses a named profile to authorize Clients. The foreground agent holds the unlocked operator keystore and uses its capability context to sign delegations. Any process that can access the socket runs with the operator's local account privileges. A remembered console unlock is available to those processes for the lifetime of the agent.

```scheme
(import :std/ensemble/agent)
```

### Running an agent

```sh
gerbil ensemble identity new work
gerbil ensemble --profile work identity show
gerbil ensemble -p work agent
```

Creation reserves the profile directory and prints its public DID. The default profile name is `default`. The profile uses the existing Client configuration and storage format. Each home contains `config`, `keys/`, `cap/db` and `addr/db`. Global options precede the command. `-p NAME` and `--profile NAME` select the profile by name. Each foreground agent serves one profile. Agents for `work` and `personal` can run concurrently and listen at separate sockets. The console and client commands use the same selector; omitting it selects `default`. An absent profile is an error. Use `--config-dir DIR` for the directory containing profiles, `--profile-dir DIR` to relocate the selected profile to an exact home, and `--agent-socket PATH` for an explicit endpoint. The terminal handles passphrase entry and grant decisions.

The foreground agent sets the terminal title to `ensemble agent | NAME` and
adds a 🔑 while it needs a response. Capability paths, caller descriptions
and credentials stay out of the title. Use `agent --no-title` to leave
title management to the terminal. [Command reference](../../tools/gxensemble.md)

### Profile keystores

We unlock the master keystore in `keys/` once when starting the agent. It holds
our operator identity and the unlock credentials for attached keystores under
`keystore/<prefix>`. The profile's `keystores` file maps prefixes to directories.
The agent opens each attached store and wipes its temporary unlock bytes.
An unavailable configured store prevents startup, so a missing deployment
volume cannot cause the agent to generate a different server credential.

The first server provisioned through the agent creates a secondary store for
`server` if its name has no more specific attachment. Its unlock passphrase
is random and stored in the master. Each new server and persistent console gets its own random passphrase without an entry or approval prompt. An existing server credential requires release approval even if the request asks to provision a new server.
For `server/prod/web`, the most specific attached prefix handles both reads
and writes. Existing consoles use the master unless we attach a console store.
Prefixes use complete slash-separated components. An internal alias can use
the same spelling, but changing a resolver entry cannot grant access to a
credential. UCAN broadcast permissions require their own signed grants.

```sh
gerbil ensemble -p work keystore new server/prod
gerbil ensemble -p work keystore list
gerbil ensemble -p work keystore export server/prod ./prod-export
gerbil ensemble -p ops keystore attach server/prod ./prod-export
```

An export creates a standalone encrypted keystore directory. We choose its
passphrase at the agent terminal and transfer the directory and unlock
passphrase to the other administrator through appropriate channels. Attachment
asks for that passphrase once. Later agent starts unlock it with the profile
master. Copies are independent snapshots. The export contains just the selected
passphrases. Each administrator retains their own signing identity.

The deployed server keeps its private identity key in its own home. Backing up
the encrypted home together with a recoverable unlock credential lets us move
the same DID to another machine. Possession of a credential export by itself
does not recreate a lost private key. Hardware-backed operator authentication
is a follow-up. [Hardware key support](https://git.cons.io/mighty-gerbils/gerbil/issues/1521)

For a server prompt we can enter `yes` once or `regex server/prod/[^/]+` to
approve matching server names for this agent session. The expression matches
the entire name and must match the current request. To approve all passphrase
operations for this session, start `gerbil ensemble -p work agent
--auto-confirm-passphrases`. Capability grants still use the grant prompt.

### Local protocol, version 1

```scheme def
(def (new-profile-auth-agent (socket : :string))
  => AuthAgent)
```

One Unix stream carries one request and its reply. Each frame starts with a four-byte big-endian length, from 1 to 131072, followed by its payload. Control frames contain UTF-8 JSON arrays. The socket directory must be private and owned by the account running the agent. An exclusive sidecar lock lets the next agent reclaim its socket after a crash.

| Request | Success reply |
| --- | --- |
| `[1,"identity"]` | `[1,"ok",profile,did]` |
| `[1,"authorize",audience,[protocol,...],expiry]` | `[1,"ok",token,...]` where each token is a base64-encoded serde UCAN |
| `[1,"authorize",audience,[protocol,...],expiry,peer,required,description]` | Same reply. The prompt includes the triggering peer, minimum expiry and caller-supplied description when available. |
| `[1,"import-grants",kind,[token,...]]` | `[1,"ok"]` after checking the batch. `provide` installs output anchors. `require` prompts before installing input anchors. |
| `[1,"create-console",console]` | `[1,"ok",consoleDID]` after the operator approves creation |
| `[1,"unlock",console]` | `[1,"ok"]` followed by one raw passphrase frame |
| `[1,"forget",console]` | `[1,"ok"]` |

A refusal yields `[1,"denied"]`. Invalid requests and failed operations yield `[1,"error"]`. A grant request accepts up to 64 protocol paths of up to 512 characters and an absolute expiry in Unix seconds. The operator selects each protocol and may shorten the expiry. Before signing, the agent checks that each selected scope covers a requested protocol and that the expiry falls within the request.

The agent prints the full recipient DID and its locally saved aliases from the selected profile. An unrecognized recipient appears as `no saved alias`. The operator sees the requested UTC deadline and approximate time remaining before choosing which protocols to grant.

`(new-profile-auth-agent socket)` constructs an `AuthAgent` for the
`current-ensemble-auth-agent` parameter. It asks for one protocol using the
current grant duration. The prompt identifies the triggering peer and the minimum expiry for the operation. The approved delegation binds the protocol to that peer’s DID. See [on-demand actor authority](client.md#on-demand-actor-authority).

At the terminal, press Enter to keep the requested expiry, or enter Unix seconds, a UTC date such as `2030-04-15` (midnight UTC), or a duration such as `30s`, `5m`, or `3h` measured from the time of entry. The agent rounds a fractional expiry up to the next whole second and asks again if the result has passed or exceeds the requested expiry. [Duration and date syntax](../time/duration.md)

At the capability prompt, enter `yes` for the requested path, `no` to decline,
or an ancestor path to approve a broader delegation. For a request for
`/sys/exec/v0`, entering `/sys` grants access to that path and every service
under it, including Inspect and Logger. Entering `/` grants all protocol
paths. The agent displays the selected scope, skips subsequent requests it
already covers, and signs the approved scope with the chosen expiry. The
Client can reuse that grant when another operation falls within it.

### Exchange profile grants

For the complete trust model and the differences from UCAN-WG, see
[Capabilities in Gerbil Ensembles](ucan.md).

Suppose Alice operates a Server and wants Bob to inspect it for an afternoon.
Bob gives Alice the DID printed by `gerbil ensemble -p bob identity show`.
With her profile agent running, Alice issues the grants and sends Bob the
resulting file.

```sh
gerbil ensemble -p alice cap grant --for site --duration 4h "$BOB_DID" \
  /network/connect/v0 /ensemble/actor/v0 /sys/inspect/v0 > inspect.tokens
```

The agent asks Alice to approve the recipient, protocols, and expiry. The
file contains one base64-encoded signed delegation per line. The agent saves
each issued token in the profile’s capability database before returning it. Each grant
names Bob's profile so that he can use different console identities over
its lifetime. With his own agent running, Bob imports the file.

```sh
gerbil ensemble -p bob cap provide inspect.tokens
```

`cap provide` also reads from standard input. Multiple grant files can be concatenated.
Use `cap require [FILE]` to install input trust instead. The agent shows the
anchors for approval. Bob needs only `provide` to exercise Alice’s grant.
Alice can use `--for '*'` to explicitly issue authority for any trusting server.
The agent checks the signatures, delegation chains, expiry, and audience,
then stores the grants as output anchors in Bob's profile. Reimporting a
file is safe. An imported grant supplies outgoing proofs. A Server checks
those proofs against its own trust roots and input anchors.

When Bob's console requests Inspect, his agent can delegate to that console
using Alice's grant for the same server DID and protocol. If Bob approves an
hour and Alice’s grant has 20 minutes left, the agent includes a proof
through Alice that expires in 20 minutes. If the operation requires at least
30 minutes, the agent skips that anchor. Bob can also use `cap grant` to
delegate onward. The agent returns the direct and chained grants in
descending order of signed expiry.

[UCAN delegation](ucan/ext.md) · [Server capability administration](svc/sys/cap.md)

#### agent-authorize

```scheme def
(def (agent-authorize (socket    : :string)
                      (audience  :~ canonical-did? :- :string)
                      (protocols :  (List :string))
                      (expiry    : :integer := (requested-grant-expiry))
                      peer: (peer :? :string := #f)
                      required: (required :? :integer := #f))
  => List)
```

`(agent-authorize socket audience protocols [expiry])` returns signed DELEGATE tokens for the exact scopes the operator approved, including any selected ancestor paths. An explicit absolute Unix expiry overrides the default request duration. A refusal raises `AgentDenied`, a subtype of both `AuthorizationError` and `ContextError`. The Client can install the returned tokens as output anchors.

#### agent-create-console!

```scheme def
(def (agent-create-console! (socket : :string)
                            (name   :~ ensemble-name? :- :string))
  => (:- :string))
```

`(agent-create-console! socket name)` requests creation of a persistent console. The foreground agent generates a fresh console key and asks the selected encrypted keystore to generate and store a random 32-byte passphrase under `console/<name>` before creating the home. The reply carries only the new DID. An existing home is an error. An interrupted creation may leave an unused encrypted entry or a partial home.

#### call-with-agent-unlock

```scheme def
(def (call-with-agent-unlock (socket : :string)
                             (name   :~ ensemble-name? :- :string)
                             (proc   : :procedure))
  => :t)
```

`(call-with-agent-unlock socket console proc)` passes the console passphrase bytes to the callback and wipes them when it returns or raises. Open the console keystore inside the callback. The agent verifies the passphrase against the named console before releasing it. An existing console can enroll its passphrase at first unlock. Choose `profile` to save it encrypted, `session` to remember it in memory, or `once` to release it once. The agent also recognizes the earlier DID-based slot and verifies the saved credential against the current console before releasing it.

After an agent restart, enter just the operator passphrase. Releasing a saved console passphrase still requires approval, which can be remembered for the session. A changed console passphrase triggers a fresh prompt. Approving a release gives the local opener the ability to use that console's existing grants.

#### agent-forget!

```scheme def
(def (agent-forget! (socket : :string)
                    (name   :~ ensemble-name? :- :string))
  => :void)
```

`(agent-forget! socket console)` clears the session's remembered unlock for the console. The encrypted profile entry remains available after a fresh approval. Previously issued delegations retain their expiry.

#### run-agent

`(run-agent profile socket keys approve unlock-prompt confirm-create [console-directory: resolve])` borrows the open operator keystore, opens the profile capability context, and serves one caller at a time. The approval procedure receives the audience, requested protocols and expiry and returns the selected protocols and expiry as two values. For an on-demand request it also receives the triggering peer DID, required expiry and printable caller context. Returning an empty list denies the request.

The unlock procedure receives the console name, DID and a boolean indicating whether a saved passphrase authenticated successfully. It returns two values. The first is false to refuse, true to release the verified stored passphrase, or fresh passphrase bytes to verify and release. The second is one of `once`, `session`, and `profile`. The agent takes ownership of freshly supplied bytes. The creation callback receives a console name and returns true to approve. The optional resolver receives the profile directory and console name, allowing the operator to relocate a console.

## Exports

Import `:std/ensemble/agent` for the client operations. The server entry point
`run-agent` comes from [`:std/ensemble/agent/server`](agent/server.md).

| Binding | Purpose |
| --- | --- |
| [`current-grant-duration`](#current-grant-duration) | Read or set the default lifetime for grant requests. |
| [`with-grant-duration`](#with-grant-duration) | Override the requested grant lifetime within a body. |
| [`agent-identity`](#agent-identity) | Return the public profile name and operator DID. |
| [`agent-authorize`](#agent-authorize) | Request a grant for selected protocols. |
| [`new-profile-auth-agent`](#local-protocol-version-1) | Create an `AuthAgent` for a profile socket. |
| [`agent-create-console!`](#agent-create-console) | Ask the agent to create a persistent console. |
| [`call-with-agent-unlock`](#call-with-agent-unlock) | Call a procedure with a console passphrase and wipe it afterwards. |
| [`agent-forget!`](#agent-forget) | Forget a console unlock for the current session. |
| [`profile-directory`](#profile-directory) | Resolve a profile directory by name. |
| [`profile-console-directory`](#profile-console-directory) | Resolve a named console directory within a profile. |
| [`agent-socket-path`](#agent-socket-path) | Locate the profile’s agent socket. |
| [`run-agent`](#run-agent) | Serve requests for the selected operator profile. |

## Reference

### Implemented interfaces

The profile agent implements `AuthAgent`. It supplies credentials for the selected profile.

### Macros

#### with-grant-duration

```scheme def
(with-grant-duration duration body rest ...)
```

`(with-grant-duration duration body ...)` binds the default for the dynamic extent of the body. An existing grant keeps its signed expiry. For example, a Client that already knows the three protocols required for a shell can request them together:

```scheme
(with-grant-duration "15m"
  (agent-authorize socket console-did
    ["/network/connect/v0" "/ensemble/actor/v0" "/sys/exec/v0"] peer: server-did))
```

### Procedures

#### agent-identity

```scheme def
(def (agent-identity (socket : :string))
  => :t)
```

`agent-identity` returns the agent's public profile name and operator DID as two values.

#### agent-socket-path

```scheme def
(def (agent-socket-path (name :~ ensemble-name? :- :string)
                        (home : :string := (profile-directory name)))
  => :string)
```

`agent-socket-path` returns `$XDG_RUNTIME_DIR/gerbil/ensemble/name.sock` or `home/agent.sock` if no runtime directory is configured.

#### current-grant-duration

```scheme def
(current-grant-duration)
(current-grant-duration duration)
```

`(current-grant-duration)` returns the client's default requested lifetime in seconds, initially 3600. Set or parameterize it with a positive finite number of seconds or a duration string such as `"15m"`. Each request calculates its own deadline when issued.

#### profile-console-directory

```scheme def
(def (profile-console-directory (profile : :string)
                                (name    :~ ensemble-name? :- :string))
  => :string)
```

`(profile-console-directory profile name)` resolves a named console under `profile/console/name`. Profile and console names follow the Ensemble DNS-style name grammar.

#### profile-directory

```scheme def
(def (profile-directory (name :~ ensemble-name? :- :string)
                        (base : :string := (path-expand "gerbil/ensemble"
                                            (getenv "XDG_CONFIG_HOME" (path-expand "~/.config")))))
  => :string)
```

`(profile-directory name [base])` resolves a profile under `$XDG_CONFIG_HOME/gerbil/ensemble`, defaulting to `~/.config/gerbil/ensemble`. An explicit base replaces the entire profiles directory.

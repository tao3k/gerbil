# Podman backend

## Overview

This backend starts containers for [Exec](../exec.md) using the Server
user’s local Linux Podman engine. It prepares bind mounts and publishes
ports for subservers that listen on TCP.

The container runs on the Server machine. When comparing a remote launch with
a local invocation, check which user owns the Podman environment and which
images that user has available.

```scheme
(import :std/ensemble/svc/sys/exec/podman)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`check-podman!`](#check-podman) | Check the configured engine during service startup. |
| [`podman-volume`](#podman-volume) | Format a bind mount. |
| [`start-container!`](#start-container) | Start a container owned by a process monitor. |
| [`start-subserver-container!`](#start-subserver-container) | Mount the child home and bootstrap socket and start its runner. |
| [`subserver-port-mapping?`](#subserver-port-mapping) | Select mappings for the child's TCP listener. |

## Reference

### Procedures

#### check-podman!

```scheme def
(def (check-podman! (config : ExecConfig))
  => :void)
```

`check-podman!` runs a local engine query when the backend is enabled.
The default Exec configuration requires no Podman installation.

#### podman-volume

```scheme def
(def (podman-volume (source : :string)
                    (target : :string)
                    (mode   : :string))
  => :string)
```

`(podman-volume source target mode)` returns one Podman volume argument.
A colon in the source would introduce another field and raises a contract error.

#### start-container!

```scheme def
(def (start-container! (config : ExecConfig) (params : ExecParams) (spec : ExecContainer)
                       (mounts : List) (on-ports : :procedure := void) (announce : List := []))
  => Process)
```

`(start-container! config params spec mounts [on-ports [announce]])` resolves the image, builds create
arguments from the launch descriptor and group mounts, and returns a Process
after the container starts. The monitor holds the full container ID before
starting the attach client. Exec supplies environment entries for the container
separately from the Server environment used for engine commands.
When the launch requests ports, `on-ports` receives the resolved bindings
and their announced endpoints during startup, while the monitor still owns
the container. The optional `announce` list supplies the parent Server's defaults.

#### start-subserver-container!

```scheme def
(def (start-subserver-container! (config   : ExecConfig)
                                 (params   : ExecParams)
                                 (program  : ExecSubserver)
                                 (endpoint : rendezvous)
                                 (mounts   : List)
                                 (on-ports : :procedure)
                                 (announce : List))
  => Process)
```

Takes the Exec config, parameters, subserver descriptor, rendezvous, replica
mounts, port callback and inherited announcements. Supplies the managed
runner arguments and ensures its TCP listener has a published host port.

#### subserver-port-mapping?

```scheme def
(def (subserver-port-mapping? (program : ExecSubserver)
                              (mapping : ExecPort))
  => :boolean)
```

`(subserver-port-mapping? program mapping)` matches TCP mappings by the
subserver's internal port. A UDP mapping for the same number is independent.

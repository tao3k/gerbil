# Podman backend

Exec uses the Server user's local Linux Podman engine for container executions.

| Export | Purpose |
| --- | --- |
| [check-podman!](#check-podman) | Check the configured engine during service startup. |
| [start-container!](#start-container) | Start a container owned by a process monitor. |
| [start-subserver-container!](#start-subserver-container) | Mount the child home and bootstrap socket and start its runner. |
| [podman-volume](#podman-volume) | Format a bind mount. |
| [subserver-port-mapping?](#subserver-port-mapping) | Select mappings for the child's TCP listener. |

## Reference

### check-podman!

`(check-podman! config)` runs a local engine query when the backend is enabled.
The default Exec configuration requires no Podman installation.

### start-container!

`(start-container! config params spec mounts [on-ports [announce]])` resolves the image, builds create
arguments from the launch descriptor and group mounts, and returns a Process
after the container starts. The monitor holds the full container ID before
starting the attach client. Exec supplies environment entries for the container
separately from the Server environment used for engine commands.
When the launch requests ports, `on-ports` receives the resolved bindings
and their announced endpoints during startup, while the monitor still owns
the container. The optional `announce` list supplies the parent Server's defaults.

## Running the integration tests

Set `GERBIL_TEST_PODMAN_IMAGE` to a preloaded Linux image with `/bin/sh`,
`/bin/sleep`, `stty` and `cat`. The tests use `/usr/bin/podman` as the current
user. From the checkout, run
`./build.sh test std/ensemble/svc/sys/exec-test.ss`. The suite exercises pipe and
terminal IO, replica mounts, and cleanup after killing one of two independent
Servers.

Set `GERBIL_TEST_SUBSERVER_IMAGE` to a local Gerbil image built with the
current managed subserver module to exercise authenticated dialing, process
launch in the child and persistent identity across container replacements.

### start-subserver-container!

Takes the Exec config, parameters, subserver descriptor, rendezvous, replica
mounts, port callback and inherited announcements. Supplies the managed
runner arguments and ensures its TCP listener has a published host port.

### podman-volume

`(podman-volume source target mode)` returns one Podman volume argument.
A colon in the source would introduce another field and raises a contract error.

### subserver-port-mapping?

`(subserver-port-mapping? program mapping)` matches TCP mappings by the
subserver's internal port. A UDP mapping for the same number is independent.

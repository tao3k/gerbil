# Shell client decision

The separate `/sys/shell/v0` service draft is superseded (2026-11-15).

Shell is a client over [Exec](../../../../../std/ensemble/svc/sys/exec.md). Exec owns subprocesses, IO redirection,
signal delivery and PTY allocation/resizing. The client handles the local terminal
and forwards terminal sequences intact. See the [shell client API](../../../../../std/ensemble/client/shell.md).

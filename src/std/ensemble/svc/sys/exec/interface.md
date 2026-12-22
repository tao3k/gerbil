# Execution service interface

These types describe executable requests, process groups, attachments and
status reports. The `Exec` interface is the entry point for clients.

Begin with `Exec` to describe and launch a job. Use `Execution` for operations
on that run, and the status records when a client needs a snapshot it can
display later.

```scheme
(import :std/ensemble/svc/sys/exec/interface)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`Exec`](#exec) | Client operations for launching programs and looking up running executions and groups. |
| [`ExecConfig`](#execconfig) | Limits concurrent work and the amount of output retained for replay. |
| [`ExecContainer`](#execcontainer) | Describes a container image, its entry point and the ports to expose. |
| [`ExecModule`](#execmodule) | A portable reference to a completed deployment in the Server's share. |
| [`ExecParams`](#execparams) | Describes one launch, including the program, its arguments and its environment. |
| [`ExecPort`](#execport) | Maps a port inside a container to a listening address on the host. |
| [`ExecStatus`](#execstatus) | Reports the execution service's current capacity and usage. |
| [`ExecSubserver`](#execsubserver) | Specifies a child server and how clients can reach it. |
| [`Execution`](#execution) | Controls a single running program, including waiting for exit and attaching to its streams. |
| [`ExecutionExit`](#executionexit) | Records whether a process exited with a code or was terminated by a signal. |
| [`ExecutionGroup`](#executiongroup) | Controls a named set of replicas and provides indexed access to its members. |
| [`ExecutionGroupStatus`](#executiongroupstatus) | Summarizes the state of a group and its member replicas. |
| [`ExecutionInfo`](#executioninfo) | Identifies an execution and reports its process, program and lifetime. |
| [`ExecutionIO`](#executionio) | Provides the attached input and output streams and the position at which output replay began. |
| [`ExecutionMember`](#executionmember) | Describes the state of one replica at its stable group index. |
| [`ExecutionPosition`](#executionposition) | Absolute byte positions for the next read, independently for each output. |
| [`ExecutionSpec`](#executionspec) | Names a group and specifies the launch parameters and desired number of replicas. |
| [`PortAnnouncement`](#portannouncement) | Address that clients can use to reach a published port. |
| [`SubserverInfo`](#subserverinfo) | Reports the child server information associated with an execution. |
| [`actor:/sys/exec`](#actorsysexec) | Constant `"/sys/exec/v0"` |
| [`proto:/sys/exec`](#protosysexec) | Protocol identifier used by the remote execution service. |
| [`exec-positive?`](#exec-positive) | Test for a strictly positive fixnum. |
| [`replica-count?`](#replica-count) | Accept a positive fixnum or the symbol `cpus` for one replica per processor. |
| [`terminal-size?`](#terminal-size) | Test whether a terminal dimension is a fixnum between 0 and 65535 inclusive. |
| [`env-default`](#env-default) | The prefix includes '=' so an explicitly empty value also wins. |
| [`execution-container`](#execution-container) | Extract the container specification, or return `#f` if none applies. |
| [`port-announcement?`](#port-announcement) | Test whether the address is suitable for announcing a port, including supported scoped addresses. |
| [`subserver-announcements`](#subserver-announcements) | Normalize a single IP address to an announcement list with port zero, preserving explicit lists and `#f`. |
| [`subserver-port`](#subserver-port) | Return the configured subserver port, defaulting to 8443. |

See also [Exec service](../exec.md).

## Reference

### Types and templates

#### Exec

```scheme def
(interface Exec
  (status)
  => ExecStatus
  (execute (params : ExecParams))
  => Execution
  (executions)
  => List
  (execution (id : :string))
  => Execution
  (execute-group (spec : ExecutionSpec))
  => ExecutionGroup
  (groups)
  => List
  (group (name : :string))
  => ExecutionGroup)
```

Client operations for launching programs and looking up running executions and
groups.

#### ExecConfig

```scheme def
(defclass ExecConfig
  ((capacity    :~ exec-positive? :- :fixnum := 32)
   (replay-size :~ exec-positive? :- :fixnum := 65536)
   (grant-ttl   :~ exec-positive? :- :fixnum := 3600)
   (environment :  (List :string) := [])
   (helper      :  :string := "~~bin/gxexec")
   (grace       :~ (lambda (n) (and (real? n) (<= 0 n 2147483))) :- :real := 5)
   (cgroup-root :? :string := #f)
   (executions  :? (List ExecutionSpec) := [])
   (podman      :? :string := #f)
   (registry    :? :string := #f))
  final: #t)
```

Limits concurrent work and the amount of output retained for replay.

#### ExecContainer

```scheme def
(defclass ExecContainer
  ((image      : :string)
   (entrypoint :? :string := #f)
   (pull       : :boolean := #f)
   (ports      :? (List ExecPort) := []))
  final: #t)
```

Describes a container image, its entry point and the ports to expose.

#### ExecModule

```scheme def
(defclass ExecModule
  ((library :~ server-name? :- :string)
   (name    :  :string)
   (entry   :  :string)
   (version :  :string)
   (arch    :  :string))
  final: #t)
```

Selects an entry point from a versioned module for execution.

#### ExecParams

```scheme def
(defclass ExecParams
  ((program                :~ (lambda (x) (or (string? x) (ExecModule? x) (ExecSubserver? x) (ExecContainer? x))))
   (arguments              :  (List :string) := [])
   (environment            :? (List :string) := #f)
   (directory              :? :string := #f)
   (terminal               :  :boolean := #f)
   (term                   :? :string := #f)
   (rows                   :~ terminal-size? :- :fixnum := 24)
   (columns                :~ terminal-size? :- :fixnum := 80)
   (on-disconnect          :~ (one-of stop detach) := 'stop)
   (cgroup                 :  :boolean := #f)
   (allow-version-mismatch :  :boolean := #f))
  final: #t)
```

Describes one launch, including the program, its arguments and its environment.

#### ExecPort

```scheme def
(defclass ExecPort
  ((container-port :~ (? (and inet-port? fxpositive?)) :- :fixnum)
   (bind           :  InetAddress := (InetAddress localhost4 0))
   (protocol       :~ (one-of tcp udp) := 'tcp)
   (announce       :? (List PortAnnouncement) := #f))
  final: #t)
```

Maps a port inside a container to a listening address on the host.

#### ExecStatus

```scheme def
(defclass ExecStatus
  ((running  : :fixnum)
   (retained : :fixnum)
   (podman   : :boolean := #f))
  final: #t)
```

Reports the execution service's current capacity and usage.

#### ExecSubserver

```scheme def
(defclass ExecSubserver
  ((name        :~ server-name? :- :string)
   (provisioned :  :boolean := #f)
   (listen      :? IPAddress := #f)
   (announce    :? (U IPAddress (List PortAnnouncement)) := #f)
   (container   :? ExecContainer := #f)
   (port        :~ (maybe (? (and inet-port? fxpositive?))) :- (Maybe :fixnum) := #f))
  final: #t)
```

Specifies a child server and how clients can reach it.

#### Execution

```scheme def
(interface Execution
  (status)
  => ExecutionInfo
  (wait timeout: (timeout :? :real := #f))
  => ExecutionExit
  (signal (signo :~ (in-range? 1 SIGMAX) :- :fixnum) group: (group? : :boolean := #t))
  => :void
  (stop)
  => :void
  (attach resume: (resume :? ExecutionPosition := #f))
  => ExecutionIO
  (detach)
  => :void)
```

Controls a single running program, including waiting for exit and attaching to its
streams.

#### ExecutionExit

```scheme def
(defclass ExecutionExit
  ((code   :? :fixnum := #f)
   (signal :? :fixnum := #f))
  final: #t)
```

Records whether a process exited with a code or was terminated by a signal.

#### ExecutionGroup

```scheme def
(interface ExecutionGroup
  (status)
  => ExecutionGroupStatus
  (members)
  => List
  (execution (index :~ nonnegative-fixnum? :- :fixnum))
  => Execution
  (stop)
  => :void
  (restart)
  => :void
  (remove)
  => :void)
```

Controls a named set of replicas and provides indexed access to its members.

#### ExecutionGroupStatus

```scheme def
(defclass ExecutionGroupStatus
  ((name    :  :string)
   (state   :~ (one-of waiting starting running stopping stopped failed))
   (desired :  :fixnum)
   (running :  :fixnum)
   (members :  List))
  final: #t)
```

Summarizes the state of a group and its member replicas.

#### ExecutionInfo

```scheme def
(defclass ExecutionInfo
  ((id       : :string)
   (pid      : :fixnum)
   (program  : :string)
   (started  : :integer)
   (finished :? :integer := #f)
   (exit     :? ExecutionExit := #f)
   (terminal : :boolean)
   (attached : :boolean)
   (scope    :~ (one-of group contained) := 'group)
   (subserver :? SubserverInfo := #f)
   (container-id :? :string := #f)
   (ports        :  (List ExecPort) := []))
  final: #t)
```

Identifies an execution and reports its process, program and lifetime.

#### ExecutionIO

```scheme def
(interface (ExecutionIO Closer)
  (start)
  => ExecutionPosition
  (stdin)
  => Writer
  (stdout)
  => Reader
  (stderr)
  => (Maybe Reader)
  (resize (rows :~ terminal-size? :- :fixnum) (columns :~ terminal-size? :- :fixnum))
  => :void)
```

Provides the attached input and output streams and the position at which output
replay began.

#### ExecutionMember

```scheme def
(defclass ExecutionMember
  ((index     :  :fixnum)
   (state     :~ (one-of waiting starting running stopping stopped failed))
   (restarts  :  :fixnum)
   (execution :? ExecutionInfo)
   (failure   :? :string))
  final: #t)
```

Describes the state of one replica at its stable group index.

#### ExecutionPosition

```scheme def
(defclass ExecutionPosition
  ((stdout :~ nonnegative-fixnum? :- :fixnum := 0)
   (stderr :~ nonnegative-fixnum? :- :fixnum := 0))
  final: #t)
```

Stores separate byte offsets for resuming standard output and standard error.

#### ExecutionSpec

```scheme def
(defclass ExecutionSpec
  ((name         :~ execution-name? :- :string)
   (params       :  ExecParams)
   (replicas     :~ replica-count? := 1)
   (restart      :~ (one-of permanent transient temporary) := 'temporary)
   (supervisor   :  SupervisorConfig := (SupervisorConfig))
   (dependencies :  (List :string) := [])
   (private      :  :boolean := #t)
   (shared       :? :string := #f))
  final: #t)
```

Names a group and specifies the launch parameters and desired number of replicas.

#### PortAnnouncement

```scheme def
(deftype (PortAnnouncement) predicate: port-announcement? default: ())
```

A port announcement is an `InetAddress` or a `DNSAddress`, optionally
wrapped in a `ScopedAddress`. Each entry must pass
[`port-announcement?`](#port-announcement). A Unix socket path cannot
advertise a published network port.

#### SubserverInfo

```scheme def
(defclass SubserverInfo
  ((name      : :string)
   (did       : :string)
   (addresses : (List Address)))
  final: #t)
```

Reports the child server information associated with an execution.

### Constants

#### actor:/sys/exec

```scheme def
(def actor:/sys/exec "/sys/exec/v0")
```

Registered actor name for the `exec` service.

#### proto:/sys/exec

```scheme def
(def proto:/sys/exec actor:/sys/exec)
```

Protocol identifier used by the remote execution service.

### Macros

#### exec-positive?

```scheme def
(exec-positive? n)
```

Test for a strictly positive fixnum.

#### replica-count?

```scheme def
(replica-count? n)
```

Accept a positive fixnum or the symbol `cpus` for one replica per processor.

#### terminal-size?

```scheme def
(terminal-size? n)
```

Test whether a terminal dimension is a fixnum between 0 and 65535 inclusive.

### Procedures

#### env-default

```scheme def
(def (env-default (env : List) (prefix : :string) (value :? :string))
  => List)
```

Prepend a default environment assignment only when a value is supplied and the
prefix is absent. An explicitly empty assignment wins.

#### execution-container

```scheme def
(def (execution-container program)
  => (Maybe ExecContainer))
```

Extract a container specification from a container or subserver program, returning
`#f` when none applies.

#### port-announcement?

```scheme def
(def (port-announcement? (address : :t))
  => :boolean)
```

Test whether the address is suitable for announcing a port, including supported
scoped addresses.

#### subserver-announcements

```scheme def
(def (subserver-announcements (program : ExecSubserver))
  => (Maybe List))
```

Normalize a single IP address to an announcement list with port zero, preserving
explicit lists and `#f`.

#### subserver-port

```scheme def
(def (subserver-port (program : ExecSubserver))
  => :fixnum)
```

Return the configured subserver port, defaulting to 8443.

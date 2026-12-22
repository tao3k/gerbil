# Execution service messages

The client and the owner exchange these records to start, inspect and
control executions. Attachment requests also identify the execution whose
streams are wanted.

An attachment request names an existing execution. Following it separately
from the launch request helps explain how an interactive client can disconnect
without issuing a command to stop the job.

```scheme
(import :std/ensemble/svc/sys/exec/proto)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`!Attach`](#attach) | Ask the service to attach to the execution's streams, optionally resuming from saved output offsets. |
| [`!Detach`](#detach) | Ask the service to release the named attachment according to its preservation flag. |
| [`!ExecRequest`](#execrequest) | Common message type for the execution service. |
| [`!Execute`](#execute) | Ask the service to launch one program using the parameters. |
| [`!ExecuteGroup`](#executegroup) | Ask the service to launch a replica group described by the execution specification. |
| [`!Execution`](#execution) | Request a handle for an execution by identifier. |
| [`!ExecutionRequest`](#executionrequest) | Common message type for requests addressed to an individual execution. |
| [`!Executions`](#executions) | Request a list of the executions it manages. |
| [`!Group`](#group) | Ask the service to find a group by name. |
| [`!GroupMember`](#groupmember) | Request the execution at the given replica index. |
| [`!GroupRemove`](#groupremove) | Ask the service to remove the selected group. |
| [`!GroupRequest`](#grouprequest) | Identifies the group targeted by a group operation. |
| [`!GroupRestart`](#grouprestart) | Ask the service to restart the selected group. |
| [`!Groups`](#groups) | Request a list of the groups it manages. |
| [`!GroupStatus`](#groupstatus) | Ask the service to report the group's current state. |
| [`!GroupStop`](#groupstop) | Ask the service to stop the selected group. |
| [`!Resize`](#resize) | Ask the service to resize the execution's terminal. |
| [`!Signal`](#signal) | Ask the service to deliver a signal to the running process. |
| [`!Stop`](#stop) | Ask the service to stop the execution. |
| [`!Wait`](#wait) | Ask the service to wait for the execution to finish. |
| [`AttachmentTicket`](#attachmentticket) | Carries the information needed to connect to a particular stream attachment. |
| [`ExecutionTicket`](#executionticket) | Carries the peer and authorization needed to address one execution. |

See also [Exec service](../exec.md).

## Reference

### Types and templates

#### !Attach

```scheme def
(defclass (!Attach !ExecutionRequest)
  ((resume :? ExecutionPosition := #f))
  final: #t)
```

Requests that the service attach to the execution's streams, optionally resuming
from saved output offsets.

#### !Detach

```scheme def
(defclass (!Detach !ExecutionRequest)
  ((attachment : :string)
   (preserve   : :boolean))
  final: #t)
```

Requests that the service release the named attachment according to its
preservation flag.

#### !ExecRequest

```scheme def
(defstruct !ExecRequest ())
```

Common message type for the execution service.

#### !Execute

```scheme def
(defclass (!Execute !ExecRequest) ((params : ExecParams)) final: #t)
```

Requests that the service launch one program using the supplied parameters.

#### !ExecuteGroup

```scheme def
(defclass (!ExecuteGroup !ExecRequest) ((spec : ExecutionSpec)) final: #t)
```

Requests that the service launch a replica group described by the execution
specification.

#### !Execution

```scheme def
(defclass (!Execution !ExecRequest) ((id : :string)) final: #t)
```

Requests that the service return a handle for an execution by identifier.

#### !ExecutionRequest

```scheme def
(defstruct !ExecutionRequest ())
```

Common message type for requests addressed to an individual execution.

#### !Executions

```scheme def
(defclass (!Executions !ExecRequest) () final: #t)
```

Requests that the service list the executions it manages.

#### !Group

```scheme def
(defclass (!Group !ExecRequest) ((name : :string)) final: #t)
```

Requests that the service find a group by name.

#### !GroupMember

```scheme def
(defclass (!GroupMember !GroupRequest) ((index :~ nonnegative-fixnum? :- :fixnum)) final: #t)
```

Requests that the service return the execution at the given replica index.

#### !GroupRemove

```scheme def
(defclass (!GroupRemove !GroupRequest) () final: #t)
```

Requests that the service remove the selected group.

#### !GroupRequest

```scheme def
(defstruct (!GroupRequest !ExecRequest) ((id : :string)))
```

Identifies the group targeted by a group operation.

#### !GroupRestart

```scheme def
(defclass (!GroupRestart !GroupRequest) () final: #t)
```

Requests that the service restart the selected group.

#### !Groups

```scheme def
(defclass (!Groups !ExecRequest) () final: #t)
```

Requests that the service list the groups it manages.

#### !GroupStatus

```scheme def
(defclass (!GroupStatus !GroupRequest) () final: #t)
```

Requests that the service report the group's current state.

#### !GroupStop

```scheme def
(defclass (!GroupStop !GroupRequest) () final: #t)
```

Requests that the service stop the selected group.

#### !Resize

```scheme def
(defclass (!Resize !ExecutionRequest)
  ((attachment :  :string)
   (rows       :~ terminal-size? :- :fixnum)
   (columns    :~ terminal-size? :- :fixnum))
  final: #t)
```

Requests that the service resize the execution's terminal.

#### !Signal

```scheme def
(defclass (!Signal !ExecutionRequest)
  ((number : :fixnum)
   (group  : :boolean))
  final: #t)
```

Requests that the service deliver a signal to the running process.

#### !Stop

```scheme def
(defclass (!Stop !ExecutionRequest) () final: #t)
```

Requests that the service stop the execution.

#### !Wait

```scheme def
(defclass (!Wait !ExecutionRequest) () final: #t)
```

Requests that the service wait for the execution to finish.

#### AttachmentTicket

```scheme def
(defclass AttachmentTicket
  ((token    : Token)
   (start    : ExecutionPosition)
   (terminal : :boolean))
  final: #t)
```

Carries the information needed to connect to a particular stream attachment.

#### ExecutionTicket

```scheme def
(defclass ExecutionTicket
  ((peer  : Handle)
   (token : Token))
  final: #t)
```

Carries the peer and authorization needed to address one execution.

# Execution ownership

The execution owner coordinates member completion, replies and cleanup. It
keeps process lifetime independent of any one attachment.

A process can finish while a client is still reading its output. The owner
coordinates these events so that the execution can report its result
independently of a terminal attachment.

```scheme
(import :std/ensemble/svc/sys/exec/owner)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`!MemberEnded`](#memberended) | Reports a replica's completion and whether a stop was requested. |
| [`owned-execution`](#owned-execution) | Associates an execution with the owner responsible for its lifecycle and attachments. |
| [`exec-reply`](#exec-reply) | Evaluate the request body and send its outcome back to the requester. |
| [`owner-info`](#owner-info) | Collect the execution information maintained by the owner. |
| [`retire-owner!`](#retire-owner) | Retire an owner when its execution no longer needs to be retained. |
| [`start-owner!`](#start-owner) | Start the owner responsible for handling requests for an execution. |
| [`stop-owner!`](#stop-owner) | Ask the owner to stop its execution. |

See also [Exec service](../exec.md).

## Reference

### Types and templates

#### !MemberEnded

```scheme def
(defstruct !MemberEnded ((result : :t) (stopped? : :boolean)) final: #t)
```

Reports a replica's completion and whether a stop was requested.

#### owned-execution

```scheme def
(defclass owned-execution
  ((peer     :  Handle)
   (protocol :  :string)
   (thread   :  :thread)
   (mutex    :  :mutex := (make-mutex 'execution-info))
   (info     :? ExecutionInfo := #f))
  final: #t)
```

Associates an execution with the owner responsible for its lifecycle and
attachments.

### Macros

#### exec-reply

```scheme def
(exec-reply request body ...)
```

Evaluate the request body and send its outcome back to the requester.

### Procedures

#### owner-info

```scheme def
(def (owner-info (entry : owned-execution))
  => ExecutionInfo)
```

Collect the execution information maintained by the owner.

#### retire-owner!

```scheme def
(def (retire-owner! (entry : owned-execution)))
```

Retire an owner when its execution no longer needs to be retained.

#### start-owner!

```scheme def
(def (start-owner! (config : ExecConfig)
                   (params : ExecParams)
                   (member :? LocalActor := #f)
                   (private :? :string := #f)
                   (mounts : List := []))
  => owned-execution)
```

Start the owner responsible for handling requests for an execution.

#### stop-owner!

```scheme def
(def (stop-owner! (entry : owned-execution)))
```

Ask the owner to stop its execution.

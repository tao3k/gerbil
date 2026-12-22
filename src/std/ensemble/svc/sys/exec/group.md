# Execution groups

An execution group tracks its member processes as a unit. The group
distinguishes a replica's individual state from the desired size of the
group.

When checking a pool, distinguish the requested replica count from the state
of each member. One member may already have exited while others continue
serving work.

```scheme
(import :std/ensemble/svc/sys/exec/group)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`execution-group`](#execution-group) | Track an execution specification and its replica slots. |
| [`execution-replica-count`](#execution-replica-count) | Resolve the CPU count at the execution site, including for relocated homes. |
| [`execution-start-order`](#execution-start-order) | Visit prerequisites in their declared order. |
| [`group-entries`](#group-entries) | Collect current owners in replica order, omitting unoccupied slots. |
| [`group-entry`](#group-entry) | Return the current owner at a zero-based replica index. |
| [`group-release!`](#group-release) | Release the resources of every replica in the group. |
| [`group-start!`](#group-start) | Start the group's replicas under the supplied supervisor using the execution configuration. |
| [`group-status`](#group-status) | Summarize the group and its replicas from their current supervision state. |
| [`new-execution-group`](#new-execution-group) | Allocate a group with the requested number of replica slots for the given specification. |

See also [Exec service](../exec.md).

## Reference

### Types and templates

#### execution-group

```scheme def
(defclass execution-group
  ((id    : :string)
   (spec  : ExecutionSpec)
   (slots : :vector))
  final: #t)
```

Keeps the execution specification and one slot per replica, including replicas
with no current owner.

### Procedures

#### execution-replica-count

```scheme def
(def (execution-replica-count (spec : ExecutionSpec))
  => :fixnum)
```

Return the explicit replica count or the processor count for `cpus`.

#### execution-start-order

```scheme def
(def (execution-start-order (config : ExecConfig))
  => List)
```

Visit prerequisites in their declared order. Validate the entire graph and
replica budget before any process, supervisor entry or working directory
exists.

#### group-entries

```scheme def
(def (group-entries (group : execution-group))
  => List)
```

Collect current owners in replica order, omitting unoccupied slots.

#### group-entry

```scheme def
(def (group-entry (group : execution-group)
                  (index : :fixnum))
  => owned-execution)
```

Return the current owner at a zero-based replica index. An invalid index raises an
argument error and an empty slot raises a context error.

#### group-release!

```scheme def
(def (group-release! (group : execution-group)))
```

Release the resources of every replica in the group.

#### group-start!

```scheme def
(def (group-start! (group        : execution-group)
                   (parent       : Supervisor)
                   (config       : ExecConfig)
                   (directory    : :string)
                   (home         : :string)
                   (dependencies : List)))
```

Start the group's replicas under the supplied supervisor using the execution
configuration.

#### group-status

```scheme def
(def (group-status (group  : execution-group)
                   (parent : Supervisor))
  => ExecutionGroupStatus)
```

Summarize the group and its replicas from their current supervision state.

#### new-execution-group

```scheme def
(def (new-execution-group (spec  : ExecutionSpec)
                          (count : :fixnum))
  => execution-group)
```

Allocate a group with the requested number of replica slots for the given
specification.

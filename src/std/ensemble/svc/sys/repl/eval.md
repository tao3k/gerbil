# REPL evaluation

The evaluator runs the code of a session and reports completion or an
exception. Debugger requests can inspect a suspended evaluation.

A session can be waiting at a prompt, running an expression or examining a
failure. This module handles the work associated with one evaluation inside
that longer conversation.

```scheme
(import :std/ensemble/svc/sys/repl/eval)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`!DebugRequest`](#debugrequest) | Carries the requesting envelope into the evaluation thread for debugger interaction. |
| [`!Evaluated`](#evaluated) | Delivers an evaluation result and indicates whether the evaluation has finished. |
| [`evaluation`](#evaluation) | Tracks a running evaluation and the state needed to inspect or interrupt it. |
| [`proto:repl/local`](#protorepllocal) | Constant `"/sys/repl/local"` |
| [`repl-eval-thread`](#repl-eval-thread) | Run the REPL evaluation loop in its own thread. |
| [`stop-evaluation!`](#stop-evaluation) | Mark stopping before deciding whether a debugger needs a shutdown message. |

See also [REPL service](../repl.md).

## Reference

### Types and templates

#### !DebugRequest

```scheme def
(defstruct !DebugRequest ((request : Envelope)))
```

Carries the requesting envelope into the evaluation thread for debugger
interaction.

#### !Evaluated

```scheme def
(defstruct !Evaluated
  ((result : EvalResult)
   (final  : :boolean)
   (reply  :? Envelope)))
```

Delivers an evaluation result and indicates whether the evaluation has finished.

#### evaluation

```scheme def
(defclass evaluation
  ((lock     : :mutex := (make-mutex 'repl-evaluation))
   (paused   : :boolean := #f)
   (stopping : :boolean := #f)
   (thread   :? :thread := #f))
  final: #t)
```

Tracks a running evaluation and the state needed to inspect or interrupt it.

### Constants

#### proto:repl/local

```scheme def
(def proto:repl/local "/sys/repl/local")
```

Protocol identifier used for local repl messages.

### Procedures

#### repl-eval-thread

```scheme def
(def (repl-eval-thread (self : evaluation)
                       (owner : Peer)
                       (io : console)
                       (request : !Eval))
  => :void)
```

The worker owns the continuation. Only stop/paused coordination is shared
commands are ordinary actor messages forwarded by the session controller.

#### stop-evaluation!

```scheme def
(def (stop-evaluation! (self : evaluation))
  => :void)
```

Mark stopping before deciding whether a debugger needs a shutdown message.
This closes the race between a running evaluation failing and owner
shutdown.

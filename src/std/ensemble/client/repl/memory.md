# Heap inspection in the REPL

Use a snapshot for a single measurement. The watch operation samples
repeatedly, so keep track of the worker thread and stop it when monitoring
ends.

A single reading can show the size of the process. A sequence of heap
summaries taken across the same operation can show which kinds of objects are
accumulating.

```scheme
(import :std/ensemble/client/repl/memory)
```

## Exports

| Binding | Description |
| --- | --- |
| [`repl-heap-summary`](#repl-heap-summary) | Request a breakdown of the remote heap through the REPL session. |
| [`repl-memory-usage`](#repl-memory-usage) | Collect memory usage statistics from the process running the session. |
| [`repl-watch-heap-thread`](#repl-watch-heap-thread) | Periodically sample the remote heap and report the results to the supplied output port. |

See also [Ensemble debug console frontend](../repl.md).

## Reference

### Procedures

#### repl-heap-summary

```scheme def
(def (repl-heap-summary (session : ReplSession))
  => HeapSummary)
```

Request a breakdown of the remote heap through the REPL session.

#### repl-memory-usage

```scheme def
(def (repl-memory-usage (session : ReplSession))
  => List)
```

Collect memory usage statistics from the process running the session.

#### repl-watch-heap-thread

```scheme def
(def (repl-watch-heap-thread (repl : Repl)
                            (period : :real)
                            (output : :port)
                            (check-version? : :boolean))
  => :void)
```

Periodically sample the remote heap and report the results to the supplied output
port.

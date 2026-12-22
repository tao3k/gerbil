# Execution output

An output reader can replay retained bytes before following current output.
The replay state belongs to the execution so that clients can attach at
different times.

A late subscriber can read the retained tail of a job's output and then
continue with new bytes. The transition happens in the reader, so the consumer
can use one read loop.

```scheme
(import :std/ensemble/svc/sys/exec/output)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`replay`](#replay) | Retains a bounded window of execution output indexed by absolute byte position. |
| [`replay-reader`](#replay-reader) | Tracks one consumer's position in the retained output. |
| [`open-replay-reader`](#open-replay-reader) | Start reading at the requested offset or the earliest retained byte. |

See also [Exec service](../exec.md).

## Reference

### Types and templates

#### replay

```scheme def
(defclass replay
  ((bytes   :  :u8vector)
   (end     :  :fixnum := 0)
   (closed  :  :boolean := #f)
   (mutex   :- :mutex := (make-mutex 'exec-output))
   (waiting :? Completion := #f))
  final: #t)
```

Retains a bounded window of execution output indexed by absolute byte position.

#### replay-reader

```scheme def
(defclass replay-reader
  ((output : replay)
   (offset : :fixnum)
   (closed : :boolean := #f))
  final: #t)
```

Tracks one consumer's position in the retained output.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| [`replay`](#replay) | [`Closer`](../../../../io/interface/base.md#closer), [`Writer`](../../../../io/interface/base.md#writer) |
| [`replay-reader`](#replay-reader) | [`Closer`](../../../../io/interface/base.md#closer), [`Reader`](../../../../io/interface/base.md#reader) |

### Procedures

#### open-replay-reader

```scheme def
(def (open-replay-reader (out : replay) (offset :? :fixnum))
  => replay-reader)
```

Start reading at the requested offset or the earliest retained byte. Reject
positions outside the retained range.

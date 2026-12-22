# Resolver test fixtures

These fixtures provide a recording actor host and controlled resolver
inputs. They let a test inspect the messages a lookup would send without
running a distributed deployment.

A test can arrange a known set of upstreams, issue one lookup and examine the
recorded destinations. That makes the resolver's choice observable even when
several peers could answer.

```scheme
(import :std/ensemble/host/resolver/test-support)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`recording-actor-host`](#recording-actor-host) | Test host that records resolver traffic for later assertions. |
| [`test-resolver-relay`](#test-resolver-relay) | Test relay with a controllable input and a record of outgoing traffic. |
| [`new-recording-actor-host`](#new-recording-actor-host) | Create a host that lets a resolver test inspect deliveries. |
| [`new-test-resolver-relay`](#new-test-resolver-relay) | Set up a relay that can inject, record and selectively drop test traffic. |
| [`test-resolver-relay-close!`](#test-resolver-relay-close) | Close the relay and release its resources. |
| [`test-resolver-relay-drop-next!`](#test-resolver-relay-drop-next) | Arrange for the next matching transmission to be dropped. |
| [`test-resolver-relay-ingress!`](#test-resolver-relay-ingress) | Inject traffic into the relay's incoming path. |
| [`test-resolver-relay-receive!`](#test-resolver-relay-receive) | Remove and return the next queued envelope or return `#f` when the queue is empty. |
| [`test-resolver-relay-reorder!`](#test-resolver-relay-reorder) | Reverse all currently queued deliveries. |
| [`test-resolver-relay-send!`](#test-resolver-relay-send) | Simulated remote send enforces the encoded cap and records the attempt. |
| [`test-resolver-relay-sent`](#test-resolver-relay-sent) | Return the recorded transmissions in send order without clearing the log. |

See also [Host Resolver](../resolver.md).

## Reference

### Types and templates

#### recording-actor-host

```scheme def
(defclass recording-actor-host
  ((name        :  :string)
    (sent        :  List)
    (registered  :  List)
    (registration-threads : List)
    (looked-up   :  List)
   (mutex       :  :mutex)
   (closed?     :  :boolean))
  final: #t)
```

Test host that records resolver traffic for later assertions.

#### test-resolver-relay

```scheme def
(defclass test-resolver-relay
  ((maximum-packet-bytes : :fixnum)
   (maximum-queue :  :fixnum)
   (mutex         :  :mutex)
   (front         :  List)
   (back          :  List)
   (count         :  :fixnum)
   (sent-log      :  List)
   (max-history   :  :fixnum)
   (drop-next?    :  :boolean)
   (closed?       :  :boolean))
  final: #t)
```

Test relay with a controllable input and a record of outgoing traffic.

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| [`recording-actor-host`](#recording-actor-host) | `ActorHost` |

### Procedures

#### new-recording-actor-host

```scheme def
(def (new-recording-actor-host (host-did : :string))
  => recording-actor-host)
```

Create a host that lets a resolver test inspect deliveries.

#### new-test-resolver-relay

```scheme def
(def (new-test-resolver-relay maximum-packet-bytes: (maximum-packet-bytes : :fixnum := 262144)
                              maximum-queue: (maximum-queue : :fixnum := 64))
  => test-resolver-relay)
```

Set up a relay that can inject, record and selectively drop test traffic.

#### test-resolver-relay-close!

```scheme def
(def (test-resolver-relay-close! (self : test-resolver-relay))
  => :void)
```

Close the relay and release its resources.

#### test-resolver-relay-drop-next!

```scheme def
(def (test-resolver-relay-drop-next! (self : test-resolver-relay))
  => :void)
```

Arrange for the next matching transmission to be dropped.

#### test-resolver-relay-ingress!

```scheme def
(def (test-resolver-relay-ingress! (self      : test-resolver-relay)
                                   (bytes     : :u8vector)
                                   permitted: (permitted? : :boolean := #t))
  => Envelope)
```

Inject traffic into the relay's incoming path.

#### test-resolver-relay-receive!

```scheme def
(def (test-resolver-relay-receive! (self : test-resolver-relay))
  => (Maybe Envelope))
```

Remove and return the next queued envelope or return `#f` when the queue is empty.

#### test-resolver-relay-reorder!

```scheme def
(def (test-resolver-relay-reorder! (self : test-resolver-relay))
  => :void)
```

Reverse all currently queued deliveries. Combined with explicit receive
calls, this supplies deterministic delay and reorder behavior without
sleeping.

#### test-resolver-relay-send!

```scheme def
(def (test-resolver-relay-send! (self     : test-resolver-relay)
                                (bytes    : :u8vector))
  => :void)
```

Simulated remote send enforces the encoded cap and records the attempt.
Oversized packets are rejected and never recorded as accepted observations.

#### test-resolver-relay-sent

```scheme def
(def (test-resolver-relay-sent (self : test-resolver-relay))
  => List)
```

Return the recorded transmissions in send order without clearing the log.

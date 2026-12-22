# Buffered channels

A channel passes messages between threads. A bounded channel blocks a sender
while its buffer is full. Closing the channel lets receivers drain pending messages.

Think of a parser feeding a pool of workers. A small buffer lets the parser
read ahead while the workers are busy and puts a limit on the backlog. Each
message goes to one receiver. For an outcome that every waiter should see, use
a [completion](completion.md).

```scheme
(import :std/sync/channel)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`ChannelOf`](#channelof) | Select the message type. |
| [`Channel`](#channel), [`Channel?`](#channel-1), [`make-channel`](#make-channel) | Construct a general-purpose channel. |
| [`channel-close`](#channel-close) | Close the channel. |
| [`channel-closed?`](#channel-closed) | Inspect the closed state. |
| [`channel-get`](#channel-get) | Receive a value. |
| [`channel-put`](#channel-put) | Send a value. |
| [`channel-sync`](#channel-sync), [`channel-sync*`](#channel-sync) | Send synchronously. |
| [`channel-try-get`](#channel-try-get) | Try to receive without waiting. |
| [`channel-try-put`](#channel-try-put) | Try to send without waiting. |

## Reference

### Types and templates

#### ChannelOf

```scheme def
(deftemplate {T} ChannelOf
  (struct ()
    ((q     :- Queue)
     (mx    :- :mutex)
     (cv    :- :condvar)
     (limit :- (Maybe :fixnum))
     (eof   :- :boolean))
    constructor: :init!
    final: #t))
```

The queue is private. Send operations check the message type before taking
the lock, including every message in a batch.

`ChannelOf` is a struct template: instantiating it with `definstance` defines a
channel type whose values must satisfy `T`. The constructor takes the same optional
buffer size as `make-channel`, and all the channel procedures work on it.
Putting a value that fails the type raises a contract violation.

::: tip Examples:
```scheme
> (definstance FixnumChannel (ChannelOf :fixnum))
> (def ch (FixnumChannel 2))
> (channel-put ch 1)
#t
> (FixnumChannel? ch)
#t
> (Channel? ch)
#f
> (channel-get ch)
1
> (channel-put ch "one")
*** ERROR IN __raise-contract-violation-error__% --
*** ERROR IN top [ContractViolation]: contract violation
--- irritants: contract: (fixnum? val) value: "one"
```
:::

#### Channel

```scheme def
(definstance Channel (ChannelOf :t))
```

Use `make-channel` or `(Channel)` for messages of any type.

##### make-channel

```scheme def
(def (make-channel (limit :? :fixnum := #f))
  => Channel)
```

Create a channel with room for `limit` messages. When the buffer is full,
`channel-put` waits for a receiver to make space. The default `#f` leaves
the buffer unbounded.

::: tip Examples:
```scheme
> (import :std/iter)
> (def (consume ch)
    (let (val (channel-get ch))
      (unless (eof-object? val)
        (with ([src . num] val)
          (displayln "received " num " from " src)
          (consume ch)))))
> (def (produce ch i count)
    (for (j (in-range count))
      (channel-put ch (cons i (* 10 j)))))
> (let* ((ch (make-channel 2))
         (consumer (spawn consume ch))
         (producers (for/collect (i (in-range 3))
                      (spawn produce ch i 3))))
    (for-each thread-join! producers)
    (channel-close ch)
    (thread-join! consumer))
received 0 from 0
received 10 from 0
received 20 from 0
received 0 from 1
received 10 from 1
received 20 from 1
received 0 from 2
received 10 from 2
received 20 from 2
```
:::

##### Channel?
```scheme def
(Channel? ch)
```

Returns `#t` if *ch* is a channel made by `make-channel`, `#f` otherwise.
A closed channel is still a channel. Channels made from a `ChannelOf`
instance answer to that instance's own predicate instead.

::: tip Examples:
```scheme
> (Channel? (make-channel))
#t
> (def ch (make-channel 3))
> (channel-close ch)
> (Channel? ch)
#t
```
:::

### Implemented interfaces

#### Channel Iterator
Channels implement the [`Iterator`](../iter.md#iterator) interface, so they can be
iterated just like lists or hashes. Iterating *ch* will yield values,
and block if necessary, until the channel is closed and its elements fully
consumed.

::: tip Examples:
```scheme
> (import :std/iter)
> (def (consume ch)
    (for/fold (sum 0) (x ch)
      (+ x sum)))
> (def (produce ch count)
    (for (i (in-range count))
      (channel-put ch i)))
> (let* ((ch (make-channel))
         (consumer (spawn consume ch))
         (producers (for/collect (i (in-range 10))
                      (spawn produce ch 100))))
    (for-each thread-join! producers)
    (channel-close ch)
    (thread-join! consumer))
49500
```
:::

### Procedures

#### channel-close

```scheme def
(def {T} (channel-close (ch : (ChannelOf T)))
  => :void)
```

Closes a buffered channel, forbidding write access. Consumers are still allowed
to retrieve values from such a closed channel, but once empty, it will simply
return `#!eof`.

Note: Only senders should close channels. Furthermore, it's not an error to
close a channel multiple times.

::: tip Examples:
```scheme
> (def ch (make-channel))
> (channel-put ch 1)
#t
> (channel-close ch)
> (channel-get ch)      ; reading from a closed channel is allowed
1
> (channel-get ch)
#!eof
> (channel-put ch 2)    ; writing to a closed channel signals an error
*** ERROR IN raise --
*** ERROR IN "sync/channel.ss"@53.26-53.37 [Closed]: channel is closed
--- irritants: channel-put #<Channel #6 q: #<Queue #7 front: () back: #f length: 0> mx: #<mutex #8 channel> cv: #<condition-variable #9 channel> limit: #f eof: #t>
```
:::

#### channel-closed?

```scheme def
(def {T} (channel-closed? (ch : (ChannelOf T))))
```

Returns `#t` if *ch* is closed, `#f` otherwise.

::: tip Examples:
```scheme
> (def ch (make-channel))
> (channel-closed? ch)
#f
> (channel-close ch)
> (channel-closed? ch)
#t
```
:::

#### channel-get

```scheme def
(def* {T D} channel-get
  (((ch : (ChannelOf T)))
   => (:- (U T :eof)))
  (((ch : (ChannelOf T)) timeo)
   => (:- (U T :eof :false)))
  (((ch : (ChannelOf T))
    timeo
    (default : D))
   => (:- (U T :eof D))))
```

Reads a value from *ch* and returns it, or *default* if a `timeo` was set and
reached, declared in seconds or as a relative time object. `channel-get` blocks
when the channel's buffer is empty, waiting indefinitely for more data or until
the optional `timeo` is reached. Reading data from an already closed channel
is allowed, but will always return `#!eof`.

::: tip Examples:
```scheme
> (def ch (make-channel 3))
> (for-each (cut channel-try-put ch <>) (iota 10))
> (channel-get ch)
0
> (channel-get ch 2)           ; returns right away
1
> (channel-get ch 2 'EMPTY)
2
> (channel-get ch 2)           ; channel can only hold three values, waits two seconds
#f
> (channel-get ch 2 'EMPTY)
EMPTY
> (channel-close ch)
> (channel-get ch)
#!eof
> (channel-get ch 2 'EMPTY)    ; closed channel always returns #!eof
#!eof
```
:::

#### channel-put

```scheme def
(def {T} (channel-put (ch  : (ChannelOf T))
                      (val : T)
                      (timeo #f)))
```

Writes *val* to *ch* and returns a truth value indicating whether the send was
successful or not. `channel-put` blocks when the channel's buffer is full,
waiting indefinitely for an available slot or until the optional `timeo`,
declared in seconds or as a relative time object, is reached. Sending data to an
already closed channel raises a `Closed` error.

::: tip Examples:
```scheme
> (def ch (make-channel 3))
> (channel-put ch 'a)
#t
> (channel-put ch 'b)
#t
> (channel-put ch 'c)
#t
> (channel-put ch 'd 2)    ; buffer full, gives up after 2 seconds
#f
> (spawn (lambda () (thread-sleep! 2) (channel-get ch)))
#<thread #6>
> (channel-put ch 'e)      ; blocks until other thread retrieves value
#t
> (channel-put ch 'e)      ; blocks indefinitely, no other threads retrieve values
*** ERROR IN ##thread-deadlock-action! -- Deadlock detected
```
:::

#### channel-sync

```scheme def
(def {T} (channel-sync (ch  : (ChannelOf T))
                       (val : T)))
(def {T} (channel-sync* (ch : (ChannelOf T)) . vals))
```

Both procedures send without waiting for space in the buffer. `channel-sync`
sends one value. `channel-sync*` enqueues its values in order under one lock.
On a typed channel, a rejected value leaves the whole batch unsent. Use
`channel-sync*` for code that previously passed multiple values to `channel-sync`.
For example, a producer can send a continuation token even when the buffer is
full. Sending to a closed channel raises an error.

::: tip Examples:
```scheme
> (def (consume ch)
    (let loop ((i 0))
      (match (channel-get ch)
        ((eq? #!eof)
         (displayln "we're done here"))
        ((cons 'more? (? thread? thread))
         (displayln "received: sync request")
         (thread-send thread (if (< i 10) 'yes 'no))
         (loop i))
        ((? number? num)
         (displayln "received: " num)
         (loop (1+ i))))))
> (def (produce ch)
    (let loop ((n 0))
      (if (channel-try-put ch n)
        (loop (1+ n))
        (begin            ; if buffer full, ask consumer whether to produce more
          (channel-sync ch (cons 'more? (current-thread)))
          (match (thread-receive)
            ('yes (loop n))
            ('no  (channel-close ch)))))))
> (let* ((ch (make-channel 4))
         (producer (spawn produce ch))
         (consumer (spawn consume ch)))
    (for-each thread-join! [producer consumer]))
received: 0
received: 1
received: 2
received: 3
received: sync request    ; out-of-band answer via thread-send: 'yes
received: 4
received: 5
received: 6
received: 7
received: sync request    ; answer: 'yes
received: 8
received: 9               ; consumer processed 10 items, target reached
received: 10
received: 11
received: sync request    ; answer: no; producer closes channel, consumer shuts down
we're done here

> (def ch (make-channel 2))
> (channel-sync* ch 1 2 3)    ; goes past the buffer limit
> (channel-get ch)
1
> (channel-get ch)
2
> (channel-get ch)
3
```
:::

#### channel-try-get

```scheme def
(def* {T D} channel-try-get
  (((ch : (ChannelOf T)))
   => (:- (U T :eof :false)))
  (((ch      : (ChannelOf T))
    (default : D))
   => (:- (U T :eof D))))
```

Similar to `channel-get`, but doesn't block when the channel's buffer is empty,
simply returning *default* in that case. Reading data from an already closed
channel is allowed, but will always return `#!eof`.

::: tip Examples:
```scheme
> (def ch (make-channel 3))
> (for-each (cut channel-try-put ch <>) (string->list "abcdef"))
> (channel-try-get ch)
#\a
> (channel-try-get ch)
#\b
> (channel-try-get ch 'EMPTY)
#\c
> (channel-try-get ch 'EMPTY)    ; returns right away, no blocking occurs
EMPTY
> (channel-close ch)
> (channel-try-get ch 'EMPTY)
#!eof
```
:::

#### channel-try-put

```scheme def
(def {T} (channel-try-put (ch  : (ChannelOf T))
                          (val : T)))
```

Similar to `channel-put`, but doesn't block when the channel's buffer is full,
simply indicating success or failure via a truth value. Sending data to an
already closed channel raises a `Closed` error.

::: tip Examples:
```scheme
> (def ch (make-channel 3))
> (channel-try-put ch 'a)
#t
> (channel-try-put ch 'b)
#t
> (channel-try-put ch 'c)
#t
> (channel-try-put ch 'd)    ; buffer full, doesn't block, gives up right away
#f

> (channel-close ch)
> (channel-try-put ch 'e)    ; channel already closed, no longer valid to write to it
*** ERROR IN raise --
*** ERROR IN "sync/channel.ss"@72.22-72.37 [Closed]: channel is closed
--- irritants: channel-try-put #<Channel #6 q: #<Queue #7 front: (a b c) back: (c) length: 3> mx: #<mutex #8 channel> cv: #<condition-variable #9 channel> limit: 3 eof: #t>
```
:::

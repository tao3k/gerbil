# Service transfer ownership

`:std/ensemble/svc/proto/transfer` wraps generic data handlers with service-owned
cancellation and completion. Host remains responsible for one-shot stream admission.

A service stopping with a transfer in flight has two tasks. It must signal
cancellation and observe when the handler has finished using the service's
resources.

```scheme
(import :std/ensemble/svc/proto/transfer)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`!TransferDone`](#transferdone), [`proto:transfer/events`](#transferdone) | Notify the owner when a transfer finishes. |
| [`service-transfer`](#service-transfer) | Track the owner, stream and state of a single transfer. |
| [`log`](#log) | Report transfer events and failures. |
| [`service-transfer-finish!`](#service-transfer-finish) | Mark a transfer complete and notify its owner. |
| [`service-transfer-handle!`](#service-transfer-handle) | Claim a pending transfer and handle its stream. |
| [`service-transfer-stop!`](#service-transfer-stop) | Cancel a transfer and release its resources. |
| [`service-transfer-remove!`](#unclaimed-retirement), [`service-transfer-expire!`](#unclaimed-retirement) | Retire an unclaimed transfer on removal or expiry. |

## Reference

### Types and templates

#### !TransferDone

```scheme def
(defclass !TransferDone
  ((transfer : service-transfer))
  final: #t)
```

Local-only completion carrying the ownership record on `/svc/data/events/local`.
No wire reader is registered. The service uses it to join the finished handler
and remove the record. The actor's control protocol remains independent.

#### service-transfer

```scheme def
(defclass service-transfer
  ((owner       :  LocalActor)
   (handler     :  StreamHandler)
   (name        :  :string)
   (operation   :~ (one-of upload download))
   (destination :? :string := #f)
   (protocol    :? :string := #f)
   (mutex       :  :mutex := (make-mutex 'service-transfer))
   (state       :~ (one-of pending active closing done) := 'pending)
   (stream      :? Stream := #f)
   (thread      :? :thread := #f)
   (done        :  Completion := (make-completion 'service-transfer)))
  final: #t)
```

Wraps a StreamHandler with its owner actor, operation/name, optional upload
destination, protocol, mutex, state, accepted stream, handler thread, and completion.
States are pending, active, closing, and done. State changes under the mutex elect
one owner: either the accepted handler or an unclaimed retirement callback. No
lock is held across stream I/O, storage cleanup, or joins.

### Constants

#### log

```scheme def
log
```

Logger `/ensemble/svc/proto/data`, shared by transfer wrappers. DEBUG includes
operation/name and transfer outcomes; WARN reports transfer failures using
`exception:`. Neither the protocol grant nor payload bytes are included.

### Procedures

#### service-transfer-finish!

```scheme def
(def (service-transfer-finish! (self : service-transfer))
  => :void)
```

Marks the record done, posts its completion, and sends the local owner notification.
Only the elected owner invokes it, once, after handler cleanup.

#### service-transfer-handle!

```scheme def
(def (service-transfer-handle! (self   : service-transfer)
                          (stream : Stream))
  => :void)
```

Claims pending ownership under the mutex, records the accepted stream and thread,
then delegates to the generic handler. A callback arriving after cancellation closes
its stream instead. Errors are logged and rethrown to Host, which aborts the stream;
completion still follows resource cleanup.

#### service-transfer-stop!

```scheme def
(def (service-transfer-stop! (self    : service-transfer)
                        (control : NetworkControl))
  => :void)
```

Unregisters the protocol, claims pending cleanup if an asynchronous callback has not
already done so, closes any accepted stream, waits for completion, and joins the
active handler. A late admitted callback sees cancellation and closes its stream.
Join errors are logged without turning a transfer failure into a service failure.

#### Unclaimed retirement

```scheme def
(def (service-transfer-expire! (self : service-transfer))
  => :void)
(def (service-transfer-remove! (self : service-transfer))
  => :void)
```

`service-transfer-remove!` and `service-transfer-expire!` atomically claim pending cleanup and
invoke the matching handler callback. Competing callbacks become no-ops. Completion
is posted even if cleanup raises. An accepted transfer retains its stream ownership.

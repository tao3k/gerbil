# Service transfer ownership

`:std/ensemble/svc/proto/transfer` wraps generic data handlers with service-owned
cancellation and completion. Host remains responsible for one-shot stream admission.

## Exports

| Export and generated bindings | Reference |
| --- | --- |
| `service-transfer` | [Ownership record](#service-transfer) |
| `!TransferDone`, `proto:transfer/events` | [Local completion](#transferdone) |
| `log` and generated log macros | [Logging](#log) |
| `service-transfer-handle!` | [Admission](#service-transfer-handle) |
| `service-transfer-remove!`, `service-transfer-expire!` | [Unclaimed retirement](#unclaimed-retirement) |
| `service-transfer-finish!` | [Completion](#service-transfer-finish) |
| `service-transfer-stop!` | [Cancellation](#service-transfer-stop) |

## Reference

### service-transfer

Wraps a StreamHandler with its owner actor, operation/name, optional upload
destination, protocol, mutex, state, accepted stream, handler thread, and completion.
States are pending, active, closing, and done. State changes under the mutex elect
one owner: either the accepted handler or an unclaimed retirement callback. No
lock is held across stream I/O, storage cleanup, or joins.

### !TransferDone

Local-only completion carrying the ownership record on `/svc/data/events/local`.
No wire reader is registered. The service uses it to join the finished handler
and remove the record. The actor's control protocol remains independent.

### log

Logger `/ensemble/svc/proto/data`, shared by transfer wrappers. DEBUG includes
operation/name and transfer outcomes; WARN reports transfer failures using
`exception:`. Neither the protocol grant nor payload bytes are included.

### service-transfer-handle!

Claims pending ownership under the mutex, records the accepted stream and thread,
then delegates to the generic handler. A callback arriving after cancellation closes
its stream instead. Errors are logged and rethrown to Host, which aborts the stream;
completion still follows resource cleanup.

### Unclaimed retirement

`service-transfer-remove!` and `service-transfer-expire!` atomically claim pending cleanup and
invoke the matching handler callback. Competing callbacks become no-ops. Completion
is posted even if cleanup raises. An accepted transfer retains its stream ownership.

### service-transfer-finish!

Marks the record done, posts its completion, and sends the local owner notification.
Only the elected owner invokes it, once, after handler cleanup.

### service-transfer-stop!

Unregisters the protocol, claims pending cleanup if an asynchronous callback has not
already done so, closes any accepted stream, waits for completion, and joins the
active handler. A late admitted callback sees cancellation and closes its stream.
Join errors are logged without turning a transfer failure into a service failure.

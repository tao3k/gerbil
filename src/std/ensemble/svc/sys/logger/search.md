# Logger search internals

`:std/ensemble/svc/sys/logger/search` scans open file snapshots and owns their
Readers in a temporary actor. The public API and limits are documented with the
[Logger service](../logger.md#paginated-log-searches).

## Exports

| Export | Reference |
| --- | --- |
| `log-search` and generated class bindings | [Scan state](#log-search) |
| `open-log-search` | [Open snapshots](#open-log-search) |
| `log-search-next!` | [Scan a page](#log-search-next) |
| `log-search-close!` | [Release snapshots](#log-search-close) |
| `logger-search-thread` | [Search actor](#logger-search-thread) |
| `proto:logger/search` | [Private protocol](#protologgersearch) |
| `!LoggerSearchDone` | [Owner notification](#loggersearchdone) |

## Ownership

The service starts a child with the initial request Envelope and tracks its thread
for capacity and shutdown. The child registers its canonical Handle, obtains a
unique protocol with `actor-next-interaction-protocol!`, and grants that capability
to the requesting Host for the configured TTL. It answers clients directly and
receives continuation/close requests on the granted protocol. The Host authorizes
remote requests; the child mailbox serializes them. There is no cursor lookup table,
caller-identity check, or page relay in the service.

On termination the child closes its Readers, notifies its owner, and sends any
terminal reply. The owner joins it and removes it from its child list. Notification
precedes the reply, so a subsequent start request sees the retirement first.

No whole-file copies or repeated scans are needed. Each exhausted Reader is closed
immediately; remaining Readers and any pending match are released on termination.
Standard actor-control shutdown stops and joins searches during service cleanup.
The owner uses `shutdown-actor` and catches/logs search-child join failures, always
removing the child from tracking. These failures do not invoke Logger failure policy.

## Reference

### log-search

Internal mutable scan state: `config`, `cursor`, compiled `pattern`, remaining
`files`, a nullable `pending` match, and `closed`. It belongs to one actor and has
no internal locking. It is never serialized or returned by the public API.

### open-log-search

`(open-log-search files pattern config cursor) => log-search` compiles the regexp,
checks inventory size and expiry, and acquires finite snapshots through `LogFiles`.
Gzip snapshots are wrapped with `open-inflate-reader`; all inputs use the existing
buffered UTF-8 line reader. Partial acquisition failure closes earlier snapshots.
The caller owns the result and must call `log-search-close!`.

### log-search-next!

`(log-search-next! search) => LogSearchPage` advances the scan under configured
match, text-character, and scan-character limits. Zero disables each limit independently.
A matching line that exceeds the
remaining page space is retained for the next page. Empty continuation pages are
valid. Closed or expired state raises `Closed`; invalid UTF-8, IO errors, and lines
reaching a nonzero configured character limit fail the search. The caller still owns
cleanup after errors. The worker converts these failures to actor results.

### log-search-close!

`(log-search-close! search) => void` clears owned state and attempts every Reader
close, raising the first cleanup failure. Repeated calls do nothing.

### logger-search-thread

`(logger-search-thread owner files pattern config initial) => void` creates the
cursor grant, opens the scan, and replies to the initial Envelope. It then handles
`!SearchNext`/`!SearchClose` on the cursor protocol and ordinary actor ping/shutdown.
Its receive deadline is the token's expiry. Operation work runs outside the receive-only timeout handler,
so an IO timeout cannot be mistaken for idle cursor expiration. All exit paths
close the scan and send one terminal notification. The owning service joins it.

### proto:logger/search

`"/sys/logger/search/local"` carries child retirement notifications to the owner.
Cursor requests use each child's unique granted interaction protocol.

### !LoggerSearchDone

Contains only the retiring thread. This local-only class has no wire reader.
Cleanup finishes before the notification is sent; it carries no client result.

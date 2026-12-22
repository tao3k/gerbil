# Data transfers

## Overview

`:std/ensemble/svc/proto/data` provides capability-scoped, one-shot uploads and downloads over
Host application streams, with optional incremental zlib compression.

It does not own storage, choose filesystem roots, install modules, or rotate logs.
The service receiving an operation determines which of its resources it exposes.

A service can arrange a transfer in a small request and move the contents on a
separate stream. This keeps large payloads out of actor messages and lets the
service choose where the bytes go.

```scheme
(import :std/ensemble/svc/proto/data)
```

Use actor messages for bounded control requests and existing Host application
streams for bulk data. Transfer workers own their streams and file handles and
release them on success, failure, cancellation, or service shutdown. Do not buffer
whole files in actor messages or build a second stream transport.

### Download handshake

1. The client requests data from the owning service through its actor protocol.
2. The service authorizes the request, prepares the transfer, and registers a
   temporary one-shot handler at `/tmp/data/<nonce>` with an expiration.
3. The service returns the protocol and a capability token granted to the client
   for retrieving this transfer. Register the handler before publishing the reply.
4. The client opens a Host application stream to the server using that protocol
   and token. The first authorized admission atomically consumes and unregisters
   the one-shot handler, then the client reads the data from the accepted stream.
5. On completion or failure, the server releases the stream and transfer resources.

Generate the nonce from cryptographically random bytes, encoded as URL-safe Base64
without padding. Reuse `:std/crypto/random` and `:std/encoding/base64`. A 32-byte
nonce gives a 43-character path component. Register the exact protocol before
returning it; do not replace an existing handler if registration collides.

Reuse Host's exact-protocol handlers, expiration notifications, and UCAN grants.
The stream-open API accepts a DELEGATE parent token; grant it to the requesting
client DID for this transfer protocol with a finite expiration. The protocol name
identifies the transfer; it is not a substitute for capability authorization.

One-shot consumption must be atomic with Host stream admission: admit exactly one
authorized stream and remove the registration before another open can be admitted.
Subsequent opens are denied, including while the accepted download is running.
Unregistering later inside the handler callback is insufficient because concurrent
opens could already have been admitted. Use Host's `add-stream-handler!` with
`one-shot: #t` to provide this guarantee.

Unregistration does not close the accepted stream or release the resources it now
owns. Consuming a one-shot registration invokes only its stream callback, without
a removal notification. Expiration or cancellation releases an unclaimed transfer.
Clients need not issue a removal request. A failed consumed transfer requires a
new request.

### Stream encoding

Host application streams are not compressed by default. The actor-message transport
adds zlib explicitly; data transfers can likewise reuse `:std/encoding/zlib`'s
`open-deflate-writer` and `open-inflate-reader` around stream I/O.

The transfer encoding is `none` (default) or `zlib`. The service selects the encoding
when publishing the transfer; the ticket tells the client which decoder to use.
Services can negotiate accepted encodings in their request protocol. Use zlib for
compressible payloads and plain transfer for already-compressed artifacts such as
rotated logs. Compression is per transfer and incremental; no whole-file buffering.

### Ownership and completion

The `DataTransfer` response contains `protocol`, `token`, `encoding`, and `live`.
The client already knows the server Host DID from its service request;
the token carries the authorization expiration. Service-specific resource metadata
belongs in the enclosing service response rather than the generic transfer record.

The client helper opens a finite stream with the returned protocol/token, using
the token's expiration as its deadline, and exposes a Reader, adding the inflater
when the encoding is zlib. It finishes the unused client-to-server direction.
Closing the reader cancels
the download and releases its stream. The server helper owns the accepted stream,
copies incrementally from its source, and finalizes compression before gracefully
closing the writer. Compressor close also closes the underlying stream writer;
no detachable wrapper is used. The existing zlib wrapper propagates compression
errors but suppresses underlying writer-close errors. Transfer failure aborts
the stream before compressor cleanup rather than presenting successful end of data.
The source closes on completion, failure, expiration, explicit handler removal,
or Host shutdown. Successful transfers finish gracefully; callers must close their
returned readers even after EOF.

Writer close finishes only the sending direction. Network automatically retires
the stream after both FINs, drained input, and release of outstanding transport
work. The download helper already closes the client's unused writer; the server
then closes its selected writer after copying. No extra server-side stream abort
is needed on success. Closing the returned client Reader remains required to
release its wrapper resources (including the zlib inflater) and to abort any
unfinished transfer.

Host supplies the handler actor and expiration/removal callbacks. The helper creates
no additional worker or registry. The source Reader must support cooperative reads:
Host shutdown aborts stream I/O, but cannot interrupt an arbitrary blocking source
read. Services must arrange termination of such sources as part of their shutdown.

Keep the data payload a byte stream. Log selection, multiple-file packaging, and
search-result representation belong to their owning service protocol. A known
payload length may be supplied as resource metadata and checked by the client;
it describes decoded bytes when transfer compression is used.

### Upload completion

FS exposes uploads through `put-file`. The ticket uses the same one-shot admission,
client-bound grant, and finite expiration as downloads. The client calls `send-data!`
with its source Reader. The helper borrows that Reader; the caller closes it.

The upload handler copies at most the expected decoded size using `delimit-reader`
and `io-copy!`, then checks `delimited-remaining` and EOF. Buffered `peek-u8`
checks the decoded and transport boundaries without explicit single-byte probes. Zlib uploads use strict trailer
validation. Receiving fewer or more bytes, malformed compression, disconnect, or
expiry aborts the stream and closes the receiver without committing. Compression
cannot bypass the decoded size limit. Decoded EOF and transport FIN are both
required before publication.

After copying, the handler closes the destination Writer and invokes `commit!`.
Only successful commit sends the v1 completion response: the single byte `0x01`
on the reverse stream direction, followed by FIN. This response is uncompressed.
Failure aborts instead of returning a success byte. The client waits for both the
success byte and response EOF, then closes the stream. If publication succeeds but
the response is lost, the result is uncertain; there is no automatic replay.

`DataReceiver.close` always runs, including on expiration/removal before admission.
FS uses it to discard unpublished staging. A borrowed Reader wrapper lets the zlib
decoder free its native state without closing the stream's response direction.
Services that need cancellation can wrap a constructed handler before calling
`publish-data!`; FS uses this to own pending and accepted transfers through shutdown.
The generic protocol has no transfer registry or extra worker actor.

Range/resume and multiple-file representation remain outside this protocol. Resource
selection, permissions, upload size policy, and filesystem publication belong to the
owning service. Logger's `get-log` continues to use the download helper unchanged.

## Exports

| Binding | Purpose |
| --- | --- |
| [`DataReceiver`](#datareceiver) | Local upload destination with commit and cleanup. |
| [`DataTransfer`](#datatransfer) | Serializable stream protocol, capability token, and encoding. |
| [`new-download-handler`](#new-download-handler) | Construct a source-owning download handler. |
| [`new-upload-handler`](#new-upload-handler) | Construct a receiver-owning upload handler. |
| [`open-data-reader`](#open-data-reader) | Open a download and return its owning Reader. |
| [`publish-data!`](#publish-data) | Publish an owning one-shot StreamHandler. |
| [`send-data!`](#send-data) | Upload a borrowed Reader and await publication confirmation. |
| [`serve-data!`](#serve-data) | Publish a one-shot download and transfer ownership of its source. |

## Reference

### Types and templates

#### DataReceiver

```scheme def
(interface (DataReceiver Closer)
  (writer)
  => Writer
  (commit!)
  => :void)
```

Local interface extending Closer. `writer()` returns the borrowed destination
Writer; `commit!()` publishes it after the handler has closed that Writer. `close()`
closes any remaining resources and discards unpublished data. Implement Closer
separately so downcasting works. Commit must complete synchronously; exceptions
prevent the success response. No serialization or remote authority is attached to
this local interface.

#### DataTransfer

```scheme def
(defclass DataTransfer
  ((protocol :  :string)
   (token    :  Token)
   (encoding :~ (one-of none zlib) := 'none)
   (live     :  :boolean := #f))
  final: #t)
```

Ordinary serializable object with `defobject-untaint`:

| Slot | Type | Meaning |
| --- | --- | --- |
| `protocol` | `:string` | Exact one-shot stream protocol, `/tmp/data/<nonce>`. |
| `token` | `Token` | DELEGATE grant from the server Host to the requesting client DID. |
| `encoding` | `(one-of none zlib)` | Byte-stream encoding; defaults to `none`. |
| `live` | `:boolean` | Keep the client write direction open for subscription cancellation; defaults to false. |

Treat issued tickets and their tokens as immutable. Possession of the protocol name
does not confer access; Host performs normal UCAN authorization on stream admission.

### Procedures

#### new-download-handler

```scheme def
(def (new-download-handler (source : Reader)
                            encoding: (encoding :~ (one-of none zlib) := 'none))
  => StreamHandler)
```

Constructs a handler owning the source Reader. Publish it, or invoke `on-remove`
to release it. `serve-data!` combines this constructor with `publish-data!`.

#### new-upload-handler

```scheme def
(def (new-upload-handler (receiver : DataReceiver)
                          (size     :~ nonnegative-integer? :- :integer)
                          encoding: (encoding :~ (one-of none zlib) := 'none))
  => StreamHandler)
```

Constructs a handler owning a DataReceiver. `size` is an exact nonnegative integer,
measured in decoded bytes; zero means an empty payload. Encoding is `none` or `zlib`.
Publish the handler, or invoke `on-remove` to release the receiver.

#### open-data-reader

```scheme def
(def (open-data-reader (host     : Host)
                       (server   : :string)
                       (transfer : DataTransfer))
  => Reader)
```

`host` is the client Host, `server` the serving Host DID, and `transfer` a DataTransfer.
Host resolves/connects to the server and uses the supplied grant for the finite
stream. The returned Reader yields decoded bytes and must be closed by its owner.
For ordinary downloads the helper closes the request direction immediately. Live
transfers leave it open, letting the serving handler detect reader closure through
its own read direction, even while no records are being produced.
Opening failure cleans up any opened stream. Expired, consumed, or unauthorized
tickets fail through the existing Host/Network errors; no automatic replay occurs.

#### publish-data!

```scheme def
(def (publish-data! (host    : Host)
                    (client  : :string)
                    (handler : StreamHandler)
                    (expire  : :integer)
                    encoding: (encoding :~ (one-of none zlib) := 'none)
                    live: (live : :boolean := #f))
  => DataTransfer)
```

Takes ownership of a StreamHandler on entry. Registers it with the existing random
protocol, exact expiration, client grant, and one-shot admission. Registration failure
calls `on-remove`; successful publication leaves callback ownership with Host.
`encoding` describes the handler's body encoding and must agree with its construction.
`live: #t` marks a subscription whose request direction must remain open until the
client closes its reader. The handler owns that direction and its cancellation logic.
This procedure lets a service insert its ownership wrapper without reproducing
nonce generation, grant issuance, or registration rollback.

#### send-data!

```scheme def
(def (send-data! (host     : Host)
                 (server   : :string)
                 (transfer : DataTransfer)
                 (source   : Reader))
  => :void)
```

Opens the ticket's finite stream, sends bytes from the borrowed Reader, finishes
the writer (including compression), and waits for the upload completion response.
Always closes the stream. Source failures abort before compressor cleanup so they
cannot masquerade as successful uploads. The source remains owned by the caller.

#### serve-data!

```scheme def
(def (serve-data! (host     : Host)
                  (client   : :string)
                  (source   : Reader)
                  (expire   : :integer)
                  encoding: (encoding :~ (one-of none zlib) := 'none))
  => DataTransfer)
```

`host` is the serving Host, `client` its authorized caller's canonical DID, and
`source` a Reader. `expire` is a future exact Unix expiration, used for both the
grant and the pending handler. The service must authorize its resource request
before calling this helper. A fresh 32-byte random nonce is encoded as unpadded
base64url for each registration.

Ownership of `source` transfers when the procedure body is entered. Do not read or
close it afterwards. Failed publication closes it; successful publication hands
cleanup to Host's one-shot handler. Explicitly removing `transfer.protocol` cancels
an unclaimed download, with source cleanup in the asynchronous removal callback.
Registration rejects a collision instead of replacing another handler.

The expiration also bounds the active stream's authority; it is not merely a
deadline for claiming the ticket. Choose it to allow the intended transfer duration.

# Standard I/O

## Overview

Gerbil programs exchange bytes through `Reader` and `Writer`. Files, sockets,
ports and memory buffers can all supply the same interface. Add buffering
for lookahead, binary numbers or UTF-8. Add [message framing](io/msg.md)
when a stream must carry a sequence of distinct payloads. See the overviews of
[I/O interfaces](io/interface.md), [buffered streams](io/bio.md) and
[sockets](io/socket.md) for help choosing an endpoint.

```scheme
(import :std/io)
```

### Reading and writing in memory

`with-buffered-writer` can collect a result in memory. A string supplied
to `with-buffered-reader` is input text. To read a file, use a file reader
or pass file settings as a list.

```scheme
(def bytes
  (with-buffered-writer (out 'u8vector)
    (out.write-u16 42)
    (out.write-string-utf8 "OK")))
bytes                                      ; => #u8(0 42 79 75)
(def (decode (in : BufferedReader))
  (let* ((tag (in.read-u16))
         (text (in.read-string-utf8-bytes 2)))
    [tag text]))
(call-with-buffered-reader bytes decode)    ; => (42 "OK")
```

### Ownership and concurrency

Give each direction of a stream a single owner at a time. A full-duplex
socket can have one reader and one writer running concurrently. A third
thread can close the socket. Coordinate this with the two workers, which
may still be blocked in I/O when shutdown begins.

An I/O method may block, return or raise. Its implementation and any
procedures it invokes must keep continuation escapes and reentry within
the method boundary. Code that opens a resource should arrange its
cleanup before starting I/O.

### Base socket functionality

[Network addresses](net/address.md) distinguish IP hosts, endpoints and
DNS names. Use `stream-connect` for a resolved or resolvable address,
or `tcp-connect` and `unix-connect` for an endpoint of known type.

### Stream sockets

A listener accepts a new `StreamSocket` for each connection. Closing the
listener stops new accepts. The application owns the accepted sockets.

```scheme
(def (echo (client : StreamSocket))
  (unwind-protect
    (io-copy! (client.reader) (client.writer))
    (client.close)))
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`BufferedReader`](#bufferedreader) | Inspect, push back or bound input. |
| [`BufferedWriter`](#bufferedwriter) | Accumulate bytes and flush them. |
| [`ClientSocket`](#clientsocket) | Send and receive on a socket. |
| [`Closer`](#closer) | Release an I/O resource. |
| [`DatagramSocket`](#datagramsocket) | Send and receive datagrams. |
| [`Delimited`](io/delimited.md#delimited) | Bounded input streams. |
| [`dummy-io`](#dummy-io), [`dummy`](#dummy-io), [`dummy-reader`](#dummy-io), [`dummy-writer`](#dummy-io) | Discard output or provide empty input. |
| [`FileIO`](#fileio), [`InputFileIO`](#fileio), [`OutputFileIO`](#fileio), [`InputOutputFileIO`](#fileio) | Access seekable file devices. |
| [`io-count`](#io-count), [`input-count`](#io-count), [`output-count`](#io-count), [`dummy-output-count`](#io-count) | Track transferred bytes. |
| [`MessageReader`](io/msg.md#messagereader) | Length-prefixed messages. |
| [`MessageSizeError`](io/msg.md#messagesizeerror) | Length-prefixed messages. |
| [`MessageWriter`](io/msg.md#messagewriter) | Length-prefixed messages. |
| [`NetworkTimeout`](#networktimeout) | Set per-direction timeouts. |
| [`PeekableReader`](#peekablereader) | Look ahead by one byte. |
| [`Reader`](#reader) | Read bytes into a u8vector. |
| [`Seeker`](#seeker) | Move a file cursor. |
| [`ServerSocket`](#serversocket) | Accept incoming connections. |
| [`Socket`](#socket) | Inspect endpoints and set socket options. |
| [`StreamSocket`](#streamsocket) | Open byte streams on a connection. |
| [`Writer`](#writer) | Write a range of bytes. |
| [`default-buffer-size`](#default-buffer-size), [`small-buffer-size`](#default-buffer-size), [`very-small-buffer-size`](#default-buffer-size) | Choose a buffer capacity. |
| [`default-connect-timeout`](#default-connect-timeout), [`default-listen-backlog`](#default-connect-timeout), [`default-listen-sockopts`](#default-connect-timeout) | Inspect socket defaults. |
| [`default-file-reader-flags`](#default-file-reader-flags), [`default-file-writer-flags`](#default-file-reader-flags) | Inspect file flags. |
| [`byte?`](#byte), [`nonnegative-integer?`](#byte), [`previous-input?`](#byte) | Check buffer arguments. |
| [`defreader-ext`](#defreader-ext), [`defreader-ext*`](#defreader-ext), [`defwriter-ext`](#defreader-ext), [`defwriter-ext*`](#defreader-ext) | Define buffered extensions. |
| [`with-buffered-reader`](#with-buffered-reader) | Bind a buffered reader for a body. |
| [`with-buffered-writer`](#with-buffered-writer) | Bind a buffered writer for a body. |
| [`append-u8vectors`](#append-u8vectors) | Concatenate byte buffers. |
| [`call-with-buffered-reader`](#call-with-buffered-reader) | Borrow a buffered reader. |
| [`call-with-buffered-writer`](#call-with-buffered-writer) | Write through a temporary buffer. |
| [`call-with-file-reader`](#call-with-file-reader), [`call-with-file-reader/lock`](#call-with-file-reader) | Read within a file's lifetime. |
| [`call-with-file-writer`](#call-with-file-writer), [`call-with-file-writer/lock`](#call-with-file-writer) | Write within a file's lifetime. |
| [`call-with-temporary-directory`](#call-with-temporary-directory) | Work in a temporary directory. |
| [`call-with-temporary-file`](#call-with-temporary-file) | Work with a temporary file. |
| [`call-with-temporary-file-name`](#call-with-temporary-file-name) | Scope a temporary pathname. |
| [`clear-temporary-file!`](#clear-temporary-file) | Clean up a temporary pathname. |
| [`current-temporary-directory`](#current-temporary-directory) | Select the temporary directory. |
| [`delimit-buffered-reader`](io/delimited.md#delimit-buffered-reader) | Bounded input streams. |
| [`delimit-reader`](io/delimited.md#delimit-reader) | Bounded input streams. |
| [`delimited-remaining`](io/delimited.md#delimited-remaining) | Bounded input streams. |
| [`get-io-count`](#get-io-count) | Read a transfer count. |
| [`get-memory-output-string-utf8`](#get-memory-output-string-utf8), [`get-memory-output-u8vector`](#get-memory-output-string-utf8) | Extract buffered memory output. |
| [`io-copy!`](#io-copy) | Copy a reader to a writer. |
| [`make-temporary-file-name`](#make-temporary-file-name) | Generate a temporary pathname. |
| [`maximum-message-size-limit`](io/msg.md#maximum-message-size-limit) | Length-prefixed messages. |
| [`open-buffered-reader`](#open-buffered-reader) | Buffer binary input. |
| [`open-buffered-writer`](#open-buffered-writer) | Buffer binary output. |
| [`open-detachable-reader`](#open-detachable-reader), [`open-detachable-writer`](#open-detachable-reader) | Borrow a stream through a closable view. |
| [`open-file-reader`](#open-file-reader), [`open-file-reader/lock`](#open-file-reader) | Open a file for reading. |
| [`open-file-writer`](#open-file-writer), [`open-file-writer/lock`](#open-file-writer) | Open a file for writing. |
| [`open-input-count-reader`](#open-input-count-reader), [`open-output-count-writer`](#open-input-count-reader), [`open-output-length-writer`](#open-input-count-reader) | Count bytes in transit. |
| [`open-input-file-io`](#open-input-file-io), [`open-input-file-io/lock`](#open-input-file-io), [`open-input-output-file-io`](#open-input-file-io), [`open-input-output-file-io/lock`](#open-input-file-io), [`open-output-file-io`](#open-input-file-io), [`open-output-file-io/lock`](#open-input-file-io) | Open a seekable file. |
| [`open-input-port-buffered-reader`](#open-input-port-buffered-reader), [`open-output-port-buffered-writer`](#open-input-port-buffered-reader), [`open-string-port-buffered-reader`](#open-input-port-buffered-reader), [`open-string-port-buffered-writer`](#open-input-port-buffered-reader) | Adapt a port. |
| [`open-memory-buffered-reader`](#open-memory-buffered-reader), [`open-memory-buffered-writer`](#open-memory-buffered-reader) | Use explicit memory storage. |
| [`open-message-reader`](io/msg.md#open-message-reader) | Length-prefixed messages. |
| [`open-message-writer`](io/msg.md#open-message-writer) | Length-prefixed messages. |
| [`open-source-buffered-reader`](#open-source-buffered-reader), [`open-sink-buffered-writer`](#open-source-buffered-reader) | Supply storage for a stream. |
| [`raise-message-size-error`](io/msg.md#raise-message-size-error) | Length-prefixed messages. |
| [`read-all-from-reader`](#read-all-from-reader) | Collect the remaining input. |
| [`stream-connect`](#stream-connect) | Connect to a stream endpoint. |
| [`stream-listen`](#stream-listen) | Listen at a stream endpoint. |
| [`tcp-connect`](#tcp-connect), [`tcp-listen`](#tcp-connect) | Open a TCP client or server. |
| [`udp-multicast-socket`](#udp-multicast-socket), [`udp-socket`](#udp-multicast-socket) | Open a datagram socket. |
| [`unix-connect`](#unix-connect), [`unix-listen`](#unix-connect) | Open a local client or server. |

## Reference

### Types and templates

#### BufferedReader

`available` counts bytes already buffered. `delimit` returns a reader sharing this stream with an upper bound on the number of bytes it can read. `put-back` prepends one byte or a list of bytes. Do not interleave reads from the parent and its delimited view.

```scheme def
(interface (BufferedReader PeekableReader)
  (put-back (previous-input : (U :fixnum (List :fixnum))))
  => :void
  (skip (count :~ nonnegative-fixnum? :- :fixnum))
  => :void
  (delimit (limit :~ nonnegative-integer? :- :integer))
  => BufferedReader
  (available)
  => :fixnum)
```

The following extension methods use the buffered interface. Fixed-width integers use big-endian byte order. The width in `read-uint` and `write-uint` is measured in bytes. `read-u8!` requires a byte. `read-string-utf8-bytes` takes a byte count, while `read-string-utf8` fills an existing string.

```text
(peek-char-utf8 reader)
(read-char-utf8 reader)
(read-char-utf8! reader)
(read-f32 reader) => :flonum
(read-f64 reader) => :flonum
(read-line-utf8 reader (sep #\newline : :t) (include-sep? #f : :boolean) (max-chars 0 : :fixnum))
(read-s16 reader) => :fixnum
(read-s32 reader) => :integer
(read-s64 reader) => :integer
(read-s8 reader) => :fixnum
(read-sint reader (len :~ signed-byte-width? :- :fixnum)) => :integer
(read-string-utf8 reader (str : :string) (start 0 :~ (in-range? 0 (string-length str)) :- :fixnum) (end (string-length str) :~ (in-range-inclusive? start (string-length str)) :- :fixnum) (need 0 :~ nonnegative-fixnum? :- :fixnum) (chars #f :? :box)) => :fixnum
(read-string-utf8-bytes reader (byte-count :~ nonnegative-fixnum? :- :fixnum)) => :string
(read-u16 reader) => :fixnum
(read-u32 reader) => :integer
(read-u64 reader) => :integer
(read-u8! reader) => :fixnum
(read-uint reader (len : :fixnum)) => :integer
(read-varint reader (max-bits 64 : :fixnum)) => :integer
(read-varuint reader (max-bits 64 : :fixnum)) => :integer
```

#### BufferedWriter

`write-u8` accepts a byte. `flush` forwards pending bytes to the underlying output. When borrowing a port use `with-buffered-writer` to ensure pending output is flushed on exit.

```scheme def
(interface (BufferedWriter Writer)
  (write-u8 (u8 :~ byte? :- :fixnum))
  => :fixnum
  (flush)
  => :void)
```

The following extension methods use the buffered interface. Fixed-width integers use big-endian byte order. The width in `read-uint` and `write-uint` is measured in bytes.

```text
(write-char-utf8 writer (char : :char))
(write-f32 writer (float : :flonum))
(write-f64 writer (float : :flonum))
(write-line-utf8 writer (str : :string) (separator #\newline : :t))
(write-s16 writer (int : :fixnum))
(write-s32 writer (int : :integer))
(write-s64 writer (int : :integer))
(write-s8 writer (int : :fixnum))
(write-sint writer (int : :integer) (len :~ signed-byte-width? :- :fixnum))
(write-string-utf8 writer (str : :string) (start 0 :~ (in-range-inclusive? 0 (string-length str)) :- :fixnum) (end (string-length str) :~ (in-range-inclusive? start (string-length str)) : :fixnum))
(write-u16 writer (uint : :fixnum))
(write-u32 writer (uint : :integer))
(write-u64 writer (int : :integer))
(write-uint writer (uint : :integer) (len : :fixnum))
(write-varint writer (int : :integer) (max-bits 64 : :fixnum))
(write-varuint writer (uint : :integer) (max-bits 64 : :fixnum))
```

#### ClientSocket

Check the count returned by each socket operation. For complete writes on a stream, use its `Writer` view.

```scheme def
(interface (ClientSocket Socket)
  (recv (u8v   :  :u8vector)
        (start :~ (in-range? 0 (u8vector-length u8v))               :- :fixnum :=  0)
        (end   :~ (in-range-inclusive? start (u8vector-length u8v)) :- :fixnum := (u8vector-length u8v))
        (flags :  :fixnum                                                      :=  0))
  => :fixnum
  (send (u8v   :  :u8vector)
        (start :~ (in-range? 0 (u8vector-length u8v))               :- :fixnum :=  0)
        (end   :~ (in-range-inclusive? start (u8vector-length u8v)) :- :fixnum := (u8vector-length u8v))
        (flags :  :fixnum                                                      :=  0))
  => :fixnum)
```

#### Closer

Call `(obj.close)` on a typed receiver or `(Closer-close obj)` through the interface. Arrange for cleanup on both normal return and exceptions.

```scheme def
(interface Closer
  (close) => :void)
```

#### DatagramSocket

Use `recvfrom` and `sendto` with individual peers, or `connect` to select a peer for `send` and `recv`.

```scheme def
(interface (DatagramSocket ClientSocket)
  (recvfrom (peer   :  :box)
            (u8v    :  :u8vector)
            (start  :~ (in-range? 0 (u8vector-length u8v))               :- :fixnum :=  0)
            (end    :~ (in-range-inclusive? start (u8vector-length u8v)) :- :fixnum := (u8vector-length u8v))
            (flags  :  :fixnum                                           :=  0))
  => :fixnum
  (sendto (peer   :  Address)
          (u8v    :  :u8vector)
          (start  :~ (in-range? 0 (u8vector-length u8v))               :- :fixnum :=  0)
          (end    :~ (in-range-inclusive? start (u8vector-length u8v)) :- :fixnum := (u8vector-length u8v))
          (flags  :  :fixnum                                                      :=  0))
  => :fixnum
  (connect (peer : Address))
  => :void)
```

#### dummy-io

```scheme def
(defstruct dummy-io ())
```

The reader immediately reaches EOF. The writer accepts all bytes. A read that requires at least one byte raises a premature end-of-input error.

#### FileIO

```scheme def
(defstruct FileIO
  ((dev :- FileDevice))
  transparent:  #f)
(defclass (InputFileIO FileIO) ())
(defclass (InputOutputFileIO InputFileIO OutputFileIO) ())
(defclass (OutputFileIO FileIO) ())
```

Choose the input, output or bidirectional type according to the operations required. The file object owns its open device.

#### io-count

```scheme def
(defstruct (dummy-output-count io-count) ()
  final: #t)
(defstruct (input-count io-count) ((reader : Reader))
  final: #t)
(defstruct io-count ((count :- :integer)))
(defstruct (output-count io-count) ((writer : Writer))
  final: #t)
```

Use the counting constructors below to wrap a stream or to measure output without storing it.

#### NetworkTimeout

Set the input and output limits independently with [`IOTimeout`](time/timeout.md#iotimeout) values.

```scheme def
(interface NetworkTimeout
  (set-input-timeout! (timeo : IOTimeout))
  => :void
  (set-output-timeout! (timeo : IOTimeout))
  => :void)
```

#### PeekableReader

`peek-u8` returns the next byte without consuming it. `read-u8` advances the cursor. Both return `#!eof` at end of input.

```scheme def
(interface (PeekableReader Reader)
  (read-u8) => (U :fixnum :eof)
  (peek-u8) => (U :fixnum :eof))
```

#### Reader

`read` fills part or all of the half-open interval `[start, end)`. The result is a count. With the default `need` of zero, a positive-size read returns zero at EOF. To require a minimum, supply `need`. Failure to deliver that many bytes raises an I/O error.

```scheme def
(interface (Reader Closer)
  (read (u8v    : :u8vector)
        (start  :~ (in-range? 0 (u8vector-length u8v))               :- :fixnum := 0)
        (end    :~ (in-range-inclusive? start (u8vector-length u8v)) :- :fixnum := (u8vector-length u8v))
        (need   :~ (in-range-inclusive? 0 (fx- end start))           :- :fixnum := 0))
  => :fixnum)
```

#### Seeker

`seek` takes an offset and a numeric origin and returns the resulting position.

```scheme def
(interface Seeker
  (seek (position : :integer)
        (whence   : :fixnum))
  => :integer)
```

#### ServerSocket

`accept` waits for the next client and returns a stream socket. Close each accepted connection independently.

```scheme def
(interface (ServerSocket Socket)
  (accept) => StreamSocket)
```

#### Socket

`address` is the local endpoint. An unconnected socket can return a `NullAddress` from `peer-address`. The timeout methods are inherited from `NetworkTimeout`.

```scheme def
(interface (Socket NetworkTimeout Closer)
  (domain) => :fixnum
  (address) => Address
  (peer-address) => Address
  (getsockopt (opt : SockOpt))
  => :t
  (setsockopt (opt : SockOpt)
              (arg  :  :t))
  => :void)
```

#### StreamSocket

`reader` and `writer` give access to each direction of the same socket. Use `shutdown` to finish a direction and `close` to release the connection.

```scheme def
(interface (StreamSocket ClientSocket)
  (reader) => Reader
  (writer) => Writer
  (shutdown (direction : :fixnum))
  => :void)
```

#### Writer

A successful `write` consumes the entire half-open interval `[start, end)` and returns `end - start`. Implementations must complete partial writes internally or raise.

```scheme def
(interface (Writer Closer)
  (write (u8v   :  :u8vector)
         (start :~ (in-range-inclusive? 0 (u8vector-length u8v))     :- :fixnum := 0)
         (end   :~ (in-range-inclusive? start (u8vector-length u8v)) :- :fixnum := (u8vector-length u8v)))
  => :fixnum)
```

### Implemented interfaces

A file opened for input implements `Reader` and `Seeker`. An output file
implements `Writer` and `Seeker`. A stream socket supplies separate reader
and writer views. Buffered streams extend the same byte interfaces, so
a procedure that copies bytes can also accept a buffered stream.

### Constants

#### default-buffer-size

```scheme def
(def default-buffer-size 32768)
(def small-buffer-size 1024)
(def very-small-buffer-size 256)
```

Buffer sizes are measured in bytes. Pass an explicit size or storage to the buffered constructors to override their defaults.

#### default-connect-timeout

```scheme def
(def default-connect-timeout (IOTimeout 5))
(def default-listen-backlog 5)
(def default-listen-sockopts [[SOL_SOCKET.SO_REUSEADDR . 1]])
```

The initial connection timeout is five seconds. The default listener backlog is five and the socket options enable address reuse.

#### default-file-reader-flags

```scheme def
(def default-file-reader-flags O_NOATIME)
(def default-file-writer-flags (fxior O_CREAT O_TRUNC))
```

The default writer creates a missing file and truncates an existing one. Supply explicit flags to change the open policy.

### Macros

#### byte?

```scheme def
(byte? o)
(nonnegative-integer? o)
(previous-input? pred)
```

`byte?` accepts fixnums from 0 to 255. `nonnegative-integer?` tests for an integer at least zero. `(previous-input? pred)` accepts a single matching item or a list of them.

#### defreader-ext

```scheme def
(defreader-ext (method reader . args) body ...)
(defreader-ext* (method reader . args) body ...)
(defwriter-ext (method writer . args) body ...)
(defwriter-ext* (method writer . args) body ...)
```

Use the extension forms to add operations over an existing buffered interface. See the [reader](io/bio/reader.md) and [writer](io/bio/writer.md) implementations for their use.

#### with-buffered-reader

```scheme def
(with-buffered-reader in body ...)
(with-buffered-reader (in source) body ...)
```

Bind `in` to a `BufferedReader` while evaluating the body. The short
form uses the outer value of `in` as the source. Both forms use
[`call-with-buffered-reader`](#call-with-buffered-reader) for setup and cleanup.

#### with-buffered-writer

```scheme def
(with-buffered-writer out body ...)
(with-buffered-writer (out sink) body ...)
```

Bind `out` to a `BufferedWriter` while evaluating the body. The short
form uses the outer value of `out` as the sink. Both forms use
[`call-with-buffered-writer`](#call-with-buffered-writer) for setup and cleanup.

### Procedures

#### append-u8vectors

```scheme def
(def (append-u8vectors . lsts))
```

Each argument is a list of u8vectors. The result is a fresh contiguous buffer in input order.

#### call-with-buffered-reader

```scheme def
(def {R} (call-with-buffered-reader i (f : (Fn (BufferedReader) R)))
  => (:- R))
```

Call `f` with a buffered reader for `i` and return its result. Existing buffered readers are borrowed. A temporary port adapter restores unread bytes on exit. A string denotes content. Use a list of file settings to open a file.

#### call-with-buffered-writer

```scheme def
(def (call-with-buffered-writer o f))
```

Call `f` with a buffered writer for `o`. An existing writer or port is borrowed and flushed on exit. Use `'string` or `#f` to return UTF-8 text and `'u8vector` to return bytes. A string sink names an output file. Use `'stdout` for the current output port.

#### call-with-file-reader

```scheme def
(def {R} (call-with-file-reader (path : :string)
                                (proc : (Fn (Reader) R))
                                flags: (flags : :fixnum := default-file-reader-flags))
  => R)
(def {R} (call-with-file-reader/lock (path  : :string)
                                     (proc  : (Fn (Reader) R))
                                     (timeo : :t := !NoTimeout)
                                     op:    (op    : :fixnum := LOCK_SH)
                                     flags: (flags : :fixnum := default-file-reader-flags))
  => R)
```

Pass the reader to a procedure and close it on exit. The locking variant acquires a file lock before calling the procedure.

#### call-with-file-writer

```scheme def
(def {R} (call-with-file-writer (path : :string)
                                (proc : (Fn (Writer) R))
                                flags: (flags : :fixnum := default-file-writer-flags)
                                mode:  (mode  : :fixnum := #o644))
  => R)
(def {R} (call-with-file-writer/lock (path  : :string)
                                     (proc  : (Fn (Writer) R))
                                     (timeo : :t := !NoTimeout)
                                     op:    (op    : :fixnum := LOCK_EX)
                                     flags: (flags : :fixnum := default-file-writer-flags)
                                     mode:  (mode  : :fixnum := #o644))
  => R)
```

The writer is closed on exit, including when the supplied procedure raises.

#### call-with-temporary-directory

```scheme def
(def {R} (call-with-temporary-directory (prefix : :string)
                                        (proc   : (Fn (:string) R))
                                        suffix: (suffix : :string := ""))
  => (:- R))
```

The procedure receives the path of a temporary directory.

#### call-with-temporary-file

```scheme def
(def {R} (call-with-temporary-file (prefix : :string)
                                   (proc   : (Fn (InputOutputFileIO) R))
                                   suffix: (suffix : :string := "")
                                   flags:  (flags  : :fixnum := default-temporary-file-flags))
  => (:- R))
```

Pass an open bidirectional file to the procedure and release it on exit.

#### call-with-temporary-file-name

```scheme def
(def {R} (call-with-temporary-file-name (prefix : :string)
                                        (proc   : (Fn (:string) R))
                                        suffix: (suffix : :string := ""))
  => (:- R))
```

The procedure receives a generated name. Cleanup runs on exit. Generating the name alone does not reserve the file.

#### clear-temporary-file!

```scheme def
(def (clear-temporary-file! (name : :string))
  => :void)
```

Remove the temporary file if it exists.

#### current-temporary-directory

```scheme def
(def current-temporary-directory (make-parameter (getenv "TMPDIR" "/tmp")))
```

This parameter initially uses `TMPDIR`, falling back to `/tmp`.

#### get-io-count

```scheme def
(def (get-io-count (inst : interface-instance)) => :integer)
```

The receiver must be one of the counting wrappers returned by the counting constructors.

#### get-memory-output-string-utf8

```scheme def
(def (get-memory-output-string-utf8 (inst : interface-instance) (done? #t))
  => :string)
(def (get-memory-output-u8vector (inst : interface-instance) (done? #t))
  => :u8vector)
```

With the default `done?` of `#t` the operation finishes the buffer. Pass `#f` to leave the writer usable. Use these operations only with a memory writer.

#### io-copy!

```scheme def
(def (io-copy! reader writer (buffer-or-size default-buffer-size))
  => :integer)
```

Copy through the supplied buffer or a buffer of the supplied size. Return the number of bytes copied. Both endpoints remain the caller's responsibility.

#### make-temporary-file-name

```scheme def
(def (make-temporary-file-name (prefix : :string)
                               suffix: (suffix : :string := ""))
  => :string)
```

Select a random name under the current temporary directory. Use `call-with-temporary-file` to open a new file exclusively.

#### open-buffered-reader

```scheme def
(def (open-buffered-reader pre-reader (buffer-or-size default-buffer-size))
  => BufferedReader)
```

An existing buffered reader is reused. A u8vector supplies bytes and a string supplies UTF-8 input. Ports and readers are adapted to the same interface.

#### open-buffered-writer

```scheme def
(def (open-buffered-writer pre-writer (buffer-or-size default-buffer-size))
  => BufferedWriter)
```

Use `#f` for a memory writer. Flush a writer backed by a stream before relying on delivery.

#### open-detachable-reader

```scheme def
(def (open-detachable-reader (reader : Reader))
  => Reader)
(def (open-detachable-writer (writer : Writer))
  => Writer)
```

Closing the view detaches it and leaves the original endpoint open. Further operations on the detached view raise a closed-resource error.

#### open-file-reader

```scheme def
(def (open-file-reader (path : :string)
                       flags: (flags : :fixnum := default-file-reader-flags))
  => Reader)
(def (open-file-reader/lock (path  : :string)
                            (timeo : :t := !NoTimeout)
                            op:    (op    : :fixnum := LOCK_SH)
                            flags: (flags : :fixnum := default-file-reader-flags))
  => Reader)
```

Return a `Reader`. The locking variant waits for the requested advisory lock. The caller must close the reader.

#### open-file-writer

```scheme def
(def (open-file-writer (path : :string)
                       flags: (flags : :fixnum := default-file-writer-flags)
                       mode:  (mode  : :fixnum := #o644))
  => Writer)
(def (open-file-writer/lock (path  : :string)
                            (timeo : :t := !NoTimeout)
                            op:    (op    : :fixnum := LOCK_EX)
                            flags: (flags : :fixnum := default-file-writer-flags)
                            mode:  (mode  : :fixnum := #o644))
  => Writer)
```

Return a `Writer`. The caller must close it. Check the truncation policy before opening an existing path.

#### open-input-count-reader

```scheme def
(def (open-input-count-reader (rd : Reader))
  => Reader)
(def (open-output-count-writer (wr : Writer))
  => Writer)
(def (open-output-length-writer) => Writer)
```

Wrap an endpoint with a counter. The length writer counts bytes without forwarding them.

#### open-input-file-io

```scheme def
(def (open-input-file-io (path  : :string)
                         (flags : :fixnum)
                         (mode  : :fixnum))
  => InputFileIO)
(def (open-input-file-io/lock (path  : :string)
                              (flags : :fixnum)
                              (mode  : :fixnum)
                              (timeo : :t := !NoTimeout)
                              op: (op : :fixnum := LOCK_SH))
  => InputFileIO)
(def (open-input-output-file-io (path  : :string)
                                (flags : :fixnum)
                                (mode  : :fixnum))
  => InputOutputFileIO)
(def (open-input-output-file-io/lock (path  : :string)
                                     (flags : :fixnum)
                                     (mode  : :fixnum)
                                     (timeo : :t := !NoTimeout)
                                     op: (op : :fixnum := LOCK_EX))
  => InputOutputFileIO)
(def (open-output-file-io (path  : :string)
                          (flags : :fixnum)
                          (mode  : :fixnum))
  => OutputFileIO)
(def (open-output-file-io/lock (path  : :string)
                               (flags : :fixnum)
                               (mode  : :fixnum)
                               (timeo : :t := !NoTimeout)
                               op: (op : :fixnum := LOCK_EX))
  => OutputFileIO)
```

Return the concrete file object. Select the variant for the required directions. The locking forms acquire an advisory lock.

#### open-input-port-buffered-reader

```scheme def
(def (open-input-port-buffered-reader (port : :port) (buffer-or-size default-buffer-size))
  => BufferedReader)
(def (open-output-port-buffered-writer (port : :port) (buffer-or-size default-buffer-size))
  => BufferedWriter)
(def (open-string-port-buffered-reader (port : :port) (buffer-or-size default-buffer-size))
  => BufferedReader)
(def (open-string-port-buffered-writer (port : :port) (buffer-or-size default-buffer-size))
  => BufferedWriter)
```

Prefer the scoped forms for a borrowed port. A reader can buffer more input than its caller has consumed.

#### open-memory-buffered-reader

```scheme def
(def (open-memory-buffered-reader (buffer : :u8vector) (cached? : :boolean))
  => BufferedReader)
(def (open-memory-buffered-writer (buffer : :u8vector) (cached? : :boolean))
  => BufferedWriter)
```

Pass a u8vector and indicate whether its storage came from the buffer cache. For ordinary memory I/O use the higher-level buffered constructors.

#### open-source-buffered-reader

```scheme def
(def (open-source-buffered-reader (reader : Reader) (buffer : :u8vector) (cached? : :boolean))
  => BufferedReader)
(def (open-sink-buffered-writer (writer : Writer) (buffer : :u8vector) (cached? : :boolean))
  => BufferedWriter)
```

The buffer is used by the adapter. The cache flag controls how the adapter releases its storage.

#### read-all-from-reader

```scheme def
(def (read-all-from-reader (reader : Reader)
                           (buffer-size small-buffer-size : :fixnum))
  => :u8vector)
```

Read to EOF and return one u8vector. Use `io-copy!` to stream large inputs without retaining the entire result.

#### stream-connect

```scheme def
(def (stream-connect (addr  : Address)
                     (timeo : IOTimeout := default-connect-timeout))
  => StreamSocket)
```

Resolve an [address](net/address.md) and dispatch to the TCP or Unix connector.

#### stream-listen

```scheme def
(def (stream-listen (addr : Address)
                    backlog:  (backlog  : :fixnum := default-listen-backlog)
                    sockopts: (sockopts : (AList SockOpt :t) := default-listen-sockopts))
  => ServerSocket)
```

Resolve the address and create a server socket. The socket options are an association list.

#### tcp-connect

```scheme def
(def (tcp-connect (addr  : InetAddress)
                  (timeo : IOTimeout := default-connect-timeout))
  => StreamSocket)
(def (tcp-listen (addr : InetAddress)
                 backlog:  (backlog  : :fixnum := default-listen-backlog)
                 sockopts: (sockopts : (AList SockOpt :t) := default-listen-sockopts))
  => ServerSocket)
```

Pass an `InetAddress`. The client returns a stream socket. The listener returns a server socket.

#### udp-multicast-socket

```scheme def
(def (udp-multicast-socket (group-ip-address : IPAddress)
                           (local-address    : InetAddress)
                           interface: (ifindex   : :fixnum := 0)
                           loopback:  (loopback? : :boolean := #f)))
(def (udp-socket (address :? InetAddress := #f))
  => DatagramSocket)
```

Use the multicast constructor to join a group or the ordinary constructor for unicast traffic.

#### unix-connect

```scheme def
(def (unix-connect (addr  : UnixAddress)
                   (timeo : IOTimeout := !NoTimeout))
  => StreamSocket)
(def (unix-listen (addr : UnixAddress)
                  backlog:  (backlog  : :fixnum := default-listen-backlog)
                  sockopts: (sockopts : (AList SockOpt :t) := default-listen-sockopts))
  => ServerSocket)
```

Pass a `UnixAddress` naming the local socket path.

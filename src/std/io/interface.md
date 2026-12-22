# I/O interfaces

## Overview

Import this module when defining a new endpoint or writing code that
depends only on its operations. [`:std/io`](../io.md) also exports the
interfaces, together with the standard implementations.

A function that only copies bytes can accept `Reader` and `Writer`. A parser
that looks ahead should ask for `BufferedReader`. This choice tells a caller
exactly where to add buffering.

```scheme
(import :std/io/interface)
```

### Choosing an interface

A procedure that only copies bytes can accept a `Reader` and a `Writer`.
A parser that inspects the next byte before consuming it can ask for a
`PeekableReader`. Request a `BufferedReader` when decoding integers or
UTF-8. A single endpoint can implement several of these interfaces.

An I/O method may block, return or raise. Continuations captured inside
a method must stay inside that invocation, including code called by the
method. See [ownership and concurrency](../io.md#ownership-and-concurrency).

## Exports

| Binding | Purpose |
| --- | --- |
| [`BufferedReader`](../io.md#bufferedreader), [`BufferedWriter`](../io.md#bufferedwriter), [`PeekableReader`](../io.md#peekablereader) | Read ahead, buffer bytes and encode or decode values. |
| [`ClientSocket`](../io.md#clientsocket), [`DatagramSocket`](../io.md#datagramsocket), [`ServerSocket`](../io.md#serversocket), [`Socket`](../io.md#socket), [`StreamSocket`](../io.md#streamsocket) | Use connected sockets, listeners and datagrams. |
| [`Closer`](../io.md#closer), [`Seeker`](../io.md#seeker) | Close a resource or move its cursor. |
| [`Delimited`](delimited.md#delimited) | Inspect the remaining byte budget. |
| [`MessageReader`](msg.md#messagereader), [`MessageWriter`](msg.md#messagewriter) | Exchange length-prefixed messages. |
| [`MessageSizeError`](msg.md#messagesizeerror), [`raise-message-size-error`](msg.md#raise-message-size-error) | Report a message that exceeds its size limit. |
| [`NetworkTimeout`](../io.md#networktimeout) | Set input and output timeouts. |
| [`Reader`](../io.md#reader), [`Writer`](../io.md#writer) | Transfer bytes between endpoints and byte vectors. |
| [`byte?`](../io.md#byte), [`nonnegative-integer?`](../io.md#byte), [`previous-input?`](../io.md#byte) | Check arguments to buffered operations. |

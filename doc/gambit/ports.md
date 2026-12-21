<!-- manual -->

## Standard input and output

These are the procedures of standard Scheme that the manual doesn't describe. *port* defaults to the current input-port or the
current output-port.

### display write-simple write-shared write-string

```scheme def
(display obj [port])
(write-simple obj [port])
(write-shared obj [port])
(write-string string [port [start [end]]])
```

`display` shows an object for people: strings and characters are shown as they are. `write-simple` and `write-shared` do what
`write` does, but `write-simple` never uses labels, so it doesn't end for a circular object, and `write-shared` uses labels
for all objects that occur more than once. `write-string` writes the characters of a string, or of a part of it.

```scheme
> (call-with-output-string (lambda (port) (display '("a" #\b) port)))
"(a b)"
> (call-with-output-string (lambda (port) (let (x (list 1)) (write-shared (list x x) port))))
"(#0=(1) #0#)"
```

### read-string char-ready? u8-ready?

```scheme def
(read-string k [port])
(char-ready? [port])
(u8-ready? [port])
```

`read-string` returns a string of the next *k* characters, or of less at the end of the port, or an end-of-file object if
there are none. The others tell whether a character or a byte can be read without waiting.

```scheme
> (call-with-input-string "hello" (lambda (port) (read-string 2 port)))
"he"
```

### read-bytevector read-bytevector! write-bytevector

```scheme def
(read-bytevector k [port])
(read-bytevector! bytevector [port [start [end]]])
(write-bytevector bytevector [port [start [end]]])
```

`read-bytevector` returns the next *k* bytes of a port, or less at its end. `read-bytevector!` reads bytes into *bytevector*
and returns how many there were. Both return an end-of-file object if there are none. `write-bytevector` writes the bytes,
or a part of them.

```scheme
> (read-bytevector 2 (open-input-bytevector #u8(1 2 3)))
#u8(1 2)
```

### eof-object eof-object?

```scheme def
(eof-object)
(eof-object? obj)
```

The end-of-file object, which reading procedures return at the end of a port, and a test for it.

```scheme
> (eof-object? (call-with-input-string "" read))
#t
```

### flush-output-port

```scheme def
(flush-output-port [port])
```

Writes what is still in the buffer of the port. It is the name that `force-output` has in R7RS.

### call-with-port

```scheme def
(call-with-port port proc)
```

Calls *proc* with the port, closes the port when *proc* returns, and returns the values of *proc*.

```scheme
> (call-with-port (open-input-string "42") read)
42
```

### open-binary-input-file open-binary-output-file

```scheme def
(open-binary-input-file path)
(open-binary-output-file path)
```

Open a file to read or write bytes.

### open-input-bytevector open-output-bytevector get-output-bytevector

```scheme def
(open-input-bytevector bytevector)
(open-output-bytevector)
(get-output-bytevector port)
```

A port that reads the bytes of *bytevector*, and a port that collects bytes, which `get-output-bytevector` returns.

```scheme
> (let (port (open-output-bytevector)) (write-u8 7 port) (get-output-bytevector port))
#u8(7)
```

### binary-port? textual-port? input-port-open? output-port-open?

```scheme def
(binary-port? obj)
(textual-port? obj)
(input-port-open? port)
(output-port-open? port)
```

Whether a port can be used for bytes or for characters, and whether it is still open. A port can be both binary and textual.

```scheme
> (textual-port? (open-input-string ""))
#t
```

### with-input-from-port with-output-to-port

```scheme def
(with-input-from-port port thunk)
(with-output-to-port port thunk)
```

Call *thunk* with *port* as the current input-port or output-port.

```scheme
> (call-with-output-string (lambda (port) (with-output-to-port port (lambda () (display "hi")))))
"hi"
```

### transcript-on transcript-off

```scheme def
(transcript-on path)
(transcript-off)
```

Procedures of old Scheme standards that should record a session in a file. They do nothing.

## Buffers, positions and settings

### input-port-bytes-buffered input-port-characters-buffered

```scheme def
(input-port-bytes-buffered port)
(input-port-characters-buffered port)
```

How many bytes or characters are in the buffer of the port, so that they can be read without waiting. A port reads characters
ahead, so read bytes from it only when there are no characters in the buffer.

### input-port-char-position output-port-char-position

```scheme def
(input-port-char-position port)
(output-port-char-position port)
```

The number of characters read from the port or written to it so far.

```scheme
> (call-with-input-string "hello" (lambda (port) (read-char port) (input-port-char-position port)))
1
```

### port-settings-set!

```scheme def
(port-settings-set! port settings)
```

Changes the character encoding, the end-of-line encoding and the buffering of an open port. *settings* is a list such as
`(char-encoding: UTF-8 eol-encoding: lf)`. The other settings can't be changed.

### port-io-exception-handler-set!

```scheme def
(port-io-exception-handler-set! port handler)
```

Sets the procedure that handles exceptions of the operating system for this port.

### open-dummy

```scheme def
(open-dummy)
```

Returns a port that isn't connected to anything.

### open-event-queue

```scheme def
(open-event-queue selector)
```

Returns a port from which the events of the operating system can be read, on systems that have an event queue for programs.
*selector* is an integer that says which events.

## Sockets

### tcp-client-local-socket-info tcp-client-peer-socket-info tcp-client-self-socket-info tcp-server-socket-info

```scheme def
(tcp-client-local-socket-info tcp-client-port)
(tcp-client-self-socket-info tcp-client-port)
(tcp-client-peer-socket-info tcp-client-port)
(tcp-server-socket-info tcp-server-port)
```

The address and the port number of this end of a connection, of its other end, or of a server, as a socket-info object.
`tcp-client-local-socket-info` and `tcp-client-self-socket-info` are the same.

### socket-info? socket-info-address socket-info-family socket-info-port-number

```scheme def
(socket-info? obj)
(socket-info-address socket-info)
(socket-info-family socket-info)
(socket-info-port-number socket-info)
```

The parts of a socket-info object: the IP address as an u8vector or an u16vector, the family, which is `INET` or `INET6`, and the port number.

## Terminals

### tty?

```scheme def
(tty? obj)
```

Whether *obj* is a port connected to a terminal. The procedures below work on such a port only.

```scheme
> (tty? (open-input-string ""))
#f
```

### tty-history tty-history-set! tty-history-max-length-set!

```scheme def
(tty-history tty)
(tty-history-set! tty history)
(tty-history-max-length-set! tty n)
```

The history of the lines typed, as a string, and how many of them to keep.

### tty-mode-set!

```scheme def
(tty-mode-set! tty input-allow-special input-echo input-raw output-raw [speed])
```

Sets the mode of the terminal. All arguments but *speed* are booleans: whether characters such as `Ctrl-C` are special, whether
the terminal shows what is typed, and whether input and output are raw. *speed* is for serial lines.

### tty-type-set! tty-text-attributes-set! tty-paren-balance-duration-set!

```scheme def
(tty-type-set! tty term-type emacs-bindings)
(tty-text-attributes-set! tty input output)
(tty-paren-balance-duration-set! tty duration)
```

`tty-type-set!` sets the type of the terminal, such as `"xterm"`, and whether the line editor has the keys of Emacs.
`tty-text-attributes-set!` sets the attributes of the text that is typed and that is written, such as their color, as integers.
`tty-paren-balance-duration-set!` sets for how many seconds the cursor shows the matching parenthesis.

### console-port repl-input-port repl-output-port repl-error-port

```scheme def
(console-port)
(repl-input-port)
(repl-output-port)
(repl-error-port)
```

The port of the terminal or the console, and the ports that the REPL of the current thread uses.

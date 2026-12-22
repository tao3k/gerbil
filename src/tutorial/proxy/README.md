# Network Programming in Gerbil

A TCP relay has two jobs. It forwards everything the client sends to a
server, and everything the server sends back to the client. The interesting
part is knowing when to stop. A client can finish sending a request and
still expect a reply.

We'll build a relay with [Gerbil's standard I/O library](../../std/io.md),
`:std/io`. Our test server speaks HTTP. The relay knows nothing about HTTP,
so the same program can carry any byte stream.

## Run the relay

From the root of a Gerbil checkout, build the
[example](tcp-proxy.ss) and start Gerbil's HTTP daemon, `gxhttpd`, on
loopback. Give it a directory with a single text file to serve.

```sh
cd src/tutorial/proxy
gerbil build
mkdir -p .gerbil/www
printf 'Hello from Gerbil!\n' > .gerbil/www/hello.txt
gerbil httpd config -c .gerbil/relay-httpd --set \
  --listen '("inet4:127.0.0.1:8000")' \
  --root "$PWD/.gerbil/www" --log-dir "$PWD/.gerbil/request-log"
gerbil httpd server -c .gerbil/relay-httpd
```

Open a second terminal in the same directory. The [build script](build.ss)
puts the executable in `.gerbil/bin`. The first address tells the relay
where to listen and the second tells it where to connect.

```sh
gerbil env tcp-proxy inet4:127.0.0.1:9000 inet4:127.0.0.1:8000
```

In a third terminal, fetch the file through the relay.

```sh
curl -fsS http://127.0.0.1:9000/hello.txt
```

```text
Hello from Gerbil!
```

The client connected to port 9000. Only `gxhttpd`, on port 8000, knows
where to find `hello.txt`. Edit the file and repeat the request to see
the new contents through the same relay.

## Accept a connection

The command-line parser uses `string->address` from `:std/net/address`
to parse both arguments. We resolve the destination once at startup with
`resolve->endpoint`. From here on, both addresses are `InetAddress` values.

```scheme
(def (serve (local : InetAddress) (remote : InetAddress))
  (let (listener (tcp-listen local))
    (try
     (while #t
       (let (client (listener.accept))
         (spawn proxy client remote)))
     (finally (listener.close)))))
```

`tcp-listen` returns a `ServerSocket`. The compiler knows that interface,
so we can use dotted calls on `listener`. Each call to `accept` waits for a
connection and returns a fresh `StreamSocket`. We pass that socket to a
new Gerbil thread. The listener is then free to accept the next connection,
even while the first thread is waiting for the destination to answer.

## Copy one direction

A stream socket supplies a `Reader` and a `Writer`. The same interfaces
work with files and in-memory buffers. That gives us a convenient way to
express one direction of the relay.

```scheme
(def (relay (source : StreamSocket) (destination : StreamSocket))
  (try
   (let (writer (destination.writer))
     (io-copy! (source.reader) writer)
     (writer.close))
   (catch (e)
     (source.close)
     (destination.close)
     (log.error "proxy copy failed" exception: (exception->string e)))))
```

`io-copy!` reads a buffer at a time, writes the bytes it received and
reuses the buffer until it reaches end of input. A slow destination holds
up the next read. Even a very large transfer uses bounded buffer space.

At EOF we close the destination's **writer**. For TCP this is a half-close.
The destination sees EOF after the last byte, and its reply can still travel
back over the same connection. Closing the entire socket here could lose
that reply. On an I/O error we close both sockets so the other thread can
leave its copy loop.

## Run both directions

What would happen if we called `relay` twice in sequence? Our HTTP client
could wait for the response while the first copy waited for the client to
close its request stream. Neither side would make progress.

```scheme
(def (proxy (client : StreamSocket) (remote : InetAddress))
  (try
   (let (server (tcp-connect remote))
     (try
      (let (upload (spawn relay client server))
        (relay server client)
        (thread-join! upload))
      (finally (server.close))))
   (catch (e) (log.error "proxy connection failed" exception: (exception->string e)))
   (finally (client.close))))
```

The thread we spawned in `serve` connects to the server and starts a second
thread for the upload. It handles the download itself. Once the download
finishes, `thread-join!` waits for the upload before we release both sockets.
If `tcp-connect` fails, the outer `finally` still closes the client.

Try stopping the HTTP server and repeating the request. This connection
fails. Restart the server and the next request succeeds without
restarting the relay. Stop both programs with Ctrl-C when you're done.

This example leaves the number of connections and their lifetimes unbounded.
For a public service, decide how many clients to admit and how long to wait
for an idle peer. For an example that handles requests at the HTTP layer,
continue with the [HTTP server tutorial](../httpd/README.md).

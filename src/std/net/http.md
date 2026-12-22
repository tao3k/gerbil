# HTTP

Import the [client](http/client.md) to issue requests or the
[server](http/server.md) to serve them. Both modules define a `Request`
type. Prefix the client import in code that needs both.

Start with the loopback example to see a request from both sides. The client
owns the response stream until it reads or closes it. The server chooses a
handler and gives it the means to complete that response.

## A round trip on the loopback interface

This example starts a server, reads one response and stops the server
even if the client raises an exception. Choose an unused local port.

```scheme
(import :std/log
        :std/net/http/server
        (prefix-in :std/net/http/client client.))

(def (health (req : Request) (res : ResponseHandler))
  (res.write! OK '(("Content-Type" . "text/plain")) (string->utf8 "ready")))

(def (round-trip)
  (let (server
        (new-http-server
         (ServerConfig
          log: (stderr-log-sink)
          listen: ["inet4:127.0.0.1:18081"]
          mux: (new-static-mux path: "/health" (new-closure-handler health)))))
    (server.start!)
    (try
      (let* ((req (client.http-get "http://127.0.0.1:18081/health"))
             (status (client.Request-status req))
             (bytes (client.Request-content req)))
        [status (utf8->string bytes)])
      (finally (server.stop!)))))

(round-trip)   ; => (200 "ready")
```

`Request-content` consumes and closes the client response. When reading
incrementally, close the request explicitly. On the server side each
handler chooses one response method. Here `write!` sends the whole body.

## More examples

The [HTTP tutorial](../../tutorial/httpd/README.md) connects a database,
renders pages and runs the same handler under `gxhttpd`. For parsing
request targets independently of the server, see [URLs](url.md).

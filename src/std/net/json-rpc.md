# JSON-RPC

## Overview

Send a JSON-RPC call over HTTP, serve requests in an [HTTP server](http/server.md), or process decoded JSON objects independently of the transport.

Start by dispatching a request locally to check the method name and argument
shape. Then expose the same operation over HTTP. The request identifier lets a
client associate the reply with the call.

```scheme
(import :std/net/json-rpc)
```

### Dispatch a request locally

```scheme def
(import :std/encoding/json :std/net/http/server)
(def (dispatch method params)
  (if (equal? method "sum")
    (apply + params)
    (raise (method-not-found))))
(def request
  (string->json "{\"jsonrpc\":\"2.0\",\"method\":\"sum\",\"params\":[20,22],\"id\":1}"))
(def reply (serve-json-rpc dispatch request))
(decode-json-rpc-response identity 1 reply)   ; => 42
(def mux (new-static-mux path: "/rpc" (json-rpc-handler dispatch)))
```

Use the same processor for a local call or a route. It receives the
method string and the parameters, which can be a list, a wrapped
association list or `#!void` when omitted.

## Exports

| Binding | Purpose |
| --- | --- |
| [`MalformedRequest`](#malformedrequest), [`MalformedRequest?`](#malformedrequest), [`MalformedResponse`](#malformedrequest), [`MalformedResponse?`](#malformedrequest) | Recognize local conversion failures. |
| [`json-rpc-request`](#json-rpc-request), [`json-rpc-request?`](#json-rpc-request), [`json-rpc-request::t`](#json-rpc-request), [`json-rpc-response`](#json-rpc-request), [`json-rpc-response?`](#json-rpc-request), [`json-rpc-response::t`](#json-rpc-request) | Represent protocol messages. |
| [`JSON-RPCError`](#json-rpcerror), [`JSON-RPCError?`](#json-rpcerror), [`json-rpc-error`](#json-rpcerror), [`JSON-RPCError-code`](#json-rpcerror), [`JSON-RPCError-message`](#json-rpcerror), [`JSON-RPCError-data`](#json-rpcerror) | Report a protocol error. |
| [`json-rpc-version`](#json-rpc-version) | Identify the protocol version. |
| [`application-error`](#application-error), [`system-error`](#application-error), [`transport-error`](#application-error) | Construct implementation errors. |
| [`decode-json-rpc-response`](#decode-json-rpc-response) | Check the response ID and decode. |
| [`json-rpc`](#json-rpc-1) | Issue a request. |
| [`json-rpc-handler`](#json-rpc-handler) | Create an HTTP handler. |
| [`parser-error`](#parser-error), [`invalid-request`](#parser-error), [`method-not-found`](#parser-error), [`invalid-params`](#parser-error), [`internal-error`](#parser-error) | Construct standard error values. |
| [`serve-json-rpc`](#serve-json-rpc) | Dispatch a decoded request. |

## Reference

### Types and templates

#### MalformedRequest

```scheme def
(deferror-class (MalformedRequest Error) (method params message)
  #f
  class-instance-init!)
(deferror-class (MalformedResponse Error) (request-id response message)
  #f
  class-instance-init!)
```

These exceptions describe a failure to encode the request or interpret the reply. A malformed response can also indicate a mismatched request ID.

#### json-rpc-request

```scheme def
(defclass (json-rpc-request)
  (;; String, must be the same as json-rpc-version ("2.0"), can be undefined under version 1.0
   jsonrpc
   method
   params
   id))
(defclass (json-rpc-response)
  (jsonrpc
   result
   error
   id))
```

Request fields are `jsonrpc`, `method`, `params` and `id`. Response fields are `jsonrpc`, `result`, `error` and `id`. The exported predicates and descriptors identify the two classes.

#### JSON-RPCError

```scheme def
(deferror-class (JSON-RPCError IOError)
  ((code : :fixnum)                     ; SInt16
   message                              ; inherited from Error
   (data (void)))                       ; JSON
  #f
  (lambda (self code: code message: (message : :string) data: (data (void))
           irritants: (irritants []) where: (where 'json-rpc)) ...))
```

```scheme def
(def json-rpc-error make-JSON-RPCError)
```

```scheme
(json-rpc-error code: code message: message data: data)
```

`json-rpc-error` constructs an exception with a numeric code, message and optional data. Raise the result in a processor.

### Constants

#### json-rpc-version

```scheme def
(def json-rpc-version "2.0")
```

The string `"2.0"`.

### Procedures

#### application-error

```scheme def
(def (application-error m (e (void))))
(def (system-error m (e (void))))
(def (transport-error m (e (void))))
```

Each takes a message followed by optional data.

#### decode-json-rpc-response

```scheme def
(def (decode-json-rpc-response decoder request-id response-json))
```

Checks the protocol version when present and rejects conflicting result and error fields. Raises a decoded remote error, or applies `decoder` to the result.

#### json-rpc

```scheme def
(def (json-rpc server-url method (params (void))
               headers: (headers '())
               ssl-context: (ssl-context (default-client-ssl-context))
               result-decoder: (result-decoder identity)
               param-encoder: (param-encoder identity)
               http-method: (http-method 'POST)))
```

Encodes parameters with `param-encoder` and applies `result-decoder` to a successful result. The default method is POST. GET is also supported. Headers and TLS context go to the [HTTP client](http/client.md).

#### json-rpc-handler

```scheme def
(def (json-rpc-handler (request-processor : :procedure)))
```

Wraps a two-argument processor as a request handler for a server mux.

#### parser-error

```scheme def
(def (parser-error (e (void))))
(def (internal-error (e (void))))
(def (invalid-params (e (void))))
(def (invalid-request (e (void))))
(def (method-not-found (e (void))))
```

Each constructor takes optional error data.

#### serve-json-rpc

```scheme def
(def (serve-json-rpc processor request-json))
```

Use the [JSON reader](../encoding/json.md) with its default object representation. Returns a response object or `#!void` for a successful notification without an ID. A `JSON-RPCError` from the processor becomes an error response. Other exceptions become internal errors.

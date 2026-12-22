# REPL code representation

Encoding and decoding transport the expanded program between the client and
the evaluator. Both ends must agree on the code representation.

A macro invocation can produce a substantial expression before anything
crosses the wire. Inspect the expanded form when a remote evaluation depends
on a binding that was absent from the source text.

```scheme
(import :std/ensemble/svc/sys/repl/code)
```

## Exports

| Binding | Description |
| --- | --- |
| [`decode-repl-code`](#decode-repl-code) | New identifiers are expected in definitions sent by an authorized evaluator. |
| [`encode-repl-code`](#encode-repl-code) | Encode code for transmission to a remote evaluation session. |
| [`repl-print`](#repl-print) | The format writer handles cycles and shared subobjects. |
| [`repl-result`](#repl-result) | Package evaluation results for display or serialization. |
| [`repl-result-values`](#repl-result-values) | Return the printed strings or decode the object payload. |

See also [REPL service](../repl.md).

## Reference

### Procedures

#### decode-repl-code

```scheme def
(def (decode-repl-code (bytes : :u8vector))
  => :t)
```

Reconstruct the expression and source information sent in an evaluation request.

#### encode-repl-code

```scheme def
(def (encode-repl-code (code : :t))
  => :u8vector)
```

Encode code for transmission to a remote evaluation session.

#### repl-print

```scheme def
(def (repl-print (value : :t)
                 pretty: (pretty : :boolean := #f)
                 width: (width :~ repl-positive? :- :fixnum := 80)
                 serials: (serials : :boolean := #f)
                 class-names: (class-names : :boolean := #t))
  => (:- :string))
```

Render a result for the client with optional pretty printing and line width.

#### repl-result

```scheme def
(def (repl-result (values : List)
                   (mode   :~ (one-of print object))
                   pretty: (pretty : :boolean := #f)
                   width: (width :~ repl-positive? :- :fixnum := 80)
                   serials: (serials : :boolean := #f)
                   class-names: (class-names : :boolean := #t))
  => EvalResult)
```

Package the returned values as printed representations or a serialized payload
according to the requested mode.

#### repl-result-values

```scheme def
(def (repl-result-values (result : EvalResult))
  => List)
```

Return the printed strings or decode the object payload. A reported evaluation
error raises an I/O error.

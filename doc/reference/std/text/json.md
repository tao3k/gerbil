# JSON
::: tip To use the bindings from this module:
```scheme
(import :std/encoding/json)
```
:::

In v0.19 the JSON library moved from `:std/text/json` to `:std/encoding/json`,
and its API changed. Parameters such as `read-json-key-as-symbol?` and
`write-json-sort-keys?` are replaced by option objects, and
`string->json-object` and `json-object->string` are now `string->json` and
`json->string`.

## JSON and Scheme

Reading JSON gives:

| JSON            | Scheme                                                    |
|-----------------|-----------------------------------------------------------|
| `null`          | `#!void`                                                  |
| `true`, `false` | `#t`, `#f`                                                |
| number          | an exact integer or a flonum                              |
| string          | a string                                                  |
| array           | a list, or a vector with `array-as-vector: #t`            |
| object          | a [walist](../list/walist.md), or a hash table with `object-as-hash: #t` |

The keys of an object are strings, or symbols with `key-as-symbol: #t`.
A walist keeps the keys in the order of the JSON text.

Writing JSON takes the same values, and also:
- vectors, written as arrays;
- hash tables and walists with string or symbol keys, written as objects;
- any object with a `:json` method, which returns a value to write in its place.
  Without one, an object of a class is written with its printable slots.

::: tip Examples
```scheme
> (def j (string->json "{\"a\": [1, 2.5, null, true], \"b\": \"x\"}"))
> (walist->list j)
(("a" 1 2.5 #!void #t) ("b" . "x"))
> (json->string j)
"{\"a\":[1,2.5,null,true],\"b\":\"x\"}"

> (defclass point (x y))
> (json->string (point x: 1 y: 2))
"{\"x\":1,\"y\":2}"
> (defmethod {:json point} (lambda (self) (hash ("x" (point-x self)))))
> (json->string (point x: 1 y: 2))
"{\"x\":1}"
```
:::

`walist->list` is in `:std/list/walist`.

## string->json
```scheme
(string->json str [options = (current-json-read-options)]) -> json | error

  str     := a string of JSON data
  options := JSONReadOptions
```

Parses *str* and returns its value. Signals an error if *str* is not JSON,
or if anything but whitespace follows the value.

::: tip Examples
```scheme
> (string->json "[1,null]")
(1 #!void)
> (string->json "[1] x")
*** ERROR IN "encoding/json/util.ss"@68.29-68.43 [IOError]: Unexpected trailing content after JSON value
```
:::

## json->string
```scheme
(json->string obj [options]) -> string | error
(json->string obj keyword-option ...) -> string | error

  obj     := a value to write as JSON
  options := JSONWriteOptions or JSONWriteContext
```

Returns *obj* written as JSON. The options are an option object, or the
keywords of `JSONWriteOptions`.

::: tip Examples
```scheme
> (json->string (hash ("b" 1) ("a" [1 2])) sort-keys: #t)
"{\"a\":[1,2],\"b\":1}"
> (json->string #(1 2) pretty: 'standard)
"[\n  1,\n  2\n]"
```
:::

## u8vector->json
```scheme
(u8vector->json bytes [options = (current-json-read-options)]) -> json | error

  bytes   := u8vector of UTF-8 JSON data
  options := JSONReadOptions
```

Like `string->json`, for UTF-8 bytes.

## json->u8vector
```scheme
(json->u8vector obj [options = (json-write-context)]) -> u8vector | error

  obj     := a value to write as JSON
  options := JSONWriteOptions or JSONWriteContext
```

Returns *obj* written as JSON in UTF-8 bytes.

::: tip Examples
```scheme
> (json->u8vector [1 2])
#u8(91 49 44 50 93)
```
:::

## read-json
```scheme
(read-json reader [options = (current-json-read-options)]) -> json | error
(read-json reader keyword-option ...) -> json | error

  reader  := an input port, a BufferedReader, or a u8vector
  options := JSONReadOptions
```

Reads one JSON value from *reader*. The options are an option object, or
the keywords of `JSONReadOptions`.

::: tip Examples
```scheme
> (walist->list (read-json (open-input-string "{\"q\": 1}")))
(("q" . 1))
> (hash->list (read-json (open-input-string "{\"q\": [1]}") object-as-hash: #t array-as-vector: #t))
(("q" . #(1)))
```
:::

## write-json
```scheme
(write-json writer obj [options]) -> void | string | u8vector | error
(write-json writer obj keyword-option ...) -> void | string | u8vector | error

  writer  := an output port, a BufferedWriter, #f or 'u8vector
  obj     := a value to write as JSON
  options := JSONWriteOptions or JSONWriteContext
```

Writes *obj* as JSON to *writer*. With `#f` it returns a string,
and with `'u8vector` it returns the bytes.

::: tip Examples
```scheme
> (write-json (current-output-port) [1 "two" #t])
[1,"two",true]
```
:::

## pretty-json
```scheme
(pretty-json writer obj
  [scan: #f] [indent: 2] [style: 'standard] [sort-keys: #f])
  -> void | string | error

  writer := an output port, a BufferedWriter, or #f for a string
```

Writes *obj* as indented JSON, followed by a newline.
`style: 'standard` is the style of `jq`; `style: 'lisp` starts and ends
arrays and objects on the lines of their first and last entries.

::: tip Examples
```scheme
> (display (pretty-json #f (hash ("a" [1 2]) ("b" (hash ("c" (void))))) sort-keys: #t))
{
  "a": [
    1,
    2
  ],
  "b": {
    "c": null
  }
}
> (display (pretty-json #f (hash ("a" [1 2]) ("b" (hash ("c" (void))))) sort-keys: #t style: 'lisp))
{"a":
  [1,
   2],
 "b":
  {"c": null}}
```
:::

## JSONReadOptions
```scheme
(defclass JSONReadOptions
  ((key-as-symbol   : :boolean := #f)
   (array-as-vector : :boolean := #f)
   (object-as-hash  : :boolean := #f))
  final: #t)

default-json-read-options
current-json-read-options
```

The options for reading:
- `key-as-symbol`: object keys are symbols, not strings;
- `array-as-vector`: arrays are vectors, not lists;
- `object-as-hash`: objects are hash tables, not walists.

`current-json-read-options` is a parameter, by default
`default-json-read-options`, where all three are `#f`.

::: tip Examples
```scheme
> (def h (string->json "{\"a\": [1, 2]}"
                       (JSONReadOptions key-as-symbol: #t object-as-hash: #t array-as-vector: #t)))
> (hash->list h)
((a . #(1 2)))
> (parameterize ((current-json-read-options (JSONReadOptions key-as-symbol: #t)))
    (walist->list (string->json "{\"k\": 1}")))
((k . 1))
```
:::

## JSONWriteOptions
```scheme
(defclass JSONWriteOptions
  ((sort-keys : :boolean := #f)
   (pretty    :? :symbol := #f)
   (indent    : :fixnum := 2)
   (scan      : :boolean := #f))
  final: #t)

default-json-write-options
current-json-write-options
```

The options for writing:
- `sort-keys`: write the keys of hash tables in order;
  walists are always written in their own order;
- `pretty`: `#f`, `'standard` or `'lisp`, as for `pretty-json`;
- `indent`: the spaces per level when pretty;
- `scan`: detect cycles while writing.

`current-json-write-options` is a parameter, by default
`default-json-write-options`.

## JSONWriteContext
```scheme
(json-write-context [x = (current-json-write-options)]) -> JSONWriteContext
```

A `JSONWriteContext` holds write options and the state of one write.
`json-write-context` returns *x* if it is a context, and makes one if it is a
`JSONWriteOptions`.

## Lower level
```scheme
(write-json-object writer obj ctx) -> void
(json-key-string key) -> string
(json-sort-alist alist) -> alist
```

`write-json-object` writes *obj* to a BufferedWriter with a `JSONWriteContext`;
`json-key-string` turns a string or symbol key into a string; `json-sort-alist`
sorts an alist by its keys.

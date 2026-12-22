# JSON writer

Writing a value involves choosing its JSON representation, converting object
keys to strings and escaping string contents. The same writer supports the
in-memory and stream entry points.

Object keys and string values have different roles. JSON requires a string for
every member name, so consider what happens if two distinct Gerbil keys have
the same textual spelling.

```scheme
(import :std/encoding/json/writer)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`json-key-string`](#json-key-string) | Control object keys and output. |
| [`json-simple?`](#json-simple) | Decide whether the pretty printer can keep the value inline. |
| [`json-sort-alist`](#json-sort-alist) | Control object keys and output. |
| [`write-json-alist`](#write-json-alist) | Write key and value pairs as members of a JSON object and return the byte count. |
| [`write-json-float`](#write-json-float) | Write a finite flonum in JSON number syntax, adding a zero before a leading decimal point when needed. |
| [`write-json-list`](#write-json-list) | Write list elements in order between array brackets and return the byte count. |
| [`write-json-number`](#write-json-number) | Select the JSON representation for a number and write it to the output. |
| [`write-json-object`](#write-json-object) | Control object keys and output. |
| [`write-json-string`](#write-json-string) | Write a quoted JSON string, escaping special characters. |
| [`write-json-vector`](#write-json-vector) | Write vector elements in index order as a JSON array and return the byte count. |

See also [JSON](../json.md).

## Reference

### Procedures

#### json-key-string

```scheme def
(def (json-key-string key)
  => :string)
```

See [`json-key-string`](../json.md#json-key-string) in the JSON reference.

#### json-simple?

```scheme def
(def (json-simple? obj))
```

Decide whether the pretty printer can keep the value inline. Empty containers
count as simple values.

#### json-sort-alist

```scheme def
(def (json-sort-alist (lst : List)))
```

See [`json-sort-alist`](../json.md#json-sort-alist) in the JSON reference.

#### write-json-alist

```scheme def
(def (write-json-alist (writer : BufferedWriter) lst (ctx : JSONWriteContext))
  => :fixnum)
```

Write key and value pairs as members of a JSON object and return the byte count.

#### write-json-float

```scheme def
(def (write-json-float (writer : BufferedWriter)
                       (obj :~ (? (and flonum? finite?)) :- :flonum))
  => :fixnum)
```

Write a finite flonum in JSON number syntax, adding a zero before a leading
decimal point when needed.

#### write-json-list

```scheme def
(def (write-json-list (writer : BufferedWriter) lst (ctx : JSONWriteContext))
  => :fixnum)
```

Write list elements in order between array brackets and return the byte count.

#### write-json-number

```scheme def
(def (write-json-number (writer : BufferedWriter) obj)
  => :fixnum)
```

Select the JSON representation for a number and write it to the output.

#### write-json-object

```scheme def
(def (write-json-object (writer : BufferedWriter) obj (ctx : JSONWriteContext))
  => :fixnum)
```

See [`write-json-object`](../json.md#write-json-object) in the JSON reference.

#### write-json-string

```scheme def
(def (write-json-string (writer : BufferedWriter) (str : :string))
  => :fixnum)
```

Write a quoted JSON string, escaping special characters.

#### write-json-vector

```scheme def
(def (write-json-vector (writer : BufferedWriter) v (ctx : JSONWriteContext))
  => :fixnum)
```

Write vector elements in index order as a JSON array and return the byte count.

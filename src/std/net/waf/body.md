# Request body processors

`:std/net/waf/body` reads a request's body into a firewall transaction's variables, as the body
processors of OWASP Coraza v3.8.1 do: urlencoded forms, multipart forms and uploads, JSON, XML and
the raw body. It is part of the internals of [`:std/net/waf`](../waf.md), the web application
firewall, whose `process-request-body!` picks the processor and calls this module's. Most programs
only import `:std/net/waf`; import this module to fill a transaction's variables from a body
without running phase 2, to test a processor, or to work on the firewall itself.

```scheme
(import :std/net/waf/body)
```

## Overview

```scheme
(import :std/net/waf/body
        :std/net/waf/collection
        :std/net/waf/transaction
        :std/net/waf/rule
        :std/net/waf/seclang
        (only-in :std/net/waf waf-transaction))

(def firewall (compile-waf (read-seclang "SecRequestBodyAccess On")))
(def tx (waf-transaction firewall "1"))

> (process-request-body! tx "urlencoded" "name=drew&tag=a&tag=b")
#f
> (cmap-get (tx-map tx "ARGS_POST") "tag")
("a" "b")
> (tx-single tx "REQUEST_BODY_LENGTH")
"21"

(def tx2 (waf-transaction firewall "2"))

> (process-request-body! tx2 "json" "{\"user\":{\"name\":\"drew\",\"tags\":[\"a\",\"b\"]}}")
#f
> (cmap-entries (tx-map tx2 "ARGS_POST"))
(("json.user.name" . "drew") ("json.user.tags.0" . "a") ("json.user.tags.1" . "b") ("json.user.tags" . "2"))

(def tx3 (waf-transaction firewall "3"))

> (process-request-body! tx3 "json" "{\"a\":1,")
"invalid JSON"
> (cmap-get (tx-map tx3 "ARGS_POST") "json.a")
("1")
```

[`process-request-body!`](#process-request-body) takes a transaction, the name of a processor and
the body, fills the variables that processor fills in Coraza, and returns `#f`, or the error
message Coraza's processor would return. The transaction comes from
[`waf-transaction`](../waf.md#waf-transaction) in `:std/net/waf` (or
[`new-transaction`](transaction.md#new-transaction) in `:std/net/waf/transaction`); its variables
are read with [`tx-single`](transaction.md#tx-single) and [`tx-map`](transaction.md#tx-map) from
that module and [`cmap-get`](collection.md#cmap-get) and
[`cmap-entries`](collection.md#cmap-entries) from `:std/net/waf/collection`. The `import` above
names `waf-transaction` alone because `:std/net/waf` exports a `process-request-body!` of its own.

### What `:std/net/waf` does around it

The firewall's own [`process-request-body!`](../waf.md#process-request-body) takes the processor
from `REQBODY_PROCESSOR`, which a request's `Content-Type` sets (`URLENCODED` for
`application/x-www-form-urlencoded`, `MULTIPART` for `multipart/form-data`) and a rule's
`ctl:requestBodyProcessor=JSON` or `=XML` may change. It passes the `Content-Type` as `mime:`,
`SecArgumentsLimit` as `argument-limit:` and `SecRequestBodyJsonDepthLimit` (1024 when unset) as
`depth-limit:`. When this module returns an error, it sets `REQBODY_ERROR` to `1`,
`REQBODY_ERROR_MSG` to `body processor error: ` and the message, and `REQBODY_PROCESSOR_ERROR` and
`REQBODY_PROCESSOR_ERROR_MSG`; rule 200002 of Coraza's recommended configuration denies the request
on `REQBODY_ERROR`. Then it runs phase 2. This module does none of that: it sets no `REQBODY_`
variable and runs no rules.

### The input is bytes

The body, and every key and value the processors write, is an *octet string*: a string whose
characters are bytes, codes 0 to 255, as the request carried them (and as Go's strings are). A
body that came as UTF-8 should be passed as its bytes, not decoded; values that were UTF-8 come
back as bytes too:

```scheme
(def tx4 (waf-transaction firewall "4"))

> (process-request-body! tx4 "urlencoded" "q=caf%C3%A9")
#f
> (map char->integer (string->list (car (cmap-get (tx-map tx4 "ARGS_POST") "q"))))
(99 97 102 195 169)
```

Characters above 255 are not refused, but nothing in Coraza produces them, and the rules that
read the variables expect bytes.

### The processors and their variables

Each processor fills the variables of the same processor in Coraza, and only those. Where Go
iterates a map, in no set order, the keys here go in the order they first came.

| Processor | Fills |
| --- | --- |
| `urlencoded` | `ARGS_POST`, `REQUEST_BODY`, `REQUEST_BODY_LENGTH`; `ARGUMENTS_LIMIT_REACHED` |
| `multipart` | `ARGS_POST` (the fields), `FILES`, `FILES_NAMES`, `FILES_SIZES`, `FILES_COMBINED_SIZE`, `MULTIPART_PART_HEADERS`, `MULTIPART_NAME`, `MULTIPART_FILENAME`, `MULTIPART_FILENAME_CHARSET`, `MULTIPART_FILENAME_LANGUAGE`; `MULTIPART_STRICT_ERROR`, `MULTIPART_DUPLICATE_PART_HEADER`, `MULTIPART_INVALID_QUOTING` |
| `json` | `ARGS_POST` (flattened), `TX:json_request_body`; `ARGUMENTS_LIMIT_REACHED` |
| `xml` | `REQUEST_XML` (`//@*` and `/*`) |
| `raw` | `REQUEST_BODY`, `REQUEST_BODY_LENGTH` |

Only `urlencoded` and `raw` set `REQUEST_BODY`, as in Coraza.

### urlencoded

The body is split on `&` and each pair on its first `=`, as Coraza's `url.ParseQuery` does: `+`
is a space, `%XX` a byte, and a `%` without two hexadecimal digits stays as it is. Empty pairs are
skipped; a name with no `=` has the value `""`. Each value goes to `ARGS_POST` under its name, in
order, so a repeated name has several values.

### multipart

The body is read as Go's `mime/multipart` reads it, with `mime.ParseMediaType` for the
`Content-Type` given as `mime:` and for each part's `Content-Disposition`, `net/textproto` for the
part headers and `mime/quotedprintable` for a part sent as `quoted-printable`. Then, as Coraza:

- a part with no file name puts its data in `ARGS_POST` under its name;
- a part with a file name adds the name to `FILES` and the part's name to `FILES_NAMES` (both under
  the key `""`), and its size in bytes to `FILES_SIZES` under the file name;
- `FILES_COMBINED_SIZE` is the size of every part's data, fields and files;
- `MULTIPART_PART_HEADERS` has each header line of each part, `Name: value`, under the part's name
  (Go drops `Content-Transfer-Encoding` once it has decoded a quoted-printable part);
- `MULTIPART_NAME` has each part's name, and `MULTIPART_FILENAME` its file name, from `filename=`
  or from the extended `filename*=charset'language'name`, whose charset and language go to
  `MULTIPART_FILENAME_CHARSET` and `MULTIPART_FILENAME_LANGUAGE`; when both are given and differ,
  both names are kept;
- `MULTIPART_STRICT_ERROR` is `1` for a `Content-Type` that doesn't parse, for any error reading
  the parts, for a body that ends before its closing boundary, and for a part whose
  `Content-Disposition` is malformed, has a parameter twice or quotes `filename*`;
  `MULTIPART_DUPLICATE_PART_HEADER` is `1` for a header or parameter given twice in one part, and
  `MULTIPART_INVALID_QUOTING` for a quoted `filename*`.

A part whose `Content-Disposition` isn't `form-data` with a name, or names it twice differently,
goes under the name `""`, as Go's `FormName` gives it. When the caller has set
`INBOUND_DATA_ERROR` to `1` (the body was cut at the request body limit), a body that ends early is
neither an error nor a strict error: what came is read.

Unlike Coraza, no file is written: Coraza saves each upload to a temporary file named in
`FILES_TMPNAMES`, which here stays empty. `@inspectFile` has nothing to run on.

```scheme
(def tx5 (waf-transaction firewall "5"))

(def form
  (string-append
   "--XX\r\nContent-Disposition: form-data; name=\"title\"\r\n\r\nHello\r\n"
   "--XX\r\nContent-Disposition: form-data; name=\"file\"; filename=\"a.txt\"\r\n"
   "Content-Type: text/plain\r\n\r\nabc\r\n--XX--\r\n"))

> (process-request-body! tx5 "multipart" form mime: "multipart/form-data; boundary=XX")
#f
> (map (lambda (v) (cons v (cmap-entries (tx-map tx5 v))))
       '("ARGS_POST" "FILES" "FILES_NAMES" "FILES_SIZES" "MULTIPART_FILENAME"))
(("ARGS_POST" ("title" . "Hello")) ("FILES" ("" . "a.txt")) ("FILES_NAMES" ("" . "file")) ("FILES_SIZES" ("a.txt" . "3")) ("MULTIPART_FILENAME" ("file" . "a.txt")))
> (tx-single tx5 "FILES_COMBINED_SIZE")
"8"
> (process-request-body! (waf-transaction firewall "6") "multipart" form mime: "text/plain")
"not a multipart body"
> (process-request-body! (waf-transaction firewall "7") "multipart" form)
"mime: no media type"
```

### json

The body is read as tidwall/gjson v1.18.0 reads it, leniently, and flattened as Coraza flattens it:
each value goes to `ARGS_POST` under its path from `json`, joined with `.`, an array's elements
under their index, and each array's length under the array's own path. `true`, `false` and numbers
keep their text (`1.50` stays `1.50`), a string is unescaped, `null` is `""`.

The whole body is put in the `TX` collection as `json_request_body`, for `@validateSchema`, but only
when there was no error. On an error, `ARGS_POST` still holds what was read before it, so that
the rules can inspect it.

```scheme
(def tx8 (waf-transaction firewall "8"))

> (process-request-body! tx8 "json" "[1,2,[3]]")
#f
> (cmap-entries (tx-map tx8 "ARGS_POST"))
(("json.0" . "1") ("json.1" . "2") ("json.2.0" . "3") ("json.2" . "1") ("json" . "3"))
> (cmap-get (tx-map tx8 "TX") "json_request_body")
("[1,2,[3]]")
```

### xml

The body is read by a translation of Go's `encoding/xml` decoder, set as Coraza sets it: not strict, with
HTML's entities (`&nbsp;`, `&eacute;`) and HTML's elements that need no closing tag (`<br>`).
`REQUEST_XML` gets each attribute's value, in order, under the key `//@*`, and each piece of text
between tags, without its surrounding white space and if anything is left, under `/*`. A body that
ends early is not an error; other syntax errors are, with Go's message.

```scheme
(def tx9 (waf-transaction firewall "9"))

> (process-request-body! tx9 "xml" "<a href=\"x\"><b id='1'>hi &amp; there</b> <c>y</c></a>")
#f
> (cmap-get (tx-map tx9 "REQUEST_XML") "//@*")
("x" "1")
> (cmap-get (tx-map tx9 "REQUEST_XML") "/*")
("hi & there" "y")
> (process-request-body! (waf-transaction firewall "10") "xml" "<a></b>")
"XML syntax error on line 1: unexpected end element </b>"
```

### raw

`REQUEST_BODY` is the body as it is and `REQUEST_BODY_LENGTH` its length in bytes, as a decimal
string.

### Limits

- `argument-limit:` (default 1000; the firewall passes `SecArgumentsLimit`) caps the number of
  values `urlencoded` and `json` write to `ARGS_POST`; `json` caps the array-length entries
  separately at the same number. At the cap, the rest of the body's arguments are dropped and
  `ARGUMENTS_LIMIT_REACHED` is set to `1`; that is not an error. A limit of 0 or less is none.
  `multipart` has no such cap, as in Coraza.
- `depth-limit:` (default 1024; the firewall passes `SecRequestBodyJsonDepthLimit`) caps the
  nesting of JSON's arrays and objects. Deeper is the error
  `max recursion reached while reading json object`.
- The flattened JSON, its keys and values together, may take at most eight times the body's size
  in bytes, and at least 4096; beyond, the error is `flattened form exceeds the N byte budget for
  a M byte body`. This stops a small body of long, deep paths from taking many times its size.
- `multipart` keeps Go's limits: a part's headers take at most 10 MiB and 10,000 lines, or the
  error is `multipart: message too large`; a line of more than 4096 bytes where a boundary is
  looked for is `multipart: NextPart: bufio: buffer full`.

The size of the body itself is not limited here: the caller decides how much of it to read and
pass, as Coraza's `SecRequestBodyLimit` does before its processors run.

```scheme
(def tx11 (waf-transaction firewall "11"))

> (process-request-body! tx11 "urlencoded" "a=1&b=2&c=3" argument-limit: 2)
#f
> (cmap-entries (tx-map tx11 "ARGS_POST"))
(("a" . "1") ("b" . "2"))
> (tx-single tx11 "ARGUMENTS_LIMIT_REACHED")
"1"
> (process-request-body! (waf-transaction firewall "12") "json" "[[[[1]]]]" depth-limit: 3)
"max recursion reached while reading json object"
```

### Licence

The processors follow Coraza v3.8.1's (Apache License 2.0), with translations of Go's query parser,
`encoding/xml`, `mime`, `mime/multipart`, `net/textproto` and `mime/quotedprintable` (BSD) and of
tidwall/gjson v1.18.0 (MIT). The notices are in `NOTICE`, beside the source.

## Exports

| Binding | Description |
| --- | --- |
| [`process-request-body!`](#process-request-body) | Fill a transaction's variables from a request body, with one of Coraza's processors. |

## Reference

### Procedures

#### process-request-body!

```scheme def
(def (process-request-body! (tx : transaction) (processor : :string) (body : :string)
                            mime: (mime "")
                            argument-limit: (argument-limit 1000)
                            depth-limit: (depth-limit 1024))
  => (:- (Maybe :string)))
```

Read the octet string `body` with the processor named `processor`, in any case: `urlencoded`,
`multipart`, `json`, `xml` or `raw`. Fill the variables of `tx` that the processor fills (see
[The processors and their variables](#the-processors-and-their-variables)) and return `#f`, or a
string, the error message of Go or Coraza, when the body can't be read. On an error the variables
may already hold what was read before it. Another name returns `"invalid body processor"`.

`mime` is the request's `Content-Type`, read by `multipart` alone for its boundary.
`argument-limit` and `depth-limit` are described in [Limits](#limits).

A `tx` that isn't a transaction, or a `processor` or `body` that isn't a string, raises a
`ContractViolation`. Call it once per transaction, as the firewall does: the
processors don't clear what an earlier call filled.

```scheme
> (process-request-body! (waf-transaction firewall "13") "RAW" "hello")
#f
> (process-request-body! (waf-transaction firewall "14") "yaml" "a: 1")
"invalid body processor"
```

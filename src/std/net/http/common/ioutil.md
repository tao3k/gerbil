# HTTP message syntax

These operations read and write request lines, status lines and headers over
buffered streams. The reader distinguishes malformed input from an ordinary
end of the stream.

After parsing a header block, keep reading the body from the same buffer. The
read that supplied the final header may already have fetched the beginning of
the body.

```scheme
(import :std/net/http/common/ioutil)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`head-buffer`](#head-buffer) | One workspace serves the start line and every field. |
| [`HTTPInputError`](#httpinputerror) | Protocol errors are distinct from EOF, limits and transport failures. |
| [`MalformedHeaderName`](#malformedheadername) | Distinguish invalid field names from transport failures at the server's head boundary. |
| [`MalformedHeaderValue`](#malformedheadervalue) | Invalid field-value octets are protocol errors, not reader failures. |
| [`MalformedLineEnding`](#malformedlineending) | Head line-ending syntax errors are distinct from EOF, limits and transport failures. |
| [`MalformedRequestLine`](#malformedrequestline) | Reports a syntax error in the request method, target or protocol version on the first line. |
| [`initial-head-buffer-size`](#initial-head-buffer-size) | Constant `256` |
| [`max-cached-head-buffer-size`](#max-cached-head-buffer-size) | Constant `1024` |
| [`max-headers-length`](#max-headers-length) | Constant `32768` |
| [`max-request-line-length`](#max-request-line-length) | Constant `1024` |
| [`max-status-line-length`](#max-status-line-length) | Constant `256` |
| [`header-lowercase`](#header-lowercase) | Lowercase conversion table for header names. |
| [`header-name-characters`](#header-name-characters) | Characters permitted in an HTTP header name. |
| [`header-uppercase`](#header-uppercase) | Uppercase conversion table for header names. |
| [`standard-methods`](#standard-methods) | Recognized HTTP request methods. |
| [`head-buffer-cache`](#head-buffer-cache) | Keep idle workspaces small after a connection with unusually long fields. |
| [`@int`](#int) | Replace a literal character with its integer code during expansion. |
| [`head-buffer-put!`](#head-buffer-put) | Store a character, growing the working string as needed. |
| [`raise-malformed-header-name`](#raise-malformed-header-name) | Report an invalid field name while reading a header. |
| [`raise-malformed-header-value`](#raise-malformed-header-value) | Report an invalid field value while reading a header. |
| [`raise-malformed-line-ending`](#raise-malformed-line-ending) | Report a line ending that does not match the HTTP framing rules. |
| [`raise-malformed-request-line`](#raise-malformed-request-line) | Report a malformed method, request target or protocol in the request line. |
| [`write-char->u8`](#write-char-u8) | Emit the character's integer code as one byte. |
| [`write-colon!`](#write-colon) | Write the colon that separates a field name from its value. |
| [`write-newline!`](#write-newline) | Write the two bytes of an HTTP line ending, CR followed by LF. |
| [`write-space!`](#write-space) | Write one ASCII space between tokens. |
| [`consume-line-feed!`](#consume-line-feed) | A CR can end a head line only when followed by LF, even across reader fills. |
| [`consume-newline!`](#consume-newline) | Consume a carriage return followed by a line feed, raising an error on a mismatch. |
| [`consume-next-token!`](#consume-next-token) | Read one byte and require it to match the supplied token. |
| [`fill-octets!`](#fill-octets) | Store a string's characters as octets in a vector, unchecked. |
| [`grow-head-buffer!`](#grow-head-buffer) | Increase the storage available for the current line while retaining the bytes already read. |
| [`head-buffer-cache.get`](#head-buffer-cacheget) | Borrow scratch space for parsing an HTTP head. |
| [`head-buffer-cache.put!`](#head-buffer-cacheput) | Return the head buffer for reuse once parsing has finished. |
| [`header-name-table`](#header-name-table) | One table lookup both validates a token octet and folds its ASCII case. |
| [`new-head-buffer`](#new-head-buffer) | Allocate the working buffer used to collect one line of the HTTP head. |
| [`read-head-line!`](#read-head-line) | Read a line into the head buffer and return its length. |
| [`read-header!`](#read-header) | Read one header as a name and value pair. |
| [`read-headers!`](#read-headers) | Only complete fields enter this fresh list. Reverse once to restore wire order. |
| [`read-line!`](#read-line) | Read a line as a string and update the count shared by the head parser. |
| [`read-request-line!`](#read-request-line) | Parse an HTTP request line into its method, target and protocol. |
| [`read-status-line!`](#read-status-line) | Return the numeric status and the entire response line as two values. |
| [`write-header!`](#write-header) | Write a name, colon, space and field value followed by CRLF. |
| [`write-headers!`](#write-headers) | Write each field in association list order. |
| [`write-request-line!`](#write-request-line) | Write the method, target and protocol separated by spaces and terminate the request line. |
| [`write-status-line!`](#write-status-line) | Write the protocol, status and reason text as an HTTP response line. |
| [`write-string!`](#write-string) | Write each string character as a single byte for the HTTP head. |

See also [HTTP message framing](../common.md).

## Reference

### Types and templates

#### head-buffer

```scheme def
(defstruct head-buffer ((text :- :string))
  final: #t)
```

One workspace serves the start line and every field. Only the returned
strings escape the parser. Grow for an unusually long line or field.

#### HTTPInputError

```scheme def
(deferror-class (HTTPInputError IOError) ())
```

Common I/O exception for malformed HTTP input. Catch this type to handle syntax
failures separately from transport errors.

#### MalformedHeaderName

```scheme def
(deferror-class (MalformedHeaderName HTTPInputError) ())
```

Indicates that a field name contains invalid characters or fails the header name
syntax.

#### MalformedHeaderValue

```scheme def
(deferror-class (MalformedHeaderValue HTTPInputError) ())
```

Indicates that the parser encountered a character forbidden in a header value.

#### MalformedLineEnding

```scheme def
(deferror-class (MalformedLineEnding HTTPInputError) ())
```

Reports a line ending that violates the required HTTP framing, such as a carriage
return followed by a byte other than LF.

#### MalformedRequestLine

```scheme def
(deferror-class (MalformedRequestLine HTTPInputError) ())
```

Reports a syntax error in the request method, target or protocol version on the
first line.

### Constants

Sizes and limits are in bytes. The parser shares the header tables across requests.

#### initial-head-buffer-size

```scheme def
(defconst initial-head-buffer-size 256)
```

Initial capacity in bytes of a new HTTP header buffer.

#### max-cached-head-buffer-size

```scheme def
(defconst max-cached-head-buffer-size 1024)
```

Largest header buffer, in bytes, retained for reuse.

#### max-headers-length

```scheme def
(def max-headers-length 32768)
```

Limit in bytes on the combined header fields.

#### max-request-line-length

```scheme def
(def max-request-line-length 1024)
```

Limit in bytes on the request line, including the method and request target.

#### max-status-line-length

```scheme def
(def max-status-line-length 256)
```

Limit in bytes on the response status line.

#### header-lowercase

```scheme def
(def header-lowercase (header-name-table char-downcase))
```

Lowercase conversion table for header names.

#### header-name-characters

```scheme def
header-name-characters
```

Characters permitted in an HTTP header name.

#### header-uppercase

```scheme def
(def header-uppercase (header-name-table char-upcase))
```

Uppercase conversion table for header names.

#### standard-methods

```scheme def
standard-methods
```

Recognized HTTP request methods.

#### head-buffer-cache

```scheme def
head-buffer-cache
```

Keep idle workspaces small after a connection with unusually long fields.

### Macros

#### @int

```scheme def
(@int char)
```

Replace a literal character with its integer code during expansion.

#### head-buffer-put!

```scheme def
(head-buffer-put! buffer index char)
```

Store a character at the requested index, growing the working string when the
index reaches its end.

#### raise-malformed-header-name

```scheme def
(raise-malformed-header-name where message irritants ...)
```

Report an invalid field name while reading a header.

#### raise-malformed-header-value

```scheme def
(raise-malformed-header-value where message irritants ...)
```

Report an invalid field value while reading a header.

#### raise-malformed-line-ending

```scheme def
(raise-malformed-line-ending where message irritants ...)
```

Report a line ending that does not match the HTTP framing rules.

#### raise-malformed-request-line

```scheme def
(raise-malformed-request-line where message irritants ...)
```

Report a malformed method, request target or protocol in the request line.

#### write-char->u8

```scheme def
(write-char->u8 writer char)
```

Emit the character's integer code as one byte.

#### write-colon!

```scheme def
(write-colon! writer)
```

Write the colon that separates a field name from its value.

#### write-newline!

```scheme def
(write-newline! writer)
```

Write the two bytes of an HTTP line ending, CR followed by LF.

#### write-space!

```scheme def
(write-space! writer)
```

Write one ASCII space between tokens.

### Procedures

#### consume-line-feed!

```scheme def
(def (consume-line-feed! (reader : BufferedReader))
  => :void)
```

Consume the line feed required after a carriage return.

#### consume-newline!

```scheme def
(def (consume-newline! (reader : BufferedReader)))
```

Consume a carriage return followed by a line feed, raising an error on a mismatch.

#### consume-next-token!

```scheme def
(def (consume-next-token! (reader : BufferedReader) (token : :fixnum)))
```

Read one byte and require it to match the supplied token. Premature end of input
is an error.

#### fill-octets!

```scheme def
(def (fill-octets! (octets :- :u8vector) (at :- :fixnum) (str :- :string))
  => :fixnum)
```

Store each character of `str` as one octet in `octets` from index `at`, and
return the index after the last. `octets` must have room: nothing is checked.
The writers use it to build a line before writing it whole.

#### grow-head-buffer!

```scheme def
(def (grow-head-buffer! (buffer : head-buffer))
  => :void)
```

Increase the storage available for the current line while retaining the bytes
already read.

#### head-buffer-cache.get

```scheme def
(def (head-buffer-cache.get)
  => head-buffer)
```

Borrow scratch space for parsing an HTTP head.

#### head-buffer-cache.put!

```scheme def
(def (head-buffer-cache.put! (buffer : head-buffer))
  => :void)
```

Return the head buffer for reuse once parsing has finished.

#### header-name-table

```scheme def
(def (header-name-table (fold-case : (Fn (:char) :char)))
  => (Vector (Maybe :char)))
```

Build a lookup table mapping permitted header name bytes through the supplied case
conversion. Invalid entries are `#f`.

#### new-head-buffer

```scheme def
(def (new-head-buffer)
  => head-buffer)
```

Allocate the working buffer used to collect one line of the HTTP head.

#### read-head-line!

```scheme def
(def (read-head-line! (reader : BufferedReader)
                      (count  : (Box :fixnum))
                      (buffer : head-buffer))
  => :fixnum)
```

Collect a line in the reusable head buffer, updating the shared byte counter and
returning the line length.

#### read-header!

```scheme def
(def (read-header! (reader : BufferedReader)
                   (count  : (Box :fixnum))
                   (buffer : head-buffer := (new-head-buffer)))
  => (:- (Maybe (Pair :string :string))))
```

Read one header as a name and value pair. A blank line ends the header block and
returns `#f`.

#### read-headers!

```scheme def
(def (read-headers! (reader : BufferedReader)
                    (count  : (Box :fixnum))
                    (buffer : head-buffer := (new-head-buffer)))
  => (:- (AList :string :string)))
```

Read successive fields through the terminating blank line and return their
association list.

#### read-line!

```scheme def
(def (read-line! (reader : BufferedReader)
                 (count  : (Box :fixnum))
                 (buffer : head-buffer := (new-head-buffer)))
  => :string)
```

Read a line as a string and update the count shared by the head parser. Pass
a `buffer` from [`head-buffer-cache.get`](#head-buffer-cacheget) to read many
heads without allocating a workspace for each.

#### read-request-line!

```scheme def
(def (read-request-line! (reader : BufferedReader)
                         (count  : (Box :fixnum))
                         (buffer : head-buffer := (new-head-buffer))
                         (target-octets? : :boolean := #f))
  => (Values :string :string :string))
```

Read and validate the first request line and return the method, request target and
protocol as separate values. The target may hold visible ASCII only; with
`target-octets?`, octets above 127 too, each read as the character of the
same code (Latin-1), as Go's server takes them. Anything else raises
[`MalformedRequestLine`](#malformedrequestline).

#### read-status-line!

```scheme def
(def (read-status-line! (reader : BufferedReader)
                        (count  : (Box :fixnum))
                        (buffer : head-buffer := (new-head-buffer)))
  => (Values :number :string))
```

Return the numeric status and the entire response line as two values. Raise an I/O
error if the line has no readable status code. `buffer` is the workspace, as
for [`read-line!`](#read-line).

#### write-header!

```scheme def
(def (write-header! (writer : BufferedWriter)
                    (head   : :string)
                    (value  : :string))
  => :void)
```

Write a name, colon, space and field value followed by CRLF, in one write to
`writer`. Each character is written as one octet: the caller keeps names and
values to Latin-1.

#### write-headers!

```scheme def
(def (write-headers! (writer  : BufferedWriter)
                     (headers : (AList :string :string)))
  => :void)
```

Write each field in association list order. Write a separate newline to terminate
the entire header block.

#### write-request-line!

```scheme def
(def (write-request-line! (writer : BufferedWriter)
                          (url    : URL)
                          (method : :string)
                          (proto  : :string := "HTTP/1.1"))
  => :void)
```

Write the method, target and protocol separated by spaces and terminate the
request line.

#### write-status-line!

```scheme def
(def (write-status-line! (writer : BufferedWriter)
                         (proto  : :string)
                         (status : :fixnum)
                         (text   : :string)))
```

Write the protocol, status and reason text as an HTTP response line.

#### write-string!

```scheme def
(def (write-string! (writer : BufferedWriter)
                    (str    : :string))
  => :void)
```

Write each string character as a single byte for the HTTP head, in one write.

# UUIDs

In v0.19 this moved from `:std/misc/uuid`. UUIDs are now `UUID` structs
compared with `equal?`; `make-uuid`, `uuid?` and `uuid=?` are gone (use
`UUID`, `UUID?` and `equal?`).

::: tip To use the bindings from this module:
``` scheme
(import :std/string/uuid)
```
:::

Bindings to generate, recognize, and convert from and to *universally unique
identifiers* (UUIDs, [RFC 9562](https://www.rfc-editor.org/rfc/rfc9562)).

Example UUID: `2ed6657d-e927-568b-95e1-2665a8aea6a2`.

## UUID
``` scheme
(defstruct UUID (bytes [str]) final: #t equal: (bytes))

(UUID bytes)      -> UUID
(make-UUID bytes) -> UUID
(UUID? obj)       -> boolean

  bytes := u8vector of length 16
```

The type of UUIDs. Two UUIDs with the same bytes are `equal?`, so they work
as keys of `equal?` hash tables. The constructor signals an error unless
*bytes* is a u8vector of length `uuid-length`.

::: tip Examples:
``` scheme
> (UUID? (string->uuid "337649b0-ec36-6c80-5d06-53f5586e6322"))
#t
> (UUID? "337649b0-ec36-6c80-5d06-53f5586e6322")
#f
> (def u1 (u8vector->uuid #u8(227 124 73 208 223 79 147 3 57 65 100 56 99 245 171 80)))
> (def u2 (string->uuid "e37c49d0-df4f-9303-3941-643863f5ab50"))
> (equal? u1 u2)
#t
```
:::

## uuid
``` scheme
(uuid x) -> UUID

  x := UUID | string | u8vector
```

Coerces *x* to a UUID: a UUID is returned as is, a string is parsed with
`string->uuid`, and a u8vector is converted with `u8vector->uuid`. Signals an
error for anything else.

::: tip Examples:
``` scheme
> (uuid->string (uuid "39fc54b8-6c00-9ec7-638f-4bb2b83abb0a"))
"39fc54b8-6c00-9ec7-638f-4bb2b83abb0a"
> (uuid 'foo)
*** ERROR IN "string/uuid.ss"@46.30-46.34 [ContractViolation]: contract violation
--- irritants: uuid expectation: "uuid, uuid string, or u8vector of length 16" foo
```
:::

## uuid-length
``` scheme
(def uuid-length 16)
```

The number of octets in a UUID.

## uuid-hash
``` scheme
(uuid-hash u) -> fixnum

  u := UUID
```

Returns a hash of *u*'s bytes; equal UUIDs have the same hash.

::: tip Examples:
``` scheme
> (= (uuid-hash u1) (uuid-hash u2))
#t
```
:::

## uuid->u8vector, u8vector->uuid
``` scheme
(uuid->u8vector u)     -> u8vector
(u8vector->uuid bytes) -> UUID

  u     := UUID
  bytes := u8vector of length 16
```

Convert between a UUID and its 16 bytes. `uuid->u8vector` returns the UUID's
own u8vector, not a copy.

::: tip Examples:
``` scheme
> (uuid->u8vector u2)
#u8(227 124 73 208 223 79 147 3 57 65 100 56 99 245 171 80)
> (uuid->string (u8vector->uuid #u8(159 202 105 225 118 206 224 215 234 228 189 63 150 185 213 53)))
"9fca69e1-76ce-e0d7-eae4-bd3f96b9d535"
```
:::

## uuid->string, string->uuid
``` scheme
(uuid->string u)   -> string
(string->uuid str) -> UUID

  u   := UUID
  str := string of the form xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx (hex digits)
```

Convert between a UUID and its textual form. `uuid->string` writes lowercase
hex and caches the string in the UUID. `string->uuid` accepts either case and
signals an error for anything that is not a UUID string.

::: tip Examples:
``` scheme
> (uuid->string (string->uuid "CE2C3A97-504C-0926-DDDD-0D2571B9A683"))
"ce2c3a97-504c-0926-dddd-0d2571b9a683"
> (string->uuid "nope")
*** ERROR IN "string/uuid.ss"@236.26-236.38 [ContractViolation]: contract violation
--- irritants: string->uuid expectation: "uuid string" "nope"
```
:::

## uuid-nil, uuid-max
``` scheme
uuid-nil := 00000000-0000-0000-0000-000000000000
uuid-max := ffffffff-ffff-ffff-ffff-ffffffffffff
```

The Nil and Max UUIDs of RFC 9562.

## uuid-namespace-dns, uuid-namespace-url, uuid-namespace-oid, uuid-namespace-x500
``` scheme
uuid-namespace-dns  := 6ba7b810-9dad-11d1-80b4-00c04fd430c8
uuid-namespace-url  := 6ba7b811-9dad-11d1-80b4-00c04fd430c8
uuid-namespace-oid  := 6ba7b812-9dad-11d1-80b4-00c04fd430c8
uuid-namespace-x500 := 6ba7b814-9dad-11d1-80b4-00c04fd430c8
```

The standard namespaces for name-based UUIDs (`uuid-v5`, `uuid-v5-sha256`).

## uuid-version
``` scheme
(uuid-version u) -> fixnum

  u := UUID
```

Returns the version field of *u*.

::: tip Examples:
``` scheme
> (uuid-version (random-uuid))
4
> (uuid-version (uuid-v7))
7
```
:::

## random-uuid
``` scheme
(random-uuid) -> UUID
```

Returns a new random (version 4) UUID, from a cryptographic random source.

::: tip Examples:
``` scheme
> (uuid->string (random-uuid))
"326681dc-79fc-403a-b3d2-fd31e8e094f4"
```
:::

## uuid-v5, uuid-v5-sha256
``` scheme
(uuid-v5 namespace name)        -> UUID
(uuid-v5-sha256 namespace name) -> UUID

  namespace := UUID | string | u8vector, as per uuid
  name      := string (encoded as UTF-8) | u8vector
```

Name-based UUIDs: the same namespace and name always give the same UUID.
`uuid-v5` is the version 5 UUID of RFC 9562, from SHA-1. `uuid-v5-sha256`
does the same with SHA-256 and marks the result as version 8, a common but
unstandardized convention.

::: tip Examples:
``` scheme
> (uuid->string (uuid-v5 uuid-namespace-dns "www.example.com"))
"2ed6657d-e927-568b-95e1-2665a8aea6a2"
> (uuid->string (uuid-v5-sha256 uuid-namespace-dns "www.example.com"))
"5c146b14-3c52-8afd-938a-375d0df1fbf6"
```
:::

## uuid-v6, uuid-v6-timestamp
``` scheme
(uuid-v6 [timestamp]) -> UUID
(uuid-v6-timestamp u) -> integer

  timestamp := natural, 100-nanosecond intervals since the Unix epoch;
               defaults to now
  u         := UUID
```

`uuid-v6` makes a version 6 (reordered Gregorian time) UUID with random low
bits. `uuid-v6-timestamp` extracts the time field, counted in 100-nanosecond
intervals since the Gregorian epoch (1582-10-15), not the Unix epoch: it is
the input plus `122192928000000000`.

::: tip Examples:
``` scheme
> (uuid->string (uuid-v6 17000000000000000))
"1ee833b0-4afc-6000-8502-ed14f6a74b40"
> (uuid-v6-timestamp (uuid-v6 17000000000000000))
139192928000000000
```
:::

## uuid-v7, uuid-v7-timestamp
``` scheme
(uuid-v7 [timestamp]) -> UUID
(uuid-v7-timestamp u) -> integer

  timestamp := natural, milliseconds since the Unix epoch; defaults to now
  u         := UUID
```

`uuid-v7` makes a version 7 UUID: a Unix millisecond timestamp followed by
random bits, so they sort by creation time. `uuid-v7-timestamp` extracts the
timestamp.

::: tip Examples:
``` scheme
> (uuid->string (uuid-v7 1700000000000))
"018bcfe5-6800-7d18-a896-3a9b8151da62"
> (uuid-v7-timestamp (uuid-v7 1700000000000))
1700000000000
```
:::

## uuid-v8
``` scheme
(uuid-v8 bytes) -> UUID

  bytes := u8vector of length 16
```

Makes a version 8 (custom) UUID from a copy of *bytes*, overwriting the
version and variant bits.

::: tip Examples:
``` scheme
> (uuid->string (uuid-v8 (make-u8vector 16 #xAB)))
"abababab-abab-8bab-abab-abababababab"
```
:::

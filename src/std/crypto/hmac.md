# Message authentication codes

## Overview

Compute an HMAC over a byte vector or a contiguous slice. The digest
selection is part of each convenience procedure’s name.

If a protocol authenticates just one field of a larger packet, pass that
field's range directly. Keep the byte offsets with the parsed field so both
sides select the same bytes.

```scheme
(import :std/crypto/hmac)
```

### Selecting a region

```scheme
(import :std/crypto/random)
(def key (random-bytes 32))
(def data (u8vector 0 1 2 3))
(equal? (hmac-sha256 key data 1 3) (hmac-sha256 key (u8vector 1 2)))  ; => #t
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`defhmac`](#defhmac) | Generate a convenience binding. |
| [`hmac-digest`](#hmac-digest) | Select a digest descriptor explicitly. |
| [`hmac-md5`](#hmac-md5) | Use MD5. |
| [`hmac-sha1`](#hmac-sha1) | Use SHA1. |
| [`hmac-sha256`](#hmac-sha256) | Use SHA256. |
| [`hmac-sha384`](#hmac-sha384) | Use SHA384. |
| [`hmac-sha512`](#hmac-sha512) | Use SHA512. |

## Reference

### Macros

#### defhmac

```scheme def
(defhmac name digest)
```

Define a procedure that supplies the given backend descriptor to `hmac-digest`.

### Procedures

#### hmac-digest

```scheme def
(def (hmac-digest (md     :~ EVP_MD? :- :foreign)
                  (key    : :u8vector)
                  (bytes  : :u8vector)
                  (start  :~ (in-range? 0 (fxmax (u8vector-length bytes) 1))
                          :- :fixnum :=  0)
                  (end    :~ (in-range-inclusive? start (u8vector-length bytes))
                          :- :fixnum := (u8vector-length bytes)))
  => :u8vector)
```

Return a fresh byte vector. The interval includes `start` and excludes `end`. Omitting both processes the entire input.

#### hmac-md5

```scheme def
(def (hmac-md5 (key    : :u8vector)
             (bytes  : :u8vector)
             (start  :~ (in-range? 0 (fxmax (u8vector-length bytes) 1))
                     :- :fixnum :=  0)
             (end    :~ (in-range-inclusive? start (u8vector-length bytes))
                     :- :fixnum := (u8vector-length bytes)))
    => :u8vector)
```

Return the MAC for the selected range. The two optional indices refer to `bytes`. The key is always used in full.

#### hmac-sha1

```scheme def
(def (hmac-sha1 (key    : :u8vector)
             (bytes  : :u8vector)
             (start  :~ (in-range? 0 (fxmax (u8vector-length bytes) 1))
                     :- :fixnum :=  0)
             (end    :~ (in-range-inclusive? start (u8vector-length bytes))
                     :- :fixnum := (u8vector-length bytes)))
    => :u8vector)
```

Return the MAC for the selected range. The two optional indices refer to `bytes`. The key is always used in full.

#### hmac-sha256

```scheme def
(def (hmac-sha256 (key    : :u8vector)
             (bytes  : :u8vector)
             (start  :~ (in-range? 0 (fxmax (u8vector-length bytes) 1))
                     :- :fixnum :=  0)
             (end    :~ (in-range-inclusive? start (u8vector-length bytes))
                     :- :fixnum := (u8vector-length bytes)))
    => :u8vector)
```

Return the MAC for the selected range. The two optional indices refer to `bytes`. The key is always used in full.

#### hmac-sha384

```scheme def
(def (hmac-sha384 (key    : :u8vector)
             (bytes  : :u8vector)
             (start  :~ (in-range? 0 (fxmax (u8vector-length bytes) 1))
                     :- :fixnum :=  0)
             (end    :~ (in-range-inclusive? start (u8vector-length bytes))
                     :- :fixnum := (u8vector-length bytes)))
    => :u8vector)
```

Return the MAC for the selected range. The two optional indices refer to `bytes`. The key is always used in full.

#### hmac-sha512

```scheme def
(def (hmac-sha512 (key    : :u8vector)
             (bytes  : :u8vector)
             (start  :~ (in-range? 0 (fxmax (u8vector-length bytes) 1))
                     :- :fixnum :=  0)
             (end    :~ (in-range-inclusive? start (u8vector-length bytes))
                     :- :fixnum := (u8vector-length bytes)))
    => :u8vector)
```

Return the MAC for the selected range. The two optional indices refer to `bytes`. The key is always used in full.

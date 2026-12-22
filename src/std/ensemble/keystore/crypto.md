# Persistent keystore representation

The persistent backend uses this module to encode and recover the protected
contents of a keystore. Open and create stores through the keystore API.

The store owns the file and its lifetime. This layer handles the conversion
between the in-memory contents and the representation the persistent backend
writes and reads.

```scheme
(import :std/ensemble/keystore/crypto)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`named-passphrase`](#named-passphrase) | Associates a passphrase with the credential name used to retrieve it. |
| [`keystore-max-file-size`](#keystore-max-file-size) | Upper limit on the size of a keystore file. |
| [`decrypt-keystore`](#decrypt-keystore) | Verify framing, the expected store salt, and the HMAC before allocating or decrypting plaintext. |
| [`derive-keystore-key`](#derive-keystore-key) | Derive a keystore key from a passphrase and salt. |
| [`encrypt-keystore`](#encrypt-keystore) | Encode the keystore contents as an encrypted snapshot. |
| [`keystore-snapshot-salt`](#keystore-snapshot-salt) | Extract the salt from the snapshot header for use when opening the store. |
| [`wipe-keystore-bytes!`](#wipe-keystore-bytes) | Overwrite a mutable byte vector after its contents are no longer needed. |
| [`wipe-keystore-entry!`](#wipe-keystore-entry) | Clear the mutable secret data held by a keystore entry. |

See also [Encrypted Keystores](../keystore.md).

## Reference

### Types and templates

#### named-passphrase

```scheme def
(defstruct named-passphrase ((name : :string) (bytes : :u8vector))
  final: #t transparent: #f)
```

Associates a passphrase with the credential name used to retrieve it.

### Constants

#### keystore-max-file-size

```scheme def
(def keystore-max-file-size (fx+ 90 keystore-max-ciphertext-size))
```

Upper limit on the size of a keystore file.

### Procedures

#### decrypt-keystore

```scheme def
(def (decrypt-keystore (key      : :u8vector)
                       (salt     : :u8vector)
                       (snapshot : :u8vector))
  => (List (U :u8vector named-passphrase)))
```

Verify framing, the expected store salt, and the HMAC before allocating or
decrypting plaintext. Validate the encrypted count and return fresh seed
buffers owned by the caller. On failure, cleanse any partially decoded seeds
all other plaintext and split-key buffers are cleansed on every exit path.

#### derive-keystore-key

```scheme def
(def (derive-keystore-key (pass : :u8vector)
                          (salt : :u8vector))
  => :u8vector)
```

Derive 64 bytes from borrowed passphrase bytes and a 32-byte salt using the
shared scrypt wrapper and fixed profile. The caller owns the returned key
the KDF handles native cleanup and cleansing partial output on failure.

#### encrypt-keystore

```scheme def
(def (encrypt-keystore (key : :u8vector)
                       (salt : :u8vector)
                       (entries : List))
  => :u8vector)
```

Encode the keystore contents as an encrypted snapshot.

#### keystore-snapshot-salt

```scheme def
(def (keystore-snapshot-salt (snapshot : :u8vector))
  => :u8vector)
```

Extract the salt from the snapshot header for use when opening the store.

#### wipe-keystore-bytes!

```scheme def
(def (wipe-keystore-bytes! (bytes : :u8vector))
  => :void)
```

Overwrite a mutable byte vector after its contents are no longer needed.

#### wipe-keystore-entry!

```scheme def
(def (wipe-keystore-entry! entry)
  => :void)
```

Clear the mutable secret data held by a keystore entry.

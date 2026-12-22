# JavaScript crypto backend

The JavaScript build supplies synchronous operations for the crypto modules
under the same names as their native counterparts. The C build leaves this
module empty.

Check the exports here when porting a native caller to JavaScript. The same
higher-level module can have a smaller set of operations available on the
JavaScript target.

```scheme
(import :std/crypto/evp)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`EVP_PKEY_ED25519`](#evp_pkey_ed25519) | Constant `1087` |
| [`aes`](#aes) | JavaScript implementation of AES operations. |
| [`ed25519`](#ed25519) | JavaScript implementation of Ed25519 operations. |
| [`libcrypto`](#libcrypto) | JavaScript implementation of the native crypto operations. |
| [`CRYPTO_memcmp`](#crypto_memcmp) | Compare two byte vectors for equality. |
| [`ERR_func_error_string`](#err_func_error_string) | Return `#f`. |
| [`ERR_get_error`](#err_get_error) | Return zero. |
| [`ERR_lib_error_string`](#err_lib_error_string) | Return `#f`. |
| [`ERR_reason_error_string`](#err_reason_error_string) | Return `#f`. |
| [`EVP_CIPHER?`](#evp_cipher) | Test whether the value represents a cipher algorithm. |
| [`EVP_CIPHER_block_size`](#evp_cipher_block_size) | Return the block size in bytes for the algorithm descriptor. |
| [`EVP_CIPHER_CTX_copy`](#evp_cipher_ctx_copy) | Copy the state of the second cipher context into the first. |
| [`EVP_CIPHER_CTX_create`](#evp_cipher_ctx_create) | Allocate a fresh cipher context for subsequent initialization. |
| [`EVP_CIPHER_iv_length`](#evp_cipher_iv_length) | Return the initialization vector length in bytes for the algorithm descriptor. |
| [`EVP_CIPHER_key_length`](#evp_cipher_key_length) | Return the key length in bytes for the algorithm descriptor. |
| [`EVP_CIPHER_name`](#evp_cipher_name) | Return the name associated with the cipher descriptor. |
| [`EVP_DecryptFinal`](#evp_decryptfinal) | Alias of `EVP_EncryptFinal` in the JavaScript backend. |
| [`EVP_DecryptInit`](#evp_decryptinit) | Initialize the context for decryption with the cipher, key and initialization vector. |
| [`EVP_DecryptUpdate`](#evp_decryptupdate) | Alias of `EVP_EncryptUpdate` in the JavaScript backend. |
| [`EVP_DigestFinal`](#evp_digestfinal) | Finish the digest calculation and write the result into the output buffer. |
| [`EVP_DigestInit`](#evp_digestinit) | Initialize the context with the selected digest algorithm. |
| [`EVP_DigestSign`](#evp_digestsign) | Sign the supplied message using the initialized context and fill the signature buffer. |
| [`EVP_DigestSignInit`](#evp_digestsigninit) | Prepare the digest context for signing with the given key. |
| [`EVP_DigestSignRange`](#evp_digestsignrange) | Sign only the selected message range, writing the signature to the output buffer. |
| [`EVP_DigestUpdate`](#evp_digestupdate) | Add the selected input bytes to the running digest. |
| [`EVP_DigestVerify`](#evp_digestverify) | Check the signature against the supplied message and return the backend status. |
| [`EVP_DigestVerifyInit`](#evp_digestverifyinit) | Prepare the context for signature verification with the supplied key. |
| [`EVP_DigestVerifyRange`](#evp_digestverifyrange) | Check the signature against only the selected range of the message. |
| [`EVP_EncryptFinal`](#evp_encryptfinal) | Finish encryption and write any remaining bytes at the given output offset. |
| [`EVP_EncryptInit`](#evp_encryptinit) | Initialize the context for encryption with the cipher, key and initialization vector. |
| [`EVP_EncryptUpdate`](#evp_encryptupdate) | Encrypt the selected input range into the destination starting at the supplied offset. |
| [`EVP_keccak256`](#evp_keccak256) | Return `#f`. |
| [`EVP_MD?`](#evp_md) | Test whether the value represents a digest algorithm. |
| [`EVP_MD_block_size`](#evp_md_block_size) | Return the block size in bytes for the algorithm descriptor. |
| [`EVP_MD_CTX_copy`](#evp_md_ctx_copy) | Copy the current digest state from the second context into the first. |
| [`EVP_MD_CTX_new`](#evp_md_ctx_new) | Allocate a fresh digest context for subsequent initialization. |
| [`EVP_MD_CTX_size`](#evp_md_ctx_size) | Return the digest output size in bytes for the current context. |
| [`EVP_MD_name`](#evp_md_name) | Return the digest algorithm's name. |
| [`EVP_MD_size`](#evp_md_size) | Return the digest output size in bytes for the algorithm descriptor. |
| [`EVP_PKEY_CTX_new_id`](#evp_pkey_ctx_new_id) | Create a public-key operation context for a numeric algorithm identifier. |
| [`EVP_PKEY_get_raw_private_key`](#evp_pkey_get_raw_private_key) | Export the raw private key into the supplied buffer or query its size with `#f`. |
| [`EVP_PKEY_get_raw_public_key`](#evp_pkey_get_raw_public_key) | Export the raw public key into the supplied buffer or query its size with `#f`. |
| [`EVP_PKEY_keygen`](#evp_pkey_keygen) | Generate and return a key using the initialized context. |
| [`EVP_PKEY_keygen_init`](#evp_pkey_keygen_init) | Prepare the context for key generation. |
| [`EVP_PKEY_new_raw_private_key`](#evp_pkey_new_raw_private_key) | Create a key handle from raw private key bytes for the named algorithm identifier. |
| [`EVP_PKEY_new_raw_public_key`](#evp_pkey_new_raw_public_key) | Create a key handle from raw public key bytes for the named algorithm identifier. |
| [`EVP_PKEY_type`](#evp_pkey_type) | Return the base algorithm identifier for the key. |
| [`EVP_whirlpool`](#evp_whirlpool) | Return `#f` because this backend has no Whirlpool descriptor. |
| [`HMAC`](#hmac) | Write the authentication code for a byte range to a buffer. |
| [`OPENSSL_cleanse`](#openssl_cleanse) | Overwrite the contents of the supplied byte vector in place. |
| [`SCRYPT`](#scrypt) | Derive bytes from a password and salt into a buffer. |

See also [Cryptography](../crypto.md).

## Reference

### Constants

#### EVP_PKEY_ED25519

```scheme def
EVP_PKEY_ED25519
```

Identify an Ed25519 key in the JavaScript implementation of the EVP API.

#### aes

```scheme def
aes
```

JavaScript implementation of AES operations.

#### ed25519

```scheme def
ed25519
```

JavaScript implementation of Ed25519 operations.

#### libcrypto

```scheme def
libcrypto
```

JavaScript implementation of the native crypto operations.

### Procedures

#### CRYPTO_memcmp

```scheme def
(def (CRYPTO_memcmp a b))
```

Compare two byte vectors for equality. Zero means equal, and a nonzero result
gives no ordering.

#### ERR_func_error_string

```scheme def
(def (ERR_func_error_string errno))
```

Return `#f`. The JavaScript backend has no OpenSSL error queue.

#### ERR_get_error

```scheme def
(def (ERR_get_error))
```

Return zero. The JavaScript backend has no OpenSSL error queue.

#### ERR_lib_error_string

```scheme def
(def (ERR_lib_error_string errno))
```

Return `#f`. The JavaScript backend has no OpenSSL error queue.

#### ERR_reason_error_string

```scheme def
(def (ERR_reason_error_string errno))
```

Return `#f`. The JavaScript backend has no OpenSSL error queue.

#### EVP_CIPHER?

```scheme def
(def (EVP_CIPHER? obj))
```

Test whether the value represents a cipher algorithm.

#### EVP_CIPHER_block_size

```scheme def
(def (EVP_CIPHER_block_size type))
```

Return the block size in bytes for the algorithm descriptor.

#### EVP_CIPHER_CTX_copy

```scheme def
(def (EVP_CIPHER_CTX_copy to from))
```

Copy the state of the second cipher context into the first.

#### EVP_CIPHER_CTX_create

```scheme def
(def (EVP_CIPHER_CTX_create))
```

Allocate a fresh cipher context for subsequent initialization.

#### EVP_CIPHER_iv_length

```scheme def
(def (EVP_CIPHER_iv_length type))
```

Return the initialization vector length in bytes for the algorithm descriptor.

#### EVP_CIPHER_key_length

```scheme def
(def (EVP_CIPHER_key_length type))
```

Return the key length in bytes for the algorithm descriptor.

#### EVP_CIPHER_name

```scheme def
(def (EVP_CIPHER_name type))
```

Return the name associated with the cipher descriptor.

#### EVP_DecryptFinal

```scheme def
(def (EVP_DecryptFinal ctx out start))
```

Alias of `EVP_EncryptFinal` in the JavaScript backend.

#### EVP_DecryptInit

```scheme def
(def (EVP_DecryptInit ctx type key iv))
```

Initialize the context for decryption with the cipher, key and initialization
vector.

#### EVP_DecryptUpdate

```scheme def
(def (EVP_DecryptUpdate ctx out out-start in start end))
```

Alias of `EVP_EncryptUpdate` in the JavaScript backend.

#### EVP_DigestFinal

```scheme def
(def (EVP_DigestFinal ctx bytes))
```

Finish the digest calculation and write the result into the output buffer.

#### EVP_DigestInit

```scheme def
(def (EVP_DigestInit ctx md))
```

Initialize the context with the selected digest algorithm.

#### EVP_DigestSign

```scheme def
(def (EVP_DigestSign ctx signature bytes))
```

Sign the supplied message using the initialized context and fill the signature
buffer.

#### EVP_DigestSignInit

```scheme def
(def (EVP_DigestSignInit ctx key))
```

Prepare the digest context for signing with the given key.

#### EVP_DigestSignRange

```scheme def
(def (EVP_DigestSignRange ctx signature bytes start end))
```

Sign only the selected message range, writing the signature to the output buffer.

#### EVP_DigestUpdate

```scheme def
(def (EVP_DigestUpdate ctx bytes start end))
```

Add the selected input bytes to the running digest.

#### EVP_DigestVerify

```scheme def
(def (EVP_DigestVerify ctx signature bytes))
```

Check the signature against the supplied message and return the backend status.

#### EVP_DigestVerifyInit

```scheme def
(def (EVP_DigestVerifyInit ctx key))
```

Prepare the context for signature verification with the supplied key.

#### EVP_DigestVerifyRange

```scheme def
(def (EVP_DigestVerifyRange ctx signature sig-start sig-end bytes start end))
```

Check the signature against only the selected range of the message.

#### EVP_EncryptFinal

```scheme def
(def (EVP_EncryptFinal ctx out start))
```

Finish encryption and write any remaining bytes at the given output offset.

#### EVP_EncryptInit

```scheme def
(def (EVP_EncryptInit ctx type key iv))
```

Initialize the context for encryption with the cipher, key and initialization
vector.

#### EVP_EncryptUpdate

```scheme def
(def (EVP_EncryptUpdate ctx out out-start in start end))
```

Encrypt the selected input range into the destination starting at the supplied
offset.

#### EVP_keccak256

```scheme def
(def (EVP_keccak256))
```

Return `#f`. The backend currently provides no Keccak-256 descriptor through this
binding.

#### EVP_MD?

```scheme def
(def (EVP_MD? obj))
```

Test whether the value represents a digest algorithm.

#### EVP_MD_block_size

```scheme def
(def (EVP_MD_block_size md))
```

Return the block size in bytes for the algorithm descriptor.

#### EVP_MD_CTX_copy

```scheme def
(def (EVP_MD_CTX_copy to from))
```

Copy the current digest state from the second context into the first.

#### EVP_MD_CTX_new

```scheme def
(def (EVP_MD_CTX_new))
```

Allocate a fresh digest context for subsequent initialization.

#### EVP_MD_CTX_size

```scheme def
(def (EVP_MD_CTX_size ctx))
```

Return the digest output size in bytes for the current context.

#### EVP_MD_name

```scheme def
(def (EVP_MD_name md))
```

Return the name associated with this digest descriptor.

#### EVP_MD_size

```scheme def
(def (EVP_MD_size md))
```

Return the digest output size in bytes for the algorithm descriptor.

#### EVP_PKEY_CTX_new_id

```scheme def
(def (EVP_PKEY_CTX_new_id type engine))
```

Create a public-key operation context for a numeric algorithm identifier.

#### EVP_PKEY_get_raw_private_key

```scheme def
(def (EVP_PKEY_get_raw_private_key key bytes))
```

Export the raw private key into the supplied buffer or query its size with `#f`.

#### EVP_PKEY_get_raw_public_key

```scheme def
(def (EVP_PKEY_get_raw_public_key key bytes))
```

Export the raw public key into the supplied buffer or query its size with `#f`.

#### EVP_PKEY_keygen

```scheme def
(def (EVP_PKEY_keygen ctx))
```

Generate and return a key using the initialized context.

#### EVP_PKEY_keygen_init

```scheme def
(def (EVP_PKEY_keygen_init ctx))
```

Prepare the context for key generation.

#### EVP_PKEY_new_raw_private_key

```scheme def
(def (EVP_PKEY_new_raw_private_key type engine bytes))
```

Create a key handle from raw private key bytes for the named algorithm identifier.

#### EVP_PKEY_new_raw_public_key

```scheme def
(def (EVP_PKEY_new_raw_public_key type engine bytes))
```

Create a key handle from raw public key bytes for the named algorithm identifier.

#### EVP_PKEY_type

```scheme def
(def (EVP_PKEY_type key))
```

Return the base algorithm identifier for the key.

#### EVP_whirlpool

```scheme def
(def (EVP_whirlpool))
```

Return `#f` because this backend has no Whirlpool descriptor.

#### HMAC

```scheme def
(def (HMAC md key bytes start end digest))
```

Compute the message authentication code for the specified input range and place it
in the output buffer.

#### OPENSSL_cleanse

```scheme def
(def (OPENSSL_cleanse bytes))
```

Overwrite the contents of the supplied byte vector in place.

#### SCRYPT

```scheme def
(def (SCRYPT pass salt output N r p maxmem))
```

Derive bytes from the password and salt into the supplied output buffer using the
given cost and memory settings.

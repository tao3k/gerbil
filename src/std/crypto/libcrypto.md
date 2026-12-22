# Native crypto bindings

The native crypto modules call libcrypto through these FFI bindings.
Application code can use the typed operations in the parent package, which
handle conversion and native resource lifetimes.

Applications usually enter through the [digest](digest.md),
[cipher](cipher.md) or [public key](pkey.md) modules. This layer is useful
when tracing how a Gerbil value becomes a native argument.

```scheme
(import :std/crypto/libcrypto)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [Native constants](#native-constants) | Identify public-key algorithms and key types in OpenSSL. |
| [`def-C-thunk/guard`](#def-c-thunkguard) | Define a foreign thunk that returns a null pointer when disabled. |
| [`BN?`](#bn) | Test whether the value represents an OpenSSL big integer. |
| [`BN_bin2bn`](#bn_bin2bn) | Import an unsigned big-endian byte string into an OpenSSL big integer. |
| [`BN_bn2bin`](#bn_bn2bin) | Copy the magnitude into the destination in big-endian order and return the number of bytes written. |
| [`BN_num_bytes`](#bn_num_bytes) | Return the number of bytes needed to store the magnitude. |
| [`CRYPTO_memcmp`](#crypto_memcmp) | Compare two byte vectors for equality. |
| [`ENGINE?`](#engine) | Test whether the value represents an OpenSSL engine. |
| [`ERR_error_string`](#err_error_string) | Render the diagnostic associated with an OpenSSL error code. |
| [`ERR_func_error_string`](#err_func_error_string) | Look up the function component of an error code when available. |
| [`ERR_get_error`](#err_get_error) | Remove and return the oldest error code in the current thread's queue, or zero if empty. |
| [`ERR_lib_error_string`](#err_lib_error_string) | Look up the library component of an error code. |
| [`ERR_peek_last_error`](#err_peek_last_error) | Inspect the most recent error code without removing it from the queue. |
| [`ERR_reason_error_string`](#err_reason_error_string) | Return the reason text associated with the error code. |
| [`EVP_aes_128_cbc`](#evp_aes_128_cbc) | Return the cipher descriptor for AES-128-CBC. |
| [`EVP_aes_128_ccm`](#evp_aes_128_ccm) | Return the cipher descriptor for AES-128-CCM. |
| [`EVP_aes_128_cfb`](#evp_aes_128_cfb) | Return the cipher descriptor for AES-128-CFB. |
| [`EVP_aes_128_ctr`](#evp_aes_128_ctr) | Return the cipher descriptor for AES-128-CTR. |
| [`EVP_aes_128_ecb`](#evp_aes_128_ecb) | Return the cipher descriptor for AES-128-ECB. |
| [`EVP_aes_128_gcm`](#evp_aes_128_gcm) | Return the cipher descriptor for AES-128-GCM. |
| [`EVP_aes_128_ofb`](#evp_aes_128_ofb) | Return the cipher descriptor for AES-128-OFB. |
| [`EVP_aes_128_xts`](#evp_aes_128_xts) | Return the cipher descriptor for AES-128-XTS. |
| [`EVP_aes_192_cbc`](#evp_aes_192_cbc) | Return the cipher descriptor for AES-192-CBC. |
| [`EVP_aes_192_ccm`](#evp_aes_192_ccm) | Return the cipher descriptor for AES-192-CCM. |
| [`EVP_aes_192_cfb`](#evp_aes_192_cfb) | Return the cipher descriptor for AES-192-CFB. |
| [`EVP_aes_192_ctr`](#evp_aes_192_ctr) | Return the cipher descriptor for AES-192-CTR. |
| [`EVP_aes_192_ecb`](#evp_aes_192_ecb) | Return the cipher descriptor for AES-192-ECB. |
| [`EVP_aes_192_gcm`](#evp_aes_192_gcm) | Return the cipher descriptor for AES-192-GCM. |
| [`EVP_aes_192_ofb`](#evp_aes_192_ofb) | Return the cipher descriptor for AES-192-OFB. |
| [`EVP_aes_256_cbc`](#evp_aes_256_cbc) | Return the cipher descriptor for AES-256-CBC. |
| [`EVP_aes_256_ccm`](#evp_aes_256_ccm) | Return the cipher descriptor for AES-256-CCM. |
| [`EVP_aes_256_cfb`](#evp_aes_256_cfb) | Return the cipher descriptor for AES-256-CFB. |
| [`EVP_aes_256_ctr`](#evp_aes_256_ctr) | Return the cipher descriptor for AES-256-CTR. |
| [`EVP_aes_256_ecb`](#evp_aes_256_ecb) | Return the cipher descriptor for AES-256-ECB. |
| [`EVP_aes_256_gcm`](#evp_aes_256_gcm) | Return the cipher descriptor for AES-256-GCM. |
| [`EVP_aes_256_ofb`](#evp_aes_256_ofb) | Return the cipher descriptor for AES-256-OFB. |
| [`EVP_aes_256_xts`](#evp_aes_256_xts) | Return the cipher descriptor for AES-256-XTS. |
| [`EVP_bf_cbc`](#evp_bf_cbc) | Return the cipher descriptor for Blowfish-CBC. |
| [`EVP_bf_cfb`](#evp_bf_cfb) | Return the cipher descriptor for Blowfish-CFB. |
| [`EVP_bf_ecb`](#evp_bf_ecb) | Return the cipher descriptor for Blowfish-ECB. |
| [`EVP_bf_ofb`](#evp_bf_ofb) | Return the cipher descriptor for Blowfish-OFB. |
| [`EVP_blake2b512`](#evp_blake2b512) | Native digest descriptor, subject to availability |
| [`EVP_blake2s256`](#evp_blake2s256) | Native digest descriptor, subject to availability |
| [`EVP_camellia_128_cbc`](#evp_camellia_128_cbc) | Return the cipher descriptor for Camellia-128-CBC. |
| [`EVP_camellia_128_cfb`](#evp_camellia_128_cfb) | Return the cipher descriptor for Camellia-128-CFB. |
| [`EVP_camellia_128_ecb`](#evp_camellia_128_ecb) | Return the cipher descriptor for Camellia-128-ECB. |
| [`EVP_camellia_128_ofb`](#evp_camellia_128_ofb) | Return the cipher descriptor for Camellia-128-OFB. |
| [`EVP_camellia_192_cbc`](#evp_camellia_192_cbc) | Return the cipher descriptor for Camellia-192-CBC. |
| [`EVP_camellia_192_cfb`](#evp_camellia_192_cfb) | Return the cipher descriptor for Camellia-192-CFB. |
| [`EVP_camellia_192_ecb`](#evp_camellia_192_ecb) | Return the cipher descriptor for Camellia-192-ECB. |
| [`EVP_camellia_192_ofb`](#evp_camellia_192_ofb) | Return the cipher descriptor for Camellia-192-OFB. |
| [`EVP_camellia_256_cbc`](#evp_camellia_256_cbc) | Return the cipher descriptor for Camellia-256-CBC. |
| [`EVP_camellia_256_cfb`](#evp_camellia_256_cfb) | Return the cipher descriptor for Camellia-256-CFB. |
| [`EVP_camellia_256_ecb`](#evp_camellia_256_ecb) | Return the cipher descriptor for Camellia-256-ECB. |
| [`EVP_camellia_256_ofb`](#evp_camellia_256_ofb) | Return the cipher descriptor for Camellia-256-OFB. |
| [`EVP_cast5_cbc`](#evp_cast5_cbc) | Return the cipher descriptor for CAST5-CBC. |
| [`EVP_cast5_cfb`](#evp_cast5_cfb) | Return the cipher descriptor for CAST5-CFB. |
| [`EVP_cast5_ecb`](#evp_cast5_ecb) | Return the cipher descriptor for CAST5-ECB. |
| [`EVP_cast5_ofb`](#evp_cast5_ofb) | Return the cipher descriptor for CAST5-OFB. |
| [`EVP_CIPHER?`](#evp_cipher) | Test whether the value represents a cipher algorithm. |
| [`EVP_CIPHER_block_size`](#evp_cipher_block_size) | Return the block size in bytes for the algorithm descriptor. |
| [`EVP_CIPHER_CTX?`](#evp_cipher_ctx) | Test whether the value represents a cipher context. |
| [`EVP_CIPHER_CTX_block_size`](#evp_cipher_ctx_block_size) | Return the block size in bytes for the current context. |
| [`EVP_CIPHER_CTX_cipher`](#evp_cipher_ctx_cipher) | Return the cipher selected for this context. |
| [`EVP_CIPHER_CTX_copy`](#evp_cipher_ctx_copy) | Copy the state of the second cipher context into the first. |
| [`EVP_CIPHER_CTX_create`](#evp_cipher_ctx_create) | Allocate a fresh cipher context for subsequent initialization. |
| [`EVP_CIPHER_CTX_iv_length`](#evp_cipher_ctx_iv_length) | Return the initialization vector length in bytes for the current context. |
| [`EVP_CIPHER_CTX_key_length`](#evp_cipher_ctx_key_length) | Return the key length in bytes for the current context. |
| [`EVP_CIPHER_CTX_nid`](#evp_cipher_ctx_nid) | Return the numeric algorithm identifier for the current context. |
| [`EVP_CIPHER_iv_length`](#evp_cipher_iv_length) | Return the initialization vector length in bytes for the algorithm descriptor. |
| [`EVP_CIPHER_key_length`](#evp_cipher_key_length) | Return the key length in bytes for the algorithm descriptor. |
| [`EVP_CIPHER_name`](#evp_cipher_name) | Return the name associated with the cipher descriptor. |
| [`EVP_CIPHER_nid`](#evp_cipher_nid) | Return the numeric algorithm identifier for the algorithm descriptor. |
| [`EVP_DecryptFinal`](#evp_decryptfinal) | Finish decryption and write any remaining bytes at the given output offset. |
| [`EVP_DecryptInit`](#evp_decryptinit) | Initialize the context for decryption with the cipher, key and initialization vector. |
| [`EVP_DecryptUpdate`](#evp_decryptupdate) | Decrypt the selected input range into the destination starting at the supplied offset. |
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
| [`EVP_get_cipherbyname`](#evp_get_cipherbyname) | Look up a cipher descriptor by name. |
| [`EVP_get_cipherbynid`](#evp_get_cipherbynid) | Look up a cipher descriptor by numeric identifier. |
| [`EVP_get_digestbyname`](#evp_get_digestbyname) | Look up a digest descriptor by name. |
| [`EVP_get_digestbynid`](#evp_get_digestbynid) | Look up a digest descriptor by numeric identifier. |
| [`EVP_keccak256`](#evp_keccak256) | Native digest descriptor, subject to availability |
| [`EVP_md5`](#evp_md5) | Native digest descriptor, subject to availability |
| [`EVP_MD?`](#evp_md) | Test whether the value represents a digest algorithm. |
| [`EVP_MD_block_size`](#evp_md_block_size) | Return the block size in bytes for the algorithm descriptor. |
| [`EVP_MD_CTX?`](#evp_md_ctx) | Test whether the value represents a digest context. |
| [`EVP_MD_CTX_block_size`](#evp_md_ctx_block_size) | Return the block size in bytes for the current context. |
| [`EVP_MD_CTX_copy`](#evp_md_ctx_copy) | Copy the current digest state from the second context into the first. |
| [`EVP_MD_CTX_md`](#evp_md_ctx_md) | Return the digest algorithm associated with this context. |
| [`EVP_MD_CTX_new`](#evp_md_ctx_new) | Allocate a fresh digest context for subsequent initialization. |
| [`EVP_MD_CTX_set_pkey_ctx`](#evp_md_ctx_set_pkey_ctx) | Associate a public-key operation context with this digest context. |
| [`EVP_MD_CTX_size`](#evp_md_ctx_size) | Return the digest output size in bytes for the current context. |
| [`EVP_MD_CTX_type`](#evp_md_ctx_type) | Return the numeric identifier of the digest in use. |
| [`EVP_MD_name`](#evp_md_name) | Return the digest algorithm's name. |
| [`EVP_MD_pkey_type`](#evp_md_pkey_type) | Return the identifier for the public-key signature algorithm associated with the digest. |
| [`EVP_MD_size`](#evp_md_size) | Return the digest output size in bytes for the algorithm descriptor. |
| [`EVP_MD_type`](#evp_md_type) | Return the numeric identifier of the digest algorithm. |
| [`EVP_PKEY?`](#evp_pkey) | Test whether the value represents a public-key object. |
| [`EVP_PKEY_CTX?`](#evp_pkey_ctx) | Test whether the value represents a public-key operation context. |
| [`EVP_PKEY_CTX_dup`](#evp_pkey_ctx_dup) | Duplicate a public-key context with its current settings. |
| [`EVP_PKEY_CTX_new`](#evp_pkey_ctx_new) | Create a public-key operation context for an existing key. |
| [`EVP_PKEY_CTX_new_id`](#evp_pkey_ctx_new_id) | Create a public-key operation context for a numeric algorithm identifier. |
| [`EVP_PKEY_CTX_set1_pbe_pass`](#evp_pkey_ctx_set1_pbe_pass) | Copy the password bytes into the derivation context. |
| [`EVP_PKEY_CTX_set1_scrypt_salt`](#evp_pkey_ctx_set1_scrypt_salt) | Copy the salt bytes into the scrypt context. |
| [`EVP_PKEY_CTX_set_scrypt_maxmem_bytes`](#evp_pkey_ctx_set_scrypt_maxmem_bytes) | Set the scrypt memory limit in bytes for this context. |
| [`EVP_PKEY_CTX_set_scrypt_N`](#evp_pkey_ctx_set_scrypt_n) | Set the scrypt cost parameter `N` on this context. |
| [`EVP_PKEY_CTX_set_scrypt_p`](#evp_pkey_ctx_set_scrypt_p) | Set the scrypt parallelization parameter `p`. |
| [`EVP_PKEY_CTX_set_scrypt_r`](#evp_pkey_ctx_set_scrypt_r) | Set the scrypt block size parameter `r`. |
| [`EVP_PKEY_derive`](#evp_pkey_derive) | Run the configured derivation and place the resulting bytes in the destination. |
| [`EVP_PKEY_derive_init`](#evp_pkey_derive_init) | Initialize the public-key context for key derivation. |
| [`EVP_PKEY_get_raw_private_key`](#evp_pkey_get_raw_private_key) | Export the raw private key into the supplied buffer or query its size with `#f`. |
| [`EVP_PKEY_get_raw_public_key`](#evp_pkey_get_raw_public_key) | Export the raw public key into the supplied buffer or query its size with `#f`. |
| [`EVP_PKEY_keygen`](#evp_pkey_keygen) | Generate and return a key using the initialized context. |
| [`EVP_PKEY_keygen_init`](#evp_pkey_keygen_init) | Prepare the context for key generation. |
| [`EVP_PKEY_new_raw_private_key`](#evp_pkey_new_raw_private_key) | Create a key handle from raw private key bytes for the named algorithm identifier. |
| [`EVP_PKEY_new_raw_public_key`](#evp_pkey_new_raw_public_key) | Create a key handle from raw public key bytes for the named algorithm identifier. |
| [`EVP_PKEY_type`](#evp_pkey_type) | Return the base algorithm identifier for the key. |
| [`EVP_rc4`](#evp_rc4) | Return the cipher descriptor for RC4. |
| [`EVP_ripemd160`](#evp_ripemd160) | Native digest descriptor, subject to availability |
| [`EVP_sha1`](#evp_sha1) | Return the digest descriptor for SHA1. |
| [`EVP_sha224`](#evp_sha224) | Return the digest descriptor for SHA224. |
| [`EVP_sha256`](#evp_sha256) | Return the digest descriptor for SHA256. |
| [`EVP_sha384`](#evp_sha384) | Return the digest descriptor for SHA384. |
| [`EVP_sha3_224`](#evp_sha3_224) | Return the digest descriptor for SHA3-224. |
| [`EVP_sha3_256`](#evp_sha3_256) | Return the digest descriptor for SHA3-256. |
| [`EVP_sha3_384`](#evp_sha3_384) | Return the digest descriptor for SHA3-384. |
| [`EVP_sha3_512`](#evp_sha3_512) | Return the digest descriptor for SHA3-512. |
| [`EVP_sha512`](#evp_sha512) | Return the digest descriptor for SHA512. |
| [`EVP_shake128`](#evp_shake128) | Return the digest descriptor for SHAKE128. |
| [`EVP_shake256`](#evp_shake256) | Return the digest descriptor for SHAKE256. |
| [`EVP_whirlpool`](#evp_whirlpool) | Native digest descriptor, subject to availability |
| [`HMAC`](#hmac) | Write the authentication code for a byte range to a buffer. |
| [`HMAC_CTX?`](#hmac_ctx) | Test whether the value represents an incremental HMAC context. |
| [`HMAC_CTX_new`](#hmac_ctx_new) | Allocate a context for computing a message authentication code incrementally. |
| [`HMAC_Final`](#hmac_final) | Finish the current computation and store the authentication code in the output buffer. |
| [`HMAC_Init`](#hmac_init) | Initialize a context with the key and digest algorithm. |
| [`HMAC_Update`](#hmac_update) | Add the selected input bytes to the current computation. |
| [`OPENSSL_cleanse`](#openssl_cleanse) | Overwrite the contents of the supplied byte vector in place. |
| [`RAND_bytes`](#rand_bytes) | Fill the destination with random bytes and return the generator status. |
| [`RAND_priv_bytes`](#rand_priv_bytes) | Fill the destination using the backend's private random byte generator and return its status. |
| [`scrypt_job?`](#scrypt_job) | Recognize a native derivation job. |
| [`scrypt_job_error`](#scrypt_job_error) | Read the worker's error code. |
| [`scrypt_job_output`](#scrypt_job_output) | Copy the result and clear the native buffer. |
| [`scrypt_job_state`](#scrypt_job_state) | Poll a job. |
| [`scrypt_pool_inherited?`](#scrypt_pool_inherited) | Detect a pool inherited across a fork. |
| [`scrypt_start`](#scrypt_start) | Submit a derivation to the native pool. |

See also [Cryptography](../crypto.md).

## Reference

### Constants

#### Native constants

`EVP_PKEY_CMAC`, `EVP_PKEY_DH`, `EVP_PKEY_DHX`, `EVP_PKEY_DSA`,
`EVP_PKEY_DSA1`, `EVP_PKEY_DSA2`, `EVP_PKEY_DSA3`, `EVP_PKEY_DSA4`,
`EVP_PKEY_EC`, `EVP_PKEY_ED25519`, `EVP_PKEY_ED448`, `EVP_PKEY_HKDF`,
`EVP_PKEY_HMAC`, `EVP_PKEY_NONE`, `EVP_PKEY_POLY1305`, `EVP_PKEY_RSA`,
`EVP_PKEY_RSA2`, `EVP_PKEY_RSA_PSS`, `EVP_PKEY_SCRYPT`, `EVP_PKEY_SIPHASH`,
`EVP_PKEY_SM2`, `EVP_PKEY_TLS1_PRF`, `EVP_PKEY_X25519`, `EVP_PKEY_X448`.

### Macros

#### def-C-thunk/guard

```scheme def
(def-C-thunk/guard name return guard)
```

Define a zero-argument foreign procedure whose C implementation returns a null
pointer when the build guard is false.

### Procedures

#### BN?

```scheme def
(BN? value)
```

Test whether the value represents an OpenSSL big integer.

#### BN_bin2bn

```scheme def
(def-C-lambda BN_bin2bn (scheme-object int int) BN*)
```

Import an unsigned big-endian byte string into an OpenSSL big integer.

#### BN_bn2bin

```scheme def
(def-C-lambda BN_bn2bin (BN* scheme-object) int)
```

Copy the magnitude into the destination in big-endian order and return the number
of bytes written.

#### BN_num_bytes

```scheme def
(def-C-lambda BN_num_bytes (BN*) int)
```

Return the number of bytes needed to store the magnitude.

#### CRYPTO_memcmp

```scheme def
(def-C-lambda CRYPTO_memcmp (scheme-object scheme-object) int)
```

Compare two byte vectors for equality. Zero means equal, and a nonzero result
gives no ordering.

#### ENGINE?

```scheme def
(ENGINE? value)
```

Test whether the value represents an OpenSSL engine.

#### ERR_error_string

```scheme def
(def-C-lambda ERR_error_string (unsigned-long) char-string)
```

Render the diagnostic associated with an OpenSSL error code.

#### ERR_func_error_string

```scheme def
(def-C-lambda ERR_func_error_string (unsigned-long) char-string)
```

Look up the function component of an error code when available.

#### ERR_get_error

```scheme def
(def-C-lambda ERR_get_error () unsigned-long)
```

Remove and return the oldest error code in the current thread's queue, or zero if
empty.

#### ERR_lib_error_string

```scheme def
(def-C-lambda ERR_lib_error_string (unsigned-long) char-string)
```

Look up the library component of an error code.

#### ERR_peek_last_error

```scheme def
(def-C-lambda ERR_peek_last_error () unsigned-long)
```

Inspect the most recent error code without removing it from the queue.

#### ERR_reason_error_string

```scheme def
(def-C-lambda ERR_reason_error_string (unsigned-long) char-string)
```

Return the reason text associated with the error code.

#### EVP_aes_128_cbc

```scheme def
(def-C-lambda EVP_aes_128_cbc () EVP_CIPHER*)
```

Return the cipher descriptor for AES-128-CBC.

#### EVP_aes_128_ccm

```scheme def
(def-C-lambda EVP_aes_128_ccm () EVP_CIPHER*)
```

Return the cipher descriptor for AES-128-CCM.

#### EVP_aes_128_cfb

```scheme def
(def-C-lambda EVP_aes_128_cfb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-128-CFB.

#### EVP_aes_128_ctr

```scheme def
(def-C-lambda EVP_aes_128_ctr () EVP_CIPHER*)
```

Return the cipher descriptor for AES-128-CTR.

#### EVP_aes_128_ecb

```scheme def
(def-C-lambda EVP_aes_128_ecb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-128-ECB.

#### EVP_aes_128_gcm

```scheme def
(def-C-lambda EVP_aes_128_gcm () EVP_CIPHER*)
```

Return the cipher descriptor for AES-128-GCM.

#### EVP_aes_128_ofb

```scheme def
(def-C-lambda EVP_aes_128_ofb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-128-OFB.

#### EVP_aes_128_xts

```scheme def
(def-C-lambda EVP_aes_128_xts () EVP_CIPHER*)
```

Return the cipher descriptor for AES-128-XTS.

#### EVP_aes_192_cbc

```scheme def
(def-C-lambda EVP_aes_192_cbc () EVP_CIPHER*)
```

Return the cipher descriptor for AES-192-CBC.

#### EVP_aes_192_ccm

```scheme def
(def-C-lambda EVP_aes_192_ccm () EVP_CIPHER*)
```

Return the cipher descriptor for AES-192-CCM.

#### EVP_aes_192_cfb

```scheme def
(def-C-lambda EVP_aes_192_cfb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-192-CFB.

#### EVP_aes_192_ctr

```scheme def
(def-C-lambda EVP_aes_192_ctr () EVP_CIPHER*)
```

Return the cipher descriptor for AES-192-CTR.

#### EVP_aes_192_ecb

```scheme def
(def-C-lambda EVP_aes_192_ecb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-192-ECB.

#### EVP_aes_192_gcm

```scheme def
(def-C-lambda EVP_aes_192_gcm () EVP_CIPHER*)
```

Return the cipher descriptor for AES-192-GCM.

#### EVP_aes_192_ofb

```scheme def
(def-C-lambda EVP_aes_192_ofb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-192-OFB.

#### EVP_aes_256_cbc

```scheme def
(def-C-lambda EVP_aes_256_cbc () EVP_CIPHER*)
```

Return the cipher descriptor for AES-256-CBC.

#### EVP_aes_256_ccm

```scheme def
(def-C-lambda EVP_aes_256_ccm () EVP_CIPHER*)
```

Return the cipher descriptor for AES-256-CCM.

#### EVP_aes_256_cfb

```scheme def
(def-C-lambda EVP_aes_256_cfb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-256-CFB.

#### EVP_aes_256_ctr

```scheme def
(def-C-lambda EVP_aes_256_ctr () EVP_CIPHER*)
```

Return the cipher descriptor for AES-256-CTR.

#### EVP_aes_256_ecb

```scheme def
(def-C-lambda EVP_aes_256_ecb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-256-ECB.

#### EVP_aes_256_gcm

```scheme def
(def-C-lambda EVP_aes_256_gcm () EVP_CIPHER*)
```

Return the cipher descriptor for AES-256-GCM.

#### EVP_aes_256_ofb

```scheme def
(def-C-lambda EVP_aes_256_ofb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-256-OFB.

#### EVP_aes_256_xts

```scheme def
(def-C-lambda EVP_aes_256_xts () EVP_CIPHER*)
```

Return the cipher descriptor for AES-256-XTS.

#### EVP_bf_cbc

```scheme def
(def-C-lambda EVP_bf_cbc () EVP_CIPHER*)
```

Return the cipher descriptor for Blowfish-CBC.

#### EVP_bf_cfb

```scheme def
(def-C-lambda EVP_bf_cfb () EVP_CIPHER*)
```

Return the cipher descriptor for Blowfish-CFB.

#### EVP_bf_ecb

```scheme def
(def-C-lambda EVP_bf_ecb () EVP_CIPHER*)
```

Return the cipher descriptor for Blowfish-ECB.

#### EVP_bf_ofb

```scheme def
(def-C-lambda EVP_bf_ofb () EVP_CIPHER*)
```

Return the cipher descriptor for Blowfish-OFB.

#### EVP_blake2b512

```scheme def
(EVP_blake2b512)
```

Return the digest descriptor for BLAKE2B512 when available in this build.

#### EVP_blake2s256

```scheme def
(EVP_blake2s256)
```

Return the digest descriptor for BLAKE2S256 when available in this build.

#### EVP_camellia_128_cbc

```scheme def
(def-C-lambda EVP_camellia_128_cbc () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-128-CBC.

#### EVP_camellia_128_cfb

```scheme def
(def-C-lambda EVP_camellia_128_cfb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-128-CFB.

#### EVP_camellia_128_ecb

```scheme def
(def-C-lambda EVP_camellia_128_ecb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-128-ECB.

#### EVP_camellia_128_ofb

```scheme def
(def-C-lambda EVP_camellia_128_ofb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-128-OFB.

#### EVP_camellia_192_cbc

```scheme def
(def-C-lambda EVP_camellia_192_cbc () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-192-CBC.

#### EVP_camellia_192_cfb

```scheme def
(def-C-lambda EVP_camellia_192_cfb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-192-CFB.

#### EVP_camellia_192_ecb

```scheme def
(def-C-lambda EVP_camellia_192_ecb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-192-ECB.

#### EVP_camellia_192_ofb

```scheme def
(def-C-lambda EVP_camellia_192_ofb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-192-OFB.

#### EVP_camellia_256_cbc

```scheme def
(def-C-lambda EVP_camellia_256_cbc () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-256-CBC.

#### EVP_camellia_256_cfb

```scheme def
(def-C-lambda EVP_camellia_256_cfb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-256-CFB.

#### EVP_camellia_256_ecb

```scheme def
(def-C-lambda EVP_camellia_256_ecb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-256-ECB.

#### EVP_camellia_256_ofb

```scheme def
(def-C-lambda EVP_camellia_256_ofb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-256-OFB.

#### EVP_cast5_cbc

```scheme def
(def-C-lambda EVP_cast5_cbc () EVP_CIPHER*)
```

Return the cipher descriptor for CAST5-CBC.

#### EVP_cast5_cfb

```scheme def
(def-C-lambda EVP_cast5_cfb () EVP_CIPHER*)
```

Return the cipher descriptor for CAST5-CFB.

#### EVP_cast5_ecb

```scheme def
(def-C-lambda EVP_cast5_ecb () EVP_CIPHER*)
```

Return the cipher descriptor for CAST5-ECB.

#### EVP_cast5_ofb

```scheme def
(def-C-lambda EVP_cast5_ofb () EVP_CIPHER*)
```

Return the cipher descriptor for CAST5-OFB.

#### EVP_CIPHER?

```scheme def
(EVP_CIPHER? value)
```

Test whether the value represents a cipher algorithm.

#### EVP_CIPHER_block_size

```scheme def
(def-C-lambda EVP_CIPHER_block_size (EVP_CIPHER*) int)
```

Return the block size in bytes for the algorithm descriptor.

#### EVP_CIPHER_CTX?

```scheme def
(EVP_CIPHER_CTX? value)
```

Test whether the value represents a cipher context.

#### EVP_CIPHER_CTX_block_size

```scheme def
(def-C-lambda EVP_CIPHER_CTX_block_size (EVP_CIPHER_CTX*) int)
```

Return the block size in bytes for the current context.

#### EVP_CIPHER_CTX_cipher

```scheme def
(def-C-lambda EVP_CIPHER_CTX_cipher (EVP_CIPHER_CTX*) EVP_CIPHER*)
```

Return the cipher selected for this context.

#### EVP_CIPHER_CTX_copy

```scheme def
(def-C-lambda EVP_CIPHER_CTX_copy (EVP_CIPHER_CTX* EVP_CIPHER_CTX*) int)
```

Copy the state of the second cipher context into the first.

#### EVP_CIPHER_CTX_create

```scheme def
(def-C-lambda EVP_CIPHER_CTX_create () EVP_CIPHER_CTX*)
```

Allocate a fresh cipher context for subsequent initialization.

#### EVP_CIPHER_CTX_iv_length

```scheme def
(def-C-lambda EVP_CIPHER_CTX_iv_length (EVP_CIPHER_CTX*) int)
```

Return the initialization vector length in bytes for the current context.

#### EVP_CIPHER_CTX_key_length

```scheme def
(def-C-lambda EVP_CIPHER_CTX_key_length (EVP_CIPHER_CTX*) int)
```

Return the key length in bytes for the current context.

#### EVP_CIPHER_CTX_nid

```scheme def
(def-C-lambda EVP_CIPHER_CTX_nid (EVP_CIPHER_CTX*) int)
```

Return the numeric algorithm identifier for the current context.

#### EVP_CIPHER_iv_length

```scheme def
(def-C-lambda EVP_CIPHER_iv_length (EVP_CIPHER*) int)
```

Return the initialization vector length in bytes for the algorithm descriptor.

#### EVP_CIPHER_key_length

```scheme def
(def-C-lambda EVP_CIPHER_key_length (EVP_CIPHER*) int)
```

Return the key length in bytes for the algorithm descriptor.

#### EVP_CIPHER_name

```scheme def
(def-C-lambda EVP_CIPHER_name (EVP_CIPHER*) char-string)
```

Return the name associated with the cipher descriptor.

#### EVP_CIPHER_nid

```scheme def
(def-C-lambda EVP_CIPHER_nid (EVP_CIPHER*) int)
```

Return the numeric algorithm identifier for the algorithm descriptor.

#### EVP_DecryptFinal

```scheme def
(def-C-lambda EVP_DecryptFinal (EVP_CIPHER_CTX* scheme-object int) int)
```

Finish decryption and write any remaining bytes at the given output offset.

#### EVP_DecryptInit

```scheme def
(def-C-lambda EVP_DecryptInit (EVP_CIPHER_CTX* EVP_CIPHER* scheme-object scheme-object) int)
```

Initialize the context for decryption with the cipher, key and initialization
vector.

#### EVP_DecryptUpdate

```scheme def
(def-C-lambda EVP_DecryptUpdate (EVP_CIPHER_CTX* scheme-object int scheme-object int int) int)
```

Decrypt the selected input range into the destination starting at the supplied
offset.

#### EVP_DigestFinal

```scheme def
(def-C-lambda EVP_DigestFinal (EVP_MD_CTX* scheme-object) int)
```

Finish the digest calculation and write the result into the output buffer.

#### EVP_DigestInit

```scheme def
(def-C-lambda EVP_DigestInit (EVP_MD_CTX* EVP_MD*) int)
```

Initialize the context with the selected digest algorithm.

#### EVP_DigestSign

```scheme def
(def-C-lambda EVP_DigestSign (EVP_MD_CTX* scheme-object scheme-object) int)
```

Sign the supplied message using the initialized context and fill the signature
buffer.

#### EVP_DigestSignInit

```scheme def
(def-C-lambda EVP_DigestSignInit (EVP_MD_CTX* EVP_PKEY*) int)
```

Prepare the digest context for signing with the given key.

#### EVP_DigestSignRange

```scheme def
(def-C-lambda EVP_DigestSignRange (EVP_MD_CTX* scheme-object scheme-object unsigned-long unsigned-long) int)
```

Sign only the selected message range, writing the signature to the output buffer.

#### EVP_DigestUpdate

```scheme def
(def-C-lambda EVP_DigestUpdate (EVP_MD_CTX* scheme-object int int) int)
```

Add the selected input bytes to the running digest.

#### EVP_DigestVerify

```scheme def
(def-C-lambda EVP_DigestVerify (EVP_MD_CTX* scheme-object scheme-object) int)
```

Check the signature against the supplied message and return the backend status.

#### EVP_DigestVerifyInit

```scheme def
(def-C-lambda EVP_DigestVerifyInit (EVP_MD_CTX* EVP_PKEY*) int)
```

Prepare the context for signature verification with the supplied key.

#### EVP_DigestVerifyRange

```scheme def
(def-C-lambda EVP_DigestVerifyRange (EVP_MD_CTX* scheme-object unsigned-long unsigned-long scheme-object unsigned-long unsigned-long) int)
```

Check the signature against only the selected range of the message.

#### EVP_EncryptFinal

```scheme def
(def-C-lambda EVP_EncryptFinal (EVP_CIPHER_CTX* scheme-object int) int)
```

Finish encryption and write any remaining bytes at the given output offset.

#### EVP_EncryptInit

```scheme def
(def-C-lambda EVP_EncryptInit (EVP_CIPHER_CTX* EVP_CIPHER* scheme-object scheme-object) int)
```

Initialize the context for encryption with the cipher, key and initialization
vector.

#### EVP_EncryptUpdate

```scheme def
(def-C-lambda EVP_EncryptUpdate (EVP_CIPHER_CTX* scheme-object int scheme-object int int) int)
```

Encrypt the selected input range into the destination starting at the supplied
offset.

#### EVP_get_cipherbyname

```scheme def
(def-C-lambda EVP_get_cipherbyname (char-string) EVP_CIPHER*)
```

Look up a cipher descriptor by name.

#### EVP_get_cipherbynid

```scheme def
(def-C-lambda EVP_get_cipherbynid (int) EVP_CIPHER*)
```

Look up a cipher descriptor by numeric identifier.

#### EVP_get_digestbyname

```scheme def
(def-C-lambda EVP_get_digestbyname (char-string) EVP_MD*)
```

Look up a digest descriptor by name.

#### EVP_get_digestbynid

```scheme def
(def-C-lambda EVP_get_digestbynid (int) EVP_MD*)
```

Look up a digest descriptor by numeric identifier.

#### EVP_keccak256

```scheme def
(EVP_keccak256)
```

Return `#f`. The backend currently provides no Keccak-256 descriptor through this
binding.

#### EVP_md5

```scheme def
(EVP_md5)
```

Return the digest descriptor for MD5.

#### EVP_MD?

```scheme def
(EVP_MD? value)
```

Test whether the value represents a digest algorithm.

#### EVP_MD_block_size

```scheme def
(def-C-lambda EVP_MD_block_size (EVP_MD*) int)
```

Return the block size in bytes for the algorithm descriptor.

#### EVP_MD_CTX?

```scheme def
(EVP_MD_CTX? value)
```

Test whether the value represents a digest context.

#### EVP_MD_CTX_block_size

```scheme def
(def-C-lambda EVP_MD_CTX_block_size (EVP_MD_CTX*) int)
```

Return the block size in bytes for the current context.

#### EVP_MD_CTX_copy

```scheme def
(def-C-lambda EVP_MD_CTX_copy (EVP_MD_CTX* EVP_MD_CTX*) int)
```

Copy the current digest state from the second context into the first.

#### EVP_MD_CTX_md

```scheme def
(def-C-lambda EVP_MD_CTX_md (EVP_MD_CTX*) EVP_MD*)
```

Return the digest algorithm associated with this context.

#### EVP_MD_CTX_new

```scheme def
(def-C-lambda EVP_MD_CTX_new () EVP_MD_CTX*)
```

Allocate a fresh digest context for subsequent initialization.

#### EVP_MD_CTX_set_pkey_ctx

```scheme def
(def-C-lambda EVP_MD_CTX_set_pkey_ctx (EVP_MD_CTX* EVP_PKEY_CTX*) void)
```

Associate a public-key operation context with this digest context.

#### EVP_MD_CTX_size

```scheme def
(def-C-lambda EVP_MD_CTX_size (EVP_MD_CTX*) int)
```

Return the digest output size in bytes for the current context.

#### EVP_MD_CTX_type

```scheme def
(def-C-lambda EVP_MD_CTX_type (EVP_MD_CTX*) int)
```

Return the numeric identifier of the digest in use.

#### EVP_MD_name

```scheme def
(def-C-lambda EVP_MD_name (EVP_MD*) char-string)
```

Return the name associated with this digest descriptor.

#### EVP_MD_pkey_type

```scheme def
(def-C-lambda EVP_MD_pkey_type (EVP_MD*) int)
```

Return the identifier for the public-key signature algorithm associated with the
digest.

#### EVP_MD_size

```scheme def
(def-C-lambda EVP_MD_size (EVP_MD*) int)
```

Return the digest output size in bytes for the algorithm descriptor.

#### EVP_MD_type

```scheme def
(def-C-lambda EVP_MD_type (EVP_MD*) int)
```

Return the numeric identifier of the digest algorithm.

#### EVP_PKEY?

```scheme def
(EVP_PKEY? value)
```

Test whether the value represents a public-key object.

#### EVP_PKEY_CTX?

```scheme def
(EVP_PKEY_CTX? value)
```

Test whether the value represents a public-key operation context.

#### EVP_PKEY_CTX_dup

```scheme def
(def-C-lambda EVP_PKEY_CTX_dup (EVP_PKEY_CTX*) EVP_PKEY_CTX*)
```

Duplicate a public-key context with its current settings.

#### EVP_PKEY_CTX_new

```scheme def
(def-C-lambda EVP_PKEY_CTX_new (EVP_PKEY* ENGINE*) EVP_PKEY_CTX*)
```

Create a public-key operation context for an existing key.

#### EVP_PKEY_CTX_new_id

```scheme def
(def-C-lambda EVP_PKEY_CTX_new_id (int ENGINE*) EVP_PKEY_CTX*)
```

Create a public-key operation context for a numeric algorithm identifier.

#### EVP_PKEY_CTX_set1_pbe_pass

```scheme def
(def-C-lambda EVP_PKEY_CTX_set1_pbe_pass (EVP_PKEY_CTX* scheme-object) int)
```

Copy the password bytes into the derivation context.

#### EVP_PKEY_CTX_set1_scrypt_salt

```scheme def
(def-C-lambda EVP_PKEY_CTX_set1_scrypt_salt (EVP_PKEY_CTX* scheme-object) int)
```

Copy the salt bytes into the scrypt context.

#### EVP_PKEY_CTX_set_scrypt_maxmem_bytes

```scheme def
(def-C-lambda EVP_PKEY_CTX_set_scrypt_maxmem_bytes (EVP_PKEY_CTX* unsigned-int64) int)
```

Set the scrypt memory limit in bytes for this context.

#### EVP_PKEY_CTX_set_scrypt_N

```scheme def
(def-C-lambda EVP_PKEY_CTX_set_scrypt_N (EVP_PKEY_CTX* unsigned-int64) int)
```

Set the scrypt cost parameter `N` on this context.

#### EVP_PKEY_CTX_set_scrypt_p

```scheme def
(def-C-lambda EVP_PKEY_CTX_set_scrypt_p (EVP_PKEY_CTX* unsigned-int64) int)
```

Set the scrypt parallelization parameter `p`.

#### EVP_PKEY_CTX_set_scrypt_r

```scheme def
(def-C-lambda EVP_PKEY_CTX_set_scrypt_r (EVP_PKEY_CTX* unsigned-int64) int)
```

Set the scrypt block size parameter `r`.

#### EVP_PKEY_derive

```scheme def
(def-C-lambda EVP_PKEY_derive (EVP_PKEY_CTX* scheme-object) int)
```

Run the configured derivation and place the resulting bytes in the destination.

#### EVP_PKEY_derive_init

```scheme def
(def-C-lambda EVP_PKEY_derive_init (EVP_PKEY_CTX*) int)
```

Initialize the public-key context for key derivation.

#### EVP_PKEY_get_raw_private_key

```scheme def
(def-C-lambda EVP_PKEY_get_raw_private_key (EVP_PKEY* scheme-object) int)
```

Export the raw private key into the supplied buffer or query its size with `#f`.

#### EVP_PKEY_get_raw_public_key

```scheme def
(def-C-lambda EVP_PKEY_get_raw_public_key (EVP_PKEY* scheme-object) int)
```

Export the raw public key into the supplied buffer or query its size with `#f`.

#### EVP_PKEY_keygen

```scheme def
(def-C-lambda EVP_PKEY_keygen (EVP_PKEY_CTX*) EVP_PKEY*)
```

Generate and return a key using the initialized context.

#### EVP_PKEY_keygen_init

```scheme def
(def-C-lambda EVP_PKEY_keygen_init (EVP_PKEY_CTX*) int)
```

Prepare the context for key generation.

#### EVP_PKEY_new_raw_private_key

```scheme def
(def-C-lambda EVP_PKEY_new_raw_private_key (int ENGINE* scheme-object) EVP_PKEY*)
```

Create a key handle from raw private key bytes for the named algorithm identifier.

#### EVP_PKEY_new_raw_public_key

```scheme def
(def-C-lambda EVP_PKEY_new_raw_public_key (int ENGINE* scheme-object) EVP_PKEY*)
```

Create a key handle from raw public key bytes for the named algorithm identifier.

#### EVP_PKEY_type

```scheme def
(def-C-lambda EVP_PKEY_type (EVP_PKEY*) int)
```

Return the base algorithm identifier for the key.

#### EVP_rc4

```scheme def
(def-C-lambda EVP_rc4 () EVP_CIPHER*)
```

Return the cipher descriptor for RC4.

#### EVP_ripemd160

```scheme def
(EVP_ripemd160)
```

Return the digest descriptor for RIPEMD160 when available in this build.

#### EVP_sha1

```scheme def
(def-C-lambda EVP_sha1 () EVP_MD*)
```

Return the digest descriptor for SHA1.

#### EVP_sha224

```scheme def
(def-C-lambda EVP_sha224 () EVP_MD*)
```

Return the digest descriptor for SHA224.

#### EVP_sha256

```scheme def
(def-C-lambda EVP_sha256 () EVP_MD*)
```

Return the digest descriptor for SHA256.

#### EVP_sha384

```scheme def
(def-C-lambda EVP_sha384 () EVP_MD*)
```

Return the digest descriptor for SHA384.

#### EVP_sha3_224

```scheme def
(def-C-lambda EVP_sha3_224 () EVP_MD*)
```

Return the digest descriptor for SHA3-224.

#### EVP_sha3_256

```scheme def
(def-C-lambda EVP_sha3_256 () EVP_MD*)
```

Return the digest descriptor for SHA3-256.

#### EVP_sha3_384

```scheme def
(def-C-lambda EVP_sha3_384 () EVP_MD*)
```

Return the digest descriptor for SHA3-384.

#### EVP_sha3_512

```scheme def
(def-C-lambda EVP_sha3_512 () EVP_MD*)
```

Return the digest descriptor for SHA3-512.

#### EVP_sha512

```scheme def
(def-C-lambda EVP_sha512 () EVP_MD*)
```

Return the digest descriptor for SHA512.

#### EVP_shake128

```scheme def
(def-C-lambda EVP_shake128 () EVP_MD*)
```

Return the digest descriptor for SHAKE128.

#### EVP_shake256

```scheme def
(def-C-lambda EVP_shake256 () EVP_MD*)
```

Return the digest descriptor for SHAKE256.

#### EVP_whirlpool

```scheme def
(EVP_whirlpool)
```

Return the digest descriptor for WHIRLPOOL when available in this build.

#### HMAC

```scheme def
(def-C-lambda HMAC (EVP_MD* scheme-object scheme-object int int scheme-object) int)
```

Compute the message authentication code for the specified input range and place it
in the output buffer.

#### HMAC_CTX?

```scheme def
(HMAC_CTX? value)
```

Test whether the value represents an incremental HMAC context.

#### HMAC_CTX_new

```scheme def
(def-C-lambda HMAC_CTX_new () HMAC_CTX*)
```

Allocate a context for computing a message authentication code incrementally.

#### HMAC_Final

```scheme def
(def-C-lambda HMAC_Final (HMAC_CTX* scheme-object) int)
```

Finish the current computation and store the authentication code in the output
buffer.

#### HMAC_Init

```scheme def
(def-C-lambda HMAC_Init (HMAC_CTX* scheme-object EVP_MD*) int)
```

Initialize a context with the key and digest algorithm.

#### HMAC_Update

```scheme def
(def-C-lambda HMAC_Update (HMAC_CTX* scheme-object int int) int)
```

Add the selected input bytes to the current computation.

#### OPENSSL_cleanse

```scheme def
(def-C-lambda OPENSSL_cleanse (scheme-object) void)
```

Overwrite the contents of the supplied byte vector in place.

#### RAND_bytes

```scheme def
(def-C-lambda RAND_bytes (scheme-object) int)
```

Fill the destination with random bytes and return the generator status.

#### RAND_priv_bytes

```scheme def
(def-C-lambda RAND_priv_bytes (scheme-object unsigned-int) int)
```

Fill the destination using the backend's private random byte generator and return
its status.

#### scrypt_job?

```scheme def
(scrypt_job? value)
```

Recognize the foreign pointer returned by [scrypt_start](#scrypt_start).

#### scrypt_job_error

```scheme def
(def-C-lambda scrypt_job_error (scrypt_job*) unsigned-long)
```

Read the saved libcrypto error code after a job fails.

#### scrypt_job_output

```scheme def
(def-C-lambda scrypt_job_output (scrypt_job* scheme-object) scheme-object)
```

After success, pass a byte vector of the requested output size. The call
copies the result, clears the native output buffer and returns the byte count.

#### scrypt_job_state

```scheme def
(def-C-lambda scrypt_job_state (scrypt_job*) int)
```

Return `0` while pending, `1` on success or `-1` on failure.

#### scrypt_pool_inherited?

```scheme def
(def-C-lambda scrypt_pool_inherited? () bool)
```

Return true if the pool belongs to the parent process after a fork.

#### scrypt_start

```scheme def
(def-C-lambda scrypt_start (scheme-object scheme-object unsigned-long unsigned-int64 unsigned-int64
                            unsigned-int64 unsigned-int64 int int)
  scrypt_job*)
```

The arguments are the passphrase and salt byte vectors, output size, `N`,
`r`, `p`, memory limit, notification file descriptor and worker count.
On success the worker owns the descriptor and closes it after signaling
completion. On failure the caller retains it. Use [scrypt](kdf.md#scrypt)
to manage the pipe, wait for the worker and release the job.

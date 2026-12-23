;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; The parts of libcrypto that this package uses, for JavaScript, with the same names.
;;; They are synchronous, unlike those that browsers have. In C this module is empty.
(export #t)

(cond-expand
  (,(compilation-target? C))
  (,(compilation-target? js)
   (import ../error)

   (def libcrypto (include-js "evp.js"))

   ;; like std/ffi, which only exists in C
   (deferror-class AllocationError () foreign-allocation-error?)
   (defraise/context (raise-allocation-error where irritants ...)
     (AllocationError "foreign memory allocation failure" irritants: [irritants ...]))
   (defrule (check-pointer where expr)
     (let (ptr expr)
       (if ptr
         (:- ptr :foreign)
         (raise-allocation-error where 'expr))))

   ;; there are no error codes
   (def (ERR_get_error) 0)
   (def (ERR_reason_error_string errno) #f)
   (def (ERR_lib_error_string errno) #f)
   (def (ERR_func_error_string errno) #f)

   (def (EVP_MD? obj)
     (##inline-host-expression
      "@host2scm@(@1@ instanceof @Foreign@ && @foreign2host@(@1@)?.compress !== undefined)"
      obj))

   (defrules defdigests ()
     ((_ (proc name) ...)
      (begin
        (def proc
          (let (md (##inline-host-expression
                    "@host2foreign@(@foreign2host@(@1@).digests[@scm2host@(@2@)])"
                    libcrypto name))
            (lambda () md)))
        ...)))
   (defdigests
     (EVP_md5 "md5")
     (EVP_sha1 "sha1")
     (EVP_sha224 "sha224")
     (EVP_sha256 "sha256")
     (EVP_sha384 "sha384")
     (EVP_sha512 "sha512")
     (EVP_ripemd160 "ripemd160")
     (EVP_blake2s256 "blake2s256")
     (EVP_blake2b512 "blake2b512")
     (EVP_sha3_224 "sha3_224")
     (EVP_sha3_256 "sha3_256")
     (EVP_sha3_384 "sha3_384")
     (EVP_sha3_512 "sha3_512")
     (EVP_shake128 "shake128")
     (EVP_shake256 "shake256"))
   (def (EVP_whirlpool) #f)
   (def (EVP_keccak256) #f)

   (def (EVP_MD_size md)
     (##inline-host-expression "@host2scm@(@foreign2host@(@1@).size)" md))
   (def (EVP_MD_block_size md)
     (##inline-host-expression "@host2scm@(@foreign2host@(@1@).block)" md))
   (def (EVP_MD_name md)
     (##inline-host-expression "@host2scm@(@foreign2host@(@1@).name)" md))
   ;; every digest here is implemented; whirlpool and keccak256 have no descriptor
   (def (EVP_MD_usable md) #t)
   (def (EVP_MD_xof md)
     (##inline-host-expression "@host2scm@(!!@foreign2host@(@1@).xof)" md))

   ;; The rest returns 1, or 0 for an error.
   (def (EVP_MD_CTX_new)
     (##inline-host-expression "@host2foreign@({})"))
   (def (EVP_MD_CTX_size ctx)
     (##inline-host-expression "@host2scm@(@foreign2host@(@1@).md.size)" ctx))
   (def (EVP_DigestInit ctx md)
     (##inline-host-expression
      "(@foreign2host@(@1@).init(@foreign2host@(@2@), @foreign2host@(@3@)), @host2scm@(1))"
      libcrypto ctx md))
   (def (EVP_DigestUpdate ctx bytes start end)
     (##inline-host-expression
      "(@foreign2host@(@1@).update(@foreign2host@(@2@), @3@.@elems@, @scm2host@(@4@), @scm2host@(@5@)), @host2scm@(1))"
      libcrypto ctx bytes start end))
   (def (EVP_DigestFinal ctx bytes)
     (##inline-host-expression
      "(@3@.@elems@.set(@foreign2host@(@1@).final(@foreign2host@(@2@))), @host2scm@(1))"
      libcrypto ctx bytes))
   ;; as many bytes as the vector has
   (def (EVP_DigestFinalXOF ctx bytes)
     (##inline-host-expression
      "(@3@.@elems@.set(@foreign2host@(@1@).finalXOF(@foreign2host@(@2@), @3@.@elems@.length)), @host2scm@(1))"
      libcrypto ctx bytes))
   (def (EVP_MD_CTX_copy to from)
     (##inline-host-expression
      "(@foreign2host@(@1@).copy(@foreign2host@(@2@), @foreign2host@(@3@)), @host2scm@(1))"
      libcrypto to from))
   (def (HMAC md key bytes start end digest)
     (##inline-host-expression
      "(@7@.@elems@.set(@foreign2host@(@1@).hmac(@foreign2host@(@2@), @3@.@elems@, @4@.@elems@, @scm2host@(@5@), @scm2host@(@6@))), @host2scm@(1))"
      libcrypto md key bytes start end digest))
   (def (SCRYPT pass salt output N r p maxmem)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).scrypt(@2@.@elems@, @3@.@elems@, @4@.@elems@, @scm2host@(@5@), @scm2host@(@6@), @scm2host@(@7@), Number(@scm2host@(@8@))) ? 1 : 0)"
      libcrypto pass salt output N r p maxmem))

   (def (OPENSSL_cleanse bytes)
     (u8vector-fill! bytes 0))
   ;; => 0 when they are the same; where they differ doesn't change the time
   (def (CRYPTO_memcmp a b)
     (##inline-host-expression
      "((a, b) => @host2scm@(a.length === b.length ? a.reduce((r, x, i) => r | x ^ b[i], 0) : 1))(@1@.@elems@, @2@.@elems@)"
      a b))

   ;; Keys: only Ed25519
   (def ed25519
     (##inline-host-expression
      "@host2foreign@(@foreign2host@(@1@)(@foreign2host@(@2@)))"
      (include-js "ed25519.js") libcrypto))
   (def EVP_PKEY_ED25519 1087)

   (def (EVP_PKEY_CTX_new_id type engine)
     (and (eqv? type EVP_PKEY_ED25519)
          (##inline-host-expression "@host2foreign@({})")))
   (def (EVP_PKEY_keygen_init ctx) 1)
   (def (EVP_PKEY_keygen ctx)
     (##inline-host-expression
      "@host2foreign@(@foreign2host@(@1@).generate())" ed25519))
   ;; => #f when the type or the size is wrong
   (def (EVP_PKEY_new_raw_private_key type engine bytes)
     (and (eqv? type EVP_PKEY_ED25519)
          (fx= (u8vector-length bytes) 32)
          (##inline-host-expression
           "@host2foreign@(@foreign2host@(@1@).privateKey(@2@.@elems@))" ed25519 bytes)))
   (def (EVP_PKEY_new_raw_public_key type engine bytes)
     (and (eqv? type EVP_PKEY_ED25519)
          (fx= (u8vector-length bytes) 32)
          (##inline-host-expression
           "@host2foreign@(@foreign2host@(@1@).publicKey(@2@.@elems@))" ed25519 bytes)))
   ;; These return the size, or 0 for an error. The bytes can be #f.
   (def (EVP_PKEY_get_raw_private_key key bytes)
     (##inline-host-expression
      "((key, bytes) => @host2scm@(!key || bytes && bytes.length < 32 ? 0 : (bytes && bytes.set(key), 32)))(@foreign2host@(@1@).secret, @2@ && (@2@).@elems@)"
      key bytes))
   (def (EVP_PKEY_get_raw_public_key key bytes)
     (##inline-host-expression
      "((key, bytes) => @host2scm@(!key || bytes && bytes.length < 32 ? 0 : (bytes && bytes.set(key), 32)))(@foreign2host@(@1@).public, @2@ && (@2@).@elems@)"
      key bytes))
   ;; => 0 for a type that isn't here
   (def (EVP_PKEY_type key)
     (if (fx= (EVP_PKEY_get_raw_public_key key #f) 32) EVP_PKEY_ED25519 0))
   (def (EVP_DigestSignInit ctx key)
     (##inline-host-expression
      "((ctx, key) => (ctx.key = key, @host2scm@(key.secret ? 1 : 0)))(@foreign2host@(@1@), @foreign2host@(@2@))"
      ctx key))
   (def (EVP_DigestVerifyInit ctx key)
     (##inline-host-expression
      "(@foreign2host@(@1@).key = @foreign2host@(@2@), @host2scm@(1))" ctx key))
   ;; => the size of the signature, or 0 for an error
   (def (EVP_DigestSign ctx signature bytes)
     (if (fx< (u8vector-length signature) 64)
       0
       (##inline-host-expression
        "(@3@.@elems@.set(@foreign2host@(@1@).sign(@foreign2host@(@2@).key, @4@.@elems@)), @host2scm@(64))"
        ed25519 ctx signature bytes)))
   (def (EVP_DigestVerify ctx signature bytes)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).verify(@foreign2host@(@2@).key, @4@.@elems@, @3@.@elems@) ? 1 : 0)"
      ed25519 ctx signature bytes))
   ;; the same, for bytes[start, end): => the size of the signature, or 0 for an error
   (def (EVP_DigestSignRange ctx signature bytes start end)
     (if (or (fx< (u8vector-length signature) 64)
             (fx> start end) (fx> end (u8vector-length bytes)))
       0
       (##inline-host-expression
        "(@3@.@elems@.set(@foreign2host@(@1@).sign(@foreign2host@(@2@).key, @4@.@elems@.subarray(@scm2host@(@5@), @scm2host@(@6@)))), @host2scm@(64))"
        ed25519 ctx signature bytes start end)))
   ;; signature[sig-start, sig-end) for bytes[start, end): => 1, 0, or -1 for bad bounds
   (def (EVP_DigestVerifyRange ctx signature sig-start sig-end bytes start end)
     (if (or (fx> start end) (fx> end (u8vector-length bytes))
             (fx> sig-start sig-end) (fx> sig-end (u8vector-length signature)))
       -1
       (##inline-host-expression
        "@host2scm@(@foreign2host@(@1@).verify(@foreign2host@(@2@).key, @5@.@elems@.subarray(@scm2host@(@6@), @scm2host@(@7@)), @3@.@elems@.subarray(@scm2host@(@4@), @scm2host@(@8@))) ? 1 : 0)"
        ed25519 ctx signature sig-start bytes start end sig-end)))

   ;; Ciphers: AES without the modes that authenticate, whose tags crypto/cipher can't get
   (def aes (include-js "aes.js"))

   (def (EVP_CIPHER? obj)
     (##inline-host-expression
      "@host2scm@(@1@ instanceof @Foreign@ && @foreign2host@(@1@)?.mode !== undefined)" obj))

   (defrules defciphers ()
     ((_ (proc name) ...)
      (begin
        (def proc
          (let (type (##inline-host-expression
                      "@host2foreign@(@foreign2host@(@1@).ciphers[@scm2host@(@2@)])" aes name))
            (lambda () type)))
        ...)))
   (defciphers
     (EVP_aes_128_ecb "aes_128_ecb")
     (EVP_aes_128_cbc "aes_128_cbc")
     (EVP_aes_128_cfb "aes_128_cfb")
     (EVP_aes_128_ofb "aes_128_ofb")
     (EVP_aes_128_ctr "aes_128_ctr")
     (EVP_aes_192_ecb "aes_192_ecb")
     (EVP_aes_192_cbc "aes_192_cbc")
     (EVP_aes_192_cfb "aes_192_cfb")
     (EVP_aes_192_ofb "aes_192_ofb")
     (EVP_aes_192_ctr "aes_192_ctr")
     (EVP_aes_256_ecb "aes_256_ecb")
     (EVP_aes_256_cbc "aes_256_cbc")
     (EVP_aes_256_cfb "aes_256_cfb")
     (EVP_aes_256_ofb "aes_256_ofb")
     (EVP_aes_256_ctr "aes_256_ctr"))

   (def (EVP_CIPHER_name type)
     (##inline-host-expression "@host2scm@(@foreign2host@(@1@).name)" type))
   (def (EVP_CIPHER_block_size type)
     (##inline-host-expression "@host2scm@(@foreign2host@(@1@).block)" type))
   (def (EVP_CIPHER_key_length type)
     (##inline-host-expression "@host2scm@(@foreign2host@(@1@).key)" type))
   (def (EVP_CIPHER_iv_length type)
     (##inline-host-expression "@host2scm@(@foreign2host@(@1@).iv)" type))

   (def (EVP_CIPHER_CTX_create)
     (##inline-host-expression "@host2foreign@({})"))
   (def (EVP_CIPHER_CTX_copy to from)
     (##inline-host-expression
      "(@foreign2host@(@1@).copy(@foreign2host@(@2@), @foreign2host@(@3@)), @host2scm@(1))"
      aes to from))
   (def (EVP_EncryptInit ctx type key iv)
     (##inline-host-expression
      "(@foreign2host@(@1@).init(@foreign2host@(@2@), @foreign2host@(@3@), @4@.@elems@, @5@.@elems@, true), @host2scm@(1))"
      aes ctx type key iv))
   (def (EVP_DecryptInit ctx type key iv)
     (##inline-host-expression
      "(@foreign2host@(@1@).init(@foreign2host@(@2@), @foreign2host@(@3@), @4@.@elems@, @5@.@elems@, false), @host2scm@(1))"
      aes ctx type key iv))
   ;; These return the number of bytes that they wrote, or -1 for an error.
   (def (EVP_EncryptUpdate ctx out out-start in start end)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).update(@foreign2host@(@2@), @3@.@elems@, @scm2host@(@4@), @5@.@elems@, @scm2host@(@6@), @scm2host@(@7@)))"
      aes ctx out out-start in start end))
   (def EVP_DecryptUpdate EVP_EncryptUpdate)
   (def (EVP_EncryptFinal ctx out start)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).final(@foreign2host@(@2@), @3@.@elems@, @scm2host@(@4@)))"
      aes ctx out start))
   (def EVP_DecryptFinal EVP_EncryptFinal)))

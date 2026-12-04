;;; -*- Gerbil -*-
;;; © vyzo
;;; libcrypto FFI
(import :std/ffi)
(export #t)

(C-ffi-macrology)
(C-include "<limits.h>"
           "<stdint.h>"
           "<pthread.h>"
           "<openssl/crypto.h>"
           "<openssl/core_names.h>"
           "<openssl/kdf.h>"
           "<openssl/evp.h>"
           "<openssl/err.h>"
           "<openssl/dh.h>"
           "<openssl/bn.h>"
           "<openssl/hmac.h>"
           "<openssl/rand.h>")
(C-declare #<<END-C
#if (OPENSSL_VERSION_MAJOR < 3)
#  error "OpenSSL v3 required"
#endif

#if defined (LIBRESSL_VERSION_NUMBER) && (LIBRESSL_VERSION_NUMBER < 0x3070000fL)
#  error "LibreSSL v3.7.0 or later required"
#endif

/* OpenSSL 3 SMP initialization & provider-bound EVP handle cache.
 *
 * Legacy OpenSSL getters (e.g. EVP_sha256(), EVP_aes_256_cbc()) return
 * provider-less descriptors (`prov == NULL`), forcing OpenSSL 3 to run an
 * implicit `evp_generic_fetch()` under global `ossl_namemap` read/write locks
 * on every Digest/Cipher/HMAC init — causing cold-start multi-core deadlocks
 * and negative SMP throughput scaling. Explicitly initializing OpenSSL and
 * caching `EVP_MD_fetch()` / `EVP_CIPHER_fetch()` handles once under
 * `pthread_once` eliminates global namemap lock contention across all cores. */
static pthread_once_t ffi_libcrypto_once = PTHREAD_ONCE_INIT;

/* Process-wide OpenSSL 3 DRBG serialization mutex (also shared with libssl).
 * OpenSSL 3.x chained per-thread DRBGs can deadlock on writer-preferring
 * pthread_rwlock implementations (such as Darwin/macOS) when one OS thread
 * instantiates a per-thread DRBG (acquiring a write lock on the primary DRBG)
 * while another reseeds via get_parent_strength -> drbg_ctr_get_ctx_params
 * (taking a nested read lock on the same primary DRBG). Serializing explicit
 * and implicit DRBG entry points across VPs eliminates this deadlock. */
static pthread_mutex_t ffi_rand_mutex = PTHREAD_MUTEX_INITIALIZER;

#if !defined (LIBRESSL_VERSION_NUMBER) && (OPENSSL_VERSION_MAJOR >= 3)
static EVP_MAC *ffi_hmac_mac = NULL;
static EVP_MAC_CTX *ffi_make_hmac_tmpl (const char *digest_name)
{
  if (!ffi_hmac_mac || !digest_name) return NULL;
  EVP_MAC_CTX *ctx = EVP_MAC_CTX_new (ffi_hmac_mac);
  if (!ctx) return NULL;
  OSSL_PARAM params[2];
  params[0] = OSSL_PARAM_construct_utf8_string (OSSL_MAC_PARAM_DIGEST, (char *)digest_name, 0);
  params[1] = OSSL_PARAM_construct_end ();
  if (EVP_MAC_CTX_set_params (ctx, params) != 1) {
    EVP_MAC_CTX_free (ctx);
    ERR_clear_error ();
    return NULL;
  }
  return ctx;
}
#endif

static EVP_MD *ffi_fetch_md (const char *name, const EVP_MD *legacy)
{
#if !defined (LIBRESSL_VERSION_NUMBER) && (OPENSSL_VERSION_MAJOR >= 3)
  EVP_MD *fetched = EVP_MD_fetch (NULL, name, NULL);
  if (fetched) {
    if (EVP_MD_size (fetched) > 0) {
      return fetched;
    }
    /* Keep fixed-size legacy descriptor for XOF digests (e.g. SHAKE) whose
     * fetched EVP_MD_get_size() reports 0. */
    EVP_MD_free (fetched);
  } else {
    ERR_clear_error ();
  }
#else
  (void)name;
#endif
  return (EVP_MD *)legacy;
}

static EVP_CIPHER *ffi_fetch_cipher (const char *name, const EVP_CIPHER *legacy)
{
#if !defined (LIBRESSL_VERSION_NUMBER) && (OPENSSL_VERSION_MAJOR >= 3)
  EVP_CIPHER *fetched = EVP_CIPHER_fetch (NULL, name, NULL);
  if (fetched) {
    return fetched;
  }
  ERR_clear_error ();
#else
  (void)name;
#endif
  return (EVP_CIPHER *)legacy;
}

static struct {
  EVP_MD *md5;
  EVP_MD *sha1;
  EVP_MD *sha224;
  EVP_MD *sha256;
  EVP_MD *sha384;
  EVP_MD *sha512;
  EVP_MD *ripemd160;
  EVP_MD *whirlpool;
  EVP_MD *blake2b512;
  EVP_MD *blake2s256;
  EVP_MD *sha3_224;
  EVP_MD *sha3_256;
  EVP_MD *sha3_384;
  EVP_MD *sha3_512;
  EVP_MD *shake128;
  EVP_MD *shake256;

  EVP_CIPHER *rc4;
  EVP_CIPHER *aes_128_ecb;
  EVP_CIPHER *aes_128_cbc;
  EVP_CIPHER *aes_128_cfb;
  EVP_CIPHER *aes_128_ofb;
  EVP_CIPHER *aes_128_ctr;
  EVP_CIPHER *aes_128_ccm;
  EVP_CIPHER *aes_128_gcm;
  EVP_CIPHER *aes_128_xts;
  EVP_CIPHER *aes_192_ecb;
  EVP_CIPHER *aes_192_cbc;
  EVP_CIPHER *aes_192_cfb;
  EVP_CIPHER *aes_192_ofb;
  EVP_CIPHER *aes_192_ctr;
  EVP_CIPHER *aes_192_ccm;
  EVP_CIPHER *aes_192_gcm;
  EVP_CIPHER *aes_256_ecb;
  EVP_CIPHER *aes_256_cbc;
  EVP_CIPHER *aes_256_cfb;
  EVP_CIPHER *aes_256_ofb;
  EVP_CIPHER *aes_256_ctr;
  EVP_CIPHER *aes_256_ccm;
  EVP_CIPHER *aes_256_gcm;
  EVP_CIPHER *aes_256_xts;
  EVP_CIPHER *camellia_128_ecb;
  EVP_CIPHER *camellia_128_cbc;
  EVP_CIPHER *camellia_128_cfb;
  EVP_CIPHER *camellia_128_ofb;
  EVP_CIPHER *camellia_192_ecb;
  EVP_CIPHER *camellia_192_cbc;
  EVP_CIPHER *camellia_192_cfb;
  EVP_CIPHER *camellia_192_ofb;
  EVP_CIPHER *camellia_256_ecb;
  EVP_CIPHER *camellia_256_cbc;
  EVP_CIPHER *camellia_256_cfb;
  EVP_CIPHER *camellia_256_ofb;
  EVP_CIPHER *cast5_ecb;
  EVP_CIPHER *cast5_cbc;
  EVP_CIPHER *cast5_cfb;
  EVP_CIPHER *cast5_ofb;
  EVP_CIPHER *bf_ecb;
  EVP_CIPHER *bf_cbc;
  EVP_CIPHER *bf_cfb;
  EVP_CIPHER *bf_ofb;
#if !defined (LIBRESSL_VERSION_NUMBER) && (OPENSSL_VERSION_MAJOR >= 3)
  EVP_MAC_CTX *hmac_md5;
  EVP_MAC_CTX *hmac_sha1;
  EVP_MAC_CTX *hmac_sha224;
  EVP_MAC_CTX *hmac_sha256;
  EVP_MAC_CTX *hmac_sha384;
  EVP_MAC_CTX *hmac_sha512;
#endif
} ffi_evp_cache;

static void ffi_libcrypto_init_once (void)
{
#if !defined (LIBRESSL_VERSION_NUMBER)
  OPENSSL_init_crypto (OPENSSL_INIT_ADD_ALL_CIPHERS | OPENSSL_INIT_ADD_ALL_DIGESTS, NULL);
#endif

#if !defined (OPENSSL_NO_MD5)
  ffi_evp_cache.md5 = ffi_fetch_md ("MD5", EVP_md5 ());
#else
  ffi_evp_cache.md5 = NULL;
#endif
  ffi_evp_cache.sha1       = ffi_fetch_md ("SHA1", EVP_sha1 ());
  ffi_evp_cache.sha224     = ffi_fetch_md ("SHA224", EVP_sha224 ());
  ffi_evp_cache.sha256     = ffi_fetch_md ("SHA256", EVP_sha256 ());
  ffi_evp_cache.sha384     = ffi_fetch_md ("SHA384", EVP_sha384 ());
  ffi_evp_cache.sha512     = ffi_fetch_md ("SHA512", EVP_sha512 ());
#if !defined (OPENSSL_NO_RMD160)
  ffi_evp_cache.ripemd160  = ffi_fetch_md ("RIPEMD160", EVP_ripemd160 ());
#else
  ffi_evp_cache.ripemd160  = NULL;
#endif
#if !defined (OPENSSL_NO_WHIRLPOOL)
  ffi_evp_cache.whirlpool  = ffi_fetch_md ("WHIRLPOOL", EVP_whirlpool ());
#else
  ffi_evp_cache.whirlpool  = NULL;
#endif
#if !defined (OPENSSL_NO_BLAKE2)
  ffi_evp_cache.blake2b512 = ffi_fetch_md ("BLAKE2b512", EVP_blake2b512 ());
  ffi_evp_cache.blake2s256 = ffi_fetch_md ("BLAKE2s256", EVP_blake2s256 ());
#else
  ffi_evp_cache.blake2b512 = NULL;
  ffi_evp_cache.blake2s256 = NULL;
#endif
  ffi_evp_cache.sha3_224   = ffi_fetch_md ("SHA3-224", EVP_sha3_224 ());
  ffi_evp_cache.sha3_256   = ffi_fetch_md ("SHA3-256", EVP_sha3_256 ());
  ffi_evp_cache.sha3_384   = ffi_fetch_md ("SHA3-384", EVP_sha3_384 ());
  ffi_evp_cache.sha3_512   = ffi_fetch_md ("SHA3-512", EVP_sha3_512 ());
  ffi_evp_cache.shake128   = ffi_fetch_md ("SHAKE128", EVP_shake128 ());
  ffi_evp_cache.shake256   = ffi_fetch_md ("SHAKE256", EVP_shake256 ());

  ffi_evp_cache.rc4              = ffi_fetch_cipher ("RC4", EVP_rc4 ());
  ffi_evp_cache.aes_128_ecb      = ffi_fetch_cipher ("AES-128-ECB", EVP_aes_128_ecb ());
  ffi_evp_cache.aes_128_cbc      = ffi_fetch_cipher ("AES-128-CBC", EVP_aes_128_cbc ());
  ffi_evp_cache.aes_128_cfb      = ffi_fetch_cipher ("AES-128-CFB", EVP_aes_128_cfb ());
  ffi_evp_cache.aes_128_ofb      = ffi_fetch_cipher ("AES-128-OFB", EVP_aes_128_ofb ());
  ffi_evp_cache.aes_128_ctr      = ffi_fetch_cipher ("AES-128-CTR", EVP_aes_128_ctr ());
  ffi_evp_cache.aes_128_ccm      = ffi_fetch_cipher ("AES-128-CCM", EVP_aes_128_ccm ());
  ffi_evp_cache.aes_128_gcm      = ffi_fetch_cipher ("AES-128-GCM", EVP_aes_128_gcm ());
  ffi_evp_cache.aes_128_xts      = ffi_fetch_cipher ("AES-128-XTS", EVP_aes_128_xts ());
  ffi_evp_cache.aes_192_ecb      = ffi_fetch_cipher ("AES-192-ECB", EVP_aes_192_ecb ());
  ffi_evp_cache.aes_192_cbc      = ffi_fetch_cipher ("AES-192-CBC", EVP_aes_192_cbc ());
  ffi_evp_cache.aes_192_cfb      = ffi_fetch_cipher ("AES-192-CFB", EVP_aes_192_cfb ());
  ffi_evp_cache.aes_192_ofb      = ffi_fetch_cipher ("AES-192-OFB", EVP_aes_192_ofb ());
  ffi_evp_cache.aes_192_ctr      = ffi_fetch_cipher ("AES-192-CTR", EVP_aes_192_ctr ());
  ffi_evp_cache.aes_192_ccm      = ffi_fetch_cipher ("AES-192-CCM", EVP_aes_192_ccm ());
  ffi_evp_cache.aes_192_gcm      = ffi_fetch_cipher ("AES-192-GCM", EVP_aes_192_gcm ());
  ffi_evp_cache.aes_256_ecb      = ffi_fetch_cipher ("AES-256-ECB", EVP_aes_256_ecb ());
  ffi_evp_cache.aes_256_cbc      = ffi_fetch_cipher ("AES-256-CBC", EVP_aes_256_cbc ());
  ffi_evp_cache.aes_256_cfb      = ffi_fetch_cipher ("AES-256-CFB", EVP_aes_256_cfb ());
  ffi_evp_cache.aes_256_ofb      = ffi_fetch_cipher ("AES-256-OFB", EVP_aes_256_ofb ());
  ffi_evp_cache.aes_256_ctr      = ffi_fetch_cipher ("AES-256-CTR", EVP_aes_256_ctr ());
  ffi_evp_cache.aes_256_ccm      = ffi_fetch_cipher ("AES-256-CCM", EVP_aes_256_ccm ());
  ffi_evp_cache.aes_256_gcm      = ffi_fetch_cipher ("AES-256-GCM", EVP_aes_256_gcm ());
  ffi_evp_cache.aes_256_xts      = ffi_fetch_cipher ("AES-256-XTS", EVP_aes_256_xts ());
  ffi_evp_cache.camellia_128_ecb = ffi_fetch_cipher ("CAMELLIA-128-ECB", EVP_camellia_128_ecb ());
  ffi_evp_cache.camellia_128_cbc = ffi_fetch_cipher ("CAMELLIA-128-CBC", EVP_camellia_128_cbc ());
  ffi_evp_cache.camellia_128_cfb = ffi_fetch_cipher ("CAMELLIA-128-CFB", EVP_camellia_128_cfb ());
  ffi_evp_cache.camellia_128_ofb = ffi_fetch_cipher ("CAMELLIA-128-OFB", EVP_camellia_128_ofb ());
  ffi_evp_cache.camellia_192_ecb = ffi_fetch_cipher ("CAMELLIA-192-ECB", EVP_camellia_192_ecb ());
  ffi_evp_cache.camellia_192_cbc = ffi_fetch_cipher ("CAMELLIA-192-CBC", EVP_camellia_192_cbc ());
  ffi_evp_cache.camellia_192_cfb = ffi_fetch_cipher ("CAMELLIA-192-CFB", EVP_camellia_192_cfb ());
  ffi_evp_cache.camellia_192_ofb = ffi_fetch_cipher ("CAMELLIA-192-OFB", EVP_camellia_192_ofb ());
  ffi_evp_cache.camellia_256_ecb = ffi_fetch_cipher ("CAMELLIA-256-ECB", EVP_camellia_256_ecb ());
  ffi_evp_cache.camellia_256_cbc = ffi_fetch_cipher ("CAMELLIA-256-CBC", EVP_camellia_256_cbc ());
  ffi_evp_cache.camellia_256_cfb = ffi_fetch_cipher ("CAMELLIA-256-CFB", EVP_camellia_256_cfb ());
  ffi_evp_cache.camellia_256_ofb = ffi_fetch_cipher ("CAMELLIA-256-OFB", EVP_camellia_256_ofb ());
  ffi_evp_cache.cast5_ecb        = ffi_fetch_cipher ("CAST5-ECB", EVP_cast5_ecb ());
  ffi_evp_cache.cast5_cbc        = ffi_fetch_cipher ("CAST5-CBC", EVP_cast5_cbc ());
  ffi_evp_cache.cast5_cfb        = ffi_fetch_cipher ("CAST5-CFB", EVP_cast5_cfb ());
  ffi_evp_cache.cast5_ofb        = ffi_fetch_cipher ("CAST5-OFB", EVP_cast5_ofb ());
  ffi_evp_cache.bf_ecb           = ffi_fetch_cipher ("BF-ECB", EVP_bf_ecb ());
  ffi_evp_cache.bf_cbc           = ffi_fetch_cipher ("BF-CBC", EVP_bf_cbc ());
  ffi_evp_cache.bf_cfb           = ffi_fetch_cipher ("BF-CFB", EVP_bf_cfb ());
  ffi_evp_cache.bf_ofb           = ffi_fetch_cipher ("BF-OFB", EVP_bf_ofb ());
#if !defined (LIBRESSL_VERSION_NUMBER) && (OPENSSL_VERSION_MAJOR >= 3)
  /* Pre-fetch HMAC EVP_MAC and read-only digest-bound templates so ffi_HMAC
   * uses EVP_MAC_CTX_dup() without per-call EVP_MAC_fetch/EVP_MD_fetch locks. */
  ffi_hmac_mac = EVP_MAC_fetch (NULL, "HMAC", NULL);
  ffi_evp_cache.hmac_md5    = ffi_make_hmac_tmpl ("MD5");
  ffi_evp_cache.hmac_sha1   = ffi_make_hmac_tmpl ("SHA1");
  ffi_evp_cache.hmac_sha224 = ffi_make_hmac_tmpl ("SHA224");
  ffi_evp_cache.hmac_sha256 = ffi_make_hmac_tmpl ("SHA256");
  ffi_evp_cache.hmac_sha384 = ffi_make_hmac_tmpl ("SHA384");
  ffi_evp_cache.hmac_sha512 = ffi_make_hmac_tmpl ("SHA512");
  /* Warm-populate OpenSSL 3 method-store caches under pthread_once to prevent
   * cold-start multi-core fetch rwlock contention across VPs. */
  {
    const char *km_names[] = { "ED25519", "X25519", "RSA", "EC", NULL };
    const char *sig_names[] = { "ED25519", "RSA", "ECDSA", NULL };
    const char *kex_names[] = { "X25519", "ECDH", NULL };
    const char *kdf_names[] = { "SCRYPT", "HKDF", "TLS1-PRF", NULL };
    for (int i = 0; km_names[i]; i++) {
      EVP_KEYMGMT *km = EVP_KEYMGMT_fetch (NULL, km_names[i], NULL);
      if (km) EVP_KEYMGMT_free (km);
    }
    for (int i = 0; sig_names[i]; i++) {
      EVP_SIGNATURE *sig = EVP_SIGNATURE_fetch (NULL, sig_names[i], NULL);
      if (sig) EVP_SIGNATURE_free (sig);
    }
    for (int i = 0; kex_names[i]; i++) {
      EVP_KEYEXCH *kex = EVP_KEYEXCH_fetch (NULL, kex_names[i], NULL);
      if (kex) EVP_KEYEXCH_free (kex);
    }
    for (int i = 0; kdf_names[i]; i++) {
      EVP_KDF *kdf = EVP_KDF_fetch (NULL, kdf_names[i], NULL);
      if (kdf) EVP_KDF_free (kdf);
    }
    EVP_CIPHER *chacha = EVP_CIPHER_fetch (NULL, "CHACHA20-POLY1305", NULL);
    if (chacha) EVP_CIPHER_free (chacha);
  }
#endif
  /* Prime OpenSSL 3 primary/public/private DRBGs once during single-threaded
   * init so concurrent SMP worker threads never race cold-start instantiation. */
  {
    unsigned char seed_probe = 0;
    (void)RAND_bytes (&seed_probe, 1);
    (void)RAND_priv_bytes_ex (NULL, &seed_probe, 1, 0);
  }
  ERR_clear_error ();
}

static void ffi_libcrypto_init (void)
{
  pthread_once (&ffi_libcrypto_once, ffi_libcrypto_init_once);
}

static uint64_t ffi_libcrypto_rand_mutex (void)
{
  ffi_libcrypto_init ();
  return (uint64_t)(uintptr_t)&ffi_rand_mutex;
}

/* error strings */
__thread char openssl_error_buf[256];
static char *ffi_openssl_error_string(unsigned long err)
{
 ERR_error_string_n(err, openssl_error_buf, sizeof(openssl_error_buf));
 return openssl_error_buf;
}

/* digests */
static ___SCMOBJ ffi_release_EVP_MD_CTX (void *ptr)
{
  EVP_MD_CTX_free ((EVP_MD_CTX*)ptr);
  return ___FIX (___NO_ERR);
}

static int ffi_EVP_DigestInit (EVP_MD_CTX *ctx, EVP_MD *type) {
  if (!ctx || !type) return 0;
  return EVP_DigestInit_ex (ctx, type, NULL);
}

static int ffi_EVP_DigestUpdate (EVP_MD_CTX *ctx, ___SCMOBJ bytes, int start, int end)
{
  ___SCMOBJ ___temp;
  if (!ctx || !___U8VECTORP (bytes)) return 0;
  if (start < 0 || end < start || (size_t)end > (size_t)U8_LEN (bytes)) return 0;
  return EVP_DigestUpdate (ctx, U8_DATA (bytes) + start, (size_t)(end - start));
}

static int ffi_EVP_DigestFinal (EVP_MD_CTX *ctx, ___SCMOBJ bytes)
{
  ___SCMOBJ ___temp;
  int md_size;
  if (!ctx || !___U8VECTORP (bytes)) return 0;
  md_size = EVP_MD_CTX_size (ctx);
  if (md_size <= 0 || (size_t)U8_LEN (bytes) < (size_t)md_size) return 0;
  return EVP_DigestFinal_ex (ctx, U8_DATA (bytes), NULL);
}

static int ffi_EVP_Digest (EVP_MD *type, ___SCMOBJ bytes, int start, int end, ___SCMOBJ out)
{
  ___SCMOBJ ___temp;
  unsigned int olen = 0;
  int md_size;
  if (!type || !___U8VECTORP (bytes) || !___U8VECTORP (out)) return 0;
  md_size = EVP_MD_size (type);
  if (md_size <= 0) return 0;
  if (start < 0 || end < start || (size_t)end > (size_t)U8_LEN (bytes)) return 0;
  if ((size_t)U8_LEN (out) < (size_t)md_size) return 0;
  return EVP_Digest (U8_DATA (bytes) + start, (size_t)(end - start),
                     U8_DATA (out), &olen, type, NULL);
}

/* ciphers */

static EVP_CIPHER_CTX *ffi_create_EVP_CIPHER_CTX ()
{
  return EVP_CIPHER_CTX_new ();
}

static ___SCMOBJ ffi_release_EVP_CIPHER_CTX (void *ptr)
{
  EVP_CIPHER_CTX_free ((EVP_CIPHER_CTX*)ptr);
  return ___FIX (___NO_ERR);
}

static int ffi_EVP_EncryptInit (EVP_CIPHER_CTX *ctx, EVP_CIPHER *type,
                                ___SCMOBJ key, ___SCMOBJ iv)
{
  ___SCMOBJ ___temp;
  int klen, ivlen;
  if (!ctx || !type || !___U8VECTORP (key) || !___U8VECTORP (iv)) return 0;
  klen = EVP_CIPHER_key_length (type);
  ivlen = EVP_CIPHER_iv_length (type);
  if (klen < 0 || ivlen < 0) return 0;
  if ((size_t)U8_LEN (key) < (size_t)klen || (size_t)U8_LEN (iv) < (size_t)ivlen) return 0;
  return EVP_EncryptInit_ex (ctx, type, NULL, U8_DATA (key), U8_DATA (iv));
}

static int ffi_EVP_EncryptUpdate (EVP_CIPHER_CTX *ctx,
                                  ___SCMOBJ out, int out_start,
                                  ___SCMOBJ in, int start, int end)
{
  ___SCMOBJ ___temp;
  int r, olen, bsize;
  size_t in_len, out_cap, need;
  if (!ctx || !___U8VECTORP (out) || !___U8VECTORP (in)) return -1;
  if (out_start < 0 || (size_t)out_start > (size_t)U8_LEN (out)) return -1;
  if (start < 0 || end < start || (size_t)end > (size_t)U8_LEN (in)) return -1;
  in_len = (size_t)(end - start);
  if (in_len > (size_t)INT_MAX) return -1;
  bsize = EVP_CIPHER_CTX_block_size (ctx);
  if (bsize < 1) return -1;
  out_cap = (size_t)U8_LEN (out) - (size_t)out_start;
  need = in_len + (size_t)(bsize - 1);
  if (need < in_len || out_cap < need) return -1;
  if (in_len > 0 && U8_DATA (out) == U8_DATA (in) && out_start != start &&
      (size_t)out_start < (size_t)end && (size_t)start < (size_t)out_start + need) {
    return -1;
  }
  r = EVP_EncryptUpdate (ctx, U8_DATA (out) + out_start, &olen,
                         U8_DATA (in) + start, (int)in_len);
  if (r) {
    return olen;
  } else {
    return -1;
  }
}

static int ffi_EVP_EncryptFinal (EVP_CIPHER_CTX *ctx, ___SCMOBJ out, int start)
{
  ___SCMOBJ ___temp;
  int r, olen, bsize;
  size_t out_cap;
  if (!ctx || !___U8VECTORP (out)) return -1;
  if (start < 0 || (size_t)start > (size_t)U8_LEN (out)) return -1;
  bsize = EVP_CIPHER_CTX_block_size (ctx);
  if (bsize < 1) return -1;
  out_cap = (size_t)U8_LEN (out) - (size_t)start;
  if (bsize > 1 && out_cap < (size_t)bsize) return -1;
  r = EVP_EncryptFinal_ex (ctx, U8_DATA (out) + start, &olen);
  if (r) {
    return olen;
  } else {
    return -1;
  }
}

static int ffi_EVP_DecryptInit (EVP_CIPHER_CTX *ctx, EVP_CIPHER *type,
                                ___SCMOBJ key, ___SCMOBJ iv)
{
  ___SCMOBJ ___temp;
  int klen, ivlen;
  if (!ctx || !type || !___U8VECTORP (key) || !___U8VECTORP (iv)) return 0;
  klen = EVP_CIPHER_key_length (type);
  ivlen = EVP_CIPHER_iv_length (type);
  if (klen < 0 || ivlen < 0) return 0;
  if ((size_t)U8_LEN (key) < (size_t)klen || (size_t)U8_LEN (iv) < (size_t)ivlen) return 0;
  return EVP_DecryptInit_ex (ctx, type, NULL, U8_DATA (key), U8_DATA (iv));
}

static int ffi_EVP_DecryptUpdate (EVP_CIPHER_CTX *ctx,
                                  ___SCMOBJ out, int out_start,
                                  ___SCMOBJ in, int start, int end)
{
  ___SCMOBJ ___temp;
  int r, olen, bsize;
  size_t in_len, out_cap, need;
  if (!ctx || !___U8VECTORP (out) || !___U8VECTORP (in)) return -1;
  if (out_start < 0 || (size_t)out_start > (size_t)U8_LEN (out)) return -1;
  if (start < 0 || end < start || (size_t)end > (size_t)U8_LEN (in)) return -1;
  in_len = (size_t)(end - start);
  if (in_len > (size_t)INT_MAX) return -1;
  bsize = EVP_CIPHER_CTX_block_size (ctx);
  if (bsize < 1) return -1;
  out_cap = (size_t)U8_LEN (out) - (size_t)out_start;
  need = in_len + (size_t)(bsize > 1 ? bsize : 0);
  if (need < in_len || out_cap < need) return -1;
  if (in_len > 0 && U8_DATA (out) == U8_DATA (in) && out_start != start &&
      (size_t)out_start < (size_t)end && (size_t)start < (size_t)out_start + need) {
    return -1;
  }
  r = EVP_DecryptUpdate (ctx, U8_DATA (out) + out_start, &olen,
                         U8_DATA (in) + start, (int)in_len);
  if (r) {
    return olen;
  } else {
    return -1;
  }
}

static int ffi_EVP_DecryptFinal (EVP_CIPHER_CTX *ctx, ___SCMOBJ out, int start)
{
  ___SCMOBJ ___temp;
  int r, olen, bsize;
  size_t out_cap;
  if (!ctx || !___U8VECTORP (out)) return -1;
  if (start < 0 || (size_t)start > (size_t)U8_LEN (out)) return -1;
  bsize = EVP_CIPHER_CTX_block_size (ctx);
  if (bsize < 1) return -1;
  out_cap = (size_t)U8_LEN (out) - (size_t)start;
  if (bsize > 1 && out_cap < (size_t)bsize) return -1;
  r = EVP_DecryptFinal_ex (ctx, U8_DATA (out) + start, &olen);
  if (r) {
    return olen;
  } else {
    return -1;
  }
}

/* hmac */
static ___SCMOBJ ffi_release_HMAC_CTX (void *ptr)
{
  HMAC_CTX_free ((HMAC_CTX*) ptr);
  return ___FIX (___NO_ERR);
}

static int ffi_HMAC_Init (HMAC_CTX *ctx, ___SCMOBJ key, EVP_MD *type)
{
  ___SCMOBJ ___temp;
  if (!ctx || !type || !___U8VECTORP (key)) return 0;
  if ((size_t)U8_LEN (key) > (size_t)INT_MAX) return 0;
  return HMAC_Init_ex (ctx, U8_DATA (key), (int)U8_LEN (key), type, NULL);
}

static int ffi_HMAC_Update (HMAC_CTX *ctx, ___SCMOBJ bytes, int start, int end)
{
  ___SCMOBJ ___temp;
  if (!ctx || !___U8VECTORP (bytes)) return 0;
  if (start < 0 || end < start || (size_t)end > (size_t)U8_LEN (bytes)) return 0;
  return HMAC_Update (ctx, U8_DATA (bytes) + start, (size_t)(end - start));
}

static int ffi_HMAC_Final (HMAC_CTX *ctx, ___SCMOBJ bytes)
{
  ___SCMOBJ ___temp;
  size_t sz;
  if (!ctx || !___U8VECTORP (bytes)) return 0;
  sz = HMAC_size (ctx);
  if (sz == 0 || (size_t)U8_LEN (bytes) < sz) return 0;
  return HMAC_Final (ctx, U8_DATA (bytes), NULL);
}

static int ffi_HMAC (EVP_MD *type, ___SCMOBJ key, ___SCMOBJ bytes, int start, int end, ___SCMOBJ digest)
{
  ___SCMOBJ ___temp;
  int md_size;
  if (!type || !___U8VECTORP (key) || !___U8VECTORP (bytes) || !___U8VECTORP (digest)) return 0;
  if ((size_t)U8_LEN (key) > (size_t)INT_MAX) return 0;
  if (start < 0 || end < start || (size_t)end > (size_t)U8_LEN (bytes)) return 0;
  md_size = EVP_MD_size (type);
  if (md_size <= 0 || (size_t)U8_LEN (digest) < (size_t)md_size) return 0;
#if !defined (LIBRESSL_VERSION_NUMBER) && (OPENSSL_VERSION_MAJOR >= 3)
  ffi_libcrypto_init ();
  EVP_MAC_CTX *tmpl = NULL;
  if (type == ffi_evp_cache.sha256) tmpl = ffi_evp_cache.hmac_sha256;
  else if (type == ffi_evp_cache.sha512) tmpl = ffi_evp_cache.hmac_sha512;
  else if (type == ffi_evp_cache.sha1) tmpl = ffi_evp_cache.hmac_sha1;
  else if (type == ffi_evp_cache.sha384) tmpl = ffi_evp_cache.hmac_sha384;
  else if (type == ffi_evp_cache.md5) tmpl = ffi_evp_cache.hmac_md5;
  else if (type == ffi_evp_cache.sha224) tmpl = ffi_evp_cache.hmac_sha224;
  if (tmpl) {
    EVP_MAC_CTX *mctx = EVP_MAC_CTX_dup (tmpl);
    if (!mctx) return 0;
    size_t outl = 0;
    int ok = EVP_MAC_init (mctx, U8_DATA (key), (size_t)U8_LEN (key), NULL) == 1
          && EVP_MAC_update (mctx, U8_DATA (bytes) + start, (size_t)(end - start)) == 1
          && EVP_MAC_final (mctx, U8_DATA (digest), &outl, (size_t)U8_LEN (digest)) == 1;
    EVP_MAC_CTX_free (mctx);
    return ok;
  }
  if (ffi_hmac_mac) {
    const char *dname = EVP_MD_get0_name (type);
    if (dname) {
      EVP_MAC_CTX *mctx = EVP_MAC_CTX_new (ffi_hmac_mac);
      if (!mctx) return 0;
      OSSL_PARAM params[2];
      params[0] = OSSL_PARAM_construct_utf8_string (OSSL_MAC_PARAM_DIGEST, (char *)dname, 0);
      params[1] = OSSL_PARAM_construct_end ();
      size_t outl = 0;
      int ok = EVP_MAC_init (mctx, U8_DATA (key), (size_t)U8_LEN (key), params) == 1
            && EVP_MAC_update (mctx, U8_DATA (bytes) + start, (size_t)(end - start)) == 1
            && EVP_MAC_final (mctx, U8_DATA (digest), &outl, (size_t)U8_LEN (digest)) == 1;
      EVP_MAC_CTX_free (mctx);
      return ok;
    }
  }
#endif
  if ((size_t)U8_LEN (key) > (size_t)INT_MAX) return 0;
  return HMAC (type, U8_DATA (key), (int)U8_LEN (key),
               U8_DATA (bytes) + start, (size_t)(end - start),
               U8_DATA (digest), NULL) != NULL;
}

/* bn */
static ___SCMOBJ ffi_BN_free (void *bn)
{
 BN_clear_free ((BIGNUM *)bn);
 return ___FIX (___NO_ERR);
}

static BIGNUM *ffi_BN_bin2bn (___SCMOBJ data, int start, int end)
{
  ___SCMOBJ ___temp;
  if (!___U8VECTORP (data)) return NULL;
  if (start < 0 || end < start || (size_t)end > (size_t)U8_LEN (data)) return NULL;
  return BN_bin2bn (U8_DATA (data) + start, end - start, NULL);
}

static int ffi_BN_bn2bin (BIGNUM *bn, ___SCMOBJ data)
{
  ___SCMOBJ ___temp;
  int need;
  if (!bn || !___U8VECTORP (data)) return -1;
  need = BN_num_bytes (bn);
  if (need < 0 || (size_t)U8_LEN (data) < (size_t)need) return -1;
  return BN_bn2bin (bn, U8_DATA (data));
}

/* pkey */
#ifndef ___GERBIL_FFI_RELEASE_PKEY
#define ___GERBIL_FFI_RELEASE_PKEY
static ___SCMOBJ ffi_release_EVP_PKEY (void *ptr)
{
  EVP_PKEY_free ((EVP_PKEY*)ptr);
  return ___FIX (___NO_ERR);
}
#endif

static ___SCMOBJ ffi_release_EVP_PKEY_CTX (void *ptr)
{
  EVP_PKEY_CTX_free ((EVP_PKEY_CTX*)ptr);
  return ___FIX (___NO_ERR);
}

static EVP_PKEY* ffi_EVP_PKEY_keygen (EVP_PKEY_CTX* ctx)
{
  EVP_PKEY* pkey = NULL;
  int ok;
  if (!ctx) return NULL;
  pthread_mutex_lock (&ffi_rand_mutex);
  ok = (EVP_PKEY_keygen(ctx, &pkey) == 1);
  pthread_mutex_unlock (&ffi_rand_mutex);
  if (ok) {
    return pkey;
  } else {
    if (pkey) EVP_PKEY_free (pkey);
    return NULL;
  }
}

static int ffi_EVP_PKEY_keygen_init (EVP_PKEY_CTX *ctx)
{
  if (!ctx) return 0;
  return EVP_PKEY_keygen_init (ctx);
}

static int ffi_EVP_PKEY_derive_init (EVP_PKEY_CTX *ctx)
{
  if (!ctx) return 0;
  return EVP_PKEY_derive_init (ctx);
}

static int ffi_EVP_PKEY_CTX_set_scrypt_N (EVP_PKEY_CTX *ctx, uint64_t n)
{
  if (!ctx) return 0;
  return EVP_PKEY_CTX_set_scrypt_N (ctx, n);
}

static int ffi_EVP_PKEY_CTX_set_scrypt_r (EVP_PKEY_CTX *ctx, uint64_t r)
{
  if (!ctx) return 0;
  return EVP_PKEY_CTX_set_scrypt_r (ctx, r);
}

static int ffi_EVP_PKEY_CTX_set_scrypt_p (EVP_PKEY_CTX *ctx, uint64_t p)
{
  if (!ctx) return 0;
  return EVP_PKEY_CTX_set_scrypt_p (ctx, p);
}

static int ffi_EVP_PKEY_CTX_set_scrypt_maxmem_bytes (EVP_PKEY_CTX *ctx, uint64_t maxmem)
{
  if (!ctx) return 0;
  return EVP_PKEY_CTX_set_scrypt_maxmem_bytes (ctx, maxmem);
}

static int ffi_EVP_MD_CTX_copy (EVP_MD_CTX *dst, EVP_MD_CTX *src)
{
  if (!dst || !src) return 0;
  return EVP_MD_CTX_copy_ex (dst, src);
}

static int ffi_EVP_MD_type (EVP_MD *md)
{
  if (!md) return 0;
  return EVP_MD_type (md);
}

static int ffi_EVP_MD_pkey_type (EVP_MD *md)
{
  if (!md) return 0;
  return EVP_MD_pkey_type (md);
}

static int ffi_EVP_MD_size (EVP_MD *md)
{
  if (!md) return -1;
  return EVP_MD_size (md);
}

static int ffi_EVP_MD_block_size (EVP_MD *md)
{
  if (!md) return -1;
  return EVP_MD_block_size (md);
}

static char *ffi_EVP_MD_name (EVP_MD *md)
{
  if (!md) return NULL;
  return (char *)EVP_MD_name (md);
}

static EVP_MD *ffi_EVP_MD_CTX_md (EVP_MD_CTX *ctx)
{
  if (!ctx) return NULL;
  return (EVP_MD *)EVP_MD_CTX_md (ctx);
}

static int ffi_EVP_MD_CTX_type (EVP_MD_CTX *ctx)
{
  if (!ctx) return 0;
  return EVP_MD_CTX_type (ctx);
}

static int ffi_EVP_MD_CTX_size (EVP_MD_CTX *ctx)
{
  if (!ctx) return -1;
  return EVP_MD_CTX_size (ctx);
}

static int ffi_EVP_MD_CTX_block_size (EVP_MD_CTX *ctx)
{
  if (!ctx) return -1;
  return EVP_MD_CTX_block_size (ctx);
}

static int ffi_EVP_CIPHER_CTX_copy (EVP_CIPHER_CTX *dst, EVP_CIPHER_CTX *src)
{
  if (!dst || !src) return 0;
  return EVP_CIPHER_CTX_copy (dst, src);
}

static int ffi_EVP_CIPHER_nid (EVP_CIPHER *c)
{
  if (!c) return 0;
  return EVP_CIPHER_nid (c);
}

static int ffi_EVP_CIPHER_block_size (EVP_CIPHER *c)
{
  if (!c) return -1;
  return EVP_CIPHER_block_size (c);
}

static int ffi_EVP_CIPHER_key_length (EVP_CIPHER *c)
{
  if (!c) return -1;
  return EVP_CIPHER_key_length (c);
}

static int ffi_EVP_CIPHER_iv_length (EVP_CIPHER *c)
{
  if (!c) return -1;
  return EVP_CIPHER_iv_length (c);
}

static char *ffi_EVP_CIPHER_name (EVP_CIPHER *c)
{
  if (!c) return NULL;
  return (char *)EVP_CIPHER_name (c);
}

static EVP_CIPHER *ffi_EVP_CIPHER_CTX_cipher (EVP_CIPHER_CTX *ctx)
{
  if (!ctx) return NULL;
  return (EVP_CIPHER *)EVP_CIPHER_CTX_cipher (ctx);
}

static int ffi_EVP_CIPHER_CTX_nid (EVP_CIPHER_CTX *ctx)
{
  if (!ctx) return 0;
  return EVP_CIPHER_CTX_nid (ctx);
}

static int ffi_EVP_CIPHER_CTX_block_size (EVP_CIPHER_CTX *ctx)
{
  if (!ctx) return -1;
  return EVP_CIPHER_CTX_block_size (ctx);
}

static int ffi_EVP_CIPHER_CTX_key_length (EVP_CIPHER_CTX *ctx)
{
  if (!ctx) return -1;
  return EVP_CIPHER_CTX_key_length (ctx);
}

static int ffi_EVP_CIPHER_CTX_iv_length (EVP_CIPHER_CTX *ctx)
{
  if (!ctx) return -1;
  return EVP_CIPHER_CTX_iv_length (ctx);
}

static int ffi_BN_num_bytes (BIGNUM *bn)
{
  if (!bn) return -1;
  return BN_num_bytes (bn);
}

static EVP_PKEY *ffi_EVP_PKEY_new_raw_private_key (int type, ENGINE* e, ___SCMOBJ o)
{
  ___SCMOBJ ___temp;
  if (!___U8VECTORP (o)) return NULL;
  return EVP_PKEY_new_raw_private_key(type, e, U8_DATA(o), (size_t)U8_LEN(o));
}
static EVP_PKEY *ffi_EVP_PKEY_new_raw_public_key (int type, ENGINE* e, ___SCMOBJ o)
{
  ___SCMOBJ ___temp;
  if (!___U8VECTORP (o)) return NULL;
  return EVP_PKEY_new_raw_public_key(type, e, U8_DATA(o), (size_t)U8_LEN(o));
}
static int ffi_EVP_PKEY_get_raw_private_key (EVP_PKEY* pkey, ___SCMOBJ o)
{
  ___SCMOBJ ___temp;
  size_t len = 0;
  if (!pkey) return 0;
  if ((void*)o == (void*)___FAL) {
    return EVP_PKEY_get_raw_private_key(pkey, NULL, &len) == 1 ? (int)len : 0;
  } else {
    if (!___U8VECTORP (o)) return 0;
    len = U8_LEN(o);
    return EVP_PKEY_get_raw_private_key(pkey, U8_DATA(o), &len) == 1 ? (int)len : 0;
  }
}
static int ffi_EVP_PKEY_get_raw_public_key (EVP_PKEY* pkey, ___SCMOBJ o)
{
  ___SCMOBJ ___temp;
  size_t len = 0;
  if (!pkey) return 0;
  if ((void*)o == (void*)___FAL) {
    return EVP_PKEY_get_raw_public_key(pkey, NULL, &len) == 1 ? (int)len : 0;
  } else {
    if (!___U8VECTORP (o)) return 0;
    len = U8_LEN(o);
    return EVP_PKEY_get_raw_public_key(pkey, U8_DATA(o), &len) == 1 ? (int)len : 0;
  }
}
static int ffi_EVP_DigestSign(EVP_MD_CTX *ctx, ___SCMOBJ sig, ___SCMOBJ tbs)
{
  ___SCMOBJ ___temp;
  size_t siglen;
  int r;
  if (!ctx || !___U8VECTORP (sig) || !___U8VECTORP (tbs)) return 0;
  siglen = U8_LEN(sig);
  pthread_mutex_lock (&ffi_rand_mutex);
  r = EVP_DigestSign(ctx, U8_DATA(sig), &siglen, U8_DATA(tbs), U8_LEN(tbs));
  pthread_mutex_unlock (&ffi_rand_mutex);
  return r == 1 ? (int)siglen : 0;
}
static int ffi_EVP_DigestVerify(EVP_MD_CTX *ctx, ___SCMOBJ sig, ___SCMOBJ tbs)
{
  ___SCMOBJ ___temp;
  int r;
  if (!ctx || !___U8VECTORP (sig) || !___U8VECTORP (tbs)) return 0;
  ERR_clear_error ();
  r = EVP_DigestVerify(ctx, U8_DATA(sig), U8_LEN(sig), U8_DATA(tbs), U8_LEN(tbs));
  if (r != 1) {
    ERR_clear_error ();
  }
  return r;
}

static int ffi_EVP_DigestSignInit(EVP_MD_CTX *ctx, EVP_PKEY *pkey)
{
  if (!ctx || !pkey) return 0;
  return EVP_DigestSignInit(ctx, NULL, NULL, NULL, pkey);
}

static int ffi_EVP_DigestVerifyInit(EVP_MD_CTX *ctx, EVP_PKEY *pkey)
{
  if (!ctx || !pkey) return 0;
  return EVP_DigestVerifyInit(ctx, NULL, NULL, NULL, pkey);
}

static int ffi_EVP_PKEY_CTX_set1_pbe_pass(EVP_PKEY_CTX *ctx, ___SCMOBJ pass)
{
  ___SCMOBJ ___temp;
  if (!ctx || !___U8VECTORP (pass) || (size_t)U8_LEN(pass) > (size_t)INT_MAX) return 0;
  return EVP_PKEY_CTX_set1_pbe_pass(ctx, U8_DATA(pass), (int)U8_LEN(pass));
}

static int ffi_EVP_PKEY_CTX_set1_scrypt_salt(EVP_PKEY_CTX *ctx, ___SCMOBJ salt)
{
  ___SCMOBJ ___temp;
  if (!ctx || !___U8VECTORP (salt) || (size_t)U8_LEN(salt) > (size_t)INT_MAX) return 0;
  return EVP_PKEY_CTX_set1_scrypt_salt(ctx, U8_DATA(salt), (int)U8_LEN(salt));
}

static int ffi_EVP_PKEY_derive(EVP_PKEY_CTX *ctx, ___SCMOBJ output)
{
  ___SCMOBJ ___temp;
  size_t outlen;
  int r;
  if (!ctx || !___U8VECTORP (output) || (size_t)U8_LEN(output) > (size_t)INT_MAX) return -1;
  outlen = U8_LEN(output);
  r = EVP_PKEY_derive(ctx, U8_DATA(output), &outlen);
  if (r > 0 && outlen <= (size_t)INT_MAX) {
    return (int)outlen;
  }
  return -1;
}

static int ffi_PKCS5_PBKDF2_HMAC(___SCMOBJ pass, ___SCMOBJ salt, int iter,
                                 const EVP_MD *digest, ___SCMOBJ output)
{
  ___SCMOBJ ___temp;
  size_t plen, slen, olen;
  if (!digest || !___U8VECTORP (pass) || !___U8VECTORP (salt) || !___U8VECTORP (output)) return 0;
  if (iter < 1) return 0;
  plen = (size_t)U8_LEN(pass);
  slen = (size_t)U8_LEN(salt);
  olen = (size_t)U8_LEN(output);
  if (plen > (size_t)INT_MAX || slen > (size_t)INT_MAX || olen > (size_t)INT_MAX) return 0;
  return PKCS5_PBKDF2_HMAC(plen > 0 ? (const char *)U8_DATA(pass) : "", (int)plen,
                           slen > 0 ? U8_DATA(salt) : (const unsigned char *)"", (int)slen,
                           iter, digest, (int)olen, U8_DATA(output));
}

static void ffi_EVP_MD_CTX_set_pkey_ctx(EVP_MD_CTX *ctx, EVP_PKEY_CTX *pctx)
{
  if (!ctx) return;
  EVP_MD_CTX_set_pkey_ctx(ctx, pctx);
}

static int ffi_CRYPTO_memcmp(___SCMOBJ a, ___SCMOBJ b)
{
  ___SCMOBJ ___temp;
  if (!___U8VECTORP (a) || !___U8VECTORP (b)) return 1;
  return U8_LEN(a) == U8_LEN(b) ? CRYPTO_memcmp(U8_DATA(a), U8_DATA(b), (size_t)U8_LEN(a)) : 1;
}

static void ffi_OPENSSL_cleanse(___SCMOBJ a)
{
  ___SCMOBJ ___temp;
  if (!___U8VECTORP (a)) return;
  OPENSSL_cleanse(U8_DATA(a), (size_t)U8_LEN(a));
}

/* randomness */
static int ffi_RAND_bytes (___SCMOBJ bytes)
{
  ___SCMOBJ ___temp;
  int res;
  if (!___U8VECTORP (bytes) || (size_t)U8_LEN (bytes) > (size_t)INT_MAX) {
    return 0;
  }
  pthread_mutex_lock (&ffi_rand_mutex);
  res = RAND_bytes (U8_DATA (bytes), (int)U8_LEN (bytes));
  pthread_mutex_unlock (&ffi_rand_mutex);
  return res;
}

static int ffi_RAND_priv_bytes (___SCMOBJ bytes, unsigned strength)
{
  ___SCMOBJ ___temp;
  int res;
  if (!___U8VECTORP (bytes)) {
    return 0;
  }
  pthread_mutex_lock (&ffi_rand_mutex);
  res = RAND_priv_bytes_ex (NULL, U8_DATA (bytes), (size_t)U8_LEN (bytes), strength);
  pthread_mutex_unlock (&ffi_rand_mutex);
  return res;
}


END-C
)

(C-initialize "ffi_libcrypto_init();")

;; error handling
(def-C-lambda ERR_clear_error () void)
(def-C-lambda ERR_get_error () unsigned-long)
(def-C-lambda ERR_peek_last_error () unsigned-long)
(def-C-lambda ERR_lib_error_string (unsigned-long) char-string)
(def-C-lambda ERR_func_error_string (unsigned-long) char-string)
(def-C-lambda ERR_reason_error_string (unsigned-long) char-string)
(def-C-lambda ERR_error_string (unsigned-long) char-string "ffi_openssl_error_string")

;;; Memory
;; Validated u8vector bindings (guarded via ___U8VECTORP in C).
(def-C-lambda CRYPTO_memcmp (scheme-object scheme-object) int "ffi_CRYPTO_memcmp")
(def-C-lambda OPENSSL_cleanse (scheme-object) void "ffi_OPENSSL_cleanse")

;;; Engines
(def-C-type/pointer ENGINE)

;;; Message Digests
(def-C-type/pointer EVP_MD)
(def-C-type/pointer EVP_MD_CTX release: "ffi_release_EVP_MD_CTX")

(def-C-lambda EVP_MD_CTX_new () EVP_MD_CTX*)
(def-C-lambda EVP_DigestInit (EVP_MD_CTX* EVP_MD*) int "ffi_EVP_DigestInit")
(def-C-lambda EVP_DigestUpdate (EVP_MD_CTX* scheme-object int int) int "ffi_EVP_DigestUpdate")
(def-C-lambda EVP_DigestFinal (EVP_MD_CTX* scheme-object) int "ffi_EVP_DigestFinal")
(def-C-lambda EVP_Digest (EVP_MD* scheme-object int int scheme-object) int "ffi_EVP_Digest")
(def-C-lambda EVP_MD_CTX_copy (EVP_MD_CTX* EVP_MD_CTX*) int "ffi_EVP_MD_CTX_copy")

(defsyntax-case def-C-thunk/guard ()
  ((_ name return guard)
   (let ((name-str (symbol->string (stx-e #'name)))
         (guard-str (stx-e #'guard)))
     (with-syntax ((c-code
                    (string-append "\n"
                                   "#if " guard-str "\n"
                                   "___result = " name-str "();\n"
                                   "#else \n"
                                   "___result = NULL;\n"
                                   "#endif\n")))
       #'(def-C-lambda name () return c-code)))))

(defsyntax-case def-C-cached-evp ()
  ((_ name return field)
   (let ((field-str (symbol->string (stx-e #'field))))
     (with-syntax ((c-code
                    (string-append "ffi_libcrypto_init(); ___result = ffi_evp_cache." field-str ";")))
       #'(def-C-lambda name () return c-code)))))

(def-C-cached-evp EVP_md5 EVP_MD* md5)
(def-C-cached-evp EVP_sha1 EVP_MD* sha1)
(def-C-cached-evp EVP_sha224 EVP_MD* sha224)
(def-C-cached-evp EVP_sha256 EVP_MD* sha256)
(def-C-cached-evp EVP_sha384 EVP_MD* sha384)
(def-C-cached-evp EVP_sha512 EVP_MD* sha512)
(def-C-cached-evp EVP_ripemd160 EVP_MD* ripemd160)
(def-C-cached-evp EVP_whirlpool EVP_MD* whirlpool)
(def-C-cached-evp EVP_blake2b512 EVP_MD* blake2b512)
(def-C-cached-evp EVP_blake2s256 EVP_MD* blake2s256)
(def-C-cached-evp EVP_sha3_224 EVP_MD* sha3_224)
(def-C-cached-evp EVP_sha3_256 EVP_MD* sha3_256)
(def-C-cached-evp EVP_sha3_384 EVP_MD* sha3_384)
(def-C-cached-evp EVP_sha3_512 EVP_MD* sha3_512)
(def-C-cached-evp EVP_shake128 EVP_MD* shake128)
(def-C-cached-evp EVP_shake256 EVP_MD* shake256)
(def-C-thunk/guard EVP_keccak256 EVP_MD* "0") ;; still not available as of 3.0.10

(def-C-lambda EVP_MD_type (EVP_MD*) int "ffi_EVP_MD_type")
(def-C-lambda EVP_MD_pkey_type (EVP_MD*) int "ffi_EVP_MD_pkey_type")
(def-C-lambda EVP_MD_size (EVP_MD*) int "ffi_EVP_MD_size")
(def-C-lambda EVP_MD_block_size (EVP_MD*) int "ffi_EVP_MD_block_size")
(def-C-lambda EVP_MD_name (EVP_MD*) char-string "ffi_EVP_MD_name")

(def-C-lambda EVP_MD_CTX_md (EVP_MD_CTX*) EVP_MD* "ffi_EVP_MD_CTX_md")
(def-C-lambda EVP_MD_CTX_type (EVP_MD_CTX*) int "ffi_EVP_MD_CTX_type")
(def-C-lambda EVP_MD_CTX_size (EVP_MD_CTX*) int "ffi_EVP_MD_CTX_size")
(def-C-lambda EVP_MD_CTX_block_size (EVP_MD_CTX*) int "ffi_EVP_MD_CTX_block_size")

(def-C-lambda EVP_get_digestbyname (char-string) EVP_MD*)
(def-C-lambda EVP_get_digestbynid (int) EVP_MD*)

;;; Ciphers

(def-C-type/pointer EVP_CIPHER)
(def-C-type/pointer EVP_CIPHER_CTX release: "ffi_release_EVP_CIPHER_CTX")

(def-C-lambda EVP_CIPHER_CTX_create () EVP_CIPHER_CTX* "ffi_create_EVP_CIPHER_CTX")
(def-C-lambda EVP_EncryptInit (EVP_CIPHER_CTX* EVP_CIPHER* scheme-object scheme-object) int "ffi_EVP_EncryptInit")
(def-C-lambda EVP_EncryptUpdate (EVP_CIPHER_CTX* scheme-object int scheme-object int int) int "ffi_EVP_EncryptUpdate")
(def-C-lambda EVP_EncryptFinal (EVP_CIPHER_CTX* scheme-object int) int "ffi_EVP_EncryptFinal")
(def-C-lambda EVP_DecryptInit (EVP_CIPHER_CTX* EVP_CIPHER* scheme-object scheme-object) int "ffi_EVP_DecryptInit")
(def-C-lambda EVP_DecryptUpdate (EVP_CIPHER_CTX* scheme-object int scheme-object int int) int "ffi_EVP_DecryptUpdate")
(def-C-lambda EVP_DecryptFinal (EVP_CIPHER_CTX* scheme-object int) int "ffi_EVP_DecryptFinal")
(def-C-lambda EVP_CIPHER_CTX_copy (EVP_CIPHER_CTX* EVP_CIPHER_CTX*) int "ffi_EVP_CIPHER_CTX_copy")

(def-C-cached-evp EVP_rc4 EVP_CIPHER* rc4)

(def-C-cached-evp EVP_aes_128_ecb EVP_CIPHER* aes_128_ecb)
(def-C-cached-evp EVP_aes_128_cbc EVP_CIPHER* aes_128_cbc)
(def-C-cached-evp EVP_aes_128_cfb EVP_CIPHER* aes_128_cfb)
(def-C-cached-evp EVP_aes_128_ofb EVP_CIPHER* aes_128_ofb)
(def-C-cached-evp EVP_aes_128_ctr EVP_CIPHER* aes_128_ctr)
(def-C-cached-evp EVP_aes_128_ccm EVP_CIPHER* aes_128_ccm)
(def-C-cached-evp EVP_aes_128_gcm EVP_CIPHER* aes_128_gcm)
(def-C-cached-evp EVP_aes_128_xts EVP_CIPHER* aes_128_xts)

(def-C-cached-evp EVP_aes_192_ecb EVP_CIPHER* aes_192_ecb)
(def-C-cached-evp EVP_aes_192_cbc EVP_CIPHER* aes_192_cbc)
(def-C-cached-evp EVP_aes_192_cfb EVP_CIPHER* aes_192_cfb)
(def-C-cached-evp EVP_aes_192_ofb EVP_CIPHER* aes_192_ofb)
(def-C-cached-evp EVP_aes_192_ctr EVP_CIPHER* aes_192_ctr)
(def-C-cached-evp EVP_aes_192_ccm EVP_CIPHER* aes_192_ccm)
(def-C-cached-evp EVP_aes_192_gcm EVP_CIPHER* aes_192_gcm)

(def-C-cached-evp EVP_aes_256_ecb EVP_CIPHER* aes_256_ecb)
(def-C-cached-evp EVP_aes_256_cbc EVP_CIPHER* aes_256_cbc)
(def-C-cached-evp EVP_aes_256_cfb EVP_CIPHER* aes_256_cfb)
(def-C-cached-evp EVP_aes_256_ofb EVP_CIPHER* aes_256_ofb)
(def-C-cached-evp EVP_aes_256_ctr EVP_CIPHER* aes_256_ctr)
(def-C-cached-evp EVP_aes_256_ccm EVP_CIPHER* aes_256_ccm)
(def-C-cached-evp EVP_aes_256_gcm EVP_CIPHER* aes_256_gcm)
(def-C-cached-evp EVP_aes_256_xts EVP_CIPHER* aes_256_xts)

(def-C-cached-evp EVP_camellia_128_ecb EVP_CIPHER* camellia_128_ecb)
(def-C-cached-evp EVP_camellia_128_cbc EVP_CIPHER* camellia_128_cbc)
(def-C-cached-evp EVP_camellia_128_cfb EVP_CIPHER* camellia_128_cfb)
(def-C-cached-evp EVP_camellia_128_ofb EVP_CIPHER* camellia_128_ofb)

(def-C-cached-evp EVP_camellia_192_ecb EVP_CIPHER* camellia_192_ecb)
(def-C-cached-evp EVP_camellia_192_cbc EVP_CIPHER* camellia_192_cbc)
(def-C-cached-evp EVP_camellia_192_cfb EVP_CIPHER* camellia_192_cfb)
(def-C-cached-evp EVP_camellia_192_ofb EVP_CIPHER* camellia_192_ofb)

(def-C-cached-evp EVP_camellia_256_ecb EVP_CIPHER* camellia_256_ecb)
(def-C-cached-evp EVP_camellia_256_cbc EVP_CIPHER* camellia_256_cbc)
(def-C-cached-evp EVP_camellia_256_cfb EVP_CIPHER* camellia_256_cfb)
(def-C-cached-evp EVP_camellia_256_ofb EVP_CIPHER* camellia_256_ofb)

(def-C-cached-evp EVP_cast5_ecb EVP_CIPHER* cast5_ecb)
(def-C-cached-evp EVP_cast5_cbc EVP_CIPHER* cast5_cbc)
(def-C-cached-evp EVP_cast5_cfb EVP_CIPHER* cast5_cfb)
(def-C-cached-evp EVP_cast5_ofb EVP_CIPHER* cast5_ofb)

(def-C-cached-evp EVP_bf_ecb EVP_CIPHER* bf_ecb)
(def-C-cached-evp EVP_bf_cbc EVP_CIPHER* bf_cbc)
(def-C-cached-evp EVP_bf_cfb EVP_CIPHER* bf_cfb)
(def-C-cached-evp EVP_bf_ofb EVP_CIPHER* bf_ofb)

(def-C-lambda EVP_CIPHER_nid (EVP_CIPHER*) int "ffi_EVP_CIPHER_nid")
(def-C-lambda EVP_CIPHER_block_size (EVP_CIPHER*) int "ffi_EVP_CIPHER_block_size")
(def-C-lambda EVP_CIPHER_key_length (EVP_CIPHER*) int "ffi_EVP_CIPHER_key_length")
(def-C-lambda EVP_CIPHER_iv_length (EVP_CIPHER*) int "ffi_EVP_CIPHER_iv_length")
(def-C-lambda EVP_CIPHER_name (EVP_CIPHER*) char-string "ffi_EVP_CIPHER_name")

(def-C-lambda EVP_CIPHER_CTX_cipher (EVP_CIPHER_CTX*) EVP_CIPHER* "ffi_EVP_CIPHER_CTX_cipher")
(def-C-lambda EVP_CIPHER_CTX_nid (EVP_CIPHER_CTX*) int "ffi_EVP_CIPHER_CTX_nid")
(def-C-lambda EVP_CIPHER_CTX_block_size (EVP_CIPHER_CTX*) int "ffi_EVP_CIPHER_CTX_block_size")
(def-C-lambda EVP_CIPHER_CTX_key_length (EVP_CIPHER_CTX*) int "ffi_EVP_CIPHER_CTX_key_length")
(def-C-lambda EVP_CIPHER_CTX_iv_length (EVP_CIPHER_CTX*) int "ffi_EVP_CIPHER_CTX_iv_length")

(def-C-lambda EVP_get_cipherbyname (char-string) EVP_CIPHER*)
(def-C-lambda EVP_get_cipherbynid (int) EVP_CIPHER*)

;;; HMAC

(def-C-type/pointer HMAC_CTX release: "ffi_release_HMAC_CTX")

(def-C-lambda HMAC_CTX_new () HMAC_CTX*)
(def-C-lambda HMAC_Init (HMAC_CTX* scheme-object EVP_MD*) int "ffi_HMAC_Init")
(def-C-lambda HMAC_Update (HMAC_CTX* scheme-object int int) int "ffi_HMAC_Update")
(def-C-lambda HMAC_Final (HMAC_CTX* scheme-object) int "ffi_HMAC_Final")
(def-C-lambda HMAC (EVP_MD* scheme-object scheme-object int int scheme-object) int "ffi_HMAC")

;;; BN
(def-C-type/pointer BN "BIGNUM" release: "ffi_BN_free")

(def-C-lambda BN_num_bytes (BN*) int "ffi_BN_num_bytes")
(def-C-lambda BN_bin2bn (scheme-object int int) BN* "ffi_BN_bin2bn")
(def-C-lambda BN_bn2bin (BN* scheme-object) int "ffi_BN_bn2bin")

;;; PKEY
(def-C-type/pointer EVP_PKEY release: "ffi_release_EVP_PKEY")
(def-C-type/pointer EVP_PKEY_CTX release: "ffi_release_EVP_PKEY_CTX")

(def-C-const* EVP_PKEY_NONE EVP_PKEY_RSA EVP_PKEY_RSA2 EVP_PKEY_DSA EVP_PKEY_DSA1 EVP_PKEY_DSA2 EVP_PKEY_DSA3 EVP_PKEY_DSA4 EVP_PKEY_DH EVP_PKEY_EC EVP_PKEY_HMAC EVP_PKEY_DHX EVP_PKEY_CMAC EVP_PKEY_TLS1_PRF EVP_PKEY_HKDF EVP_PKEY_RSA_PSS EVP_PKEY_SM2 EVP_PKEY_SCRYPT EVP_PKEY_SIPHASH EVP_PKEY_POLY1305 EVP_PKEY_X25519 EVP_PKEY_ED25519 EVP_PKEY_X448 EVP_PKEY_ED448)

(def-C-lambda EVP_PKEY_CTX_new (EVP_PKEY* ENGINE*) EVP_PKEY_CTX*)
(def-C-lambda EVP_PKEY_CTX_new_id (int ENGINE*) EVP_PKEY_CTX*)
(def-C-lambda EVP_PKEY_CTX_dup (EVP_PKEY_CTX*) EVP_PKEY_CTX*)
(def-C-lambda EVP_PKEY_keygen_init (EVP_PKEY_CTX*) int "ffi_EVP_PKEY_keygen_init")
(def-C-lambda EVP_PKEY_keygen (EVP_PKEY_CTX*) EVP_PKEY* "ffi_EVP_PKEY_keygen")
(def-C-lambda EVP_PKEY_new_raw_private_key (int ENGINE* scheme-object) EVP_PKEY* "ffi_EVP_PKEY_new_raw_private_key")
(def-C-lambda EVP_PKEY_new_raw_public_key (int ENGINE* scheme-object) EVP_PKEY* "ffi_EVP_PKEY_new_raw_public_key")
(def-C-lambda EVP_PKEY_get_raw_private_key (EVP_PKEY* scheme-object) int "ffi_EVP_PKEY_get_raw_private_key")
(def-C-lambda EVP_PKEY_get_raw_public_key (EVP_PKEY* scheme-object) int "ffi_EVP_PKEY_get_raw_public_key")
(def-C-lambda EVP_PKEY_type (EVP_PKEY*) int "EVP_PKEY_get_base_id")

(def-C-lambda EVP_DigestSignInit (EVP_MD_CTX* EVP_PKEY*) int "ffi_EVP_DigestSignInit")
(def-C-lambda EVP_DigestSign (EVP_MD_CTX* scheme-object scheme-object) int "ffi_EVP_DigestSign")
(def-C-lambda EVP_DigestVerifyInit (EVP_MD_CTX* EVP_PKEY*) int "ffi_EVP_DigestVerifyInit")
(def-C-lambda EVP_DigestVerify (EVP_MD_CTX* scheme-object scheme-object) int "ffi_EVP_DigestVerify")

(def-C-lambda EVP_PKEY_derive_init (EVP_PKEY_CTX*) int "ffi_EVP_PKEY_derive_init")
(def-C-lambda EVP_PKEY_CTX_set1_pbe_pass (EVP_PKEY_CTX* scheme-object) int "ffi_EVP_PKEY_CTX_set1_pbe_pass")
(def-C-lambda EVP_PKEY_CTX_set1_scrypt_salt (EVP_PKEY_CTX* scheme-object) int "ffi_EVP_PKEY_CTX_set1_scrypt_salt")
(def-C-lambda EVP_PKEY_CTX_set_scrypt_N (EVP_PKEY_CTX* unsigned-int64) int "ffi_EVP_PKEY_CTX_set_scrypt_N")
(def-C-lambda EVP_PKEY_CTX_set_scrypt_r (EVP_PKEY_CTX* unsigned-int64) int "ffi_EVP_PKEY_CTX_set_scrypt_r")
(def-C-lambda EVP_PKEY_CTX_set_scrypt_p (EVP_PKEY_CTX* unsigned-int64) int "ffi_EVP_PKEY_CTX_set_scrypt_p")
(def-C-lambda EVP_PKEY_CTX_set_scrypt_maxmem_bytes (EVP_PKEY_CTX* unsigned-int64) int "ffi_EVP_PKEY_CTX_set_scrypt_maxmem_bytes")
(def-C-lambda EVP_PKEY_derive (EVP_PKEY_CTX* scheme-object) int "ffi_EVP_PKEY_derive")
(def-C-lambda PKCS5_PBKDF2_HMAC (scheme-object scheme-object int EVP_MD* scheme-object) int "ffi_PKCS5_PBKDF2_HMAC")

(def-C-lambda EVP_MD_CTX_set_pkey_ctx (EVP_MD_CTX* EVP_PKEY_CTX*) void "ffi_EVP_MD_CTX_set_pkey_ctx")

;;; randomness
(def-C-lambda __libcrypto_rand_mutex () unsigned-int64 "ffi_libcrypto_rand_mutex")
(def-C-lambda RAND_bytes (scheme-object) int "ffi_RAND_bytes")
(def-C-lambda RAND_priv_bytes (scheme-object unsigned-int) int "ffi_RAND_priv_bytes")

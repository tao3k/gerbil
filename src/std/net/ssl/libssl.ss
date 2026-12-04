;;; -*- Gerbil -*-
;;; © vyzo
;;; libssl FFI
(export (except-out #t EVP_PKEY? __libcrypto_rand_mutex __ssl_set_rand_mutex))
(import :std/ffi
        (only-in :std/crypto/libcrypto __libcrypto_rand_mutex))

(def SSL_ERROR_WANT_READ  #\r)
(def SSL_ERROR_WANT_WRITE #\w)

(def (make-client-ssl-context (min-protocol-version TLS1_2_VERSION))
  (make-client-ssl-context/v min-protocol-version))

(def (make-server-ssl-context cert-path key-path
                              (min-protocol-version TLS1_2_VERSION))
  (make-server-ssl-context/v cert-path key-path min-protocol-version))


(C-ffi-macrology)
(C-include "<stdint.h>"
           "<string.h>"
           "<arpa/inet.h>"
           "<pthread.h>"
           "<openssl/ssl.h>"
           "<openssl/conf.h>"
           "<openssl/err.h>"
           "<openssl/bio.h>"
           "<openssl/rand.h>"
           "<openssl/x509v3.h>")

;; SYSCALL does not preserve errno in the existing result representation, so it
;; cannot safely be classified as a retryable peer failure. statem.c appends
;; INTERNAL_ERROR after buffer allocation failures. ERR_GET_REASON retains the
;; common/fatal flags present in these constants; do not strip flags on one side
;; or classify every fatal protocol error as local. Leave the error queue intact.
(def-C-lambda (SSL_error_is_local (code : int) (last : unsigned-long))
  => bool
  "___return(___arg1 == SSL_ERROR_SYSCALL ||
             ERR_GET_REASON(___arg2) == ERR_R_MALLOC_FAILURE ||
             ERR_GET_REASON(___arg2) == ERR_R_INTERNAL_ERROR);")

(C-declare #<<END-C
static int ffi_sk_GENERAL_NAME_num(const STACK_OF(GENERAL_NAME) *sk)
{
  return OPENSSL_sk_num((const OPENSSL_STACK *)sk);
}

static GENERAL_NAME *ffi_sk_GENERAL_NAME_value(const STACK_OF(GENERAL_NAME) *sk, int idx)
{
  return (GENERAL_NAME *)OPENSSL_sk_value((const OPENSSL_STACK *)sk, idx);
}

static pthread_once_t ffi_libssl_init_once = PTHREAD_ONCE_INIT;
/* OpenSSL 3 SSL_CTX_new_ex() calls ssl_load_ciphers() -> evp_generic_fetch()
 * for legacy/absent algorithms on every call, entering ossl_provider_doall_activated()
 * -> algorithm_do_this() -> CRYPTO_THREAD_write_lock() which deadlocks under
 * concurrent multi-core SSL_CTX_new() calls on Darwin pthread_rwlock_t.
 * Serializing only SSL_CTX_new() (pure C, ~20us, zero Scheme/GC interaction)
 * eliminates the deadlock while keeping SSL_new/read/write/handshake 100% parallel. */
static pthread_mutex_t ffi_ssl_ctx_new_mx = PTHREAD_MUTEX_INITIALIZER;
static pthread_mutex_t *ffi_shared_rand_mx = &ffi_ssl_ctx_new_mx;
static __thread int ffi_tls_drbg_primed = 0;

static void ffi_ssl_set_rand_mutex(uint64_t mx_addr)
{
 if (mx_addr) {
  __atomic_store_n(&ffi_shared_rand_mx, (pthread_mutex_t *)(uintptr_t)mx_addr, __ATOMIC_RELEASE);
 }
}

static inline void ffi_rand_lock(void)
{
 pthread_mutex_lock(__atomic_load_n(&ffi_shared_rand_mx, __ATOMIC_ACQUIRE));
}

static inline void ffi_rand_unlock(void)
{
 pthread_mutex_unlock(__atomic_load_n(&ffi_shared_rand_mx, __ATOMIC_ACQUIRE));
}

static inline void ffi_ensure_tls_drbg_primed(void)
{
 if (!ffi_tls_drbg_primed) {
  unsigned char probe = 0;
  ffi_rand_lock();
  (void)RAND_bytes(&probe, 1);
  (void)RAND_priv_bytes_ex(NULL, &probe, 1, 0);
  ffi_rand_unlock();
  ffi_tls_drbg_primed = 1;
 }
}

static int ffi_ssl_gerbil_data_index = -1;
static int ffi_ssl_ctx_catrust_index = -1;

static void ffi_ssl_ctx_free_catrust(void *parent, void *ptr, CRYPTO_EX_DATA *ad,
                                     int idx, long argl, void *argp)
{
 (void)parent;
 (void)ad;
 (void)idx;
 (void)argl;
 (void)argp;
 if (ptr) {
  sk_X509_pop_free((STACK_OF(X509) *)ptr, X509_free);
 }
}

static void ffi_libssl_init_impl(void)
{
 OPENSSL_init_ssl(0, NULL);
 ffi_ssl_gerbil_data_index = SSL_get_ex_new_index(0, "gerbil data", NULL, NULL, NULL);
 ffi_ssl_ctx_catrust_index = SSL_CTX_get_ex_new_index(0, "gerbil catrust", NULL, NULL,
                                                      ffi_ssl_ctx_free_catrust);
}

static void ffi_libssl_ensure_init(void)
{
 pthread_once(&ffi_libssl_init_once, ffi_libssl_init_impl);
}

static SSL_CTX *ffi_ssl_ctx_new_serialized(const SSL_METHOD *method)
{
 ffi_libssl_ensure_init();
 ffi_ensure_tls_drbg_primed();
 ERR_clear_error();
 ffi_rand_lock();
 SSL_CTX *ctx = SSL_CTX_new(method);
 ffi_rand_unlock();
 if (ctx) {
  /* Gambit's moving GC may relocate a u8vector between WANT_WRITE retries. */
  SSL_CTX_set_mode(ctx, SSL_MODE_ENABLE_PARTIAL_WRITE | SSL_MODE_ACCEPT_MOVING_WRITE_BUFFER);
 }
 return ctx;
}

static ___SCMOBJ ffi_release_SSL_CTX (void *ptr)
{
 SSL_CTX_free((SSL_CTX*) ptr);
 return ___FIX (___NO_ERR);
}

static ___SCMOBJ ffi_release_SSL (void *ptr)
{
 SSL_free((SSL*) ptr);
 return ___FIX (___NO_ERR);
}

static ___SCMOBJ ffi_release_X509 (void *ptr)
{
 X509_free((X509*) ptr);
 return ___FIX (___NO_ERR);
}

static ___SCMOBJ ffi_ssl_error(SSL *ssl, int r)
{
 int err = SSL_get_error(ssl, r);
 unsigned long last = ERR_peek_last_error();
 switch (err) {
  case SSL_ERROR_WANT_READ:
   return ___CHR(114);
  case SSL_ERROR_WANT_WRITE:
   return ___CHR(119);
  case SSL_ERROR_ZERO_RETURN:
   return ___FIX(0);
   default: {
   ___processor_state ___ps = ___GET_PSTATE();
   ___SCMOBJ tail = ___EXT(___make_pair)(___ps, ___FIX(last), ___NUL);
   if (___FIXNUMP(tail)) return ___FAL;
   ___SCMOBJ mid = ___EXT(___make_pair)(___ps, ___FIX(err), tail);
   ___EXT(___release_scmobj)(tail);
   if (___FIXNUMP(mid)) return ___FAL;
   ___SCMOBJ result = ___EXT(___make_pair)(___ps, ___FIX(r), mid);
   ___EXT(___release_scmobj)(mid);
   if (___FIXNUMP(result)) return ___FAL;
   ___EXT(___release_scmobj)(result);
   return result;
   }
 }
}

static SSL* ffi_ssl_new(SSL_CTX *ctx)
{
 if (!ctx) {
  return NULL;
 }
 ffi_libssl_ensure_init();
 ERR_clear_error();
 SSL *ssl = SSL_new(ctx);
 if (!ssl) {
  return NULL;
 }

 if (ffi_ssl_ctx_catrust_index >= 0 && ffi_ssl_gerbil_data_index >= 0) {
  void *ctxdata = SSL_CTX_get_ex_data(ctx, ffi_ssl_ctx_catrust_index);
  if (ctxdata) {
   if (SSL_set_ex_data(ssl, ffi_ssl_gerbil_data_index, ctxdata) <= 0) {
    SSL_free(ssl);
    return NULL;
   }
  }
 }

 return ssl;
}

/* Scheme threads share the OS thread's error queue. Clear it before each I/O
 * operation, keeping the operation and its error capture in the same C call. */
static ___SCMOBJ ffi_ssl_connect(SSL *ssl)
{
 if (!ssl) {
  return ___FAL;
 }
 ffi_ensure_tls_drbg_primed();
 ERR_clear_error();
#ifdef __APPLE__
 ffi_rand_lock();
#endif
 int r = SSL_connect(ssl);
#ifdef __APPLE__
 ffi_rand_unlock();
#endif
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r);
}

static ___SCMOBJ ffi_ssl_accept(SSL *ssl)
{
 if (!ssl) {
  return ___FAL;
 }
 ffi_ensure_tls_drbg_primed();
 ERR_clear_error();
#ifdef __APPLE__
 ffi_rand_lock();
#endif
 int r = SSL_accept(ssl);
#ifdef __APPLE__
 ffi_rand_unlock();
#endif
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r);
}

static ___SCMOBJ ffi_ssl_read(SSL *ssl, ___SCMOBJ buf, int start, int end)
{
 ___SCMOBJ ___temp;
 if (!ssl || !___U8VECTORP(buf)) {
  return ___FAL;
 }
 size_t len = (size_t)U8_LEN(buf);
 if (start < 0 || end < start || (size_t)end > len) {
  return ___FAL;
 }
 if (start == end) {
  return ___FIX(0);
 }
 ffi_ensure_tls_drbg_primed();
 ERR_clear_error();
 int r = SSL_read(ssl, U8_DATA (buf) + start, end - start);
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r);
}

static ___SCMOBJ ffi_ssl_write(SSL *ssl, ___SCMOBJ buf, int start, int end)
{
 ___SCMOBJ ___temp;
 if (!ssl || !___U8VECTORP(buf)) {
  return ___FAL;
 }
 size_t len = (size_t)U8_LEN(buf);
 if (start < 0 || end < start || (size_t)end > len) {
  return ___FAL;
 }
 if (start == end) {
  return ___FIX(0);
 }
 ffi_ensure_tls_drbg_primed();
 ERR_clear_error();
 int r = SSL_write(ssl, U8_DATA (buf) + start, end - start);
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r);
}

static ___SCMOBJ ffi_ssl_shutdown(SSL *ssl)
{
 if (!ssl) {
  return ___FAL;
 }
 ERR_clear_error();
 int r = SSL_shutdown(ssl);
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r);
}

static ___SCMOBJ ffi_ssl_set_host(SSL *ssl, char* hostname)
{
 if (!ssl || !hostname) {
  return ___FAL;
 }
 ERR_clear_error();
 unsigned char ipbuf[sizeof(struct in6_addr)];
 size_t iplen = 0;
 if (inet_pton(AF_INET, hostname, ipbuf) == 1) {
  iplen = sizeof(struct in_addr);
 } else if (inet_pton(AF_INET6, hostname, ipbuf) == 1) {
  iplen = sizeof(struct in6_addr);
 }
 if (iplen > 0) {
  /* RFC 6066 forbids IP literals in SNI; verify against IP SAN via X509_VERIFY_PARAM. */
  X509_VERIFY_PARAM *param = SSL_get0_param(ssl);
  if (!param) {
   return ___FAL;
  }
  int r = X509_VERIFY_PARAM_set1_ip(param, ipbuf, iplen);
  if (r <= 0) {
   return ffi_ssl_error(ssl, r);
  }
  return ___FIX(r);
 }

 int r = SSL_set1_host(ssl, hostname);
 if (r <= 0) {
  return ffi_ssl_error(ssl, r);
 }

 r = SSL_set_tlsext_host_name(ssl, hostname);
 if (r <= 0) {
  return ffi_ssl_error(ssl, r);
 }

 return ___FIX(r);
}

static ___SCMOBJ ffi_ssl_set_fd(SSL *ssl, int fd)
{
 if (!ssl) {
  return ___FAL;
 }
 ERR_clear_error();
 int r = SSL_set_fd(ssl, fd);
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r);
}

static SSL_CTX *ffi_client_ssl_ctx(int min_protocol_version)
{
 SSL_CTX *ctx = ffi_ssl_ctx_new_serialized(TLS_client_method());
 if (!ctx) {
  return NULL;
 }

 int r = SSL_CTX_set_min_proto_version(ctx, min_protocol_version);
 if (r <= 0) {
   ERR_print_errors_fp(stderr);
   SSL_CTX_free(ctx);
   return NULL;
 }

 SSL_CTX_set_default_verify_paths(ctx);
 SSL_CTX_set_verify(ctx, SSL_VERIFY_PEER, NULL);
 return ctx;
}

static int ffi_ssl_verify_insecure(int preverify, X509_STORE_CTX *ctx)
{
 return 1;
}

static SSL_CTX *ffi_insecure_ssl_ctx()
{
 SSL_CTX *ctx = ffi_ssl_ctx_new_serialized(TLS_method());
 if (!ctx) {
  return NULL;
 }

 SSL_CTX_set_verify(ctx, SSL_VERIFY_NONE, ffi_ssl_verify_insecure);
 return ctx;
}

static SSL_CTX *ffi_server_ssl_ctx(const char *cert_path, const char *privk_path, int min_protocol_version)
{
 SSL_CTX *ctx = ffi_ssl_ctx_new_serialized(TLS_server_method());
 if (!ctx) {
  return NULL;
 }

 int r = SSL_CTX_set_min_proto_version(ctx, min_protocol_version);
  if (r <= 0) {
   ERR_print_errors_fp(stderr);
   SSL_CTX_free(ctx);
   return NULL;
 }


 r = SSL_CTX_use_certificate_chain_file(ctx, cert_path);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
  }

 r = SSL_CTX_use_PrivateKey_file(ctx, privk_path, SSL_FILETYPE_PEM);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
  }

 SSL_CTX_set_verify(ctx, SSL_VERIFY_NONE, NULL);
 return ctx;
}

static int ffi_ssl_verify_actor(int preverify, X509_STORE_CTX *ctx)
{
 if (preverify) {
  return 1;
 }
 if (!ctx) {
  return 0;
 }

 // Verify against the self-signed root CA stack using a fresh X509_STORE_CTX;
 // calling X509_verify_cert(ctx) recursively on an active ctx returns -1 in OpenSSL 3.
 if (ffi_ssl_gerbil_data_index < 0) {
  return 0;
 }
 SSL *ssl = X509_STORE_CTX_get_ex_data(ctx, SSL_get_ex_data_X509_STORE_CTX_idx());
 if (!ssl) {
  return 0;
 }
 STACK_OF(X509) *catrust = SSL_get_ex_data(ssl, ffi_ssl_gerbil_data_index);
 if (!catrust) {
  return 0;
 }
 X509 *leaf = X509_STORE_CTX_get0_cert(ctx);
 if (!leaf) {
  return 0;
 }
 X509_STORE_CTX *sub = X509_STORE_CTX_new();
 if (!sub) {
  return 0;
 }
 if (X509_STORE_CTX_init(sub, NULL, leaf, X509_STORE_CTX_get0_untrusted(ctx)) != 1) {
  X509_STORE_CTX_free(sub);
  return 0;
 }
 X509_VERIFY_PARAM *orig_param = X509_STORE_CTX_get0_param(ctx);
 X509_VERIFY_PARAM *sub_param = X509_STORE_CTX_get0_param(sub);
 if (orig_param && (!sub_param || X509_VERIFY_PARAM_set1(sub_param, orig_param) != 1)) {
  X509_STORE_CTX_free(sub);
  return 0;
 }
 X509_STORE_CTX_set0_trusted_stack(sub, catrust);
 int ok = (X509_verify_cert(sub) == 1);
 X509_STORE_CTX_free(sub);
 if (ok) {
  X509_STORE_CTX_set_error(ctx, X509_V_OK);
  ERR_clear_error();
  return 1;
 }
 return 0;
}


__thread char openssl_x509_name_buf[16384];
static char *ffi_X509_get_common_name(X509 *cert)
{
 if (!cert) {
  return NULL;
 }
 X509_NAME *name = X509_get_subject_name(cert);
 if (!name) {
  return NULL;
 }

 int idx = X509_NAME_get_index_by_NID(name, NID_commonName, -1);
 if (idx < 0) {
  return NULL;
 }
 X509_NAME_ENTRY *entry = X509_NAME_get_entry(name, idx);
 if (!entry) {
  return NULL;
 }
 ASN1_STRING *asn1 = X509_NAME_ENTRY_get_data(entry);
 if (!asn1) {
  return NULL;
 }
 int len = ASN1_STRING_length(asn1);
 const unsigned char *data = ASN1_STRING_get0_data(asn1);
 if (!data || len <= 0 || (size_t)len >= sizeof(openssl_x509_name_buf)) {
  return NULL;
 }
 if (memchr(data, 0, (size_t)len) != NULL) {
  return NULL;
 }
 memcpy(openssl_x509_name_buf, data, (size_t)len);
 openssl_x509_name_buf[len] = 0;
 return openssl_x509_name_buf;
}

static char *ffi_X509_get_san_uris(X509 *cert)
{
 size_t cursor = 0;
 if (!cert) {
  return NULL;
 }

 STACK_OF(GENERAL_NAME) *san_names = X509_get_ext_d2i(cert, NID_subject_alt_name, NULL, NULL);
 if (san_names == NULL) {
  return NULL;
 }

 int count = ffi_sk_GENERAL_NAME_num(san_names);
 for (int i = 0;
          i < count;
          i++) {
  const GENERAL_NAME *name = ffi_sk_GENERAL_NAME_value(san_names, i);
  if (name && name->type == GEN_URI) {
   int len = ASN1_STRING_length(name->d.uniformResourceIdentifier);
   if (len >= 0 && (size_t)len < sizeof(openssl_x509_name_buf) - 2 - cursor) {
    const unsigned char *uri = ASN1_STRING_get0_data(name->d.uniformResourceIdentifier);
    if (uri && len > 0) {
     if (memchr(uri, 0, (size_t)len) != NULL) {
      GENERAL_NAMES_free(san_names);
      return NULL;
     }
     memcpy(openssl_x509_name_buf + cursor, uri, (size_t)len);
     cursor += (size_t)len;
    }
    openssl_x509_name_buf[cursor] = ',';
    cursor++;
   } else {
    openssl_x509_name_buf[cursor] = 0;
    GENERAL_NAMES_free(san_names);
    return openssl_x509_name_buf;
   }
  }
 }

 GENERAL_NAMES_free(san_names);

 if (!cursor) {
  return NULL;
 }

 openssl_x509_name_buf[cursor] = 0;
 return openssl_x509_name_buf;
}

static X509 *ffi_X509_read(const char *path)
{
 if (!path) {
  return NULL;
 }
 ERR_clear_error();
 BIO *bp = BIO_new(BIO_s_file());
 if (!bp) {
  return NULL;
 }

 int r = BIO_read_filename(bp, path);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  BIO_free(bp);
  return NULL;
 }

 X509 *x509 = PEM_read_bio_X509(bp, NULL, 0, NULL);
 if (!x509) {
  ERR_print_errors_fp(stderr);
  BIO_free(bp);
  return NULL;
 }

 BIO_free(bp);
 return x509;
}

static SSL_CTX *ffi_actor_tls_ctx(const char *caroot, const char *ca_file, const char *ca_path, const char *cert_chain_path, const char *privk_path)
{
 int r;
 SSL_CTX *ctx = ffi_ssl_ctx_new_serialized(TLS_method());
 if (!ctx) {
  return NULL;
 }

 r = SSL_CTX_set_min_proto_version(ctx, TLS1_2_VERSION);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }

 // this dance is REQUIRED because openssl won't accept a self-signed root CA otherwise.
 // Ownership of catrust (and caroot_cert) transfers to ctx via ffi_ssl_ctx_catrust_index,
 // whose CRYPTO_EX_free destructor releases it once OpenSSL's internal SSL_CTX refcount hits 0.
 if (caroot) {
  X509 *caroot_cert = ffi_X509_read(caroot);
  if (!caroot_cert) {
   ERR_print_errors_fp(stderr);
   SSL_CTX_free(ctx);
   return NULL;
  }
  STACK_OF(X509) *catrust = sk_X509_new_null();
  if (!catrust) {
   X509_free(caroot_cert);
   ERR_print_errors_fp(stderr);
   SSL_CTX_free(ctx);
   return NULL;
  }
  if (!sk_X509_push(catrust, caroot_cert)) {
   X509_free(caroot_cert);
   sk_X509_free(catrust);
   ERR_print_errors_fp(stderr);
   SSL_CTX_free(ctx);
   return NULL;
  }
  if (ffi_ssl_ctx_catrust_index < 0 ||
      SSL_CTX_set_ex_data(ctx, ffi_ssl_ctx_catrust_index, catrust) <= 0) {
   sk_X509_pop_free(catrust, X509_free);
   ERR_print_errors_fp(stderr);
   SSL_CTX_free(ctx);
   return NULL;
  }
 }

 r = SSL_CTX_set_session_id_context(ctx, (const unsigned char *)"gerbil", 6);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }

 r = SSL_CTX_use_certificate_chain_file(ctx, cert_chain_path);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }

 r = SSL_CTX_use_PrivateKey_file(ctx, privk_path, SSL_FILETYPE_PEM);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }

 r = SSL_CTX_load_verify_locations(ctx, ca_file, ca_path);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }

 r = SSL_CTX_build_cert_chain(ctx, SSL_BUILD_CHAIN_FLAG_CHECK);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }

 STACK_OF(X509_NAME) *ca_list = SSL_load_client_CA_file(ca_file);
 if (!ca_list) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }
 SSL_CTX_set_client_CA_list(ctx, ca_list);
 SSL_CTX_set_verify(ctx, SSL_VERIFY_PEER|SSL_VERIFY_FAIL_IF_NO_PEER_CERT|0, ffi_ssl_verify_actor);
 return ctx;
}

static int ffi_ssl_verify_self_signed(int preverify, X509_STORE_CTX *ctx)
{
 if (preverify) {
  return 1;
 }
 if (!ctx) {
  return 0;
 }

 X509 *cert = X509_STORE_CTX_get_current_cert(ctx);
 if (!cert) {
  return 0;
 }

 int err = X509_STORE_CTX_get_error(ctx);
 int depth = X509_STORE_CTX_get_error_depth(ctx);
 if (err == X509_V_ERR_DEPTH_ZERO_SELF_SIGNED_CERT && depth == 0) {
  if (X509_self_signed(cert, 1) == 1) {
   X509_STORE_CTX_set_error(ctx, X509_V_OK);
   return 1;
  }
 }

 return 0;
}

static SSL_CTX *ffi_self_signed_tls_ctx(EVP_PKEY *pkey, char *hostname)
{
 int r;
 X509 *x509 = NULL;
 X509_NAME * name;
 if (!pkey || !hostname) {
  return NULL;
 }

 SSL_CTX *ctx = ffi_ssl_ctx_new_serialized(TLS_method());
 if (!ctx) {
  return NULL;
 }

 r = SSL_CTX_use_PrivateKey(ctx, pkey);
 if (r <= 0) {
  goto error;
 }

 r = SSL_CTX_set_min_proto_version(ctx, TLS1_3_VERSION);
 if (r <= 0) {
  goto error;
 }

 x509 = X509_new();
 if (!x509) {
  goto error;
 }

 if (X509_set_pubkey(x509, pkey) != 1 ||
     !X509_gmtime_adj(X509_get_notBefore(x509), 0) ||
     !X509_time_adj_ex(X509_get_notAfter(x509), 36500, 0, NULL)) {
  goto error;
 }

 name = X509_get_subject_name(x509);
 if (!name ||
     X509_NAME_add_entry_by_txt(name, "CN", MBSTRING_ASC,
                               (unsigned char *)hostname, -1, -1, 0) != 1 ||
     X509_NAME_add_entry_by_txt(name, "C", MBSTRING_ASC,
                               (unsigned char *)"UN", -1, -1, 0) != 1 ||
     X509_NAME_add_entry_by_txt(name, "O", MBSTRING_ASC,
                               (unsigned char *)"Mighty Gerbils", -1, -1, 0) != 1 ||
     X509_NAME_add_entry_by_txt(name, "L", MBSTRING_ASC,
                               (unsigned char *)"Internet", -1, -1, 0) != 1 ||
     X509_set_issuer_name(x509, name) != 1) {
  goto error;
 }
 ffi_rand_lock();
 r = X509_sign(x509, pkey, NULL);
 ffi_rand_unlock();
 if (r <= 0) {
  goto error;
 }

 r = SSL_CTX_use_certificate(ctx, x509);
 if (r <= 0) {
  goto error;
 }

 SSL_CTX_set_verify(ctx, SSL_VERIFY_PEER|SSL_VERIFY_FAIL_IF_NO_PEER_CERT|0, ffi_ssl_verify_self_signed);

 X509_free(x509);
 return ctx;

error:
 ERR_print_errors_fp(stderr);
 SSL_CTX_free(ctx);
 if (x509) {
  X509_free(x509);
 }
 return NULL;
}


#ifndef ___GERBIL_FFI_RELEASE_PKEY
#define ___GERBIL_FFI_RELEASE_PKEY
static ___SCMOBJ ffi_release_EVP_PKEY (void *ptr)
{
  EVP_PKEY_free ((EVP_PKEY*)ptr);
  return ___FIX (___NO_ERR);
}
#endif

END-C
)

(C-initialize #<<END-C
ffi_libssl_ensure_init();
END-C
)

(def-C-const*
  TLS1_VERSION
  TLS1_1_VERSION
  TLS1_2_VERSION
  TLS1_3_VERSION)

(def-C-type/pointer SSL_METHOD)
(def-C-type/pointer SSL_CTX release: "ffi_release_SSL_CTX")
(def-C-type/pointer SSL     release: "ffi_release_SSL")
(def-C-type/pointer X509    release: "ffi_release_X509")

(def-C-lambda SSL_new (SSL_CTX*) SSL* "ffi_ssl_new")
(def-C-lambda SSL_connect (SSL*) scheme-object "ffi_ssl_connect")
(def-C-lambda SSL_accept (SSL*) scheme-object "ffi_ssl_accept")
(def-C-lambda SSL_read (SSL* scheme-object int int) scheme-object "ffi_ssl_read")
(def-C-lambda SSL_write (SSL* scheme-object int int) scheme-object "ffi_ssl_write")
(def-C-lambda SSL_shutdown (SSL*) scheme-object "ffi_ssl_shutdown")

(def-C-lambda SSL_set_host (SSL* char-string) scheme-object "ffi_ssl_set_host")
(def-C-lambda SSL_set_fd (SSL* int) scheme-object "ffi_ssl_set_fd")
(def-C-lambda SSL_get_peer_certificate (SSL*) X509*)

(def-C-lambda make-client-ssl-context/v (int) SSL_CTX* "ffi_client_ssl_ctx")
(def-C-lambda make-insecure-client-ssl-context () SSL_CTX* "ffi_insecure_ssl_ctx")
(def-C-lambda make-server-ssl-context/v (char-string char-string int) SSL_CTX* "ffi_server_ssl_ctx")
(def-C-lambda make-actor-tls-context (char-string char-string char-string char-string char-string) SSL_CTX* "ffi_actor_tls_ctx")

;; aliased from libcrypto
(def-C-type/pointer EVP_PKEY release: "ffi_release_EVP_PKEY")

(def-C-lambda make-self-signed-tls-context (EVP_PKEY* char-string) SSL_CTX* "ffi_self_signed_tls_ctx")

(def-C-lambda X509_get_pubkey (X509*) EVP_PKEY*)
(def-C-lambda X509_get_common_name (X509*) char-string "ffi_X509_get_common_name")
(def-C-lambda X509_get_san_uris (X509*) char-string "ffi_X509_get_san_uris")
(def-C-lambda X509_read (char-string) X509* "ffi_X509_read")
(def-C-lambda __ssl_set_rand_mutex (unsigned-int64) void "ffi_ssl_set_rand_mutex")
(__ssl_set_rand_mutex (__libcrypto_rand_mutex))
